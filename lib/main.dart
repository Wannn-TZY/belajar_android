import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kelompok 8',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: BottomNavController(),
    );
  }
}

class BottomNavController extends StatefulWidget {
  @override
  _BottomNavControllerState createState() => _BottomNavControllerState();
}

class _BottomNavControllerState extends State<BottomNavController> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [MyHomePage(), ProfilePage(), CalculatorPage()];

  final List<String> _titles = ["Beranda", "Profil", "Kalkulator"];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        backgroundColor: Colors.blue[300],
        centerTitle: true,
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue[800],
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: Colors.blue[50],
        elevation: 10,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Kalkulator',
          ),
        ],
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("Ini Adalah Halaman Beranda", style: TextStyle(fontSize: 18)),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String nama;
  final String nim;
  final String kelas;
  final String jurusan;
  final String alamat;
  final String noHp;
  final String hobi;

  DetailPage({
    required this.nama,
    required this.nim,
    required this.kelas,
    required this.jurusan,
    required this.alamat,
    required this.noHp,
    required this.hobi,
  });

  @override
  Widget build(BuildContext context) {
    double spacing = MediaQuery.of(context).size.height * 0.015;

    return Scaffold(
      appBar: AppBar(title: Text("Detail Anggota")),
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            elevation: 6,
            shadowColor: Colors.blueGrey,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Nama      : $nama", style: TextStyle(fontSize: 18)),
                  SizedBox(height: spacing),
                  Text("NIM       : $nim", style: TextStyle(fontSize: 18)),
                  SizedBox(height: spacing),
                  Text("Kelas     : $kelas", style: TextStyle(fontSize: 18)),
                  SizedBox(height: spacing),
                  Text("Jurusan   : $jurusan", style: TextStyle(fontSize: 18)),
                  SizedBox(height: spacing),
                  Text("Alamat    : $alamat", style: TextStyle(fontSize: 18)),
                  SizedBox(height: spacing),
                  Text("No HP     : $noHp", style: TextStyle(fontSize: 18)),
                  SizedBox(height: spacing),
                  Text("Hobi      : $hobi", style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Card(
          child: ListTile(
            title: Text("Ezwan Ibnu Yassar - 200511060"),
            subtitle: Text('Klik Untuk Lihat Detail'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    nama: "Ezwan Ibnu Yassar",
                    nim: "200511060",
                    kelas: "TI-20A",
                    jurusan: "Teknik Informatika",
                    alamat: "Jl. Mawar No. 123",
                    noHp: "081234567890",
                    hobi: "Membaca dan Coding",
                  ),
                ),
              );
            },
          ),
        ),
        // Tambahkan card lain di sini kalau ingin menambahkan anggota lain
      ],
    );
  }
}

class CalculatorPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Ini adalah halaman kalkulator",
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}
