# Flutter UI Architecture Blueprint - SkillBridge

## Application Overview

**SkillBridge** is a career development platform for students to discover internship opportunities, develop skills, and track career progress.

### Core Features
- User authentication (splash → onboarding → login → dashboard)
- Internship discovery with AI-powered matching  
- Skill development tracking with gamification
- Notifications system
- User profile management
- Career readiness analytics

---

## 1. App Navigation Structure

### Navigation Tree
```
SkillBridgeApp (Root)
├── SplashScreen (Entry - 2.5s)
├── OnboardingFlowPremium (3-step)
├── LoginScreenPremium (Auth)
└── MainApp (Tab-based)
    ├── HomeScreen (Dashboard)
    ├── InternshipsScreen (Explore)
    ├── SkillsScreen (Dev)
    ├── NotificationsScreen (Feed)
    └── ProfileScreen (User)
```

### Recommended: GoRouter
- Clean, type-safe routing
- Deep linking support
- Named routes with parameters
- Redirect handling for auth flows

### Route Configuration
```dart
final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (c, s) => SplashScreen()),
    GoRoute(path: '/onboarding', builder: (c, s) => OnboardingFlowScreen()),
    GoRoute(path: '/login', builder: (c, s) => LoginScreen()),
    ShellRoute(
      builder: (c, s, child) => MainApp(child: child),
      routes: [
        GoRoute(path: '/home', builder: (c, s) => HomeScreen()),
        GoRoute(path: '/internships', builder: (c, s) => InternshipsScreen()),
        GoRoute(path: '/skills', builder: (c, s) => SkillsScreen()),
        GoRoute(path: '/notifications', builder: (c, s) => NotificationsScreen()),
        GoRoute(path: '/profile', builder: (c, s) => ProfileScreen()),
      ],
    ),
  ],
);
```

---

## 2. Page-Level Widget Structures

### SplashScreen
**Purpose**: Brand introduction (2.5s auto-navigation)
**Key Elements**:
- Full-screen gradient background (primary → accent → cyan)
- Animated orbs (2x, looping scale animations)
- Logo container (size: 112x112, with backdrop blur)
- Brand text (SkillBridge + tagline)
- Loading indicator (3 animated dots with staggered timing)

**Widgets**: `AnimatedContainer`, `ScaleTransition`, `Future.delayed()`, emoji badge

---

### OnboardingFlowPremium
**Purpose**: Interest selection + skill level setup (3-step carousel)

**Step 0 - Welcome**:
- Floating hero illustration (128x128)
- 3 floating stat cards (positioned absolutely)
- Title + description
- Next button

**Step 1 - Interest Categories**:
- GridView (2 cols × 3 rows)
- 6 category cards (selectable, gradient backgrounds)
- Selection indicator (checkmark)
- Pulse animation on select

**Step 2 - Skill Level**:
- Radio buttons (Beginner, Intermediate, Advanced)
- Motivation text
- Finish button

**Widgets**: `PageView`, `GridView.builder`, `AnimatedOpacity`, `Positioned`, custom checkbox

---

### LoginScreenPremium
**Purpose**: Email/password authentication

**Layout**:
- SingleChildScrollView wrapper
- Hero section (h: 192px)
  - Central logo (80x80)
  - 3 floating stat cards (positioned)
- Form section
  - TextFormField (email) with Mail icon
  - TextFormField (password) with Lock icon + visibility toggle
  - Remember me + Forgot password row
- Primary button (full width, gradient)
- Social login (Google, Apple, GitHub)
- Sign up link

**Widgets**: `Form`, `TextFormField`, `ElevatedButton`, gradient background

---

### HomeScreen (Dashboard)
**Purpose**: Career overview, stats, trending opportunities

**Key Sections**:
1. **Hero Section**
   - Greeting + user name
   - Avatar (56x56, gradient)

2. **Career Readiness Card** (Hero card)
   - Gradient background (primary → accent → cyan)
   - Left: Sparkles icon + label + percentage + subtext
   - Right: Circular progress ring (animated, 78%)
   - Bottom: 3-column stats grid (Applied, Interviews, Offers)

3. **AI Career Insights**
   - Bot icon circle + title + "NEW" badge
   - Description
   - 2-column stats (92% Success, High Match)
   - "View Full Analysis" button

4. **Learning Streak + Activity Chart**
   - Left: Streak card (24 days, flame icon, trophy emoji)
   - Right: Area chart (7 days of data)

5. **Skill Radar Chart**
   - 5-axis radar chart
   - Gradient fill
   - Animation on mount

6. **Top Matches**
   - 2x internship cards
   - Gradient backgrounds (gradient-specific)
   - Logo, position, meta, skills, match %, apply button

