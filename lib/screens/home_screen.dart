
import 'package:flutter/material.dart';
import '../app_info_list.dart';
import '../app_search_box.dart';
import '../widgets/ticket_view.dart';
import '../widgets/hotel_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // LOGO PLACEHOLDER
                Container(
                  height: 50,
                  width: 100,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'LOGO',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Book Tickets',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // SEARCH BAR
                const AppSearchBox(),

                const SizedBox(height: 20),

                Row(
                  children: const [
                    Icon(Icons.flight_takeoff),
                    SizedBox(width: 10),
                    Text(
                      'Find your next destination',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // TRAVEL IMAGE
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: const DecorationImage(
                      image: AssetImage(AppInfoList.travelImage),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // UPCOMING FLIGHTS
                const Text(
                  'Upcoming Flights',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),
                const SizedBox(height: 30),

// POPULAR HOTELS
                const Text(
                  'Popular Hotels',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

// HOTEL LIST
                SizedBox(
                  height: 230,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: AppInfoList.hotelList.length,
                    itemBuilder: (context, index) {
                      final hotel = AppInfoList.hotelList[index];

                      return HotelView(hotel: hotel);
                    },
                  ),
                ),

                // TICKET LIST
                SizedBox(
                  height: 180,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: AppInfoList.ticketList.length,
                    itemBuilder: (context, index) {
                      final ticket =
                      AppInfoList.ticketList[index];

                      return SizedBox(
                        width: 300,
                        child: TicketView(ticket: ticket),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
