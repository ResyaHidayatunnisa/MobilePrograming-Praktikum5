import 'package:flutter/material.dart';

void main() => runApp(const BeritaApp());

class BeritaApp extends StatelessWidget {
  const BeritaApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BeritaPage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
    );
  }
}

class Berita {
  final String title;
  final String description;
  final String imageUrl;
  final bool isAsset;
  final String date;
  Berita({
    required this.title,
    required this.description,
    required this.imageUrl,
    this.isAsset = false,
    this.date = '5 Okt 2025',
  });
}

class BeritaPage extends StatelessWidget {
  BeritaPage({Key? key}) : super(key: key);

  final List<Berita> beritaList = [
    Berita(
      title: 'TikTok dan Implikasinya terhadap Kesehatan Fisik dan Mental Gen Z',
      description: 'Dampak negatif tersebut antara lain, meningkatnya depresi dan kecemasan, gangguan kualitas tidur, kesulitan konsentrasi, dan masalah kesehatan fisik, dll.',
      imageUrl: 'source/tt.jpeg',
      isAsset: true,
      date: '5 Okt 2025',
    ),
    Berita(
      title: 'Pendidikan Era Digital',
      description: 'Pembelajaran digital relevan bagi setiap anak dan anak muda',
      imageUrl: 'https://tse1.mm.bing.net/th/id/OIP.Bg7M4joZ1XqqYbQr5_TOFwHaEq?pid=Api&P=0&h=180',
      date: '4 Okt 2025',
    ),
    Berita(
      title: 'Taylor Swift resmi meluncurkan album ke-12',
      description: 'Album Taylor Swift terbaru, The Life of a Showgirl, rilis pada 3 Oktober 2025. Apa makna single utama album ini, The Fate of Ophelia?',
      imageUrl: 'source/tylr.jpeg',
      isAsset: true,
      date: '3 Okt 2025',
    ),
    Berita(
      title: 'Apple resmi meluncurkan iPhone 17',
      description: 'Bocoran jadwal peluncuran iPhone 17 di Indonesia mulai beredar. Harganya disebut-sebut mulai dari Rp 17 juta.',
      imageUrl: 'https://tse1.mm.bing.net/th/id/OIP.I3oRQIu1182bM3wB596ybQHaEK?pid=Api&P=0&h=180',
      date: '2 Okt 2025',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Berita Terkini'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: beritaList.length,
        itemBuilder: (context, index) {
          final berita = beritaList[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            color: Colors.white,
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Mengalihkan ke halaman berita')),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    berita.isAsset
                        ? CircleAvatar(
                            radius: 36,
                            backgroundImage: AssetImage(berita.imageUrl),
                            backgroundColor: Colors.grey[200],
                          )
                        : CircleAvatar(
                            radius: 36,
                            backgroundImage: NetworkImage(berita.imageUrl),
                            backgroundColor: Colors.grey[200],
                          ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            berita.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            berita.date,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.blueAccent,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            berita.description,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey[700],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.bookmark_border, color: Colors.blueAccent, size: 28),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Berita ditandai!')),
                        );
                      },
                      splashRadius: 24,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      backgroundColor: Colors.grey[100],
    );
  }
}