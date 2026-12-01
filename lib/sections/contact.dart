import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.onBackToTop});

  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    final compact = isCompact(context);
    final small = Txt.body(size: 14.5);
    final head = compact ? 32.0 : 48.0;

    final panel = Container(
      width: double.infinity,
      color: Palette.forest,
      padding: EdgeInsets.fromLTRB(compact ? 24 : 48, compact ? 32 : 48,
          compact ? 24 : 48, compact ? 30 : 44),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TickRule(color: Palette.forestRule, tick: 40),
          const SizedBox(height: 26),
          Text.rich(
            TextSpan(
              style: Txt.display(head, color: Palette.onForest),
              children: [
                const TextSpan(
                    text: 'Hiring a Flutter developer, or need an app '),
                TextSpan(
                  text: 'shipped?',
                  style: Txt.display(head, color: Palette.signal, italic: true),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text('Email is the fastest way to reach me.',
              style: Txt.body(size: 16, color: Palette.onForestMuted)),
          const SizedBox(height: 34),
          Text('WRITE TO', style: Txt.mono(color: Palette.brass)),
          const SizedBox(height: 8),
          HoverLink(email, 'mailto:$email',
              style: Txt.display(compact ? 21 : 34),
              arrow: false,
              onDark: true),
          const SizedBox(height: 34),
          Container(height: 1, color: Palette.forestRule),
          const SizedBox(height: 20),
          Wrap(
            spacing: 26,
            runSpacing: 14,
            children: [
              HoverLink(phoneLabel, phoneUrl,
                  style: small, arrow: false, onDark: true),
              HoverLink('GitHub', githubUrl, style: small, onDark: true),
              HoverLink('LinkedIn', linkedinUrl, style: small, onDark: true),
              HoverLink('pub.dev', pubDevUrl, style: small, onDark: true),
              HoverLink('Download CV', cvUrl, style: small, onDark: true),
            ],
          ),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHead(no: '06', title: 'Contact'),
        panel,
        const SizedBox(height: 72),
        Container(height: 1, color: Palette.rule),
        const SizedBox(height: 16),
        Wrap(
          spacing: 28,
          runSpacing: 8,
          children: [
            Text('© 2026 MD BORHAN UDDIN', style: Txt.mono()),
            Text('BUILT WITH FLUTTER WEB', style: Txt.mono()),
            Text('SET IN FRAUNCES, INTER TIGHT & JETBRAINS MONO',
                style: Txt.mono()),
            HoverLink('Back to top ↑', '',
                style: Txt.mono(), arrow: false, onTap: onBackToTop),
          ],
        ),
      ],
    );
  }
}
