import 'package:flutter/material.dart';
import 'medicine_screen.dart';
import 'doctor_screen.dart';
import 'schedule_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  // ── Reminder data ────────────────────────────────────────────
  final List<Map<String, dynamic>> _reminders = [
    {
      'name': 'Amoxicillin 500mg',
      'dose': '1 tablet · After meal',
      'time': '08:00 AM',
      'color': const Color(0xFFFFC107),
      'bgColor': const Color(0xFFFFF3E0),
      'badgeBg': const Color(0xFFEDE8FF),
      'badgeText': const Color(0xFF5B2BE7),
      'type': 'bottle',
    },
    {
      'name': 'Paracetamol 500mg',
      'dose': '2 tablets · If needed',
      'time': '12:00 PM',
      'color': const Color(0xFF388E3C),
      'bgColor': const Color(0xFFE8F5E9),
      'badgeBg': const Color(0xFFE8F5E9),
      'badgeText': const Color(0xFF2E7D32),
      'type': 'pill',
    },
    {
      'name': 'Vitamin C 1000mg',
      'dose': '1 tablet · After breakfast',
      'time': '07:00 AM',
      'color': const Color(0xFFE53935),
      'bgColor': const Color(0xFFFFEBEE),
      'badgeBg': const Color(0xFFFFEBEE),
      'badgeText': const Color(0xFFB71C1C),
      'type': 'pill',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4FF),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: SlideTransition(
                position: _slideAnim,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHealthCard(),
                      const SizedBox(height: 22),
                      _buildSectionTitle('Quick access'),
                      const SizedBox(height: 12),
                      _buildQuickAccess(),
                      const SizedBox(height: 22),
                      _buildSectionRow('Today\'s reminder', 'See all'),
                      const SizedBox(height: 12),
                      ..._reminders.map((r) => _buildReminderCard(r)),
                      const SizedBox(height: 22),
                      _buildSectionTitle('Upcoming appointment'),
                      const SizedBox(height: 12),
                      _buildAppointmentCard(),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ── Header ──────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      color: const Color(0xFF3D1A8E),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        left: 20,
        right: 20,
        bottom: 20,
      ),
      child: Column(
        children: [
          // Top Row
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning,',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Fatih Mubarok 👋',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Stack(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFF7B4FE0),
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3), width: 2),
                    ),
                    child: const Icon(Icons.person_outline_rounded,
                        color: Colors.white, size: 22),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF6B6B),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: const Color(0xFF3D1A8E), width: 2),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          // Search Bar
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(Icons.search_rounded,
                    color: Colors.white.withValues(alpha: 0.6), size: 18),
                const SizedBox(width: 8),
                Text(
                  'Search medicines, doctors...',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Health Card ──────────────────────────────────────────────
  Widget _buildHealthCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF7B4FE0), Color(0xFF4A1FBF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5B2BE7).withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            right: -10,
            top: -10,
            child: Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            right: 20,
            bottom: -24,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your health card',
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.75), fontSize: 12),
              ),
              const SizedBox(height: 6),
              const Text(
                'Fatih Mubarok',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildHealthStat('Blood Type', 'A+', Colors.white),
                  const SizedBox(width: 24),
                  _buildHealthStat(
                      'Next Schedule', '28 Mar 2026', Colors.white),
                  const SizedBox(width: 24),
                  _buildHealthStat(
                      'Medication', '3 Active', const Color(0xFFFFD54F)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHealthStat(String label, String value, Color valueColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style:
              TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 11),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
              color: valueColor, fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  // ── Quick Access ─────────────────────────────────────────────
  Widget _buildQuickAccess() {
    final items = [
      {
        'label': 'Medicine',
        'icon': Icons.medication_outlined,
        'bg': const Color(0xFFEDE8FF),
        'iconColor': const Color(0xFF7B4FE0),
      },
      {
        'label': 'Doctor',
        'icon': Icons.person_search_outlined,
        'bg': const Color(0xFFE8F5E9),
        'iconColor': const Color(0xFF388E3C),
      },
      {
        'label': 'Schedule',
        'icon': Icons.calendar_month_outlined,
        'bg': const Color(0xFFFFF8E1),
        'iconColor': const Color(0xFFF9A825),
      },
      {
        'label': 'History',
        'icon': Icons.receipt_long_outlined,
        'bg': const Color(0xFFFFEBEE),
        'iconColor': const Color(0xFFD32F2F),
      },
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: items.map((item) {
        return Expanded(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              margin: EdgeInsets.only(
                right: item != items.last ? 8 : 0,
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: const Color(0xFFEEEEF5), width: 1),
              ),
              child: Column(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: item['bg'] as Color,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      item['icon'] as IconData,
                      color: item['iconColor'] as Color,
                      size: 20,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['label'] as String,
                    style: const TextStyle(
                        fontSize: 11, color: Color(0xFF888890)),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Section Title ────────────────────────────────────────────
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Color(0xFF1A1A2E),
      ),
    );
  }

  Widget _buildSectionRow(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildSectionTitle(title),
        GestureDetector(
          onTap: () {},
          child: const Text(
            'See all',
            style: TextStyle(fontSize: 12, color: Color(0xFF7B4FE0)),
          ),
        ),
      ],
    );
  }

  // ── Reminder Card ────────────────────────────────────────────
  Widget _buildReminderCard(Map<String, dynamic> reminder) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEEEEF5), width: 1),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: reminder['bgColor'] as Color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: reminder['type'] == 'bottle'
                  ? _buildBottleIcon(reminder['color'] as Color)
                  : _buildPillIcon(reminder['color'] as Color),
            ),
          ),
          const SizedBox(width: 12),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reminder['name'] as String,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  reminder['dose'] as String,
                  style: const TextStyle(
                      fontSize: 12, color: Color(0xFF888890)),
                ),
              ],
            ),
          ),
          // Badge
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: reminder['badgeBg'] as Color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              reminder['time'] as String,
              style: TextStyle(
                color: reminder['badgeText'] as Color,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottleIcon(Color color) {
    return Container(
      width: 28,
      height: 32,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child:
          const Icon(Icons.add, color: Colors.white, size: 18),
    );
  }

  Widget _buildPillIcon(Color color) {
    return SizedBox(
      width: 30,
      height: 15,
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(7.5),
                  bottomLeft: Radius.circular(7.5),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.45),
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(7.5),
                  bottomRight: Radius.circular(7.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Appointment Card ─────────────────────────────────────────
  Widget _buildAppointmentCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEEEEF5), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFC5CAE9),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.person_outline_rounded,
                color: Color(0xFF3949AB), size: 26),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dr. Sari Dewi',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'General Practitioner',
                  style: TextStyle(
                      fontSize: 12, color: Color(0xFF888890)),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                '28 Mar',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5B2BE7),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '10:30 AM',
                style: TextStyle(
                    fontSize: 11, color: Colors.grey.shade500),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Bottom Navigation ────────────────────────────────────────
  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_rounded, 'label': 'Home'},
      {'icon': Icons.medication_outlined, 'label': 'Medicine'},
      {'icon': Icons.person_search_outlined, 'label': 'Doctor'},
      {'icon': Icons.calendar_month_outlined, 'label': 'Schedule'},
      {'icon': Icons.person_outline_rounded, 'label': 'Profile'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom + 8,
        top: 10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final isSelected = index == _selectedIndex;
          final isCenter = index == 2;

          void navigate() {
            setState(() => _selectedIndex = index);
            final destinations = <int, Widget>{
              1: const MedicineScreen(),
              2: const DoctorScreen(),
              3: const ScheduleScreen(),
              4: const ProfileScreen(),
            };
            if (destinations.containsKey(index)) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => destinations[index]!),
              ).then((_) => setState(() => _selectedIndex = 0));
            }
          }

          if (isCenter) {
            return GestureDetector(
              onTap: navigate,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7B4FE0), Color(0xFF4A1FBF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF5B2BE7).withValues(alpha: 0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      items[index]['icon'] as IconData,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    items[index]['label'] as String,
                    style: const TextStyle(
                        fontSize: 10, color: Color(0xFFB0B0C3)),
                  ),
                ],
              ),
            );
          }

          return GestureDetector(
            onTap: navigate,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  items[index]['icon'] as IconData,
                  color: isSelected
                      ? const Color(0xFF5B2BE7)
                      : const Color(0xFFB0B0C3),
                  size: 24,
                ),
                const SizedBox(height: 4),
                Text(
                  items[index]['label'] as String,
                  style: TextStyle(
                    fontSize: 10,
                    color: isSelected
                        ? const Color(0xFF5B2BE7)
                        : const Color(0xFFB0B0C3),
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}