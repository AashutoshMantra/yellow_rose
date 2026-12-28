import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yellow_rose/core/common_widgets/copyable_id.dart';
import 'package:yellow_rose/core/common_widgets/pill.dart';
import 'package:yellow_rose/core/utils/size_config.dart';
import 'package:yellow_rose/features/trip/presentation/cubit/trip_cubit.dart';

/// App bar button that copies the request ID of a booking made without a trip.
class RequestIdAction extends StatelessWidget {
  final String? requestId;

  const RequestIdAction({super.key, required this.requestId});

  @override
  Widget build(BuildContext context) {
    final isTripBooking = context.read<TripCubit>().selectedTrip != null;
    if (isTripBooking || (requestId ?? '').isEmpty) {
      return const SizedBox.shrink();
    }
    return Center(
      child: Padding(
        padding: EdgeInsets.only(right: 4.w),
        child: Tooltip(
          message: 'Copy Request ID',
          child: Pill(
            backgroundColor: Colors.white,
            child: CopyableId(
              label: 'Request ID',
              value: requestId,
              isIconOnly: true,
              padding: EdgeInsets.symmetric(vertical: 4.h),
            ),
          ),
        ),
      ),
    );
  }
}
