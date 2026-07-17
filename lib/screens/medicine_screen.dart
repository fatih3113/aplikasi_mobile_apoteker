import 'package:flutter/material.dart';
import 'checkout_screen.dart';

// ── Data Model ─────────────────────────────────
class Medicine {
  final String id;
  final String name;
  final String category;
  final String dosage;
  final String description;
  final double price;
  final String unit;
  final Color color;
  final IconData icon;
  final bool isPopular;
  final bool requiresPrescription;
  final String? imagePath; // ← path gambar lokal (nullable)

  const Medicine({
    required this.id,
    required this.name,
    required this.category,
    required this.dosage,
    required this.description,
    required this.price,
    required this.unit,
    required this.color,
    required this.icon,
    this.isPopular = false,
    this.requiresPrescription = false,
    this.imagePath, // ← opsional
  });
}

// ── Medicine Catalog ───────────────────────────
final List<Medicine> allMedicines = [
  // Antibiotik
  const Medicine(
    id: '1',
    name: 'Amoxicillin',
    category: 'Antibiotik',
    dosage: '500mg',
    description: 'Antibiotik spektrum luas untuk infeksi bakteri',
    price: 45000,
    unit: 'Strip (10 kapsul)',
    color: Color(0xFFFF8C42),
    icon: Icons.medical_services_rounded,
    isPopular: true,
    requiresPrescription: true,
    imagePath: 'assets/images/amoxicillin.jpg', // ← gambar kamu
  ),
  const Medicine(
    id: '2',
    name: 'Azithromycin',
    category: 'Antibiotik',
    dosage: '500mg',
    description: 'Antibiotik untuk infeksi saluran pernapasan',
    price: 78000,
    unit: 'Strip (6 tablet)',
    color: Color(0xFFE53935),
    icon: Icons.medical_services_rounded,
    requiresPrescription: true,
    imagePath: 'assets/images/Azithromycin.jpg', // ← gambar kamu
    // imagePath: null → pakai icon otomatis
  ),
  // Analgetik
  const Medicine(
    id: '3',
    name: 'Paracetamol',
    category: 'Analgetik',
    dosage: '500mg',
    description: 'Pereda nyeri & penurun demam ringan hingga sedang',
    price: 12000,
    unit: 'Strip (10 tablet)',
    color: Color(0xFF5B2BE7),
    icon: Icons.healing_rounded,
    isPopular: true,
    imagePath: 'assets/images/paracetamol.webp', // ← gambar kamu
  ),
  const Medicine(
    id: '4',
    name: 'Ibuprofen',
    category: 'Analgetik',
    dosage: '400mg',
    description: 'Anti-inflamasi & pereda nyeri otot/sendi',
    price: 18500,
    unit: 'Strip (10 tablet)',
    color: Color(0xFF3949AB),
    icon: Icons.healing_rounded,
    imagePath: 'assets/images/Ibuprofen.jpg', // ← gambar kamu
  ),
  const Medicine(
    id: '5',
    name: 'Asam Mefenamat',
    category: 'Analgetik',
    dosage: '500mg',
    description: 'Pereda nyeri menstruasi & nyeri gigi',
    price: 22000,
    unit: 'Strip (10 kapsul)',
    color: Color(0xFF8E24AA),
    icon: Icons.healing_rounded,
    isPopular: true,
    imagePath: 'assets/images/Asam Mefenamat.jpg', // ← gambar kamu
  ),
  // Vitamin
  const Medicine(
    id: '6',
    name: 'Vitamin C',
    category: 'Vitamin',
    dosage: '1000mg',
    description: 'Meningkatkan imunitas & antioksidan kuat',
    price: 35000,
    unit: 'Botol (30 tablet)',
    color: Color(0xFFFB8C00),
    icon: Icons.spa_rounded,
    isPopular: true,
    imagePath: 'assets/images/Vitamin C.jpg', // ← gambar kamu
  ),
  const Medicine(
    id: '7',
    name: 'Vitamin D3',
    category: 'Vitamin',
    dosage: '1000 IU',
    description: 'Menjaga kesehatan tulang & sistem imun',
    price: 48000,
    unit: 'Botol (30 kapsul)',
    color: Color(0xFFFFB300),
    icon: Icons.spa_rounded,
    imagePath: 'assets/images/Vitamin D3.jpg', // ← gambar kamu
  ),
  const Medicine(
    id: '8',
    name: 'Vitamin B Complex',
    category: 'Vitamin',
    dosage: 'Kompleks',
    description: 'Mendukung metabolisme energi & fungsi saraf',
    price: 28000,
    unit: 'Botol (30 tablet)',
    color: Color(0xFF00897B),
    icon: Icons.spa_rounded,
    imagePath: 'assets/images/Vitamin B Complex.webp', // ← gambar kamu
  ),
  // Lambung
  const Medicine(
    id: '9',
    name: 'Omeprazole',
    category: 'Lambung',
    dosage: '20mg',
    description: 'Mengurangi produksi asam lambung berlebih',
    price: 32000,
    unit: 'Strip (10 kapsul)',
    color: Color(0xFF00ACC1),
    icon: Icons.local_hospital_rounded,
    requiresPrescription: true,
    imagePath: 'assets/images/Omeprazole.jpg', // ← gambar kamu
  ),
  const Medicine(
    id: '10',
    name: 'Antasida',
    category: 'Lambung',
    dosage: 'Sirup',
    description: 'Meredakan maag, perih & kembung',
    price: 25000,
    unit: 'Botol (150ml)',
    color: Color(0xFF26A69A),
    icon: Icons.local_hospital_rounded,
    isPopular: true,
    imagePath: 'assets/images/Antasida.jpg', // ← gambar kamu
  ),
  // Alergi
  const Medicine(
    id: '11',
    name: 'Cetirizine',
    category: 'Alergi',
    dosage: '10mg',
    description: 'Antihistamin untuk alergi rinitis & gatal-gatal',
    price: 15000,
    unit: 'Strip (10 tablet)',
    color: Color(0xFF43A047),
    icon: Icons.coronavirus_rounded,
    imagePath: 'assets/images/Cetirizine.jpg', // ← gambar kamu
  ),
  const Medicine(
    id: '12',
    name: 'Loratadine',
    category: 'Alergi',
    dosage: '10mg',
    description: 'Antihistamin non-sedatif untuk alergi kulit',
    price: 20000,
    unit: 'Strip (10 tablet)',
    color: Color(0xFF66BB6A),
    icon: Icons.coronavirus_rounded,
    imagePath: 'assets/images/Loratadine.jpg', // ← gambar kamu
  ),
];

