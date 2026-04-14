import 'package:flutter/material.dart';

/// Collapsible on-screen hints; full write-up in [docs/LEARNING.md](../../docs/LEARNING.md).
class LessonIntroCard extends StatelessWidget {
  const LessonIntroCard({
    super.key,
    required this.anchor,
    required this.points,
    required this.exercise,
  });

  /// Anchor id, e.g. `phase01` → `docs/LEARNING.md#phase01`.
  final String anchor;
  final List<String> points;
  final String exercise;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;
    return Card(
      margin: EdgeInsets.zero,
      child: ExpansionTile(
        title: const Text('本节导读'),
        subtitle: Text(
          '详解：docs/LEARNING.md#$anchor',
          style: tt.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (final String p in points) ...<Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('• ', style: tt.bodyMedium),
                      Expanded(child: Text(p, style: tt.bodyMedium)),
                    ],
                  ),
                  const SizedBox(height: 6),
                ],
                Text('练习：$exercise', style: tt.titleSmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
