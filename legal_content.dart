import '../../core/brand.dart';

const legalPolicyVersion = '2026-12-11.2';
const legalEffectiveDate = '11 de diciembre de 2026';
const legalContactEmail = 'alzaappofficial@gmail.com';

class LegalSection {
  const LegalSection(this.title, this.paragraphs);

  final String title;
  final List<String> paragraphs;
}

const privacySections = [
  LegalSection('Quién es responsable', [
    '${Brand.name} es un mercado para conectar estudiantes y profesores en Cochabamba, Bolivia.',
    'Para consultas de privacidad o para ejercer tus derechos, escribe a $legalContactEmail.',
  ]),
  LegalSection('Datos que recogemos', [
    'Cuenta: nombre, correo electrónico, rol (estudiante o profesor) y la contraseña, que se guarda en Amazon Cognito. Si usas el inicio de sesión con Google o Apple, cuando esté disponible, recibimos el identificador, el nombre y el correo que esos proveedores nos envíen.',
    'Perfil de estudiante: edad, ciudad y zona que declaras, áreas y temas de interés, presupuesto y preferencias de búsqueda.',
    'Perfil de profesor: nombre público, foto, galería de fotos, video corto si lo subes, descripción, experiencia, temas, certificaciones y las fotos de certificados que subas, zona, horario, rango de precio en bolivianos y tu número de WhatsApp. Una cuenta puede tener hasta tres fichas, una por área.',
    'Uso de la app: favoritos, reseñas, reportes y bloqueos, y eventos como visitas a perfiles, toques en el botón de WhatsApp, y las impresiones, clics y omisiones de anuncios. Estos eventos se asocian a tu cuenta cuando tienes sesión iniciada.',
    'Cuenta de profesor activa: la fecha en que empieza y vence tu periodo visible, si pediste activarla o renovarla, y quién del equipo la habilitó o deshabilitó y cuándo.',
    'En tu dispositivo guardamos preferencias locales, como el sonido, el modo oscuro y tus decisiones de consentimiento.',
    'Verificación de identidad: foto del frente y del reverso de tu carnet, tres fotos de tu rostro, el resultado de la comparación facial y el resultado de la revisión. Recibimos el número del carnet para calcular una huella criptográfica. Consulta «Verificación de identidad y datos biométricos».',
    'No recogemos tu ubicación por GPS. La zona o ciudad es un dato que tú declaras. No accedemos a tus contactos, micrófono ni a tu galería de fotos, salvo las imágenes que elijas subir.',
  ]),
  LegalSection('Para qué usamos tus datos', [
    'Usamos tus datos para crear y proteger tu cuenta, mostrarte perfiles según tus intereses y zona, publicar tu perfil si eres profesor, guardar tus favoritos, permitir reseñas y atender reportes.',
    'Si eres profesor, también los usamos para controlar el periodo en que tu perfil está activo, avisarte antes de que venza y atender tus pedidos de activación o renovación.',
    'Si activas el filtro de presupuesto, tu monto oculta de las listas las fichas cuyo precio inicial lo supera.',
    'Las visitas a una ficha deciden el «Destacado» de cada semana: cuentan las personas distintas que la vieron la semana anterior.',
    'También los usamos para medir cuántas veces se ve un perfil o se toca el botón de WhatsApp (el profesor ve esas cifras agregadas), detectar abusos y fraude, y mejorar la app.',
    'No vendemos tus datos ni los usamos para decisiones automáticas con efectos legales sobre ti. La verificación de identidad no se aprueba de forma automática: la decide una persona.',
  ]),
  LegalSection('Base y consentimiento', [
    'Al crear la cuenta confirmas que tienes 18 años o más y aceptas los Términos y esta política. Tratamos los datos de cuenta y perfil porque son necesarios para prestar el servicio que pides.',
    'Pedimos consentimiento aparte para el uso adicional de tus datos y para la publicidad personalizada. Ambos son opcionales y puedes cambiarlos desde Perfil. Si no los aceptas, sigues viendo anuncios sin personalizar.',
    'Pedimos un consentimiento expreso e independiente para la verificación de identidad. Puedes seguir como estudiante y conservar tu ficha de profesor como borrador. Publicar la ficha o escribir reseñas requiere que se apruebe tu identidad.',
  ]),
  LegalSection('Verificación de identidad y datos biométricos', [
    'Los datos de tu carnet y de tu rostro son datos sensibles. Con tu consentimiento expreso, comprobamos la identidad de quien publica como profesor o escribe reseñas. La verificación se hace una vez por cuenta y vale para ambos roles.',
    'Cómo funciona: la app detecta tus gestos con Google ML Kit dentro de tu teléfono, sin enviar video. Luego sube a un almacén privado las imágenes del carnet y tres capturas de tu rostro. Amazon Rekognition compara cada captura con la cara del carnet y devuelve un puntaje de similitud. Una persona autorizada por nosotros revisa las imágenes y el puntaje y aprueba o rechaza. Nada se aprueba de forma automática.',
    'No usamos estos datos para publicidad, perfilado ni ningún otro fin, y no los vendemos ni los compartimos con otros usuarios. Solo los ve el revisor autorizado. El profesor verificado muestra únicamente la insignia, no sus imágenes.',
    'El número que escribes se usa para calcular una huella criptográfica que permite detectar carnets repetidos y comprobar el número leído por el revisor. No guardamos el número como texto. La huella de un carnet aprobado se conserva mientras la verificación siga vigente.',
    'La revisión se realiza en un panel interno de acceso restringido con enlaces a las fotos que caducan a los cinco minutos. Cada envío genera un aviso al equipo con un enlace al panel, sin datos del carnet ni fotos. Intentamos borrar las imágenes al decidir y el almacén las retira por caducidad. El plazo de revisión termina a los cinco días y el almacén puede tardar hasta dos días más en borrarlas. También conservamos el resultado, las fechas, los puntajes, quién revisó y el motivo de rechazo, si lo hubo.',
    'Si el rechazo o el resultado te parece incorrecto, escríbenos a $legalContactEmail. Puedes retirar tu consentimiento en cualquier momento; esto no afecta lo ya tratado y puede impedir que mantengas la verificación.',
  ]),
  LegalSection('Con quién compartimos datos', [
    'Otros usuarios. Tu perfil de profesor es visible en el catálogo: nombre público, fotos, descripción, temas, certificaciones y sus fotos, ciudad, zona, rango de precio y reseñas. Si eres estudiante, tu nombre aparece junto a las reseñas que escribas y el profesor reseñado puede verlas, responderlas y reportarlas. Tu perfil de estudiante no aparece en el catálogo.',
    'WhatsApp. El número de WhatsApp de un profesor no aparece en su ficha. Solo se entrega, a quien tiene sesión iniciada, dentro del enlace de WhatsApp que se abre al tocar el botón de contacto. Al tocarlo sales de la app: WhatsApp (Meta) trata la conversación con sus propias políticas, y el profesor verá tu número y tu perfil de WhatsApp. Registramos que tocaste el botón.',
    'Proveedores de infraestructura. Usamos Amazon Web Services (AWS) para autenticación (Cognito), base de datos, almacenamiento y entrega de archivos, y reconocimiento facial (Rekognition). Actúan por encargo nuestro. Google ML Kit se ejecuta dentro de tu teléfono.',
    'Equipo de ${Brand.name}. Cuando un profesor pide activar o renovar su cuenta, avisamos por correo al equipo con su nombre y un enlace a la página interna donde se habilita (el aviso se envía con Amazon SNS). Si además escribe al WhatsApp del equipo, esa conversación se rige por las condiciones de WhatsApp.',
    'Anuncios. Las campañas que se muestran en la app son gestionadas por nosotros. Hoy no hay una red publicitaria de terceros. Si la incorporamos, actualizaremos esta política y pediremos tu consentimiento antes.',
    'Obligaciones legales. Podemos entregar datos a una autoridad competente cuando una norma o una orden válida lo exijan.',
    'Las fotos de perfil, de galería y de certificados se sirven mediante enlaces de nuestro almacén. Quien conozca el enlace de una foto puede verla.',
  ]),
  LegalSection('Reseñas', [
    'Puedes reseñar a un profesor cuya ficha está publicada si tu identidad está aprobada, tocaste su botón de WhatsApp con tu sesión y pasaron al menos 48 horas desde el primer toque. Hay una reseña por persona y ficha, y un máximo de 3 reseñas por cuenta cada 7 días.',
    'La reseña pública muestra tu nombre, la calificación, el comentario y la fecha. Revisamos los reportes de reseñas y podemos ocultarlas si incumplen los Términos. La calificación promedio se muestra desde la tercera reseña.',
  ]),
  LegalSection('Ubicación', [
    'No usamos GPS ni el permiso de ubicación. Usamos la ciudad y la zona que tú declaras, para mostrarte perfiles cercanos o indicar dónde enseña un profesor.',
  ]),
  LegalSection('Cuánto tiempo guardamos los datos', [
    'Cuenta y perfil: mientras la cuenta esté activa. Fotos, galería y archivos que subiste: mientras exista tu perfil.',
    'Cuenta de profesor que vence: no borramos nada. Tu perfil y tus datos se conservan, solo dejan de mostrarse a los estudiantes hasta que la cuenta vuelva a estar activa o la elimines.',
    'Verificación de identidad: las imágenes, hasta la decisión o como máximo 7 días, como se explicó. El resultado y sus fechas se conservan mientras tu cuenta exista.',
    'Eventos de uso: se asocian a tu cuenta mientras exista. Al eliminarla, el vínculo con tu cuenta se rompe y pueden quedar como estadísticas sin identificarte.',
    'Registros técnicos: se conservan 14 días. Copias de seguridad de la base de datos: hasta 7 días, tras los cuales se descartan las que contienen datos ya eliminados.',
  ]),
  LegalSection('Eliminar tu cuenta', [
    'Puedes eliminarla tú mismo en la app: Perfil, Ajustes, «Eliminar cuenta». Al confirmarlo borramos tu perfil y los datos que dependen de él (favoritos, reseñas que escribiste, preferencias y consentimientos), tus fotos y archivos, y tu usuario de acceso en Cognito.',
    'Si no puedes entrar a la app, escribe a $legalContactEmail desde el correo de tu cuenta.',
    'Conservamos solo un identificador interno de la cuenta eliminada, para impedir que un acceso antiguo la reactive, y lo que la ley nos obligue a guardar.',
  ]),
  LegalSection('Tus derechos y cómo ejercerlos', [
    'Puedes ver y corregir tus datos desde tu perfil, y pedir acceso, rectificación, eliminación, oposición o retirar tu consentimiento. La Constitución Política del Estado reconoce la protección de la intimidad y la privacidad y la acción de protección de privacidad ante los jueces.',
    'Escribe a $legalContactEmail. Podemos pedirte datos razonables para confirmar que eres tú. Respondemos lo antes posible.',
  ]),
  LegalSection('Menores de edad', [
    'La app es solo para personas de 18 años o más. No recogemos a sabiendas datos de menores. Si detectamos una cuenta de un menor, la suspenderemos y eliminaremos sus datos. Si sabes de un caso, escríbenos.',
  ]),
  LegalSection('Seguridad', [
    'Las conexiones usan cifrado, los archivos se almacenan cifrados, el almacén de identidad es privado y el acceso a los datos está restringido por permisos. Ningún sistema es infalible: no podemos garantizar seguridad absoluta. Si ocurre un incidente que te afecte, te avisaremos.',
    'Cuida tu contraseña y no la compartas.',
  ]),
  LegalSection('Transferencia internacional', [
    'Tus datos se almacenan y tratan en servidores de AWS en Estados Unidos (región de Virginia del Norte), fuera de Bolivia. Al usar la app aceptas esta transferencia. Elegimos un proveedor con medidas de seguridad reconocidas.',
  ]),
  LegalSection('Cambios en esta política', [
    'Publicaremos la versión vigente en la app con su fecha. Si el cambio es importante, te avisaremos y te pediremos aceptar de nuevo antes de seguir. Versión vigente: $legalPolicyVersion.',
  ]),
];

