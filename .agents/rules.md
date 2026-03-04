# PaintOne — Agent Rules

## 🚨 MANDATORY: Read Before Any Work

Before writing ANY code, read the full spec:
- **[SPEC.md](file:///home/erick/projects/novaminds/paintone/SPEC.md)** — the single source of truth for architecture, schemas, UI, and acceptance criteria.

---

## Project Identity

- **App Name:** PaintOne
- **Audience:** Children ages 3–8
- **Platforms:** iOS & Android (tablet-first, both orientations)
- **Language (UI):** Spanish only
- **Language (Code):** Dart/Flutter (mobile), Python (Cloud Functions), React/TypeScript (CMS)

---

## Architecture Rules

### Clean Architecture (Mobile)

```
lib/
├── core/           # Shared: theme, constants, utils, reusable widgets
├── features/       # Feature modules (auth, catalog, editor, settings)
│   └── <feature>/
│       ├── data/           # Repositories, data sources
│       ├── domain/         # Entities, use cases
│       └── presentation/   # Screens, widgets, notifiers
├── app.dart        # MaterialApp + GoRouter
└── main.dart       # Entry point
```

- **DO** keep each feature self-contained under `features/<name>/`.
- **DO** use the `data/domain/presentation` layer split within each feature.
- **DO NOT** import from one feature's `data/` or `presentation/` into another feature. Cross-feature communication goes through `domain/` entities or shared providers.
- **DO NOT** put feature-specific widgets in `core/widgets/`. Only truly reusable, feature-agnostic widgets go there.

### State Management

- **USE** `flutter_riverpod` (v2+). No `setState`, no `ChangeNotifier`, no `BLoC`.
- **USE** `StateNotifierProvider` for mutable state with logic (e.g., `EditorStateNotifier`).
- **USE** `AsyncNotifierProvider` for async data loading (e.g., catalog, categories).
- **USE** `StateProvider` for simple UI state (active tool, selected color, stroke width).
- **DO NOT** create global mutable singletons. All state flows through Riverpod.

### Routing

- **USE** `go_router` for all navigation. No `Navigator.push`.
- Routes: `/`, `/auth`, `/home`, `/editor/:catalogItemId`, `/settings`.

---

## Canvas Engine — Critical Rules

> [!CAUTION]
> These rules are NON-NEGOTIABLE. Violating them breaks the core product.

1. **DO NOT use `flutter_svg`** for the interactive canvas. SVGs MUST be parsed manually into `ui.Path` objects using the `xml` package + `parseSvgPathData()` from `path_drawing`.

2. **Three-layer rendering order is MANDATORY:**
   - Layer 1: Path fills (bucket tool results)
   - Layer 2: Overlay strokes (brush/crayon)
   - Layer 3: Original line-art outlines — **ALWAYS LAST, ALWAYS ON TOP**

3. **Line-art is indestructible.** The original SVG path outlines can NEVER be deleted, hidden, or painted over. They are rendered as strokes in Layer 3 regardless of any user action.

4. **No zoom, no pan.** Do NOT add `InteractiveViewer`. The canvas scales once to fit the available area using uniform `min(scaleX, scaleY)` scaling, centered.

5. **Hit-testing iterates in REVERSE** (last element first) to respect z-order.

6. **Auto-ID injection:** If an SVG path node lacks an `id`, assign `"pt_auto_{hash}"` — never leave paths without IDs.

---

## UI/UX Rules (Kid-Friendly)

1. **Minimum touch target: 56×56 dp.** No exceptions for interactive elements.
2. **Color swatches: ≥48 dp diameter.**
3. **Navigation is icon-driven.** Text is supplementary, never the only way to navigate.
4. **All UI text is in Spanish.**
5. **No text input from children.** Search, forms, etc. are NOT part of the kid-facing app.
6. **Use the kid color palette** (16 curated bright colors) as defined in SPEC.md §3.3.
7. **Both orientations:** Portrait (toolbelt at bottom) and Landscape (toolbelt on right side). Test both.

---

## Design Tokens — Use These Exactly

| Token | Value |
|---|---|
| `brand.primary` | `#6C63FF` |
| `brand.secondary` | `#FF6584` |
| `bg.main` | `#F8F9FE` |
| `surface` | `#FFFFFF` |
| `text.dark` | `#2D3436` |
| `text.light` | `#B2BEC3` |
| `canvas.base` | `#E5E5EA` |
| Border radius (cards/buttons) | `16.0` |
| Border radius (bottom sheets) | `24.0` |
| Screen padding | `16.0` |
| Font (headings) | `Montserrat` |
| Font (body) | `Open Sans` |

---

## Command Pattern — Undo/Redo

- **ALL canvas mutations** (fill, erase, add stroke, remove stroke) MUST go through a `EditorCommand` subclass.
- **DO NOT** mutate canvas state directly. Always call `editorNotifier.executeCommand(cmd)`.
- After undo, a new command MUST trim the redo history.
- Command history is serialized to JSON and saved in Isar via 2-second debounce.

---

## Backend Rules (Python Cloud Functions)

- **Runtime:** Python 3.11
- **Framework:** `firebase-functions` Python SDK
- **SVG processing:** Use `lxml` for XML parsing, `cairosvg` for PNG rendering.
- **DO NOT** use Node.js/TypeScript for backend functions.
- **Sanitize ALL uploaded SVGs:** Strip `<script>`, `<style>`, `<foreignObject>` tags.
- **Category bundles** are returned as gzip-compressed JSON (base64 encoded).

---

## Database Rules

### Firestore Collections

| Collection | Prefix |
|---|---|
| Catalog items | `paintone_catalog` |
| Categories | `paintone_categories` |
| Users | `paintone_users` |
| User progress | `paintone_users/{uid}/progress/{itemId}` |

- **DO NOT** create collections without the `paintone_` prefix.
- **DO NOT** store binary data in Firestore. Use Cloud Storage for SVGs, images.

### Isar Collections

| Collection | Purpose |
|---|---|
| `DrawingProgress` | Current coloring state per drawing |
| `CachedCatalogItem` | Offline SVG data |
| `DownloadedCategory` | Tracks which categories are local |

---

## Audio & Haptics

- Wrap all audio calls through `AudioService` which respects the user's sound preference toggle.
- Wrap all haptics behind the user's haptic preference toggle.
- Sound files go in `assets/audio/` as `.mp3`.
- Keep sounds SHORT (100ms–2s max).

---

## Testing

- Write unit tests for: SVG parser, hit-testing, command pattern, editor state.
- Write widget tests for: login screen, home screen, editor screen.
- Test command: `flutter test`
- **DO NOT** skip tests. Every PR must pass `flutter analyze` + `flutter test`.

---

## File Naming Conventions

| Type | Convention | Example |
|---|---|---|
| Dart files | `snake_case.dart` | `svg_parser_service.dart` |
| Test files | `<source>_test.dart` | `svg_parser_service_test.dart` |
| Asset audio | `snake_case.mp3` | `fill_pop.mp3` |
| Firestore fields | `snake_case` | `category_id` |
| Dart classes | `PascalCase` | `EditorStateNotifier` |
| Riverpod providers | `camelCase` + `Provider` | `editorProvider` |
| SVG auto-IDs | `pt_auto_{hash}` | `pt_auto_a1b2c3d4` |

---

## Git & PR Rules

- **Branch naming:** `feature/<milestone>-<short-desc>` (e.g., `feature/m2-svg-parser`)
- **Commit messages:** Conventional Commits (`feat:`, `fix:`, `test:`, `chore:`)
- **PR must pass:** `flutter analyze` + `flutter test` via GitHub Actions
- **No force pushes to `main`.**

---

## What NOT To Do

- ❌ Do NOT add premium/payment features
- ❌ Do NOT add export/share functionality
- ❌ Do NOT add zoom/pan to the canvas
- ❌ Do NOT use `flutter_svg` for the interactive canvas
- ❌ Do NOT add English or any language besides Spanish to UI
- ❌ Do NOT use `Navigator.push` — use `go_router`
- ❌ Do NOT use `setState` or `ChangeNotifier` — use Riverpod
- ❌ Do NOT store SVGs in Firestore — use Cloud Storage
- ❌ Do NOT skip the 3-layer rendering order
- ❌ Do NOT make touch targets smaller than 56dp
