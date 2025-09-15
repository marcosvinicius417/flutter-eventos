import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/themes/typography_theme.dart';

class MenuItensComponents extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final bool needRightArrow;

  const MenuItensComponents({
    super.key,
    required this.title,
    this.onTap,
    this.needRightArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(title, style: h5).tr(),
                  ),
                ),
              ],
            ),
          ),
        ),
        Divider(thickness: 1, color: Theme.of(context).dividerColor),
      ],
    );
  }
}
