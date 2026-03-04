import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:path_drawing/path_drawing.dart';
import 'package:xml/xml.dart';

import 'package:paintone/core/constants/app_constants.dart';
import 'package:paintone/features/editor/domain/vector_element.dart';

/// Parses raw SVG strings into interactive vector elements.
///
/// Pipeline (SPEC.md §5.1):
/// 1. Parse XML using `xml` package
/// 2. Extract viewBox dimensions from <svg> root
/// 3. Traverse all shape nodes (<path>, <polygon>, <circle>, <rect>, <ellipse>)
/// 4. Convert basic shapes → path d-string equivalents
/// 5. Convert d-string → ui.Path via parseSvgPathData()
/// 6. Assign auto-ID if node lacks id: "pt_auto_{index}"
class SvgParserService {
  /// Parses a raw SVG string and returns a [ParsedSvg].
  ParsedSvg parse(String rawSvg) {
    final document = XmlDocument.parse(rawSvg);
    final svgRoot = document.rootElement;

    // Extract viewBox
    final viewBox = _parseViewBox(svgRoot);

    // Traverse and convert all shape nodes
    final elements = <VectorElement>[];
    int autoIndex = 0;

    for (final node in svgRoot.descendants.whereType<XmlElement>()) {
      final localName = node.name.local;
      String? pathData;

      switch (localName) {
        case 'path':
          pathData = node.getAttribute('d');
          break;
        case 'rect':
          pathData = _rectToPathData(node);
          break;
        case 'circle':
          pathData = _circleToPathData(node);
          break;
        case 'ellipse':
          pathData = _ellipseToPathData(node);
          break;
        case 'polygon':
          pathData = _polygonToPathData(node);
          break;
        case 'polyline':
          pathData = _polylineToPathData(node);
          break;
        default:
          continue;
      }

      if (pathData == null || pathData.isEmpty) continue;

      // Parse d-string into ui.Path
      final ui.Path uiPath;
      try {
        uiPath = parseSvgPathData(pathData);
      } catch (_) {
        continue; // Skip malformed paths
      }

      // Assign ID — use existing or auto-generate
      String id = node.getAttribute('id') ?? '';
      if (id.isEmpty) {
        id = '${AppConstants.autoIdPrefix}$autoIndex';
        autoIndex++;
      }

      // Apply any transform attribute on the node
      final transformAttr = node.getAttribute('transform');
      final transformedPath = transformAttr != null
          ? _applyTransform(uiPath, transformAttr)
          : uiPath;

      elements.add(VectorElement(
        id: id,
        originalPath: transformedPath,
      ));
    }

    return ParsedSvg(
      viewBoxWidth: viewBox[0],
      viewBoxHeight: viewBox[1],
      elements: elements,
    );
  }

  /// Extracts [width, height] from the viewBox attribute.
  List<double> _parseViewBox(XmlElement svgRoot) {
    final viewBoxAttr = svgRoot.getAttribute('viewBox');
    if (viewBoxAttr != null) {
      final parts = viewBoxAttr.split(RegExp(r'[\s,]+'));
      if (parts.length >= 4) {
        return [
          double.tryParse(parts[2]) ?? 100,
          double.tryParse(parts[3]) ?? 100,
        ];
      }
    }

    // Fallback to width/height attributes
    final w = double.tryParse(
            svgRoot.getAttribute('width')?.replaceAll(RegExp(r'[^0-9.]'), '') ??
                '') ??
        100;
    final h = double.tryParse(svgRoot
                .getAttribute('height')
                ?.replaceAll(RegExp(r'[^0-9.]'), '') ??
            '') ??
        100;
    return [w, h];
  }

