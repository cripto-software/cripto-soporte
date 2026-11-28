// ============================================================
// 📁 RUTA : cripto/flutter/cripto_textos_en.dart
//          (al compilar se copia a flutter/lib/cripto/cripto_textos_en.dart)
// 📌 ARCHIVO: cripto_textos_en.dart
// 📝 RESUMEN: Traducciones al inglés de los textos propios de CRIPTO
//             Support. Cada línea es: texto en español → texto en inglés.
//             Los datos variables van entre llaves y se dejan igual
//             ({id}, {telefono}…). Para otro idioma, copiar este archivo
//             (por ejemplo cripto_textos_pt.dart), traducir la columna de
//             la derecha y registrarlo en cripto_idioma.dart.
//             El texto legal en inglés es una traducción de cortesía; el
//             texto en español es el que rige (LOPDP del Ecuador).
// 👤 AUTOR   : Téc. Sup. Pablo Quichimbo — PCG SAS
// ©  Propiedad intelectual de Pablo Quichimbo. Todos los derechos reservados.
//    (Este archivo forma parte de un trabajo derivado de RustDesk,
//     distribuido bajo la licencia AGPL-3.0.)
// ------------------------------------------------------------
// Historial
//   v1.0  27/11/2026  Versión inicial.
//   v1.1  28/11/2026  Textos del modo «Soy técnico» del celular (fase 2).
//   v1.2  28/11/2026  «Activar licencia de soporte» → «Activate support license».
//   v1.3  28/11/2026  Aviso suave sin CRIPTO Pro y ventana «Hazte CRIPTO Pro».
//   v1.4  28/11/2026  Mensajes y llamada de voz durante la ayuda (celular).
// ============================================================

