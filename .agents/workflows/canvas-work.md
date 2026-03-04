---
description: Rules and process for any work touching the vector canvas engine
---

# Canvas Engine Work

> ⚠️ The canvas is the core of PaintOne. Follow these rules strictly.

## Before Starting

1. Read SPEC.md §5 (Core Vector Engine) completely.
2. Read `.agents/rules.md` — especially the "Canvas Engine — Critical Rules" section.

## Rendering Pipeline (MEMORIZE THIS)

```
Layer 1: Path fills (bucket)        → Paint with PaintingStyle.fill
Layer 2: Overlay strokes (brush/crayon) → Paint with PaintingStyle.stroke
Layer 3: Line-art outlines          → Paint with PaintingStyle.stroke, ALWAYS LAST
```

**Layer 3 is ALWAYS rendered last. This is non-negotiable.**

## SVG Path Processing

1. Parse SVG XML with `xml` package
2. Extract `viewBox` dimensions
3. Convert all shape nodes (`<path>`, `<polygon>`, `<circle>`, `<rect>`, `<ellipse>`) to `ui.Path` via `parseSvgPathData()`
4. Assign `pt_auto_{hash}` ID to any node missing an ID
5. Return `ParsedSvg` with `viewBoxWidth`, `viewBoxHeight`, `List<VectorElement>`

## Scaling (No Zoom)

```dart
final scale = min(canvasWidth / viewBoxWidth, canvasHeight / viewBoxHeight);
final dx = (canvasWidth - viewBoxWidth * scale) / 2;
final dy = (canvasHeight - viewBoxHeight * scale) / 2;
// Apply: translate(dx, dy) then scale(scale)
```

## Hit-Testing

- Iterate elements in REVERSE order (top-most path first)
- Use `path.contains(tapPoint)` on TRANSFORMED paths
- Return ID of first match, or null

## Tool Behaviors

| Tool | Gesture | Effect |
|---|---|---|
| Bucket | Tap | Fill entire path with active color |
| Brush | Pan/Drag | Draw soft-edge stroke overlay (MaskFilter.blur) |
| Crayon | Pan/Drag | Draw textured stroke overlay (ImageShader) |
| Eraser | Tap | Remove path fill OR remove nearest overlay stroke |

## Undo/Redo

- EVERY canvas mutation must create an `EditorCommand`
- Call `editorNotifier.executeCommand(cmd)` — NEVER mutate state directly
- New command after undo trims redo history

## Testing Canvas Changes

1. Unit test the SVG parser with a sample SVG string
2. Unit test hit-testing with known path geometries
3. Unit test command execute/undo/redo cycle
4. Widget test: verify tool selector switches modes
5. Visual check: line-art always visible after coloring
