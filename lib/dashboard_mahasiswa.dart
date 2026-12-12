import 'package:flutter/material.dart';

const Color purple = Color(0xFF80518F);
const Color darkPurpleFooter = Color(0xFF43324B);
const Color cream = Color(0xFFFFF3DE);
const Color background = Color(0xFFFFFCF8);
const Color red = Color(0xFFE63946);
const Color textColor = Color(0xFF776D80);
const Color darkText = Color(0xFF493451);
const Color borderColor = Color(0xFFEADCEB);

class DashboardMahasiswaScreen extends StatefulWidget {
  const DashboardMahasiswaScreen({super.key});

  @override
  State<DashboardMahasiswaScreen> createState() =>
      _DashboardMahasiswaScreenState();
}

class _DashboardMahasiswaScreenState extends State<DashboardMahasiswaScreen> {
  String searchQuery = '';
  String selectedCategory = 'Semua Organisasi';

  final TextEditingController searchController = TextEditingController();

  // Data Dummy 6 Organisasi sesuai referensi gambar
  final List _organisasiList = [
    {
      'banner': 'HIMASI',
      'kategori': 'Himpunan',
      'nama': 'HIMASI',
      'kepanjangan': 'Himpunan Mahasiswa Sistem Informasi',
      'deskripsi':
          'Wadah mahasiswa Sistem Informasi untuk mengembangkan kemampuan, kreativitas, dan solidaritas.',
      'ketua': 'Andi Pratama',
      'kontak': 'himasi@amikom.ac.id',
    },
    {
      'banner': 'HIMTI',
      'kategori': 'Himpunan',
      'nama': 'HIMTI',
      'kepanjangan': 'Himpunan Mahasiswa Teknologi Informasi',
      'deskripsi':
          'Wadah mahasiswa Teknologi Informasi untuk mengembangkan pengetahuan dan keterampilan.',
      'ketua': 'Rizky Ramadhan',
      'kontak': 'himti@amikom.ac.id',
    },
    {
      'banner': 'HIMKA',
      'kategori': 'Himpunan',
      'nama': 'HIMKA',
      'kepanjangan': 'Himpunan Mahasiswa Informatika',
      'deskripsi':
          'Organisasi mahasiswa untuk mengembangkan kompetensi di bidang informatika.',
      'ketua': 'Nadia Putri',
      'kontak': 'himka@amikom.ac.id',
    },
    {
      'banner': 'MULTIMEDIA',
      'kategori': 'UKM',
      'nama': 'UKM Multimedia',
      'kepanjangan': 'Unit Kegiatan Mahasiswa Multimedia',
      'deskripsi':
          'Wadah mahasiswa untuk mengembangkan kreativitas dalam desain, video, dan multimedia.',
      'ketua': 'Dimas Saputra',
      'kontak': 'multimedia@amikom.ac.id',
    },
    {
      'banner': 'MUSIK',
      'kategori': 'UKM',
      'nama': 'UKM Musik',
      'kepanjangan': 'Unit Kegiatan Mahasiswa Musik',
      'deskripsi':
          'Tempat mahasiswa mengembangkan minat dan bakat di bidang musik.',
      'ketua': 'Salsa Aulia',
      'kontak': 'musik@amikom.ac.id',
    },
    {
      'banner': 'BASKET',
      'kategori': 'UKM',
      'nama': 'UKM Basket',
      'kepanjangan': 'Unit Kegiatan Mahasiswa Basket',
      'deskripsi':
          'Wadah mahasiswa untuk mengembangkan kemampuan olahraga dan sportivitas.',
      'ketua': 'Fajar Nugroho',
      'kontak': 'basket@amikom.ac.id',
    },
  ];