// ── Medicine Store Screen ──────────────────────
class MedicineScreen extends StatefulWidget {
  const MedicineScreen({super.key});

  @override
  State<MedicineScreen> createState() => _MedicineStoreScreenState();
}

class _MedicineStoreScreenState extends State<MedicineScreen>
    with SingleTickerProviderStateMixin {
  final Map<String, int> _cart = {};
  String _selectedCategory = 'Semua';
  String _searchQuery = '';
  late TabController _tabController;

  final List<String> _categories = [
    'Semua', 'Analgetik', 'Antibiotik', 'Vitamin', 'Lambung', 'Alergi'
  ];

  List<Medicine> get _filtered {
    return allMedicines.where((m) {
      final matchCat =
          _selectedCategory == 'Semua' || m.category == _selectedCategory;
      final matchSearch = _searchQuery.isEmpty ||
          m.name.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchCat && matchSearch;
    }).toList();
  }

  int get _cartCount => _cart.values.fold(0, (a, b) => a + b);
  double get _cartTotal => _cart.entries.fold(0, (sum, e) {
        final med = allMedicines.firstWhere((m) => m.id == e.key);
        return sum + med.price * e.value;
      });

  void _addToCart(String id) =>
      setState(() => _cart[id] = (_cart[id] ?? 0) + 1);

  void _removeFromCart(String id) => setState(() {
        if ((_cart[id] ?? 0) > 1) {
          _cart[id] = _cart[id]! - 1;
        } else {
          _cart.remove(id);
        }
      });

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      body: Column(
        children: [
          _buildHeader(),
          _buildSearch(),
          _buildCategoryTabs(),
          Expanded(child: _buildProductGrid()),
        ],
      ),
      bottomNavigationBar: _cartCount > 0 ? _buildCartBar() : null,
    );
  }

  // ── Header ─────────────────────────────────
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2A00A1), Color(0xFF5B2BE7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        left: 20,
        right: 20,
        bottom: 20,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.arrow_back_ios_new,
                  color: Colors.white, size: 16),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Apotek Online',
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
                Text('Toko Obat',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Stack(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.shopping_cart_outlined,
                    color: Colors.white, size: 20),
              ),
              if (_cartCount > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF4081),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: Center(
                      child: Text(
                        '$_cartCount',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Search Bar ─────────────────────────────
  Widget _buildSearch() {
    return Container(
      color: const Color(0xFF5B2BE7),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          onChanged: (v) => setState(() => _searchQuery = v),
          decoration: const InputDecoration(
            hintText: 'Cari obat...',
            hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
            prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ),
    );
  }

  // ── Category Tabs ──────────────────────────
  Widget _buildCategoryTabs() {
    return Container(
      color: Colors.white,
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        itemCount: _categories.length,
        itemBuilder: (_, i) {
          final selected = _categories[i] == _selectedCategory;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = _categories[i]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFF5B2BE7)
                    : const Color(0xFFF0EEFF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _categories[i],
                style: TextStyle(
                  color: selected ? Colors.white : const Color(0xFF5B2BE7),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Product Grid ───────────────────────────
  Widget _buildProductGrid() {
    final items = _filtered;
    if (items.isEmpty) {
      return const Center(
        child: Text('Obat tidak ditemukan',
            style: TextStyle(color: Colors.grey)),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.68,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) => _buildProductCard(items[i]),
    );
  }

  // ── Product Card ───────────────────────────
  Widget _buildProductCard(Medicine med) {
    final qty = _cart[med.id] ?? 0;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Image / Icon Area ───────────────
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: Container(
              height: 105,
              width: double.infinity,
              color: med.color.withValues(alpha: 0.10),
              child: Stack(
                children: [
                  // Gambar atau icon fallback
                  Center(child: _buildMedicineImage(med)),

                  // Badge Populer
                  if (med.isPopular)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF4081),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text('⭐ Populer',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 8,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),

                  // Badge Resep
                  if (med.requiresPrescription)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF9800),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text('📋 Resep',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 8,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // ── Info Area ──────────────────────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    med.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Color(0xFF1A1A2E),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    med.dosage,
                    style: TextStyle(
                        color: med.color,
                        fontSize: 11,
                        fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    med.unit,
                    style: const TextStyle(color: Colors.grey, fontSize: 10),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Text(
                    'Rp ${_formatPrice(med.price)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Color(0xFF5B2BE7),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Add / Counter
                  qty == 0
                      ? GestureDetector(
                          onTap: () => _addToCart(med.id),
                          child: Container(
                            width: double.infinity,
                            height: 30,
                            decoration: BoxDecoration(
                              color: const Color(0xFF5B2BE7),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Center(
                              child: Text('+ Tambah',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ),
                        )
                      : Row(
                          children: [
                            _counterBtn(Icons.remove,
                                () => _removeFromCart(med.id)),
                            Expanded(
                              child: Center(
                                child: Text('$qty',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF5B2BE7))),
                              ),
                            ),
                            _counterBtn(
                                Icons.add, () => _addToCart(med.id)),
                          ],
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Medicine Image dengan Fallback ─────────
  Widget _buildMedicineImage(Medicine med) {
    if (med.imagePath != null) {
      return Image.asset(
        med.imagePath!,
        width: double.infinity,
        height: 105,
        fit: BoxFit.contain,
        // Jika gambar gagal dimuat → fallback ke icon
        errorBuilder: (_, __, ___) => _buildIconFallback(med),
      );
    }
    return _buildIconFallback(med);
  }

  // Icon fallback jika tidak ada gambar
  Widget _buildIconFallback(Medicine med) {
    return Center(
      child: Icon(med.icon, color: med.color, size: 50),
    );
  }

  Widget _counterBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: const Color(0xFFF0EEFF),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: const Color(0xFF5B2BE7)),
      ),
    );
  }

  // ── Cart Bar ───────────────────────────────
  Widget _buildCartBar() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CheckoutScreen(
              cart: _cart,
              medicines: allMedicines,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        height: 56,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF5B2BE7), Color(0xFF2A00A1)],
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF5B2BE7).withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 20),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '$_cartCount',
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text('Lihat Keranjang',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15)),
            const Spacer(),
            Text(
              'Rp ${_formatPrice(_cartTotal)}',
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14),
            ),
            const SizedBox(width: 20),
          ],
        ),
      ),
    );
  }

  String _formatPrice(double price) {
    final str = price.toInt().toString();
    final buffer = StringBuffer();
    for (var i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) buffer.write('.');
      buffer.write(str[i]);
    }
    return buffer.toString();
  }
}