import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme.dart';

class ChatWidget extends StatefulWidget {
  final VoidCallback onClose;

  const ChatWidget({required this.onClose});

  @override
  _ChatWidgetState createState() => _ChatWidgetState();
}

class _ChatWidgetState extends State<ChatWidget> with SingleTickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;

  final List<String> _topics = [
    'Anxiety',
    'Depression',
    'Mindfulness',
    'Spirituality',
    'Meditation',
  ];

  @override
  void initState() {
    super.initState();
    _messages.add(ChatMessage(
      text: "Namaste! I'm Sakha, your spiritual friend. How can I guide you today?",
      isUser: false,
      timestamp: DateTime.now(),
    ));
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(
        text: text,
        isUser: true,
        timestamp: DateTime.now(),
      ));
      _isTyping = true;
    });

    _messageController.clear();
    _scrollToBottom();

    // Simulate bot response
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        _messages.add(ChatMessage(
          text: _getBotResponse(text),
          isUser: false,
          timestamp: DateTime.now(),
        ));
        _isTyping = false;
      });
      _scrollToBottom();
    });
  }

  String _getBotResponse(String userMessage) {
    // Simple response logic based on keywords
    if (userMessage.toLowerCase().contains('anxiety')) {
      return "I understand anxiety can be challenging. Have you tried practicing mindfulness meditation? Taking deep breaths and focusing on the present moment can help calm your mind.";
    } else if (userMessage.toLowerCase().contains('meditation')) {
      return "Meditation is a wonderful practice! Start with just 5 minutes a day. Find a quiet space, sit comfortably, and focus on your breath. The Bhagavad Gita says: 'Yoga is the journey of the self, through the self, to the self.'";
    } else if (userMessage.toLowerCase().contains('spirituality')) {
      return "Spirituality is about connecting with your inner self and finding meaning in life. The path to spiritual growth includes self-reflection, compassion, and mindful living. How can I guide you further?";
    } else {
      return "Thank you for sharing. Remember, you're on a beautiful spiritual journey. Take each day as it comes, practice kindness towards yourself, and trust in the divine plan. Is there anything specific you'd like guidance on?";
    }
  }

  void _scrollToBottom() {
    Future.delayed(Duration(milliseconds: 300), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 5,
        shadowColor: Colors.black.withOpacity(0.1),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: AppTheme.primaryOrange),
          onPressed: widget.onClose,
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [AppTheme.primaryOrange, AppTheme.lightOrange],
                ),
              ),
              child: Center(child: Text('🕉️', style: TextStyle(fontSize: 20))),
            ),
            SizedBox(width: 12),
            Text(
              'Sakha',
              style: TextStyle(
                color: AppTheme.primaryOrange,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.history_rounded, color: AppTheme.primaryOrange),
            onPressed: () {
              // Show history
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Topics (show only when no messages sent yet)
          if (_messages.length == 1)
            Container(
              padding: EdgeInsets.all(15),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: _topics.map((topic) {
                  return GestureDetector(
                    onTap: () => _sendMessage('Tell me about $topic'),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppTheme.primaryOrange.withOpacity(0.5),
                        ),
                        boxShadow: AppTheme.softShadow,
                      ),
                      child: Text(
                        topic,
                        style: TextStyle(
                          color: AppTheme.primaryOrange,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ).animate().scale(delay: Duration(milliseconds: 100)),
                  );
                }).toList(),
              ),
            ),

          // Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.all(15),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return _buildMessageBubble(message, index);
              },
            ),
          ),

          // Typing Indicator
          if (_isTyping)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: AppTheme.softShadow,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildTypingDot(0),
                        SizedBox(width: 5),
                        _buildTypingDot(1),
                        SizedBox(width: 5),
                        _buildTypingDot(2),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          // Input Field
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.bgColor,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: AppTheme.neumorphicShadowInset,
                    ),
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Type your message here...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      maxLines: null,
                      textInputAction: TextInputAction.send,
                      onSubmitted: _sendMessage,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                GestureDetector(
                  onTap: () => _sendMessage(_messageController.text),
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppTheme.primaryOrange, AppTheme.lightOrange],
                      ),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryOrange.withOpacity(0.3),
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Icon(Icons.send_rounded, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message, int index) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: message.isUser ? AppTheme.primaryOrange : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: AppTheme.softShadow,
        ),
        child: Text(
          message.text,
          style: TextStyle(
            color: message.isUser ? Colors.white : AppTheme.textColor,
            fontSize: 16,
            height: 1.4,
          ),
        ),
      )
          .animate()
          .fadeIn(duration: Duration(milliseconds: 400))
          .slideY(begin: 0.3, end: 0, duration: Duration(milliseconds: 400)),
    );
  }

  Widget _buildTypingDot(int index) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: AppTheme.primaryOrange,
        shape: BoxShape.circle,
      ),
    )
        .animate(onPlay: (controller) => controller.repeat())
        .fadeIn(duration: Duration(milliseconds: 500), delay: Duration(milliseconds: index * 200))
        .fadeOut(
            duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 500 + index * 200));
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}
