// ============================================================
// 📁 RUTA : cripto/rust/cripto_evidencia.rs
//          (al compilar, aplicar_marca.py lo copia a src/cripto_evidencia.rs)
// 📌 ARCHIVO: cripto_evidencia.rs
// 📝 RESUMEN: Registro pericial de CRIPTO Support en cada equipo.
//             Cada evento de soporte (inicio y fin de sesión, conexión
//             saliente del técnico) se guarda en un archivo de solo
//             agregar (cripto_evidencia.jsonl) con:
//             • número de secuencia y fecha/hora UTC,
//             • hash SHA-256 del contenido en forma canónica,
//             • hash del evento anterior (cadena: si se borra, cambia o
//               reordena una línea, la cadena se rompe y se detecta),
//             • firma Ed25519 con la llave propia del equipo (no repudio).
//             Nunca se borra ni se reescribe una línea: un corte de luz
//             que deja una línea incompleta queda como evidencia y la
//             cadena continúa desde la última línea válida. No guarda
//             contraseñas, pases ni credenciales.
//             Base técnica: ISO/IEC 27037 (integridad y cadena de
//             custodia) y COIP art. 456 (contenido digital). En la Fase 3
//             estos eventos se sellan en el servidor con RFC 3161.
// 👤 AUTOR   : Téc. Sup. Pablo Quichimbo — PCG SAS
// ©  Propiedad intelectual de Pablo Quichimbo. Todos los derechos reservados.
//    (Este archivo forma parte de un trabajo derivado de RustDesk,
//     distribuido bajo la licencia AGPL-3.0.)
// ------------------------------------------------------------
// Historial
//   v1.0  28/11/2026  Versión inicial (cadena SHA-256 + firma Ed25519,
//                     rotación por tamaño sin cortar la cadena, verificador).
// ============================================================

use hbb_common::{config::Config, log, sodiumoxide::crypto::sign};
use serde_json::Value;
use sha2::{Digest, Sha256};
use std::{
    fs::{self, File, OpenOptions},
    io::{BufRead, BufReader, Write},
    path::{Path, PathBuf},
    sync::Mutex,
};

/// Versión del formato de cada línea.
const FORMATO: u64 = 1;
/// Nombre del archivo del registro en la carpeta de configuración.
pub const ARCHIVO: &str = "cripto_evidencia.jsonl";
/// Hash «anterior» del primer evento de la cadena.
const GENESIS: &str = "0000000000000000000000000000000000000000000000000000000000000000";
/// Tamaño a partir del cual el archivo se archiva y se abre uno nuevo
/// (la cadena continúa en el archivo nuevo).
const TAMANO_MAXIMO: u64 = 10 * 1024 * 1024;

/// Estado de la cadena en memoria: último número y último hash.
struct Cadena {
    cargada: bool,
    secuencia: u64,
    anterior: String,
}

lazy_static::lazy_static! {
    static ref CADENA: Mutex<Cadena> = Mutex::new(Cadena {
        cargada: false,
        secuencia: 0,
        anterior: GENESIS.to_owned(),
    });
}

/// Ruta del registro en este equipo.
pub fn ruta() -> PathBuf {
    Config::path(ARCHIVO)
}

/// Serialización canónica: claves ordenadas, sin espacios. Así el hash no
/// depende del orden en que se armó el JSON.
fn canonico(v: &Value) -> String {
    match v {
        Value::Object(mapa) => {
            let mut claves: Vec<&String> = mapa.keys().collect();
            claves.sort();
            let partes: Vec<String> = claves
                .iter()
                .map(|k| {
                    format!(
                        "{}:{}",
                        serde_json::to_string(k).unwrap_or_default(),
                        canonico(&mapa[*k])
                    )
                })
                .collect();
            format!("{{{}}}", partes.join(","))
        }
        Value::Array(lista) => {
            let partes: Vec<String> = lista.iter().map(canonico).collect();
            format!("[{}]", partes.join(","))
        }
        otro => serde_json::to_string(otro).unwrap_or_default(),
    }
}

/// Contenido que se firma: todo el evento menos «hash», «firma» y «llave».
fn contenido(evento: &Value) -> Value {
    let mut copia = evento.clone();
    if let Value::Object(mapa) = &mut copia {
        mapa.remove("hash");
        mapa.remove("firma");
        mapa.remove("llave");
    }
    copia
}

