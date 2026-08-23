import 'package:flutter/material.dart';
import 'models/data_model.dart';
import 'BusTrackingMapView.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Favorites')),
      body: Center(child: Text('Your favorite rides will appear here.')),
    );
  }
}

class BusTrackingHomeScreen extends StatefulWidget {
  const BusTrackingHomeScreen({super.key});

  @override
  _BusTrackingHomeScreenState createState() => _BusTrackingHomeScreenState();
}

class _BusTrackingHomeScreenState extends State<BusTrackingHomeScreen> {
  final List<String> _allDestinations = [
    'Koyambedu',
    'Ambattur',
    'Mogappair',
    'Central',
    'Perambur',
    'Guindy',
    'Velachery',
    'Tambaram',
  ];
  final TextEditingController _searchController = TextEditingController();
  int _selectedIndex = 0;
  List<RecentRide> recentRides = [
    RecentRide(
      destination: 'Koyambedu',
      busRoute: 'CMBT Koyambedu Bus D..',
      time: '2 mins ago',
      isActive: true,
      date: DateTime.now(),
      fare: 15.0,
    ),
    RecentRide(
      destination: 'Ambattur',
      busRoute: 'Ambattur',
      time: '1 hour ago',
      isActive: false,
      date: DateTime.now().subtract(Duration(hours: 1)),
      fare: 20.0,
    ),
  ];
  List<String> _filteredDestinations = [];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // Add navigation or action for each tab here
    if (index == 1) {
      // Navigate to map view
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BusTrackingMapView(destination: ""),
        ),
      );
    } else if (index == 2) {
      // Navigate to favorites or another screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FavoritesScreen()),
      );
    }
  }

  void _showSearchModal() {
    _filteredDestinations = _allDestinations;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return DraggableScrollableSheet(
              initialChildSize: 0.5,
              minChildSize: 0.3,
              maxChildSize: 0.8,
              builder: (context, scrollController) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              autofocus: true,
                              controller: _searchController,
                              decoration: InputDecoration(
                                hintText: 'Search Destination',
                                border: InputBorder.none,
                              ),
                              onChanged: (value) {
                                setModalState(() {
                                  _filteredDestinations = _allDestinations
                                      .where(
                                        (d) => d.toLowerCase().contains(
                                          value.toLowerCase(),
                                        ),
                                      )
                                      .toList();
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      Divider(),
                      Expanded(
                        child: ListView(
                          controller: scrollController,
                          children: [
                            for (final dest in _filteredDestinations)
                              ListTile(
                                title: Text(dest),
                                onTap: () {
                                  setState(() {
                                    recentRides.insert(
                                      0,
                                      RecentRide(
                                        destination: dest,
                                        busRoute: dest + ' Route',
                                        time: 'Just now',
                                        isActive: true,
                                        date: DateTime.now(),
                                        fare: 15.0,
                                      ),
                                    );
                                    if (recentRides.length > 5)
                                      recentRides.removeLast();
                                  });
                                  Navigator.pop(context);
                                },
                              ),
                            if (_filteredDestinations.isEmpty)
                              ListTile(title: Text('No results found')),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5CFCB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Municipal Transit',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Colors.black),
                  ),
                ],
              ),
              SizedBox(height: 30),
              // Search Bar
              GestureDetector(
                onTap: _showSearchModal,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey),
                      SizedBox(width: 8),
                      Text(
                        'Search Destination',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              // Travel planner button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TravelPlannerScreen(),
                    ),
                  );
                },
                child: Text('Travel planner', style: TextStyle(fontSize: 18)),
              ),
              SizedBox(height: 20),
              // Recently Searched Rides Section
              Text(
                'Recently Searched Rides',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20),
              // Recent Rides List
              Expanded(
                child: ListView.builder(
                  itemCount: recentRides.length,
                  itemBuilder: (context, index) {
                    return _buildRecentRideCard(recentRides[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white54,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.location_on), label: 'Map'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
        ],
      ),
    );
  }

  Widget _buildRecentRideCard(RecentRide ride) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Status Indicator
          Container(
            width: 8,
            height: 40,
            decoration: BoxDecoration(
              color: ride.isActive ? Colors.green : Colors.grey,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          SizedBox(width: 15),

          // Ride Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ride.destination,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        ride.busRoute,
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Arrow or Status
          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }

  void _navigateToMapView(String destination) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BusTrackingMapView(destination: destination),
      ),
    );
  }
}

class TravelPlannerScreen extends StatefulWidget {
  const TravelPlannerScreen({Key? key}) : super(key: key);

  @override
  State<TravelPlannerScreen> createState() => _TravelPlannerScreenState();
}

class _TravelPlannerScreenState extends State<TravelPlannerScreen> {
  final List<String> _allDestinations = [
    'Koyambedu',
    'Ambattur',
    'Mogappair',
    'Central',
    'Perambur',
    'Guindy',
    'Velachery',
    'Tambaram',
  ];
  final TextEditingController _startController = TextEditingController(
    text: 'Koyambedu',
  );
  final TextEditingController _destController = TextEditingController(
    text: 'Mogappair',
  );
  bool _showResults = false;
  List<Map<String, String>> _buses = [];

