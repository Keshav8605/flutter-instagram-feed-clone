# 📸 Instagram Home Feed Clone

A pixel-perfect Instagram Home Feed clone built with Flutter, implementing MVVM architecture with advanced GetX state management.

## 🏗️ Architecture

This project follows a strict **MVVM + GetX** architecture with clear layer separation:

```
lib/
├── core/               # Constants, theme, utilities
│   ├── constants/      # App-wide constants (dimensions, URLs)
│   ├── theme/          # Colors, text styles, ThemeData
│   └── utils/          # Helpers (timeAgo, formatCount)
├── data/               # Data layer
│   ├── models/         # Equatable + Hive-annotated models
│   └── repositories/   # Repository pattern (cache-first)
├── presentation/       # UI layer
│   ├── controllers/    # GetX controllers (one per feature)
│   ├── views/          # Full-page screens
│   └── widgets/        # Reusable UI components
├── storage/            # Hive local database
│   ├── hive_boxes.dart # Box name constants
│   └── hive_service.dart # Init + CRUD operations
├── routes/             # GetX routing
└── main.dart           # Entry point
```

### Data Flow

```
View (Obx) ◄──── Controller (Rx) ──── Repository ──── HiveService (cache)
                                           │
                                     Mock Data (dev)
```

## ✨ Features Implemented

### Core Feed
- **Infinite scroll** with pagination (10 posts per page)
- **Pull-to-refresh** to force fresh data
- **Cache-first strategy** — feed loads instantly from Hive on cold starts
- **"You're all caught up"** end indicator

### Stories Tray
- Horizontal scrollable story circles
- **Gradient ring** (orange → red → magenta) for unseen stories
- Grey ring for viewed stories
- "Your Story" with blue **+** badge

### Post Card
- Profile header with verified badge ✓ and location
- **Media carousel** with PageView, dot indicators, and "1/3" counter badge
- Double-tap to like with **animated heart overlay**
- Like/save toggles with **optimistic UI updates**
- **Pinch-to-zoom** — image scales above entire UI with darkened overlay
- Caption with bold username, "View all N comments", time ago

### Interactions
- ❤️ **Like** — instant toggle with count update
- 🔖 **Save** — instant toggle with snackbar confirmation
- 💬 **Comment** / **Share** — custom snackbar (slides from bottom, 2s auto-dismiss)

### Loading States
- **Shimmer skeletons** for posts and stories
- **Bottom pagination spinner**
- **Error state** with wifi-off icon and styled retry button

## 🚀 How to Run

### Prerequisites
- Flutter SDK (latest stable)
- Dart SDK ≥ 3.0

### Steps

```bash
# Clone the repository
git clone <repo-url>
cd ins

# Install dependencies
flutter pub get

# Generate Hive adapters
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

## 📦 Dependencies

| Package | Version | Purpose |
|---|---|---|
| `get` | ^4.6.6 | State management, DI, routing |
| `hive` / `hive_flutter` | ^2.2.3 | Local NoSQL cache |
| `cached_network_image` | ^3.3.1 | Image caching with placeholders |
| `shimmer` | ^3.0.0 | Loading skeleton animations |
| `flutter_svg` | ^2.0.9 | SVG icon rendering |
| `equatable` | ^2.0.5 | Value equality for models |
| `flutter_staggered_grid_view` | ^0.7.0 | Grid layouts |
| `pull_to_refresh` | ^2.0.0 | Pull-to-refresh widget |
| `visibility_detector` | ^0.4.0 | Viewport detection |

## ⚡ Performance Optimizations

| Optimization | What it does |
|---|---|
| `RepaintBoundary` per PostCard | Isolates repaint from scroll list |
| `CachedNetworkImage` + `memCacheWidth` | Disk + memory cache, retina-aware decode |
| `addAutomaticKeepAlives: false` | Disposes offscreen post states |
| `addRepaintBoundaries: false` | Avoids double RepaintBoundary |
| `cacheExtent: 500` | Pre-renders 500px below viewport |
| `ValueKey` per post | Efficient diff for SliverList |
| `const` constructors everywhere | Zero unnecessary rebuilds |
| Scoped `Obx` widgets | Only rebuilds what actually changed |
| Optimistic state updates | No full-feed reload for like/save |
| `AnimatedSwitcher` for icons | GPU-accelerated transitions |

## 📱 Screenshots

<!-- Add screenshots here -->
| Feed | Stories | Shimmer |
|---|---|---|
| | | |

## 📄 License

This project is for educational and portfolio purposes only.
Instagram is a trademark of Meta Platforms, Inc.