/// ¿El archivo termina en salto de línea? (Si un apagón cortó la última
/// línea, el próximo evento debe empezar en una línea nueva.)
fn falta_salto_final(ruta: &Path) -> bool {
    use std::io::{Read, Seek, SeekFrom};
    let Ok(mut f) = File::open(ruta) else {
        return false;
    };
    let Ok(largo) = f.seek(SeekFrom::End(0)) else {
        return false;
    };
    if largo == 0 || f.seek(SeekFrom::End(-1)).is_err() {
        return false;
    }
    let mut ultimo = [0u8; 1];
    f.read_exact(&mut ultimo).is_ok() && ultimo[0] != b'\n'
}

fn sha256_hex(texto: &str) -> String {
    hex::encode(Sha256::digest(texto.as_bytes()))
}

/// Lee el archivo y devuelve (última secuencia, último hash, líneas
/// incompletas). Nunca modifica el archivo.
fn leer_cola(ruta: &Path) -> (u64, String, u64) {
    let Ok(archivo) = File::open(ruta) else {
        return (0, GENESIS.to_owned(), 0);
    };
    let mut secuencia = 0;
    let mut anterior = GENESIS.to_owned();
    let mut incompletas = 0;
    for linea in BufReader::new(archivo).lines() {
        let Ok(linea) = linea else {
            incompletas += 1;
            continue;
        };
        if linea.trim().is_empty() {
            continue;
        }
        match serde_json::from_str::<Value>(&linea) {
            Ok(v) => {
                let seq = v.get("seq").and_then(|s| s.as_u64());
                let hash = v.get("hash").and_then(|h| h.as_str());
                match (seq, hash) {
                    (Some(s), Some(h)) => {
                        secuencia = s;
                        anterior = h.to_owned();
                    }
                    _ => incompletas += 1,
                }
            }
            Err(_) => incompletas += 1,
        }
    }
    (secuencia, anterior, incompletas)
}

/// Si el archivo superó el tamaño máximo, lo archiva con la fecha. La cadena
/// sigue: el primer evento del archivo nuevo apunta al último del anterior.
fn rotar_si_hace_falta(ruta: &Path) {
    let Ok(meta) = fs::metadata(ruta) else {
        return;
    };
    if meta.len() < TAMANO_MAXIMO {
        return;
    }
    let sello = chrono::Utc::now().format("%Y%m%dT%H%M%SZ");
    let archivado = ruta.with_file_name(format!("cripto_evidencia_{sello}.jsonl"));
    match fs::rename(ruta, &archivado) {
        Ok(_) => log::info!("[CRIPTO] Evidencia: registro archivado en {}", archivado.display()),
        Err(e) => log::warn!("[CRIPTO] Evidencia: no se pudo archivar el registro: {e}"),
    }
}

/// Arma, firma y agrega un evento. Devuelve el hash del evento.
fn escribir(cadena: &mut Cadena, ruta: &Path, tipo: &str, datos: Value) -> Option<String> {
    let secuencia = cadena.secuencia + 1;
    let mut evento = serde_json::json!({
        "v": FORMATO,
        "seq": secuencia,
        "ts": chrono::Utc::now().to_rfc3339_opts(chrono::SecondsFormat::Millis, true),
        "equipo": Config::get_id(),
        "app": crate::VERSION,
        "evento": tipo,
        "datos": datos,
        "prev": cadena.anterior,
    });
    let hash = sha256_hex(&canonico(&contenido(&evento)));

    let (sk, pk) = Config::get_key_pair();
    let firma = match sign::SecretKey::from_slice(&sk) {
        Some(llave) => hex::encode(sign::sign_detached(hash.as_bytes(), &llave).to_bytes()),
        None => {
            log::warn!("[CRIPTO] Evidencia: el equipo no tiene llave de firma válida");
            String::new()
        }
    };
    evento["hash"] = Value::String(hash.clone());
    evento["firma"] = Value::String(firma);
    evento["llave"] = Value::String(hex::encode(&pk));

    let salto = if falta_salto_final(ruta) { "\n" } else { "" };
    let linea = format!("{salto}{}\n", canonico(&evento));
    let resultado = OpenOptions::new()
        .create(true)
        .append(true)
        .open(ruta)
        .and_then(|mut f| {
            f.write_all(linea.as_bytes())?;
            f.sync_data()
        });
    match resultado {
        Ok(_) => {
            cadena.secuencia = secuencia;
            cadena.anterior = hash.clone();
            Some(hash)
        }
        Err(e) => {
            log::warn!("[CRIPTO] Evidencia: no se pudo guardar «{tipo}»: {e}");
            None
        }
    }
}

