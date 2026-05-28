# SkillBridge - Quick Start Guide

## 🚀 Getting Started

### Prerequisites
- Flutter 3.7+ installed
- Dart 3.7+ 
- iOS/Android development environment configured

### Installation & Run

```bash
# Navigate to project
cd /Users/abhayas/Documents/Flutter/tituapp

# Get dependencies
flutter pub get

# Run on connected device or emulator
flutter run

# Run with verbose output for debugging
flutter run -v

# Build Release APK
flutter build apk --release

# Build Release iOS
flutter build ios --release
```

---

## 📱 App Navigation Flow

### Authentication Flow (First Time)
1. **SplashScreen** (2.5s) - Shows animated logo with floating orbs
2. **OnboardingScreen** (3 steps)
   - Step 1: Welcome screen
   - Step 2: Select interests (GridView of 6 categories)
   - Step 3: Choose skill level (Beginner/Intermediate/Advanced)
3. **LoginScreen** - Enter any email and password to continue
4. **HomeScreen** - Dashboard with stats and top matches

### Main App Navigation (5 Tabs)
Use the bottom navigation bar to switch between:

1. **Home** 🏠 - Dashboard
   - Career Readiness card
   - Stats (Applied, Interviews, Offers)
   - Learning streak
   - Top matching internships

2. **Explore** 💼 - Internship Discovery
   - Search bar
   - Filter pills (All, Featured, Trending, Remote)
   - Internship cards with match %
   - Apply and Bookmark actions

3. **Skills** 🏆 - Skill Tracking
   - Learning streak
   - Stats (Courses, Completed, Growth)
   - Skills with progress rings
   - Achievements grid

4. **Notifications** 🔔 - Activity Feed
   - Today/Earlier sections
   - Type-based icons
   - Dismissible notifications

5. **Profile** 👤 - User Settings
   - User avatar and level
   - Bio and location
   - Skills section
   - Settings and support

---

## 🧪 Testing the App

### Test Credentials (Any email/password)
- **Email:** test@example.com
- **Password:** password123

### Key Features to Test

#### Login
- Try invalid email format → shows validation error
- Try short password → shows validation error
- Valid credentials → navigates to Home

#### Internships Tab
- Type in search box → filters by company/position/location
- Click filter pills → shows filtered results
- Click "Apply" → marks as applied
- Click bookmark icon → saves internship
- Swipe left on trending cards → scrolls horizontally

#### Skills Tab
- Progress rings animate on load
- Linear progress bars update based on XP
- Skills are organized with level badges

#### Notifications Tab
- Shows today/earlier sections
- Swipe right to dismiss
- Unread count shows as badge

#### Profile Tab
- Edit button in header
- Skill badges show level
- Settings tiles are clickable
- Logout button returns to login

---

## 📐 Design System

All UI values come from:
- **Colors:** `lib/theme/app_colors.dart`
- **Typography:** `lib/theme/app_text_styles.dart`
- **Spacing:** `lib/theme/spacing.dart`

### Key Colors
- Primary: #030213 (Dark Navy)
- Cyan: #00d4ff (Bright Cyan)
- Success: #10b981 (Green)
- Warning: #f59e0b (Orange)

---

## 🔧 Troubleshooting

### Build Issues
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run

# Or run with specific target
flutter run -t lib/main.dart
```

### Hot Reload Issues
```bash
# Stop the app and restart
flutter run
```

### Dependency Issues
```bash
# Update all packages
flutter pub upgrade

# Get specific version
flutter pub add flutter_riverpod:^2.4.11
```

---

## 📝 Key Files to Know

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/router/app_router.dart` | Navigation setup |
| `lib/providers/*.dart` | State management |
| `lib/screens/*.dart` | App screens |
| `lib/components/*` | Reusable UI components |
| `lib/theme/*.dart` | Design system |

---

## 💡 Tips

1. **Use Hot Reload** - Save files to instantly see changes
2. **Check Console** - Use `flutter run -v` to debug
3. **Device Testing** - Test on both iOS and Android when possible
4. **Responsive Design** - App works on all screen sizes

---

## 🎯 Next Steps

### To Customize
1. Edit colors in `lib/theme/app_colors.dart`
2. Modify spacing in `lib/theme/spacing.dart`
3. Update fonts in `lib/theme/app_text_styles.dart`
4. Customize screens in `lib/screens/`

### To Add Features
1. Create models in `lib/models/`
2. Add services in `lib/services/`
3. Create providers in `lib/providers/`
4. Build components in `lib/components/`
5. Compose screens in `lib/screens/`

### To Connect Real API
1. Update services in `lib/services/` to call API endpoints
2. Replace mock data with real API responses
3. Update models if API schema differs
4. Providers will automatically refresh data

---

## 📞 Support

For issues or questions:
1. Check the error message carefully
2. Run `flutter doctor` to verify setup
3. Check `flutter pub outdated` for dependency conflicts
4. Review console output with `-v` flag

---

**Status: Ready to Run** ✅
