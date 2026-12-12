import 'package:flutter/material.dart';

const Color purple = Color(0xFF80518F);
const Color lightPurple = Color(0xFFA782B5);
const Color softPurpleBg = Color(0xFFEDE2F2);
const Color cream = Color(0xFFFFFCF8);
const Color mainBg = Color(0xFFF6F5F8);
const Color red = Color(0xFFE63946);
const Color textColor = Color(0xFF776D80);
const Color darkText = Color(0xFF3A2D40);
const Color borderColor = Color(0xFFEADCEB);

class DashboardAdminScreen extends StatefulWidget {
  const DashboardAdminScreen({super.key});

  @override
  State<DashboardAdminScreen> createState() => _DashboardAdminScreenState();
}

class _DashboardAdminScreenState extends State<DashboardAdminScreen> {
  String selectedMenu = 'Dashboard';
  bool showAllOrgs = true;

  final List _organisasiList = [
    {
      'no': 1,
      'inisial': 'H',
      'nama': 'HIMASI',
      'kepanjangan': 'Himpunan Mahasiswa Sistem Informasi',
      'kategori': 'Himpunan',
      'status': 'Aktif',
    },
    {
      'no': 2,
      'inisial': 'H',
      'nama': 'HIMTI',
      'kepanjangan': 'Himpunan Mahasiswa Teknologi Informasi',
      'kategori': 'Himpunan',
      'status': 'Aktif',
    },
    {
      'no': 3,
      'inisial': 'H',
      'nama': 'HIMKA',
      'kepanjangan': 'Himpunan Mahasiswa Informatika',
      'kategori': 'Himpunan',
      'status': 'Aktif',
    },
    {
      'no': 4,
      'inisial': 'U',
      'nama': 'UKM Multimedia',
      'kepanjangan': 'Unit Kegiatan Mahasiswa Multimedia',
      'kategori': 'UKM',
      'status': 'Aktif',
    },
    {
      'no': 5,
      'inisial': 'U',
      'nama': 'UKM Musik',
      'kepanjangan': 'Unit Kegiatan Mahasiswa Musik',
      'kategori': 'UKM',
      'status': 'Aktif',
    },
    {
      'no': 6,
      'inisial': 'U',
      'nama': 'UKM Basket',
      'kepanjangan': 'Unit Kegiatan Mahasiswa Basket',
      'kategori': 'UKM',
      'status': 'Aktif',
    },
  ];

