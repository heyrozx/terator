import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';

/// Pen widths offered under the signature card (label, width).
const List<(String, double)> kSignaturePenWidths = [
  ('Tipis', 3),
  ('Sedang', 5),
  ('Tebal', 8),
];

/// Strokes of a [SignaturePad]. The pen width applies to the whole
/// signature, so changing it redraws the strokes already made.
class SignaturePadController extends ChangeNotifier {
  SignaturePadController({double penWidth = 5}) : _penWidth = penWidth;

  final List<List<Offset>> _strokes = [];
  double _penWidth;
  Size _canvasSize = Size.zero;

  double get penWidth => _penWidth;
  bool get isEmpty => _strokes.isEmpty;

  set penWidth(double value) {
    if (value == _penWidth) return;
    _penWidth = value;
    notifyListeners();
  }

  void clear() {
    _strokes.clear();
    notifyListeners();
  }

  void _start(Offset point) {
    _strokes.add([point]);
    notifyListeners();
  }

  void _extend(Offset point) {
    if (_strokes.isEmpty) return;
    _strokes.last.add(point);
    notifyListeners();
  }

  void _paint(Canvas canvas) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = _penWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    for (final stroke in _strokes) {
      if (stroke.length == 1) {
        // A tap leaves a dot.
        canvas.drawCircle(
            stroke.first, _penWidth / 2, paint..style = PaintingStyle.fill);
        paint.style = PaintingStyle.stroke;
        continue;
      }
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (final point in stroke.skip(1)) {
        path.lineTo(point.dx, point.dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  /// PNG of the strokes on a transparent canvas the size of the pad, or null
  /// when nothing was drawn.
  Future<Uint8List?> exportPng() async {
    if (isEmpty || _canvasSize.isEmpty) return null;
    final recorder = ui.PictureRecorder();
    _paint(Canvas(recorder, Offset.zero & _canvasSize));
    final image = await recorder
        .endRecording()
        .toImage(_canvasSize.width.round(), _canvasSize.height.round());
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    return bytes?.buffer.asUint8List();
  }
}

/// Full-width signing card with a signing line, the saved signature behind
/// the pad (if any), a pen width picker and a clear button.
class SignaturePad extends StatelessWidget {
  final SignaturePadController controller;

  /// Base64 PNG of the signature saved earlier, shown until it is cleared.
  final String? savedSignature;
  final VoidCallback? onClear;

  const SignaturePad({
    super.key,
    required this.controller,
    this.savedSignature,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          height: 240,
          decoration: AppTheme.cardDecoration(),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(kRadiusLg),
            child: Stack(
              children: [
                const Positioned(
                  left: 28,
                  right: 28,
                  bottom: 56,
                  child: Divider(height: 1, thickness: 1, color: kBorder),
                ),
                if (savedSignature != null)
                  Positioned.fill(
                    child: Image.memory(
                      const Base64Decoder().convert(savedSignature!),
                      fit: BoxFit.contain,
                    ),
                  ),
                Positioned.fill(child: _Canvas(controller: controller)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Ketebalan garis', style: kSectionTitle),
        const SizedBox(height: 8),
        ListenableBuilder(
          listenable: controller,
          builder: (context, _) => SizedBox(
            width: double.infinity,
            child: SegmentedButton<double>(
              showSelectedIcon: false,
              segments: [
                for (final (label, width) in kSignaturePenWidths)
                  ButtonSegment(
                    value: width,
                    label: Text(label),
                    icon: Container(
                      width: 18,
                      height: width.clamp(2, 6),
                      decoration: BoxDecoration(
                        color: kInk,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
              ],
              selected: {controller.penWidth},
              onSelectionChanged: (selection) =>
                  controller.penWidth = selection.first,
              style: SegmentedButton.styleFrom(
                backgroundColor: kCardWhite,
                selectedBackgroundColor: kPrimary.withValues(alpha: 0.12),
                selectedForegroundColor: kPrimary,
                foregroundColor: kInk,
                side: const BorderSide(color: kBorder),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: kError),
            icon: const Icon(LucideIcons.eraser, size: 18),
            label: const Text('Hapus tanda tangan'),
            onPressed: () {
              controller.clear();
              onClear?.call();
            },
          ),
        ),
      ],
    );
  }
}

class _Canvas extends StatelessWidget {
  final SignaturePadController controller;
  const _Canvas({required this.controller});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      controller._canvasSize = constraints.biggest;
      // Wins the gesture arena at once so the tab view never swipes while
      // signing.
      return RawGestureDetector(
        gestures: {
          _EagerPanRecognizer:
              GestureRecognizerFactoryWithHandlers<_EagerPanRecognizer>(
            _EagerPanRecognizer.new,
            (r) => r
              ..dragStartBehavior = DragStartBehavior.down
              ..onStart = ((d) => controller._start(d.localPosition))
              ..onUpdate = ((d) => controller._extend(d.localPosition)),
          ),
        },
        child: RepaintBoundary(
          child: CustomPaint(
            painter: _SignaturePainter(controller),
            size: Size.infinite,
          ),
        ),
      );
    });
  }
}

class _SignaturePainter extends CustomPainter {
  final SignaturePadController controller;
  _SignaturePainter(this.controller) : super(repaint: controller);

  @override
  void paint(Canvas canvas, Size size) => controller._paint(canvas);

  @override
  bool shouldRepaint(_SignaturePainter oldDelegate) => false;
}

class _EagerPanRecognizer extends PanGestureRecognizer {
  _EagerPanRecognizer() : super(supportedDevices: null);

  @override
  void addAllowedPointer(PointerDownEvent event) {
    super.addAllowedPointer(event);
    resolve(GestureDisposition.accepted);
  }
}
