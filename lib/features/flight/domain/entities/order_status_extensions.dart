import 'package:yellow_rose/features/flight/data/models/booking/order_status/order_status.dart';

extension OrderStatusExtension on OrderStatus {
  String? get nonTripRequestUuid => (tripId ?? '').isEmpty ? requestUuid : null;
}
