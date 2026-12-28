import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:yellow_rose/core/theme/app_colors.dart';
import 'package:yellow_rose/core/theme/text_styles.dart';
import 'package:yellow_rose/core/utils/size_config.dart';

class CopyableId extends StatefulWidget {
  final String label;
  final String? value;

  /// Shows only the label; tapping still copies [value].
  final bool isValueHidden;

  /// Shows only the copy icon; [label] is then not displayed.
  final bool isIconOnly;
  final EdgeInsets padding;

  const CopyableId(
      {super.key,
      required this.label,
      required this.value,
      this.isValueHidden = false,
      this.isIconOnly = false,
      this.padding = EdgeInsets.zero});

  @override
  State<CopyableId> createState() => _CopyableIdState();
}

class _CopyableIdState extends State<CopyableId> {
  Timer? _resetTimer;
  bool _isCopied = false;

  void _copy(String id) {
    Clipboard.setData(ClipboardData(text: id));
    HapticFeedback.lightImpact();
    _resetTimer?.cancel();
    _resetTimer = Timer(const Duration(milliseconds: 1500),
        () => setState(() => _isCopied = false));
    setState(() => _isCopied = true);
  }

  @override
  void dispose() {
    _resetTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.value ?? '';

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: id.isEmpty ? null : () => _copy(id),
      child: Padding(
        padding: widget.padding,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!widget.isIconOnly)
              Text(
                widget.isValueHidden ? widget.label : '${widget.label}: ',
                style: TextStyles.bodySmallMediumStyle()
                    .copyWith(color: AppColors.primaryTextSwatch[600]),
              ),
            if (!widget.isValueHidden && !widget.isIconOnly)
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    id.isEmpty ? '-' : id,
                    style: TextStyles.bodySmallBoldStyle(),
                  ),
                ),
              ),
            if (id.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(left: widget.isIconOnly ? 0 : 6.w),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Icon(
                    _isCopied ? Icons.check_circle_rounded : Icons.copy,
                    key: ValueKey(_isCopied),
                    size: widget.isIconOnly ? 18.h : 14.h,
                    color: _isCopied
                        ? AppColors.primaryGreen
                        : AppColors.primaryTextSwatch[600],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