  void _logout() {
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  void _showKelolaDialog(Map org, int index) {
    String status = org['status'];
    final namaController = TextEditingController(text: org['nama']);
    final kepanjanganController =
        TextEditingController(text: org['kepanjangan']);

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: cream,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Text(
                'Kelola ${org['nama']}',
                style: const TextStyle(
                  color: darkText,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Nama Organisasi',
                      style: TextStyle(
                        color: darkText,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: namaController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Kepanjangan',
                      style: TextStyle(
                        color: darkText,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: kepanjanganController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Status Organisasi',
                      style: TextStyle(
                        color: darkText,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    DropdownButtonFormField(
                      value: status,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      items: ['Aktif', 'Nonaktif']
                          .map((e) => DropdownMenuItem(
                                value: e,
                                child: Text(e),
                              ))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setDialogState(() => status = val.toString());
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Batal',
                    style: TextStyle(color: textColor),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purple,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      _organisasiList[index]['nama'] =
                          namaController.text.trim();
                      _organisasiList[index]['kepanjangan'] =
                          kepanjanganController.text.trim();
                      _organisasiList[index]['status'] = status;
                    });
                    Navigator.pop(context);
                  },
                  child: const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 960;

    return Scaffold(
      backgroundColor: mainBg,
      drawer: isDesktop
          ? null
          : Drawer(
              backgroundColor: cream,
              child: _buildSidebar(isDrawer: true),
            ),
      body: SafeArea(
        child: Row(
          children: [
            if (isDesktop)
              SizedBox(
                width: 260,
                child: _buildSidebar(isDrawer: false),
              ),
            Expanded(
              child: Column(
                children: [
                  _buildTopHeader(isDesktop),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        _buildHeroBanner(),
                        const SizedBox(height: 24),
                        _buildRingkasanSistem(),
                        const SizedBox(height: 24),
                        _buildPengelolaanWebsite(),
                        const SizedBox(height: 24),
                        _buildDataOrganisasiTable(),
                        const SizedBox(height: 24),
                        _buildVerifikasiSection(),
                        const SizedBox(height: 18),
                        _buildInfoBanner(),
                        const SizedBox(height: 24),
                        _buildProfilAdminCard(),
                        const SizedBox(height: 30),
                        _buildFooter(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSidebar({required bool isDrawer}) {
    return Container(
      decoration: const BoxDecoration(
        color: cream,
        border: Border(
          right: BorderSide(color: borderColor),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AMI-ORG',
                        style: TextStyle(
                          color: purple,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'ADMIN PANEL',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: softPurpleBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'A',
                          style: TextStyle(
                            color: purple,
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Admin Pusat AMI-ORG',
                              style: TextStyle(
                                color: darkText,
                                fontWeight: FontWeight.w800,
                                fontSize: 12.5,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Administrator',
                              style: TextStyle(
                                color: textColor,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Divider(color: borderColor),
                ),
                _sidebarSectionLabel('MENU UTAMA'),
                _sidebarMenuItem(
                  title: 'Dashboard',
                  icon: Icons.dashboard_rounded,
                  isDrawer: isDrawer,
                ),
                const SizedBox(height: 16),
                _sidebarSectionLabel('PENGELOLAAN WEBSITE'),
                _sidebarMenuItem(
                  title: 'Landing Page',
                  icon: Icons.language_rounded,
                  isDrawer: isDrawer,
                ),
                _sidebarMenuItem(
                  title: 'Data Organisasi',
                  icon: Icons.account_balance_rounded,
                  isDrawer: isDrawer,
                ),
                _sidebarMenuItem(
                  title: 'Data Pengurus',
                  icon: Icons.groups_rounded,
                  isDrawer: isDrawer,
                ),
                const SizedBox(height: 16),
                _sidebarSectionLabel('VERIFIKASI'),
                _sidebarMenuItem(
                  title: 'Verifikasi Organisasi',
                  icon: Icons.assignment_outlined,
                  badgeCount: 3,
                  isDrawer: isDrawer,
                ),
                const SizedBox(height: 16),
                _sidebarSectionLabel('PENGATURAN'),
                _sidebarMenuItem(
                  title: 'Profil Admin',
                  icon: Icons.settings_outlined,
                  isDrawer: isDrawer,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: borderColor),
              ),
            ),
            child: InkWell(
              onTap: _logout,
              borderRadius: BorderRadius.circular(10),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  children: [
                    Icon(Icons.logout_rounded, color: red, size: 19),
                    SizedBox(width: 12),
                    Text(
                      'Keluar',
                      style: TextStyle(
                        color: red,
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sidebarSectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFFA095A8),
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _sidebarMenuItem({
    required String title,
    required IconData icon,
    int? badgeCount,
    required bool isDrawer,
  }) {
    final isActive = selectedMenu == title;

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: isActive ? purple : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            setState(() => selectedMenu = title);
            if (isDrawer) Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 19,
                  color: isActive ? Colors.white : textColor,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: isActive ? Colors.white : darkText,
                      fontSize: 13.5,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
                if (badgeCount != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: const BoxDecoration(
                      color: red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$badgeCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopHeader(bool isDesktop) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        color: cream,
        border: Border(
          bottom: BorderSide(color: borderColor),
        ),
      ),
      child: Row(
        children: [
          if (!isDesktop) ...[
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: purple),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
            const SizedBox(width: 6),
          ],
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dashboard Admin',
                  style: TextStyle(
                    color: darkText,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Selamat datang di panel pengelolaan AMI-ORG.',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: softPurpleBg,
                child: const Text(
                  'A',
                  style: TextStyle(
                    color: purple,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ),
              if (isDesktop) ...[
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Admin Pusat AMI-ORG',
                      style: TextStyle(
                        color: darkText,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      'Admin Pusat',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            purple,
            lightPurple,
          ],
        ),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ADMINISTRATOR AMI-ORG',
                  style: TextStyle(
                    color: Color(0xFFF3E5F5),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Halo, Admin Pusat AMI-ORG!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Kelola informasi website, data himpunan, UKM, dan aktivitas organisasi mahasiswa melalui halaman administrasi ini.',
                  style: TextStyle(
                    color: Color(0xFFF8F0FA),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          if (MediaQuery.of(context).size.width >= 600) ...[
            const SizedBox(width: 20),
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.account_balance_rounded,
                color: Colors.white,
                size: 32,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRingkasanSistem() {
    final items = [
      {
        'title': 'Total Organisasi',
        'count': '6',
        'sub': 'Himpunan dan UKM',
        'icon': Icons.account_balance_rounded,
        'iconBg': softPurpleBg,
        'iconColor': purple,
      },
      {
        'title': 'Total Pengurus',
        'count': '3',
        'sub': 'Seluruh organisasi',
        'icon': Icons.groups_rounded,
        'iconBg': const Color(0xFFFCE8EC),
        'iconColor': darkText,
      },
      {
        'title': 'Menunggu Verifikasi',
        'count': '3',
        'sub': 'Pengajuan organisasi',
        'icon': Icons.assignment_outlined,
        'iconBg': const Color(0xFFFCE8EC),
        'iconColor': red,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ringkasan Sistem',
          style: TextStyle(
            color: darkText,
            fontSize: 16.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        const Text(
          'Informasi umum pengelolaan AMI-ORG.',
          style: TextStyle(
            color: textColor,
            fontSize: 12.5,
          ),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final isSmall = constraints.maxWidth < 680;
            const spacing = 14.0;
            final cardWidth = isSmall
                ? constraints.maxWidth
                : (constraints.maxWidth - (spacing * 2)) / 3;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: items.map((item) {
                return SizedBox(
                  width: cardWidth,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: cream,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: borderColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item['title'] as String,
                              style: const TextStyle(
                                color: textColor,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: item['iconBg'] as Color,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                item['icon'] as IconData,
                                color: item['iconColor'] as Color,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          item['count'] as String,
                          style: const TextStyle(
                            color: purple,
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['sub'] as String,
                          style: const TextStyle(
                            color: textColor,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildPengelolaanWebsite() {
    final actions = [
      {
        'title': 'Kelola Landing Page',
        'desc': 'Atur informasi, banner, dan konten halaman utama AMI-ORG.',
        'icon': Icons.language_rounded,
        'iconBg': softPurpleBg,
        'iconColor': const Color(0xFF2196F3),
        'targetMenu': 'Landing Page',
      },
      {
        'title': 'Kelola Organisasi',
        'desc': 'Tambah, ubah, dan hapus data himpunan maupun UKM.',
        'icon': Icons.account_balance_rounded,
        'iconBg': const Color(0xFFFDF0DF),
        'iconColor': darkText,
        'targetMenu': 'Data Organisasi',
      },
      {
        'title': 'Kelola Pengurus',
        'desc': 'Lihat dan kelola akun pengurus dari seluruh organisasi.',
        'icon': Icons.groups_rounded,
        'iconBg': const Color(0xFFFCE8EC),
        'iconColor': darkText,
        'targetMenu': 'Data Pengurus',
      },
      {
        'title': 'Verifikasi Organisasi',
        'desc': 'Periksa pengajuan dan persetujuan organisasi yang terdaftar.',
        'icon': Icons.assignment_outlined,
        'iconBg': const Color(0xFFFDF0DF),
        'iconColor': Colors.orange,
        'targetMenu': 'Verifikasi Organisasi',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pengelolaan Website',
          style: TextStyle(
            color: darkText,
            fontSize: 16.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        const Text(
          'Pilih bagian website yang ingin dikelola.',
          style: TextStyle(
            color: textColor,
            fontSize: 12.5,
          ),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final isSmall = constraints.maxWidth < 720;
            const spacing = 14.0;
            final cardWidth = isSmall
                ? constraints.maxWidth
                : (constraints.maxWidth - spacing) / 2;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: actions.map((item) {
                return SizedBox(
                  width: cardWidth,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      setState(() {
                        selectedMenu = item['targetMenu'] as String;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: cream,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: borderColor),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: item['iconBg'] as Color,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              item['icon'] as IconData,
                              color: item['iconColor'] as Color,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'] as String,
                                  style: const TextStyle(
                                    color: darkText,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item['desc'] as String,
                                  style: const TextStyle(
                                    color: textColor,
                                    fontSize: 12,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: purple,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  // TABEL DATA HIMPUNAN DAN UKM (AMAN UNTUK LAYAR HP & DESKTOP)
  Widget _buildDataOrganisasiTable() {
    final displayedList =
        showAllOrgs ? _organisasiList : _organisasiList.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Data Himpunan dan UKM',
                    style: TextStyle(
                      color: darkText,
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Daftar organisasi yang terdaftar di AMI-ORG.',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() => showAllOrgs = !showAllOrgs);
              },
              child: Text(
                showAllOrgs ? 'Ringkas' : 'Lihat Semua',
                style: const TextStyle(
                  color: purple,
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: cream,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor),
          ),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 720,
              child: Column(
                children: [
                  Container(
                    color: const Color(0xFFF2EAF5),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    child: const Row(
                      children: [
                        SizedBox(
                          width: 45,
                          child: Text(
                            'No',
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 5,
                          child: Text(
                            'Nama Organisasi',
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Kategori',
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Status',
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 90,
                          child: Center(
                            child: Text(
                              'Aksi',
                              style: TextStyle(
                                color: textColor,
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ...displayedList.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final org = entry.value;
                    final isActive = org['status'] == 'Aktif';

                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: borderColor),
                        ),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 45,
                            child: Text(
                              '${org['no']}',
                              style: const TextStyle(
                                color: textColor,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 5,
                            child: Row(
                              children: [
                                Container(
                                  width: 38,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    color: softPurpleBg,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    org['inisial'],
                                    style: const TextStyle(
                                      color: purple,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        org['nama'],
                                        style: const TextStyle(
                                          color: darkText,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13.5,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        org['kepanjangan'],
                                        style: const TextStyle(
                                          color: textColor,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              org['kategori'],
                              style: const TextStyle(
                                color: textColor,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: isActive
                                      ? const Color(0xFFE6F4EA)
                                      : const Color(0xFFFCE8EC),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  org['status'],
                                  style: TextStyle(
                                    color: isActive
                                        ? const Color(0xFF1E7E34)
                                        : red,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 90,
                            child: Center(
                              child: TextButton(
                                onPressed: () => _showKelolaDialog(org, idx),
                                style: TextButton.styleFrom(
                                  backgroundColor: softPurpleBg,
                                  foregroundColor: purple,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text(
                                  'Kelola',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVerifikasiSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Verifikasi Organisasi',
          style: TextStyle(
            color: darkText,
            fontSize: 16.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        const Text(
          'Pengajuan yang memerlukan pemeriksaan admin.',
          style: TextStyle(
            color: textColor,
            fontSize: 12.5,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: cream,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: borderColor),
          ),
          clipBehavior: Clip.antiAlias,
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
              border: Border(
                left: BorderSide(color: red, width: 4),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFCE8EC),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.assignment_outlined,
                    color: red,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '3 Pengajuan Menunggu Verifikasi',
                        style: TextStyle(
                          color: darkText,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Terdapat pengajuan organisasi atau perubahan data yang perlu diperiksa.',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Menunggu',
                    style: TextStyle(
                      color: Color(0xFFB45309),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF3DF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF4DFB6)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_rounded, color: Color(0xFFE0A82E), size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Informasi: ',
                    style: TextStyle(
                      color: darkText,
                      fontWeight: FontWeight.w800,
                      fontSize: 12.5,
                    ),
                  ),
                  TextSpan(
                    text:
                        'Dashboard ini masih menggunakan data dummy untuk tahap pengembangan. Data statistik dan organisasi nantinya akan diambil dari database.',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfilAdminCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Profil Admin',
          style: TextStyle(
            color: darkText,
            fontSize: 16.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        const Text(
          'Informasi akun administrator AMI-ORG.',
          style: TextStyle(
            color: textColor,
            fontSize: 12.5,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cream,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: softPurpleBg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'A',
                      style: TextStyle(
                        color: purple,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Admin Pusat AMI-ORG',
                          style: TextStyle(
                            color: darkText,
                            fontSize: 16.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Administrator AMI-ORG',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F4EA),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.circle,
                          size: 8,
                          color: Color(0xFF1E7E34),
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Aktif',
                          style: TextStyle(
                            color: Color(0xFF1E7E34),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 18),
                child: Divider(color: borderColor),
              ),
              Row(
                children: [
                  Expanded(
                    child: _profilDetailItem(
                      'Nama Lengkap',
                      'Admin Pusat AMI-ORG',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _profilDetailItem(
                      'Email',
                      'admin@amikom.ac.id',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _profilDetailItem(
                      'Role',
                      'Admin Pusat',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _profilDetailItem(
                      'Hak Akses',
                      'Pengelola Sistem',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _profilDetailItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: textColor,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: darkText,
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: borderColor),
        ),
      ),
      alignment: Alignment.center,
      child: const Text(
        '© 2026 AMI-ORG. All rights reserved.',
        style: TextStyle(
          color: textColor,
          fontSize: 12,
        ),
      ),
    );
  }
}