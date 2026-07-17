import 'package:flutter/material.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() =>
      _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  int _selectedCard = 0;

  final List<Map<String, dynamic>> _cards = [
    {
      'type': 'Visa',
      'number': '**** **** **** 4242',
      'name': 'FATIH MUBAROK',
      'expiry': '12/27',
      'color1': const Color(0xFF1565C0),
      'color2': const Color(0xFF42A5F5),
    },
    {
      'type': 'Mastercard',
      'number': '**** **** **** 8888',
      'name': 'FATIH MUBAROK',
      'expiry': '08/26',
      'color1': const Color(0xFF6A1B9A),
      'color2': const Color(0xFFAB47BC),
    },
  ];

  final List<Map<String, dynamic>> _eWallets = [
    {
      'name': 'GoPay',
      'balance': 'Rp 250.000',
      'icon': Icons.account_balance_wallet_rounded,
      'color': const Color(0xFF00897B),
      'linked': true,
    },
    {
      'name': 'OVO',
      'balance': 'Rp 100.000',
      'icon': Icons.wallet_rounded,
      'color': const Color(0xFF6A1B9A),
      'linked': true,
    },
    {
      'name': 'Dana',
      'balance': '-',
      'icon': Icons.payment_rounded,
      'color': const Color(0xFF1565C0),
      'linked': false,
    },
    {
      'name': 'ShopeePay',
      'balance': '-',
      'icon': Icons.shopping_bag_outlined,
      'color': const Color(0xFFE53935),
      'linked': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EFFA),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Kartu Kredit/Debit ───────────────
            _sectionTitle('Kartu Kredit / Debit'),
            const SizedBox(height: 12),
            SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _cards.length + 1,
                itemBuilder: (_, i) {
                  if (i == _cards.length) return _buildAddCardButton();
                  return _buildCreditCard(_cards[i], i);
                },
              ),
            ),
            const SizedBox(height: 24),

            // ── E-Wallet ─────────────────────────
            _sectionTitle('Dompet Digital'),
            const SizedBox(height: 12),
            Container(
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
                children: _eWallets.asMap().entries.map((entry) {
                  final i = entry.key;
                  final w = entry.value;
                  return Column(
                    children: [
                      _buildWalletItem(w),
                      if (i < _eWallets.length - 1)
                        const Divider(
                            height: 1,
                            indent: 70,
                            color: Color(0xFFF0F0F0)),
                    ],
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),

            // ── Transfer Bank ─────────────────────
            _sectionTitle('Transfer Bank'),
            const SizedBox(height: 12),
            _buildBankCard('BCA', '1234567890', const Color(0xFF1565C0)),
            const SizedBox(height: 8),
            _buildBankCard(
                'Mandiri', '0987654321', const Color(0xFFFF8F00)),
            const SizedBox(height: 40),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddPaymentSheet,
        backgroundColor: const Color(0xFF5B2BE7),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Tambah',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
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
      title: const Text('Payment Methods',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 17)),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(title,
        style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: Color(0xFF1A1A2E)));
  }

  Widget _buildCreditCard(Map<String, dynamic> card, int index) {
    final selected = index == _selectedCard;
    return GestureDetector(
      onTap: () => setState(() => _selectedCard = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 240,
        margin: EdgeInsets.only(right: 12, bottom: selected ? 0 : 6),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [card['color1'], card['color2']],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: (card['color1'] as Color).withValues(alpha: 0.5),
              blurRadius: selected ? 20 : 8,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Dekorasi lingkaran
            Positioned(
              right: -20,
              top: -20,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.08),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(card['type'],
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                      if (selected)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('Utama',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold)),
                        ),
                    ],
                  ),
                  const Spacer(),
                  Text(card['number'],
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          letterSpacing: 2)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(card['name'],
                          style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 11)),
                      Text('EXP ${card['expiry']}',
                          style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddCardButton() {
    return GestureDetector(
      onTap: _showAddPaymentSheet,
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: const Color(0xFFE0D8FF), width: 2),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline_rounded,
                color: Color(0xFF5B2BE7), size: 36),
            SizedBox(height: 8),
            Text('Tambah Kartu',
                style: TextStyle(
                    color: Color(0xFF5B2BE7),
                    fontWeight: FontWeight.w600,
                    fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildWalletItem(Map<String, dynamic> w) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: (w['color'] as Color).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(w['icon'], color: w['color'], size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(w['name'],
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
                Text(
                  w['linked'] ? w['balance'] : 'Belum terhubung',
                  style: TextStyle(
                      color: w['linked'] ? Colors.green : Colors.grey,
                      fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: w['linked']
                  ? Colors.red.shade50
                  : const Color(0xFFF0EEFF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              w['linked'] ? 'Putus' : 'Hubungkan',
              style: TextStyle(
                color: w['linked']
                    ? Colors.red.shade400
                    : const Color(0xFF5B2BE7),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBankCard(String bank, String account, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child:
                Icon(Icons.account_balance_rounded, color: color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Bank $bank',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                Text(account,
                    style: const TextStyle(
                        color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.copy_outlined, color: Colors.grey, size: 18),
        ],
      ),
    );
  }

  void _showAddPaymentSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            const Text('Tambah Metode Pembayaran',
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 20),
            ...['Kartu Kredit/Debit', 'GoPay', 'OVO', 'Dana', 'ShopeePay']
                .map((item) => ListTile(
                      leading: const Icon(Icons.add_circle_outline,
                          color: Color(0xFF5B2BE7)),
                      title: Text(item),
                      onTap: () => Navigator.pop(context),
                    )),
          ],
        ),
      ),
    );
  }
}