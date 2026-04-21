class AppConstants {
  AppConstants._();

  // Spacing
  static const double spaceXS = 4.0;
  static const double spaceSM = 8.0;
  static const double spaceMD = 16.0;
  static const double spaceLG = 24.0;
  static const double spaceXL = 32.0;
  static const double spaceXXL = 48.0;

  // Border Radius
  static const double radiusSM = 8.0;
  static const double radiusMD = 12.0;
  static const double radiusLG = 16.0;
  static const double radiusXL = 24.0;
  static const double radiusFull = 100.0;

  // Card & Image Heights
  static const double featuredCardHeight = 220.0;
  static const double eventCardImageHeight = 160.0;
  static const double categoryChipHeight = 40.0;
  static const double detailImageHeight = 300.0;

  // App Info
  static const String appName = 'Eventique';
  static const String appTagline = 'Discover events near you';

  // Categories
  static const List<String> categories = [
    'All',
    'Music',
    'Tech',
    'Sports',
    'Art',
    'Food',
    'Business',
    'Health',
    'Education',
  ];

  // Locations
  static const List<String> locations = [
    'All Locations',
    'New York',
    'Los Angeles',
    'Chicago',
    'Houston',
    'San Francisco',
    'London',
    'Dubai',
  ];

  // Status
  static const String statusPending = 'Pending';
  static const String statusApproved = 'Approved';
  static const String statusRejected = 'Rejected';
}
