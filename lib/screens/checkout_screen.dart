import 'package:flutter/material.dart';
import 'medicine_screen.dart';
import 'home_screen.dart';
class CheckoutScreen extends StatefulWidget {
  final Map<String, int> cart;
  final List<Medicine> medicines;

  const CheckoutScreen({
    super.key,
    required this.cart,
    required this.medicines,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen>
    with SingleTickerProviderStateMixin {
  late Map<String, int> _cart;
  int _selectedPayment = 0;
  int _selectedDelivery = 0;
  bool _isProcessing = false;
  late AnimationController _successController;

  final List<Map<String, dynamic>> _paymentMethods = [
    {'label': 'Transfer Bank', 'icon': Icons.account_balance_rounded, 'color': Color(0xFF5B2BE7)},
    {'label': 'QRIS', 'icon': Icons.qr_code_rounded, 'color': Color(0xFF00897B)},
    {'label': 'Dompet Digital', 'icon': Icons.wallet_rounded, 'color': Color(0xFFFF6D00)},
    {'label': 'Kartu Kredit', 'icon': Icons.credit_card_rounded, 'color': Color(0xFF1565C0)},
  ];

  final List<Map<String, dynamic>> _deliveryOptions = [
    {'label': 'Regular', 'duration': '3-5 hari', 'price': 15000.0},
    {'label': 'Express', 'duration': '1-2 hari', 'price': 35000.0},
    {'label': 'Same Day', 'duration': 'Hari ini', 'price': 55000.0},
  ];

  @override
  void initState() {
    super.initState();
    _cart = Map.from(widget.cart);
    _successController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _successController.dispose();
    super.dispose();
  }

  List<Medicine> get _cartItems => _cart.entries
      .map((e) => widget.medicines.firstWhere((m) => m.id == e.key))
      .toList();

  double get _subtotal => _cart.entries.fold(0, (sum, e) {
        final med = widget.medicines.firstWhere((m) => m.id == e.key);
        return sum + med.price * e.value;
      });

  double get _deliveryFee =>
      _deliveryOptions[_selectedDelivery]['price'] as double;
  double get _tax => _subtotal * 0.11;
  double get _total => _subtotal + _deliveryFee + _tax;

  void _removeItem(String id) {
    setState(() {
      if ((_cart[id] ?? 0) > 1) {
        _cart[id] = _cart[id]! - 1;
      } else {
        _cart.remove(id);
      }
    });
  }

  void _addItem(String id) => setState(() => _cart[id] = (_cart[id] ?? 0) + 1);

  void _processOrder() async {
    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isProcessing = false);
    _showSuccessDialog();
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle_rounded,
                    color: Color(0xFF43A047), size: 48),
              ),
              const SizedBox(height: 20),
              const Text('Pesanan Berhasil!',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E))),
              const SizedBox(height: 8),
              Text(
                'Pesanan kamu sedang diproses.\nEstimasi pengiriman ${_deliveryOptions[_selectedDelivery]['duration']}.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EEFF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Total: Rp ${_formatPrice(_total)}',
                  style: const TextStyle(
                      color: Color(0xFF5B2BE7),
                      fontWeight: FontWeight.bold,
                      fontSize: 15),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const HomeScreen()),
                        (route) => false,
                    );
                    },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5B2BE7),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Kembali ke Beranda',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_cart.isEmpty) {
      return Scaffold(
        backgroundColor: const Color(0xFFF4F6FB),
        appBar: _buildAppBar(),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart_outlined,
                  size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text('Keranjang kosong',
                  style: TextStyle(color: Colors.grey, fontSize: 16)),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Order Items ──────────────────────
            _sectionTitle('Pesanan Kamu', Icons.shopping_bag_outlined),
            const SizedBox(height: 10),
            _buildOrderItems(),
            const SizedBox(height: 20),

            // ── Delivery Address ─────────────────
            _sectionTitle('Alamat Pengiriman', Icons.location_on_outlined),
            const SizedBox(height: 10),
            _buildAddressCard(),
            const SizedBox(height: 20),

            // ── Delivery Options ─────────────────
            _sectionTitle('Pilih Pengiriman', Icons.local_shipping_outlined),
            const SizedBox(height: 10),
            _buildDeliveryOptions(),
            const SizedBox(height: 20),

            // ── Payment Methods ──────────────────
            _sectionTitle('Metode Pembayaran', Icons.payment_outlined),
            const SizedBox(height: 10),
            _buildPaymentMethods(),
            const SizedBox(height: 20),

            // ── Promo Code ───────────────────────
            _buildPromoCode(),
            const SizedBox(height: 20),

            // ── Price Summary ────────────────────
            _sectionTitle('Ringkasan Harga', Icons.receipt_long_outlined),
            const SizedBox(height: 10),
            _buildPriceSummary(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _buildCheckoutBar(),
    );
  }

  // ── AppBar ─────────────────────────────────
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2A00A1), Color(0xFF5B2BE7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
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
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Checkout',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18)),
          Text('Konfirmasi pesanan kamu',
              style: TextStyle(color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }

  // ── Section Title ──────────────────────────
  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF5B2BE7), size: 18),
        const SizedBox(width: 8),
        Text(title,
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Color(0xFF1A1A2E))),
      ],
    );
  }

  // ── Order Items ────────────────────────────
  Widget _buildOrderItems() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: _cartItems.asMap().entries.map((entry) {
          final med = entry.value;
          final qty = _cart[med.id] ?? 0;
          final isLast = entry.key == _cartItems.length - 1;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: med.color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(med.icon, color: med.color, size: 26),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(med.name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Color(0xFF1A1A2E))),
                          Text('${med.dosage} • ${med.unit}',
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 11)),
                          const SizedBox(height: 4),
                          Text('Rp ${_formatPrice(med.price)}',
                              style: const TextStyle(
                                  color: Color(0xFF5B2BE7),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13)),
                        ],
                      ),
                    ),
                    // Counter
                    Row(
                      children: [
                        _smallCounterBtn(Icons.remove, () => _removeItem(med.id)),
                        Container(
                          width: 32,
                          alignment: Alignment.center,
                          child: Text('$qty',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Color(0xFF1A1A2E))),
                        ),
                        _smallCounterBtn(Icons.add, () => _addItem(med.id)),
                      ],
                    ),
                  ],
                ),
              ),
              if (!isLast)
                const Divider(height: 1, color: Color(0xFFF0F0F0)),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _smallCounterBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: const Color(0xFFF0EEFF),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 14, color: const Color(0xFF5B2BE7)),
      ),
    );
  }

  // ── Address Card ───────────────────────────
  Widget _buildAddressCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF0EEFF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.home_rounded,
                color: Color(0xFF5B2BE7), size: 22),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Fatih Mubarok',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xFF1A1A2E))),
                SizedBox(height: 2),
                Text('Jl. Kesehatan No. 12, Kel. Sehat,\nJakarta Selatan 12345',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: const Text('Ubah',
                style: TextStyle(
                    color: Color(0xFF5B2BE7),
                    fontWeight: FontWeight.w600,
                    fontSize: 13)),
          ),
        ],
      ),
    );
  }

  // ── Delivery Options ───────────────────────
  Widget _buildDeliveryOptions() {
    return Row(
      children: _deliveryOptions.asMap().entries.map((entry) {
        final i = entry.key;
        final opt = entry.value;
        final selected = i == _selectedDelivery;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _selectedDelivery = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFF5B2BE7) : Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: selected
                      ? const Color(0xFF5B2BE7)
                      : const Color(0xFFE8E8F0),
                  width: 1.5,
                ),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: const Color(0xFF5B2BE7).withValues(alpha: 0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ]
                    : [],
              ),
              child: Column(
                children: [
                  Text(opt['label'],
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: selected ? Colors.white : const Color(0xFF1A1A2E))),
                  const SizedBox(height: 2),
                  Text(opt['duration'],
                      style: TextStyle(
                          fontSize: 10,
                          color: selected
                              ? Colors.white70
                              : Colors.grey)),
                  const SizedBox(height: 4),
                  Text('Rp ${_formatPrice(opt['price'])}',
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: selected
                              ? Colors.white
                              : const Color(0xFF5B2BE7))),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Payment Methods ────────────────────────
  Widget _buildPaymentMethods() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: _paymentMethods.asMap().entries.map((entry) {
          final i = entry.key;
          final method = entry.value;
          final selected = i == _selectedPayment;
          final isLast = i == _paymentMethods.length - 1;
          return Column(
            children: [
              GestureDetector(
                onTap: () => setState(() => _selectedPayment = i),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: (method['color'] as Color).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(method['icon'] as IconData,
                            color: method['color'] as Color, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(method['label'],
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: Color(0xFF1A1A2E))),
                      ),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selected
                              ? const Color(0xFF5B2BE7)
                              : Colors.transparent,
                          border: Border.all(
                            color: selected
                                ? const Color(0xFF5B2BE7)
                                : Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                        child: selected
                            ? const Icon(Icons.check,
                                color: Colors.white, size: 12)
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
              if (!isLast) const Divider(height: 1, color: Color(0xFFF0F0F0)),
            ],
          );
        }).toList(),
      ),
    );
  }

  // ── Promo Code ─────────────────────────────
  Widget _buildPromoCode() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.local_offer_outlined,
              color: Color(0xFF5B2BE7), size: 20),
          const SizedBox(width: 10),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Masukkan kode promo',
                hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
                border: InputBorder.none,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF5B2BE7),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text('Pakai',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12)),
          ),
        ],
      ),
    );
  }

  // ── Price Summary ──────────────────────────
  Widget _buildPriceSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          _priceRow('Subtotal', _subtotal, isTotal: false),
          const SizedBox(height: 8),
          _priceRow(
              'Ongkos Kirim (${_deliveryOptions[_selectedDelivery]['label']})',
              _deliveryFee,
              isTotal: false),
          const SizedBox(height: 8),
          _priceRow('Pajak (11%)', _tax, isTotal: false),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: Color(0xFFF0F0F0)),
          ),
          _priceRow('Total', _total, isTotal: true),
        ],
      ),
    );
  }

  Widget _priceRow(String label, double amount, {required bool isTotal}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
                color: isTotal ? const Color(0xFF1A1A2E) : Colors.grey,
                fontSize: isTotal ? 15 : 13,
                fontWeight:
                    isTotal ? FontWeight.bold : FontWeight.normal)),
        Text('Rp ${_formatPrice(amount)}',
            style: TextStyle(
                color: isTotal
                    ? const Color(0xFF5B2BE7)
                    : const Color(0xFF1A1A2E),
                fontSize: isTotal ? 16 : 13,
                fontWeight: FontWeight.bold)),
      ],
    );
  }

  // ── Checkout Bar ───────────────────────────
  Widget _buildCheckoutBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, -4)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Pembayaran',
                  style: TextStyle(color: Colors.grey, fontSize: 12)),
              Text('Rp ${_formatPrice(_total)}',
                  style: const TextStyle(
                      color: Color(0xFF5B2BE7),
                      fontWeight: FontWeight.bold,
                      fontSize: 18)),
            ],
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: _isProcessing ? null : _processOrder,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: double.infinity,
              height: 54,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _isProcessing
                      ? [Colors.grey.shade400, Colors.grey.shade500]
                      : [const Color(0xFF7B4FE0), const Color(0xFF2A00A1)],
                ),
                borderRadius: BorderRadius.circular(28),
                boxShadow: _isProcessing
                    ? []
                    : [
                        BoxShadow(
                          color: const Color(0xFF5B2BE7).withValues(alpha: 0.4),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
              ),
              child: Center(
                child: _isProcessing
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2.5))
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.lock_rounded,
                              color: Colors.white, size: 18),
                          SizedBox(width: 8),
                          Text('Bayar Sekarang',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5)),
                        ],
                      ),
              ),
            ),
          ),
        ],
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