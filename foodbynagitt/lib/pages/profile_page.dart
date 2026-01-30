import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F0FF),
      appBar: AppBar(
        backgroundColor: AppTheme.purple,
        foregroundColor: Colors.white,
        title: const Text('Profil & Informasi'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// LOGO + TITLE
            Column(
              children: [
                SizedBox(
                  width: 100,
                  height: 100,
                  child: Image.asset(
                    'assets/images/logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'FoodByNagit',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Pasti Bikin Balik Lagi',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            /// INFORMASI RESTORAN
            _sectionTitle('Informasi Restoran'),
            _infoCard(
              icon: Icons.location_on,
              title: 'Lokasi',
              value: 'Cikumpay, Campaka, Purwakarta',
            ),
            _infoCard(
              icon: Icons.access_time,
              title: 'Jam Buka',
              value: '10.00 - 22.00 WIB',
            ),
            _infoCard(
              icon: Icons.phone,
              title: 'Telepon',
              value: '0895-3928-4145',
            ),
            _infoCard(
              icon: Icons.star,
              title: 'Rating',
              value: '4.8 / 5.0',
            ),

            const SizedBox(height: 24),

            /// TENTANG APLIKASI
            _sectionTitle('Tentang Aplikasi'),
            _infoCard(
              icon: Icons.info_outline,
              title: 'Versi Aplikasi',
              value: 'v1.0.0',
            ),
            _infoCard(
              icon: Icons.code,
              title: 'Dikembangkan oleh',
              value: 'Nazwa Akmalul Firdaus',
            ),

            const SizedBox(height: 32),

            /// LOGOUT BUTTON
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade400,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  _showLogoutDialog(context);
                },
                icon: const Icon(Icons.logout),
                label: const Text('Keluar'),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  /// =======================
  /// LOGOUT DIALOG
  /// =======================
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar Akun?'),
        content: const Text('Apakah Anda yakin ingin keluar dari aplikasi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
            child: const Text(
              'Keluar',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  /// =======================
  /// SECTION TITLE
  /// =======================
  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: AppTheme.purple,
          ),
        ),
      ),
    );
  }

  /// =======================
  /// INFO CARD
  /// =======================
  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: AppTheme.purple.withValues(alpha: 0.15),
            child: Icon(
              icon,
              color: AppTheme.purple,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
