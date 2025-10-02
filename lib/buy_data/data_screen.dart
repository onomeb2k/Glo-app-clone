import 'package:flutter/material.dart';

class DataScreen extends StatelessWidget {
  const DataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.white, // Change the color of the back button
        ),
        title: const Text(
          'Data Services',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 31, 184, 69),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 5, right: 5, top: 30),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                mainAxisSpacing: 30,
                crossAxisSpacing: 7,
                children: [
                  GestureDetector(
                    child:
                        _buildDiscoverItem('New Awoof Day Plans', Icons.sunny),
                    onTap: () {},
                  ),
                  GestureDetector(
                    child: _buildDiscoverItem(
                        'New Awoof Weekly Plans', Icons.calendar_month),
                    onTap: () {},
                  ),
                  GestureDetector(
                    child: _buildDiscoverItem(
                        'New Awoof Monthly Bundles', Icons.event_available),
                    onTap: () {},
                  ),
                  GestureDetector(
                    child: _buildDiscoverItem(
                        'New Glo Cafe Special Data Bundles',
                        Icons.compare_arrows),
                    onTap: () {},
                  ),
                  GestureDetector(
                    child: _buildDiscoverItem('Mega Data Plans', Icons.star),
                    onTap: () {},
                  ),
                  GestureDetector(
                    child: _buildDiscoverItem(
                        'Night Plans', Icons.nights_stay_rounded),
                    onTap: () {},
                  ),
                  GestureDetector(
                    child: _buildDiscoverItem('Social Bundles', Icons.people),
                    onTap: () {},
                  ),
                  GestureDetector(
                    child: _buildDiscoverItem(
                        'Special Data Plans', Icons.hub_rounded),
                    onTap: () {},
                  ),
                  GestureDetector(
                    child: _buildDiscoverItem(
                        'Campus Booster Data Bundles', Icons.school),
                    onTap: () {},
                  ),
                  GestureDetector(
                    child: _buildDiscoverItem('Always On', Icons.loop),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscoverItem(String label, IconData icon) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey[300],
          radius: 40,
          child: Icon(icon, color: Colors.green, size: 40),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          overflow: TextOverflow.ellipsis,
          maxLines: 3,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
