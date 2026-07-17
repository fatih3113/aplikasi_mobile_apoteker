import 'package:flutter/material.dart';
import 'personal_information_screen.dart';
import 'change_password_screen.dart';
import 'payment_methods_screen.dart';
import 'language_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _pushNotifications = true;
  bool _medicationReminders = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EFFA),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header Profil ──────────────────────
            _buildProfileHeader(),

            const SizedBox(height: 24),

            // ── Section: Account ───────────────────
            _buildSectionLabel('Account'),
            const SizedBox(height: 10),
            _buildMenuCard([
              _buildMenuItem(
                icon: Icons.person_outline_rounded,
                iconBg: const Color(0xFFEDE7F6),
                iconColor: const Color(0xFF5B2BE7),
                label: 'Personal Information',
                onTap: () => _navigate(const PersonalInformationScreen()),
              ),
              _buildDivider(),
              _buildMenuItem(
                icon: Icons.lock_outline_rounded,
                iconBg: const Color(0xFFE3F2FD),
                iconColor: const Color(0xFF1565C0),
                label: 'Change Password',
                onTap: () => _navigate(const ChangePasswordScreen()),
              ),
              _buildDivider(),
              _buildMenuItem(
                icon: Icons.credit_card_rounded,
                iconBg: const Color(0xFFE8F5E9),
                iconColor: const Color(0xFF2E7D32),
                label: 'Payment Methods',
                onTap: () => _navigate(const PaymentMethodsScreen()),
              ),
            ]),

            const SizedBox(height: 24),

            // ── Section: Preferences ───────────────
            _buildSectionLabel('Preferences'),
            const SizedBox(height: 10),
            _buildMenuCard([
              _buildToggleItem(
                icon: Icons.notifications_outlined,
                iconBg: const Color(0xFFFFF8E1),
                iconColor: const Color(0xFFF57F17),
                label: 'Push Notifications',
                value: _pushNotifications,
                onChanged: (v) => setState(() => _pushNotifications = v),
              ),
              _buildDivider(),
              _buildToggleItem(
                icon: Icons.alarm_rounded,
                iconBg: const Color(0xFFEDE7F6),
                iconColor: const Color(0xFF5B2BE7),
                label: 'Medication Reminders',
                value: _medicationReminders,
                onChanged: (v) => setState(() => _medicationReminders = v),
              ),
              _buildDivider(),
              _buildMenuItem(
                icon: Icons.language_rounded,
                iconBg: const Color(0xFFE8F5E9),
                iconColor: const Color(0xFF2E7D32),
                label: 'Language',
                trailing: const Text(
                  'Indonesian',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                onTap: () => _navigate(const LanguageScreen()),
              ),
            ]),

            const SizedBox(height: 24),

            // ── Section: Support ───────────────────
            _buildSectionLabel('Support'),
            const SizedBox(height: 10),
            _buildMenuCard([
              _buildMenuItem(
                icon: Icons.help_outline_rounded,
                iconBg: const Color(0xFFE3F2FD),
                iconColor: const Color(0xFF1565C0),
                label: 'Help Center',
                onTap: () => _navigate(const HelpCenterScreen()),
              ),
              _buildDivider(),
              _buildMenuItem(
                icon: Icons.shield_outlined,
                iconBg: const Color(0xFFEDE7F6),
                iconColor: const Color(0xFF5B2BE7),
                label: 'Privacy Policy',
                onTap: () => _navigate(const PrivacyPolicyScreen()),
              ),
              _buildDivider(),
              _buildMenuItem(
                icon: Icons.star_outline_rounded,
                iconBg: const Color(0xFFFFF8E1),
                iconColor: const Color(0xFFF57F17),
                label: 'Rate the App',
                onTap: () => _navigate(const RateAppScreen()),
              ),
            ]),

            const SizedBox(height: 24),

            // ── Logout Button ──────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: _showLogoutDialog,
                child: Container(
                  width: double.infinity,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.red.shade200,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout_rounded,
                          color: Colors.red.shade400, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Log Out',
                        style: TextStyle(
                          color: Colors.red.shade400,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ── Profile Header ─────────────────────────
  Widget _buildProfileHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2A00A1), Color(0xFF5B2BE7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        left: 20,
        right: 20,
        bottom: 28,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Profile',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.edit_outlined,
                    color: Colors.white, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Avatar
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.2),
              border: Border.all(color: Colors.white, width: 3),
            ),
            child: const Icon(Icons.person_rounded,
                color: Colors.white, size: 48),
          ),
          const SizedBox(height: 12),
          const Text('Fatih Mubarok',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('fatih.mubarok@email.com',
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.75),
                  fontSize: 13)),
          const SizedBox(height: 20),
          // Stats row
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _statItem('A+', 'Blood Type'),
                _statDivider(),
                _statItem('52 kg', 'Weight'),
                _statDivider(),
                _statItem('165 cm', 'Height'),
                _statDivider(),
                _statItem('20 y.o', 'Age'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15)),
        const SizedBox(height: 2),
        Text(label,
            style: TextStyle(
                color: Colors.white.withValues(alpha: 0.65),
                fontSize: 11)),
      ],
    );
  }

  Widget _statDivider() {
    return Container(
        height: 28, width: 1, color: Colors.white.withValues(alpha: 0.3));
  }

  // ── Shared Builders ────────────────────────
  Widget _buildSectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(label,
          style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E))),
    );
  }

  Widget _buildMenuCard(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 3)),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String label,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 15, color: Color(0xFF1A1A2E))),
            ),
            trailing ??
                const Icon(Icons.chevron_right_rounded,
                    color: Colors.grey, size: 22),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontSize: 15, color: Color(0xFF1A1A2E))),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF5B2BE7),
            activeTrackColor: const Color(0xFFCEC3F8),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
        height: 1, indent: 74, endIndent: 16, color: Color(0xFFF0F0F0));
  }

  void _navigate(Widget screen) {
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => screen));
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Log Out',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Apakah kamu yakin ingin keluar dari akun?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // tutup dialog
            },
            child: const Text(
              'Batal',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // 🔥 tutup dialog dulu
              Navigator.pop(context);

              // 🔥 pindah ke login & hapus semua halaman
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text(
              'Log Out',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}