/// Registra un evento en el registro pericial. Nunca detiene la sesión: si
/// algo falla, solo queda en el log de la app.
pub fn registrar(tipo: &str, datos: Value) {
    let ruta = ruta();
    let mut cadena = match CADENA.lock() {
        Ok(c) => c,
        Err(e) => e.into_inner(),
    };
    if !cadena.cargada {
        rotar_si_hace_falta(&ruta);
        let archivados = archivos_archivados(&ruta);
        let (mut secuencia, mut anterior, incompletas) = leer_cola(&ruta);
        // Archivo nuevo tras una rotación: la cadena sigue desde el último
        // archivo archivado.
        if secuencia == 0 {
            if let Some(ultimo) = archivados.last() {
                let (s, a, _) = leer_cola(ultimo);
                secuencia = s;
                anterior = a;
            }
        }
        cadena.secuencia = secuencia;
        cadena.anterior = anterior;
        cadena.cargada = true;
        if incompletas > 0 {
            log::warn!("[CRIPTO] Evidencia: {incompletas} línea(s) incompletas; la cadena sigue desde la última válida");
            escribir(
                &mut cadena,
                &ruta,
                "REGISTRO_INCOMPLETO",
                serde_json::json!({ "lineas_incompletas": incompletas }),
            );
        }
    } else {
        // Durante la vida de la app el archivo también puede crecer mucho.
        if fs::metadata(&ruta).map(|m| m.len() >= TAMANO_MAXIMO).unwrap_or(false) {
            rotar_si_hace_falta(&ruta);
        }
    }
    if let Some(hash) = escribir(&mut cadena, &ruta, tipo, datos) {
        log::info!(
            "[CRIPTO] Evidencia: «{tipo}» n.º {} guardado ({}…)",
            cadena.secuencia,
            &hash[..12]
        );
    }
}

/// Archivos archivados por rotación, del más antiguo al más reciente.
fn archivos_archivados(ruta: &Path) -> Vec<PathBuf> {
    let Some(carpeta) = ruta.parent() else {
        return Vec::new();
    };
    let mut lista: Vec<PathBuf> = fs::read_dir(carpeta)
        .map(|it| {
            it.filter_map(|e| e.ok().map(|e| e.path()))
                .filter(|p| {
                    p.file_name()
                        .and_then(|n| n.to_str())
                        .map(|n| n.starts_with("cripto_evidencia_") && n.ends_with(".jsonl"))
                        .unwrap_or(false)
                })
                .collect()
        })
        .unwrap_or_default();
    lista.sort();
    lista
}

/// Resultado de verificar un archivo del registro.
#[allow(dead_code)]
#[derive(Debug, PartialEq)]
pub enum Verificacion {
    /// Todo correcto: cantidad de eventos, último hash y líneas incompletas
    /// (cortadas por un apagón; quedan como evidencia, sin romper la cadena).
    Integra {
        eventos: u64,
        ultimo_hash: String,
        incompletas: u64,
    },
    /// Algo no cuadra: número de línea (desde 1) y motivo.
    Rota { linea: u64, motivo: String },
}

/// Verifica un archivo completo: hash de cada evento, cadena, secuencia y
/// firma. `anterior_inicial` es el último hash del archivo previo (o None
/// si es el primero de la cadena).
#[allow(dead_code)]
pub fn verificar(ruta: &Path, anterior_inicial: Option<&str>) -> Verificacion {
    let archivo = match File::open(ruta) {
        Ok(f) => f,
        Err(e) => {
            return Verificacion::Rota {
                linea: 0,
                motivo: format!("no se pudo abrir: {e}"),
            }
        }
    };
    let mut anterior: Option<String> = anterior_inicial.map(|s| s.to_owned());
    let mut secuencia_previa: Option<u64> = None;
    let mut eventos = 0;
    let mut incompletas = 0;
    for (i, linea) in BufReader::new(archivo).lines().enumerate() {
        let n = i as u64 + 1;
        let rota = |motivo: &str| Verificacion::Rota {
            linea: n,
            motivo: motivo.to_owned(),
        };
        let Ok(linea) = linea else {
            incompletas += 1;
            continue;
        };
        if linea.trim().is_empty() {
            continue;
        }
        // Una línea que no es JSON no contiene un evento: se cuenta como
        // incompleta (apagón) y la cadena se sigue verificando. Si alguien
        // borró o cambió un evento real, la cadena lo delata igual.
        let Ok(evento) = serde_json::from_str::<Value>(&linea) else {
            incompletas += 1;
            continue;
        };
        let campo = |k: &str| evento.get(k).and_then(|v| v.as_str()).unwrap_or("").to_owned();
        let hash = campo("hash");
        if sha256_hex(&canonico(&contenido(&evento))) != hash {
            return rota("el contenido no coincide con su hash (alterado)");
        }
        let prev = campo("prev");
        match &anterior {
            Some(a) if *a != prev => return rota("la cadena está rota (falta o sobra un evento)"),
            None if eventos == 0 && prev != GENESIS && anterior_inicial.is_none() => {
                return rota("el primer evento no empieza la cadena")
            }
            _ => {}
        }
        let seq = evento.get("seq").and_then(|s| s.as_u64()).unwrap_or(0);
        if let Some(sp) = secuencia_previa {
            if seq != sp + 1 {
                return rota("la secuencia salta o se repite");
            }
        }
        let firma_ok = (|| {
            let llave = hex::decode(campo("llave")).ok()?;
            let firma = hex::decode(campo("firma")).ok()?;
            let llave = sign::PublicKey::from_slice(&llave)?;
            let firma = sign::Signature::from_bytes(&firma).ok()?;
            Some(sign::verify_detached(&firma, hash.as_bytes(), &llave))
        })()
        .unwrap_or(false);
        if !firma_ok {
            return rota("la firma del equipo no es válida");
        }
        anterior = Some(hash);
        secuencia_previa = Some(seq);
        eventos += 1;
    }
    Verificacion::Integra {
        eventos,
        ultimo_hash: anterior.unwrap_or_else(|| GENESIS.to_owned()),
        incompletas,
    }
}

