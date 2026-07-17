import 'package:flutter/material.dart';

// ─────────────────────────────────────────────
// LANGUAGE SCREEN
// ─────────────────────────────────────────────
class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String _selected = 'Indonesian';

  final List<Map<String, String>> _languages = [
    {'name': 'Indonesian', 'native': 'Bahasa Indonesia', 'flag': '🇮🇩'},
    {'name': 'English', 'native': 'English', 'flag': '🇺🇸'},
    {'name': 'Arabic', 'native': 'العربية', 'flag': '🇸🇦'},
    {'name': 'Malay', 'native': 'Bahasa Melayu', 'flag': '🇲🇾'},
    {'name': 'Chinese', 'native': '中文', 'flag': '🇨🇳'},
    {'name': 'Hindi', 'native': 'हिन्दी', 'flag': '🇮🇳'},
    {'name': 'Japanese', 'native': '日本語', 'flag': '🇯🇵'},
    {'name': 'Korean', 'native': '한국어', 'flag': '🇰🇷'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EFFA),
      appBar: _buildAppBar(context, 'Language'),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8)
                ],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Cari bahasa...',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  prefixIcon:
                      Icon(Icons.search, color: Colors.grey, size: 20),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 3))
                ],
              ),
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: _languages.length,
                separatorBuilder: (_, __) => const Divider(
                    height: 1, indent: 70, color: Color(0xFFF0F0F0)),
                itemBuilder: (_, i) {
                  final lang = _languages[i];
                  final isSelected = lang['name'] == _selected;
                  return GestureDetector(
                    onTap: () {
                      setState(() => _selected = lang['name']!);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(
                            'Bahasa diubah ke ${lang['name']}'),
                        backgroundColor: const Color(0xFF5B2BE7),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ));
                    },
                    child: Container(
                      color: isSelected
                          ? const Color(0xFFF0EEFF)
                          : Colors.transparent,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      child: Row(
                        children: [
                          Text(lang['flag']!,
                              style: const TextStyle(fontSize: 28)),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(lang['name']!,
                                    style: TextStyle(
                                        fontWeight: isSelected
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                        fontSize: 14,
                                        color: isSelected
                                            ? const Color(0xFF5B2BE7)
                                            : const Color(0xFF1A1A2E))),
                                Text(lang['native']!,
                                    style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12)),
                              ],
                            ),
                          ),
                          if (isSelected)
                            const Icon(Icons.check_circle_rounded,
                                color: Color(0xFF5B2BE7), size: 22),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// HELP CENTER SCREEN
