import 'package:flutter/material.dart';

import '../models/cokctail_model.dart';

class CocktailDetailScreen extends StatelessWidget {
  final Cocktail cocktail;

  const CocktailDetailScreen({super.key, required this.cocktail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(
        255,
        187,
        128,
        157,
      ), // Tema latar belakang gelap elegan
      body: CustomScrollView(
        slivers: [
          // Bagian Header dengan Gambar Besar (SliverAppBar)
          SliverAppBar(
            expandedHeight: 350.0,
            pinned: true,
            backgroundColor: const Color.fromARGB(255, 155, 96, 118),
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                cocktail.strDrink,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(0, 2),
                      blurRadius: 4.0,
                      color: Colors.black54,
                    ),
                  ],
                ),
              ),
              background: Hero(
                tag: 'cocktail_image_${cocktail.strDrink}',
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(cocktail.strDrinkThumb),
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Efek gradasi gelap di atas gambar agar teks bisa terbaca
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xFF1E1E2C)],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Bagian Konten
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badge Kategori
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(
                        255,
                        97,
                        0,
                        32,
                      ).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.pinkAccent.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      cocktail.strCategory.toUpperCase(),
                      style: const TextStyle(
                        color: Color.fromARGB(255, 255, 198, 217),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Bagian Resep / Cara Membuat
                  const Text(
                    "Cara Membuat",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                    child: Text(
                      cocktail.strInstructions ??
                          "Tidak ada resep atau instruksi yang disediakan.",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
