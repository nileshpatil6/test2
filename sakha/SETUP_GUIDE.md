# 🚀 Sakha App - Setup & Run Guide

## Prerequisites

Before running the Sakha app, ensure you have:

1. **Flutter SDK** installed (version 3.0 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   - Add Flutter to your PATH

2. **Dart SDK** (comes with Flutter)

3. **IDE** (choose one):
   - Android Studio with Flutter plugin
   - VS Code with Flutter extension
   - IntelliJ IDEA with Flutter plugin

4. **Device/Emulator**:
   - Android device/emulator (Android Studio)
   - iOS simulator (macOS only, requires Xcode)
   - Chrome browser (for web)

## Installation Steps

### 1. Navigate to Project Directory
```bash
cd /home/user/test2/sakha
```

### 2. Check Flutter Installation
```bash
flutter doctor
```
This command checks your environment and displays a report. Fix any issues shown.

### 3. Get Dependencies
```bash
flutter pub get
```
This downloads all required packages listed in `pubspec.yaml`.

### 4. Run the App

#### For Android Emulator
```bash
# Start an Android emulator first, then:
flutter run
```

#### For iOS Simulator (macOS only)
```bash
# Open iOS simulator, then:
flutter run
```

#### For Chrome (Web)
```bash
flutter run -d chrome
```

#### For Specific Device
```bash
# List all connected devices
flutter devices

# Run on specific device
flutter run -d <device_id>
```

## Project Structure Overview

```
sakha/
├── lib/
│   ├── main.dart              # Entry point - Bottom navigation setup
│   ├── theme.dart             # Premium color scheme & neumorphic styles
│   │
│   ├── screens/               # All app screens
│   │   ├── home_screen.dart   # Main dashboard with all sections
│   │   ├── books_screen.dart
│   │   ├── chanting_screen.dart
│   │   ├── remedies_screen.dart
│   │   └── team_screen.dart
│   │
│   └── widgets/               # Reusable components
│       ├── chat_widget.dart              # Full chat interface
│       ├── bhagwat_geeta_card.dart       # Premium gradient card
│       ├── spiritual_journey_card.dart   # Progress tracker cards
│       └── spiritual_insights_card.dart  # Info cards
│
├── pubspec.yaml               # Dependencies configuration
└── README.md                  # Full documentation
```

## Key Dependencies

- `google_fonts: ^6.1.0` - Poppins font family
- `flutter_svg: ^2.0.9` - SVG support
- `percent_indicator: ^4.2.3` - Circular progress indicators
- `animated_text_kit: ^4.2.2` - Typewriter animations
- `flutter_animate: ^4.5.0` - Smooth transitions

## Customization

### Change Colors
Edit `lib/theme.dart`:
```dart
static const Color primaryOrange = Color(0xFFFF8C00);
static const Color lightOrange = Color(0xFFFF9D00);
```

### Modify Welcome Messages
Edit `lib/screens/home_screen.dart`:
```dart
final List<String> _welcomeMessages = [
  'Find your inner peace',
  'Discover spiritual wisdom',
  // Add your messages here
];
```

### Update Spiritual Insights
Edit the content in `home_screen.dart`:
```dart
SpiritualInsightsCard(
  icon: Icons.campaign_rounded,
  title: 'Your Title',
  content: 'Your content here',
)
```

## Troubleshooting

### Issue: "Flutter command not found"
**Solution**: Add Flutter to PATH
```bash
export PATH="$PATH:`pwd`/flutter/bin"
```

### Issue: Dependencies not resolving
**Solution**: Clear cache and reinstall
```bash
flutter clean
flutter pub get
```

### Issue: "No connected devices"
**Solution**:
- For Android: Start an emulator from Android Studio
- For iOS: Run `open -a Simulator.app`
- For Web: Use `flutter run -d chrome`

### Issue: Build fails
**Solution**:
```bash
flutter clean
flutter pub get
flutter pub upgrade
flutter run
```

## App Features Guide

### 1. Home Screen
- **Welcome Animation**: Rotating inspirational messages
- **Notification Bell**: Click to view announcements (top-right)
- **Bhagwat Geeta Card**: Tap to access sacred wisdom
- **Chat Card**: Tap to open spiritual chatbot

### 2. Chat Interface
- **Topic Buttons**: Quick select common topics
- **Message Input**: Type and send messages
- **Bot Responses**: Contextual spiritual guidance
- **Animations**: Smooth message appearance

### 3. Spiritual Journey
- **Progress Tracking**: Circular indicators (0-100%)
- **Complete Buttons**: Click to update progress (+10%)
- Three activities: Chanting, Reading, Game Streak

### 4. Spiritual Insights
- **Announcements**: Event notifications
- **Shloka of the Day**: Daily wisdom
- **Spiritual News**: Latest updates

### 5. Bottom Navigation
- Tap any icon to navigate
- Active tab highlighted in orange
- Smooth fade transitions

## Performance Tips

1. **Hot Reload** during development:
   - Press `r` in terminal while app is running
   - Changes reflect instantly without restart

2. **Hot Restart** for major changes:
   - Press `R` in terminal
   - Full app restart

3. **Debug Mode vs Release**:
   - Development: `flutter run`
   - Production build: `flutter build apk` (Android)

## Next Steps

1. **Test the app**: Navigate through all screens
2. **Customize content**: Update texts, colors, images
3. **Add backend**: Integrate AI chatbot API
4. **Deploy**: Build for production

## Support

For issues or questions:
- Check Flutter documentation: https://flutter.dev/docs
- Review README.md for detailed features
- Check console output for error messages

---

**Enjoy building with Sakha! 🕉️**