// ─────────────────────────────────────────────
class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _expandedFaq = -1;

  final List<Map<String, String>> _faqs = [
    {
      'q': 'Bagaimana cara memesan obat?',
      'a':
          'Buka menu Medicine, pilih obat yang diinginkan, tambahkan ke keranjang, lalu lanjutkan ke checkout.',
    },
    {
      'q': 'Apakah resep dokter diperlukan?',
      'a':
          'Beberapa obat dengan label "Resep" membutuhkan resep dokter yang valid. Upload foto resep saat checkout.',
    },
    {
      'q': 'Berapa lama pengiriman?',
      'a':
          'Regular 3-5 hari, Express 1-2 hari, Same Day untuk hari yang sama (tergantung area).',
    },
    {
      'q': 'Bagaimana cara mengatur pengingat obat?',
      'a':
          'Masuk ke menu Schedule, tambahkan jadwal minum obat, dan aktifkan notifikasi.',
    },
    {
      'q': 'Bisakah saya membatalkan pesanan?',
      'a':
          'Pesanan bisa dibatalkan dalam 1 jam setelah pemesanan sebelum diproses oleh apotek.',
    },
    {
      'q': 'Bagaimana jika obat yang diterima rusak?',
      'a':
          'Hubungi CS kami dalam 24 jam dengan foto produk. Kami akan mengganti atau mengembalikan uang.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EFFA),
      appBar: _buildAppBar(context, 'Help Center'),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8)
                ],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Cari bantuan...',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  prefixIcon:
                      Icon(Icons.search, color: Colors.grey, size: 20),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          // Tabs
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorColor: const Color(0xFF5B2BE7),
              labelColor: const Color(0xFF5B2BE7),
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold),
              tabs: const [
                Tab(text: 'FAQ'),
                Tab(text: 'Hubungi Kami'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildFaqTab(), _buildContactTab()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqTab() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _faqs.length,
      itemBuilder: (_, i) {
        final isExpanded = _expandedFaq == i;
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isExpanded
                  ? const Color(0xFF5B2BE7)
                  : Colors.transparent,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2))
            ],
          ),
          child: ExpansionTile(
            initiallyExpanded: isExpanded,
            onExpansionChanged: (v) =>
                setState(() => _expandedFaq = v ? i : -1),
            leading: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFF0EEFF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text('?',
                    style: TextStyle(
                        color: Color(0xFF5B2BE7),
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
              ),
            ),
            title: Text(_faqs[i]['q']!,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: isExpanded
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: const Color(0xFF1A1A2E))),
            iconColor: const Color(0xFF5B2BE7),
            collapsedIconColor: Colors.grey,
            children: [
              Padding(
                padding:
                    const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Text(_faqs[i]['a']!,
                    style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        height: 1.5)),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildContactTab() {
    final contacts = [
      {
        'icon': Icons.chat_bubble_outline_rounded,
        'label': 'Live Chat',
        'desc': 'Chat langsung dengan CS kami',
        'color': const Color(0xFF5B2BE7),
        'available': '24/7',
      },
      {
        'icon': Icons.phone_outlined,
        'label': 'Telepon',
        'desc': '0800-1234-5678 (Gratis)',
        'color': const Color(0xFF2E7D32),
        'available': '08.00 - 22.00',
      },
      {
        'icon': Icons.email_outlined,
        'label': 'Email',
        'desc': 'support@pharmaapp.com',
        'color': const Color(0xFF1565C0),
        'available': 'Balas dalam 1x24 jam',
      },
      {
        'icon': Icons.messenger_outline_rounded,
        'label': 'WhatsApp',
        'desc': '+62 812-3456-7890',
        'color': const Color(0xFF00897B),
        'available': '08.00 - 22.00',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: contacts.length,
      itemBuilder: (_, i) {
        final c = contacts[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2))
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: (c['color'] as Color).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(c['icon'] as IconData,
                    color: c['color'] as Color, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(c['label'] as String,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(c['desc'] as String,
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 2),
                    Text(c['available'] as String,
                        style: TextStyle(
                            color: (c['color'] as Color),
                            fontSize: 11,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded,
                  color: Colors.grey),
            ],
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// PRIVACY POLICY SCREEN
// ─────────────────────────────────────────────
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = [
      {
        'title': '1. Informasi yang Kami Kumpulkan',
        'content':
            'Kami mengumpulkan informasi yang Anda berikan secara langsung seperti nama, alamat email, nomor telepon, dan informasi kesehatan yang diperlukan untuk layanan kami. Informasi ini digunakan semata-mata untuk meningkatkan pengalaman pengguna.',
      },
      {
        'title': '2. Penggunaan Informasi',
        'content':
            'Informasi Anda digunakan untuk memproses pesanan, memberikan layanan kesehatan, mengirimkan notifikasi penting, dan meningkatkan kualitas aplikasi. Kami tidak menjual data pribadi Anda kepada pihak ketiga.',
      },
      {
        'title': '3. Keamanan Data',
        'content':
            'Kami menerapkan enkripsi SSL/TLS untuk melindungi data Anda. Server kami dilindungi dengan firewall dan sistem keamanan berlapis. Data kesehatan Anda disimpan sesuai standar keamanan HIPAA.',
      },
      {
        'title': '4. Berbagi Data',
        'content':
            'Data Anda hanya dibagikan dengan apotek mitra untuk memproses pesanan, kurir pengiriman, dan pihak berwenang jika diwajibkan oleh hukum. Semua mitra kami terikat perjanjian kerahasiaan.',
      },
      {
        'title': '5. Hak Pengguna',
        'content':
            'Anda berhak mengakses, memperbarui, atau menghapus data pribadi Anda. Anda juga dapat mencabut izin notifikasi kapan saja melalui pengaturan aplikasi.',
      },
      {
        'title': '6. Cookie & Pelacakan',
        'content':
            'Kami menggunakan cookie untuk meningkatkan performa aplikasi dan pengalaman pengguna. Anda dapat mengnonaktifkan cookie melalui pengaturan perangkat Anda.',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF0EFFA),
      appBar: _buildAppBar(context, 'Privacy Policy'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF5B2BE7), Color(0xFF2A00A1)],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.shield_outlined,
                        color: Colors.white, size: 26),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Kebijakan Privasi',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15)),
                        Text('Terakhir diperbarui: 1 Januari 2025',
                            style: TextStyle(
                                color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Policy sections
            ...sections.map((s) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2))
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s['title']!,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Color(0xFF1A1A2E))),
                      const SizedBox(height: 8),
                      Text(s['content']!,
                          style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                              height: 1.6)),
                    ],
                  ),
                )),
            const SizedBox(height: 20),
            // Accept button
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: double.infinity,
                height: 52,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7B4FE0), Color(0xFF2A00A1)],
                  ),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: const Center(
                  child: Text('Saya Setuju',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15)),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// RATE APP SCREEN
