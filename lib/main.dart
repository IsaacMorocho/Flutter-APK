import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Lugares turísticos de Ecuador';
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              TouristSection(
                image: 'images/centro.jpg',
                title: 'Centro Histórico de Quito',
                description:
                    'Casco colonial con plazas, iglesias y arquitectura patrimonial. Ideal para caminar y conocer la historia.',
              ),
              TouristSection(
                image: 'images/islas.jpg',
                title: 'Islas Galápagos',
                description:
                    'Archipiélago con biodiversidad única; playas, fauna endémica y actividades de ecoturismo.',
              ),
              TouristSection(
                image: 'images/quilotoa.jpg',
                title: 'Quilotoa',
                description:
                    'Laguna en la caldera de un volcán con aguas turquesa. Popular para senderismo y vistas espectaculares.',
              ),
              TouristSection(
                image: 'images/mercado.jpg',
                title: 'Mercado Artesanal',
                description:
                    'Mercados típicos (ej. Otavalo) con coloridos textiles, artesanías y muestras de la cultura indígena.',
              ),
              TouristSection(
                image: 'images/panecillo.jpg',
                title: 'El Panecillo (Quito)',
                description:
                    'Elevación y mirador en Quito coronado por la Virgen de Quito; ofrece vistas panorámicas de la ciudad.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TouristSection extends StatelessWidget {
  const TouristSection({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  final String image;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset(image, height: 220, fit: BoxFit.cover),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Text(description, style: const TextStyle(fontSize: 14)),
        ),
        const Divider(height: 1),
      ],
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(color: color, fontSize: 12)),
      ],
    );
  }
}
