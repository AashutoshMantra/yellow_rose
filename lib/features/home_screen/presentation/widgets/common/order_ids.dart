import 'package:flutter/material.dart';
import 'package:yellow_rose/core/common_widgets/copyable_id.dart';
import 'package:yellow_rose/core/utils/size_config.dart';

class OrderIds extends StatelessWidget {
  final String? cartId;
  final String? requestId;

  const OrderIds({super.key, required this.cartId, required this.requestId});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CopyableId(label: 'Cart ID', value: cartId),
        if ((requestId ?? '').isNotEmpty) ...[
          SizedBox(height: 4.h),
          CopyableId(
              label: 'Request ID', value: requestId, isValueHidden: true),
        ],
      ],
    );
  }
}