// ─────────────────────────────────────────────
class RateAppScreen extends StatefulWidget {
  const RateAppScreen({super.key});

  @override
  State<RateAppScreen> createState() => _RateAppScreenState();
}

class _RateAppScreenState extends State<RateAppScreen> {
  int _rating = 0;
  int _hoverRating = 0;
  final _reviewController = TextEditingController();

  final List<String> _quickTags = [
    '👍 Mudah digunakan',
    '🚀 Cepat & responsif',
    '💊 Produk lengkap',
    '🚚 Pengiriman cepat',
    '💬 CS ramah',
    '💰 Harga terjangkau',
  ];
  final Set<String> _selectedTags = {};

  String get _ratingLabel {
    switch (_rating) {
      case 1: return 'Sangat Buruk 😞';
      case 2: return 'Buruk 😕';
      case 3: return 'Cukup 😐';
      case 4: return 'Bagus 😊';
      case 5: return 'Luar Biasa! 🤩';
      default: return 'Tap bintang untuk memberi rating';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EFFA),
      appBar: _buildAppBar(context, 'Rate the App'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // App icon
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4))
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF5B2BE7), Color(0xFF2A00A1)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.medical_services_rounded,
                        color: Colors.white, size: 44),
                  ),
                  const SizedBox(height: 12),
                  const Text('PharmaApp',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18)),
                  const Text('Apotek Digital Terpercaya',
                      style:
                          TextStyle(color: Colors.grey, fontSize: 13)),
                  const SizedBox(height: 20),
                  // Stars
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (i) => GestureDetector(
                        onTap: () => setState(() => _rating = i + 1),
                        onTapDown: (_) =>
                            setState(() => _hoverRating = i + 1),
                        onTapCancel: () =>
                            setState(() => _hoverRating = 0),
                        child: Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 4),
                          child: Icon(
                            i < (_hoverRating > 0 ? _hoverRating : _rating)
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            color: const Color(0xFFFFB300),
                            size: 44,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Text(
                      _ratingLabel,
                      key: ValueKey(_rating),
                      style: TextStyle(
                        color: _rating > 0
                            ? const Color(0xFF5B2BE7)
                            : Colors.grey,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Quick tags
            if (_rating > 0) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 3))
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Apa yang kamu suka?',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _quickTags.map((tag) {
                        final selected = _selectedTags.contains(tag);
                        return GestureDetector(
                          onTap: () => setState(() {
                            if (selected) {
                              _selectedTags.remove(tag);
                            } else {
                              _selectedTags.add(tag);
                            }
                          }),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFF5B2BE7)
                                  : const Color(0xFFF0EEFF),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(tag,
                                style: TextStyle(
                                    color: selected
                                        ? Colors.white
                                        : const Color(0xFF5B2BE7),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500)),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Review text
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 3))
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Tulis ulasan (opsional)',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5FF),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: const Color(0xFFE0D8FF), width: 1.2),
                      ),
                      child: TextField(
                        controller: _reviewController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          hintText:
                              'Bagikan pengalaman kamu menggunakan aplikasi ini...',
                          hintStyle:
                              TextStyle(color: Colors.grey, fontSize: 13),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Submit button
              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.check_circle_rounded,
                              color: Colors.green, size: 60),
                          const SizedBox(height: 12),
                          const Text('Terima Kasih!',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18)),
                          const SizedBox(height: 6),
                          const Text(
                              'Rating kamu sangat membantu kami berkembang!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.grey, fontSize: 13)),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5B2BE7),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(12)),
                            ),
                            child: const Text('Selesai',
                                style:
                                    TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    ),
                  );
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
                        color: const Color(0xFF5B2BE7)
                            .withValues(alpha: 0.4),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text('Kirim Rating',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15)),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SHARED APP BAR BUILDER
// ─────────────────────────────────────────────
PreferredSizeWidget _buildAppBar(BuildContext context, String title) {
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
    title: Text(title,
        style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 17)),
  );
}