  /// Converts <rect> to path data.
  String _rectToPathData(XmlElement node) {
    final x = _attr(node, 'x');
    final y = _attr(node, 'y');
    final w = _attr(node, 'width');
    final h = _attr(node, 'height');
    final rx = _attr(node, 'rx');
    final ry = _attr(node, 'ry');

    if (rx > 0 || ry > 0) {
      final r = rx > 0 ? rx : ry;
      return 'M${x + r},$y '
          'L${x + w - r},$y '
          'A$r,$r 0 0 1 ${x + w},${y + r} '
          'L${x + w},${y + h - r} '
          'A$r,$r 0 0 1 ${x + w - r},${y + h} '
          'L${x + r},${y + h} '
          'A$r,$r 0 0 1 $x,${y + h - r} '
          'L$x,${y + r} '
          'A$r,$r 0 0 1 ${x + r},$y Z';
    }

    return 'M$x,$y L${x + w},$y L${x + w},${y + h} L$x,${y + h} Z';
  }

  /// Converts <circle> to path data.
  String _circleToPathData(XmlElement node) {
    final cx = _attr(node, 'cx');
    final cy = _attr(node, 'cy');
    final r = _attr(node, 'r');
    return 'M${cx - r},$cy '
        'A$r,$r 0 1 0 ${cx + r},$cy '
        'A$r,$r 0 1 0 ${cx - r},$cy Z';
  }

  /// Converts <ellipse> to path data.
  String _ellipseToPathData(XmlElement node) {
    final cx = _attr(node, 'cx');
    final cy = _attr(node, 'cy');
    final rx = _attr(node, 'rx');
    final ry = _attr(node, 'ry');
    return 'M${cx - rx},$cy '
        'A$rx,$ry 0 1 0 ${cx + rx},$cy '
        'A$rx,$ry 0 1 0 ${cx - rx},$cy Z';
  }

  /// Converts <polygon> to path data.
  String _polygonToPathData(XmlElement node) {
    final points = node.getAttribute('points') ?? '';
    if (points.isEmpty) return '';
    return 'M${points.trim()} Z';
  }

  /// Converts <polyline> to path data (no close).
  String _polylineToPathData(XmlElement node) {
    final points = node.getAttribute('points') ?? '';
    if (points.isEmpty) return '';
    return 'M${points.trim()}';
  }

  /// Parses a numeric attribute, defaulting to 0.
  double _attr(XmlElement node, String name) {
    return double.tryParse(node.getAttribute(name) ?? '') ?? 0;
  }

  /// Applies a basic translate/scale transform to a path.
  ui.Path _applyTransform(ui.Path path, String transformStr) {
    final matrix = _parseTransformAttr(transformStr);
    if (matrix != null) {
      return path.transform(matrix);
    }
    return path;
  }

  /// Parses SVG transform attribute into a Matrix4.
  ///
  /// Supports: translate(x,y), scale(x,y), matrix(a,b,c,d,e,f)
  Float64List? _parseTransformAttr(String transform) {
    final matrix = Float64List(16);
    // Identity matrix
    matrix[0] = 1;
    matrix[5] = 1;
    matrix[10] = 1;
    matrix[15] = 1;

    final translateMatch =
        RegExp(r'translate\(([^)]+)\)').firstMatch(transform);
    if (translateMatch != null) {
      final vals =
          translateMatch.group(1)!.split(RegExp(r'[\s,]+')).map(double.parse);
      final valList = vals.toList();
      matrix[12] = valList[0];
      if (valList.length > 1) matrix[13] = valList[1];
    }

    final scaleMatch = RegExp(r'scale\(([^)]+)\)').firstMatch(transform);
    if (scaleMatch != null) {
      final vals =
          scaleMatch.group(1)!.split(RegExp(r'[\s,]+')).map(double.parse);
      final valList = vals.toList();
      matrix[0] = valList[0];
      matrix[5] = valList.length > 1 ? valList[1] : valList[0];
    }

    final matrixMatch = RegExp(r'matrix\(([^)]+)\)').firstMatch(transform);
    if (matrixMatch != null) {
      final vals =
          matrixMatch.group(1)!.split(RegExp(r'[\s,]+')).map(double.parse);
      final valList = vals.toList();
      if (valList.length == 6) {
        matrix[0] = valList[0]; // a
        matrix[1] = valList[1]; // b
        matrix[4] = valList[2]; // c
        matrix[5] = valList[3]; // d
        matrix[12] = valList[4]; // e
        matrix[13] = valList[5]; // f
      }
    }

    return matrix;
  }
}
