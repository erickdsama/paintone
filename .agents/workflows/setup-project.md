---
description: Initialize the PaintOne Flutter project from scratch
---

# Setup PaintOne Flutter Project

## Prerequisites
- Flutter SDK 3.24+ installed
- Firebase CLI installed (`npm install -g firebase-tools`)
- Python 3.11+ installed

## Steps

1. Read the full spec before starting:
   ```
   cat SPEC.md
   ```

// turbo
2. Create the Flutter project (if not already created):
   ```bash
   flutter create --org com.novaminds --project-name paintone --platforms ios,android .
   ```

// turbo
3. Add all dependencies from SPEC.md §2.3:
   ```bash
   flutter pub add flutter_riverpod go_router firebase_core firebase_auth cloud_firestore firebase_storage firebase_analytics google_sign_in sign_in_with_apple isar isar_flutter_libs xml path_drawing cached_network_image audioplayers confetti
   ```

// turbo
4. Add dev dependencies:
   ```bash
   flutter pub add --dev isar_generator build_runner flutter_test
   ```

// turbo
5. Create the folder structure as defined in SPEC.md §2.2:
   ```bash
   mkdir -p lib/core/{theme,constants,utils,widgets}
   mkdir -p lib/features/auth/{data,domain,presentation}
   mkdir -p lib/features/catalog/{data,domain,presentation}
   mkdir -p lib/features/editor/{data,domain,presentation}
   mkdir -p lib/features/settings/presentation
   mkdir -p assets/audio
   mkdir -p test
   ```

// turbo
6. Create the design system files:
   - `lib/core/theme/app_colors.dart` — All color tokens from SPEC.md §3.2 and §3.3
   - `lib/core/theme/app_typography.dart` — Typography from SPEC.md §3.1
   - `lib/core/theme/app_theme.dart` — ThemeData combining colors + typography

7. Initialize Firebase:
   ```bash
   flutterfire configure --project=<FIREBASE_PROJECT_ID>
   ```

8. Create the CI workflow file at `.github/workflows/ci.yml` as defined in SPEC.md §12.1

9. Verify the project builds:
   ```bash
   flutter analyze
   flutter test
   ```
