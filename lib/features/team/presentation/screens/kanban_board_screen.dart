import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/glass_container.dart';

class KanbanBoardScreen extends StatefulWidget {
  const KanbanBoardScreen({Key? key}) : super(key: key);

  @override
  State<KanbanBoardScreen> createState() => _KanbanBoardScreenState();
}

class _KanbanBoardScreenState extends State<KanbanBoardScreen> {
  final List<KanbanTask> _tasks = [
    KanbanTask(id: 't1', title: 'Design Figma Wireframes', desc: 'Construct UI components library.', status: 'In Progress'),
    KanbanTask(id: 't2', title: 'Write Riverpod Stream Controllers', desc: 'Bind mock notification streams.', status: 'To Do'),
    KanbanTask(id: 't3', title: 'Fix App Bar Glassmorphism opacity', desc: 'Correct backdrop filters.', status: 'Review'),
    KanbanTask(id: 't4', title: 'Verify Web Assembly Compile', desc: 'Run build on target browsers.', status: 'Done'),
  ];

  void _addTask() {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
          title: const Text('Add Kanban Task', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(controller: titleController, labelText: 'Task Title', hintText: 'Implement animations...'),
              const SizedBox(height: 16),
              CustomTextField(controller: descController, labelText: 'Description', hintText: 'Apply scale springs...'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: AppColors.error)),
            ),
            ElevatedButton(
              onPressed: () {
                final title = titleController.text.trim();
                final desc = descController.text.trim();
                if (title.isNotEmpty) {
                  setState(() {
                    _tasks.add(KanbanTask(
                      id: 't_${DateTime.now().millisecondsSinceEpoch}',
                      title: title,
                      desc: desc,
                      status: 'To Do',
                    ));
                  });
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
              child: const Text('Add Task'),
            ),
          ],
        );
      },
    );
  }

  void _moveTask(KanbanTask task, String newStatus) {
    setState(() {
      task.status = newStatus;
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Moved "${task.title}" to $newStatus!'),
        backgroundColor: AppColors.primary,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _showMoveTaskOptions(KanbanTask task, bool isDark) {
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
                'Move Task Status',
                style: AppTypography.h3(isDark: isDark).copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ...['To Do', 'In Progress', 'Review', 'Done'].map((status) {
                if (task.status == status) return const SizedBox();
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: ElevatedButton(
                    onPressed: () => _moveTask(task, status),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? AppColors.cardDark : Colors.white,
                      foregroundColor: isDark ? Colors.white : Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(color: isDark ? AppColors.borderDark : AppColors.borderLight),
                      ),
                    ),
                    child: Text(status),
                  ),
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
        appBar: AppBar(
          title: const Text('Project Workspace'),
          actions: [
            IconButton(icon: const Icon(Icons.add_task), onPressed: _addTask),
          ],
          bottom: const TabBar(
            labelColor: AppColors.primary,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppColors.primary,
            tabs: [
              Tab(text: 'Board'),
              Tab(text: 'Analytics'),
              Tab(text: 'Files & Links'),
              Tab(text: 'Calendar'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildKanbanBoardTab(isDark),
            _buildAnalyticsTab(isDark),
            _buildFilesAndLinksTab(isDark),
            _buildCalendarTab(isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildKanbanBoardTab(bool isDark) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildKanbanColumn('To Do', Icons.list_alt, AppColors.secondary, isDark),
          const SizedBox(width: 16),
          _buildKanbanColumn('In Progress', Icons.trending_up, AppColors.primary, isDark),
          const SizedBox(width: 16),
          _buildKanbanColumn('Review', Icons.rate_review_outlined, AppColors.warning, isDark),
          const SizedBox(width: 16),
          _buildKanbanColumn('Done', Icons.check_circle_outline, AppColors.success, isDark),
        ],
      ),
    );
  }

  Widget _buildAnalyticsTab(bool isDark) {
    final doneTasksCount = _tasks.where((t) => t.status == 'Done').length;
    final progressVal = _tasks.isNotEmpty ? doneTasksCount / _tasks.length : 0.0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('PROJECT VELOCITY SUMMARY', style: AppTypography.label(isDark: isDark)),
          const SizedBox(height: 12),
          GlassContainer(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Milestones Progress', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      Text('${(progressVal * 100).toInt()}% Done', style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(value: progressVal, valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('$doneTasksCount / ${_tasks.length} tasks completed', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                      const Text('Sprint: 3.5 Velocity Rate', style: TextStyle(fontSize: 11)),
                    ],
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('MILESTONES LIST', style: AppTypography.label(isDark: isDark)),
          const SizedBox(height: 12),
          _buildMilestoneRow('Sprint 1: Set Up Project Skeleton & Themes', 'Completed', isDark),
          _buildMilestoneRow('Sprint 2: Integrate Kanban Workspace Tabs', 'Active', isDark),
          _buildMilestoneRow('Sprint 3: Launch Production Web Engines', 'Pending', isDark),
        ],
      ),
    );
  }

  Widget _buildMilestoneRow(String title, String status, bool isDark) {
    final isActive = status == 'Active';
    final isDone = status == 'Completed';

    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: PremiumCard(
        child: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: isDone
                  ? AppColors.success.withOpacity(0.15)
                  : (isActive ? AppColors.primary.withOpacity(0.15) : Colors.grey.withOpacity(0.15)),
              child: Icon(
                isDone ? Icons.check : (isActive ? Icons.trending_up : Icons.timer_outlined),
                size: 14,
                color: isDone ? AppColors.success : (isActive ? AppColors.primary : Colors.grey),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isDone
                    ? AppColors.success.withOpacity(0.15)
                    : (isActive ? AppColors.primary.withOpacity(0.15) : Colors.grey.withOpacity(0.12)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                status,
                style: TextStyle(
                  color: isDone ? AppColors.success : (isActive ? AppColors.primary : Colors.grey),
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilesAndLinksTab(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('REPOSITORY & LIVE RELEASES', style: AppTypography.label(isDark: isDark)),
          const SizedBox(height: 12),
          PremiumCard(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Redirecting to github.com/teamsync-demo...'), backgroundColor: AppColors.success),
              );
            },
            child: const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.code, size: 28, color: AppColors.primary),
              title: Text('GitHub Repository', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
              subtitle: Text('github.com/teamsync-demo', style: TextStyle(fontSize: 11, color: Colors.grey)),
              trailing: Icon(Icons.open_in_new, size: 16),
            ),
          ),
          const SizedBox(height: 10),
          PremiumCard(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Redirecting to teamsync-app.web.app...'), backgroundColor: AppColors.success),
              );
            },
            child: const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.rocket_launch, size: 28, color: AppColors.accent),
              title: Text('Live Demo Deployment', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
              subtitle: Text('teamsync-app.web.app', style: TextStyle(fontSize: 11, color: Colors.grey)),
              trailing: Icon(Icons.open_in_new, size: 16),
            ),
          ),
          const SizedBox(height: 24),
          Text('WORKSPACE ATTACHMENTS & FILES', style: AppTypography.label(isDark: isDark)),
          const SizedBox(height: 12),
          _buildFileRow('UI_Design_System_Spec.pdf', '1.4 MB', isDark),
          _buildFileRow('Project_Pitch_Deck_v3.pdf', '4.2 MB', isDark),
          _buildFileRow('Serverless_Endpoints_Draft.xlsx', '850 KB', isDark),
        ],
      ),
    );
  }

  Widget _buildFileRow(String name, String size, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: PremiumCard(
        child: Row(
          children: [
            const Icon(Icons.insert_drive_file_outlined, color: AppColors.primary, size: 24),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  Text(size, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ),
            IconButton(icon: const Icon(Icons.download, size: 18), onPressed: () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarTab(bool isDark) {
    // Generate static monthly grid (July 2026 starting Wednesday)
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('July 2026', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text('Milestones highlighted', style: TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 16),
          // Day columns headers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['M', 'T', 'W', 'T', 'F', 'S', 'S'].map((day) {
              return Text(day, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 11));
            }).toList(),
          ),
          const SizedBox(height: 10),
          // Grid representation of calendar
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 6,
              mainAxisSpacing: 6,
            ),
            itemCount: 35, // 5 weeks of 7 days
            itemBuilder: (context, index) {
              final dayNum = index - 1; // Wednesday start offset (index 2 is 1st July)
              final isValidDay = dayNum >= 1 && dayNum <= 31;

              // Highlight July 5th as Milestone deadline
              final isMilestoneDay = dayNum == 5;

              return Container(
                decoration: BoxDecoration(
                  color: isMilestoneDay
                      ? AppColors.error.withOpacity(0.12)
                      : (isValidDay ? (isDark ? AppColors.cardDark : Colors.white) : Colors.transparent),
                  borderRadius: BorderRadius.circular(10),
                  border: isMilestoneDay ? Border.all(color: AppColors.error, width: 1.0) : null,
                ),
                child: Center(
                  child: Text(
                    isValidDay ? '$dayNum' : '',
                    style: TextStyle(
                      fontWeight: isMilestoneDay ? FontWeight.bold : FontWeight.normal,
                      color: isMilestoneDay
                          ? AppColors.error
                          : (isDark ? Colors.white : Colors.black87),
                      fontSize: 12,
                    ),
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }

  Widget _buildKanbanColumn(String name, IconData icon, Color color, bool isDark) {
    final columnTasks = _tasks.where((t) => t.status == name).toList();

    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark.withOpacity(0.4) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 8),
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                child: Text('${columnTasks.length}', style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (columnTasks.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight, style: BorderStyle.values[1]),
              ),
              child: const Center(child: Text('No Tasks', style: TextStyle(color: Colors.grey, fontSize: 12))),
            )
          else
            Column(
              children: columnTasks.map((task) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: PremiumCard(
                    onTap: () => _showMoveTaskOptions(task, isDark),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(task.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        if (task.desc != null && task.desc!.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(task.desc!, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                        ],
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}

class KanbanTask {
  final String id;
  final String title;
  final String? desc;
  String status;

  KanbanTask({
    required this.id,
    required this.title,
    this.desc,
    required this.status,
  });
}
