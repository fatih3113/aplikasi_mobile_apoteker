import 'package:flutter/material.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _hideCurrentPw = true;
  bool _hideNewPw = true;
  bool _hideConfirmPw = true;

  double _strength = 0;
  String _strengthLabel = '';
  Color _strengthColor = Colors.grey;

  void _checkStrength(String pw) {
    double s = 0;
    if (pw.length >= 8) s += 0.25;
    if (pw.contains(RegExp(r'[A-Z]'))) s += 0.25;
    if (pw.contains(RegExp(r'[0-9]'))) s += 0.25;
    if (pw.contains(RegExp(r'[!@#\$%^&*]'))) s += 0.25;

    String label;
    Color color;
    if (s <= 0.25) {
      label = 'Lemah';
      color = Colors.red;
    } else if (s <= 0.5) {
      label = 'Cukup';
      color = Colors.orange;
    } else if (s <= 0.75) {
      label = 'Kuat';
      color = Colors.blue;
    } else {
      label = 'Sangat Kuat';
      color = Colors.green;
    }
    setState(() {
      _strength = s;
      _strengthLabel = label;
      _strengthColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EFFA),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ── Icon Header ──────────────────────
            Center(
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF5B2BE7), Color(0xFF2A00A1)],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color:
                          const Color(0xFF5B2BE7).withValues(alpha: 0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(Icons.lock_outline_rounded,
                    color: Colors.white, size: 44),
              ),
            ),
            const SizedBox(height: 12),
            const Text('Ubah Password',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Color(0xFF1A1A2E))),
            const SizedBox(height: 4),
            const Text('Pastikan password baru mudah diingat',
                style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 28),

            // ── Form ────────────────────────────
            _buildCard([
              _buildPasswordField('Password Saat Ini', _currentController,
                  _hideCurrentPw,
                  () => setState(() => _hideCurrentPw = !_hideCurrentPw)),
              const SizedBox(height: 4),
              const Divider(height: 24, color: Color(0xFFF0F0F0)),
              _buildPasswordField('Password Baru', _newController,
                  _hideNewPw,
                  () => setState(() => _hideNewPw = !_hideNewPw),
                  onChanged: _checkStrength),
              if (_newController.text.isNotEmpty) ...[
                const SizedBox(height: 8),
                _buildStrengthIndicator(),
              ],
              const SizedBox(height: 8),
              _buildPasswordField('Konfirmasi Password Baru',
                  _confirmController, _hideConfirmPw,
                  () => setState(() => _hideConfirmPw = !_hideConfirmPw)),
            ]),
            const SizedBox(height: 20),

            // ── Tips ────────────────────────────
            _buildTipsCard(),
            const SizedBox(height: 28),

            // ── Save Button ──────────────────────
            _buildSaveButton(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2A00A1), Color(0xFF5B2BE7)],
          ),
        ),
      ),
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.arrow_back_ios_new,
              color: Colors.white, size: 16),
        ),
      ),
      title: const Text('Change Password',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 17)),
    );
  }

  Widget _buildCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children),
    );
  }

  Widget _buildPasswordField(String label,
      TextEditingController controller, bool obscure, VoidCallback toggle,
      {ValueChanged<String>? onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF5B2BE7))),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5FF),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: const Color(0xFFE0D8FF), width: 1.2),
          ),
          child: TextField(
            controller: controller,
            obscureText: obscure,
            onChanged: onChanged,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.lock_outline_rounded,
                  color: Color(0xFF9B86E8), size: 18),
              suffixIcon: GestureDetector(
                onTap: toggle,
                child: Icon(
                  obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: const Color(0xFF9B86E8),
                  size: 18,
                ),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStrengthIndicator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: _strength,
            backgroundColor: Colors.grey.shade200,
            valueColor:
                AlwaysStoppedAnimation<Color>(_strengthColor),
            minHeight: 6,
          ),
        ),
        const SizedBox(height: 4),
        Text('Kekuatan: $_strengthLabel',
            style: TextStyle(
                color: _strengthColor,
                fontSize: 11,
                fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildTipsCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF0EEFF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: const Color(0xFFD0C4FF), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.lightbulb_outline_rounded,
                  color: Color(0xFF5B2BE7), size: 18),
              SizedBox(width: 6),
              Text('Tips Password Aman',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5B2BE7),
                      fontSize: 13)),
            ],
          ),
          const SizedBox(height: 8),
          ...[
            '• Minimal 8 karakter',
            '• Kombinasi huruf besar & kecil',
            '• Mengandung angka',
            '• Mengandung karakter spesial (!@#\$%)',
          ].map((tip) => Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text(tip,
                    style: const TextStyle(
                        color: Colors.grey, fontSize: 12)),
              )),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return GestureDetector(
      onTap: () {
        if (_newController.text != _confirmController.text) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Password baru tidak cocok!'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Password berhasil diubah!'),
            backgroundColor: const Color(0xFF5B2BE7),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)),
          ),
        );
        Navigator.pop(context);
      },
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF7B4FE0), Color(0xFF2A00A1)],
          ),
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(
              color:
                  const Color(0xFF5B2BE7).withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Center(
          child: Text('Simpan Password',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15)),
        ),
      ),
    );
  }
}