import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/widgets/premium_button.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({Key? key}) : super(key: key);

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final List<Map<String, dynamic>> _messages = [
    {
      'isAi': true,
      'text': 'Hello! I am the TeamSync AI Assistant. 🧠\nHow can I help you sync your skills or build your career today?',
    }
  ];

  final TextEditingController _inputController = TextEditingController();
  bool _isTyping = false;

  void _sendPrompt(String promptText) {
    setState(() {
      _messages.add({'isAi': false, 'text': promptText});
      _isTyping = true;
    });

    // Simulate AI response delay
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        String reply = '';
        if (promptText.contains('Resume')) {
          reply = '📄 **Resume Feedback Summary**:\n\n* **Structure**: Clean design, but we recommend placing your GitHub/LinkedIn links at the absolute top.\n* **Key Strengths**: Excellent Flutter/Dart specifications.\n* **Areas to improve**: Expand on quantitative impact (e.g., "Improved stream latency by 20%").';
        } else if (promptText.contains('Roadmap')) {
          reply = '🗺️ **Full-Stack Developer Roadmap**:\n\n1. **Core Language**: Master Dart/TypeScript.\n2. **State Control**: Understand Riverpod or Bloc architectures.\n3. **Backend Integration**: Deploy Node.js, Go, or Python FastAPI containers.\n4. **Database Operations**: Practice PostgreSQL relational architectures.';
        } else if (promptText.contains('Skills')) {
          reply = '📊 **Skill Analysis Dashboard**:\n\n* **Primary Stack**: Mobile Engineering (Flutter/Dart) - 92% Rank.\n* **Secondary Stack**: Backend API Architecture (Go/PostgreSQL) - 76% Rank.\n* **Recommendation**: Learn Docker containerization to raise your score in team matches!';
        } else {
          reply = 'I am scanning the active team database. We found **3 teams** looking for your primary skill profile (Flutter/Dart)! Check your Home Feed for details.';
        }

        setState(() {
          _isTyping = false;
          _messages.add({'isAi': true, 'text': reply});
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Career Assistant'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: () {
            setState(() {
              _messages.clear();
              _messages.add({
                'isAi': true,
                'text': 'Hello! I am the TeamSync AI Assistant. 🧠\nHow can I help you sync your skills or build your career today?',
              });
            });
          }),
        ],
      ),
      body: Column(
        children: [
          // Prompt suggestions
          if (_messages.length == 1) _buildSuggestionsGrid(isDark),
          
          // Conversation view
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length) {
                  return _buildTypingBubble(isDark);
                }
                final message = _messages[index];
                final isAi = message['isAi'] as bool;
                return _buildMessageBubble(message['text'] as String, isAi, isDark);
              },
            ),
          ),

          // Message input bar
          _buildInputBar(isDark),
        ],
      ),
    );
  }

  Widget _buildSuggestionsGrid(bool isDark) {
    final prompts = [
      {'label': 'Review my Resume', 'icon': Icons.description_outlined},
      {'label': 'Suggest Learning Roadmap', 'icon': Icons.map_outlined},
      {'label': 'Analyze my Skills', 'icon': Icons.analytics_outlined},
      {'label': 'AI Match Teams', 'icon': Icons.group_add_outlined},
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 20.0, left: 20, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('SUGGESTED PROMPTS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: Colors.grey)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 2.8,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: prompts.length,
            itemBuilder: (context, index) {
              final prompt = prompts[index];
              return PremiumCard(
                onTap: () => _sendPrompt(prompt['label'] as String),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Icon(prompt['icon'] as IconData, color: AppColors.primary, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        prompt['label'] as String,
                        style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(String text, bool isAi, bool isDark) {
    return Align(
      alignment: isAi ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(16),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
        decoration: BoxDecoration(
          gradient: isAi ? null : AppColors.primaryGradient,
          color: isAi ? (isDark ? AppColors.cardDark : const Color(0xFFE2E8F0)) : null,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: Radius.circular(isAi ? 4 : 20),
            bottomRight: Radius.circular(isAi ? 20 : 4),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isAi ? (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight) : Colors.white,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildTypingBubble(bool isDark) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : const Color(0xFFE2E8F0),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(4),
            bottomRight: Radius.circular(20),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'AI is typing',
              style: TextStyle(fontSize: 12, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
            ),
            const SizedBox(width: 8),
            const SizedBox(
              width: 14,
              height: 6,
              child: LinearProgressIndicator(
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputBar(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgDark : AppColors.bgLight,
        border: Border(top: BorderSide(color: isDark ? AppColors.borderDark : AppColors.borderLight)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.cardDark : Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
              ),
              child: TextField(
                controller: _inputController,
                textInputAction: TextInputAction.send,
                onSubmitted: (val) {
                  final text = val.trim();
                  if (text.isNotEmpty) {
                    _sendPrompt(text);
                    _inputController.clear();
                  }
                },
                style: TextStyle(color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                decoration: InputDecoration(
                  hintText: 'Ask anything...',
                  hintStyle: TextStyle(color: isDark ? AppColors.textPlaceholderDark : AppColors.textPlaceholderLight),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white, size: 18),
              onPressed: () {
                final text = _inputController.text.trim();
                if (text.isNotEmpty) {
                  _sendPrompt(text);
                  _inputController.clear();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
