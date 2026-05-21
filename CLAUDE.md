# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Run the app
flutter run

# Run tests
flutter test

# Run a single test file
flutter test test/widget_test.dart

# Build for release (iOS)
flutter build ios --release

# Build for release (Android)
flutter build apk --release

# Analyze code
flutter analyze

# Format code
dart format lib/
```

## Architecture

**deployslicksale** is a Flutter sales training/coaching app at MVP stage with an iOS-first (Cupertino) design language.

### Layer Structure

```
lib/
├── main.dart               # Entry point → AnimatedIntroPage
├── Models/                 # Data models and static data
│   ├── agentCardModel.dart # AgentType enum + AgentCardModel
│   └── Data/               # Hardcoded mock data (no backend yet)
├── Widgets/                # Reusable UI components
├── Screens/                # Full screens organized by feature
│   ├── Introduction/       # Animated intro with typewriter effect
│   ├── Login/              # Sign-in and account creation
│   ├── Onboarding/         # Chat-style 4-step onboarding flow
│   ├── CallUI/             # Meeting call and cold call UIs
│   └── TabPages/           # Main app hub (4 tabs)
└── theme/
    └── colors.dart         # Centralized color palette and gradients
```

### Navigation

Uses **Cupertino imperative routing** — no routing library. The main hub is `CupertinoTabScaffold` in `lib/Screens/TabPages/navigator.dart` with 4 tabs: Dashboard, Agents, Statistics, Settings. Cross-tab navigation uses `Navigator.of(ctx, rootNavigator: true).push(CupertinoPageRoute(...))` to break out of tab stacks.

### State Management

All state is local `StatefulWidget` + `setState()`. No state management library is used. Data flows via constructor parameters and navigation callbacks. All app data is currently hardcoded in `lib/Models/Data/`.

### Agent System

The core domain concept is `AgentType` (Full, Focus, Frame) defined in `lib/Models/agentCardModel.dart`. The Agents tab lets users select an agent type, which routes to `MeetingCallUI` or `ColdCallUI`.

### Theming

All colors and gradients are defined in `lib/theme/colors.dart`. The app uses Cupertino widgets throughout for iOS-native feel, supplemented by `google_fonts` for typography.

### Backend Status

No backend is integrated. All data is mocked. Placeholder API calls are marked with `// TODO` comments (e.g., in `lib/Screens/TabPages/settings.dart`). `image_picker` is included but images are referenced via `https://via.placeholder.com/150` URLs.