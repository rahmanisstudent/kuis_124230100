import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:kuis_124230100_praktikum/home_page.dart';
import 'food.dart'; // Pastikan path file ini benar

class FooddetailPage extends StatelessWidget {
  final FoodMenu makanan;
  const FooddetailPage({super.key, required this.makanan});

  @override
  Widget build(BuildContext context) {
    //ini aku buat biar tingga manggil aja
    const double horizontalPadding = 16.0;

    return Scaffold(
      appBar: AppBar(
        // Ambil nama menunya
        title: Text(makanan.name, style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.orange,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            //gambar, pake aspect ratio biar rapih dan ttp seimbang gambarnya ngga gepeng
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                makanan.imageUrls[0],
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  );
                },
                //sama kayak di home ini untuk error gambar
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(
                      Icons.error_outline,
                      size: 50,
                      color: Colors.red,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Bagian Nama dan Harga
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: horizontalPadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama Makanan
                  Text(
                    makanan.name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Icon(Icons.access_time_filled, size: 20),
                      SizedBox(width: 2),
                      Text('${makanan.cookingTime}'),
                      SizedBox(width: 20),
                      Text('Kategori: ${makanan.category}'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Harga
                  Text(
                    '${makanan.price}',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.green[700],
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),

            // Deskripsi
            //header
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: horizontalPadding,
              ),
              child: _buildSectionTitle(context, 'Deskripsi'),
            ),

            //isinya
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: horizontalPadding,
              ),
              child: Text(
                makanan.description,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.justify,
              ),
            ),

            const SizedBox(height: 24),

            //Bahan-bahan
            //header
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: horizontalPadding,
              ),
              child: _buildSectionTitle(context, 'Bahan-Bahan:'),
            ),

            //isinya
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: horizontalPadding,
              ),
              child: Text(
                makanan.ingredients,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.justify,
              ),
            ),

            const SizedBox(height: 24),
            _pesanButton(context),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Helper Widget untuk Judul Bagian
  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey,
        ),
      ),
    );
  }

  // Helper Widget untuk Baris Spesifikasi
  Widget _buildSpecificationRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent, size: 20),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  Widget _pesanButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
        onPressed: () {
          String namaMakanan = makanan.name;
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage(nama: 'adit')),
          );
          SnackBar snackBar = SnackBar(
            content: Text('Berhasil memesan: $namaMakanan'),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        },
        child: Text(
          'Pesan Makanan disni brow',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.normal),
        ),
      ),
    );
  }
}
