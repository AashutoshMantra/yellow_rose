import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yellow_rose/features/bus/presentation/cubit/bus_book/bus_book_cubit.dart';
import 'package:yellow_rose/features/trip/presentation/widgets/request_id_action.dart';

class BusRequestIdAction extends StatelessWidget {
  const BusRequestIdAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BusBookCubit, BusBookState>(
      builder: (context, state) => RequestIdAction(
          requestId: state is BusBookLoaded ? state.busSearch.requestId : null),
    );
  }
}
