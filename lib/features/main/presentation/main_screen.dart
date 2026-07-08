import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  static const _names = [
    _EnglishName('Olivia', 'Ol-iv-ee-ah', 'Olive tree', AppColors.pink),
    _EnglishName('Liam', 'Lee-am', 'Strong protector', AppColors.aqua),
    _EnglishName('Emma', 'Em-ah', 'Whole or universal', AppColors.yellow),
    _EnglishName('Noah', 'No-ah', 'Rest and comfort', AppColors.lavender),
    _EnglishName('Ava', 'Ay-vah', 'Life or birdlike', AppColors.lime),
    _EnglishName('Mia', 'Mee-ah', 'Mine or beloved', AppColors.pink),
    _EnglishName('Ethan', 'Ee-than', 'Firm and enduring', AppColors.aqua),
    _EnglishName('Sophia', 'So-fee-ah', 'Wisdom', AppColors.yellow),
    _EnglishName('Lucas', 'Loo-kas', 'Bringer of light', AppColors.lavender),
    _EnglishName('Amelia', 'Ah-mee-lee-ah', 'Hardworking', AppColors.lime),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const _MainHeader(),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        itemBuilder: (context, index) => _NameCard(name: _names[index]),
        separatorBuilder: (_, _) => const SizedBox(height: 14),
        itemCount: _names.length,
      ),
    );
  }
}

class _MainHeader extends StatelessWidget implements PreferredSizeWidget {
  const _MainHeader();

  @override
  Size get preferredSize => const Size.fromHeight(124);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
      decoration: const BoxDecoration(
        color: AppColors.lime,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(35)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
        child: Row(
          children: [
            Expanded(
              child: Text(
                'English Names',
                style: textTheme.headlineSmall?.copyWith(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.56),
                borderRadius: BorderRadius.circular(99),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.style_rounded, size: 18),
                  const SizedBox(width: 6),
                  Text(
                    '10 cards',
                    style: textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NameCard extends StatelessWidget {
  const _NameCard({required this.name});

  final _EnglishName name;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: name.color,
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: AppColors.charcoal, width: 1.1),
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
        decoration: BoxDecoration(
          color: AppColors.softSurface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: name.color,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.charcoal, width: 1.1),
              ),
              child: Center(
                child: Text(
                  name.name.characters.first,
                  style: textTheme.titleLarge?.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    name.pronunciation,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      name.meaning,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                color: AppColors.lime,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_rounded, size: 22),
            ),
          ],
        ),
      ),
    );
  }
}

class _EnglishName {
  const _EnglishName(this.name, this.pronunciation, this.meaning, this.color);

  final String name;
  final String pronunciation;
  final String meaning;
  final Color color;
}
