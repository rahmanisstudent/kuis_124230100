import 'package:flutter/material.dart';
import 'package:kuis_124230100_praktikum/foodDetail_page.dart';
import 'login_page.dart';
import 'food.dart';

class HomePage extends StatefulWidget {
  final String nama;
  const HomePage({super.key, required this.nama});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //dipake untuk carousel
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final List<String> daftarGambarMakanan = [
      'https://media.istockphoto.com/id/1446311606/id/foto/ayam-penyet-dengan-nasi-yang-disajikan-dalam-hidangan-yang-diisolasi-di-atas-meja-tampilan.jpg?s=2048x2048&w=is&k=20&c=mlp-RE05BEC023FV15iCGbRL6P2UzTBBGaz-hy7HRvw=',
      'https://media.istockphoto.com/id/1497742498/id/foto/bali.jpg?s=2048x2048&w=is&k=20&c=ktV9tUv3uFQGntyU4PcvWr2i7OYh8-uvhQdJmuwHr3E=',
      'https://media.istockphoto.com/id/2141065064/id/foto/nasi-campur-bali-populer-bali-makan-dari-beras-dengan-varietas.jpg?s=2048x2048&w=is&k=20&c=LgURf0s9J-gOUSoaw6g_5jf2IWuBF7Is-bmQTb9XH2U=',
    ];

    //bakalan dipake untuk padding kedepannya semua
    const double contentPadding = 16.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Go Food Wanna Be',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.orange,
        elevation: 1,
        actions: <Widget>[
          // Ikon untuk logout
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            //Passing username nanti disini
            Padding(
              padding: const EdgeInsets.all(contentPadding).copyWith(bottom: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selamat datang,',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  Text(
                    widget.nama,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Jelajahi Kuliner Hari ini!',
                    style: TextStyle(fontSize: 16, color: Colors.blueGrey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Carousel Gambar
            SizedBox(
              height: 180,
              child: PageView.builder(
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: daftarGambarMakanan.length,
                itemBuilder: (BuildContext context, int index) {
                  final String imageUrl = daftarGambarMakanan[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: contentPadding / 2,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const Center(
                            child: CircularProgressIndicator(
                              color: Colors.blueAccent,
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            // Dot Indicator
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: daftarGambarMakanan.asMap().entries.map((entry) {
                  return Container(
                    width: 8.0,
                    height: 8.0,
                    margin: const EdgeInsets.symmetric(horizontal: 4.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentPage == entry.key
                          ? Colors.blueAccent
                          : Colors.grey,
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 30),

            // Judul Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: contentPadding),
              child: Text(
                'Pilihan Makanan Favoritmu 🌟🌟🌟',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Grid View
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: contentPadding),
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.zero, // Hapus padding default GridView
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16, // Spasi horizontal lebih besar
                  mainAxisSpacing: 16, // Spasi vertikal lebih besar
                  childAspectRatio:
                      0.75, // Membuat item sedikit lebih tinggi dari kotak (3:4)
                ),
                itemCount: foodMenuList.length,
                itemBuilder: (context, index) {
                  final daftarKendaraan = foodMenuList[index];
                  return _buildVehicleGridItem(context, daftarKendaraan);
                },
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Widget Pembantu untuk Item di Grid
  // makanan
  Widget _buildVehicleGridItem(BuildContext context, FoodMenu makanan) {
    // Pake inkwell biar ada kosmetikanya dikit
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FooddetailPage(makanan: makanan),
          ),
        );
      },
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Gambar
            Expanded(
              flex: 3,
              child: Image.network(
                makanan.imageUrls[0],
                fit: BoxFit.cover,

                // Ini error Handling untuk linknya ngga bisa
                errorBuilder: (context, error, stackTrace) => const Center(
                  child: Icon(Icons.error_outline, color: Colors.red),
                ),
              ),
            ),

            // Bagian Teks Detail
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // Nama Makanan
                    Text(
                      makanan.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    // Kategori
                    Text(
                      'Tipe: ${makanan.category}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),

                    // Harga
                    Text(
                      makanan.price,
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 14,
                        color: Colors.green[700],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
