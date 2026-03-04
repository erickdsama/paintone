---
description: How to implement a feature following the PaintOne spec-driven approach
---

# Implement a Feature (Spec-Driven)

## Before Writing Any Code

1. **Read the spec section** relevant to the feature in `SPEC.md`.
2. **Read the agent rules** at `.agents/rules.md`.
3. **Check the acceptance criteria** in SPEC.md §14 for the feature.
4. **Identify the milestone** this feature belongs to (SPEC.md §13).

## Implementation Order

Follow this order for each feature module:

### 1. Domain Layer (`features/<feature>/domain/`)
- Define entities (data classes, enums)
- Define repository interfaces (abstract classes)
- Define use cases if complex logic is needed

### 2. Data Layer (`features/<feature>/data/`)
- Implement repository classes
- Wire up Firestore, Isar, or Cloud Storage as needed
- Follow the database rules in `.agents/rules.md`

### 3. Presentation Layer (`features/<feature>/presentation/`)
- Create Riverpod providers/notifiers
- Build screen widgets
- Follow UI/UX rules (56dp min touch, Spanish, icons-first)
- Test both portrait AND landscape orientations

### 4. Tests (`test/`)
- Write unit tests for domain + data logic
- Write widget tests for screens
- Run: `flutter test`

## Checklist Before PR

- [ ] Code passes `flutter analyze --no-fatal-infos`
- [ ] Code passes `dart format --set-exit-if-changed .`
- [ ] All relevant unit tests pass
- [ ] Widget tests pass
- [ ] Tested in portrait orientation
- [ ] Tested in landscape orientation
- [ ] No `flutter_svg` used for interactive canvas
- [ ] All touch targets ≥ 56dp
- [ ] All UI text is in Spanish
- [ ] Canvas 3-layer rendering order respected (if editor feature)
- [ ] State mutations go through Command pattern (if editor feature)
- [ ] Acceptance criteria from SPEC.md §14 verified
