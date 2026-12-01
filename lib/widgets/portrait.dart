import 'package:flutter/material.dart';

import '../theme.dart';

/// The portrait, set like a figure in a printed page.
///
/// The photo keeps its natural colour. A multiply blend with the paper tone
/// turns the white studio background into the page colour (other colours are
/// barely affected), so only crop marks frame it. On first load a forest panel
/// wipes upward to uncover it.
class Portrait extends StatefulWidget {
  const Portrait({super.key, this.caption = true});

  final bool caption;

  static const asset = 'assets/borhan.jpg';

  @override
  State<Portrait> createState() => _PortraitState();
}

class _PortraitState extends State<Portrait>
    with SingleTickerProviderStateMixin {
  late final _wipe = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1100));
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage(Portrait.asset), context);
    if (_started) return;
    _started = true;
    if (reduceMotion(context)) {
      _wipe.value = 1;
    } else {
      Future.delayed(const Duration(milliseconds: 250), () {
        if (mounted) _wipe.forward();
      });
    }
  }

  @override
  void dispose() {
    _wipe.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const image = Image(
      image: AssetImage(Portrait.asset),
      fit: BoxFit.cover,
      alignment: Alignment(0, -0.2),
      filterQuality: FilterQuality.medium,
      semanticLabel: 'Portrait of Md Borhan Uddin',
    );

    final photo = AspectRatio(
      aspectRatio: 4 / 5,
      child: ClipRect(
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColorFiltered(
              colorFilter: ColorFilter.mode(Palette.paper, BlendMode.multiply),
              child: image,
            ),
            // Opening wipe: a forest panel that retracts upward.
            AnimatedBuilder(
              animation: _wipe,
              builder: (context, _) {
                final t = Curves.easeInOutCubic.transform(_wipe.value);
                if (t >= 1) return const SizedBox.shrink();
                return Align(
                  alignment: Alignment.topCenter,
                  child: FractionallySizedBox(
                    heightFactor: 1 - t,
                    widthFactor: 1,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Palette.forest,
                        border: Border(
                          bottom: BorderSide(color: Palette.signal, width: 3),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(
          foregroundPainter: _CropMarks(),
          child: Padding(padding: const EdgeInsets.all(12), child: photo),
        ),
        if (widget.caption) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Text('FIG. 01',
                    style: Txt.mono(size: 11, color: Palette.signalInk)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text('PORTRAIT',
                      overflow: TextOverflow.ellipsis,
                      style: Txt.mono(size: 11)),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Printer's crop marks at the four corners of the padded frame.
class _CropMarks extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const inset = 12.0; // matches the photo padding
    const len = 9.0;
    final p = Paint()
      ..color = Palette.ink
      ..strokeWidth = 1;

    void corner(Offset o, double dx, double dy) {
      // Horizontal and vertical ticks that stop short of the photo edge.
      canvas.drawLine(
          o.translate(-dx * (len + 3), 0), o.translate(-dx * 3, 0), p);
      canvas.drawLine(
          o.translate(0, -dy * (len + 3)), o.translate(0, -dy * 3), p);
    }

    final l = inset, t = inset, r = size.width - inset, b = size.height - inset;
    corner(Offset(l, t), 1, 1);
    corner(Offset(r, t), -1, 1);
    corner(Offset(l, b), 1, -1);
    corner(Offset(r, b), -1, -1);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
