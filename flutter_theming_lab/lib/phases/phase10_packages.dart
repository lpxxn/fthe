import 'package:badges/badges.dart' as badges;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../widgets/lesson_intro_card.dart';

/// Phase 10 — 开源库与 [ThemeData] / [ColorScheme] 对齐。
///
/// 选型、动态色、选库准则见 [docs/LEARNING.md#phase10](../../docs/LEARNING.md#phase10)（含 10.1～10.8）。
///
/// 本页演示：svg、cached_network_image、gap、flutter_animate、slidable、badges、dropdown_button2；主题仍来自 AppThemes。
class Phase10PackagesScreen extends StatefulWidget {
  const Phase10PackagesScreen({super.key});

  @override
  State<Phase10PackagesScreen> createState() => _Phase10PackagesScreenState();
}

class _Phase10PackagesScreenState extends State<Phase10PackagesScreen> {
  final ValueNotifier<String?> _dropdown = ValueNotifier<String?>(null);
  final List<String> _items = <String>['Alpha', 'Beta', 'Gamma'];

  @override
  void dispose() {
    _dropdown.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('阶段十 · 开源库')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          LessonIntroCard(
            anchor: 'phase10',
            points: const <String>[
              '优先选能吃到 Theme 的包；颜色参数尽量传 colorScheme.*。',
              'flex_color_scheme / dynamic_color / google_fonts 已在 main 与 AppThemes 接好。',
              '大型 UI 套件先评估主题能力与授权；勿一次全量引入。',
            ],
            exercise: '亮暗切换阶段十整页，确认无「孤儿」硬编码主色（除文档反例外）。',
          ),
          const Gap(20),
          Text('FlexColorScheme', style: tt.titleMedium),
          const SizedBox(height: 8),
          Text(
            '本 App 的 theme/darkTheme 由 AppThemes 使用 FlexScheme.materialBaseline 构建；'
            '也可尝试 FlexThemeData.light(scheme: FlexScheme.blueM3) 等方案。',
            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          Text(
            'flutter_svg + ColorFilter.mode(primary)',
            style: tt.titleMedium,
          ),
          const Gap(8),
          SvgPicture.string(
            _starSvg,
            width: 48,
            height: 48,
            colorFilter: ColorFilter.mode(cs.primary, BlendMode.srcIn),
          ).animate().shake(duration: 1200.ms, hz: 2, curve: Curves.easeInOut),
          const Gap(24),
          Text('cached_network_image（圆角占位）', style: tt.titleMedium),
          const Gap(8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              imageUrl: 'https://picsum.photos/seed/flutter-theming/400/200',
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (BuildContext context, String url) => Container(
                color: cs.surfaceContainerHighest,
                alignment: Alignment.center,
                child: Icon(Icons.image_outlined, color: cs.onSurfaceVariant),
              ),
              errorWidget: (BuildContext context, String url, Object error) =>
                  Container(
                    color: cs.errorContainer,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.broken_image_outlined,
                      color: cs.onErrorContainer,
                    ),
                  ),
            ),
          ),
          const Gap(24),
          Text('Gap 间距', style: tt.titleMedium),
          const Gap(8),
          Row(
            children: <Widget>[
              Container(width: 40, height: 40, color: cs.primaryContainer),
              const Gap(12),
              Container(width: 40, height: 40, color: cs.secondaryContainer),
              const Gap(12),
              Container(width: 40, height: 40, color: cs.tertiaryContainer),
            ],
          ),
          const Gap(24),
          Text(
            'flutter_slidable（动作用 error / secondary）',
            style: tt.titleMedium,
          ),
          const Gap(8),
          Slidable(
            key: const ValueKey<String>('demo-slidable'),
            endActionPane: ActionPane(
              motion: const DrawerMotion(),
              children: <Widget>[
                SlidableAction(
                  onPressed: (_) {},
                  backgroundColor: cs.error,
                  foregroundColor: cs.onError,
                  icon: Icons.delete_outline,
                  label: '删除',
                ),
                SlidableAction(
                  onPressed: (_) {},
                  backgroundColor: cs.secondary,
                  foregroundColor: cs.onSecondary,
                  icon: Icons.archive_outlined,
                  label: '归档',
                ),
              ],
            ),
            child: ListTile(
              tileColor: cs.surfaceContainerHighest,
              title: const Text('向左滑查看操作'),
              subtitle: Text(
                '颜色来自 ColorScheme',
                style: TextStyle(color: cs.onSurfaceVariant),
              ),
            ),
          ),
          const Gap(24),
          Text('badges', style: tt.titleMedium),
          const Gap(8),
          badges.Badge(
            badgeStyle: badges.BadgeStyle(
              shape: badges.BadgeShape.square,
              badgeColor: cs.tertiary,
              borderRadius: BorderRadius.circular(8),
            ),
            badgeContent: Text(
              '3',
              style: tt.labelSmall?.copyWith(color: cs.onTertiary),
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.mail_outline, color: cs.primary),
            ),
          ),
          const Gap(24),
          Text('dropdown_button2', style: tt.titleMedium),
          const Gap(8),
          DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              valueListenable: _dropdown,
              hint: Text('选择一项', style: TextStyle(color: cs.onSurfaceVariant)),
              items: _items
                  .map(
                    (String e) => DropdownItem<String>(
                      value: e,
                      height: 44,
                      child: Text(e, style: tt.bodyMedium),
                    ),
                  )
                  .toList(),
              onChanged: (String? v) => _dropdown.value = v,
              buttonStyleData: ButtonStyleData(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: cs.outline),
                  color: cs.surfaceContainerHighest,
                ),
              ),
              dropdownStyleData: DropdownStyleData(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: cs.surface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

const String _starSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <path fill="currentColor" d="M12 2l3.09 6.26L22 9.27l-5 4.87L18.18 22 12 18.77 5.82 22 7 14.14 2 9.27l6.91-1.01L12 2z"/>
</svg>
''';
