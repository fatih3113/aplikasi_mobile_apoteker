import 'package:flutter/material.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  int _selectedDay = 2;
  int _selectedTab = 0;

  final List<String> _tabs = ['Upcoming', 'Completed', 'Cancelled'];

  final List<Map<String, dynamic>> _days = [
    {'day': 'Mon', 'date': '24'},
    {'day': 'Tue', 'date': '25'},
    {'day': 'Wed', 'date': '26'},
    {'day': 'Thu', 'date': '27'},
    {'day': 'Fri', 'date': '28'},
    {'day': 'Sat', 'date': '29'},
    {'day': 'Sun', 'date': '30'},
  ];

  final List<Map<String, dynamic>> _upcoming = [
    {
      'doctor': 'Dr. Sari Dewi',
      'specialty': 'General Practitioner',
      'time': '10:30 AM',
      'date': 'Fri, 28 Mar 2026',
      'type': 'In-person',
      'color': const Color(0xFF7B4FE0),
      'bg': const Color(0xFFEDE8FF),
      'initials': 'SD',
      'hospital': 'RS Hermina Jakarta',
      'status': 'Upcoming',
    },
    {
      'doctor': 'Dr. Ahmad Rizki',
      'specialty': 'Cardiologist',
      'time': '02:00 PM',
      'date': 'Sat, 29 Mar 2026',
      'type': 'Online',
      'color': const Color(0xFF1976D2),
      'bg': const Color(0xFFE3F2FD),
      'initials': 'AR',
      'hospital': 'RS Siloam Jakarta',
      'status': 'Upcoming',
    },
  ];

  final List<Map<String, dynamic>> _completed = [
    {
      'doctor': 'Dr. Maya Putri',
      'specialty': 'Dermatologist',
      'time': '09:00 AM',
      'date': 'Mon, 17 Mar 2026',
      'type': 'In-person',
      'color': const Color(0xFFD81B60),
      'bg': const Color(0xFFFCE4EC),
      'initials': 'MP',
      'hospital': 'Klinik Sehat Bersama',
      'status': 'Completed',
    },
    {
      'doctor': 'Dr. Budi Santoso',
      'specialty': 'Neurologist',
      'time': '11:00 AM',
      'date': 'Wed, 5 Mar 2026',
      'type': 'Online',
      'color': const Color(0xFF388E3C),
      'bg': const Color(0xFFE8F5E9),
      'initials': 'BS',
      'hospital': 'RS Pondok Indah',
      'status': 'Completed',
    },
  ];

  final List<Map<String, dynamic>> _cancelled = [
    {
      'doctor': 'Dr. Lina Kartika',
      'specialty': 'General Practitioner',
      'time': '03:30 PM',
      'date': 'Tue, 11 Mar 2026',
      'type': 'In-person',
      'color': const Color(0xFFF57C00),
      'bg': const Color(0xFFFFF3E0),
      'initials': 'LK',
      'hospital': 'Klinik Medika Prima',
      'status': 'Cancelled',
    },
  ];

  List<Map<String, dynamic>> get _currentList {
    if (_selectedTab == 0) return _upcoming;
    if (_selectedTab == 1) return _completed;
    return _cancelled;
  }

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4FF),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildWeekCalendar(),
                    const SizedBox(height: 20),
                    _buildTabBar(),
                    const SizedBox(height: 16),
                    if (_currentList.isEmpty)
                      _buildEmptyState()
                    else
                      ..._currentList.map((a) => _buildAppointmentCard(a)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: const Color(0xFF5B2BE7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text('Book Appointment',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: const Color(0xFF3D1A8E),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        left: 20,
        right: 20,
        bottom: 22,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.maybePop(context),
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
          const SizedBox(width: 14),
          const Expanded(
            child: Text(
              'My Schedule',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.calendar_today_outlined,
                color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildWeekCalendar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFEEEEF5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'March 2026',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E)),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: const Icon(Icons.chevron_left_rounded,
                        color: Color(0xFFCCCCDD), size: 22),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Icon(Icons.chevron_right_rounded,
                        color: Color(0xFF5B2BE7), size: 22),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(_days.length, (i) {
              final selected = i == _selectedDay;
              return GestureDetector(
                onTap: () => setState(() => _selectedDay = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 38,
                  height: 62,
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFF5B2BE7)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _days[i]['day'] as String,
                        style: TextStyle(
                          fontSize: 11,
                          color: selected
                              ? Colors.white.withValues(alpha: 0.8)
                              : const Color(0xFF888890),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _days[i]['date'] as String,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: selected
                              ? Colors.white
                              : const Color(0xFF1A1A2E),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEEEF5)),
      ),
      child: Row(
        children: List.generate(_tabs.length, (i) {
          final selected = i == _selectedTab;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: selected ? const Color(0xFF5B2BE7) : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  _tabs[i],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                    color: selected ? Colors.white : const Color(0xFF888890),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildAppointmentCard(Map<String, dynamic> a) {
    Color statusColor;
    Color statusBg;
    switch (a['status']) {
      case 'Completed':
        statusColor = const Color(0xFF388E3C);
        statusBg = const Color(0xFFE8F5E9);
        break;
      case 'Cancelled':
        statusColor = const Color(0xFFD32F2F);
        statusBg = const Color(0xFFFFEBEE);
        break;
      default:
        statusColor = const Color(0xFF5B2BE7);
        statusBg = const Color(0xFFEDE8FF);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFEEEEF5)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                    color: a['bg'] as Color, shape: BoxShape.circle),
                child: Center(
                  child: Text(a['initials'] as String,
                      style: TextStyle(
                          color: a['color'] as Color,
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(a['doctor'] as String,
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1A1A2E))),
                    const SizedBox(height: 2),
                    Text(a['specialty'] as String,
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF888890))),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: statusBg, borderRadius: BorderRadius.circular(8)),
                child: Text(a['status'] as String,
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: statusColor)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F7FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoChip(Icons.access_time_rounded, a['time'] as String),
                _buildInfoChip(Icons.calendar_today_outlined, a['date'] as String),
                _buildInfoChip(
                    a['type'] == 'Online'
                        ? Icons.video_call_outlined
                        : Icons.location_on_outlined,
                    a['type'] as String),
              ],
            ),
          ),
          if (a['status'] == 'Upcoming') ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F7FF),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFEEEEF5)),
                      ),
                      child: const Center(
                        child: Text('Cancel',
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFD32F2F))),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      decoration: BoxDecoration(
                        color: const Color(0xFF5B2BE7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text('Reschedule',
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.white)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: const Color(0xFF5B2BE7)),
        const SizedBox(width: 4),
        Text(label,
            style: const TextStyle(fontSize: 11, color: Color(0xFF888890))),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(Icons.calendar_month_outlined,
              size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            'No appointments',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade400),
          ),
        ],
      ),
    );
  }
}