  void _updateBusResults() {
    final start = _startController.text;
    final dest = _destController.text;
    // Hardcode for Koyambedu to Mogappair
    if (start == 'Koyambedu' && dest == 'Mogappair') {
      _buses = [
        {
          'number': 'D70',
          'route': 'Velachery to Mogappair',
          'eta': '5 mins',
          'start': 'Velachery',
          'destination': 'Mogappair',
          'currentLocation': 'Chetpet',
        },
        {
          'number': '104C',
          'route': 'Tambaram to Ambattur',
          'eta': '7 mins',
          'start': 'Tambaram',
          'destination': 'Ambattur',
          'currentLocation': 'Guindy',
        },
        {
          'number': '29B',
          'route': 'Perambur to Koyambedu',
          'eta': '9 mins',
          'start': 'Perambur',
          'destination': 'Koyambedu',
          'currentLocation': 'Aminjikarai',
        },
      ];
    } else {
      _buses = [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5CFCB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Municipal Transit', style: TextStyle(color: Colors.black)),
        centerTitle: false,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: !_showResults ? _buildInputForm() : _buildResults(),
      ),
    );
  }

  Widget _buildInputForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Row(
          children: [
            Column(
              children: [
                Icon(Icons.circle_outlined, size: 24, color: Colors.black),
                Container(width: 2, height: 24, color: Colors.black26),
                Icon(Icons.location_on, size: 24, color: Colors.black),
              ],
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 2,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: DropdownButtonFormField<String>(
                      value: _startController.text,
                      items: _allDestinations
                          .map(
                            (d) => DropdownMenuItem(value: d, child: Text(d)),
                          )
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          _startController.text = val!;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Choose starting point',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 2,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: DropdownButtonFormField<String>(
                      value: _destController.text,
                      items: _allDestinations
                          .map(
                            (d) => DropdownMenuItem(value: d, child: Text(d)),
                          )
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          _destController.text = val!;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Choose destination',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 32),
        Center(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            ),
            onPressed: () {
              setState(() {
                _updateBusResults();
                _showResults = true;
              });
            },
            child: Text('Show Buses', style: TextStyle(fontSize: 18)),
          ),
        ),
      ],
    );
  }

  Widget _buildResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Row(
          children: [
            Column(
              children: [
                Icon(Icons.circle_outlined, size: 24, color: Colors.black),
                Container(width: 2, height: 24, color: Colors.black26),
                Icon(Icons.location_on, size: 24, color: Colors.black),
              ],
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 2,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: TextField(
                      controller: _startController,
                      enabled: false,
                      decoration: InputDecoration(border: InputBorder.none),
                    ),
                  ),
                  SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 2,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: TextField(
                      controller: _destController,
                      enabled: false,
                      decoration: InputDecoration(border: InputBorder.none),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 32),
        Text(
          'Distance',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black),
          ),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(Icons.location_on, color: Colors.black),
              SizedBox(width: 8),
              Expanded(child: Text(_destController.text)),
              Text('0.9 km', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Buses',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              'Time',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black),
          ),
          child: _buses.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text('No buses found for this route.'),
                )
              : Column(
                  children: [
                    for (final bus in _buses)
                      Column(
                        children: [
                          ListTile(
                            title: Text(
                              bus['number']!,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              '(${bus['route']})',
                              style: TextStyle(fontSize: 12),
                            ),
                            trailing: Text(
                              bus['eta']!,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BusDetailsScreen(
                                    busNumber: bus['number']!,
                                    eta: bus['eta']!,
                                    start: bus['start']!,
                                    destination: bus['destination']!,
                                    currentLocation: bus['currentLocation']!,
                                  ),
                                ),
                              );
                            },
                          ),
                          if (bus != _buses.last) Divider(height: 1),
                        ],
                      ),
                    ListTile(title: Text('...')),
                  ],
                ),
        ),
      ],
    );
  }
}

class BusDetailsScreen extends StatelessWidget {
  final String busNumber;
  final String eta;
  final String start;
  final String destination;
  final String currentLocation;
  const BusDetailsScreen({
    Key? key,
    required this.busNumber,
    required this.eta,
    required this.start,
    required this.destination,
    required this.currentLocation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5CFCB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Municipal Transit', style: TextStyle(color: Colors.black)),
        centerTitle: false,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Row(
              children: [
                Column(
                  children: [
                    Icon(Icons.circle_outlined, size: 24, color: Colors.black),
                    Container(width: 2, height: 24, color: Colors.black26),
                    Icon(Icons.location_on, size: 24, color: Colors.black),
                  ],
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: TextField(
                          controller: TextEditingController(text: start),
                          enabled: false,
                          decoration: InputDecoration(border: InputBorder.none),
                        ),
                      ),
                      SizedBox(height: 16),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: TextField(
                          controller: TextEditingController(text: destination),
                          enabled: false,
                          decoration: InputDecoration(border: InputBorder.none),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 32),
            Text(
              'Bus Details',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black),
              ),
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Bus number',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                      Text(
                        busNumber,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'ETA',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                      Text(eta, style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Starting point',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                      Text(start),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Destination',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                      Text(destination),
                    ],
                  ),
                  Divider(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Current location',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                      Text(currentLocation),
                    ],
                  ),
                  SizedBox(height: 8),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      'Track the bus',
                      style: TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Map',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                color: Colors.grey[300],
                height: 120,
                width: double.infinity,
                child: Center(child: Text('Map Placeholder')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
