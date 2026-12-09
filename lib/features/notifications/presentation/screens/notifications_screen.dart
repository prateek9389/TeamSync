import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/constants/dummy_data.dart';
import '../../../../core/utils/app_responsive.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = Provider.of<AppStateProvider>(context);
    final r = AppResponsive.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () {
              state.markAllNotificationsAsRead();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All notifications marked as read!'), backgroundColor: AppColors.success),
              );
            },
            child: const Text('Mark all read'),
          ),
        ],
      ),
      body: state.notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_off_outlined, size: 54, color: isDark ? Colors.white24 : Colors.black26),
                  const SizedBox(height: 16),
                  Text(
                    'No notifications yet',
                    style: AppTypography.h3(isDark: isDark).copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(r.horizontalPadding),
              itemCount: state.notifications.length,
              itemBuilder: (context, index) {
                final notification = state.notifications[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: InkWell(
                    onTap: () {
                      state.markNotificationAsRead(notification.id);
                    },
                    borderRadius: BorderRadius.circular(24),
                    child: PremiumCard(
                      border: Border.all(
                        color: notification.isRead
                            ? (isDark ? AppColors.borderDark : AppColors.borderLight)
                            : AppColors.primary.withOpacity(0.4),
                        width: notification.isRead ? 1 : 1.5,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildNotificationIcon(notification.type),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        notification.title,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: notification.isRead ? FontWeight.bold : FontWeight.w800,
                                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                        ),
                                      ),
                                    ),
                                    if (!notification.isRead)
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: const BoxDecoration(
                                          color: AppColors.primary,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  notification.description,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  DateFormat('hh:mm a • d MMM').format(notification.time),
                                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildNotificationIcon(String type) {
    IconData icon;
    Color color;
    switch (type) {
      case 'invitation':
        icon = Icons.mail_outline;
        color = AppColors.secondary;
        break;
      case 'application':
        icon = Icons.assignment_ind_outlined;
        color = AppColors.accent;
        break;
      case 'message':
        icon = Icons.chat_bubble_outline;
        color = AppColors.primary;
        break;
      case 'hackathon':
        icon = Icons.emoji_events_outlined;
        color = AppColors.warning;
        break;
      default:
        icon = Icons.campaign_outlined;
        color = AppColors.success;
    }

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }
}