7. **Recommended Courses** (horizontal scroll)

8. **Featured Learners** (avatar list)

**Widgets**: `SingleChildScrollView`, `Card`, `CustomPaint`, `fl_chart` (Area, Radar), `AnimatedContainer`, `Stack`

---

### InternshipsScreen
**Purpose**: Search, filter, discover opportunities

**Layout**:
- Header
  - Title: "Explore Internships"
  - Subtext: "Find your dream opportunity"
  - Search bar (with search icon + filter button)
  - Filter pills (All, Featured, Trending, Remote)

- Content
  - **Trending Section** (when "All" active)
    - Header with trending icon
    - Horizontal scrollable list
    - 3x gradient cards (logo, company, position, salary, location, skills, button)
  
  - **All Internships Section**
    - List of filtered internship cards
    - Company, position, location, salary, type, verified badge, skills, posted days, bookmark, apply button
  
  - **Empty State** (if no results)

**Widgets**: `ListView.builder`, `TextField`, `Chip`, `SingleChildScrollView`, `ListTile` variant

---

### SkillsScreen
**Purpose**: Skill development tracking with gamification

**Sections**:
1. **Learning Streak Card** (Gradient: orange-red)
   - Left: Label + flame icon + "24 days" + motivation
   - Right: Trophy emoji badge (80x80)

2. **Stats Grid** (3 columns)
   - "12 Courses"
   - "8 Completed"
   - "+24% Growth"

3. **Your Skills List**
   - Each skill card: name + level badge, category, progress ring (size: 60)
   - Progress ring (CustomPaint, animated, color: primary)
   - XP progress bar: "X / Y XP"

4. **Recommended Learning Paths** (horizontal scroll)
   - Duration, progress indicator, start button

5. **Achievements Section** (3-column grid)
   - Badge icon/emoji, title, unlock date

**Widgets**: `CustomPaint`, `AnimatedBuilder`, `LinearProgressIndicator`, `GridView.builder`, `Card`

---

### NotificationsScreen
**Purpose**: Activity feed, notification management

**Layout**:
- Header
  - Title: "Notifications"
  - Unread count
  - Bell icon button
  - Filter buttons: "All" (active) + "Unread"

- Notifications List
  - **Today Section**
  - **Earlier Section**
  - Each notification:
    - Conditional background (read vs unread)
    - Icon circle (type-based color)
    - Title + unread dot
    - Description + timestamp
    - Swipe to dismiss (Dismissible)

**Type-based icons**:
- Application: CheckCircle2 (success color)
- Internship: Target (primary color)
- Learning: BookOpen (orange color)
- Achievement: Award (accent color)

**Widgets**: `ListView.builder`, `Container`, `Dismissible`, `Column` + `Row`

---

### ProfileScreen
**Purpose**: User info, settings, account management

**Sections**:
1. **Hero Section**
   - Large avatar (120x120, gradient bg)
   - Name + headline
   - Edit profile button
   - Stats row: "Level 12", "4500 XP", "92% Match"

2. **About Section**
   - Bio/description
   - Location
   - Edit button

3. **Skills Section** (horizontal scroll)
   - Skill tags (name + level)
   - Interactive badges

4. **Applications Section**
   - Count badge
   - View all button

5. **Settings Section**
   - Notification toggle
   - Theme selection
   - Language selection
   - Privacy settings
   - Account settings

6. **Support & About Section**
   - Help center
   - Report issue
   - About SkillBridge
   - Privacy policy
   - Terms of service
   - App version
   - Logout button (destructive)

**Widgets**: `ListView`, `SwitchListTile`, `ListTile`, custom header

---

### BottomNavigationBar
**Purpose**: 5-tab glass-morphism floating navigation

**Layout**:
- Spacer (h: 80) for layout
- Fixed positioned container (bottom: 0)
  - Padding + SafeArea
  - BackdropFilter (blur: 20)
  - Semi-transparent background
  - Border + shadow

**5 Tabs**:
- Home (Icons.home)
- Explore (Icons.work / Briefcase)
- Skills (Icons.emoji_events / Award)
- Notifications (Icons.notifications / Bell) + badge
- Profile (Icons.person / User)

**Each tab**:
- Animated background (if active, gradient)
- Icon animation (scale on active)
- Label text
- Badge for notifications (if unread > 0)

**Widgets**: `Stack`, `Positioned`, `BackdropFilter`, `AnimatedContainer`, `Badge`

---

## 3. Design System

### Color Palette

