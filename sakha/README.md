# 🕉️ Sakha - Your Spiritual Friend

A premium spiritual wellness Flutter app that combines elegant design with mindful functionality to guide users on their spiritual journey.

## ✨ Features

### 🏠 Home Screen
- **Animated Welcome Messages** - Engaging typewriter effect displaying inspirational messages
- **Premium Logo** - Beautiful neumorphic design with gradient effects
- **Notification Bell** - Stay updated with spiritual insights and announcements

### 💬 Intelligent Chatbot
- Interactive AI-powered spiritual companion
- Topic quick-select buttons (Anxiety, Depression, Mindfulness, Spirituality, Meditation)
- Smooth animations and transitions
- Typing indicators for enhanced UX
- Message actions (like, dislike, copy)

### 📖 Chat with Bhagwat Geeta
- Premium gradient card design
- Direct access to sacred wisdom
- Pulsing animation effects

### 🌟 Your Spiritual Journey
Three activity trackers with circular progress indicators:
- **Chanting** - Track your mantra meditation progress
- **Reading** - Monitor your spiritual reading habits
- **Game Streak** - Gamified spiritual engagement

### 💡 Spiritual Insights
Three information cards featuring:
- **Announcements** - Upcoming events and sessions
- **Shloka of the Day** - Daily wisdom from sacred texts
- **Spiritual News** - Latest spiritual wellness updates

### 📱 Bottom Navigation
Five beautifully designed tabs:
- Home - Main dashboard
- Books - Vedic literature
- Chanting - Mantra meditation
- Remedies - Spiritual wellness solutions
- Team - Meet the creators

## 🎨 Design Philosophy

### Premium UI/UX
- **Neumorphic Design** - Soft shadows creating a 3D effect
- **Vibrant Color Palette** - Saffron/orange gradient (#FF8C00 to #FFC107)
- **Smooth Animations** - Flutter Animate for seamless transitions
- **Custom Typography** - Google Fonts (Poppins) for modern elegance

### Color Scheme
```dart
Primary Orange: #FF8C00
Light Orange: #FF9D00
Background: #F0F0F0
Card Background: #FAFAFA
Text Color: #333333
```

## 🛠️ Tech Stack

- **Framework**: Flutter 3.0+
- **Language**: Dart
- **UI Libraries**:
  - google_fonts - Typography
  - flutter_animate - Animations
  - percent_indicator - Progress circles
  - animated_text_kit - Text animations

## 📦 Installation

1. **Clone the repository**
```bash
cd /home/user/test2/sakha
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

## 📁 Project Structure

```
sakha/
├── lib/
│   ├── main.dart                 # App entry point & navigation
│   ├── theme.dart                # App theme & colors
│   ├── screens/
│   │   ├── home_screen.dart      # Main dashboard
│   │   ├── books_screen.dart     # Vedic books
│   │   ├── chanting_screen.dart  # Chanting practice
│   │   ├── remedies_screen.dart  # Spiritual remedies
│   │   └── team_screen.dart      # Team information
│   └── widgets/
│       ├── chat_widget.dart              # Chat interface
│       ├── bhagwat_geeta_card.dart       # Premium Geeta card
│       ├── spiritual_journey_card.dart   # Activity progress cards
│       └── spiritual_insights_card.dart  # Info cards
├── assets/
│   ├── images/                   # App images
│   └── icons/                    # App icons
├── pubspec.yaml                  # Dependencies
└── README.md                     # Documentation
```

## 🎯 Key Features Implementation

### Neumorphic Shadows
```dart
List<BoxShadow> neumorphicShadow = [
  BoxShadow(
    color: Color(0x26000000),
    offset: Offset(8, 8),
    blurRadius: 15,
  ),
  BoxShadow(
    color: Color(0xB3FFFFFF),
    offset: Offset(-8, -8),
    blurRadius: 15,
  ),
];
```

### Smooth Page Transitions
- AnimatedSwitcher for screen changes
- FadeTransition effects
- Slide and scale animations

### Progress Tracking
- Real-time circular progress indicators
- Smooth percentage animations
- Interactive completion buttons

## 🚀 Future Enhancements

- [ ] Backend integration for AI chatbot
- [ ] User authentication
- [ ] Progress persistence (local storage)
- [ ] Push notifications
- [ ] Dark mode support
- [ ] Multi-language support (Sanskrit, Hindi, English)
- [ ] Audio chanting guides
- [ ] Meditation timer
- [ ] Community features

## 📱 Screenshots Reference

The app design is inspired by premium spiritual wellness platforms, featuring:
- Clean, minimalist interface
- Vibrant gradient cards
- Smooth animations
- Intuitive navigation
- Accessibility-first approach

## 🙏 Credits

- **Inspiration**: Sakha.chat
- **Design**: Premium spiritual wellness UI/UX patterns
- **Sacred Texts**: Bhagavad Gita wisdom

## 📄 License

This is an open-source spiritual wellness project. Feel free to use and modify for personal or commercial use.

---

**Hare Krishna! 🕉️ May this app guide you towards inner peace and spiritual growth.**
