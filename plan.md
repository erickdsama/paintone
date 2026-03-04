# 🚀 VECTORCOLOR PRO (VCP-2026) - MASTER SDD BLUEPRINT

**Project Name:** VectorColor Pro
**Owner:** Tech Lead, Zecomerce Team (Zebrands)
**Architecture:** Clean Architecture + Offline-First (Isar) + Command Pattern
**Core Stack:** iOS (Flutter), Backend (Firebase + Python/Node.js), Web CMS (React/TypeScript)
**Agent Instruction:** STRICT ADHERENCE. Do not hallucinate libraries. Implement exact schemas, widget trees, and endpoints. Do NOT use `flutter_svg` for the interactive canvas.

---

## 1. GLOBAL DESIGN SYSTEM & UI TOKENS

### 1.1 Typography (Google Fonts)

* **Primary (Headings/Titles):** `Montserrat`
  * H1 (Screen Titles): 32px, Bold (700)
  * H2 (Cards): 20px, SemiBold (600)
  * Button: 16px, SemiBold (600)

* **Secondary (Body/Labels):** `Open Sans`
  * Body: 16px, Regular (400)
  * Caption: 12px, Regular (400)

### 1.2 Color Palette (Hex)

* **Brand Primary:** `#6C63FF` (Deep Purple) - Active states, Main FABs, Sliders.
* **Brand Secondary:** `#FF6584` (Soft Pink) - Premium badges, Favorite toggles.
* **Background:** `#F8F9FE` (Off-White) - Main Scaffold background.
* **Surface:** `#FFFFFF` (Pure White) - Cards, BottomSheets, AppBars.
* **Text Dark:** `#2D3436` (Slate) - Primary readability.
* **Text Light:** `#B2BEC3` (Silver) - Hints, inactive icons.
* **Canvas Base:** `#E5E5EA` (iOS Gray) - Background strictly behind the SVG canvas.

### 1.3 Geometry & Layout

* **Border Radius:** `16.0` for all Cards, Buttons, and Dialogs. `24.0` for BottomSheets.
* **Padding:** Global screen padding of `16.0`. Inter-item spacing of `8.0` or `12.0`.
* **Elevation:** `BoxShadow(color: Color(0x0D000000), blurRadius: 15, offset: Offset(0, 8))`

---

## 2. DATABASE SCHEMAS & STATE MODELING

### 2.1 Firebase Cloud Firestore (Single Source of Truth)

**Collection:** `vcp_catalog`
**Security Rules:** Read (Public), Write (Admin Only).

```typescript
interface CatalogItem {
  id: string; // Auto-generated UUID
  title: string; 
  categoryId: string; // e.g., 'animals', 'mandalas'
  svgUrl: string; // gs:// bucket path to raw SVG
  thumbnailUrl: string; // gs:// bucket path to 512x512 PNG
  difficulty: number; // 1 to 5
  isPremium: boolean;
  metadata: {
    pathCount: number; // Extracted during upload
    width: number; // Original SVG viewBox width
    height: number; // Original SVG viewBox height
  };
  isActive: boolean; 
  createdAt: FirebaseFirestore.Timestamp;
}
```

**Collection:** `vcp_users`
**Security Rules:** Read/Write (Only owner UID).

```typescript
interface UserData {
  uid: string;
  email: string;
  isPremium: boolean;
  preferences: {
    haptics: boolean;
    darkMode: boolean;
  };
  lastLogin: FirebaseFirestore.Timestamp;
}
```

### 2.2 Local Isar Database (Offline-First Mobile State)

**Collection:** `DrawingProgress`

```dart
@collection
class DrawingProgress {
  Id id = Isar.autoIncrement; 
  
  @Index(unique: true)
  late String catalogItemId; // Maps to Firestore CatalogItem.id
  
  // Serialized Map<String, int> representing PathID -> HexColor
  // Example: '{"path_1": 4285297663, "path_2": 4294927748}'
  late String pathColorsJson; 
  
  // Serialized List<ColorCommand> for cross-session Undo/Redo
  late String commandHistoryJson; 
  
  late double completionPercentage; 
  late DateTime lastModifiedLocal;
  late bool pendingCloudSync; // True if local is newer than cloud
}
```

