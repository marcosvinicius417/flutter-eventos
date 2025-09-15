import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../themes/typography_theme.dart';
import 'app_icons_widget.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final VoidCallback? leadingOnTap;
  final VoidCallback? trailingOnTap;
  final double? iconSize;

  const AppBarWidget({
    super.key,
    this.iconSize,
    this.leadingOnTap,
    this.trailingOnTap,
    this.title = '',
    this.leadingIcon,
    this.trailingIcon,
  });

  void onLeadingTap() {
    if (leadingOnTap == null) {
      Modular.to.pop();
      return;
    }
    leadingOnTap!();
  }

  void onTrailingTap() {
    if (trailingOnTap == null) {
      Modular.to.pop();
      return;
    }

    trailingOnTap!();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surface,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Visibility(
            visible: leadingIcon != null,
            replacement: const SizedBox(width: 25),
            child: InkWell(
              onTap: onLeadingTap,
              child: leadingIcon != null
                  ? AppIconWidget(
                      leadingIcon!,
                      color: Theme.of(context).colorScheme.primary,
                      size: iconSize ?? 25,
                    )
                  : const SizedBox(),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                title,
                style: h2.copyWith(fontWeight: FontWeight.w700, height: 1),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ).tr(),
            ),
          ),
          Visibility(
            visible: trailingIcon != null,
            replacement: const SizedBox(width: 25),
            child: InkWell(
              onTap: onTrailingTap,
              child: trailingIcon != null
                  ? AppIconWidget(
                      trailingIcon!,
                      color: Theme.of(context).colorScheme.primary,
                      size: iconSize ?? 25,
                    )
                  : const SizedBox(),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize {
    return const Size.fromHeight(kToolbarHeight);
  }
}
