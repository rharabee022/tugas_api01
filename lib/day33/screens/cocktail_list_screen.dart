import 'package:flutter/material.dart';
import 'cocktail_detail_screen.dart';

import '../models/cokctail_model.dart';
import '../services/cocktail_api_service.dart';
import '../services/dio_client.dart';

class CocktailListScreen extends StatefulWidget {
  const CocktailListScreen({super.key});

  @override
  State<CocktailListScreen> createState() => _CocktailListScreenState();
}

class _CocktailListScreenState extends State<CocktailListScreen> {
  late Future<CocktailResponse> _futureCocktails;
  late CocktailApiService _apiService;

  @override
  void initState() {
    super.initState();
    final dio = DioClient.getDio();
    _apiService = CocktailApiService(dio);
    _futureCocktails = _apiService.searchCocktails("margarita");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2C), // Background utama gelap
      appBar: AppBar(
        title: const Text(
          'Cocktail Explorer',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5),
        ),
        backgroundColor: const Color(0xFF1E1E2C), // Sesuai dengan background
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: FutureBuilder<CocktailResponse>(
        future: _futureCocktails,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Error fetching data:\n${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.drinks.isEmpty) {
            return const Center(child: Text('No cocktails found.'));
          }

          final drinks = snapshot.data!.drinks;

          return ListView.builder(
            padding: const EdgeInsets.only(top: 8, bottom: 24),
            itemCount: drinks.length,
            itemBuilder: (context, index) {
              final drink = drinks[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05), // Efek Kaca transparan
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ListTile(
                  onTap: () {
                    // Berpindah ke Halaman Detail
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CocktailDetailScreen(cocktail: drink),
                      ),
                    );
                  },
                  contentPadding: const EdgeInsets.all(16),
                  leading: Hero(
                    tag: 'cocktail_image_${drink.strDrink}',
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.pinkAccent.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16.0),
                        child: Image.network(
                          drink.strDrinkThumb,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.local_bar, size: 60, color: Colors.white54),
                        ),
                      ),
                    ),
                  ),
                  title: Text(
                    drink.strDrink,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      drink.strCategory,
                      style: TextStyle(color: Colors.pinkAccent.shade100),
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
