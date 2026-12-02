import 'package:flutter/material.dart';
import '../app_info_list.dart';
import '../widgets/ticket_view.dart';
import 'ticket_details_screen.dart';

class AllTicketsScreen extends StatelessWidget {
  const AllTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),

      appBar: AppBar(
        title: const Text(
          'All Tickets',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFF4F5F9),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView.separated(
          itemCount: AppInfoList.ticketList.length,

          itemBuilder: (context, index) {
            final ticket = AppInfoList.ticketList[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TicketDetailsScreen(
                      ticket: ticket,
                    ),
                  ),
                );
              },
              child: SizedBox(
                height: 180,
                child: TicketView(ticket: ticket),
              ),
            );
          },

          separatorBuilder: (context, index) {
            return const SizedBox(height: 20);
          },
        ),
      ),
    );
  }
}
