import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final compact = isCompact(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHead(
            no: '02', title: 'Experience', note: 'Sep 2022 — present'),
        for (final r in roles) RoleRow(role: r, compact: compact),
      ],
    );
  }
}

class RoleRow extends StatefulWidget {
  const RoleRow({super.key, required this.role, required this.compact});

  final Role role;
  final bool compact;

  @override
  State<RoleRow> createState() => _RoleRowState();
}

class _RoleRowState extends State<RoleRow> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final role = widget.role;
    final current = role.period.toLowerCase().contains('present');

    final period = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (current) ...[
          const PulseDot(color: Palette.live, size: 6),
          const SizedBox(width: 10),
        ],
        Flexible(
          child: Text(role.period.toUpperCase(),
              style: Txt.mono(color: current ? Palette.ink : Palette.muted)),
        ),
      ],
    );

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 240),
          style: Txt.display(widget.compact ? 23 : 26,
              color: _hover ? Palette.signalInk : Palette.ink),
          child: Text(role.title),
        ),
        const SizedBox(height: 4),
        Text(role.org, style: Txt.body(size: 14.5, color: Palette.muted)),
        if (role.points.isNotEmpty) const SizedBox(height: 16),
        for (final pt in role.points) Bullet(pt),
      ],
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 28),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Palette.rule)),
        ),
        child: widget.compact
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [period, const SizedBox(height: 10), body],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 210,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 9),
                      child: period,
                    ),
                  ),
                  Expanded(child: body),
                ],
              ),
      ),
    );
  }
}

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final compact = isCompact(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHead(no: '03', title: 'Education'),
        for (final e in education) RoleRow(role: e, compact: compact),
      ],
    );
  }
}
