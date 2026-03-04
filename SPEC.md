# 🎨 PaintOne — Software Design Specification (SDD)

**Project Name:** PaintOne
**Version:** 1.0
**Date:** 2026-03-04
**Owner:** NovaMinds / Zecomerce Team
**Target Audience:** Children ages 3–8
**Platforms:** iOS & Android (tablet/iPad-first, both orientations)
**Core Stack:** Flutter (mobile), Python (Cloud Functions), Firebase, React/TS (CMS)
**Language:** Spanish (UI)

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Architecture](#2-architecture)
3. [Design System](#3-design-system)
4. [Database Schemas](#4-database-schemas)
5. [Core Vector Engine](#5-core-vector-engine)
6. [Mobile App — Screens & Flows](#6-mobile-app--screens--flows)
7. [State Management](#7-state-management)
8. [Backend — Cloud Functions (Python)](#8-backend--cloud-functions-python)
9. [Content Pipeline & Compression](#9-content-pipeline--compression)
10. [Audio & Haptics](#10-audio--haptics)
11. [Testing Plan](#11-testing-plan)
12. [CI/CD — GitHub Actions](#12-cicd--github-actions)
13. [Development Milestones](#13-development-milestones)
14. [Acceptance Criteria Summary](#14-acceptance-criteria-summary)

---

## 1. Project Overview

### 1.1 Vision

PaintOne is a kid-friendly coloring app for tablets. Children tap vector-drawn regions to fill them with color, paint freely with brush/crayon overlays, and experience delightful audio and haptic feedback. Drawings are organized by category and downloaded on demand. No purchases, no premium gates — every drawing is free.

### 1.2 Key Design Principles

| Principle | Implementation |
|---|---|
| **Huge Touch Targets** | All buttons ≥ 56×56dp. Color swatches ≥ 48×48dp. Undo/Redo icons prominent. |
| **Zero Text Navigation** | All navigation is icon-driven. Labels only appear as supporting captions, never as the sole way to navigate. |
| **Indestructible Canvas** | The original line-art paths can NEVER be deleted or painted over. They are rendered on top of all fills and strokes. |
| **Silent Auto-Save** | Progress saves automatically to local DB on a 2-second debounce. No save button. |
| **Offline Capable** | Downloaded categories work fully offline. |
| **Celebration Feedback** | 100% completion triggers a confetti/stars animation + jingle sound. |

### 1.3 Non-Goals (v1)

- No premium/payment flows
- No export/share to gallery
- No multi-language (Spanish only)
- No complex/high-path-count drawings
- No zoom/pan (drawings are large, simple shapes)
- No parental gate

---

## 2. Architecture

### 2.1 High-Level Diagram

```mermaid
graph TB
    subgraph "Mobile App (Flutter)"
        UI["UI Layer<br/>Screens & Widgets"]
        STATE["State Layer<br/>Riverpod + Command Pattern"]
        ENGINE["Vector Engine<br/>CustomPainter + Hit Testing"]
        LOCAL["Local Storage<br/>Isar DB"]
    end

    subgraph "Firebase"
        AUTH["Firebase Auth<br/>Google / Apple"]
        FS["Cloud Firestore<br/>Catalog + Users"]
        STORAGE["Cloud Storage<br/>SVGs + Thumbnails"]
        FUNCS["Cloud Functions<br/>Python"]
        ANALYTICS["Firebase Analytics"]
    end

    subgraph "Web CMS (React/TS)"
        CMS["Admin Dashboard<br/>Upload & Manage SVGs"]
    end

    UI --> STATE
    STATE --> ENGINE
    STATE --> LOCAL
    UI --> AUTH
    STATE --> FS
    ENGINE --> STORAGE
    CMS --> FS
    CMS --> STORAGE
    CMS --> FUNCS
    UI --> ANALYTICS
```

### 2.2 Clean Architecture Layers (Mobile)

```
lib/
├── core/                        # Shared utilities, constants, theme
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_typography.dart
│   │   └── app_theme.dart
│   ├── constants/
│   │   └── app_constants.dart
│   ├── utils/
│   │   ├── svg_parser_service.dart
│   │   └── audio_service.dart
│   └── widgets/                 # Reusable widgets (BigIconButton, etc.)
│
├── features/
│   ├── auth/
│   │   ├── data/               # Firebase Auth repository
│   │   ├── domain/             # Auth entities, use cases
│   │   └── presentation/       # Login screen
│   │
│   ├── catalog/
│   │   ├── data/               # Firestore + Isar repositories
│   │   ├── domain/             # CatalogItem entity, use cases
│   │   └── presentation/       # Home screen, category grid
│   │
│   ├── editor/
│   │   ├── data/               # Drawing progress Isar repo
│   │   ├── domain/             # VectorElement, ColorCommand, etc.
│   │   └── presentation/       # Canvas screen, tool belt, painter
│   │
│   └── settings/
│       └── presentation/       # Settings screen (haptics, sounds)
│
├── app.dart                     # MaterialApp + GoRouter
└── main.dart                    # Entry point + Firebase init
```

### 2.3 Key Dependencies (pubspec.yaml)

| Package | Purpose | Version Constraint |
|---|---|---|
| `flutter_riverpod` | State management | ^2.x |
| `go_router` | Declarative routing | ^14.x |
| `firebase_core` | Firebase initialization | ^3.x |
| `firebase_auth` | Auth (Google + Apple) | ^5.x |
| `cloud_firestore` | Remote catalog DB | ^5.x |
| `firebase_storage` | SVG/thumbnail download | ^12.x |
| `firebase_analytics` | Usage analytics | ^11.x |
| `google_sign_in` | Google OAuth | ^6.x |
| `sign_in_with_apple` | Apple OAuth | ^6.x |
| `isar` | Local offline DB | ^4.x |
| `isar_flutter_libs` | Isar native bindings | ^4.x |
| `xml` | SVG XML parsing | ^6.x |
| `path_drawing` | SVG path-data → `ui.Path` | ^1.x |
| `cached_network_image` | Thumbnail caching | ^3.x |
| `audioplayers` | Sound effects | ^6.x |
| `confetti` | Celebration animation | ^0.7.x |

> [!CAUTION]
> Do **NOT** use `flutter_svg` for the interactive canvas. SVGs must be parsed manually into `ui.Path` objects for hit-testing and per-path coloring.

---

## 3. Design System

### 3.1 Typography (Google Fonts)

All text is in **Spanish**. Since the app targets ages 3–8, text is minimal and always paired with icons.

| Role | Font | Size | Weight | Usage |
|---|---|---|---|---|
| Screen Title | Montserrat | 28px | Bold (700) | Category headings |
| Card Label | Montserrat | 18px | SemiBold (600) | Drawing titles |
| Button Label | Montserrat | 16px | SemiBold (600) | Tool labels (optional) |
| Body | Open Sans | 16px | Regular (400) | Settings descriptions |
| Caption | Open Sans | 12px | Regular (400) | Hints, timestamps |

### 3.2 Color Palette

| Token | Hex | Usage |
|---|---|---|
| `brand.primary` | `#6C63FF` | Active tool highlights, selected states |
| `brand.secondary` | `#FF6584` | Favorite toggles, celebration accents |
| `bg.main` | `#F8F9FE` | Scaffold background |
| `surface` | `#FFFFFF` | Cards, bottom sheets, app bars |
| `text.dark` | `#2D3436` | Primary text |
| `text.light` | `#B2BEC3` | Hints, inactive icons |
| `canvas.base` | `#E5E5EA` | Canvas background behind SVG |

### 3.3 Kid Color Palette (Canvas Tools)

A curated set of **16 large, bright colors** presented as chunky circle swatches (≥48dp diameter):

```dart
static const List<Color> kidPalette = [
  Color(0xFFFF0000), // Red
  Color(0xFFFF6B35), // Orange
  Color(0xFFFFD700), // Gold Yellow
  Color(0xFFFFFF00), // Yellow
  Color(0xFF7CFC00), // Lawn Green
  Color(0xFF00C853), // Green
  Color(0xFF00BCD4), // Teal
  Color(0xFF2196F3), // Blue
  Color(0xFF3F51B5), // Indigo
  Color(0xFF9C27B0), // Purple
  Color(0xFFFF69B4), // Hot Pink
  Color(0xFFF48FB1), // Light Pink
  Color(0xFF8D6E63), // Brown
  Color(0xFF000000), // Black
  Color(0xFF9E9E9E), // Gray
  Color(0xFFFFFFFF), // White
];
```

### 3.4 Geometry & Layout

| Token | Value |
|---|---|
| Border Radius (cards, buttons, dialogs) | `16.0` |
| Border Radius (bottom sheets) | `24.0` |
| Screen Padding | `16.0` |
| Inter-item Spacing | `12.0` |
| Minimum Touch Target | `56.0 × 56.0` dp |
| Color Swatch Size | `48.0` dp diameter |
| Tool Icon Size | `32.0` dp |
| Undo/Redo Icon Size | `40.0` dp |
| Elevation Shadow | `BoxShadow(color: 0x0D000000, blur: 15, offset: (0,8))` |

### 3.5 Orientation Responsive Layout

```mermaid
graph LR
    subgraph "Portrait Mode"
        PC["Canvas (top, fills ~75%)"]
        PT["Toolbelt (bottom bar)"]
    end

    subgraph "Landscape Mode"
        LC["Canvas (center, fills ~80%)"]
        LT["Toolbelt (right side panel)"]
    end
```

| Element | Portrait | Landscape |
|---|---|---|
| Canvas | Takes ~75% height | Takes ~80% width |
| Toolbelt | Bottom bar, horizontal scroll | Right side panel, vertical scroll |
| HUD (Undo/Redo/Back) | Top-left, horizontal | Top-left, horizontal |
| Color Swatches | Horizontal scroll in toolbelt | Vertical grid in side panel |

---

## 4. Database Schemas

### 4.1 Firebase Cloud Firestore

#### Collection: `paintone_catalog`

**Security Rules:** Read (authenticated users), Write (Admin only via custom claims).

```python
# Python dataclass representation
@dataclass
class CatalogItem:
    id: str                    # Auto-generated UUID
    title: str                 # Spanish display name (e.g., "Gato Feliz")
    category_id: str           # e.g., "animales", "dinosaurios"
    svg_url: str               # gs:// bucket path to processed SVG
    thumbnail_url: str         # gs:// bucket path to 512x512 PNG
    difficulty: int            # 1 to 3 (simplified for kids: fácil/medio/difícil)
    metadata: dict             # { "path_count": int, "width": float, "height": float }
    is_active: bool            # Soft delete toggle
    file_size_bytes: int       # Compressed SVG size for download estimation
    created_at: Timestamp
```

#### Collection: `paintone_categories`

```python
@dataclass
class Category:
    id: str                    # e.g., "animales"
    name: str                  # Spanish display name: "Animales"
    icon_url: str              # gs:// path to category icon (128x128 PNG)
    display_order: int         # Sort order in UI
    item_count: int            # Denormalized count of active items
    total_size_bytes: int      # Sum of all SVG sizes (for download estimation)
    is_active: bool
```

#### Collection: `paintone_users`

**Security Rules:** Read/Write (only owner UID).

```python
@dataclass
class UserData:
    uid: str
    email: str
    display_name: str
    provider: str              # "google" | "apple"
    preferences: dict          # { "haptics": bool, "sounds": bool }
    downloaded_categories: list # ["animales", "dinosaurios"]
    last_login: Timestamp
    created_at: Timestamp
```

### 4.2 Local Isar Database (Offline-First)

#### Collection: `DrawingProgress`

```dart
@collection
class DrawingProgress {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String catalogItemId;

  /// Serialized Map<String, int> — PathID → ARGB HexColor
  /// Example: '{"path_1": 4285297663, "path_2": 4294927748}'
  late String pathColorsJson;

  /// Serialized list of brush/crayon overlay strokes
  /// Each stroke: { points: List<Offset>, color: int, tool: "brush"|"crayon", width: double }
  late String overlayStrokesJson;

  /// Serialized List<EditorCommand> for undo/redo
  late String commandHistoryJson;

  late int commandIndex; // Current position in command history

  late double completionPercentage; // 0.0 – 1.0

  late DateTime lastModifiedLocal;
}
```

#### Collection: `CachedCatalogItem`

```dart
@collection
class CachedCatalogItem {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String catalogItemId;

  late String categoryId;
  late String title;
  late int difficulty;
  late String svgData;          // Full SVG string stored locally
  late String thumbnailPath;    // Local file path to cached thumbnail
  late int pathCount;
  late double viewBoxWidth;
  late double viewBoxHeight;

  late DateTime cachedAt;
}
```

#### Collection: `DownloadedCategory`

```dart
@collection
class DownloadedCategory {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String categoryId;

  late String name;
  late String iconPath;         // Local file path to cached icon
  late int itemCount;
  late DateTime downloadedAt;
  late DateTime lastSyncedAt;
}
```

---

## 5. Core Vector Engine

### 5.1 SVG Parser Service

**File:** `lib/core/utils/svg_parser_service.dart`

```dart
class SvgParserService {
  /// Parses raw SVG string into interactive vector elements.
  ///
  /// Steps:
  /// 1. Parse XML using `xml` package
  /// 2. Extract viewBox (width, height) from <svg> root
  /// 3. Traverse all <path>, <polygon>, <circle>, <rect>, <ellipse> nodes
  /// 4. Convert basic shapes → <path> d-string equivalents
  /// 5. Convert d-string → ui.Path via parseSvgPathData()
  /// 6. Assign auto-ID if node lacks id: "pt_auto_{index}"
  ///
  /// Returns: ParsedSvg containing viewBox dimensions + List<VectorElement>
  ParsedSvg parse(String rawSvg);
}

class ParsedSvg {
  final double viewBoxWidth;
  final double viewBoxHeight;
  final List<VectorElement> elements;
}

class VectorElement {
  final String id;
  final ui.Path originalPath;
  ui.Path? transformedPath; // Set after scaling
}
```

### 5.2 Transform & Scaling

Since there is **no zoom/pan**, the SVG is scaled once to fit the available canvas area with uniform scaling and centered.

```dart
class CanvasPainter extends CustomPainter {
  void _computeTransform(Size canvasSize) {
    final scaleX = canvasSize.width / viewBoxWidth;
    final scaleY = canvasSize.height / viewBoxHeight;
    final scale = math.min(scaleX, scaleY);

    final dx = (canvasSize.width - (viewBoxWidth * scale)) / 2;
    final dy = (canvasSize.height - (viewBoxHeight * scale)) / 2;

    _matrix = Matrix4.identity()
      ..translate(dx, dy)
      ..scale(scale, scale);
  }
}
```

### 5.3 Hit-Testing

```dart
/// Returns the ID of the topmost path under the tap point, or null.
String? detectHit(Offset localPosition, List<VectorElement> elements) {
  // Reverse iteration → top-most (last drawn) path wins
  for (int i = elements.length - 1; i >= 0; i--) {
    if (elements[i].transformedPath!.contains(localPosition)) {
      return elements[i].id;
    }
  }
  return null;
}
```

### 5.4 Rendering Pipeline (CustomPainter.paint)

The rendering is done in **strict layer order** to ensure the original line-art is never hidden:

```dart
@override
void paint(Canvas canvas, Size size) {
  // ── LAYER 1: Path Fills (Bucket tool results) ──
  for (var element in transformedElements) {
    final color = pathColors[element.id];
    if (color != null) {
      final paint = Paint()
        ..style = PaintingStyle.fill
        ..color = Color(color);
      canvas.drawPath(element.transformedPath!, paint);
    }
  }

  // ── LAYER 2: Brush & Crayon Overlay Strokes ──
  for (var stroke in overlayStrokes) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = stroke.width
      ..color = Color(stroke.color);

    if (stroke.tool == ToolMode.brush) {
      paint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0);
    } else if (stroke.tool == ToolMode.crayon) {
      // Apply noise texture shader
      paint.shader = ImageShader(
        crayonNoiseImage,
        TileMode.repeated, TileMode.repeated,
        Matrix4.identity().storage,
      );
      paint.colorFilter = ColorFilter.mode(
        Color(stroke.color),
        BlendMode.srcIn,
      );
    }

    final path = ui.Path();
    if (stroke.points.isNotEmpty) {
      path.moveTo(stroke.points.first.dx, stroke.points.first.dy);
      for (int i = 1; i < stroke.points.length; i++) {
        path.lineTo(stroke.points[i].dx, stroke.points[i].dy);
      }
    }
    canvas.drawPath(path, paint);
  }

  // ── LAYER 3: Original Line-Art (ALWAYS ON TOP, NEVER DELETED) ──
  final linePaint = Paint()
    ..style = PaintingStyle.stroke
    ..color = const Color(0xFF2D3436) // text.dark
    ..strokeWidth = 2.0
    ..strokeJoin = StrokeJoin.round;

  for (var element in transformedElements) {
    canvas.drawPath(element.transformedPath!, linePaint);
  }
}
```

> [!IMPORTANT]
> **Layer 3 (line-art) is ALWAYS rendered last.** This ensures the original drawing outlines are never obscured, regardless of fills or brush strokes underneath.

### 5.5 Eraser Tool

The eraser operates on two levels:

1. **On a filled path:** Removes the bucket fill for that path (reverts to transparent). The line-art remains.
2. **On overlay strokes:** Removes the last stroke that intersects the tap point. Original paths are never affected.

```dart
void eraseAtPoint(Offset point) {
  // Check if tapping a filled path → remove fill
  final hitPathId = detectHit(point, transformedElements);
  if (hitPathId != null && pathColors.containsKey(hitPathId)) {
    _executeCommand(ErasePathCommand(hitPathId, pathColors[hitPathId]!));
    return;
  }

  // Check overlay strokes (reverse order) → remove intersecting stroke
  for (int i = overlayStrokes.length - 1; i >= 0; i--) {
    if (_strokeContainsPoint(overlayStrokes[i], point, tolerance: 20.0)) {
      _executeCommand(EraseStrokeCommand(i, overlayStrokes[i]));
      return;
    }
  }
}
```

---

## 6. Mobile App — Screens & Flows

### 6.1 Route Map (GoRouter)

```dart
final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, __) => const SplashScreen()),
    GoRoute(path: '/auth', builder: (_, __) => const LoginScreen()),
    GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
    GoRoute(
      path: '/editor/:catalogItemId',
      builder: (_, state) => EditorScreen(
        catalogItemId: state.pathParameters['catalogItemId']!,
      ),
    ),
    GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
  ],
);
```

### 6.2 Splash Screen (`/`)

**Duration:** 2 seconds (animated logo) → auto-redirect.

| Condition | Redirect |
|---|---|
| Firebase Auth has valid session | `/home` |
| No session | `/auth` |

**Spec:**
- Centered PaintOne logo with a playful scale-bounce animation
- Background: `bg.main` with subtle gradient
- No text except the app name in `Montserrat Bold 36px`

### 6.3 Login Screen (`/auth`)

**Layout:**

```
┌──────────────────────────────────────────┐
│                                          │
│          🎨 PaintOne Logo (big)          │
│                                          │
│       "¡Vamos a colorear!" (H1)          │
│                                          │
│   ┌──────────────────────────────────┐   │
│   │  🍎  Continuar con Apple         │   │
│   └──────────────────────────────────┘   │
│                                          │
│   ┌──────────────────────────────────┐   │
│   │  G  Continuar con Google         │   │
│   └──────────────────────────────────┘   │
│                                          │
└──────────────────────────────────────────┘
```

**Spec:**
- Two large auth buttons (≥56dp height, full width minus padding)
- Apple button: Black background, white text
- Google button: White background, dark text, 1px border
- On success → create/update `paintone_users` doc → navigate to `/home`
- On error → show kid-friendly snackbar: "¡Ups! Intenta de nuevo"

### 6.4 Home Screen (`/home`)

**Layout (Portrait):**

```
┌──────────────────────────────────────────┐
│  🎨 PaintOne          ⚙️ (settings)     │
├──────────────────────────────────────────┤
│  [🐱 Animales] [🦕 Dinos] [🚗 Autos]   │  ← Category tabs (horizontal scroll)
│  [⬇️ Descargar]  or  [✅ Descargado]    │  ← Download status badge per category
├──────────────────────────────────────────┤
│  ┌─────────┐  ┌─────────┐               │
│  │ 🖼️      │  │ 🖼️      │               │
│  │ thumb   │  │ thumb   │               │  ← 2-column grid of drawings
│  │ "Gato"  │  │ "Perro" │               │
│  │ ⭐⭐☆   │  │ ⭐☆☆   │               │
│  │ ██░░ 45%│  │ NEW     │               │  ← Progress bar or "NEW" badge
│  └─────────┘  └─────────┘               │
│  ┌─────────┐  ┌─────────┐               │
│  │  ...     │  │  ...    │               │
│  └─────────┘  └─────────┘               │
└──────────────────────────────────────────┘
```

**Spec:**

- **App Bar:** PaintOne logo on left, settings gear icon on right (both ≥56dp touch target)
- **Category Tabs:** Horizontal `ListView.builder` of `ChoiceChip`-style buttons
  - Each shows: category icon + name
  - Below each: status badge (download arrow or checkmark)
  - Tapping an un-downloaded category → shows download confirmation dialog:
    - "¿Descargar [Animales]? (2.3 MB)"
    - Two big buttons: "✅ Sí" / "❌ No"
- **Drawing Grid:** 2-column `GridView` or `SliverMasonryGrid`
  - Each card: rounded rectangle, thumbnail, title, difficulty stars (1–3), progress bar
  - Tap → navigate to `/editor/:id`
  - If no progress: show "NUEVO" badge
- **Empty State:** If no categories downloaded, show friendly illustration + "¡Descarga tus primeros dibujos!"

### 6.5 Editor / Canvas Screen (`/editor/:catalogItemId`) — THE CORE

**Layout (Portrait):**

```
┌──────────────────────────────────────────┐
│  ← (back)          ↩️ (undo)  ↪️ (redo) │  ← HUD (glassmorphism overlay)
│                                          │
│                                          │
│          ┌─────────────────────┐         │
│          │                     │         │
│          │    Vector Canvas    │         │
│          │   (CustomPaint)     │         │
│          │                     │         │
│          └─────────────────────┘         │
│                                          │
├──────────────────────────────────────────┤
│  [🪣 bucket] [🖌️ brush] [🖍️ crayon] [🧹]│  ← Tool selector
│                                          │
│  ── Stroke Width ──────●────────── ──   │  ← Slider (brush/crayon only)
│                                          │
│  🔴 🟠 🟡 🟢 🔵 🟣 ⚫ ⚪ 🟤 ...       │  ← Color palette (horizontal scroll)
└──────────────────────────────────────────┘
```

**Layout (Landscape):**

```
┌────────────────────────────────┬─────────┐
│  ← ↩️ ↪️ (HUD top-left)       │  🪣     │
│                                │  🖌️     │
│                                │  🖍️     │
│       Vector Canvas            │  🧹     │
│      (CustomPaint)             │─────────│
│                                │ ──●──   │  ← Stroke width
│                                │─────────│
│                                │ 🔴 🟠   │
│                                │ 🟡 🟢   │  ← Color grid
│                                │ 🔵 🟣   │
│                                │ ⚫ ⚪   │
└────────────────────────────────┴─────────┘
```

**Spec:**

| Element | Detail |
|---|---|
| **Back Button** | `Icons.arrow_back_rounded`, 40dp, navigates to `/home`. Triggers auto-save. |
| **Undo Button** | `Icons.undo_rounded`, 40dp. Disabled (grayed) when at index 0. |
| **Redo Button** | `Icons.redo_rounded`, 40dp. Disabled when at end of history. |
| **Canvas** | `RepaintBoundary` → `CustomPaint`. No `InteractiveViewer` (no zoom). |
| **Tool Selector** | `SegmentedButton` with 4 options: Bucket, Brush, Crayon, Eraser. Active tool highlighted with `brand.primary`. |
| **Stroke Width Slider** | Visible only for Brush/Crayon. Range: 4.0–24.0, default: 12.0. |
| **Color Palette** | 16 kid colors as `CircleAvatar` widgets in horizontal scroll (portrait) or 2-column grid (landscape). Selected color has a white check overlay + scale animation. |

**Interaction Flows:**

```mermaid
stateDiagram-v2
    [*] --> Idle: Screen loaded

    Idle --> BucketFill: Tap on path (Bucket mode)
    BucketFill --> Idle: Path colored, command pushed

    Idle --> BrushStroke: Pan gesture (Brush mode)
    BrushStroke --> Idle: Finger lifted, stroke saved, command pushed

    Idle --> CrayonStroke: Pan gesture (Crayon mode)
    CrayonStroke --> Idle: Finger lifted, stroke saved, command pushed

    Idle --> Erase: Tap on colored path/stroke (Eraser mode)
    Erase --> Idle: Color/stroke removed, command pushed

    Idle --> Undo: Tap undo button
    Undo --> Idle: Command reverted

    Idle --> Redo: Tap redo button
    Redo --> Idle: Command re-applied

    Idle --> Celebration: completionPercentage == 1.0
    Celebration --> Idle: Animation ends
```

**Celebration (100% Complete):**
- Confetti animation overlay (using `confetti` package) — 3 seconds
- Jingle sound effect plays once
- Haptic: `HapticFeedback.heavyImpact()`
- After animation: no blocking dialog, child can continue coloring or go back

### 6.6 Settings Screen (`/settings`)

```
┌──────────────────────────────────────────┐
│  ← Ajustes                               │
├──────────────────────────────────────────┤
│                                          │
│  🔊 Sonidos                    [toggle]  │
│  📳 Vibración                  [toggle]  │
│                                          │
│  ─── Cuenta ────────────────────────── │
│  📧 erick@example.com                    │
│  🚪 Cerrar Sesión              [button]  │
│                                          │
│  ─── Almacenamiento ──────────────── │
│  📦 Datos descargados: 15.2 MB          │
│  🗑️ Borrar datos locales       [button]  │
│                                          │
│  ─── Acerca de ─────────────────────  │
│  📱 Versión 1.0.0                        │
│                                          │
└──────────────────────────────────────────┘
```

---

## 7. State Management

### 7.1 Command Pattern for Undo/Redo

```dart
/// Base class for all undoable editor commands
abstract class EditorCommand {
  void execute(EditorState state);
  void undo(EditorState state);
  Map<String, dynamic> toJson();
  factory EditorCommand.fromJson(Map<String, dynamic> json);
}

/// Bucket fill command
class FillPathCommand extends EditorCommand {
  final String pathId;
  final int? previousColor; // null if previously uncolored
  final int newColor;

  @override
  void execute(EditorState state) => state.pathColors[pathId] = newColor;

  @override
  void undo(EditorState state) {
    if (previousColor != null) {
      state.pathColors[pathId] = previousColor!;
    } else {
      state.pathColors.remove(pathId);
    }
  }
}

/// Erase path fill command
class ErasePathCommand extends EditorCommand {
  final String pathId;
  final int previousColor;

  @override
  void execute(EditorState state) => state.pathColors.remove(pathId);

  @override
  void undo(EditorState state) => state.pathColors[pathId] = previousColor;
}

/// Add overlay stroke command
class AddStrokeCommand extends EditorCommand {
  final OverlayStroke stroke;

  @override
  void execute(EditorState state) => state.overlayStrokes.add(stroke);

  @override
  void undo(EditorState state) => state.overlayStrokes.removeLast();
}

/// Erase overlay stroke command
class EraseStrokeCommand extends EditorCommand {
  final int strokeIndex;
  final OverlayStroke stroke;

  @override
  void execute(EditorState state) => state.overlayStrokes.removeAt(strokeIndex);

  @override
  void undo(EditorState state) => state.overlayStrokes.insert(strokeIndex, stroke);
}
```

### 7.2 Editor State Notifier (Riverpod)

```dart
class EditorStateNotifier extends StateNotifier<EditorState> {
  final List<EditorCommand> _history = [];
  int _historyIndex = -1;
  Timer? _saveDebounce;

  bool get canUndo => _historyIndex >= 0;
  bool get canRedo => _historyIndex < _history.length - 1;

  void executeCommand(EditorCommand cmd) {
    // Trim any redo history beyond current index
    if (_historyIndex < _history.length - 1) {
      _history.removeRange(_historyIndex + 1, _history.length);
    }
    cmd.execute(state);
    _history.add(cmd);
    _historyIndex++;
    _notifyChanged();
  }

  void undo() {
    if (!canUndo) return;
    _history[_historyIndex].undo(state);
    _historyIndex--;
    _notifyChanged();
  }

  void redo() {
    if (!canRedo) return;
    _historyIndex++;
    _history[_historyIndex].execute(state);
    _notifyChanged();
  }

  void _notifyChanged() {
    state = state.copyWith(/* updated fields */);
    _debounceSave();
  }

  void _debounceSave() {
    _saveDebounce?.cancel();
    _saveDebounce = Timer(const Duration(seconds: 2), _saveToIsar);
  }
}
```

### 7.3 Riverpod Providers

```dart
// Auth state
final authProvider = StreamProvider<User?>((ref) => FirebaseAuth.instance.authStateChanges());

// Categories (remote + local sync)
final categoriesProvider = AsyncNotifierProvider<CategoriesNotifier, List<Category>>(
  CategoriesNotifier.new,
);

// Catalog items for a category (reads from Isar if downloaded)
final catalogItemsProvider = AsyncNotifierProvider.family<CatalogNotifier, List<CatalogItem>, String>(
  CatalogNotifier.new,
);

// Editor state for a specific drawing
final editorProvider = StateNotifierProvider.family<EditorStateNotifier, EditorState, String>(
  (ref, catalogItemId) => EditorStateNotifier(catalogItemId, ref),
);

// Active tool
final activeToolProvider = StateProvider<ToolMode>((ref) => ToolMode.bucket);

// Active color
final activeColorProvider = StateProvider<Color>((ref) => const Color(0xFFFF0000));

// Stroke width
final strokeWidthProvider = StateProvider<double>((ref) => 12.0);
```

---

## 8. Backend — Cloud Functions (Python)

### 8.1 Function: `process_uploaded_svg`

**Trigger:** Finalize event on Cloud Storage path `/uploads/{filename}.svg`

```python
# functions/process_svg/main.py

import re
import hashlib
from lxml import etree
from io import BytesIO
from firebase_admin import firestore, storage
from cairosvg import svg2png

def process_uploaded_svg(event, context):
    """
    Pipeline:
    1. Download raw SVG from /uploads/
    2. Sanitize: strip <script>, <style>, <foreignObject>
    3. Inject IDs into <path> nodes missing an id
    4. Minify (strip comments, collapse whitespace)
    5. Render 512x512 PNG thumbnail
    6. Upload processed SVG to /public_svgs/
    7. Upload thumbnail to /thumbnails/
    8. Create CatalogItem document in Firestore
    """

    bucket = storage.bucket()
    blob = bucket.blob(event['name'])
    svg_bytes = blob.download_as_bytes()
    svg_string = svg_bytes.decode('utf-8')

    # Step 2: Sanitize
    tree = etree.fromstring(svg_string.encode())
    for tag in ['script', 'style', 'foreignObject']:
        for el in tree.findall(f'.//{tag}', tree.nsmap):
            el.getparent().remove(el)

    # Step 3: Inject IDs
    path_index = 0
    for el in tree.iter():
        local_name = etree.QName(el.tag).localname
        if local_name in ('path', 'polygon', 'circle', 'rect', 'ellipse'):
            if el.get('id') is None:
                hash_id = hashlib.md5(f"{path_index}".encode()).hexdigest()[:8]
                el.set('id', f'pt_auto_{hash_id}')
            path_index += 1

    # Step 4: Minify
    processed_svg = etree.tostring(tree, pretty_print=False).decode()
    processed_svg = re.sub(r'<!--.*?-->', '', processed_svg, flags=re.DOTALL)
    processed_svg = re.sub(r'\s+', ' ', processed_svg).strip()

    # Step 5: Render thumbnail
    png_bytes = svg2png(bytestring=processed_svg.encode(),
                         output_width=512, output_height=512)

    # Step 6-7: Upload
    filename = event['name'].split('/')[-1].replace('.svg', '')
    svg_blob = bucket.blob(f'public_svgs/{filename}.svg')
    svg_blob.upload_from_string(processed_svg, content_type='image/svg+xml')

    thumb_blob = bucket.blob(f'thumbnails/{filename}.png')
    thumb_blob.upload_from_string(png_bytes, content_type='image/png')

    # Step 8: Create Firestore document
    # Extract metadata
    root = etree.fromstring(processed_svg.encode())
    viewbox = root.get('viewBox', '0 0 100 100').split()
    path_count = sum(1 for _ in root.iter()
                     if etree.QName(_.tag).localname in
                     ('path', 'polygon', 'circle', 'rect', 'ellipse'))

    db = firestore.client()
    db.collection('paintone_catalog').add({
        'title': filename.replace('_', ' ').title(),
        'category_id': 'sin_categoria',  # Set via CMS later
        'svg_url': f'gs://{bucket.name}/public_svgs/{filename}.svg',
        'thumbnail_url': f'gs://{bucket.name}/thumbnails/{filename}.png',
        'difficulty': 1,
        'metadata': {
            'path_count': path_count,
            'width': float(viewbox[2]),
            'height': float(viewbox[3]),
        },
        'is_active': False,  # Requires CMS activation
        'file_size_bytes': len(processed_svg.encode()),
        'created_at': firestore.SERVER_TIMESTAMP,
    })
```

### 8.2 Function: `sync_user_progress` (HTTPS Callable)

```python
# functions/sync_progress/main.py

from firebase_functions import https_fn
from firebase_admin import firestore

@https_fn.on_call()
def sync_user_progress(req):
    """
    Payload: {
        catalog_item_id: str,
        path_colors_json: str,
        overlay_strokes_json: str,
        completion_percentage: float,
        last_modified_iso: str
    }

    Logic:
    1. Fetch existing doc at /paintone_users/{uid}/progress/{catalog_item_id}
    2. Compare last_modified timestamps
    3. If client is newer → update Firestore
    4. If server is newer → return server data to client
    """
    uid = req.auth.uid
    data = req.data
    db = firestore.client()

    doc_ref = db.collection('paintone_users').document(uid) \
                .collection('progress').document(data['catalog_item_id'])

    doc = doc_ref.get()

    if doc.exists:
        server_data = doc.to_dict()
        server_ts = server_data['last_modified']
        client_ts = datetime.fromisoformat(data['last_modified_iso'])

        if client_ts > server_ts:
            doc_ref.set({
                'path_colors_json': data['path_colors_json'],
                'overlay_strokes_json': data['overlay_strokes_json'],
                'completion_percentage': data['completion_percentage'],
                'last_modified': client_ts,
            })
            return {'status': 'client_wins'}
        else:
            return {'status': 'server_wins', 'data': server_data}
    else:
        doc_ref.set({
            'path_colors_json': data['path_colors_json'],
            'overlay_strokes_json': data['overlay_strokes_json'],
            'completion_percentage': data['completion_percentage'],
            'last_modified': datetime.fromisoformat(data['last_modified_iso']),
        })
        return {'status': 'created'}
```

### 8.3 Function: `get_category_bundle` (HTTPS Callable)

Returns all SVG data for a category, compressed as gzip.

```python
@https_fn.on_call()
def get_category_bundle(req):
    """
    Payload: { category_id: str }

    Returns compressed bundle of all active SVGs in the category.
    Client downloads once and stores in Isar.
    """
    import gzip
    import json

    db = firestore.client()
    items = db.collection('paintone_catalog') \
              .where('category_id', '==', req.data['category_id']) \
              .where('is_active', '==', True) \
              .stream()

    bundle = []
    bucket = storage.bucket()
    for item in items:
        data = item.to_dict()
        svg_blob = bucket.blob(data['svg_url'].replace(f'gs://{bucket.name}/', ''))
        svg_content = svg_blob.download_as_text()
        bundle.append({
            'id': item.id,
            'title': data['title'],
            'difficulty': data['difficulty'],
            'metadata': data['metadata'],
            'svg_data': svg_content,
        })

    compressed = gzip.compress(json.dumps(bundle).encode())
    return {
        'bundle_b64': base64.b64encode(compressed).decode(),
        'item_count': len(bundle),
    }
```

---

## 9. Content Pipeline & Compression

### 9.1 SVG Optimization Pipeline

```mermaid
flowchart LR
    A["Raw SVG<br/>(from designer)"] --> B["Upload to<br/>/uploads/"]
    B --> C["Cloud Function<br/>process_uploaded_svg"]
    C --> D["Sanitize<br/>(strip scripts)"]
    D --> E["Inject IDs<br/>(pt_auto_*)"]
    E --> F["Minify<br/>(strip whitespace)"]
    F --> G["Render PNG<br/>thumbnail"]
    G --> H["Store in<br/>/public_svgs/"]
    H --> I["Create Firestore<br/>catalog entry"]
```

### 9.2 Download & Caching Strategy

```mermaid
sequenceDiagram
    participant App as PaintOne App
    participant Isar as Local Isar DB
    participant CF as Cloud Function
    participant FS as Firestore
    participant GCS as Cloud Storage

    App->>FS: Fetch category list
    App->>Isar: Check downloaded categories
    Note over App: Show download badge on undownloaded categories

    App->>CF: get_category_bundle(category_id)
    CF->>FS: Query active items in category
    CF->>GCS: Download each SVG
    CF-->>App: Gzip-compressed JSON bundle (base64)

    App->>App: Decompress gzip
    App->>Isar: Store CachedCatalogItem for each SVG
    App->>Isar: Store DownloadedCategory record
    Note over App: Category now available offline
```

### 9.3 Compression Targets

| Content | Format | Target Size |
|---|---|---|
| Simple kids SVG (20-50 paths) | Minified SVG | 5–30 KB |
| Category bundle (10–20 SVGs) | Gzip JSON | 200 KB – 1 MB |
| Thumbnail | PNG 512×512 | 30–80 KB |
| Category icon | PNG 128×128 | 5–15 KB |

---

## 10. Audio & Haptics

### 10.1 Sound Effects

| Event | Sound File | Duration | Notes |
|---|---|---|---|
| Bucket Fill | `assets/audio/fill_pop.mp3` | ~200ms | Soft "pop" |
| Brush Stroke Start | `assets/audio/brush_start.mp3` | ~100ms | Soft swish |
| Crayon Stroke Start | `assets/audio/crayon_scratch.mp3` | ~150ms | Paper scratch |
| Eraser | `assets/audio/erase_whoosh.mp3` | ~200ms | Quick whoosh |
| Undo/Redo | `assets/audio/click.mp3` | ~100ms | UI click |
| 100% Complete | `assets/audio/celebration.mp3` | ~2s | Cheerful jingle |
| Category Download Complete | `assets/audio/download_done.mp3` | ~500ms | Ding |

### 10.2 Haptic Feedback

| Event | Haptic Type |
|---|---|
| Bucket Fill | `HapticFeedback.lightImpact()` |
| Tool Switch | `HapticFeedback.selectionClick()` |
| Color Select | `HapticFeedback.selectionClick()` |
| Undo/Redo | `HapticFeedback.mediumImpact()` |
| Eraser | `HapticFeedback.lightImpact()` |
| 100% Complete | `HapticFeedback.heavyImpact()` |

### 10.3 Audio Service

```dart
class AudioService {
  final AudioPlayer _player = AudioPlayer();
  bool _enabled = true;

  Future<void> play(String assetPath) async {
    if (!_enabled) return;
    await _player.play(AssetSource(assetPath));
  }

  void setEnabled(bool enabled) => _enabled = enabled;
}
```

---

## 11. Testing Plan

### 11.1 Unit Tests

| Module | Test File | What to Test |
|---|---|---|
| SVG Parser | `test/svg_parser_test.dart` | Valid SVG parsing, ID injection, viewBox extraction, malformed SVG handling |
| Hit Testing | `test/hit_testing_test.dart` | Point-in-path detection, z-order priority, miss returns null |
| Command Pattern | `test/commands_test.dart` | Execute/undo/redo for FillPath, ErasePath, AddStroke, EraseStroke |
| Editor State | `test/editor_state_test.dart` | History trimming on new command after undo, completion percentage |
| Compression | `test/compression_test.dart` | Gzip decompress bundle, parse JSON catalog items |

### 11.2 Widget Tests

| Screen | Test File | What to Test |
|---|---|---|
| Login | `test/login_screen_test.dart` | Google/Apple buttons render, tap triggers auth |
| Home | `test/home_screen_test.dart` | Categories render, download dialog appears, grid shows items |
| Editor | `test/editor_screen_test.dart` | Tool selector switches modes, color palette selection, undo/redo buttons state |

### 11.3 Test Commands

```bash
# Run all unit and widget tests
flutter test

# Run with coverage
flutter test --coverage

# Run a specific test file
flutter test test/svg_parser_test.dart
```

---

## 12. CI/CD — GitHub Actions

### 12.1 Workflow: `ci.yml`

```yaml
name: PaintOne CI

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main]

jobs:
  analyze:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.x'
          channel: 'stable'
      - run: flutter pub get
      - run: flutter analyze --no-fatal-infos
      - run: dart format --set-exit-if-changed .

  test:
    runs-on: ubuntu-latest
    needs: analyze
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.x'
          channel: 'stable'
      - run: flutter pub get
      - run: flutter test --coverage
      - uses: codecov/codecov-action@v4
        with:
          file: coverage/lcov.info

  build-android:
    runs-on: ubuntu-latest
    needs: test
    if: github.ref == 'refs/heads/main'
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-java@v4
        with:
          distribution: 'zulu'
          java-version: '17'
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.x'
      - run: flutter pub get
      - run: flutter build appbundle --release
      - uses: actions/upload-artifact@v4
        with:
          name: android-release
          path: build/app/outputs/bundle/release/

  build-ios:
    runs-on: macos-latest
    needs: test
    if: github.ref == 'refs/heads/main'
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.x'
      - run: flutter pub get
      - run: flutter build ios --release --no-codesign
      - uses: actions/upload-artifact@v4
        with:
          name: ios-release
          path: build/ios/iphoneos/
```

### 12.2 Workflow: `deploy-functions.yml`

```yaml
name: Deploy Cloud Functions

on:
  push:
    branches: [main]
    paths:
      - 'functions/**'

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: '3.11'
      - run: pip install -r functions/requirements.txt
      - uses: google-github-actions/auth@v2
        with:
          credentials_json: ${{ secrets.GCP_SA_KEY }}
      - uses: google-github-actions/deploy-cloud-functions@v3
        with:
          name: process_uploaded_svg
          runtime: python311
          source_dir: functions/process_svg
```

---

## 13. Development Milestones

```mermaid
gantt
    title PaintOne Development Milestones
    dateFormat  YYYY-MM-DD
    axisFormat  %b %d

    section M1: Foundation
    Project setup & design system         :m1a, 2026-03-10, 3d
    Firebase project & auth               :m1b, after m1a, 2d
    Local DB (Isar) schemas               :m1c, after m1a, 2d

    section M2: Core Engine
    SVG parser service                    :m2a, after m1c, 3d
    CustomPainter rendering               :m2b, after m2a, 3d
    Hit-testing & bucket fill             :m2c, after m2b, 2d
    Brush & crayon overlays               :m2d, after m2c, 3d
    Eraser tool                           :m2e, after m2d, 1d

    section M3: State & UX
    Command pattern & undo/redo           :m3a, after m2e, 2d
    Auto-save to Isar                     :m3b, after m3a, 1d
    Audio & haptics integration           :m3c, after m3b, 2d
    Celebration animation                 :m3d, after m3c, 1d

    section M4: Screens
    Splash & login screens                :m4a, after m1b, 3d
    Home / catalog screen                 :m4b, after m4a, 4d
    Editor screen full assembly           :m4c, after m3d, 3d
    Settings screen                       :m4d, after m4c, 1d
    Responsive layout (portrait/landscape):m4e, after m4d, 3d

    section M5: Backend
    process_uploaded_svg function          :m5a, after m1b, 3d
    get_category_bundle function           :m5b, after m5a, 2d
    sync_user_progress function            :m5c, after m5b, 2d

    section M6: Integration
    Category download flow                :m6a, after m5b, 3d
    Offline mode testing                  :m6b, after m6a, 2d
    Analytics events                      :m6c, after m6b, 1d

    section M7: Quality
    Unit & widget tests                   :m7a, after m6c, 3d
    CI/CD pipeline                        :m7b, after m7a, 2d
    Bug fixes & polish                    :m7c, after m7b, 5d
```

---

## 14. Acceptance Criteria Summary

### AUTH-01: Authentication

| # | Criterion | Verification |
|---|---|---|
| AC-1 | User can sign in with Google | Tap button → Firebase session created |
| AC-2 | User can sign in with Apple | Tap button → Firebase session created |
| AC-3 | User document created in `paintone_users` | Check Firestore after first login |
| AC-4 | Session persists across app restarts | Kill app → reopen → still logged in |
| AC-5 | Sign out clears session | Tap "Cerrar Sesión" → redirected to `/auth` |

### CAT-01: Catalog & Categories

| # | Criterion | Verification |
|---|---|---|
| AC-6 | Categories fetched from Firestore on launch | Categories appear in horizontal tabs |
| AC-7 | Undownloaded categories show download badge | Visual badge icon |
| AC-8 | Download dialog shows category name + size | Tap undownloaded category → dialog appears |
| AC-9 | Category bundle downloads and stores in Isar | After download, drawings appear in grid |
| AC-10 | Downloaded categories work fully offline | Enable airplane mode → browse & color |

### EDITOR-01: Canvas Core

| # | Criterion | Verification |
|---|---|---|
| AC-11 | SVG paths render correctly on canvas | Visual check vs. original SVG |
| AC-12 | Bucket fill colors entire tapped path | Tap path → fills with selected color |
| AC-13 | Brush draws soft-edge overlay strokes | Pan finger → visible soft stroke |
| AC-14 | Crayon draws textured overlay strokes | Pan finger → visible textured stroke |
| AC-15 | Original line-art always visible on top | Color a path → outlines still visible |
| AC-16 | Eraser removes fill but not line-art | Tap erased path → fill gone, lines remain |
| AC-17 | Eraser removes overlay strokes | Tap near stroke → stroke removed |
| AC-18 | Undo reverts last action | Tap undo → previous state restored |
| AC-19 | Redo re-applies undone action | Tap redo → command re-executed |
| AC-20 | New action after undo clears redo history | Undo → new fill → redo button disabled |

### EDITOR-02: UX Polish

| # | Criterion | Verification |
|---|---|---|
| AC-21 | Sound plays on bucket fill | Audio "pop" heard |
| AC-22 | Haptic fires on bucket fill | Device vibrates |
| AC-23 | Celebration triggers at 100% | Confetti + jingle plays |
| AC-24 | Auto-save within 2s of last action | Kill app → reopen → progress intact |
| AC-25 | Landscape layout shows side toolbelt | Rotate tablet → tools on right side |
| AC-26 | Portrait layout shows bottom toolbelt | Rotate tablet → tools on bottom |

### BACKEND-01: Cloud Functions

| # | Criterion | Verification |
|---|---|---|
| AC-27 | Uploaded SVG is sanitized (no scripts) | Check processed SVG in `/public_svgs/` |
| AC-28 | Missing path IDs are auto-injected | Check processed SVG has `pt_auto_*` IDs |
| AC-29 | PNG thumbnail generated at 512×512 | Check `/thumbnails/` in Storage |
| AC-30 | Catalog item created in Firestore | Check `paintone_catalog` collection |
| AC-31 | Category bundle returns gzip JSON | Call function → decompress → valid JSON |

---

> [!NOTE]
> This spec is a living document. Update it as decisions evolve during development. Each milestone should be treated as an independent deliverable with its own acceptance criteria verification.
