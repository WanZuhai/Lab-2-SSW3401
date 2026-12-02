class AppInfoList {
  static const String travelImage = 'assets/images/travel.jpg';

  static final List<Map<String, dynamic>> ticketList = [
    {
      'from': 'KUL',
      'to': 'SIN',
      'fromCity': 'Kuala Lumpur',
      'toCity': 'Singapore',
      'flightNumber': 'TB123',
      'seat': '2A',
      'date': '16 Dec',
    },
    {
      'from': 'KUL',
      'to': 'PEN',
      'fromCity': 'Kuala Lumpur',
      'toCity': 'Penang',
      'flightNumber': 'AK456',
      'seat': '15B',
      'date': '18 Dec',
    },
    {
      'from': 'KUL',
      'to': 'BKK',
      'fromCity': 'Kuala Lumpur',
      'toCity': 'Bangkok',
      'flightNumber': 'AK789',
      'seat': '10C',
      'date': '25 Dec',
    },
  ];

  static final List<Map<String, dynamic>> hotelList = [
    {
      'image': 'assets/images/travel.jpg',
      'name': 'Traders Hotel',
      'location': 'Kuala Lumpur',
      'price': 'RM 650',
      'rating': '4.8',
    },
    {
      'image': 'assets/images/travel.jpg',
      'name': 'Hompton by The Beach',
      'location': 'Penang',
      'price': 'RM 320',
      'rating': '4.6',
    },
    {
      'image': 'assets/images/travel.jpg',
      'name': 'Shangri-La',
      'location': 'Singapore',
      'price': 'RM 1200',
      'rating': '4.9',
    },
  ];
}