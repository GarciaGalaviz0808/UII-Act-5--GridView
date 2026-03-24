import 'package:flutter/material.dart';

void main() => runApp(const ArtStoreApp());

class ArtStoreApp extends StatelessWidget {
  const ArtStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ArtStore',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blueGrey,
      ),
      home: const GaleriaArtStore(),
    );
  }
}

class GaleriaArtStore extends StatelessWidget {
  const GaleriaArtStore({super.key});

  // Lista de los 14 productos de ArtStore
  final List<Map<String, String>> productos = const [
    {'titulo': 'Óleo Profesional', 'subtitulo': 'Tubo 200ml', 'estrellas': '5', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/oleo1.jpg'},
    {'titulo': 'Caballete Pino', 'subtitulo': 'Altura Ajustable', 'estrellas': '4', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/caballete.PNG'},
    {'titulo': 'Set Acuarelas', 'subtitulo': '24 Colores Vivid', 'estrellas': '5', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/acuarelas.PNG'},
    {'titulo': 'Pinceles Kolinsky', 'subtitulo': 'Pelo Natural', 'estrellas': '5', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/pinceles.jpg'},
    {'titulo': 'Block Sketchbook', 'subtitulo': 'A4 180g/m²', 'estrellas': '4', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/Sketch.PNG'},
    {'titulo': 'Lápices Grafito', 'subtitulo': 'Graduación 12pk', 'estrellas': '5', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/lapices.PNG'},
    {'titulo': 'Lienzo Imprimado', 'subtitulo': '60x40 cm Tela', 'estrellas': '4', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/lienzo.PNG'},
    {'titulo': 'Paleta Cerámica', 'subtitulo': 'Fácil de Limpiar', 'estrellas': '3', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/paleta.PNG'},
    {'titulo': 'Goma Moldeable', 'subtitulo': 'Para Carboncillo', 'estrellas': '5', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/goma%20moldeable.PNG'},
    {'titulo': 'Barniz Mate', 'subtitulo': 'Spray Protector', 'estrellas': '4', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/baniz.PNG'},
    {'titulo': 'Estuche Tiralíneas', 'subtitulo': 'Puntas de Precisión', 'estrellas': '5', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/estuche%20tiralineas.PNG'},
    {'titulo': 'Espátulas Metal', 'subtitulo': 'Mezcla y Textura', 'estrellas': '4', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/espatulas.PNG'},
    {'titulo': 'Tinta China', 'subtitulo': 'Negro Profundo', 'estrellas': '5', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/tinta%20china.PNG'},
    {'titulo': 'Maniquí Madera', 'subtitulo': 'Anatomía 30cm', 'estrellas': '4', 'url': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/maniqui%20madera.PNG'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      
      appBar: AppBar(
        toolbarHeight: 120,
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Stack(
          children: [
            // Fondo con textura de GitHub (encerrado en verde)
            Positioned.fill(
              child: Image.network(
                'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/header.PNG',
                fit: BoxFit.cover,
              ),
            ),
            // Sombra sutil para legibilidad
            Container(color: Colors.black.withOpacity(0.3)),
            
            // Contenido: Logo y Texto
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // NUEVO LOGO GRANDE (logoB.PNG)
                    Image.network(
                      'https://raw.githubusercontent.com/Carrasco07/Imagenes_Flutter/refs/heads/main/logo%20%20Elii.png',
                      height: 90, 
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 15),
                    // TEXTO ACOMODADO (Encerrado en amarillo)
                    const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ArtStore',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.5,
                            shadows: [Shadow(blurRadius: 12, color: Colors.black45)],
                          ),
                        ),
                        Text(
                          'Suministros para Profesionales',
                          style: TextStyle(
                            color: Colors.white70, // CORREGIDO: white70 en lugar de whiteEightySeven
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            letterSpacing: 4.0,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          childAspectRatio: 0.65, // 2 columnas x 7 filas
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: productos.length,
        itemBuilder: (context, index) {
          final item = productos[index];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.network(
                      item['url']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.palette_outlined, color: Colors.blueGrey, size: 40),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['titulo']!,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        item['subtitulo']!,
                        style: TextStyle(color: Colors.grey[600], fontSize: 11),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: List.generate(5, (starIndex) {
                          return Icon(
                            Icons.star_rounded,
                            color: starIndex < int.parse(item['estrellas']!) 
                                ? Colors.amber 
                                : Colors.grey[300],
                            size: 16,
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}