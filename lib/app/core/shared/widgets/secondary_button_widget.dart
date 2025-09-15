import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../themes/typography_theme.dart';

class SecondaryButtonWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final bool disabled;
  final bool loading;
  final double? verticalMargin;
  final double? horizontalMargin;

  const SecondaryButtonWidget({
    super.key,
    required this.title,
    required this.onTap,
    this.verticalMargin,
    this.horizontalMargin,
    this.disabled = false,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = disabled
        ? Theme.of(context).disabledColor
        : Theme.of(context).primaryColor;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: horizontalMargin ?? 20,
        vertical: verticalMargin ?? 20,
      ),
      height: 50,
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: loading || disabled ? null : onTap,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borderColor, width: 2),
                  color: Colors.transparent,
                ),
                child: Visibility(
                  visible: loading,
                  replacement: Text(
                    title,
                    style: h5.copyWith(
                      color: borderColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ).tr(),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: borderColor,
                      strokeWidth: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
