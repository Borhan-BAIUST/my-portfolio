import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme.dart';

Future<void> openLink(String url) async {
  final sameTab = url.startsWith('mailto:') || url.startsWith('tel:');
  await launchUrl(Uri.parse(url),
      webOnlyWindowName: sameTab ? '_self' : '_blank');
}

/// Text link. A persimmon underline draws in from the left on hover and the
/// arrow nudges toward where the link goes.
class HoverLink extends StatefulWidget {
  const HoverLink(this.label, this.url,
      {super.key,
      this.style,
      this.arrow = true,
      this.onDark = false,
      this.onTap});

  final String label;
  final String url;
  final TextStyle? style;
  final bool arrow;
  final bool onDark;
  final VoidCallback? onTap;

  @override
  State<HoverLink> createState() => _HoverLinkState();
}

class _HoverLinkState extends State<HoverLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final rest = widget.onDark ? Palette.onForest : Palette.ink;
    final lit = widget.onDark ? Palette.signal : Palette.signalInk;
    final base = (widget.style ?? Txt.body(size: 14.5)).copyWith(color: rest);
    final style = base.copyWith(color: _hover ? lit : rest);
    const d = Duration(milliseconds: 260);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap ?? () => openLink(widget.url),
        // The label sizes the stack; both underlines are positioned to it.
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: AnimatedDefaultTextStyle(
                      duration: d,
                      style: style,
                      child: Text(widget.label),
                    ),
                  ),
                  if (widget.arrow)
                    AnimatedSlide(
                      duration: d,
                      curve: Curves.easeOutCubic,
                      offset: _hover ? const Offset(0.18, -0.12) : Offset.zero,
                      child: AnimatedDefaultTextStyle(
                        duration: d,
                        style: style,
                        child: const Text(' ↗'),
                      ),
                    ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 1,
              child: ColoredBox(
                color: widget.onDark ? Palette.forestRule : Palette.rule,
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 1,
              child: AnimatedFractionallySizedBox(
                duration: d,
                curve: Curves.easeOutCubic,
                widthFactor: _hover ? 1 : 0,
                heightFactor: 1,
                alignment: Alignment.centerLeft,
                child: ColoredBox(color: lit),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The house mark: a hairline with a short, heavier persimmon tick at its start.
class TickRule extends StatelessWidget {
  const TickRule(
      {super.key,
      this.color = Palette.ink,
      this.tick = 40,
      this.tickColor = Palette.signal});

  final Color color;
  final double tick;
  final Color tickColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 3,
      child: Stack(
        children: [
          Positioned(
              left: 0,
              right: 0,
              top: 1,
              height: 1,
              child: ColoredBox(color: color)),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 320),
              curve: Curves.easeOutCubic,
              width: tick,
              color: tickColor,
            ),
          ),
        ],
      ),
    );
  }
}

/// Ruled section heading: number, title, optional note on the right.
class SectionHead extends StatelessWidget {
  const SectionHead(
      {super.key, required this.no, required this.title, this.note});

  final String no;
  final String title;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final compact = isCompact(context);
    return Padding(
      padding: EdgeInsets.only(bottom: compact ? 28 : 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TickRule(),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              SizedBox(
                width: compact ? 40 : 56,
                child: Text('§$no',
                    style: Txt.mono(size: 12, color: Palette.signalInk)),
              ),
              Expanded(
                child: Text(title, style: Txt.display(compact ? 32 : 44)),
              ),
              if (note != null && !compact)
                Text(note!.toUpperCase(), style: Txt.mono()),
            ],
          ),
          if (note != null && compact)
            Padding(
              padding: const EdgeInsets.only(left: 40, top: 6),
              child: Text(note!.toUpperCase(), style: Txt.mono()),
            ),
        ],
      ),
    );
  }
}

class Bullet extends StatelessWidget {
  const Bullet(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 11, right: 14),
            child: Container(width: 8, height: 1, color: Palette.signal),
          ),
          Expanded(
            child:
                Text(text, style: Txt.body(size: 14.5, color: Palette.inkSoft)),
          ),
        ],
      ),
    );
  }
}

/// Local time in Cumilla (GMT+6), refreshed while the page is open.
class LocalClock extends StatefulWidget {
  const LocalClock({super.key, this.color = Palette.muted});

  final Color color;

  @override
  State<LocalClock> createState() => _LocalClockState();
}

class _LocalClockState extends State<LocalClock> {
  late String _now = _format();
  Timer? _timer;

  static String _format() {
    final t = DateTime.now().toUtc().add(const Duration(hours: 6));
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 20), (_) {
      final next = _format();
      if (next != _now) setState(() => _now = next);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text('CUMILLA, BD — $_now GMT+6',
        style: Txt.mono(color: widget.color));
  }
}

/// A status dot with a slow outward ring, used for "available" and "now".
class PulseDot extends StatefulWidget {
  const PulseDot({super.key, this.color = Palette.live, this.size = 7});

  final Color color;
  final double size;

  @override
  State<PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<PulseDot>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 2200));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (reduceMotion(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dot = Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
    );
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AnimatedBuilder(
            animation: _c,
            builder: (context, child) {
              final t = Curves.easeOut.transform(_c.value);
              return Opacity(
                opacity: (1 - t) * 0.55,
                child: Transform.scale(scale: 1 + t * 2.2, child: child),
              );
            },
            child: dot,
          ),
          dot,
        ],
      ),
    );
  }
}

/// One-time rise-and-fade used only in the opening block, so the first
/// screen settles in a deliberate order. Skipped under reduced motion.
class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.child, this.delay = 0});

  final Widget child;
  final int delay;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 760));
  late final _t = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (reduceMotion(context)) {
      _c.value = 1;
    } else {
      Future.delayed(Duration(milliseconds: widget.delay), () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      builder: (context, child) => Opacity(
        opacity: _t.value,
        child: Transform.translate(
          offset: Offset(0, (1 - _t.value) * 16),
          child: child,
        ),
      ),
      child: widget.child,
    );
  }
}

class StatusTag extends StatelessWidget {
  const StatusTag(this.status, {super.key});

  final String status;

  @override
  Widget build(BuildContext context) {
    final Color dot = switch (status) {
      'Live' => Palette.live,
      'Web' => Palette.signal,
      _ => Palette.muted,
    };
    final hollow = status != 'Live' && status != 'Web';
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: hollow ? null : dot,
            border: hollow ? Border.all(color: dot) : null,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(status.toUpperCase(),
              overflow: TextOverflow.ellipsis,
              style: Txt.mono(color: Palette.ink)),
        ),
      ],
    );
  }
}

class StackTag extends StatelessWidget {
  const StackTag(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: Palette.paper,
        border: Border.all(color: Palette.rule),
      ),
      child: Text(label, style: Txt.mono(size: 11, color: Palette.ink)),
    );
  }
}

/// Square, solid button: ink at rest, persimmon on hover.
class InkButton extends StatefulWidget {
  const InkButton(this.label, {super.key, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<InkButton> createState() => _InkButtonState();
}

class _InkButtonState extends State<InkButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          color: _hover ? Palette.signal : Palette.ink,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.label.toUpperCase(),
                  style: Txt.mono(size: 12, color: Palette.onForest)),
              AnimatedPadding(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                padding: EdgeInsets.only(left: _hover ? 16 : 10),
                child: Text('↓',
                    style: Txt.mono(size: 12, color: Palette.onForest)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
