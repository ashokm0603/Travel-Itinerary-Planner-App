import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/destination.dart';
import '../widgets/destination_card.dart';
import '../app_state/app_state.dart';
import '../routes.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String savedName = '';
  @override
  void initState() {
    super.initState();
    _loadName();
  }

  Future<void> _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('name') ?? 'Traveler';

    // Format name: first letter uppercase, rest lowercase
    final formattedName = name.isNotEmpty
        ? name[0].toUpperCase() + name.substring(1).toLowerCase()
        : 'Traveler';

    setState(() {
      savedName = formattedName;
    });
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['Beaches', 'Mountains', 'Cities', 'Adventures'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 2,
        leading: Padding(
          padding: const EdgeInsets.all(5.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/logo.png',
              height: 40,
            ),
          ),
        ),
        title: Row(
          children: [
            Text(
              'TravelGallery',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, Routes.search),
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, Routes.profile),
            icon: const Icon(Icons.person),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (i) {
          switch (i) {
            case 1:
              Navigator.pushNamed(context, Routes.favorites);
              break;
            case 2:
              Navigator.pushNamed(context, Routes.itinerary);
              break;
            case 3:
              Navigator.pushNamed(context, Routes.map);
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
              backgroundColor: Colors.grey,
              icon: Icon(Icons.home),
              label: 'Home'),
          BottomNavigationBarItem(
              backgroundColor: Colors.grey,
              icon: Icon(Icons.favorite),
              label: 'Favorites'),
          BottomNavigationBarItem(
              backgroundColor: Colors.grey,
              icon: Icon(Icons.calendar_today),
              label: 'Itinerary'),
          BottomNavigationBarItem(
              backgroundColor: Colors.grey,
              icon: Icon(Icons.map),
              label: 'Map'),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hi, ${savedName} 👋',
                style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => ActionChip(
                  label: Text(categories[index]),
                  onPressed: () => Navigator.pushNamed(
                      context, Routes.destinationList,
                      arguments: {'category': categories[index]}),
                ),
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemCount: categories.length,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.72,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12),
                itemCount: sampleDestinations.length,
                itemBuilder: (context, index) {
                  final dest = sampleDestinations[index];
                  final isFav =
                      context.watch<AppState>().favorites.contains(dest.id);
                  return DestinationCard(
                    destination: dest,
                    isFavorite: isFav,
                    onTap: () => Navigator.pushNamed(
                        context, Routes.destinationDetail,
                        arguments: {'id': dest.id}),
                    onFavoriteToggle: () =>
                        context.read<AppState>().toggleFavorite(dest.id),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