---

## 3. CORE VECTOR ENGINE (FLUTTER LOW-LEVEL SPEC)

### 3.1 SVG Parsing Utility (`SvgParserService`)

* **Input:** Raw SVG String downloaded from `svgUrl`.
* **Logic:**
  1. Parse XML using `xml` package.
  2. Extract `viewBox` attribute from `<svg>` tag. Store dimensions.
  3. Iterate through all `<path>`, `<polygon>`, `<circle>`, `<rect>` nodes.
  4. Convert basic shapes to `<path>` data equivalents if necessary.
  5. Extract `d` attribute. Convert to `ui.Path` using `parseSvgPathData()` from `path_drawing`.
  6. **ID Enforcement:** If node lacks `id`, assign `id="vcp_auto_${index}"`.
* **Output:** `List<VectorElement>` -> `class VectorElement { final String id; final ui.Path originalPath; }`.

### 3.2 Transform & Scaling Math (`CustomPainter`)

Inside the `CustomPainter`, the paths must be scaled to fit the device screen perfectly without distortion.

```dart
// 1. Calculate uniform scale
final double scaleX = size.width / originalViewBoxWidth;
final double scaleY = size.height / originalViewBoxHeight;
final double scale = math.min(scaleX, scaleY);

// 2. Calculate centering offsets
final double dx = (size.width - (originalViewBoxWidth * scale)) / 2;
final double dy = (size.height - (originalViewBoxHeight * scale)) / 2;

// 3. Apply Matrix4 transform
final Matrix4 transformMatrix = Matrix4.identity()
  ..translate(dx, dy)
  ..scale(scale, scale);

final ui.Path renderPath = element.originalPath.transform(transformMatrix.storage);
```

### 3.3 Hit-Testing (Tap Detection)

```dart
// Executed on GestureDetector.onTapDown
String? detectHit(Offset localPosition, List<VectorElement> transformedElements) {
  // Iterate in REVERSE to hit the top-most Z-index path first
  for (int i = transformedElements.length - 1; i >= 0; i--) {
    if (transformedElements[i].transformedPath.contains(localPosition)) {
      return transformedElements[i].id;
    }
  }
  return null;
}
```

### 3.4 Shaders & Tool Rendering

Inside the `CustomPainter.paint(Canvas canvas, Size size)` loop:

```dart
for (var element in transformedElements) {
  final paint = Paint()..style = PaintingStyle.fill;
  final color = stateColors[element.id] ?? Colors.transparent;
  
  if (currentTool == ToolMode.bucket) {
    paint.color = color;
  } else if (currentTool == ToolMode.brush) {
    paint.color = color;
    paint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0);
  } else if (currentTool == ToolMode.crayon) {
    paint.shader = ImageShader(
      crayonNoiseImage, // Pre-loaded ui.Image asset
      TileMode.repeated,
      TileMode.repeated,
      Matrix4.identity().storage,
    );
    paint.color = color; 
    paint.blendMode = BlendMode.srcIn;
  }
  
  canvas.drawPath(element.transformedPath, paint);
}
```

---

## 4. MOBILE APP: SCREEN BLUEPRINTS

### 4.1 Route Flow (`go_router`)

* `/` -> Splash (Auth logic check)
* `/auth` -> Login Screen
* `/home` -> Catalog Grid + Bottom Navigation
* `/editor/:id` -> Interactive Canvas
* `/settings` -> User Configurations

### 4.2 Home / Catalog Screen (`/home`)

* **State:** `Riverpod` `AsyncNotifier` fetching from Isar (cached) and Firestore.
* **Layout (`CustomScrollView`):**
  * `SliverAppBar`: Pinned, `TextField` for search, User `CircleAvatar`.
  * `SliverToBoxAdapter`: Horizontal `ListView.builder` for Categories (`ChoiceChip`).
  * `SliverMasonryGrid.count`: 2 columns.
    * **Card Widget:** `CachedNetworkImage` for thumbnail, Title, 1-5 Star Icons, and a `CircularProgressIndicator` overlay if `DrawingProgress` exists in Isar.

