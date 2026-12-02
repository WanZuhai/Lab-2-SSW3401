import 'package:flutter/material.dart';
import '../app_info_list.dart';
import '../widgets/ticket_view.dart';
import '../widgets/hotel_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {

    // FILTER FLIGHT TICKETS
    final filteredTickets = AppInfoList.ticketList.where((ticket) {
      final query = searchQuery.toLowerCase();

      return ticket['from'].toLowerCase().contains(query) ||
          ticket['to'].toLowerCase().contains(query) ||
          ticket['fromCity'].toLowerCase().contains(query) ||
          ticket['toCity'].toLowerCase().contains(query) ||
          ticket['flightNumber'].toLowerCase().contains(query);
    }).toList();

    // FILTER HOTELS
    final filteredHotels = AppInfoList.hotelList.where((hotel) {
      final query = searchQuery.toLowerCase();

      return hotel['name'].toLowerCase().contains(query) ||
          hotel['location'].toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),
      appBar: AppBar(
        title: const Text(
          'Search',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF4F5F9),
      ),
      body: SafeArea(
        child: Column(
          children: [

            // SEARCH BAR
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value.trim();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search destination or hotel',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: searchQuery.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      setState(() {
                        searchQuery = '';
                      });
                    },
                  )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // SEARCH RESULTS
            Expanded(
              child: searchQuery.isEmpty
                  ? const Center(
                child: Text(
                  'Search for a destination or hotel',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              )
                  : filteredTickets.isEmpty && filteredHotels.isEmpty
                  ? const Center(
                child: Text(
                  'No results found',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              )
                  : ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  // FLIGHT RESULTS
                  if (filteredTickets.isNotEmpty) ...[
                    const Text(
                      'Flights',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),

                    ...filteredTickets.map((ticket) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: SizedBox(
                          height: 180,
                          child: TicketView(ticket: ticket),
                        ),
                      );
                    }),
                  ],

                  // HOTEL RESULTS
                  if (filteredHotels.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    const Text(
                      'Hotels',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),

                    ...filteredHotels.map((hotel) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: HotelView(hotel: hotel),
                      );
                    }),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}