import 'package:flutter_test/flutter_test.dart';
import 'package:paintone/core/utils/svg_parser_service.dart';

void main() {
  late SvgParserService parser;

  setUp(() {
    parser = SvgParserService();
  });

  group('SvgParserService', () {
    test('parses viewBox dimensions', () {
      const svg =
          '<svg viewBox="0 0 300 200" xmlns="http://www.w3.org/2000/svg">'
          '<path id="p1" d="M10,10 L50,10 L50,50 L10,50 Z"/>'
          '</svg>';
      final result = parser.parse(svg);
      expect(result.viewBoxWidth, 300);
      expect(result.viewBoxHeight, 200);
    });

    test('parses path elements', () {
      const svg =
          '<svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">'
          '<path id="p1" d="M10,10 L50,10 L50,50 L10,50 Z"/>'
          '<path id="p2" d="M60,60 L90,60 L90,90 L60,90 Z"/>'
          '</svg>';
      final result = parser.parse(svg);
      expect(result.elements.length, 2);
      expect(result.elements[0].id, 'p1');
      expect(result.elements[1].id, 'p2');
    });

    test('injects auto-ID for paths without id', () {
      const svg =
          '<svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">'
          '<path d="M10,10 L50,10 L50,50 Z"/>'
          '</svg>';
      final result = parser.parse(svg);
      expect(result.elements.length, 1);
      expect(result.elements[0].id, startsWith('pt_auto_'));
    });

    test('converts rect elements', () {
      const svg =
          '<svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">'
          '<rect id="r1" x="10" y="10" width="30" height="30"/>'
          '</svg>';
      final result = parser.parse(svg);
      expect(result.elements.length, 1);
      expect(result.elements[0].id, 'r1');
    });

    test('converts circle elements', () {
      const svg =
          '<svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">'
          '<circle id="c1" cx="50" cy="50" r="20"/>'
          '</svg>';
      final result = parser.parse(svg);
      expect(result.elements.length, 1);
      expect(result.elements[0].id, 'c1');
    });

    test('converts ellipse elements', () {
      const svg =
          '<svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">'
          '<ellipse id="e1" cx="50" cy="50" rx="30" ry="15"/>'
          '</svg>';
      final result = parser.parse(svg);
      expect(result.elements.length, 1);
      expect(result.elements[0].id, 'e1');
    });

    test('handles empty SVG gracefully', () {
      const svg =
          '<svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">'
          '</svg>';
      final result = parser.parse(svg);
      expect(result.elements, isEmpty);
      expect(result.viewBoxWidth, 100);
      expect(result.viewBoxHeight, 100);
    });

    test('parses multiple shape types', () {
      const svg = '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">'
          '<rect id="r1" x="10" y="10" width="30" height="30"/>'
          '<circle id="c1" cx="80" cy="80" r="15"/>'
          '<path id="p1" d="M120,120 L160,120 L160,160 Z"/>'
          '</svg>';
      final result = parser.parse(svg);
      expect(result.elements.length, 3);
      expect(result.elements.map((e) => e.id).toList(), ['r1', 'c1', 'p1']);
    });

    test('falls back to width/height when no viewBox', () {
      const svg =
          '<svg width="400" height="300" xmlns="http://www.w3.org/2000/svg">'
          '<path id="p1" d="M10,10 L50,10 Z"/>'
          '</svg>';
      final result = parser.parse(svg);
      expect(result.viewBoxWidth, 400);
      expect(result.viewBoxHeight, 300);
    });
  });
}
