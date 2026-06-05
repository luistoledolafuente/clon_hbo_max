import '../models/content_item.dart';

// Logo de HBO Max (local)
const String hboLogoUrl = 'assets/images/logo_hbo.png';

// Hero background (local)
const String heroBackgroundUrl = 'assets/images/hero_bg.jpg';

// Lista de planes
final List<Plan> planes = [
  Plan(
    name: 'Básico con anuncios',
    monthlyPrice: 'S/.17.90',
    totalPrice: 'S/.214.80',
    devices: '2 dispositivos a la vez',
    resolution: 'Resolución Full HD',
  ),
  Plan(
    name: 'Estándar',
    monthlyPrice: 'S/.26.90',
    totalPrice: 'S/.322.80',
    devices: '2 dispositivos a la vez',
    resolution: 'Resolución Full HD',
    downloads: '30 descargas para disfrutar offline',
    isPopular: true,
  ),
  Plan(
    name: 'Platino',
    monthlyPrice: 'S/.35.90',
    totalPrice: 'S/.430.80',
    devices: '4 dispositivos a la vez',
    resolution: 'Resolución Full HD y 4K Ultra HD',
    downloads: '100 descargas para disfrutar offline',
    audio: 'Audio Dolby Atmos',
  ),
];

// Lista de contenido destacado (sección 2 columnas vertical en Screenshot 4)
final List<ContentItem> contenidoDestacado = [
  ContentItem(
    category: 'CINE',
    title: 'ZILLA VS KONG',
    imageUrl: 'assets/images/godzilla_vs_kong.jpg',
  ),
  ContentItem(
    category: 'DRAMA',
    title: 'JUEGO DE TRONOS',
    imageUrl: 'assets/images/juego_de_tronos.jpg',
    badge: 'HBO ORIGINAL',
  ),
];

// Lista de imágenes para el carrusel de estrenos (sección Estrenos landscape en Screenshot 5)
final List<ContentItem> estrenosImagenes = [
  ContentItem(
    category: 'DRAMA',
    title: 'EUPHORIA',
    imageUrl: 'assets/images/euphoria.jpg',
  ),
  ContentItem(
    category: 'DRAMA',
    title: 'CUMBRES BORRASCOSAS',
    imageUrl: 'assets/images/cumbres_borrascosas.jpg',
  ),
  ContentItem(
    category: 'DRAMA',
    title: 'LA NOVIA',
    imageUrl: 'assets/images/la_novia.jpg',
  ),
  ContentItem(
    category: 'AVENTURA',
    title: 'ANACONDA',
    imageUrl: 'assets/images/anaconda.jpg',
  ),
];

// Géneros para "Descubre lo mejor en" (Screenshot 6)
final List<String> generosDescubre = ['Crimen', 'Novelas', 'Suspenso'];

// Contenido de la sección de Novelas (Screenshot 6)
final List<ContentItem> novelasContenido = [
  ContentItem(
    category: 'MAX ORIGINAL',
    title: 'BELLEZA FAZAL',
    imageUrl: 'assets/images/belleza_fazal.jpg',
  ),
  ContentItem(
    category: 'NOVELA',
    title: 'BAHAR',
    imageUrl: 'assets/images/bahar.jpg',
  ),
  ContentItem(
    category: 'MAX ORIGINAL',
    title: '¿SERÁ QUE ES AMOR?',
    imageUrl: 'assets/images/sera_que_es_amor.jpg',
  ),
  ContentItem(
    category: 'NOVELA',
    title: 'LA PROMESA',
    imageUrl: 'assets/images/la_promesa.jpg',
  ),
  ContentItem(
    category: 'NOVELA',
    title: 'EL CHICO DE ORO',
    imageUrl: 'assets/images/el_chico_de_oro.jpg',
  ),
  ContentItem(
    category: 'NOVELA',
    title: 'ROSARIO TIJERAS',
    imageUrl: 'assets/images/rosario_tijeras.jpg',
  ),
];

// Preguntas frecuentes
final List<FaqItem> faqs = [
  FaqItem(
    question: '¿Cómo me registro?',
    answer:
        'HBO Max está disponible en hbomax.com y a través de los proveedores de HBO Max en la región. Si obtienes HBO con tu paquete de TV, servicio de Internet o telefonía móvil, podrás tener acceso a HBO Max sin costo adicional. Puedes contactar a tu operador local para obtener más detalles.',
  ),
  FaqItem(
    question: '¿Dónde está disponible HBO Max?',
    answer:
        'La plataforma está disponible en más de 40 países de América Latina y el Caribe, incluyendo Perú, Argentina, Chile, Colombia, México, Brasil y muchos más.',
  ),
  FaqItem(
    question: '¿Cuánto cuesta HBO Max?',
    answer:
        'Los nuevos usuarios tendrán 3 planes para elegir según sus preferencias:\nPlan Básico con Anuncios: S/.26,90 mensual / S/.214,80 anual\nPlan Estándar: S/.40,90 mensual / S/.322,80 anual\nPlan Platino: S/.52,90 mensual / S/.430,80 anual',
  ),
  FaqItem(
    question: '¿En qué dispositivos funciona HBO Max?',
    answer:
        'HBO Max está disponible en TV (Amazon Fire, Android TV, Apple TV, Chromecast, LG, Roku, Samsung), Computadora (Chrome OS, macOS, Windows PC), Consola de Videojuegos (PS4, PS5, Xbox One, Xbox Series X|S) y Móvil (Amazon Fire Tablet, Android Phone & Tablet, iPhone & iPad).',
  ),
  FaqItem(
    question: 'Tengo HBO ¿Tengo acceso a HBO Max?',
    answer:
        'HBO Max está incluido sin costo adicional con la suscripción a los canales de HBO a través de algunos operadores de TV Paga participantes en toda la región. Puedes contactar a tu operador local para obtener más detalles.',
  ),
];

// Links del footer
final List<String> footerLinks = [
  'Ahora en HBO Max',
  'Películas',
  'Series de TV',
  'Ver Tráilers y Extras Gratis',
  'Niños y Familia',
  'Ayuda',
  'Accesibilidad',
  'Política de Privacidad',
  'Modo Infantil',
  'Términos de Uso',
  'Administrar Cookies',
  'Comunicados de prensa',
];