  List get _filteredOrganisasi {
    return _organisasiList.where((org) {
      final query = searchQuery.toLowerCase();
      final matchesSearch = org['nama'].toString().toLowerCase().contains(query) ||
          org['kepanjangan'].toString().toLowerCase().contains(query);
      final matchesCategory = selectedCategory == 'Semua Organisasi' ||
          org['kategori'] == selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _logout() {
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  // Modal Detail Organisasi saat klik "Lihat Detail"
  void _showDetailModal(Map org) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE2F2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  org['kategori'],
                  style: const TextStyle(
                    color: purple,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  org['nama'],
                  style: const TextStyle(
                    color: purple,
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                  ),
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: 440,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  org['kepanjangan'],
                  style: const TextStyle(
                    color: red,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  org['deskripsi'],
                  style: const TextStyle(
                    color: textColor,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Divider(color: borderColor),
                ),
                Row(
                  children: [
                    const Icon(Icons.person_outline, size: 18, color: purple),
                    const SizedBox(width: 8),
                    Text(
                      'Ketua Umum: ${org['ketua']}',
                      style: const TextStyle(
                        color: darkText,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.email_outlined, size: 18, color: purple),
                    const SizedBox(width: 8),
                    Text(
                      'Email: ${org['kontak']}',
                      style: const TextStyle(
                        color: darkText,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Tutup',
                style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: purple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Pendaftaran ke ${org['nama']} berhasil dikirim!',
                    ),
                    backgroundColor: purple,
                  ),
                );
              },
              child: const Text('Daftar Rekrutmen'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredList = _filteredOrganisasi;

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            // NAVBAR ATAS
            _buildNavbar(),

            // KONTEN SCROLLABLE + FOOTER
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // SECTION HERO & FILTER
                    _buildHeroAndFilter(),

                    // SECTION DAFTAR KARTU ORGANISASI
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 16, 24, 60),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Himpunan dan UKM',
                                style: TextStyle(
                                  color: purple,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Temukan organisasi yang sesuai dengan minatmu.',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 13.5,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${filteredList.length} Organisasi',
                                style: const TextStyle(
                                  color: red,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 24),

                              // GRID KARTU ORGANISASI
                              if (filteredList.isEmpty)
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(40),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: borderColor),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      'Organisasi tidak ditemukan.',
                                      style: TextStyle(
                                        color: textColor,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                )
                              else
                                _buildOrganisasiGrid(filteredList),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // FOOTER UNGU GELAP
                    _buildFooter(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // NAVBAR ATAS
  Widget _buildNavbar() {
    final isMobile = MediaQuery.of(context).size.width < 650;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 48,
        vertical: 14,
      ),
      decoration: const BoxDecoration(
        color: cream,
        border: Border(
          bottom: BorderSide(color: borderColor),
        ),
      ),
      child: Row(
        children: [
          // LOGO AMI-ORG
          const Text(
            'AMI-ORG',
            style: TextStyle(
              color: purple,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),

          const Spacer(),

          // MENU BERANDA
          if (!isMobile)
            TextButton(
              onPressed: () {
                setState(() {
                  searchQuery = '';
                  searchController.clear();
                  selectedCategory = 'Semua Organisasi';
                });
              },
              child: const Text(
                'Beranda',
                style: TextStyle(
                  color: red,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

          const Spacer(),

          // IDENTITAS MAHASISWA AMIKOM
          if (!isMobile) ...[
            const Text(
              'Mahasiswa AMIKOM',
              style: TextStyle(
                color: purple,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 16),
          ],

          // TOMBOL LOGOUT
          OutlinedButton(
            onPressed: _logout,
            style: OutlinedButton.styleFrom(
              foregroundColor: red,
              side: const BorderSide(color: red),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Logout',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // HERO SECTION & PENCARIAN
  Widget _buildHeroAndFilter() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
      child: Column(
        children: [
          const Text(
            'DIREKTORI ORGANISASI',
            style: TextStyle(
              color: red,
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Daftar Himpunan & Organisasi',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: purple,
              fontSize: 32,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: const Text(
              'Temukan berbagai himpunan dan unit kegiatan mahasiswa yang ada di Universitas AMIKOM Yogyakarta.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor,
                fontSize: 14.5,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 28),

          // INPUT PENCARIAN & DROPDOWN KATEGORI
          Wrap(
            spacing: 14,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              SizedBox(
                width: 310,
                child: TextField(
                  controller: searchController,
                  onChanged: (val) => setState(() => searchQuery = val),
                  decoration: InputDecoration(
                    hintText: 'Cari nama himpunan...',
                    hintStyle: const TextStyle(color: textColor, fontSize: 13.5),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: purple, width: 1.5),
                    ),
                  ),
                ),
              ),
              Container(
                width: 210,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: borderColor),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: selectedCategory,
                    isExpanded: true,
                    style: const TextStyle(
                      color: darkText,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                    ),
                    items: ['Semua Organisasi', 'Himpunan', 'UKM']
                        .map((cat) => DropdownMenuItem(
                              value: cat,
                              child: Text(cat),
                            ))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => selectedCategory = val.toString());
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // GRID KARTU ORGANISASI
  Widget _buildOrganisasiGrid(List list) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = 3;
        if (constraints.maxWidth < 650) {
          crossAxisCount = 1;
        } else if (constraints.maxWidth < 980) {
          crossAxisCount = 2;
        }

        const spacing = 22.0;
        final cardWidth =
            (constraints.maxWidth - (spacing * (crossAxisCount - 1))) /
                crossAxisCount;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: list.map((org) {
            return SizedBox(
              width: cardWidth,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: borderColor),
                  boxShadow: [
                    BoxShadow(
                      color: purple.withOpacity(0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // BANNER GRADASI KREM-UNGU
                    Container(
                      height: 170,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFFFCF1DE),
                            Color(0xFFE7DAEC),
                          ],
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        org['banner'],
                        style: const TextStyle(
                          color: purple,
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                    ),

                    // KONTEN KARTU
                    Padding(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // BADGE KATEGORI
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEDE2F2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              org['kategori'],
                              style: const TextStyle(
                                color: purple,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),

                          // NAMA ORGANISASI
                          Text(
                            org['nama'],
                            style: const TextStyle(
                              color: purple,
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),

                          // KEPANJANGAN (MERAH)
                          Text(
                            org['kepanjangan'],
                            style: const TextStyle(
                              color: red,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),

                          // DESKRIPSI
                          Text(
                            org['deskripsi'],
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: textColor,
                              fontSize: 13,
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 22),

                          // TOMBOL LIHAT DETAIL
                          SizedBox(
                            width: double.infinity,
                            height: 44,
                            child: OutlinedButton(
                              onPressed: () => _showDetailModal(org),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: purple,
                                side: const BorderSide(color: purple),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                'Lihat Detail',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  // FOOTER GELAP BAWAH
  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      color: darkPurpleFooter,
      padding: const EdgeInsets.fromLTRB(32, 48, 32, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final isNarrow = constraints.maxWidth < 700;
                  return Wrap(
                    spacing: 40,
                    runSpacing: 28,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: isNarrow ? double.infinity : 300,
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AMI-ORG',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Pusat informasi himpunan dan organisasi mahasiswa Universitas AMIKOM Yogyakarta.',
                              style: TextStyle(
                                color: Color(0xFFD6CBD9),
                                fontSize: 12.5,
                                height: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 150,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Menu',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Beranda',
                              style: TextStyle(
                                color: Color(0xFFD6CBD9),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 180,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Untuk Mahasiswa',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Cari Organisasi',
                              style: TextStyle(
                                color: Color(0xFFD6CBD9),
                                fontSize: 12.5,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Rekrutmen',
                              style: TextStyle(
                                color: Color(0xFFD6CBD9),
                                fontSize: 12.5,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Kegiatan',
                              style: TextStyle(
                                color: Color(0xFFD6CBD9),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 220,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Kontak Kami',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Universitas AMIKOM Yogyakarta',
                              style: TextStyle(
                                color: Color(0xFFD6CBD9),
                                fontSize: 12.5,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Yogyakarta, Indonesia',
                              style: TextStyle(
                                color: Color(0xFFD6CBD9),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 36),
              const Divider(color: Color(0xFF5C4A65)),
              const SizedBox(height: 18),
              const Text(
                '© 2026 AMI-ORG. All rights reserved.',
                style: TextStyle(
                  color: Color(0xFFD6CBD9),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}