const Map<String, String> kCriptoTextosEn = {
  // ---------------- Idioma ----------------
  "Idioma": "Language",
  "Automático (idioma del equipo)": "Automatic (device language)",

  // ---------------- Comunes ----------------
  "CRIPTO Support": "CRIPTO Support",
  "Logo CRIPTO": "CRIPTO logo",
  "Cancelar": "Cancel",
  "Aceptar": "OK",
  "Volver": "Back",
  "Activar": "Activate",
  "Seguir": "Continue",
  "Terminar": "End",
  "Rechazar": "Decline",
  "Quitar": "Remove",
  "Agregar": "Add",
  "Nombre": "Name",
  "Técnico": "Technician",
  "Acompañante": "Companion",
  "Acompañantes": "Companions",
  "Sin nombre": "No name",
  "Número {id}": "Number {id}",
  "N.º {id}": "No. {id}",
  "Estados Unidos": "United States",
  "¿Dudas? WhatsApp 098 566 6807": "Questions? WhatsApp 098 566 6807",
  "¿Dudas? WhatsApp {telefono}": "Questions? WhatsApp {telefono}",

  // ---------------- Acompañantes (celular) ----------------
  "Hijo o hija": "Son or daughter",
  "Familiar": "Relative",
  "Amigo o amiga": "Friend",
  "Otro": "Other",
  "Dueño": "Owner",
  "Gerente": "Manager",
  "Contador": "Accountant",
  "Bodeguero": "Warehouse keeper",
  "PIN del dueño": "Owner PIN",
  "Este celular tiene el acompañamiento protegido. Escribe el PIN del dueño.":
      "This phone has protected companion settings. Enter the owner's PIN.",
  "PIN incorrecto al cambiar acompañantes": "Wrong PIN when changing companions",
  "PIN incorrecto. No se hizo ningún cambio.": "Wrong PIN. No changes were made.",
  "PIN (4 a 8 números)": "PIN (4 to 8 digits)",
  "Escribe el nombre y el número de soporte completo.":
      "Enter the name and the full support number.",
  "Acompañante agregado": "Companion added",
  "Acompañante quitado": "Companion removed",
  "Primero agrega al dueño o a quien deba acompañar.":
      "First add the owner or the person who must accompany.",
  "Crear PIN del dueño": "Create owner PIN",
  "Solo el dueño debe conocer este PIN. Sin él nadie podrá quitar el acompañamiento obligatorio.":
      "Only the owner should know this PIN. Without it, nobody can turn off mandatory companionship.",
  "Acompañamiento obligatorio activado": "Mandatory companionship turned on",
  "Acompañamiento obligatorio desactivado": "Mandatory companionship turned off",
  "Personal": "Personal",
  "Empresa": "Business",
  "¿Para qué usas CRIPTO Support?": "What do you use CRIPTO Support for?",
  "Quién de la empresa acompaña el soporte de este celular. Solo mira, nunca toca.":
      "Who from the company accompanies support on this phone. They only watch, never touch.",
  "Alguien de confianza que pueda mirar tus sesiones. Solo mira, nunca toca.":
      "Someone you trust who can watch your sessions. They only watch, never touch.",
  "Agregar persona": "Add person",
  "Cargo en la empresa": "Job title",
  "¿Quién es para ti?": "Who are they to you?",
  "Su número de CRIPTO Support": "Their CRIPTO Support number",
  "Obligatorio en cada soporte": "Required for every support session",
  "El técnico no puede entrar hasta que se conecte un acompañante de la lista. Se cambia solo con el PIN del dueño.":
      "The technician cannot connect until a companion from the list connects. It can only be changed with the owner's PIN.",
  "Historial de sesiones": "Session history",
  "Todavía no hay sesiones registradas.": "No sessions recorded yet.",

  // ---------------- Avisos (celular) ----------------
  "Antes de compartir tu pantalla": "Before you share your screen",
  "Al iniciar, el técnico de CRIPTO Software podrá ver tu pantalla para ayudarte. Tú decides cada conexión: siempre te pediremos permiso y puedes cortarla cuando quieras.":
      "Once you start, the CRIPTO Software technician will be able to see your screen to help you. You decide every connection: we will always ask for your permission and you can end it whenever you want.",
  "Cuidado con las estafas": "Beware of scams",
  "Comparte tu ID y contraseña solo con un técnico de CRIPTO Software al que tú llamaste.":
      "Share your ID and password only with a CRIPTO Software technician you called.",
  "Nunca te pediremos claves del banco, códigos que te lleguen por mensaje ni dinero.":
      "We will never ask for your bank passwords, codes sent to you by text message, or money.",
  "Si alguien te llama diciendo ser del banco, de la policía u otra empresa y te pide usar esta app, cuelga.":
      "If someone calls claiming to be from the bank, the police or another company and asks you to use this app, hang up.",
  "Soporte oficial: {correo} · {telefono}": "Official support: {correo} · {telefono}",
  "No volver a mostrar": "Don't show again",
  "Entiendo ({n})": "I understand ({n})",
  "Entiendo, iniciar": "I understand, start",
  "Permiso de control remoto": "Remote control permission",
  "CRIPTO Support usa el servicio de Accesibilidad de Android solo para que el técnico pueda tocar y escribir en tu pantalla durante una sesión de soporte que tú aceptaste.":
      "CRIPTO Support uses the Android Accessibility service only so the technician can tap and type on your screen during a support session you accepted.",
  "Funciona solo mientras la sesión está activa, y tú puedes cortarla en cualquier momento.":
      "It only works while the session is active, and you can end it at any time.",
  "No lee tus mensajes ni contraseñas, y no recopila datos en segundo plano.":
      "It does not read your messages or passwords, and it does not collect data in the background.",
  "No se usa para guardar ni compartir con terceros lo que aparece en tu pantalla.":
      "It is not used to save or share what appears on your screen with third parties.",
  "Al pulsar «Aceptar y abrir Ajustes», busca «CRIPTO Support Control» y actívalo.":
      "After tapping “Accept and open Settings”, find “CRIPTO Support Control” and turn it on.",
  "Aceptar y abrir Ajustes": "Accept and open Settings",

  // ---------------- Inicio (celular) ----------------
  "Pidió ayuda": "Asked for help",
  "¿Terminar la ayuda?": "End the help session?",
  "Se desconectará a todos y nadie podrá ver tu pantalla.":
      "Everyone will be disconnected and nobody will be able to see your screen.",
  "Terminó la ayuda": "Help session ended",
  "Sacó a una persona de la sesión": "Removed a person from the session",
  "Hola, necesito ayuda. Mi número de CRIPTO Support es {id}":
      "Hi, I need help. My CRIPTO Support number is {id}",
  "Opciones": "Options",
  "Persona de confianza": "Trusted person",
  "Aviso de privacidad": "Privacy notice",
  "Más opciones": "More options",
  "¿Necesitas ayuda con tu celular?": "Need help with your phone?",
  "Toca el botón y dile el número que aparece a tu técnico de CRIPTO.":
      "Tap the button and tell your CRIPTO technician the number that appears.",
  "Pedir ayuda": "Get help",
  "Iniciar soporte remoto": "Start remote support",
  "Nadie puede entrar sin que tú lo aceptes. Puedes cortar la ayuda cuando quieras.":
      "Nobody can connect unless you accept. You can end the help session whenever you want.",
  "Un servicio de ": "A service by ",
  "CRIPTO Software": "CRIPTO Software",
  " · pc-green.com": " · pc-green.com",
  "Dile este número a tu técnico:": "Tell your technician this number:",
  "Tu número de soporte": "Your support number",
  "Enviar por WhatsApp": "Send via WhatsApp",
  "Cuando el técnico se conecte, te preguntaremos si lo aceptas.":
      "When the technician connects, we will ask whether you accept.",
  "Te están viendo": "They can see your screen",
  "Solo mira": "Only watching",
  "Puede controlar tu celular": "Can control your phone",
  "Sacar": "Remove",
  "Permitir que el técnico toque mi pantalla": "Allow the technician to touch my screen",
  "Solo si el técnico te lo pide. Mientras tanto él solo puede mirar y guiarte.":
      "Only if the technician asks you to. Until then, they can only watch and guide you.",
  "Para escribir una clave, pide al técnico que espere. En Android 15 o superior las claves se ocultan solas. Nunca dictes claves.":
      "To type a password, ask the technician to wait. On Android 15 or later, passwords are hidden automatically. Never read passwords aloud.",
  "Terminar ayuda": "End help",
  "Soporte de CRIPTO Software": "CRIPTO Software support",
  "Esperando al técnico…": "Waiting for the technician…",
  "Soporte en curso": "Support in progress",

  // ---------------- Solicitud de conexión (celular) ----------------
  "Quiere pasar archivos a tu celular.": "Wants to send files to your phone.",
  "Quiere abrir una terminal en tu celular.": "Wants to open a terminal on your phone.",
  "Quiere ver tu cámara.": "Wants to see your camera.",
  "Quiere ver tu pantalla. ¿Cómo lo dejas entrar?":
      "Wants to see your screen. How do you want to let them in?",
  "Aceptado como técnico": "Accepted as technician",
  "Aceptado como acompañante (solo mira)": "Accepted as companion (watch only)",
  "Conexión rechazada": "Connection declined",
  "Primero debe conectarse un acompañante de tu lista (obligatorio).":
      "A companion from your list must connect first (required).",
  "Puede ver y controlar mi celular.": "Can see and control my phone.",
  "Solo puede mirar.": "Can only watch.",
  "Solo puede mirar, no toca nada.": "Can only watch, never touches anything.",
  "Si no conoces a esta persona, toca «Rechazar». CRIPTO nunca te pedirá claves del banco. Soporte oficial: {telefono}.":
      "If you don't know this person, tap “Decline”. CRIPTO will never ask for your bank passwords. Official support: {telefono}.",

  // ---------------- Privacidad (LOPDP) ----------------
  "Sin consentimiento no hay soporte": "No consent, no support",
  "Para darte soporte remoto necesitamos tu autorización. Puedes volver a abrir la app cuando quieras y aceptar.":
      "We need your authorization to give you remote support. You can open the app again at any time and accept.",
  "Salir de la app": "Exit the app",
  "Privacidad": "Privacy",
  "Tu privacidad es importante": "Your privacy matters",
  "Antes de usar CRIPTO Support, lee cómo cuidamos tus datos personales, según la Ley Orgánica de Protección de Datos Personales del Ecuador (LOPDP).":
      "Before using CRIPTO Support, read how we protect your personal data under Ecuador's Organic Law on Personal Data Protection (LOPDP).",
  "¿Quién es el responsable?": "Who is responsible?",
  "{responsable}, RUC {ruc}. {direccion}. Correo: {correo}.":
      "{responsable}, Tax ID (RUC) {ruc}. {direccion}. Email: {correo}.",
  "¿Qué datos usamos?": "What data do we use?",
  "Solo durante una sesión de soporte que tú aceptes: la imagen de tu pantalla, el control remoto si lo autorizas, los archivos que decidas compartir, el número de identificación (ID) de la app, el modelo de tu celular y la dirección de conexión (IP).":
      "Only during a support session you accept: the image of your screen, remote control if you authorize it, the files you choose to share, the app's identification number (ID), your phone model and your connection address (IP).",
  "¿Para qué los usamos?": "What do we use it for?",
  "Únicamente para darte soporte técnico: instalar, configurar o revisar aplicaciones cuando tú lo pides, y para capacitarte.":
      "Only to give you technical support: installing, configuring or checking applications when you ask, and to train you.",
  "Tú aceptas cada conexión con un toque. Si quieres, puedes dejar entrar a un acompañante (por ejemplo tu hijo o el dueño de tu empresa): solo puede mirar, nunca controla, y queda registrado quién entró y cuándo.":
      "You accept every connection with one tap. If you want, you can let a companion in (for example your child or your company's owner): they can only watch, never control, and who connected and when is recorded.",
  "Servidor en otro país": "Server in another country",
  "El servidor que conecta tu celular con el técnico está contratado con {proveedor} y se encuentra en {pais}. Ahí solo pasan los datos de conexión (ID, IP, fecha y hora); la imagen de tu pantalla viaja cifrada y no se guarda en el servidor. Al aceptar, autorizas esta transferencia internacional.":
      "The server that connects your phone with the technician is provided by {proveedor} and is located in {pais}. Only connection data (ID, IP, date and time) goes through it; the image of your screen travels encrypted and is not stored on the server. By accepting, you authorize this international transfer.",
  "Grabación de la sesión (opcional)": "Session recording (optional)",
  "Antes de cada sesión el técnico te preguntará si deseas grabarla. Si no aceptas, no se graba. Si aceptas, la grabación se guarda {dias} días como respaldo para ti y para nosotros, y luego se elimina.":
      "Before each session the technician will ask whether you want it recorded. If you don't accept, it is not recorded. If you accept, the recording is kept for {dias} days as a backup for you and for us, and then deleted.",
  "Lo que nunca hacemos": "What we never do",
  "No vendemos ni compartimos tus datos con terceros. No entramos a tu celular sin que aceptes cada conexión. Nunca te pediremos claves del banco, códigos que te lleguen por mensaje ni dinero.":
      "We do not sell or share your data with third parties. We never access your phone without you accepting each connection. We will never ask for your bank passwords, codes sent to you by text message, or money.",
  "Si no aceptas": "If you don't accept",
  "Aceptar es voluntario. Si no aceptas, no podrás usar la app ni recibir soporte remoto, pero puedes recibir ayuda por teléfono, correo o de forma presencial. No tomamos decisiones automáticas ni hacemos perfiles con tus datos: siempre te atiende una persona.":
      "Accepting is voluntary. If you don't accept, you won't be able to use the app or receive remote support, but you can get help by phone, email or in person. We make no automated decisions and do not profile you with your data: a person always assists you.",
  "Tus derechos": "Your rights",
  "Puedes pedir acceso, rectificación y actualización, eliminación, oposición, portabilidad y suspensión del tratamiento de tus datos escribiendo a {correo} o llamando al {telefono}. Es gratis y te respondemos en máximo 15 días. También puedes acudir a la Superintendencia de Protección de Datos Personales.":
      "You can request access, rectification and update, deletion, objection, portability and suspension of the processing of your data by writing to {correo} or calling {telefono}. It is free and we reply within 15 days at most. You can also contact Ecuador's Personal Data Protection Superintendency.",
  "Retirar tu consentimiento": "Withdrawing your consent",
  "Puedes retirarlo en cualquier momento escribiéndonos o desinstalando la app.":
      "You can withdraw it at any time by writing to us or uninstalling the app.",
  "Leer la política de privacidad completa": "Read the full privacy policy",
  "He leído este aviso y la política de privacidad, y acepto que PCG S.A.S. trate mis datos personales para darme soporte técnico, incluida su transferencia al servidor en {pais}.":
      "I have read this notice and the privacy policy, and I agree that PCG S.A.S. may process my personal data to give me technical support, including its transfer to the server in {pais}.",
  "No acepto": "I don't accept",
  "Acepto": "I accept",

  // ---------------- Bienvenida e instalación (Windows) ----------------
  "Bienvenido a CRIPTO Support": "Welcome to CRIPTO Support",
  "Soporte remoto de PCG SAS, Quito – Ecuador": "Remote support by PCG SAS, Quito – Ecuador",
  "Su seguridad es nuestra prioridad. Cumplimos la Ley Orgánica de Protección de Datos Personales: nadie puede ver ni controlar su equipo sin que usted lo acepte, y usted puede terminar la sesión cuando quiera.":
      "Your security is our priority. We comply with Ecuador's Personal Data Protection Law: nobody can see or control your computer unless you accept, and you can end the session whenever you want.",
  "Instale CRIPTO Support para tener acceso directo en el escritorio y recibir soporte incluso después de reiniciar el equipo.":
      "Install CRIPTO Support to get a desktop shortcut and receive support even after restarting your computer.",
  "He leído y acepto los ": "I have read and accept the ",
  "Términos de uso": "Terms of use",
  " y la ": " and the ",
  "Política de privacidad": "Privacy policy",
  "Marque la casilla para continuar.": "Check the box to continue.",
  "Instalar ahora": "Install now",
  "Usar sin instalar": "Use without installing",
  "Aceptar y continuar": "Accept and continue",

  // ---------------- Licencia de técnico (Windows) ----------------
  "Licencia de técnico activa": "Technician license active",
  "Activar licencia de soporte": "Activate support license",
  "Escriba el código completo: CRS-XXXX-XXXX-XXXX.": "Enter the full code: CRS-XXXX-XXXX-XXXX.",
  "Escriba el nombre del técnico.": "Enter the technician's name.",
  "Respuesta incompleta del servidor.": "Incomplete response from the server.",
  "No se pudo activar la licencia ({codigo}).": "The license could not be activated ({codigo}).",
  "No se pudo conectar con CRIPTO. Revise su internet e intente de nuevo.":
      "Could not connect to CRIPTO. Check your internet connection and try again.",
  "Escriba el código de licencia que le entregó CRIPTO. La licencia queda activada solo en este equipo.":
      "Enter the license code CRIPTO gave you. The license is activated on this computer only.",
  "Código de licencia": "License code",
  "Nombre del técnico": "Technician's name",
  "Nombre y apellido": "First and last name",
  "Correo (opcional)": "Email (optional)",

  // ---------------- Panel del técnico (Windows) ----------------
  "¿El cliente aceptó la grabación?": "Did the customer accept the recording?",
  "Antes de grabar, pregunta al cliente si acepta que esta sesión quede grabada. La grabación se guarda en este computador por 90 días y luego se elimina. Si no acepta, la sesión continúa sin grabar.":
      "Before recording, ask the customer whether they accept that this session be recorded. The recording is kept on this computer for 90 days and then deleted. If they don't accept, the session continues without recording.",
  "No aceptó": "Did not accept",
  "Sí, aceptó: grabar": "Yes, accepted: record",
  "Dar soporte": "Give support",
  "Pide al cliente el número que aparece en su CRIPTO Support, escríbelo abajo y pulsa Conectar.":
      "Ask the customer for the number shown in their CRIPTO Support, type it below and click Connect.",
  "Ver y controlar el equipo": "See and control the computer",
  "Solo mirar, sin tocar nada": "Watch only, without touching anything",

  // ---------------- Funciones Pro (Windows) ----------------
  "La llamada de voz es una función Pro": "Voice calls are a Pro feature",
  "La transferencia de archivos es una función Pro": "File transfer is a Pro feature",
  "La grabación de la sesión es una función Pro": "Session recording is a Pro feature",
  "Grabar la sesión (función Pro)": "Record the session (Pro feature)",
  "Llamada de voz con el cliente durante el soporte": "Voice calls with the customer during support",
  "Envío y recepción de archivos con el equipo del cliente":
      "Send and receive files with the customer's computer",
  "Grabación de la sesión (con el permiso del cliente)":
      "Session recording (with the customer's permission)",
  "Registro de cada sesión con la hora del servidor": "Log of every session with the server time",
  "Soporte prioritario por WhatsApp": "Priority support via WhatsApp",
  "Puede seguir dando soporte sin interrupciones. Para usar esta función active su licencia de técnico CRIPTO Pro.":
      "You can keep giving support without interruption. To use this feature, activate your CRIPTO Pro technician license.",
  "CRIPTO Pro incluye:": "CRIPTO Pro includes:",
  "Seguir sin Pro": "Continue without Pro",
  "Conocer CRIPTO Pro": "Learn about CRIPTO Pro",
  "Hola, quiero la licencia CRIPTO Pro para técnicos.":
      "Hi, I would like the CRIPTO Pro technician license.",

  // ---------------- Publicidad (Windows) ----------------
  "Hola, necesito información o ayuda con CRIPTO.": "Hi, I need information or help with CRIPTO.",
  "CRIPTO ERP · Supermercados y tiendas": "CRIPTO ERP · Supermarkets and stores",
  "Vende rápido y factura al instante": "Sell fast and invoice instantly",
  "Punto de venta con lector y balanza": "Point of sale with scanner and scale",
  "Inventario y kardex en tiempo real": "Real-time inventory and stock ledger",
  "Facturación electrónica lista para el SRI": "Electronic invoicing ready for the SRI",
  "CRIPTO ERP · Clínicas y consultorios": "CRIPTO ERP · Clinics and medical offices",
  "Tu consulta ordenada de principio a fin": "Your practice organized from start to finish",
  "Agenda de citas y pacientes": "Appointments and patients",
  "Historia clínica y receta": "Medical records and prescriptions",
  "Facturación de consultas y servicios": "Billing for consultations and services",
  "CRIPTO ERP · Repuestos y ferreterías": "CRIPTO ERP · Auto parts and hardware stores",
  "Encuentra cada pieza en segundos": "Find every part in seconds",
  "Catálogo con fotos y códigos": "Catalog with photos and codes",
  "Existencias por bodega": "Stock by warehouse",
  "Compras, retenciones y ATS": "Purchases, withholdings and ATS",
  "CRIPTO ERP · Restaurantes": "CRIPTO ERP · Restaurants",
  "Mesas, comandas y caja bajo control": "Tables, orders and cash register under control",
  "Pedidos por mesa": "Orders by table",
  "Recibo térmico y factura": "Thermal receipt and invoice",
  "Cierre de caja diario": "Daily cash closing",
  "PCGreen · Equipos de punto de venta": "PCGreen · Point-of-sale equipment",
  "Todo el equipo para tu caja": "Everything for your checkout",
  "Impresoras térmicas y lectores": "Thermal printers and scanners",
  "Cajones de dinero y balanzas": "Cash drawers and scales",
  "Instalación y configuración incluidas": "Installation and setup included",
  "PCGreen · Licencias originales": "PCGreen · Genuine licenses",
  "Software legal y protegido": "Legal, protected software",
  "Antivirus para PC y celular": "Antivirus for PC and phone",
  "Microsoft Office y Windows": "Microsoft Office and Windows",
  "Instalación por soporte remoto": "Installation via remote support",
  "Ver más en pc-green.com →": "See more at pc-green.com →",
  "Soporte y ventas por WhatsApp": "Support and sales via WhatsApp",
  "El sistema de los negocios que crecen en Ecuador": "The system for growing businesses in Ecuador",
  "Gracias por usar CRIPTO Support": "Thank you for using CRIPTO Support",
  "¿Tu negocio todavía factura a mano?": "Is your business still invoicing by hand?",
  "Factura electrónica autorizada por el SRI": "SRI-authorized electronic invoicing",
  "Inventario, compras y contabilidad al día": "Inventory, purchases and accounting up to date",
  "Soporte técnico incluido con CRIPTO Support": "Technical support included with CRIPTO Support",
  "Quiero conocerlo": "Tell me more",
  "Ahora no": "Not now",

  // ---------------- Modo técnico (celular) ----------------
  "Soy técnico": "I am a technician",
  "Modo técnico": "Technician mode",
  "Hola, quiero ser técnico de CRIPTO Support.":
      "Hi, I would like to become a CRIPTO Support technician.",
  "Escribe el número completo del cliente.": "Enter the customer's full number.",
  "Ese es el número de este celular. Escribe el del cliente.":
      "That is this phone's number. Enter the customer's number.",
  "¿Cerrar la licencia en este celular?": "Remove the license from this phone?",
  "Este celular dejará de dar soporte como técnico. Podrás activarla de nuevo con tu código.":
      "This phone will stop giving support as a technician. You can activate it again with your code.",
  "Cerrar licencia": "Remove license",
  "Licencia cerrada en este celular.": "License removed from this phone.",
  "¿Eres técnico de CRIPTO?": "Are you a CRIPTO technician?",
  "El modo técnico permite dar soporte desde este celular a otros celulares y computadoras. Es solo para el equipo de PCG S.A.S. y técnicos registrados con licencia CRIPTO Pro.":
      "Technician mode lets you give support from this phone to other phones and computers. It is only for the PCG S.A.S. team and registered technicians with a CRIPTO Pro license.",
  "Por seguridad, los equipos de los clientes solo aceptan a técnicos con licencia válida. Cada conexión queda registrada.":
      "For security, customers' devices only accept technicians with a valid license. Every connection is recorded.",
  "Quiero ser técnico (WhatsApp)": "I want to be a technician (WhatsApp)",
  "Si solo necesitas ayuda, vuelve y toca «Pedir ayuda».":
      "If you only need help, go back and tap “Get help”.",
  "Conectarme como": "Connect as",
  "Número del cliente": "Customer's number",
  "Conectar": "Connect",
  "Conectando…": "Connecting…",
  "El cliente debe aceptar la conexión en su equipo. Cada sesión queda registrada.":
      "The customer must accept the connection on their device. Every session is recorded.",
  "Recientes": "Recent",
  "Todavía no te has conectado a ningún equipo.": "You haven't connected to any device yet.",
  "Cerrar mi licencia en este celular": "Remove my license from this phone",
  "Al activar, acepta los Términos de uso para técnicos de CRIPTO Support.":
      "By activating, you accept the CRIPTO Support Terms of use for technicians.",

  // ---------------- Sin CRIPTO Pro (aviso suave) ----------------
  "Para dar soporte desde el celular se necesita CRIPTO Pro. Puede activarlo aquí mismo o pedirlo por WhatsApp al 098 566 6807.":
      "Giving support from a phone requires CRIPTO Pro. You can activate it right here or request it on WhatsApp at +593 98 566 6807.",
  "Para dar soporte a celulares se necesita CRIPTO Pro. Puede activarlo aquí mismo o pedirlo por WhatsApp al 098 566 6807.":
      "Supporting phones requires CRIPTO Pro. You can activate it right here or request it on WhatsApp at +593 98 566 6807.",
  "Hacerme Pro": "Go Pro",
  "Hazte CRIPTO Pro": "Get CRIPTO Pro",
  "Con CRIPTO Pro puede dar soporte a celulares, hacer llamadas, pasar archivos y grabar las sesiones. Si ya tiene su código, actívelo ahora.":
      "With CRIPTO Pro you can support phones, make calls, transfer files and record sessions. If you already have your code, activate it now.",
  "Quiero CRIPTO Pro": "I want CRIPTO Pro",
  "Ya tengo mi código": "I have my code",
  "Hola, quiero CRIPTO Pro para dar soporte.": "Hi, I would like CRIPTO Pro to give support.",

  // ---------------- Mensajes y llamada (celular) ----------------
  "Mensajes": "Messages",
  "Mensajes con el técnico": "Messages with the technician",
  "En llamada": "On a call",
  "Colgar": "Hang up",
};
