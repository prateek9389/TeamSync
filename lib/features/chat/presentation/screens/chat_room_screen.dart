import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/constants/dummy_data.dart';

class ChatRoomScreen extends StatefulWidget {
  final String channelId;

  const ChatRoomScreen({
    Key? key,
    required this.channelId,
  }) : super(key: key);

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isSearching = false;
  String _chatSearchQuery = '';

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(AppStateProvider state) {
    final text = _messageController.text.trim();
    if (text.isNotEmpty) {
      state.sendMessage(widget.channelId, text);
      _messageController.clear();
      // Scroll to bottom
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
  }

  void _showAttachmentSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.bgDark : AppColors.bgLight,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Share Attachment',
                style: AppTypography.h3(isDark: isDark).copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildAttachmentItem(Icons.image, 'Image', Colors.purple, () {
                    Navigator.pop(context);
                    Provider.of<AppStateProvider>(context, listen: false)
                        .sendMessage(widget.channelId, 'Sent an image attachment', attachmentType: 'image', attachmentName: 'mock_mockup.png');
                  }),
                  _buildAttachmentItem(Icons.insert_drive_file, 'Document', Colors.blue, () {
                    Navigator.pop(context);
                    Provider.of<AppStateProvider>(context, listen: false)
                        .sendMessage(widget.channelId, 'Sent a PDF document', attachmentType: 'document', attachmentName: 'design_specs.pdf');
                  }),
                  _buildAttachmentItem(Icons.mic, 'Voice Note', Colors.green, () {
                    Navigator.pop(context);
                    Provider.of<AppStateProvider>(context, listen: false)
                        .sendMessage(widget.channelId, 'Sent a voice recording (0:12s)', attachmentType: 'voice', attachmentName: 'voice_note.m4a');
                  }),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAttachmentItem(IconData icon, String label, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  void _showPinnedMessages(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.bgDark : AppColors.bgLight,
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '📌 Pinned Messages',
                style: AppTypography.h3(isDark: isDark).copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              _buildPinnedRow('Join Stanford AI Lab Discord workspace using token: stanford-sync-2026', isDark),
              const SizedBox(height: 10),
              _buildPinnedRow('Pitch Deck submission deadline: July 5th, 11:59 PM PST', isDark),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPinnedRow(String text, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.push_pin, color: AppColors.accent, size: 16),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 12.5))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = Provider.of<AppStateProvider>(context);

    // Find active channel
    final channel = state.chatChannels.firstWhere((c) => c.id == widget.channelId, orElse: () => state.chatChannels.first);

    // Filter messages based on search query
    final messagesList = channel.messages.where((m) {
      if (_chatSearchQuery.isEmpty) return true;
      return m.text.toLowerCase().contains(_chatSearchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: _isSearching
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextField(
                  autofocus: true,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontSize: 15),
                  decoration: const InputDecoration(
                    hintText: 'Search in chat...',
                    border: InputBorder.none,
                  ),
                  onChanged: (val) {
                    setState(() {
                      _chatSearchQuery = val;
                    });
                  },
                ),
              )
            : Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage(channel.avatar),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          channel.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                          ),
                        ),
                        Text(
                          channel.isGroup
                              ? '3 members online'
                              : (channel.isOnline ? 'Online' : 'Offline'),
                          style: TextStyle(
                            fontSize: 11,
                            color: channel.isOnline || channel.isGroup
                                ? AppColors.success
                                : (isDark ? AppColors.textPlaceholderDark : AppColors.textPlaceholderLight),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                if (_isSearching) {
                  _isSearching = false;
                  _chatSearchQuery = '';
                } else {
                  _isSearching = true;
                }
              });
            },
          ),
          IconButton(icon: const Icon(Icons.phone_outlined), onPressed: () => _startMockCall(context, channel.name, false)),
          IconButton(icon: const Icon(Icons.videocam_outlined), onPressed: () => _startMockCall(context, channel.name, true)),
          IconButton(
            icon: const Icon(Icons.push_pin_outlined),
            onPressed: () => _showPinnedMessages(context, isDark),
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages container
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              itemCount: messagesList.length + (channel.typingUser != null ? 1 : 0),
              itemBuilder: (context, index) {
                // If it is the typing indicator row
                if (index == messagesList.length) {
                  return _buildTypingIndicator(channel.typingUser!, isDark);
                }

                final message = messagesList[index];
                final isMe = message.senderId == 'current_user';
                return _buildMessageBubble(message, isMe, isDark, state);
              },
            ),
          ),
          // Input panel
          _buildInputPanel(state, isDark),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator(String name, bool isDark) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$name is typing',
              style: TextStyle(
                fontSize: 12,
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              ),
            ),
            const SizedBox(width: 6),
            SizedBox(
              width: 12,
              height: 6,
              child: LinearProgressIndicator(
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(isDark ? AppColors.accent : AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble(MessageModel message, bool isMe, bool isDark, AppStateProvider state) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onDoubleTap: () {
              // Toggle heart emoji reaction
              state.addReaction(widget.channelId, message.id, '❤️');
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              padding: const EdgeInsets.all(12),
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              decoration: BoxDecoration(
                gradient: isMe ? AppColors.primaryGradient : null,
                color: isMe ? null : (isDark ? AppColors.cardDark : const Color(0xFFE2E8F0)),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isMe ? 16 : 4),
                  bottomRight: Radius.circular(isMe ? 4 : 16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Attachment display helper
                  if (message.attachmentType != null) ...[
                    _buildAttachmentPreview(message, isMe, isDark),
                    const SizedBox(height: 8),
                  ],
                  Text(
                    message.text,
                    style: TextStyle(
                      color: isMe ? Colors.white : (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Reactions and receipt timestamp row
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (message.reactions.isNotEmpty)
                Row(
                  children: message.reactions.map((r) {
                    return Container(
                      margin: const EdgeInsets.only(right: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E293B) : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
                      ),
                      child: Text(r, style: const TextStyle(fontSize: 10)),
                    );
                  }).toList(),
                ),
              Text(
                DateFormat('hh:mm a').format(message.timestamp),
                style: TextStyle(
                  fontSize: 9,
                  color: isDark ? AppColors.textPlaceholderDark : AppColors.textPlaceholderLight,
                ),
              ),
              if (isMe) ...[
                const SizedBox(width: 4),
                Icon(
                  Icons.done_all,
                  size: 12,
                  color: message.isRead ? AppColors.accent : Colors.grey,
                ),
              ]
            ],
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  Widget _buildAttachmentPreview(MessageModel message, bool isMe, bool isDark) {
    final isImage = message.attachmentType == 'image';
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isMe ? Colors.white.withOpacity(0.15) : (isDark ? Colors.black26 : Colors.white),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isImage ? Icons.image : Icons.insert_drive_file,
            color: isMe ? Colors.white : AppColors.primary,
          ),
          const SizedBox(width: 8),
          Text(
            message.attachmentName ?? 'Attachment',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isMe ? Colors.white : (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputPanel(AppStateProvider state, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgDark : AppColors.bgLight,
        border: Border(
          top: BorderSide(color: isDark ? AppColors.borderDark : AppColors.borderLight),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: AppColors.primary),
            onPressed: () => _showAttachmentSheet(context),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.cardDark : Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
              ),
              child: TextField(
                controller: _messageController,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(state),
                style: TextStyle(color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                decoration: InputDecoration(
                  hintText: 'Message...',
                  hintStyle: TextStyle(color: isDark ? AppColors.textPlaceholderDark : AppColors.textPlaceholderLight),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white, size: 18),
              onPressed: () => _sendMessage(state),
            ),
          ),
        ],
      ),
    );
  }

  void _startMockCall(BuildContext context, String name, bool isVideo) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.85),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: GlassContainer(
            borderRadius: 0.0,
            blur: 24,
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      const CircleAvatar(
                        radius: 60,
                        backgroundImage: NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150'),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        name,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isVideo ? 'TeamSync Video Call...' : 'TeamSync Voice Call...',
                        style: const TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                  if (isVideo)
                    Container(
                      width: 280,
                      height: 180,
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: const Center(
                        child: Icon(Icons.camera_front, color: Colors.white60, size: 40),
                      ),
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white12,
                        child: IconButton(
                          icon: const Icon(Icons.mic, color: Colors.white),
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(width: 24),
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.error,
                        child: IconButton(
                          icon: const Icon(Icons.call_end, color: Colors.white),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      const SizedBox(width: 24),
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white12,
                        child: IconButton(
                          icon: Icon(isVideo ? Icons.videocam : Icons.volume_up, color: Colors.white),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
