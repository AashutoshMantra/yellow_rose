import 'package:flutter/material.dart';
import 'package:yellow_rose/core/utils/size_config.dart';

class TwoColumnLayout extends StatelessWidget {
  final List<Widget> children;

  const TwoColumnLayout({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < children.length; index += 2)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: children[index]),
                SizedBox(width: 8.w),
                Expanded(
                  child: index + 1 < children.length
                      ? children[index + 1]
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
