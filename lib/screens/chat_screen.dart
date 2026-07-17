import 'package:flutter/material.dart';

class DoctorChatScreen extends StatefulWidget {
  final String doctorName;
  final String specialty;
  final String initials;
  final Color avatarColor;
  final Color avatarBg;
  final bool isAvailable;

  const DoctorChatScreen({
    super.key,
    required this.doctorName,
    required this.specialty,
    required this.initials,
    required this.avatarColor,
    required this.avatarBg,
    required this.isAvailable,
  });

  @override
  State<DoctorChatScreen> createState() => _DoctorChatScreenState();
}

class _DoctorChatScreenState extends State<DoctorChatScreen>
    with TickerProviderStateMixin {
  final TextEditingController _msgController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;
  bool _doctorTyping = false;

  final List<_ChatMessage> _messages = [
    _ChatMessage(
      text: 'Hello! Bagaimana Saya Bisa Membantu Anda Hari Ini? 😊',
      isMe: false,
      time: '09:00',
      status: _MsgStatus.read,
    ),
  ];

  // Quick reply suggestions
  final List<String> _quickReplies = [
    'Saya mengalami sakit kepala',
    'Minta isi ulang resep',
    'Tindak lanjut hasil tes',
    'Jadwalkan kunjungan',
  ];

  @override
  void dispose() {
    _msgController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(
        text: text.trim(),
        isMe: true,
        time: _currentTime(),
        status: _MsgStatus.sent,
      ));
      _msgController.clear();
      _isTyping = false;
    });
    _scrollToBottom();
    _simulateDoctorReply();
  }

  void _simulateDoctorReply() {
    setState(() => _doctorTyping = true);
    _scrollToBottom();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        _doctorTyping = false;
        _messages.add(_ChatMessage(
          text: _getAutoReply(_messages.last.text),
          isMe: false,
          time: _currentTime(),
          status: _MsgStatus.read,
        ));
      });
      _scrollToBottom();
    });
  }

  String _getAutoReply(String msg) {
    final lower = msg.toLowerCase();
if (lower.contains('headache')) {
  return 'Saya mengerti. Sudah berapa lama Anda mengalami sakit kepala ini? Apakah disertai demam atau mual?';
    } else if (lower.contains('prescription') || lower.contains('refill')) {
      return 'Tentu, saya bisa membantu. Silakan kirimkan nama obat dan dosis yang ingin Anda isi ulang.';
    } else if (lower.contains('test') || lower.contains('result')) {
      return 'Saya sudah meninjau hasil tes Anda. Semuanya terlihat normal. Mari kita jadwalkan tindak lanjut untuk membahas lebih detail.';
    } else if (lower.contains('schedule') || lower.contains('visit')) {
      return 'Tentu! Saya tersedia pada hari Jumat pukul 10:30 atau Sabtu pukul 14:00. Mana yang lebih cocok untuk Anda?';
    } else {
      return 'Terima kasih sudah berbagi. Bisakah Anda menjelaskan lebih lanjut tentang gejala Anda agar saya bisa membantu dengan lebih baik?';
    }
  }

  String _currentTime() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4FF),
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: Column(
              children: [
                Expanded(child: _buildMessageList()),
                if (_doctorTyping) _buildTypingIndicator(),
                if (_messages.length == 1) _buildQuickReplies(),
                _buildInputBar(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Header ──────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Container(
      color: const Color(0xFF3D1A8E),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 16,
        right: 16,
        bottom: 14,
      ),
      child: Row(
        children: [
          // Back button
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
          const SizedBox(width: 12),

          // Avatar
          Stack(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: widget.avatarBg,
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Colors.white.withValues(alpha: 0.4), width: 2),
                ),
                child: Center(
                  child: Text(
                    widget.initials,
                    style: TextStyle(
                      color: widget.avatarColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 1,
                right: 1,
                child: Container(
                  width: 11,
                  height: 11,
                  decoration: BoxDecoration(
                    color: widget.isAvailable
                        ? const Color(0xFF4CAF50)
                        : const Color(0xFFBDBDBD),
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: const Color(0xFF3D1A8E), width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),

          // Name & status
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.doctorName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: widget.isAvailable
                            ? const Color(0xFF4CAF50)
                            : const Color(0xFFBDBDBD),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      widget.isAvailable ? 'Online' : 'Offline',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.75),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '· ${widget.specialty}',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Action buttons
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.videocam_outlined,
                  color: Colors.white, size: 20),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.more_vert_rounded,
                  color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  // ── Message List ─────────────────────────────────────────────
  Widget _buildMessageList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      itemCount: _messages.length,
      itemBuilder: (_, i) {
        final msg = _messages[i];
        final showDate = i == 0;
        return Column(
          children: [
            if (showDate) _buildDateDivider('Today'),
            _buildBubble(msg),
          ],
        );
      },
    );
  }

  Widget _buildDateDivider(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          const Expanded(
              child: Divider(color: Color(0xFFE0DEF7), thickness: 0.8)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFEDE8FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                label,
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFF7B4FE0)),
              ),
            ),
          ),
          const Expanded(
              child: Divider(color: Color(0xFFE0DEF7), thickness: 0.8)),
        ],
      ),
    );
  }

  Widget _buildBubble(_ChatMessage msg) {
    final isMe = msg.isMe;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Doctor avatar on left
          if (!isMe) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: widget.avatarBg,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  widget.initials,
                  style: TextStyle(
                      color: widget.avatarColor,
                      fontSize: 11,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],

          // Bubble
          Flexible(
            child: Column(
              crossAxisAlignment:
                  isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 10),
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.68,
                  ),
                  decoration: BoxDecoration(
                    color: isMe
                        ? const Color(0xFF5B2BE7)
                        : Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(18),
                      topRight: const Radius.circular(18),
                      bottomLeft: Radius.circular(isMe ? 18 : 4),
                      bottomRight: Radius.circular(isMe ? 4 : 18),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    msg.text,
                    style: TextStyle(
                      fontSize: 14,
                      color: isMe ? Colors.white : const Color(0xFF1A1A2E),
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      msg.time,
                      style: const TextStyle(
                          fontSize: 10, color: Color(0xFFB0B0C3)),
                    ),
                    if (isMe) ...[
                      const SizedBox(width: 4),
                      _buildStatusIcon(msg.status),
                    ],
                  ],
                ),
              ],
            ),
          ),

          if (isMe) const SizedBox(width: 4),
        ],
      ),
    );
  }

  Widget _buildStatusIcon(_MsgStatus status) {
    switch (status) {
      case _MsgStatus.sent:
        return const Icon(Icons.check_rounded,
            size: 12, color: Color(0xFFB0B0C3));
      case _MsgStatus.delivered:
        return const Icon(Icons.done_all_rounded,
            size: 12, color: Color(0xFFB0B0C3));
      case _MsgStatus.read:
        return const Icon(Icons.done_all_rounded,
            size: 12, color: Color(0xFF5B2BE7));
    }
  }

  // ── Typing Indicator ─────────────────────────────────────────
  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: widget.avatarBg,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(widget.initials,
                  style: TextStyle(
                      color: widget.avatarColor,
                      fontSize: 11,
                      fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(18),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) {
                return _TypingDot(delay: Duration(milliseconds: i * 200));
              }),
            ),
          ),
        ],
      ),
    );
  }

  // ── Quick Replies ────────────────────────────────────────────
  Widget _buildQuickReplies() {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _quickReplies.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          return GestureDetector(
            onTap: () => _sendMessage(_quickReplies[i]),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: const Color(0xFF5B2BE7).withValues(alpha: 0.4)),
              ),
              child: Text(
                _quickReplies[i],
                style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF5B2BE7),
                    fontWeight: FontWeight.w500),
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Input Bar ────────────────────────────────────────────────
  Widget _buildInputBar() {
    return Container(
      padding: EdgeInsets.only(
        left: 12,
        right: 12,
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Attachment
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F4FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.attach_file_rounded,
                  color: Color(0xFF9B86E8), size: 20),
            ),
          ),
          const SizedBox(width: 8),

          // Text field
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF5F4FF),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFE0D8FF), width: 1),
              ),
              child: TextField(
                controller: _msgController,
                maxLines: null,
                textCapitalization: TextCapitalization.sentences,
                onChanged: (v) =>
                    setState(() => _isTyping = v.trim().isNotEmpty),
                decoration: const InputDecoration(
                  hintText: 'Type a message...',
                  hintStyle:
                      TextStyle(color: Color(0xFFB0B0C3), fontSize: 14),
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),

          // Send / mic button
          GestureDetector(
            onTap: () => _sendMessage(_msgController.text),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _isTyping
                    ? const Color(0xFF5B2BE7)
                    : const Color(0xFFF5F4FF),
                shape: BoxShape.circle,
                boxShadow: _isTyping
                    ? [
                        BoxShadow(
                          color: const Color(0xFF5B2BE7).withValues(alpha: 0.35),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ]
                    : [],
              ),
              child: Icon(
                _isTyping ? Icons.send_rounded : Icons.mic_rounded,
                color: _isTyping ? Colors.white : const Color(0xFF9B86E8),
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Data Models ──────────────────────────────────────────────
enum _MsgStatus { sent, delivered, read }

class _ChatMessage {
  final String text;
  final bool isMe;
  final String time;
  final _MsgStatus status;

  _ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
    required this.status,
  });
}

// ── Typing Animation Dot ─────────────────────────────────────
class _TypingDot extends StatefulWidget {
  final Duration delay;
  const _TypingDot({required this.delay});

  @override
  State<_TypingDot> createState() => _TypingDotState();
}

class _TypingDotState extends State<_TypingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _anim = Tween<double>(begin: 0, end: -6).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
    Future.delayed(widget.delay, () {
      if (mounted) _ctrl.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Transform.translate(
        offset: Offset(0, _anim.value),
        child: Container(
          width: 7,
          height: 7,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: const Color(0xFF9B86E8),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}