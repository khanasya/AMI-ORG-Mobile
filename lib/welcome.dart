import 'package:flutter/material.dart';

const Color purple = Color(0xFF80518F);
const Color purpleLight = Color(0xFFAB79B8);
const Color cream = Color(0xFFFFF3DE);
const Color background = Color(0xFFFFFCF8);
const Color red = Color(0xFFE63946);
const Color textColor = Color(0xFF776D80);

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey homeKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey orgKey = GlobalKey();
  final GlobalKey eventKey = GlobalKey();
  final GlobalKey merchandiseKey = GlobalKey();

  void scrollToSection(GlobalKey key) {
    final targetContext = key.currentContext;

    if (targetContext != null) {
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message), backgroundColor: purple));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER / NAVBAR
            _buildNavbar(),

            // KONTEN LANDING PAGE
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    _buildHero(),
                    _buildAbout(),
                    _buildOrganizations(),
                    _buildPrograms(),
                    _buildEvents(),
                    _buildMerchandise(),
                    _buildCTA(),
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

  // =====================================================
  // NAVBAR
  // =====================================================

  Widget _buildNavbar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: const BoxDecoration(
        color: cream,
        border: Border(bottom: BorderSide(color: Color(0xFFE9DDCA))),
      ),
      child: Row(
        children: [
          const Text(
            'AMI-ORG',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w900,
              color: purple,
            ),
          ),
          const Spacer(),

          PopupMenuButton<String>(
            icon: const Icon(Icons.menu, color: purple, size: 29),
            color: Colors.white,
            onSelected: (value) {
              switch (value) {
                case 'Beranda':
                  scrollToSection(homeKey);
                  break;
                case 'Tentang Kami':
                  scrollToSection(aboutKey);
                  break;
                case 'Himpunan':
                  scrollToSection(orgKey);
                  break;
                case 'Event':
                  scrollToSection(eventKey);
                  break;
                case 'Merchandise':
                  scrollToSection(merchandiseKey);
                  break;
                case 'Login':
                  Navigator.pushNamed(context, '/login');
                  break;
              }
            },
            itemBuilder: (context) => [
              _menuItem('Beranda'),
              _menuItem('Tentang Kami'),
              _menuItem('Himpunan'),
              _menuItem('Event'),
              _menuItem('Merchandise'),
              _menuItem('Login'),
            ],
          ),
        ],
      ),
    );
  }

  PopupMenuItem<String> _menuItem(String value) {
    return PopupMenuItem<String>(
      value: value,
      child: Text(
        value,
        style: const TextStyle(color: purple, fontWeight: FontWeight.w600),
      ),
    );
  }

  // =====================================================
  // HERO SECTION
  // =====================================================

  Widget _buildHero() {
    return Container(
      key: homeKey,
      width: double.infinity,
      color: background,
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 45),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ORGANISASI MAHASISWA AMIKOM',
            style: TextStyle(
              color: red,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'Kenali Himpunan dan Organisasi Mahasiswa',
            style: TextStyle(
              fontSize: 32,
              height: 1.25,
              fontWeight: FontWeight.w900,
              color: purple,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'Temukan organisasi yang sesuai dengan minatmu, '
            'ikuti kegiatan seru, dan kembangkan dirimu '
            'bersama kami.',
            style: TextStyle(fontSize: 15, height: 1.7, color: textColor),
          ),

          const SizedBox(height: 25),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/login');
                },
                style: _primaryButton(),
                child: const Text('Jelajahi Himpunan'),
              ),
              OutlinedButton(
                onPressed: () => scrollToSection(eventKey),
                style: _outlineButton(),
                child: const Text('Lihat Event'),
              ),
            ],
          ),

          const SizedBox(height: 35),

          // ILUSTRASI HERO
          Container(
            width: double.infinity,
            height: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                colors: [cream, Color(0xFFEBDDED)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.groups_rounded, size: 65, color: purple),
                SizedBox(height: 12),
                Text(
                  'AMI-ORG',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                    color: purple,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Tempat Berkembang dan Berkarya',
                  style: TextStyle(fontSize: 13, color: purple),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // TENTANG KAMI
  // =====================================================

  Widget _buildAbout() {
    final features = [
      {
        'icon': Icons.verified_rounded,
        'title': 'Terpercaya',
        'desc': 'Informasi akurat dan terverifikasi langsung dari pengurus organisasi.',
      },
      {
        'icon': Icons.article_rounded,
        'title': 'Lengkap',
        'desc': 'Semua informasi himpunan, event, dan merchandise dalam satu platform.',
      },
      {
        'icon': Icons.search_rounded,
        'title': 'Mudah Diakses',
        'desc': 'Akses informasi kapan saja dan di mana saja dengan mudah.',
      },
      {
        'icon': Icons.groups_rounded,
        'title': 'Untuk Mahasiswa',
        'desc': 'Dibuat khusus untuk mahasiswa Universitas AMIKOM Yogyakarta.',
      },
    ];

    return Container(
      key: aboutKey,
      width: double.infinity,
      color: cream,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 45),
      child: Column(
        children: [
          _sectionLabel('TENTANG KAMI'),
          const SizedBox(height: 12),

          const Text(
            'Mengenal AMI-ORG',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w900,
              color: purple,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'AMI-ORG adalah pusat informasi himpunan dan '
            'organisasi mahasiswa Universitas AMIKOM Yogyakarta. '
            'Kami hadir untuk memudahkan kamu mendapatkan '
            'informasi seputar organisasi, kegiatan, program kerja, '
            'rekrutmen anggota baru, event, hingga merchandise.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, height: 1.7, color: textColor),
          ),

          const SizedBox(height: 35),

          ...features.map((feature) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 27),
              child: Column(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: purpleLight,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(
                      feature['icon'] as IconData,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    feature['title'] as String,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: purple,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    feature['desc'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.6,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // =====================================================
  // HIMPUNAN UNGGULAN
  // =====================================================

  Widget _buildOrganizations() {
    final organizations = [
      {'name': 'HIMASI', 'desc': 'Himpunan Mahasiswa Sistem Informasi'},
      {'name': 'HIMTI', 'desc': 'Himpunan Mahasiswa Teknologi Informasi'},
      {'name': 'HIMKA', 'desc': 'Himpunan Mahasiswa Ilmu Komputer'},
    ];

    return Container(
      key: orgKey,
      width: double.infinity,
      color: background,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 45),
      child: Column(
        children: [
          const Text(
            'Himpunan Unggulan',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: purple,
            ),
          ),

          const SizedBox(height: 28),

          ...organizations.map((org) {
            return _organizationCard(org['name']!, org['desc']!);
          }),

          const SizedBox(height: 8),

          OutlinedButton(
            onPressed: () =>
                showMessage('Halaman semua himpunan belum dihubungkan.'),
            style: _outlineButton(),
            child: const Text('Lihat Semua Himpunan →'),
          ),
        ],
      ),
    );
  }

  Widget _organizationCard(String name, String desc) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 17),
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: const Color(0xFFEBDCCB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: purple,
            ),
          ),
          const SizedBox(height: 9),
          Text(desc, style: const TextStyle(fontSize: 13, color: textColor)),
          const SizedBox(height: 15),
          OutlinedButton(
            onPressed: () => showMessage('Detail $name belum dihubungkan.'),
            style: _outlineButton(),
            child: const Text('Lihat Detail'),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // PROGRAM KERJA
  // =====================================================

  Widget _buildPrograms() {
    return Container(
      width: double.infinity,
      color: cream,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 45),
      child: Column(
        children: [
          _sectionLabel('KEGIATAN ORGANISASI'),

          const SizedBox(height: 12),

          const Text(
            'Program Kerja Organisasi',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: purple,
            ),
          ),

          const SizedBox(height: 28),

          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFFF8EDE5), Color(0xFFEBDDED)],
              ),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lightbulb_rounded, color: purple, size: 65),
                SizedBox(height: 12),
                Text(
                  'Program Kerja Organisasi',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: purple,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Berkarya dan Berkontribusi',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: purple,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Berbagai program kerja inspiratif yang dijalankan '
            'oleh himpunan dan organisasi mahasiswa untuk '
            'mengembangkan kompetensi, kreativitas, dan '
            'kontribusi positif bagi kampus dan masyarakat.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, height: 1.7, color: textColor),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () =>
                showMessage('Halaman program kerja belum dihubungkan.'),
            style: _primaryButton(),
            child: const Text('Lihat Semua Program Kerja'),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // EVENT TERBARU
  // =====================================================

  Widget _buildEvents() {
    final events = [
      {
        'name': 'Seminar / Workshop HIMASI',
        'date': '20 Mei 2025',
        'time': '09.00 - 13.00 WIB',
        'place': 'Ruang 3.2, Gedung Unit 3',
      },
      {
        'name': 'Tech Talk HIMTI',
        'date': '25 Mei 2025',
        'time': '13.00 - 16.00 WIB',
        'place': 'Online Zoom',
      },
      {
        'name': 'Study Club HIMKA',
        'date': '28 Mei 2025',
        'time': '16.00 - 18.00 WIB',
        'place': 'Ruang 2.1, Gedung Unit 3',
      },
    ];

    return Container(
      key: eventKey,
      width: double.infinity,
      color: background,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 45),
      child: Column(
        children: [
          _sectionLabel('AGENDA KAMPUS'),
          const SizedBox(height: 12),

          const Text(
            'Event Terbaru',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w900,
              color: purple,
            ),
          ),

          const SizedBox(height: 28),

          ...events.map((event) {
            return _eventCard(event);
          }),
        ],
      ),
    );
  }

  Widget _eventCard(Map<String, String> event) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 17),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: const Color(0xFFEBDCCB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            event['name']!,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: purple,
            ),
          ),
          const SizedBox(height: 15),
          _eventInfo(Icons.calendar_today, event['date']!),
          _eventInfo(Icons.access_time, event['time']!),
          _eventInfo(Icons.location_on, event['place']!),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => showMessage('Detail event belum dihubungkan.'),
            style: _outlineButton(),
            child: const Text('Lihat Detail'),
          ),
        ],
      ),
    );
  }

  Widget _eventInfo(IconData icon, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          Icon(icon, size: 14, color: purple),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 12, color: textColor),
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // MERCHANDISE TERBARU
  // =====================================================

  Widget _buildMerchandise() {
    final products = [
      {'name': 'Kaos HIMASI', 'price': 'Rp 100.000'},
      {'name': 'Hoodie HIMTI', 'price': 'Rp 180.000'},
      {'name': 'Tumbler HIMKA', 'price': 'Rp 75.000'},
    ];

    return Container(
      key: merchandiseKey,
      width: double.infinity,
      color: cream,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 45),
      child: Column(
        children: [
          _sectionLabel('PRODUK ORGANISASI'),
          const SizedBox(height: 12),

          const Text(
            'Merchandise Terbaru',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w900,
              color: purple,
            ),
          ),

          const SizedBox(height: 28),

          ...products.map((product) {
            return _productCard(product['name']!, product['price']!);
          }),

          const SizedBox(height: 8),

          OutlinedButton(
            onPressed: () =>
                showMessage('Halaman semua merchandise belum dihubungkan.'),
            style: _outlineButton(),
            child: const Text('Lihat Semua Merchandise →'),
          ),
        ],
      ),
    );
  }

  Widget _productCard(String name, String price) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 17),
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: const Color(0xFFEBDCCB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 115,
            decoration: BoxDecoration(
              color: const Color(0xFFF1E7F4),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.shopping_bag_outlined,
              color: purple,
              size: 55,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            name,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: purple,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            price,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: red,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () =>
                showMessage('Detail merchandise belum dihubungkan.'),
            style: _outlineButton(),
            child: const Text('Lihat Detail'),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // CALL TO ACTION
  // =====================================================

  Widget _buildCTA() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 50),
      decoration: const BoxDecoration(color: purple),
      child: Column(
        children: [
          const Text(
            'MULAI PERJALANANMU',
            style: TextStyle(
              color: Color(0xFFF4DDEB),
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 18),

          const Text(
            'Yuk, Bergabung dan Berkarya Bersama!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'Temukan komunitas, kembangkan potensi, '
            'dan raih pengalaman berharga di organisasi mahasiswa.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 14, height: 1.7),
          ),

          const SizedBox(height: 25),

          ElevatedButton(
            onPressed: () =>
                showMessage('Silakan login untuk mulai bergabung.'),
            style: ElevatedButton.styleFrom(
              backgroundColor: cream,
              foregroundColor: purple,
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 17),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9),
              ),
            ),
            child: const Text(
              'Jelajahi Himpunan Sekarang',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // FOOTER
  // =====================================================

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      color: const Color(0xFF493451),
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'AMI-ORG',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Pusat informasi himpunan dan organisasi '
            'mahasiswa Universitas AMIKOM Yogyakarta.',
            style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.7),
          ),

          const SizedBox(height: 28),

          _footerHeading('Menu'),
          _footerLink('Beranda', () => scrollToSection(homeKey)),
          _footerLink('Himpunan', () => scrollToSection(orgKey)),
          _footerLink('Event', () => scrollToSection(eventKey)),
          _footerLink('Merchandise', () => scrollToSection(merchandiseKey)),
          _footerLink('Tentang Kami', () => scrollToSection(aboutKey)),

          const SizedBox(height: 25),

          _footerHeading('Untuk Mahasiswa'),
          _footerLink(
            'Cara Bergabung',
            () => showMessage('Informasi belum tersedia.'),
          ),
          _footerLink(
            'Program Kerja',
            () => showMessage('Informasi belum tersedia.'),
          ),
          _footerLink('Kegiatan', () => scrollToSection(eventKey)),
          _footerLink(
            'Rekrutmen',
            () => showMessage('Informasi belum tersedia.'),
          ),
          _footerLink('FAQ', () => showMessage('Informasi belum tersedia.')),

          const SizedBox(height: 25),

          _footerHeading('Bantuan'),
          _footerLink(
            'Pusat Bantuan',
            () => showMessage('Pusat bantuan belum tersedia.'),
          ),
          _footerLink(
            'Syarat & Ketentuan',
            () => showMessage('Informasi belum tersedia.'),
          ),
          _footerLink(
            'Kebijakan Privasi',
            () => showMessage('Informasi belum tersedia.'),
          ),
          _footerLink(
            'Kontak Kami',
            () => showMessage('Kontak: ami-org@amikom.ac.id'),
          ),

          const SizedBox(height: 25),

          _footerHeading('Kontak Kami'),

          const Text(
            'Universitas AMIKOM Yogyakarta\n'
            'Jl. Ring Road Utara, Condongcatur,\n'
            'Depok, Sleman, Yogyakarta\n'
            '(0274) 884201\n'
            'ami-org@amikom.ac.id',
            style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.8),
          ),

          const SizedBox(height: 30),

          const Divider(color: Colors.white30),

          const SizedBox(height: 15),

          const Center(
            child: Text(
              '© 2026 AMI-ORG. All rights reserved.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _footerHeading(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _footerLink(String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        child: Text(
          title,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ),
    );
  }

  // =====================================================
  // KOMPONEN BANTUAN
  // =====================================================

  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: red,
        fontSize: 11,
        fontWeight: FontWeight.bold,
        letterSpacing: 2,
      ),
    );
  }

  ButtonStyle _primaryButton() {
    return ElevatedButton.styleFrom(
      backgroundColor: purple,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 0,
    );
  }

  ButtonStyle _outlineButton() {
    return OutlinedButton.styleFrom(
      foregroundColor: purple,
      side: const BorderSide(color: purple),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    );
  }
}