| Name | Hex | Usage |
|------|-----|-------|
| Primary | #030213 | Main brand, buttons, text |
| Accent | #e9ebef | Highlights, cards |
| Cyan | #00d4ff | Gradients, accents |
| Success | #10b981 | Positive states |
| Destructive | #d4183d | Errors, delete |
| Warning | #f59e0b | Warnings, streaks |
| Background | #ffffff | Default bg |
| Card | #ffffff | Card backgrounds |
| Muted | #717182 | Secondary text |
| Border | rgba(0,0,0,0.1) | Dividers |

### Typography

| Type | Size | Weight | Usage |
|------|------|--------|-------|
| Display | 32px | 700 | Main headings |
| Heading | 24px | 700 | Section headers |
| Subheading | 18px | 600 | Card titles |
| Body Large | 16px | 400 | Main text |
| Body | 14px | 400 | Secondary text |
| Label | 12px | 500 | Tags, badges |
| Caption | 10px | 400 | Hints, footnotes |

### Spacing (dp)

| Size | Value | Usage |
|------|-------|-------|
| XS | 4 | Tiny gaps |
| SM | 8 | Small gaps |
| MD | 12 | Standard gaps |
| LG | 16 | Padding |
| XL | 24 | Section spacing |
| 2XL | 32 | Major sections |
| 3XL | 48 | Hero spacing |

### Border Radius (dp)

| Size | Value | Usage |
|------|-------|-------|
| SM | 4 | Small elements |
| MD | 8 | Buttons, inputs |
| LG | 12 | Cards |
| XL | 16 | Large components |
| 2XL | 24 | Hero cards |
| 3XL | 32 | Splash screen |
| Full | 999 | Circles |

### Animations

| Type | Duration | Easing |
|------|----------|--------|
| Fast | 200ms | easeOut |
| Standard | 300-400ms | easeInOut |
| Slow | 600-800ms | easeInOut |
| Entrance | 600ms | cubic-bezier |
| Ambient | 4-10s | easeInOut |

---

## 4. Reusable Components

### Button Components
- **PrimaryButton**: Gradient (primary → accent), full width, loading state
- **SecondaryButton**: Outlined, transparent bg, border: primary
- **GlassButton**: Blur + semi-transparent, white text

### Card Components
- **PrimaryCard**: White bg, border, rounded 16dp, elevation 1-2
- **GradientCard**: Gradient bg, white text, rounded 24dp, shadow-xl
- **InternshipCard**: Company logo, position, meta, skills, match %, apply button
- **FloatingCard**: Blur + white/90, border: white/50, fixed width 130-140dp

### Input Components
- **AppInputField**: bg: #f3f3f5, border-radius: 12dp, focus: primary border, icons

### Navigation Components
- **CustomAppBar**: Title, subtitle, back button, actions
- **BottomNavigationBar**: 5 tabs, glass effect, badge support

### Utility Components
- **SkillProgressRing**: CustomPaint circle, animated, 0-100%, center text
- **NotificationItem**: Icon circle, title, description, timestamp, dismissible
- **SkillBadge**: bg: primary/10, text: primary, rounded 8dp

---

## 5. State Management Architecture

### Global State (Riverpod)
```dart
// Auth state
final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>(...);

// App navigation
final appStateProvider = StateNotifierProvider<AppStateNotifier, AppState>(...);
```

### Page-Level Providers
```dart
// Dashboard
final dashboardScreenProvider = StateProvider<MainScreen>((ref) => MainScreen.home);

// Internships
final searchQueryProvider = StateProvider<String>((ref) => '');
final activeFilterProvider = StateProvider<String>((ref) => 'all');
final filteredInternshipsProvider = FutureProvider.autoDispose<List<Internship>>(...);

// Skills
final skillsProvider = FutureProvider<List<Skill>>(...);

// Notifications
final notificationsProvider = FutureProvider<List<Notification>>(...);

// Profile
final profileProvider = FutureProvider<User>(...);
```

### Local Component State
- Form validation state (TextEditingControllers)
- Temporary UI state (loading, errors)
- Page-specific state (selected index, toggle state)

---

## 6. Data Models

```dart
class User {
  final String id, name, email, avatar;
  final List<String> skills;
  final UserStats stats;
  final String headline, bio;
}

class UserStats {
  final int applicationsSubmitted, interviewsScheduled;
  final int offersReceived, learningStreak;
}

class Internship {
  final String id, company, logo, position, location;
  final String type; // Remote, Hybrid, Onsite
  final String salary, deadline, description;
  final int matchPercentage, postedDays;
  final List<String> skills;
  final bool verified, featured, trending, applied, saved;
}

class Skill {
  final String id, name, category;
  final int level, maxLevel, xp, maxXp;
}

class Notification {
  final String id, type, title, message, time;
  bool read;
}
```

