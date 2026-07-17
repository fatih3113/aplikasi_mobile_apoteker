import 'package:flutter/material.dart';
import 'chat_screen.dart';

class DoctorScreen extends StatefulWidget {
  const DoctorScreen({super.key});

  @override
  State<DoctorScreen> createState() => _DoctorScreenState();
}

class _DoctorScreenState extends State<DoctorScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  int _selectedSpecialty = 0;

  final List<String> _specialties = [
    'All',
    'General',
    'Cardiologist',
    'Dermatologist',
    'Neurologist',
  ];

  final List<Map<String, dynamic>> _doctors = [
    {
      'name': 'Dr. Sari Dewi',
      'specialty': 'General',
      'rating': '4.9',
      'reviews': '128',
      'experience': '8 years',
      'avatarColor': const Color(0xFF7B4FE0),
      'avatarBg': const Color(0xFFEDE8FF),
      'initials': 'SD',
      'available': true,
      'hospital': 'RS Hermina Jakarta',
    },
    {
      'name': 'Dr. Ahmad Rizki',
      'specialty': 'Cardiologist',
      'rating': '4.8',
      'reviews': '95',
      'experience': '12 years',
      'avatarColor': const Color(0xFF1976D2),
      'avatarBg': const Color(0xFFE3F2FD),
      'initials': 'AR',
      'available': true,
      'hospital': 'RS Siloam Jakarta',
    },
    {
      'name': 'Dr. Maya Putri',
      'specialty': 'Dermatologist',
      'rating': '4.7',
      'reviews': '210',
      'experience': '6 years',
      'avatarColor': const Color(0xFFD81B60),
      'avatarBg': const Color(0xFFFCE4EC),
      'initials': 'MP',
      'available': false,
      'hospital': 'Klinik Sehat Bersama',
    },
    {
      'name': 'Dr. Budi Santoso',
      'specialty': 'Neurologist',
      'rating': '4.9',
      'reviews': '77',
      'experience': '15 years',
      'avatarColor': const Color(0xFF388E3C),
      'avatarBg': const Color(0xFFE8F5E9),
      'initials': 'BS',
      'available': true,
      'hospital': 'RS Pondok Indah',
    },
    {
      'name': 'Dr. Lina Kartika',
      'specialty': 'General',
      'rating': '4.6',
      'reviews': '154',
      'experience': '5 years',
      'avatarColor': const Color(0xFFF57C00),
      'avatarBg': const Color(0xFFFFF3E0),
      'initials': 'LK',
      'available': true,
      'hospital': 'Klinik Medika Prima',
    },
  ];

  List<Map<String, dynamic>> get _filteredDoctors {
    if (_selectedSpecialty == 0) return _doctors;
    final spec = _specialties[_selectedSpecialty];
    return _doctors.where((d) => d['specialty'] == spec).toList();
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
                    _buildFeaturedBanner(),
                    const SizedBox(height: 20),
                    _buildSpecialtyFilter(),
                    const SizedBox(height: 16),
                    ..._filteredDoctors.map((d) => _buildDoctorCard(d)),
                  ],
                ),
              ),
            ),
          ],
        ),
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
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.maybePop(context),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha :0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.arrow_back_ios_new,
                      color: Colors.white, size: 16),
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Text(
                  'Find a Doctor',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha :0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(Icons.search_rounded,
                    color: Colors.white.withValues(alpha :0.6), size: 18),
                const SizedBox(width: 8),
                Text(
                  'Search doctors, specialties...',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha :0.5), fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF7B4FE0), Color(0xFF4A1FBF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha :0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Gratis Konsultasi',
                    style: TextStyle(
                        color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Konsultasi dengan dokter\nsecara gratis setiap hari',
                  style: TextStyle(
                      color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, height: 1.3),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Mulai Konsultasi',
                    style: TextStyle(
                        color: Color(0xFF5B2BE7),
                        fontSize: 12,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha :0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.medical_services_outlined,
                color: Colors.white, size: 40),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialtyFilter() {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _specialties.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final selected = i == _selectedSpecialty;
          return GestureDetector(
            onTap: () => setState(() => _selectedSpecialty = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFF5B2BE7) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected
                      ? const Color(0xFF5B2BE7)
                      : const Color(0xFFEEEEF5),
                ),
              ),
              child: Text(
                _specialties[i],
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                  color: selected ? Colors.white : const Color(0xFF888890),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDoctorCard(Map<String, dynamic> d) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DoctorChatScreen(
            doctorName: d['name'] as String,
            specialty: d['specialty'] as String,
            initials: d['initials'] as String,
            avatarColor: d['avatarColor'] as Color,
            avatarBg: d['avatarBg'] as Color,
            isAvailable: d['available'] as bool,
          ),
        ),
      ),
      child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFEEEEF5)),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: d['avatarBg'] as Color,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    d['initials'] as String,
                    style: TextStyle(
                      color: d['avatarColor'] as Color,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 2,
                right: 2,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: (d['available'] as bool)
                        ? const Color(0xFF4CAF50)
                        : const Color(0xFFBDBDBD),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  d['name'] as String,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A2E)),
                ),
                const SizedBox(height: 2),
                Text(
                  '${d['specialty']} · ${d['experience']}',
                  style: const TextStyle(fontSize: 12, color: Color(0xFF888890)),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        color: Color(0xFFFFC107), size: 14),
                    const SizedBox(width: 3),
                    Text(
                      d['rating'] as String,
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A1A2E)),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(${d['reviews']} reviews)',
                      style: const TextStyle(
                          fontSize: 11, color: Color(0xFF888890)),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined,
                        size: 12, color: Colors.grey.shade500),
                    const SizedBox(width: 3),
                    Flexible(
                      child: Text(
                        d['hospital'] as String,
                        style: TextStyle(
                            fontSize: 11, color: Colors.grey.shade500),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DoctorChatScreen(
                  doctorName: d['name'] as String,
                  specialty: d['specialty'] as String,
                  initials: d['initials'] as String,
                  avatarColor: d['avatarColor'] as Color,
                  avatarBg: d['avatarBg'] as Color,
                  isAvailable: d['available'] as bool,
                ),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: (d['available'] as bool)
                    ? const Color(0xFF5B2BE7)
                    : const Color(0xFFF5F4FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                (d['available'] as bool) ? 'Chat' : 'Busy',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: (d['available'] as bool)
                      ? Colors.white
                      : const Color(0xFF888890),
                ),
              ),
            ),
          ),
        ],
      ),
    ), // Container
    ); // GestureDetector
  }
}