import 'package:flutter/rendering.dart';

class TextPainterPool {
  static final TextPainterPool _instance = TextPainterPool._internal();
  factory TextPainterPool() => _instance;
  TextPainterPool._internal();

  final List<TextPainter> _pool = [];
  static const int _maxPoolSize = 100;

  TextPainter acquire({
    TextAlign textAlign = TextAlign.left,
    TextDirection textDirection = TextDirection.ltr,
  }) {
    if (_pool.isNotEmpty) {
      final painter = _pool.removeLast();
      painter.textAlign = textAlign;
      painter.textDirection = textDirection;
      return painter;
    }
    return TextPainter(
      textAlign: textAlign,
      textDirection: textDirection,
    );
  }

  void release(TextPainter painter) {
    if (_pool.length < _maxPoolSize) {
      painter.text = null;
      painter.maxLines = null;
      painter.ellipsis = null;
      painter.locale = null;
      painter.textScaler = TextScaler.noScaling;
      _pool.add(painter);
    } else {
      painter.dispose();
    }
  }

  void clear() {
    for (final painter in _pool) {
      painter.dispose();
    }
    _pool.clear();
  }
}
