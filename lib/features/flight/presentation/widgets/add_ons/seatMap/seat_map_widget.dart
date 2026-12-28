import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:yellow_rose/core/theme/app_colors.dart';
import 'package:yellow_rose/core/theme/text_styles.dart';
import 'package:yellow_rose/core/utils/size_config.dart';
import 'package:yellow_rose/features/flight/data/models/seat_map/air_seat.dart';
import 'package:yellow_rose/features/flight/data/models/seat_map/seat_occupancy.dart';
import 'package:yellow_rose/features/flight/data/models/seat_map/seat_row.dart';
import 'package:yellow_rose/features/flight/domain/entities/seat_map/selected_seat.dart';

class SeatMapWidget extends StatefulWidget {
  final List<SeatRow> seatRows;
  final List<SelectedSeat> selectedSeat;
  final Function(SelectedSeat) onSeatSelect;

  const SeatMapWidget(
      {super.key,
      required this.seatRows,
      required this.selectedSeat,
      required this.onSeatSelect});

  @override
  State<SeatMapWidget> createState() => _SeatMapWidgetState();
}

class _SeatMapWidgetState extends State<SeatMapWidget> {
  List<List<dynamic>> getGridLayoutUi() {
    final seats = widget.seatRows.expand((row) => row.airSeats);
    final columns = seats.map((seat) => seat.column).toSet().toList()..sort();
    final aisleColumns = seats
        .where((seat) =>
            seat.seatCharacteristics
                ?.contains(SeatCharacteristics.AISLE_SEAT) ==
            true)
        .map((seat) => seat.column)
        .toSet();

    final header = <String?>[""];
    for (var i = 0; i < columns.length; i++) {
      header.add(columns[i]);
      final isBeforeAisle = i + 1 < columns.length &&
          aisleColumns.contains(columns[i]) &&
          aisleColumns.contains(columns[i + 1]);
      if (isBeforeAisle) {
        header.add(null);
      }
    }

    return [
      header,
      for (final row in widget.seatRows)
        [
          row.row,
          for (final column in header.skip(1))
            column == null ? null : _seatAt(row, column),
        ],
    ];
  }

  SelectedSeat _seatAt(SeatRow row, String column) {
    final seat = row.airSeats.firstWhere((seat) => seat.column == column,
        orElse: () =>
            AirSeat(column: column, seatOccupancy: SeatOccupancy.Blocked));
    return SelectedSeat(row: row.row, seat: seat);
  }

  late List<List<dynamic>> seatLayout;
  @override
  void initState() {
    super.initState();
    seatLayout = getGridLayoutUi();
  }

  bool isSeatSelected(String row, AirSeat seat) {
    return widget.selectedSeat.firstWhereOrNull((selectedSeat) =>
            selectedSeat.row == row &&
            seat.column == selectedSeat.seat.column) !=
        null;
  }

  Color getSeatColor(String row, AirSeat seat) {
    if (seat.isRestricted) {
      return AppColors.primaryTextSwatch[300]!;
    }
    if (isSeatSelected(row, seat)) {
      return AppColors.primary;
    }

    if (seat.seatCharacteristics
            ?.contains(SeatCharacteristics.CHARGEABLE_SEAT) ==
        true) {
      return AppColors.primarySuccessSwatch[400]!;
    }
    return AppColors.primaryGreen;
  }

  @override
  Widget build(BuildContext context) {
    var columnCount = seatLayout[0].length;

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: seatLayout[0].length,
        childAspectRatio: 1, //
      ),
      itemCount: seatLayout.length * columnCount,
      itemBuilder: (context, index) {
        int row = index ~/ columnCount;
        int col = index % columnCount;

        dynamic seat = seatLayout[row][col];

        if (seat == null) {
          return Container();
        }
        if (col == 0 || row == 0) {
          return Container(
            margin: const EdgeInsets.all(2),
            child: Center(
              child: Text(
                (seat as String),
                style: TextStyles.bodyMediumMediumStyle().copyWith(
                  color: AppColors.primaryTextSwatch[500],
                ),
              ),
            ),
          ); // Aisle space
        }

        return Tooltip(
          message:
              "₹ ${(seat as SelectedSeat).seat.totalCost.toStringAsFixed(1)}",
          triggerMode: TooltipTriggerMode.tap,
          verticalOffset: -57.h,
          onTriggered: () {
            if (!(seat).isRestricted) {
              widget.onSeatSelect(seat);
            }
          },
          textStyle: const TextStyle(color: Colors.white),
          child: Container(
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: getSeatColor(seat.row, seat.seat),
              borderRadius: BorderRadius.circular(5),
            ),
            alignment: Alignment.center,
            child: isSeatSelected(seat.row, seat.seat)
                ? const Icon(
                    Icons.check,
                    color: Colors.white,
                  )
                : null,
          ),
        );
      },
    );
  }
}
