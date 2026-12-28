part of 'hotel_search_listing_cubit.dart';

sealed class HotelSearchListingState extends Equatable {
  final HotelSearch? hotelSearch;
  const HotelSearchListingState({
    this.hotelSearch,
  });

  @override
  List<Object?> get props => [];
}

final class HotelSearchListingInitial extends HotelSearchListingState {
  const HotelSearchListingInitial({required super.hotelSearch});
}

final class HotelSearchListingLoading extends HotelSearchListingState {
  const HotelSearchListingLoading({required super.hotelSearch});
}

final class HotelSearchListingLoaded extends HotelSearchListingState {
  final HotelResponseList hotelSearchResponse;
  final String hotelName;
  const HotelSearchListingLoaded({
    required super.hotelSearch,
    required this.hotelSearchResponse,
    this.hotelName = '',
  });

  List<HotelSearchResponse> get filteredHotels {
    final query = hotelName.trim().toLowerCase();
    return hotelSearchResponse.hotels
        .where((hotel) => (hotel.name ?? '').toLowerCase().contains(query))
        .toList();
  }

  HotelSearchListingLoaded copyWith({
    HotelResponseList? hotelSearchResponse,
    HotelSearch? hotelSearch,
    String? hotelName,
  }) {
    return HotelSearchListingLoaded(
      hotelSearch: hotelSearch ?? this.hotelSearch,
      hotelSearchResponse: hotelSearchResponse ?? this.hotelSearchResponse,
      hotelName: hotelName ?? this.hotelName,
    );
  }

  @override
  List<Object?> get props => [hotelSearchResponse, hotelSearch, hotelName];
}

final class HotelSearchListinError extends HotelSearchListingState {
  final String errorMessage;
  const HotelSearchListinError(this.errorMessage, {required super.hotelSearch});
  @override
  List<Object> get props => [errorMessage];
}