### 4.3 Editor Canvas Screen (`/editor/:id`) -> THE CORE

* **Layout (`Stack`):**
  * **Layer 0 (Background):** `Container` filled with `CanvasBase` color.
  * **Layer 1 (Vector Engine):** `InteractiveViewer` (minScale: 1.0, maxScale: 10.0, panEnabled: true) containing a `RepaintBoundary` wrapping the `CustomPaint`.
  * **Layer 2 (Top HUD):** `Positioned(top: 40)` Row containing Glassmorphism Buttons: Back, Undo (`CommandManager.undo`), Redo, Share (`screenshot` package).
  * **Layer 3 (Toolbelt):** `Positioned(bottom: 32)` Floating Container.
    * Row 1: `SegmentedButton` [Bucket, Brush, Crayon].
    * Row 2: `Slider` for stroke thickness (Visible only for Brush/Crayon).
    * Row 3: Horizontal `ListView` of `CircleAvatar` color swatches. Last item triggers `flex_color_picker` modal.

---

## 5. STATE MANAGEMENT: COMMAND PATTERN (RIVERPOD)

To support infinite Undo/Redo without performance degradation:

```dart
class ColorCommand {
  final String pathId;
  final int previousColor;
  final int newColor;

  ColorCommand(this.pathId, this.previousColor, this.newColor);

  void execute(Map<String, int> state) => state[pathId] = newColor;
  void undo(Map<String, int> state) => state[pathId] = previousColor;
}
```

*The `EditorStateNotifier` holds a `List<ColorCommand>` and an `int currentIndex`. When a user colors, slice the array at `currentIndex`, append the new command, and increment the index. Persist to Isar on a 2-second debounce.*

---

## 6. BACKEND: CLOUD FUNCTIONS (PYTHON / TYPESCRIPT)

### 6.1 Function: `processUploadedSvg` (Storage Trigger)

* **Trigger:** `functions.storage.object().onFinalize()` on `/uploads/{filename}.svg`
* **Pipeline:**
  1. Download file to memory.
  2. Read XML. Strip `<script>`, `<style>`, `<foreignObject>`.
  3. Traverse DOM: Inject `id="vcp_auto_{hash}"` into any `<path>` missing an ID.
  4. Minify via `svgo` (if TS) or `scour` (if Python).
  5. Render headless canvas to export 512x512 PNG to `/thumbnails/`.
  6. Move processed SVG to `/public_svgs/`.
  7. Create `CatalogItem` in Firestore `vcp_catalog` collection.

### 6.2 Function: `syncUserProgress` (HTTPS Callable)

* **Payload:** `{ catalogItemId: string, pathColorsJson: string, lastModifiedIso: string }`
* **Logic:**
  1. Fetch existing doc at `/vcp_users/{uid}/progress/{catalogItemId}`.
  2. Compare `lastModifiedIso`.
  3. If client is newer, update Firestore. If server is newer, return server JSON to overwrite local Isar DB.

---

## 7. REACT WEB CMS (ADMIN DASHBOARD)

### 7.1 Tech Stack

* React 18, Vite, TypeScript, Tailwind CSS, Zustand, Firebase Web SDK, `shadcn/ui`.

### 7.2 Key Screens

1. **`/login`:** Email/Password authentication. Guards routes verifying Firebase Auth custom claims `{ role: 'admin' }`.
2. **`/dashboard`:** KPI metrics showing Total SVGs, Total Active Users, and Storage bucket size.
3. **`/catalog`:** `DataTable` component listing all uploaded SVGs with Edit/Delete actions (Soft delete toggle `isActive`).
4. **`/upload` (Upload Wizard):**
   * **Step 1:** React Dropzone component accepting only `.svg` MIME types.
   * **Step 2:** Metadata Form (Title ES/EN, Category dropdown, Difficulty slider 1-5).
   * **Step 3:** Live Interactive Preview.
     * Uses `<svg dangerouslySetInnerHTML={{ __html: rawSvgString }} />`.
     * Attaches `onClick` to DOM nodes to allow the admin to verify path selectability before pushing to Firebase Storage.
