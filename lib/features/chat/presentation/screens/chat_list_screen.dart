import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/constants/dummy_data.dart';
import 'chat_room_screen.dart';
import '../../../../core/utils/app_responsive.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({Key? key}) : super(key: key);

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = Provider.of<AppStateProvider>(context);

    // Split chats
    final directChats = state.chatChannels.where((c) => !c.isGroup).toList();
    final teamChats = state.chatChannels.where((c) => c.isGroup).toList();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Messages',
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_note_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search developers to start new DM...')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Tab selector bar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: isDark ? AppColors.cardDark : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark ? AppColors.borderDark : AppColors.borderLight,
              ),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              indicator: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              tabs: const [
                Tab(text: 'DMs'),
                Tab(text: 'Teams'),
                Tab(text: 'Starred'),
                Tab(text: 'Archived'),
              ],
            ),
          ),
          // Tab views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildChatList(context, directChats, false, isDark),
                _buildChatList(context, teamChats, true, isDark),
                _buildChatList(context, directChats.take(1).toList(), false, isDark),
                _buildChatList(context, const [], false, isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatList(BuildContext context, List<ChatChannel> channels, bool isGroup, bool isDark) {
    if (channels.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat_bubble_outline, size: 48, color: isDark ? Colors.white30 : Colors.black26),
            const SizedBox(height: 12),
            Text(
              isGroup ? 'No Team chats active.' : 'No direct messages yet.',
              style: TextStyle(color: isDark ? AppColors.textPlaceholderDark : AppColors.textPlaceholderLight),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
      itemCount: channels.length,
      itemBuilder: (context, index) {
        final channel = channels[index];
        final lastMsg = channel.messages.isNotEmpty ? channel.messages.last : null;
        final unreadCount = channel.messages.where((m) => m.senderId != 'current_user' && !m.isRead).length;

        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: PremiumCard(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatRoomScreen(channelId: channel.id),
                ),
              );
            },
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(channel.avatar),
                    ),
                    if (!channel.isGroup && channel.isOnline)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.circle,
                            border: Border.all(color: isDark ? AppColors.bgDark : Colors.white, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            channel.name,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                            ),
                          ),
                          if (lastMsg != null)
                            Text(
                              DateFormat('hh:mm a').format(lastMsg.timestamp),
                              style: TextStyle(
                                fontSize: 10,
                                color: isDark ? AppColors.textPlaceholderDark : AppColors.textPlaceholderLight,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Expanded(
                            child: channel.typingUser != null
                                ? Text(
                                    '${channel.typingUser} is typing...',
                                    style: const TextStyle(
                                      color: AppColors.accent,
                                      fontSize: 12,
                                      fontStyle: FontStyle.italic,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  )
                                : Text(
                                    lastMsg != null
                                        ? (lastMsg.senderId == 'current_user' ? 'You: ${lastMsg.text}' : lastMsg.text)
                                        : 'No messages yet.',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: unreadCount > 0
                                          ? (isDark ? Colors.white : Colors.black87)
                                          : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                                      fontWeight: unreadCount > 0 ? FontWeight.w600 : FontWeight.normal,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                          ),
                          if (unreadCount > 0)
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '$unreadCount',
                                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                              ),
                            )
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
