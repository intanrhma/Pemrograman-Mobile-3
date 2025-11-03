import 'package:flutter/material.dart';

void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Dosen App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pinkAccent.shade100,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const DaftarDosenPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Dosen {
  final String nama;
  final String nip;
  final String keahlian;
  final String foto;
  final String email;

  const Dosen({
    required this.nama,
    required this.nip,
    required this.keahlian,
    required this.foto,
    required this.email,
  });
}

class DaftarDosenPage extends StatefulWidget {
  const DaftarDosenPage({super.key});

  @override
  State<DaftarDosenPage> createState() => _DaftarDosenPageState();
}

class _DaftarDosenPageState extends State<DaftarDosenPage> {
  final List<Dosen> daftarDosen = const [
    Dosen(
      // 1. S.Coups
      nama: 'Choi Seung-Cheol, M.Kom',
      nip: '19700115 200201 1 004',
      keahlian: 'Kepemimpinan',
      foto: 'assets/images/scoups.jpg',
      email: 'scoups@univ.ac.id',
    ),
    // 2. Jeonghan
    Dosen(
      nama: 'Yoon Jeong-Han, M.Pd',
      nip: '19891004 201003 1 005',
      keahlian: 'Psikologi Pendidikan',
      foto: 'assets/images/jeonghan.jpg',
      email: 'jeonghan@univ.ac.id',
    ),
    // 3. Joshua
    Dosen(
      nama: 'Hong Ji-Soo, M.T',
      nip: '19850215 201004 2 006',
      keahlian: 'Desain dan Estetika',
      foto: 'assets/images/joshua.jpg',
      email: 'joshua@univ.ac.id',
    ),
    // 4. Jun
    Dosen(
      nama: 'Wen Jun-Hui, M.Sc',
      nip: '19870610 201101 2 007',
      keahlian: 'Teknik Informatika',
      foto: 'assets/images/jun.jpg',
      email: 'jun@univ.ac.id',
    ),
    // 5. Hoshi
    Dosen(
      nama: 'Kwon Soon-Young, M.Kom',
      nip: '19751212 200501 2 001',
      keahlian: 'Horanghae',
      foto: 'assets/images/hoshi.jpg',
      email: 'hoshi@univ.ac.id',
    ),
    // 6. Wonwoo
    Dosen(
      nama: 'Jeon Won-Woo, M.Kom',
      nip: '19960408 202002 1 011',
      keahlian: 'Kecerdasan Buatan',
      foto: 'assets/images/wonwoo.jpg',
      email: 'wonwoo@univ.ac.id',
    ),
    // 7. Woozi
    Dosen(
      nama: 'Lee Ji-Hoon, M.T',
      nip: '19960622 202003 1 012',
      keahlian: 'Pemrosesan Data',
      foto: 'assets/images/woozi.jpg',
      email: 'woozi@univ.ac.id',
    ),
    // 8. The8
    Dosen(
      nama: 'Xu Ming-Hao, M.Sn',
      nip: '19920407 201301 2 008',
      keahlian: 'Seni dan Multimedia',
      foto: 'assets/images/myungho.jpg',
      email: 'minghao@univ.ac.id',
    ),
    // 9. Mingyu
    Dosen(
      nama: 'Kim Min-Gyu, M.Kom',
      nip: '19970304 202001 1 009',
      keahlian: 'Sistem Cerdas',
      foto: 'assets/images/mingyu.jpg',
      email: 'mingyu@univ.ac.id',
    ),
    // 10. DK
    Dosen(
      nama: 'Lee Seok-Min, M.T',
      nip: '19680218 199503 1 002',
      keahlian: 'Happy Virus',
      foto: 'assets/images/dikey.jpg',
      email: 'dokyeom@univ.ac.id',
    ),
    // 11. Seungkwan
    Dosen(
      nama: 'Boo Seung-Kwan, M.Sc',
      nip: '19810403 201001 2 003',
      keahlian: 'Olahraga',
      foto: 'assets/images/seungkwan.jpg',
      email: 'vitaminboo@univ.ac.id',
    ),
    // 12. Vernon
    Dosen(
      nama: 'Chwe Hansol, M.Kom',
      nip: '19980218 202102 1 013',
      keahlian: 'Keamanan Jaringan',
      foto: 'assets/images/vernon.jpg',
      email: 'vernon@univ.ac.id',
    ),
    // 13. Dino
    Dosen(
      nama: 'Lee Chan, M.T',
      nip: '19990211 202101 1 010',
      keahlian: 'Pemrograman Mobile',
      foto: 'assets/images/dino.jpg',
      email: 'dino@univ.ac.id',
    ),
  ];

  List<Dosen> hasilPencarian = [];

  @override
  void initState() {
    super.initState();
    hasilPencarian = daftarDosen;
  }

  void _filterDosen(String query) {
    final hasil = daftarDosen.where((dosen) {
      final nama = dosen.nama.toLowerCase();
      final keahlian = dosen.keahlian.toLowerCase();
      final input = query.toLowerCase();
      return nama.contains(input) || keahlian.contains(input);
    }).toList();

    setState(() => hasilPencarian = hasil);
  }

  @override
  Widget build(BuildContext context) {
    final pinkSoft = Colors.pink.shade200;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Dosen'),
        backgroundColor: pinkSoft,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pink.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                onChanged: _filterDosen,
                decoration: InputDecoration(
                  hintText: 'Cari dosen berdasarkan nama atau keahlian...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: hasilPencarian.length,
                itemBuilder: (context, index) {
                  final dosen = hasilPencarian[index];
                  return Card(
                    color: Colors.pink.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: AssetImage(dosen.foto),
                        radius: 28,
                      ),
                      title: Text(
                        dosen.nama,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.pink.shade900,
                        ),
                      ),
                      subtitle: Text(
                        dosen.keahlian,
                        style: TextStyle(color: Colors.pink.shade400),
                      ),
                      trailing:
                          const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailDosenPage(dosen: dosen),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailDosenPage extends StatelessWidget {
  final Dosen dosen;

  const DetailDosenPage({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    final pinkSoft = Colors.pink.shade200;

    return Scaffold(
      appBar: AppBar(
        title: Text(dosen.nama),
        backgroundColor: pinkSoft,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.pink.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage(dosen.foto),
                  radius: 70,
                ),
                const SizedBox(height: 20),
                Text(
                  dosen.nama,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink.shade900,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  dosen.keahlian,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.pink.shade400,
                  ),
                ),
                const Divider(height: 30, thickness: 1.2),
                _infoTile(Icons.badge, 'NIP', dosen.nip),
                _infoTile(Icons.email, 'Email', dosen.email),
                _infoTile(Icons.star, 'Bidang Keahlian', dosen.keahlian),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pinkSoft,
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali'),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.pink.shade400),
      title: Text(label, style: TextStyle(color: Colors.pink.shade700)),
      subtitle: Text(value, style: TextStyle(color: Colors.grey.shade800)),
    );
  }
}