---

## 7. Assets & Icons

### Icon Mapping (Lucide → Flutter Material)

| Lucide | Flutter | Usage |
|--------|---------|-------|
| Home | Icons.home | Home tab |
| Briefcase | Icons.work | Explore |
| Award | Icons.emoji_events | Skills |
| Bell | Icons.notifications | Notifications |
| User | Icons.person | Profile |
| Mail | Icons.mail_outline | Email |
| Lock | Icons.lock_outline | Password |
| Search | Icons.search | Search |
| Bookmark | Icons.bookmark_border | Save |
| MapPin | Icons.location_on | Location |
| DollarSign | Icons.attach_money | Salary |
| Calendar | Icons.calendar_today | Dates |
| ChevronRight | Icons.chevron_right | Navigation |
| TrendingUp | Icons.trending_up | Growth |
| Sparkles | Icons.stars | Premium |
| Bot | Icons.smart_toy | AI |
| Flame | Icons.local_fire_department | Streak |

### Emoji Assets
- 🌉 (Bridge) - App logo
- 🎯 (Target) - Goals/match
- 🏆 (Trophy) - Achievement
- 🔥 (Flame) - Streak
- Category emojis (🎨, 🤖, 💻, 📱, 🔒, 📊)

---

## 8. Implementation Roadmap

**Week 1-2**: Infrastructure (Theme, Navigation, State)  
**Week 2-3**: Authentication flow (Splash, Onboarding, Login)  
**Week 3-4**: Main navigation & layout  
**Week 4-5**: Dashboard screen (hero, cards, charts)  
**Week 5-6**: Internships screen (search, filter, list)  
**Week 6-7**: Skills screen (progress rings, gamification)  
**Week 7-8**: Notifications screen  
**Week 8-9**: Profile screen  
**Week 9-10**: Polish, animations, optimization  
**Week 10-11**: Testing, bug fixes, deployment  

---

## 9. Dependencies

```yaml
# Navigation
go_router: ^14.0.0

# State Management
riverpod: ^2.4.0
flutter_riverpod: ^2.4.0

# UI & Animations
flutter_animate: ^4.0.0

# Charts
fl_chart: ^0.65.0

# Forms
flutter_form_builder: ^9.0.0

# Firebase
firebase_core: ^26.0.0
firebase_auth: ^4.14.0
cloud_firestore: ^4.13.0

# HTTP
dio: ^5.3.0
```

---

## 10. Key Implementation Tips

### Glass Morphism Effect
```dart
BackdropFilter(
  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
  child: Container(
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.2),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white.withOpacity(0.3)),
    ),
    child: YourContent(),
  ),
)
```

### Circular Progress Ring
```dart
CustomPaint(
  painter: CircleProgressPainter(
    progress: 0.78,
    color: Colors.blue,
  ),
  size: Size(100, 100),
)
```

### Floating Navigation Bar
```dart
Stack(
  children: [
    DashboardContent(),
    Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: SafeArea(child: BottomNavigationBar()),
    ),
  ],
)
```

### Animated Gradient Background
```dart
Container(
  decoration: BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Colors.blue, Colors.purple, Colors.cyan],
    ),
  ),
  child: YourContent(),
)
```

---

## 11. Project Structure

```
lib/
├── main.dart
├── router/
│   └── app_router.dart
├── theme/
│   ├── colors.dart
│   ├── typography.dart
│   └── theme_data.dart
├── models/
│   ├── user.dart
│   ├── internship.dart
│   ├── skill.dart
│   └── notification.dart
├── services/
│   ├── auth_service.dart
│   ├── internship_service.dart
│   └── notification_service.dart
├── providers/
│   ├── auth_provider.dart
│   ├── internship_provider.dart
│   ├── skill_provider.dart
│   └── notification_provider.dart
├── screens/
│   ├── splash_screen.dart
│   ├── onboarding_screen.dart
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── internships_screen.dart
│   ├── skills_screen.dart
│   ├── notifications_screen.dart
│   └── profile_screen.dart
├── components/
│   ├── buttons/
│   ├── cards/
│   ├── inputs/
│   ├── navigation/
│   └── common/
├── utils/
│   ├── constants.dart
│   └── validators.dart
└── widgets/
    └── custom_widgets.dart
```

---

## Conclusion

This blueprint provides a complete engineering guide for converting the SkillBridge Figma prototype to Flutter. The architecture uses modern patterns (GoRouter for navigation, Riverpod for state management) and provides detailed specifications for all 8 core screens, 12+ reusable components, a complete design system, and a realistic 10-week implementation roadmap.

**Ready to build!** 🚀
