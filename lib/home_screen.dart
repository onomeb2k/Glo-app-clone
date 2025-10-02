import 'package:flutter/material.dart';
import 'package:gloapp_clone/buy_data/data_screen.dart';
import 'package:gloapp_clone/my_flutter_app_icons.dart';
import 'login_screen.dart';
import 'add_habit_screen.dart';
import 'detail_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'personal_info_screen.dart';
import 'reports_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;

  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String name = '';
  String email = '';
  int _selectedIndex = 0;
  final List<String> items = List.generate(20, (index) => 'Item ${index + 1}');

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      name = prefs.getString('name') ?? widget.username;
      email = prefs.getString('email') ?? '';
    });
  }

  void _signOut(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 31, 184, 69),
              ),
              child: Text(
                name.isNotEmpty ? '$name\n$email' : 'Loading...',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Configure'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddHabitScreen(),
                  ),
                ).then((_) => _loadUserData());
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Personal info'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const PersonalInfoScreen()),
                ).then((_) => _loadUserData());
              },
            ),
            ListTile(
              leading: const Icon(Icons.bar_chart_rounded),
              title: const Text('Reports'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ReportsScreen()),
                );
              },
            ),
            ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text('Notifications'),
                onTap: () {}),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sign Out'),
              onTap: () => _signOut(context),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 31, 184, 69),
        leading: Builder(builder: (context) {
          return IconButton(
            color: Colors.white,
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          );
        }),
        title: const Center(
          child: Text(
            'glo Café',
            style: TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined,
                color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadUserData,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  Column(
                    children: [
                      Column(
                        children: [
                          Container(
                            height: 120,
                            color: const Color.fromARGB(255, 31, 184, 69),
                            padding: const EdgeInsets.only(
                                right: 15, left: 15, top: 10),
                            child: Row(
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      'Welcome, \n$name\n$email',
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: const Color.fromARGB(
                                          255, 75, 243, 117),
                                      child: IconButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  const PersonalInfoScreen(),
                                            ),
                                          ).then((_) => _loadUserData());
                                        },
                                        icon: const Icon(Icons.person,
                                            color: Colors.white),
                                      ),
                                    ),
                                    const Text(
                                      'Profile',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                              color: const Color.fromARGB(255, 31, 184, 69),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  const Color.fromARGB(255, 31, 184, 69),
                                  const Color.fromARGB(255, 157, 238, 157),
                                ],
                              ),
                            ),
                            height: 150,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              reverse:
                                  true, // This makes it scroll from right to left
                              itemCount: items.length,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  width: 310,
                                  margin: EdgeInsets.all(8.0),
                                  child: Card(
                                    elevation: 4,
                                    child: Center(
                                      child: Text(
                                        items[index],
                                        style: TextStyle(fontSize: 18),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 15, top: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('My Balance',
                                    style: TextStyle(fontSize: 14)),
                                Text(
                                  '₦ 00.00',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(255, 31, 184, 69),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 15, top: 10),
                            child: ElevatedButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content:
                                          Text('Recharge feature coming soon')),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(255, 31, 184, 69),
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 40),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                'Recharge',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        color: Colors.grey[400],
                        thickness: 1,
                        height: 20,
                        indent: 15,
                        endIndent: 15,
                      ),
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 15, top: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Data Balance',
                                    style: TextStyle(fontSize: 14)),
                                Text(
                                  '10.00 GB',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(255, 31, 184, 69),
                                  ),
                                ),
                                Text(
                                  'More Details >',
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 31, 184, 69),
                                  ),
                                )
                              ],
                            ),
                          ),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 15, top: 10),
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const DataScreen()),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                    color: Color.fromARGB(255, 31, 184, 69),
                                    width: 2),
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 41),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                'Buy Data',
                                style: TextStyle(
                                    color: Color.fromARGB(255, 31, 184, 69),
                                    fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(
                        color: Color.fromARGB(255, 219, 216, 216),
                        thickness: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: const Text(
                            'Discover',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 3, right: 3),
                        child: GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 4,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          children: [
                            GestureDetector(
                              child: _buildDiscoverItem(
                                  'Glo Ojude Oba', Icons.festival),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailScreen(
                                      item: {
                                        'title': 'Glo Ojude Oba',
                                        'description':
                                            'Discover the rich cultural heritage of the Glo Ojude Oba festival.',
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                            GestureDetector(
                              child: _buildDiscoverItem(
                                  'Entertainment', Icons.masks),
                              onTap: () {},
                            ),
                            GestureDetector(
                              child: _buildDiscoverItem(
                                  'Money Master', Icons.money),
                              onTap: () {},
                            ),
                            GestureDetector(
                              child:
                                  _buildDiscoverItem('Share/Gift', Icons.house),
                              onTap: () {},
                            ),
                            GestureDetector(
                              child: _buildDiscoverItem('TV', Icons.tv),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailScreen(
                                      item: {
                                        'title': 'Glo Ojude Oba',
                                        'description':
                                            'Discover the rich cultural heritage of the Glo Ojude Oba festival.',
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                            GestureDetector(
                              child: _buildDiscoverItem(
                                  'News &\nEducation', Icons.newspaper),
                              onTap: () {},
                            ),
                            GestureDetector(
                              child: _buildDiscoverItem(
                                  'Store Locator', Icons.house),
                              onTap: () {},
                            ),
                            GestureDetector(
                              child: _buildDiscoverItem(
                                  'Help & Support', Icons.headset_mic),
                              onTap: () {},
                            ),
                            GestureDetector(
                              child: _buildDiscoverItem(
                                  'Show All', Icons.grid_view_sharp),
                              onTap: () {},
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Container(
                alignment: Alignment.center,
                margin: EdgeInsets.only(bottom: 5),
                height: 15,
                width: 17,
                child:
                    Icon(MyFlutterApp.handle_with_care_svgrepo_com, size: 50)),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bolt),
            label: 'Recharge',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.clean_hands),
            label: 'VAS Services',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: 'Others',
          ),
        ],
        onTap: (index) {
          // Handle bottom navigation bar taps if needed
        },
      ),
    );
  }

  Widget _buildDiscoverItem(String label, IconData icon) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey[300],
          radius: 30,
          child: Icon(icon, color: Colors.green, size: 30),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
