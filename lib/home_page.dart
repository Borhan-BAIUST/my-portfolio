import 'package:flutter/material.dart';

import 'data.dart';
import 'sections/contact.dart';
import 'sections/experience.dart';
import 'sections/intro.dart';
import 'sections/open_source.dart';
import 'sections/rail.dart';
import 'sections/toolkit.dart';
import 'sections/work_index.dart';
import 'theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const _railWidth = 320.0;

  final _scroll = ScrollController();
  final _keys = List.generate(navItems.length, (_) => GlobalKey());
  final _progress = ValueNotifier<double>(0);
  int _active = -1;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.dispose();
    _progress.dispose();
    super.dispose();
  }

  /// Highlights the section whose heading has passed the upper third, and
  /// feeds the reading-progress line.
  void _onScroll() {
    final pos = _scroll.position;
    _progress.value = pos.maxScrollExtent <= 0
        ? 0
        : (pos.pixels / pos.maxScrollExtent).clamp(0.0, 1.0);

    var active = -1;
    for (var i = 0; i < _keys.length; i++) {
      final box = _keys[i].currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      if (box.localToGlobal(Offset.zero).dy <= 220) active = i;
    }
    if (pos.pixels >= pos.maxScrollExtent - 4) active = _keys.length - 1;
    if (active != _active) setState(() => _active = active);
  }

  void _goTo(int i) {
    final ctx = _keys[i].currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  void _backToTop() => _scroll.animateTo(
        0,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    final compact = isCompact(context);
    final pad = wide ? 64.0 : (compact ? 20.0 : 40.0);
    final gap = SizedBox(height: wide ? 136 : 96);

    final sections = <Widget>[
      const WorkIndex(),
      const ExperienceSection(),
      const EducationSection(),
      const ToolkitSection(),
      const OpenSourceSection(),
      ContactSection(onBackToTop: _backToTop),
    ];

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Intro(onSeeWork: () => _goTo(0)),
        for (var i = 0; i < sections.length; i++) ...[
          gap,
          KeyedSubtree(key: _keys[i], child: sections[i]),
        ],
      ],
    );

    final page = SingleChildScrollView(
      controller: _scroll,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!wide) CompactHeader(pad: pad),
          Padding(
            padding: EdgeInsets.fromLTRB(pad, wide ? 72 : 40, pad, 40),
            child: Align(
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 960),
                child: content,
              ),
            ),
          ),
        ],
      ),
    );

    final progress = ValueListenableBuilder<double>(
      valueListenable: _progress,
      builder: (context, p, _) => Align(
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: p,
          child: Container(height: 2, color: Palette.signal),
        ),
      ),
    );

    return Scaffold(
      body: SelectionArea(
        child: Stack(
          children: [
            if (wide)
              Row(
                children: [
                  SizedBox(
                    width: _railWidth,
                    child: Rail(active: _active, onNavigate: _goTo),
                  ),
                  Expanded(child: page),
                ],
              )
            else
              page,
            Positioned(
              top: 0,
              left: wide ? _railWidth : 0,
              right: 0,
              height: 2,
              child: progress,
            ),
          ],
        ),
      ),
    );
  }
}
