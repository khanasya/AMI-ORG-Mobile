import 'package:flutter/material.dart';

const Color red = Color(0xFFE63946);
const Color cream = Color(0xFFFFF3DE);
const Color background = Color(0xFFFFFCF8);
const Color textColor = Color(0xFF776D80);
const Color darkText = Color(0xFF493451);
const Color borderColor = Color(0xFFF3D8DC);
const Color softRedBg = Color(0xFFFCE8EC);

class DashboardPengurusScreen extends StatefulWidget {
  const DashboardPengurusScreen({super.key});

  @override
  State<DashboardPengurusScreen> createState() =>
      _DashboardPengurusScreenState();
}

class _DashboardPengurusScreenState extends State<DashboardPengurusScreen> {
  String selectedMenu = 'Dashboard';
  String searchQuery = '';
  String selectedStatus = 'Semua status';

  final TextEditingController searchController = TextEditingController();

  final List _programList = [
    {
      'nama': 'Pelatihan Web Development',
      'tanggal': '10 Mei 2025',
      'status': 'Dipublikasikan',
      'dotColor': red,
    },
    {
      'nama': 'Study Club',
      'tanggal': '8 Mei 2025',
      'status': 'Dipublikasikan',
      'dotColor': red,
    },
    {
      'nama': 'Bakti Sosial',
      'tanggal': '25 April 2025',
      'status': 'Dipublikasikan',
      'dotColor': red,
    },
    {
      'nama': 'Seminar Nasional UI/UX',
      'tanggal': '2 Juni 2025',
      'status': 'Draf',
      'dotColor': Colors.orange,
    },
  ];

  final List _menuItems = [
    {'title': 'Dashboard', 'icon': Icons.grid_view_rounded},
    {'title': 'Profil Organisasi', 'icon': Icons.account_balance_outlined},
    {'title': 'Program Kerja', 'icon': Icons.list_alt_rounded},
    {'title': 'Kegiatan & Event', 'icon': Icons.event_note_outlined},
    {'title': 'Rekrutmen', 'icon': Icons.person_add_alt_1_outlined},
    {'title': 'Merchandise', 'icon': Icons.shopping_bag_outlined},
    {'title': 'Pesanan & Transaksi', 'icon': Icons.receipt_long_outlined},
    {'title': 'Laporan', 'icon': Icons.bar_chart_rounded},
    {'title': 'Pengaturan', 'icon': Icons.settings_outlined},
  ];

