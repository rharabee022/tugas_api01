class Cocktail {
  // 1. Tempat nyimpen datanya (variabel)
  // Ibarat kotak makan, kita nyiapin kotak kosong buat naruh nama, kategori, dan gambar minuman.
  // Pake kata 'final' supaya isinya nggak gampang kerubah-rubah tanpa sengaja.
  final String strDrink;
  final String strCategory;
  final String strDrinkThumb;
  final String? strInstructions;

  // 2. Ini namanya Constructor (si perakit)
  // Kalau kita mau bikin bungkus Cocktail baru, wajib (required) ngasih tau
  // apa nama minumannya, apa kategorinya, dan mana gambarnya.
  Cocktail({
    required this.strDrink,
    required this.strCategory,
    required this.strDrinkThumb,
    this.strInstructions,
  });

  // 3. Mesin penerjemah JSON ke Dart (Corong Ajaib)
  // 'factory' itu ibarat pabrik. Pabrik ini dikasih bahan mentah berupa JSON (Map<String, dynamic>).
  // Kenapa dynamic? Karena isi JSON itu campur aduk, bisa teks, angka, dll.
  factory Cocktail.fromJson(Map<String, dynamic> json) {
    // Pabriknya ngeluarin (return) cetakan Cocktail yang udah jadi.
    return Cocktail(
      // Kita cocokin: variabel 'strDrink' kita isi pakai data dari JSON yang kuncinya ['strDrink'].
      // Kunci di dalam kurung siku ['...'] HARUS sama persis hurufnya sama yang ada di website API-nya.
      strDrink: json['strDrink'],
      strCategory: json['strCategory'],
      strDrinkThumb: json['strDrinkThumb'],
      strInstructions: json['strInstructions'],
    );
  }
}

class CocktailResponse {
  // Kenapa harus bikin kelas ini?
  // Karena data dari API TheCocktailDB itu bentuk awalnya bukan langsung daftar minuman,
  // tapi ada satu bungkus besar dulu yang punya laci bernama "drinks".
  // Nah, laci "drinks" ini isinya adalah daftar (List) dari banyak Cocktail.
  final List<Cocktail> drinks;

  // Constructor buat masukin list minumannya
  CocktailResponse({required this.drinks});

  // Pabrik penerjemah untuk bungkus yang paling luar
  factory CocktailResponse.fromJson(Map<String, dynamic> json) {
    return CocktailResponse(
      // Cara baca:
      // 1. Tolong ambil data dari JSON yang kuncinya ['drinks']
      // 2. Anggap aja data itu adalah sebuah daftar (as List)
      // 3. Pake fitur .map() buat nge-looping/ngabsen datanya satu per satu (item)
      // 4. Setiap satu item, masukin ke pabrik Cocktail.fromJson biar diterjemahin
      // 5. Terakhir, jadiin lagi List beneran pakai .toList()
      drinks: (json['drinks'] as List)
          .map((item) => Cocktail.fromJson(item))
          .toList(),
    );
  }
}
