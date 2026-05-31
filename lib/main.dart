import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Book {
  final String title;
  final String category;
  final String image;
  final String desc;

  Book({
    required this.title,
    required this.category,
    required this.image,
    required this.desc,
  });
}

final List<Book> books = [
  Book(
    title: "Laskar Pelangi",
    category: "Novel Indonesia",
    image: "assets/images/laskar_pelangi.jpg",
    desc:
        "Novel karya Andrea Hirata yang menceritakan perjuangan sepuluh anak Belitung.",
  ),

  Book(
    title: "Bumi Manusia",
    category: "Sastra Indonesia",
    image: "assets/images/bumi_manusia.jpg",
    desc: "Karya Pramoedya Ananta Toer tentang perjuangan Minke.",
  ),

  Book(
    title: "Ayat-Ayat Cinta",
    category: "Romantis Religi",
    image: "assets/images/ayat_ayat_cinta.jpg",
    desc: "Kisah cinta dan perjalanan hidup.",
  ),

  Book(
    title: "Perahu Kertas",
    category: "Novel Remaja",
    image: "assets/images/perahu_kertas.jpg",
    desc: "Cerita persahabatan dan mengejar mimpi.",
  ),

  Book(
    title: "Atomic Habits",
    category: "Pengembangan Diri",
    image: "assets/images/atomic_habits.jpg",
    desc: "Belajar membangun kebiasaan baik.",
  ),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Perpustakaan Online",
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Praktikum PAB"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [
                const SizedBox(height: 40),

                Image.asset("assets/images/login.png", height: 220),

                const SizedBox(height: 30),

                const Text(
                  "WELCOME\nPRAKTIKUM PAB 2026",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  "Nama : Dhika Rafli Frastyar",
                  style: TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 10),

                const Text("NBI : 1462300163", style: TextStyle(fontSize: 18)),

                const SizedBox(height: 40),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),

                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BookPage()),
                    );
                  },

                  child: const Text(
                    "LOGIN",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BookPage extends StatelessWidget {
  const BookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Perpustakaan Online"),
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.builder(
          itemCount: books.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),

          itemBuilder: (context, index) {
            final book = books[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => BookDetailPage(book: book)),
                );
              },

              child: Card(
                elevation: 4,

                child: Column(
                  children: [
                    Expanded(child: Image.asset(book.image, fit: BoxFit.cover)),

                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(book.title, textAlign: TextAlign.center),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),

      bottomNavigationBar: navBar(context, 1),
    );
  }
}

class BookDetailPage extends StatelessWidget {
  final Book book;

  const BookDetailPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title), backgroundColor: Colors.blue),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            Image.asset(book.image, height: 250),

            const SizedBox(height: 20),

            Text(
              book.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(book.category),

            const SizedBox(height: 20),

            Text(book.desc, textAlign: TextAlign.center),
          ],
        ),
      ),

      bottomNavigationBar: navBar(context, 1),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget item(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),

      child: Row(
        children: [
          Icon(icon, color: Colors.blue),

          const SizedBox(width: 12),

          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: Container(
          width: 320,

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [BoxShadow(blurRadius: 8, color: Colors.black12)],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 130,

                    decoration: const BoxDecoration(
                      color: Color(0xffEAF2FF),

                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(18),
                        topRight: Radius.circular(18),
                        bottomLeft: Radius.circular(80),
                        bottomRight: Radius.circular(80),
                      ),
                    ),

                    child: const Center(
                      child: Text(
                        "Profile",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: -35,
                    left: 0,
                    right: 0,

                    child: CircleAvatar(
                      radius: 38,
                      backgroundColor: Colors.white,

                      child: const CircleAvatar(
                        radius: 34,
                        backgroundImage: AssetImage("assets/images/dhika.jpeg"),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 50),

              item(Icons.person, "Dhika Rafli Frastyar"),

              item(Icons.badge, "1462300163"),

              item(Icons.email, "dhikarafli63@gmail.com"),

              item(Icons.location_on, "Surabaya"),

              item(Icons.camera_alt, "@Wh0sdhiks"),

              item(Icons.school, "Praktikum PAB 2026"),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      bottomNavigationBar: navBar(context, 2),
    );
  }
}

BottomNavigationBar navBar(BuildContext context, int index) {
  return BottomNavigationBar(
    currentIndex: index,

    selectedItemColor: Colors.white,
    unselectedItemColor: Colors.white70,

    backgroundColor: Colors.blue,

    onTap: (i) {
      if (i == 0) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      }

      if (i == 1) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const BookPage()),
        );
      }

      if (i == 2) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProfilePage()),
        );
      }
    },

    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

      BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Buku"),

      BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
    ],
  );
}