  List get _filteredPrograms {
    return _programList.where((item) {
      final matchesSearch = item['nama']
          .toString()
          .toLowerCase()
          .contains(searchQuery.toLowerCase());
      final matchesStatus = selectedStatus == 'Semua status' ||
          item['status'] == selectedStatus;
      return matchesSearch && matchesStatus;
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

  void _showFormDialog({Map? existingItem, int? index}) {
    final namaController =
        TextEditingController(text: existingItem?['nama'] ?? '');
    final tanggalController =
        TextEditingController(text: existingItem?['tanggal'] ?? '15 Mei 2025');
    String status = existingItem?['status'] ?? 'Dipublikasikan';

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: background,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Text(
                existingItem == null
                    ? 'Tambah Program / Kegiatan'
                    : 'Edit Program / Kegiatan',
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
                      'Nama Program / Kegiatan',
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
                        hintText: 'Contoh: Workshop Flutter',
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: borderColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: red, width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Tanggal Pelaksanaan',
                      style: TextStyle(
                        color: darkText,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: tanggalController,
                      decoration: InputDecoration(
                        hintText: 'Contoh: 20 Mei 2025',
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: borderColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: red, width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Status Publikasi',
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
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: borderColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: red, width: 1.5),
                        ),
                      ),
                      items: ['Dipublikasikan', 'Draf']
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
                    backgroundColor: red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    if (namaController.text.trim().isEmpty) return;
                    setState(() {
                      final newData = {
                        'nama': namaController.text.trim(),
                        'tanggal': tanggalController.text.trim(),
                        'status': status,
                        'dotColor': status == 'Dipublikasikan'
                            ? red
                            : Colors.orange,
                      };
                      if (index != null) {
                        _programList[index] = newData;
                      } else {
                        _programList.insert(0, newData);
                      }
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

  void _deleteProgram(int index) {
    setState(() {
      _programList.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data berhasil dihapus.'),
        backgroundColor: red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 950;

    return Scaffold(
      backgroundColor: cream,
      drawer: isDesktop
          ? null
          : Drawer(
              backgroundColor: background,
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
                  _buildTopBar(isDesktop),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        _buildPageHeader(),
                        const SizedBox(height: 20),
                        _buildStatsGrid(),
                        const SizedBox(height: 20),
                        _buildBottomSection(isDesktop),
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
        color: background,
        border: Border(
          right: BorderSide(color: borderColor),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 16),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'A',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'AMI-ORG',
                  style: TextStyle(
                    color: red,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(22, 8, 20, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'MENU PENGURUS',
                style: TextStyle(
                  color: Color(0xFFA095A8),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: _menuItems.length,
              itemBuilder: (context, index) {
                final item = _menuItems[index];
                final isActive = selectedMenu == item['title'];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Material(
                    color: isActive ? red : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        setState(() {
                          selectedMenu = item['title'];
                        });
                        if (isDrawer) Navigator.pop(context);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              item['icon'],
                              size: 19,
                              color: isActive ? Colors.white : textColor,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              item['title'],
                              style: TextStyle(
                                color: isActive ? Colors.white : textColor,
                                fontSize: 13.5,
                                fontWeight: isActive
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _logout,
                icon: const Icon(Icons.logout_rounded, color: red, size: 18),
                label: const Text(
                  'Logout',
                  style: TextStyle(
                    color: red,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  side: const BorderSide(color: borderColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: borderColor),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: softRedBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'H',
                    style: TextStyle(
                      color: red,
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'HIMASI',
                      style: TextStyle(
                        color: darkText,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      'Panel Pengurus',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(bool isDesktop) {
    return Container(
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: background,
        border: Border(
          bottom: BorderSide(color: borderColor),
        ),
      ),
      child: Row(
        children: [
          if (!isDesktop) ...[
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: red),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
            const SizedBox(width: 6),
          ],
          if (isDesktop) ...[
            _topNavLink('Beranda'),
            _topNavLink('Himpunan'),
            _topNavLink('Event'),
            _topNavLink('Merchandise'),
          ],
          const Spacer(),
          if (isDesktop) ...[
            const Text(
              'Area Pengurus',
              style: TextStyle(
                color: textColor,
                fontSize: 13,
              ),
            ),
            const SizedBox(width: 16),
          ],
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderColor),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 13,
                  backgroundColor: softRedBg,
                  child: Text(
                    'A',
                    style: TextStyle(
                      color: red,
                      fontWeight: FontWeight.w800,
                      fontSize: 11,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Andi Pratama',
                      style: TextStyle(
                        color: darkText,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      'andi@students.amikom.ac.id',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 9.5,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 4),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 16,
                  color: textColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _topNavLink(String title) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: TextButton(
        onPressed: () {},
        style: TextButton.styleFrom(foregroundColor: red),
        child: Text(
          title,
          style: const TextStyle(
            color: textColor,
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildPageHeader() {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      runSpacing: 14,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PANEL ADMINISTRASI',
              style: TextStyle(
                color: red,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1,
              ),
            ),
            SizedBox(height: 4),
            Wrap(
              children: [
                Text(
                  'Dashboard Pengurus ',
                  style: TextStyle(
                    color: darkText,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  'HIMASI',
                  style: TextStyle(
                    color: red,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4),
            Text(
              'Pantau aktivitas dan kelola informasi organisasi dalam satu tempat.',
              style: TextStyle(
                color: textColor,
                fontSize: 13,
              ),
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () => _showFormDialog(),
          icon: const Icon(Icons.add, size: 18),
          label: const Text(
            'Tambah Data',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: red,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid() {
    final stats = [
      {
        'label': 'Program Kerja Aktif',
        'value': '3',
        'sub': 'Program berjalan',
        'icon': Icons.list_alt_rounded,
      },
      {
        'label': 'Event Mendatang',
        'value': '2',
        'sub': 'Agenda terjadwal',
        'icon': Icons.event_available_rounded,
      },
      {
        'label': 'Pendaftar Rekrutmen',
        'value': '18',
        'sub': 'Calon anggota',
        'icon': Icons.person_outline_rounded,
      },
      {
        'label': 'Pesanan Merchandise',
        'value': '12',
        'sub': 'Pesanan masuk',
        'icon': Icons.shopping_bag_outlined,
      },
      {
        'label': 'Total Transaksi',
        'value': 'Rp 1.250.000',
        'sub': 'Akumulasi transaksi',
        'icon': Icons.payments_outlined,
        'isCurrency': true,
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = 5;
        if (constraints.maxWidth < 550) {
          crossAxisCount = 1;
        } else if (constraints.maxWidth < 900) {
          crossAxisCount = 2;
        } else if (constraints.maxWidth < 1200) {
          crossAxisCount = 3;
        }

        const spacing = 14.0;
        final itemWidth =
            (constraints.maxWidth - (spacing * (crossAxisCount - 1))) /
                crossAxisCount;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: stats.map((stat) {
            return SizedBox(
              width: itemWidth,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: softRedBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        stat['icon'] as IconData,
                        color: red,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            stat['label'] as String,
                            style: const TextStyle(
                              color: textColor,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            stat['value'] as String,
                            style: TextStyle(
                              color: darkText,
                              fontSize: stat['isCurrency'] == true ? 16 : 20,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            stat['sub'] as String,
                            style: const TextStyle(
                              color: Color(0xFFA095A8),
                              fontSize: 11,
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

  Widget _buildBottomSection(bool isDesktop) {
    if (!isDesktop) {
      return Column(
        children: [
          _buildDataTableCard(),
          const SizedBox(height: 20),
          _buildNotesCard(),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 7,
          child: _buildDataTableCard(),
        ),
        const SizedBox(width: 20),
        Expanded(
          flex: 3,
          child: _buildNotesCard(),
        ),
      ],
    );
  }

  Widget _buildDataTableCard() {
    final filtered = _filteredPrograms;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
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
                      'Data Program & Kegiatan',
                      style: TextStyle(
                        color: darkText,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Kelola publikasi informasi organisasi.',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    searchQuery = '';
                    searchController.clear();
                    selectedStatus = 'Semua status';
                  });
                },
                icon: const Text(
                  'Lihat semua',
                  style: TextStyle(
                    color: red,
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                  ),
                ),
                label: const Icon(Icons.arrow_forward, color: red, size: 15),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SizedBox(
                width: 230,
                child: TextField(
                  controller: searchController,
                  onChanged: (val) => setState(() => searchQuery = val),
                  decoration: InputDecoration(
                    hintText: 'Cari nama data...',
                    hintStyle: const TextStyle(color: textColor, fontSize: 13),
                    prefixIcon:
                        const Icon(Icons.search, color: textColor, size: 19),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: red, width: 1.5),
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: borderColor),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: selectedStatus,
                    style: const TextStyle(color: darkText, fontSize: 13),
                    items: ['Semua status', 'Dipublikasikan', 'Draf']
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => selectedStatus = val.toString());
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 620,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: softRedBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Expanded(
                          flex: 4,
                          child: Text(
                            'Nama Data',
                            style: TextStyle(
                              color: darkText,
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Tanggal',
                            style: TextStyle(
                              color: darkText,
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Status Publikasi',
                            style: TextStyle(
                              color: darkText,
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Center(
                            child: Text(
                              'Aksi',
                              style: TextStyle(
                                color: darkText,
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (filtered.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Tidak ada data program yang sesuai.',
                        style: TextStyle(color: textColor),
                      ),
                    )
                  else
                    ...filtered.asMap().entries.map((entry) {
                      final item = entry.value;
                      final originalIndex = _programList.indexOf(item);
                      final isPublished = item['status'] == 'Dipublikasikan';

                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: borderColor),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 4,
                              child: Row(
                                children: [
                                  Container(
                                    width: 7,
                                    height: 7,
                                    decoration: BoxDecoration(
                                      color: item['dotColor'] as Color,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      item['nama'],
                                      style: const TextStyle(
                                        color: darkText,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                item['tanggal'],
                                style: const TextStyle(
                                  color: textColor,
                                  fontSize: 12.5,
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
                                    color: isPublished
                                        ? const Color(0xFFE6F4EA)
                                        : const Color(0xFFFEF3C7),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    item['status'],
                                    style: TextStyle(
                                      color: isPublished
                                          ? const Color(0xFF1E7E34)
                                          : const Color(0xFFB45309),
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  OutlinedButton(
                                    onPressed: () => _showFormDialog(
                                      existingItem: item,
                                      index: originalIndex,
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: darkText,
                                      side:
                                          const BorderSide(color: borderColor),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 8,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text(
                                      'Edit',
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  OutlinedButton(
                                    onPressed: () =>
                                        _deleteProgram(originalIndex),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: red,
                                      side: const BorderSide(
                                          color: Color(0xFFF5C2C7)),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 8,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text(
                                      'Hapus',
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ),
                                ],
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
        ],
      ),
    );
  }

  Widget _buildNotesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: softRedBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.auto_awesome, color: red, size: 20),
          ),
          const SizedBox(height: 14),
          const Text(
            'Catatan',
            style: TextStyle(
              color: darkText,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Pengurus hanya dapat mengelola dan mempublikasikan data milik himpunan atau organisasi sendiri.',
            style: TextStyle(
              color: textColor,
              fontSize: 13,
              height: 1.6,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(color: borderColor),
          ),
          const Text(
            'Tips pengelolaan',
            style: TextStyle(
              color: darkText,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Pastikan informasi yang dipublikasikan sudah benar dan diperbarui secara berkala.',
            style: TextStyle(
              color: textColor,
              fontSize: 12.5,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}