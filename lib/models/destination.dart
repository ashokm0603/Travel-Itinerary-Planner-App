class Destination {
  final String id;
  final String name;
  final String country;
  final String description;
  final double lat;
  final double lng;
  final double rating;
  final List<String> images;
  final String category;

  Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.description,
    required this.lat,
    required this.lng,
    required this.rating,
    required this.images,
    required this.category,
  });
}

// Sample data provider with unique destinations and working image URLs
final sampleDestinations = <Destination>[
  Destination(
    id: 'd1',
    name: 'Bora Bora',
    country: 'French Polynesia',
    description:
        'Tropical paradise with crystal-clear waters, overwater bungalows, and vibrant coral reefs. Perfect for romantic getaways and water sports.',
    lat: -16.5004,
    lng: -151.7415,
    rating: 4.9,
    images: [
      'https://picsum.photos/seed/borabora1/800/600',
      'https://picsum.photos/seed/borabora2/800/600',
      'https://picsum.photos/seed/borabora3/800/600',
      'https://picsum.photos/seed/borabora4/800/600',
      'https://picsum.photos/seed/borabora5/800/600',
      'https://picsum.photos/seed/borabora6/800/600',
    ],
    category: 'Beaches',
  ),
  Destination(
    id: 'd2',
    name: 'Swiss Alps',
    country: 'Switzerland',
    description:
        'Majestic snow-capped mountains, charming alpine villages, pristine hiking trails, and world-class ski resorts surrounded by breathtaking scenery.',
    lat: 46.8182,
    lng: 8.2275,
    rating: 4.8,
    images: [
      'https://picsum.photos/seed/swissalps1/800/600',
      'https://picsum.photos/seed/swissalps2/800/600',
      'https://picsum.photos/seed/swissalps3/800/600',
      'https://picsum.photos/seed/swissalps4/800/600',
      'https://picsum.photos/seed/swissalps5/800/600',
      'https://picsum.photos/seed/swissalps6/800/600',
    ],
    category: 'Mountains',
  ),
  Destination(
    id: 'd3',
    name: 'Santorini',
    country: 'Greece',
    description:
        'Iconic white-washed buildings with blue domes, stunning sunsets over the Aegean Sea, ancient ruins, and delicious Mediterranean cuisine.',
    lat: 36.3932,
    lng: 25.4615,
    rating: 4.7,
    images: [
      'https://picsum.photos/seed/santorini1/800/600',
      'https://picsum.photos/seed/santorini2/800/600',
      'https://picsum.photos/seed/santorini3/800/600',
      'https://picsum.photos/seed/santorini4/800/600',
      'https://picsum.photos/seed/santorini5/800/600',
      'https://picsum.photos/seed/santorini6/800/600',
    ],
    category: 'Islands',
  ),
  Destination(
    id: 'd4',
    name: 'Machu Picchu',
    country: 'Peru',
    description:
        'Ancient Incan citadel perched high in the Andes Mountains. A UNESCO World Heritage site offering mystical ruins and spectacular mountain vistas.',
    lat: -13.1631,
    lng: -72.5450,
    rating: 4.9,
    images: [
      'https://picsum.photos/seed/machupicchu1/800/600',
      'https://picsum.photos/seed/machupicchu2/800/600',
      'https://picsum.photos/seed/machupicchu3/800/600',
      'https://picsum.photos/seed/machupicchu4/800/600',
      'https://picsum.photos/seed/machupicchu5/800/600',
      'https://picsum.photos/seed/machupicchu6/800/600',
    ],
    category: 'Historical',
  ),
  Destination(
    id: 'd5',
    name: 'Maldives',
    country: 'Maldives',
    description:
        'Luxury island resort destination featuring pristine white sand beaches, turquoise lagoons, vibrant marine life, and exclusive overwater villas.',
    lat: 3.2028,
    lng: 73.2207,
    rating: 4.8,
    images: [
      'https://picsum.photos/seed/maldives1/800/600',
      'https://picsum.photos/seed/maldives2/800/600',
      'https://picsum.photos/seed/maldives3/800/600',
      'https://picsum.photos/seed/maldives4/800/600',
      'https://picsum.photos/seed/maldives5/800/600',
      'https://picsum.photos/seed/maldives6/800/600',
    ],
    category: 'Beaches',
  ),
  Destination(
    id: 'd6',
    name: 'Kyoto',
    country: 'Japan',
    description:
        'Former imperial capital rich with traditional temples, serene zen gardens, geisha districts, cherry blossoms, and authentic Japanese culture.',
    lat: 35.0116,
    lng: 135.7681,
    rating: 4.7,
    images: [
      'https://picsum.photos/seed/kyoto1/800/600',
      'https://picsum.photos/seed/kyoto2/800/600',
      'https://picsum.photos/seed/kyoto3/800/600',
      'https://picsum.photos/seed/kyoto4/800/600',
      'https://picsum.photos/seed/kyoto5/800/600',
      'https://picsum.photos/seed/kyoto6/800/600',
    ],
    category: 'Cultural',
  ),
  Destination(
    id: 'd7',
    name: 'Iceland',
    country: 'Iceland',
    description:
        'Land of fire and ice featuring dramatic volcanic landscapes, spectacular waterfalls, northern lights, geothermal hot springs, and glacier lagoons.',
    lat: 64.9631,
    lng: -19.0208,
    rating: 4.8,
    images: [
      'https://picsum.photos/seed/iceland1/800/600',
      'https://picsum.photos/seed/iceland2/800/600',
      'https://picsum.photos/seed/iceland3/800/600',
      'https://picsum.photos/seed/iceland4/800/600',
      'https://picsum.photos/seed/iceland5/800/600',
      'https://picsum.photos/seed/iceland6/800/600',
    ],
    category: 'Nature',
  ),
  Destination(
    id: 'd8',
    name: 'Dubai',
    country: 'United Arab Emirates',
    description:
        'Futuristic metropolis with iconic skyscrapers, luxury shopping, desert safaris, artificial islands, and a blend of modern and traditional Arabian culture.',
    lat: 25.2048,
    lng: 55.2708,
    rating: 4.6,
    images: [
      'https://picsum.photos/seed/dubai1/800/600',
      'https://picsum.photos/seed/dubai2/800/600',
      'https://picsum.photos/seed/dubai3/800/600',
      'https://picsum.photos/seed/dubai4/800/600',
      'https://picsum.photos/seed/dubai5/800/600',
      'https://picsum.photos/seed/dubai6/800/600',
    ],
    category: 'Urban',
  ),
  Destination(
    id: 'd9',
    name: 'Patagonia',
    country: 'Argentina & Chile',
    description:
        'Remote wilderness region featuring towering granite peaks, massive glaciers, pristine lakes, diverse wildlife, and some of the best trekking in the world.',
    lat: -49.2667,
    lng: -73.0500,
    rating: 4.9,
    images: [
      'https://picsum.photos/seed/patagonia1/800/600',
      'https://picsum.photos/seed/patagonia2/800/600',
      'https://picsum.photos/seed/patagonia3/800/600',
      'https://picsum.photos/seed/patagonia4/800/600',
      'https://picsum.photos/seed/patagonia5/800/600',
      'https://picsum.photos/seed/patagonia6/800/600',
    ],
    category: 'Mountains',
  ),
  Destination(
    id: 'd10',
    name: 'Bali',
    country: 'Indonesia',
    description:
        'Tropical Indonesian island paradise known for forested volcanic mountains, rice terraces, ancient temples, yoga retreats, and vibrant spiritual culture.',
    lat: -8.3405,
    lng: 115.0920,
    rating: 4.7,
    images: [
      'https://picsum.photos/seed/bali1/800/600',
      'https://picsum.photos/seed/bali2/800/600',
      'https://picsum.photos/seed/bali3/800/600',
      'https://picsum.photos/seed/bali4/800/600',
      'https://picsum.photos/seed/bali5/800/600',
      'https://picsum.photos/seed/bali6/800/600',
    ],
    category: 'Tropical',
  ),
  Destination(
    id: 'd11',
    name: 'New Zealand',
    country: 'New Zealand',
    description:
        'Adventure capital featuring dramatic fjords, glowing caves, geothermal areas, Middle-earth filming locations, and diverse landscapes from beaches to mountains.',
    lat: -40.9006,
    lng: 174.8860,
    rating: 4.8,
    images: [
      'https://picsum.photos/seed/newzealand1/800/600',
      'https://picsum.photos/seed/newzealand2/800/600',
      'https://picsum.photos/seed/newzealand3/800/600',
      'https://picsum.photos/seed/newzealand4/800/600',
      'https://picsum.photos/seed/newzealand5/800/600',
      'https://picsum.photos/seed/newzealand6/800/600',
    ],
    category: 'Adventure',
  ),
  Destination(
    id: 'd12',
    name: 'Amalfi Coast',
    country: 'Italy',
    description:
        'Stunning coastal region with colorful cliffside villages, Mediterranean cuisine, lemon groves, crystal waters, and romantic scenic drives along the coastline.',
    lat: 40.6333,
    lng: 14.6027,
    rating: 4.7,
    images: [
      'https://picsum.photos/seed/amalfi1/800/600',
      'https://picsum.photos/seed/amalfi2/800/600',
      'https://picsum.photos/seed/amalfi3/800/600',
      'https://picsum.photos/seed/amalfi4/800/600',
      'https://picsum.photos/seed/amalfi5/800/600',
      'https://picsum.photos/seed/amalfi6/800/600',
    ],
    category: 'Coastal',
  ),
];
