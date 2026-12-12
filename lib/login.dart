
import 'package:flutter/material.dart';

const Color purple = Color(0xFF80518F);
const Color cream = Color(0xFFFFF3DE);
const Color background = Color(0xFFFFFCF8);
const Color red = Color(0xFFE63946);
const Color textColor = Color(0xFF776D80);
const Color borderColor = Color(0xFFEADCEB);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  bool obscurePassword = true;
  bool rememberMe = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

// LOGIN SEMENTARA (DUMMY)
  void login(String role) {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email dan kata sandi wajib diisi!'),
          backgroundColor: red,
        ),
      );
      return;
    }

    if (role == 'Admin') {
      if (email == 'admin@amikom.ac.id' && password == '123456') {
        Navigator.pushReplacementNamed(context, '/dashboard-admin');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Email atau kata sandi admin salah!'),
            backgroundColor: red,
          ),
        );
      }
      return;
    }

    if (role == 'Pengurus') {
      if (email == 'andi@students.amikom.ac.id' && password == '123456') {
        Navigator.pushReplacementNamed(context, '/dashboard-pengurus');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Email atau kata sandi pengurus salah!'),
            backgroundColor: red,
          ),
        );
      }
      return;
    }

    if (role == 'Mahasiswa') {
      if (email == 'mahasiswa@students.amikom.ac.id' && password == '123456') {
        Navigator.pushReplacementNamed(context, '/dashboard-mahasiswa');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Email atau kata sandi mahasiswa salah!'),
            backgroundColor: red,
          ),
        );
      }
      return;
    }

    // Role Mahasiswa / lainnya tetap masuk ke halaman profil
    Navigator.pushReplacementNamed(context, '/profile');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            _buildHeader(),

            // KONTEN LOGIN
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 35,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 525,
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 38,
                      ),
                      decoration: BoxDecoration(
                        color: background,
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: borderColor),
                        boxShadow: [
                          BoxShadow(
                            color: purple.withOpacity(0.07),
                            blurRadius: 25,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.stretch,
                        children: [
                          // ICON
                          _buildIcon(),

                          const SizedBox(height: 22),

                          // JUDUL
                          const Text(
                            'Login ke AMI-ORG',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF493451),
                              fontSize: 25,
                              fontWeight: FontWeight.w800,
                            ),
                          ),

                          const SizedBox(height: 13),

                          const Text(
                            'Masuk untuk mengakses informasi '
                            'dan layanan organisasi.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 14,
                              height: 1.7,
                            ),
                          ),

                          const SizedBox(height: 40),

                          // EMAIL
                          _buildLabel('Email'),

                          const SizedBox(height: 10),

                          TextField(
                            controller: emailController,
                            keyboardType:
                                TextInputType.emailAddress,
                            decoration: _inputDecoration(
                              'Masukkan email',
                            ),
                          ),

                          const SizedBox(height: 25),

                          // PASSWORD
                          _buildLabel('Kata Sandi'),

                          const SizedBox(height: 10),

                          TextField(
                            controller: passwordController,
                            obscureText: obscurePassword,
                            decoration: _inputDecoration(
                              'Masukkan kata sandi',
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscurePassword =
                                        !obscurePassword;
                                  });
                                },
                                icon: Icon(
                                  obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: Colors.blueGrey,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 18),

                          // INGAT SAYA DAN LUPA PASSWORD
                          Row(
                            children: [
                              SizedBox(
                                width: 25,
                                height: 25,
                                child: Checkbox(
                                  value: rememberMe,
                                  activeColor: purple,
                                  onChanged: (value) {
                                    setState(() {
                                      rememberMe = value ?? false;
                                    });
                                  },
                                ),
                              ),

                              const SizedBox(width: 5),

                              const Expanded(
                                child: Text(
                                  'Ingat saya',
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 13,
                                  ),
                                ),
                              ),

                              TextButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Fitur lupa kata sandi '
                                        'belum tersedia.',
                                      ),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Lupa kata sandi?',
                                  style: TextStyle(
                                    color: red,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 35),

                          // PEMBATAS
                          Row(
                            children: [
                              const Expanded(
                                child: Divider(
                                  color: borderColor,
                                  thickness: 1.5,
                                ),
                              ),

                              const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Text(
                                  'Login sebagai',
                                  style: TextStyle(
                                    color: Color(0xFF493451),
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),

                              const Expanded(
                                child: Divider(
                                  color: borderColor,
                                  thickness: 1.5,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 25),

                          // TOMBOL LOGIN
                          _buildRoleButtons(),

                          const SizedBox(height: 28),

                          // AJUKAN AKUN PENGURUS
                          Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              const Text(
                                'Belum punya akun pengurus? ',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 13,
                                ),
                              ),

                              GestureDetector(
                                onTap: () {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Fitur pengajuan akun '
                                        'pengurus belum tersedia.',
                                      ),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Ajukan akun pengurus',
                                  style: TextStyle(
                                    color: red,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // KEMBALI KE BERANDA
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                '/welcome',
                                (route) => false,
                              );
                            },
                            child: const Text(
                              'Kembali ke Beranda',
                              style: TextStyle(
                                color: purple,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 15,
      ),
      decoration: const BoxDecoration(
        color: background,
        border: Border(
          bottom: BorderSide(color: borderColor),
        ),
      ),
      child: Row(
        children: [
          Material(
            color: purple,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/welcome',
                  (route) => false,
                );
              },
              child: const SizedBox(
                width: 49,
                height: 49,
                child: Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 27,
                ),
              ),
            ),
          ),

          const SizedBox(width: 18),

          const Text(
            'AMI-ORG',
            style: TextStyle(
              color: purple,
              fontSize: 27,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  // ICON LOGIN
  Widget _buildIcon() {
    return Center(
      child: Container(
        width: 68,
        height: 68,
        decoration: const BoxDecoration(
          color: Color(0xFFF8DDE2),
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.people_outline_rounded,
          color: red,
          size: 35,
        ),
      ),
    );
  }

  // LABEL INPUT
  Widget _buildLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF493451),
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  // DESAIN INPUT
  InputDecoration _inputDecoration(
    String hint, {
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Color(0xFFB8A9BD),
        fontSize: 14,
      ),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: background,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 17,
        vertical: 18,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: const BorderSide(
          color: borderColor,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: const BorderSide(
          color: purple,
          width: 1.5,
        ),
      ),
    );
  }

// TOMBOL LOGIN ADMIN, MAHASISWA, DAN PENGURUS
  Widget _buildRoleButtons() {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 430) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _roleButton(
                '🛡️  Admin',
                () => login('Admin'),
              ),
              const SizedBox(height: 12),
              _roleButton(
                '🎓  Mahasiswa',
                () => login('Mahasiswa'),
              ),
              const SizedBox(height: 12),
              _roleButton(
                '👥  Pengurus',
                () => login('Pengurus'),
              ),
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _roleButton(
              '🛡️  Admin',
              () => login('Admin'),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _roleButton(
                    '🎓  Mahasiswa',
                    () => login('Mahasiswa'),
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: _roleButton(
                    '👥  Pengurus',
                    () => login('Pengurus'),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _roleButton(
    String label,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      height: 58,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: purple,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(9),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
