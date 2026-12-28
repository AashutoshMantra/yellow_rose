enum SeatOccupancy {
  Occupied,
  Available,
  Blocked,
  Reserved,
  HeldForAnotherSession,
  HeldForThisSession,
  Open,
  Missing,
  CheckedIn,
  FleetBlocked,
  Restricted,
  Broken,
  ReservedForPnr,
  SoftBlocked,
  Unavailable,
  Unknown;

  bool get isBookable =>
      this == SeatOccupancy.Available ||
      this == SeatOccupancy.Open ||
      this == SeatOccupancy.HeldForThisSession;
}