#[cfg(test)]
mod pruebas {
    use super::*;

    fn nuevo(dir: &Path) -> PathBuf {
        let _ = fs::create_dir_all(dir);
        let r = dir.join(ARCHIVO);
        let _ = fs::remove_file(&r);
        r
    }

    #[test]
    fn canonico_ordena_claves() {
        let a = serde_json::json!({"b": 1, "a": {"d": [1, 2], "c": "x"}});
        assert_eq!(canonico(&a), r#"{"a":{"c":"x","d":[1,2]},"b":1}"#);
    }

    #[test]
    fn cadena_integra_y_detecta_alteraciones() {
        let dir = std::env::temp_dir().join("cripto_evid_prueba");
        let r = nuevo(&dir);
        let mut c = Cadena { cargada: true, secuencia: 0, anterior: GENESIS.to_owned() };
        for i in 0..5 {
            escribir(&mut c, &r, "PRUEBA", serde_json::json!({"i": i, "ñ": "árbol"})).unwrap();
        }
        match verificar(&r, None) {
            Verificacion::Integra { eventos, .. } => assert_eq!(eventos, 5),
            otro => panic!("debía estar íntegra: {otro:?}"),
        }
        // Alterar un dato de la línea 3.
        let texto = fs::read_to_string(&r).unwrap();
        let mut lineas: Vec<String> = texto.lines().map(|s| s.to_owned()).collect();
        lineas[2] = lineas[2].replace("\"i\":2", "\"i\":9");
        fs::write(&r, lineas.join("\n") + "\n").unwrap();
        assert!(matches!(verificar(&r, None), Verificacion::Rota { linea: 3, .. }));
        // Borrar una línea (la 2) del original.
        let mut sin = texto.lines().map(|s| s.to_owned()).collect::<Vec<_>>();
        sin.remove(1);
        fs::write(&r, sin.join("\n") + "\n").unwrap();
        assert!(matches!(verificar(&r, None), Verificacion::Rota { linea: 2, .. }));
    }

    #[test]
    fn linea_cortada_por_apagon_no_detiene_la_cadena() {
        let dir = std::env::temp_dir().join("cripto_evid_apagon");
        let r = nuevo(&dir);
        let mut c = Cadena { cargada: true, secuencia: 0, anterior: GENESIS.to_owned() };
        escribir(&mut c, &r, "A", serde_json::json!({})).unwrap();
        let ultimo = c.anterior.clone();
        let mut f = OpenOptions::new().append(true).open(&r).unwrap();
        f.write_all(b"{\"v\":1,\"seq\":2,\"ts\"").unwrap();
        let (s, a, inc) = leer_cola(&r);
        assert_eq!((s, a.as_str(), inc), (1, ultimo.as_str(), 1));
        // El siguiente evento empieza en línea nueva y la cadena sigue.
        escribir(&mut c, &r, "B", serde_json::json!({})).unwrap();
        match verificar(&r, None) {
            Verificacion::Integra { eventos, incompletas, .. } => {
                assert_eq!((eventos, incompletas), (2, 1))
            }
            otro => panic!("debía seguir íntegra: {otro:?}"),
        }
    }

    #[test]
    fn registrar_completo_con_rotacion() {
        registrar("INICIO", serde_json::json!({"x": 1}));
        registrar("FIN", serde_json::json!({"x": 2}));
        match verificar(&ruta(), None) {
            Verificacion::Integra { eventos, .. } => assert!(eventos >= 2),
            otro => panic!("{otro:?}"),
        }
    }
}
