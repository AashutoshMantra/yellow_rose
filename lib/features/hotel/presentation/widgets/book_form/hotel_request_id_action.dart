import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yellow_rose/features/hotel/presentation/cubit/hotel_book_cubit/hotel_book_cubit.dart';
import 'package:yellow_rose/features/trip/presentation/widgets/request_id_action.dart';

class HotelRequestIdAction extends StatelessWidget {
  const HotelRequestIdAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HotelBookCubit, HotelBookState>(
      builder: (context, state) => RequestIdAction(
          requestId: state is HotelBookLoaded ? state.requestUuid : null),
    );
  }
}
