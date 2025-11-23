import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../theme.dart';
import '../widgets/chat_widget.dart';
import '../widgets/bhagwat_geeta_card.dart';
import '../widgets/spiritual_journey_card.dart';
import '../widgets/spiritual_insights_card.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  bool _showChat = false;
  int _notificationCount = 3;

  // Progress values
  double _chantingProgress = 0.0;
  double _readingProgress = 0.0;
  double _gameStreakProgress = 0.0;

  final List<String> _welcomeMessages = [
    'Find your inner peace',
    'Discover spiritual wisdom',
    'Embrace mindful living',
    'Navigate life\'s journey',
    'Cultivate inner harmony',
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _openChat() {
    setState(() {
      _showChat = true;
    });
  }

  void _closeChat() {
    setState(() {
      _showChat = false;
    });
  }

  void _updateProgress(String activity) {
    setState(() {
      switch (activity) {
        case 'chanting':
          _chantingProgress = (_chantingProgress + 0.1).clamp(0.0, 1.0);
          break;
        case 'reading':
          _readingProgress = (_readingProgress + 0.1).clamp(0.0, 1.0);
          break;
        case 'gameStreak':
          _gameStreakProgress = (_gameStreakProgress + 0.1).clamp(0.0, 1.0);
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showChat) {
      return ChatWidget(onClose: _closeChat);
    }

    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          physics: BouncingScrollPhysics(),
          slivers: [
            // App Bar with Logo and Title
            SliverAppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              pinned: false,
              floating: true,
              expandedHeight: 200,
              flexibleSpace: FlexibleSpaceBar(
                background: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 20),
                    // Logo
                    Hero(
                      tag: 'sakha_logo',
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [AppTheme.primaryOrange, AppTheme.lightOrange],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: AppTheme.neumorphicShadow,
                        ),
                        child: Center(
                          child: Text(
                            '🕉️',
                            style: TextStyle(fontSize: 50),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    // Animated Welcome Message
                    SizedBox(
                      height: 30,
                      child: AnimatedTextKit(
                        animatedTexts: _welcomeMessages
                            .map((msg) => TypewriterAnimatedText(
                                  msg,
                                  textStyle: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    color: AppTheme.textColor.withOpacity(0.8),
                                  ),
                                  speed: Duration(milliseconds: 80),
                                ))
                            .toList(),
                        repeatForever: true,
                        pause: Duration(milliseconds: 2000),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                // Notification Bell
                Padding(
                  padding: EdgeInsets.only(right: 16, top: 8),
                  child: Stack(
                    children: [
                      IconButton(
                        icon: Icon(Icons.notifications_rounded, size: 28),
                        color: AppTheme.primaryOrange,
                        onPressed: () {
                          // Show notifications
                        },
                      ),
                      if (_notificationCount > 0)
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            constraints: BoxConstraints(
                              minWidth: 18,
                              minHeight: 18,
                            ),
                            child: Center(
                              child: Text(
                                '$_notificationCount',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),

            // Main Content
            SliverPadding(
              padding: EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Bhagwat Geeta Card
                  BhagwatGeetaCard(),
                  SizedBox(height: 25),

                  // Hare Krishna Devotee Chat Card
                  GestureDetector(
                    onTap: _openChat,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: AppTheme.neumorphicShadow,
                      ),
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryOrange.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Icon(
                                  Icons.chat_bubble_rounded,
                                  color: AppTheme.primaryOrange,
                                  size: 28,
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Hare Krishna Devotee',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.primaryOrange,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      'Namaste! I\'m Sakha, your spiritual friend.',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: AppTheme.textColor.withOpacity(0.7),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(Icons.arrow_forward_ios,
                                  color: AppTheme.primaryOrange, size: 20),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  // Your Spiritual Journey Section
                  Text(
                    'Your Spiritual Journey',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryOrange,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 5),
                  Center(
                    child: Container(
                      width: 60,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryOrange,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // Activity Cards
                  SpiritualJourneyCard(
                    icon: Icons.self_improvement_rounded,
                    title: 'Chanting',
                    progress: _chantingProgress,
                    onComplete: () => _updateProgress('chanting'),
                  ),
                  SizedBox(height: 15),
                  SpiritualJourneyCard(
                    icon: Icons.book_rounded,
                    title: 'Reading',
                    progress: _readingProgress,
                    onComplete: () => _updateProgress('reading'),
                  ),
                  SizedBox(height: 15),
                  SpiritualJourneyCard(
                    icon: Icons.videogame_asset_rounded,
                    title: 'Game Streak',
                    progress: _gameStreakProgress,
                    onComplete: () => _updateProgress('gameStreak'),
                  ),
                  SizedBox(height: 30),

                  // Spiritual Insights Section
                  Text(
                    'Spiritual Insights',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryOrange,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 5),
                  Center(
                    child: Container(
                      width: 60,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryOrange,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // Insights Cards
                  SpiritualInsightsCard(
                    icon: Icons.campaign_rounded,
                    title: 'Announcements',
                    content:
                        'Join us for a special meditation session this Sunday at 10 AM IST.',
                  ),
                  SizedBox(height: 15),
                  SpiritualInsightsCard(
                    icon: Icons.auto_stories_rounded,
                    title: 'Shloka of the Day',
                    content:
                        '"Yogaḥ karmasu kauśalam" - Yoga is skill in action. (Bhagavad Gita 2.50)',
                  ),
                  SizedBox(height: 15),
                  SpiritualInsightsCard(
                    icon: Icons.newspaper_rounded,
                    title: 'Spiritual News',
                    content:
                        'New study shows regular meditation can significantly reduce stress levels.',
                  ),
                  SizedBox(height: 30),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