const termsSections = [
  LegalSection('Qué es ${Brand.name} y aceptación', [
    '${Brand.name} es un mercado para conectar estudiantes con profesores, academias e institutos en Cochabamba, Bolivia.',
    'Al crear una cuenta declaras que tienes 18 años o más y aceptas estos Términos y la Política de privacidad. Para consultas o reportes escribe a $legalContactEmail.',
  ]),
  LegalSection('Somos un intermediario', [
    '${Brand.name} solo facilita el encuentro. No es parte de las clases ni de los acuerdos entre estudiantes y profesores, no cobra por ellas, no recibe pagos por ellas y no garantiza su calidad, disponibilidad, resultados ni las credenciales que cada profesor declare.',
    'Los profesores, academias e institutos son independientes y no son empleados de ${Brand.name}. Antes de contratar, comprueba las condiciones y la idoneidad de quien enseña.',
    'La insignia de verificado indica que una persona revisó que quien publica coincide con su carnet. No certifica que enseñe bien ni que el carnet sea auténtico.',
  ]),
  LegalSection('Precios y pagos', [
    'El rango de precio de cada perfil es orientativo. El precio final, los paquetes, los pagos, las cancelaciones y los reembolsos se acuerdan en privado entre estudiante y profesor, fuera de la app. ${Brand.name} no interviene en ellos.',
    'El contacto se hace por WhatsApp. Al tocar el botón sales de la app y la conversación se rige por las condiciones de WhatsApp.',
  ]),
  LegalSection('Cuenta de profesor: mes gratis y renovación', [
    'Para publicar tu ficha de profesor debes enviar la verificación de identidad, esperar la aprobación y tener al menos 3 fotos en su galería. Puedes guardar un borrador y retomar el proceso. Si rechazamos el envío, te mostramos el motivo y puedes reenviar las fotos.',
    'Al empezar como profesor tienes un primer mes gratis en que tu perfil puede aparecer en el catálogo. Se da una sola vez por cuenta. Si tu identidad todavía no está aprobada, el mes empieza a contar cuando se aprueba.',
    'Te avisamos en la app durante los 3 días antes de que venza. Al vencer, tu perfil deja de mostrarse a los estudiantes, pero no borramos nada: tus datos, fotos y reseñas se conservan.',
    'Para volver a aparecer pide la activación o la renovación desde la app. El equipo de ${Brand.name} la revisa y, si corresponde, la habilita por un mes más. Antes de habilitarla te diremos las condiciones, incluido el precio si lo tiene. No te cobraremos nada sin que lo aceptes.',
    'Podemos deshabilitar una cuenta de profesor si incumple estos Términos. Puedes eliminar tu cuenta cuando quieras.',
  ]),
  LegalSection('Tu cuenta y conducta', [
    'Da datos veraces, mantenlos al día, protege tu contraseña y avísanos si notas un uso que no reconoces. Eres responsable de lo que ocurra en tu cuenta.',
    'Está prohibido suplantar a otra persona, acosar, discriminar, amenazar, enviar spam, ofrecer servicios ilegales o engañosos, publicar datos de otros sin permiso, intentar saltarte la verificación de identidad o interferir con la seguridad de la app.',
  ]),
  LegalSection('Contenido', [
    'Conservas los derechos sobre lo que publicas (fotos, videos, textos). Nos autorizas a alojarlo, mostrarlo y procesarlo para operar la app. Publica solo contenido que tengas derecho a compartir.',
    'Se prohíbe el contenido ilegal, sexual explícito, violento, discriminatorio, abusivo o que infrinja derechos de terceros. Podemos retirarlo.',
    'Puedes reportar perfiles y reseñas y bloquear a otros usuarios desde la app. Revisamos los reportes y podemos ocultar contenido o actuar sobre la cuenta.',
  ]),
  LegalSection('Reseñas honestas', [
    'Escribe solo reseñas basadas en tu experiencia real, sin ofensas ni datos personales de terceros. Está prohibido reseñar con cuentas falsas, pagar o pedir reseñas, o reseñarte a ti mismo.',
    'Solo se puede reseñar a quien contactaste por WhatsApp, 48 horas después del primer contacto. Tu nombre aparece en la reseña y el profesor puede responderla y reportarla. Podemos ocultar las reseñas que incumplan estos Términos.',
  ]),
  LegalSection('Suspensión y cierre', [
    'Podemos limitar o suspender una cuenta si incumple estos Términos, hay fraude o riesgo para otras personas, o una norma lo exige. Puedes pedir una revisión escribiendo a $legalContactEmail.',
    'Puedes eliminar tu cuenta en cualquier momento desde Perfil, Ajustes, «Eliminar cuenta».',
  ]),
  LegalSection('Responsabilidad', [
    'La app se ofrece tal cual. En la medida en que la ley lo permita, ${Brand.name} no responde por lo que ocurra entre usuarios, por servicios prestados por terceros ni por daños indirectos. Esto no limita los derechos que la ley no permite renunciar.',
  ]),
  LegalSection('Cambios en los términos', [
    'Publicaremos los cambios en la app con su fecha. Si son importantes, te avisaremos y pediremos que aceptes de nuevo antes de seguir usando la app. Versión vigente: $legalPolicyVersion.',
  ]),
];
