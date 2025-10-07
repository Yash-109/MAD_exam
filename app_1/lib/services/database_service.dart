import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';
import '../models/place.dart';
import '../models/ticket.dart';

class DB {
  static DB? _instance;
  static DB get instance => _instance ??= DB._();
  DB._();

  List<User> users = [];
  List<Place> places = [];
  List<Ticket> tickets = [];
  User? currentUser;

  Future<void> init() async {
    try {
      await _loadData();
      if (places.isEmpty) {
        _initializePlaces();
      }
    } catch (e) {
      // If there's an error loading data, initialize with empty data
      users = [];
      tickets = [];
      currentUser = null;
      _initializePlaces();
    }
  }

  Future<void> _loadData() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Load users
      final usersJson = prefs.getString('users');
      if (usersJson != null && usersJson.isNotEmpty) {
        try {
          final List<dynamic> usersList = json.decode(usersJson);
          users = usersList.map((json) => User.fromMap(json)).toList();
        } catch (e) {
          users = [];
        }
      }

      // Load tickets
      final ticketsJson = prefs.getString('tickets');
      if (ticketsJson != null && ticketsJson.isNotEmpty) {
        try {
          final List<dynamic> ticketsList = json.decode(ticketsJson);
          tickets = ticketsList.map((json) => Ticket.fromMap(json)).toList();
        } catch (e) {
          tickets = [];
        }
      }

      // Load current user
      final currentUserId = prefs.getInt('currentUserId');
      if (currentUserId != null) {
        try {
          currentUser = users.firstWhere((user) => user.id == currentUserId);
        } catch (e) {
          currentUser = null;
        }
      }
    } catch (e) {
      // If SharedPreferences fails, initialize with empty data
      users = [];
      tickets = [];
      currentUser = null;
    }
  }

  Future<void> _saveData() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Save users
      try {
        final usersJson = json.encode(users.map((user) => user.toMap()).toList());
        await prefs.setString('users', usersJson);
      } catch (e) {
        throw Exception('Failed to save users data');
      }

      // Save tickets
      try {
        final ticketsJson = json.encode(tickets.map((ticket) => ticket.toMap()).toList());
        await prefs.setString('tickets', ticketsJson);
      } catch (e) {
        throw Exception('Failed to save tickets data');
      }

      // Save current user
      if (currentUser != null) {
        await prefs.setInt('currentUserId', currentUser!.id);
      } else {
        await prefs.remove('currentUserId');
      }
    } catch (e) {
      throw Exception('Failed to save data to device storage');
    }
  }

  Future<bool> registerUser(String name, String email, String password) async {
    // Check if email already exists
    if (users.any((user) => user.email == email)) {
      return false;
    }

    final user = User(
      id: users.length + 1,
      name: name,
      email: email,
      password: password,
    );

    users.add(user);
    await _saveData();
    return true;
  }

  Future<bool> loginUser(String email, String password) async {
    try {
      final user = users.firstWhere(
        (user) => user.email == email && user.password == password,
      );
      currentUser = user;
      await _saveData();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> logoutUser() async {
    currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('currentUserId');
  }

  bool isLoggedIn() {
    return currentUser != null;
  }

  User? getCurrentUser() {
    return currentUser;
  }

  String getDebugInfo() {
    return 'Current User: ${currentUser?.name ?? 'None'}, '
           'Total Users: ${users.length}, '
           'Total Tickets: ${tickets.length}';
  }

  Future<String> bookTicket(String placeName, String ticketType) async {
    // Validate user is logged in
    if (currentUser == null) {
      throw Exception('User not logged in');
    }

    // Validate inputs
    if (placeName.trim().isEmpty) {
      throw Exception('Place name cannot be empty');
    }
    if (ticketType.trim().isEmpty) {
      throw Exception('Ticket type cannot be empty');
    }

    try {
      final ticket = Ticket(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        placeName: placeName.trim(),
        date: DateTime.now().toString().split(' ')[0],
        userId: currentUser!.id.toString(),
        ticketType: ticketType.trim(),
      );

      tickets.add(ticket);
      await _saveData();
      return ticket.id;
    } catch (e) {
      throw Exception('Failed to book ticket: ${e.toString()}');
    }
  }

  List<Ticket> getUserTickets() {
    if (currentUser == null) return [];
    return tickets
        .where((ticket) => ticket.userId == currentUser!.id.toString())
        .toList()
        ..sort((a, b) => b.date.compareTo(a.date)); // Sort by date, newest first
  }

  Future<void> refreshUserData() async {
    await _loadData();
  }

  void _initializePlaces() {
    places = [
      Place(
        name: 'Somnath Temple',
        image: '🏛️',
        description: 'One of the 12 Jyotirlinga shrines of Lord Shiva, Somnath Temple is a magnificent structure located on the western coast of Gujarat. This ancient temple has been destroyed and rebuilt multiple times throughout history, symbolizing the resilience of faith. The current structure, built in Chalukya style, stands majestically facing the Arabian Sea. The temple is known for its spiritual significance, architectural beauty, and the sound and light show that narrates its glorious history.',
        location: 'Somnath, Gir Somnath',
        type: 'temple',
        highlights: ['Jyotirlinga shrine', 'Arabian Sea view', 'Sound and light show', 'Ancient architecture', 'Spiritual significance'],
      ),
      Place(
        name: 'Gir National Park',
        image: '🦁',
        description: 'The last refuge of the Asiatic Lion, Gir National Park is a wildlife sanctuary spread over 1,412 square kilometers. Home to over 600 Asiatic lions, this park is a conservation success story. Besides lions, the park houses leopards, deer, antelope, crocodiles, and over 300 bird species. The dry deciduous forest landscape provides a unique ecosystem. Safari tours offer thrilling encounters with wildlife, making it a must-visit destination for nature lovers and wildlife enthusiasts.',
        location: 'Gir Somnath',
        type: 'park',
        highlights: ['Asiatic Lions', 'Wildlife safari', 'Bird watching', 'Conservation center', 'Dry deciduous forest'],
      ),
      Place(
        name: 'Statue of Unity',
        image: '🗿',
        description: 'Standing tall at 182 meters, the Statue of Unity is the world\'s tallest statue, dedicated to Sardar Vallabhbhai Patel, India\'s Iron Man. Located near the Sardar Sarovar Dam on river Narmada, this engineering marvel attracts millions of visitors. The statue complex includes a museum, viewing gallery, light and sound show, and adventure sports. The high-speed elevator takes visitors to the viewing gallery offering panoramic views of the Narmada valley and surrounding hills.',
        location: 'Kevadia, Narmada',
        type: 'monument',
        highlights: ['World\'s tallest statue', 'Museum and gallery', 'Light and sound show', 'Adventure activities', 'Narmada valley views'],
      ),
      Place(
        name: 'Dwarka',
        image: '🏛️',
        description: 'One of the four sacred Char Dham pilgrimage sites, Dwarka is believed to be the ancient kingdom of Lord Krishna. The Dwarkadhish Temple, with its impressive architecture and spiritual aura, is the main attraction. The city combines mythology with history, featuring ancient temples, ghats, and archaeological sites. The Gomti Ghat offers serene moments by the holy river, while the lighthouse provides coastal views. Dwarka represents the perfect blend of devotion, culture, and coastal beauty.',
        location: 'Dwarka, Devbhumi Dwarka',
        type: 'temple',
        highlights: ['Char Dham pilgrimage', 'Dwarkadhish Temple', 'Krishna\'s kingdom', 'Gomti Ghat', 'Coastal lighthouse'],
      ),
      Place(
        name: 'Rann of Kutch',
        image: '🏜️',
        description: 'The Great Rann of Kutch is one of the largest salt deserts in the world, transforming into a mystical white landscape during the dry season. This unique ecosystem spans over 7,500 square kilometers and hosts the famous Rann Utsav, a cultural festival celebrating local art, music, and cuisine. The area is home to various wildlife including flamingos, wild ass, and migratory birds. The full moon nights create a surreal experience as the white salt crystals shimmer under moonlight.',
        location: 'Kutch',
        type: 'desert',
        highlights: ['Salt desert', 'Rann Utsav festival', 'Wildlife sanctuary', 'Full moon experience', 'Cultural heritage'],
      ),
      Place(
        name: 'Sabarmati Ashram',
        image: '🏛️',
        description: 'The residence of Mahatma Gandhi for over a decade, Sabarmati Ashram is where the historic Dandi March began in 1930. This peaceful ashram on the banks of river Sabarmati preserves Gandhi\'s living quarters, personal belongings, and photographs documenting the freedom struggle. The museum showcases the philosophy of non-violence and simple living. The serene environment and historical significance make it a place of pilgrimage for those seeking to understand India\'s independence movement.',
        location: 'Ahmedabad',
        type: 'heritage',
        highlights: ['Gandhi\'s residence', 'Dandi March origin', 'Freedom struggle museum', 'River Sabarmati', 'Non-violence philosophy'],
      ),
      Place(
        name: 'Akshardham Temple',
        image: '🏛️',
        description: 'A masterpiece of architecture and spirituality, Akshardham Temple in Gandhinagar showcases 6,000 years of Indian culture and values. Built using 6,000 tons of pink sandstone, the temple complex features intricate carvings, beautiful gardens, and water shows. The temple is dedicated to Bhagwan Swaminarayan and promotes universal values. The exhibition halls, IMAX theater, and musical fountain create an immersive cultural experience combining tradition with modern technology.',
        location: 'Gandhinagar',
        type: 'temple',
        highlights: ['Pink sandstone architecture', 'Cultural exhibitions', 'Musical fountain', 'IMAX theater', 'Beautiful gardens'],
      ),
      Place(
        name: 'Mandvi Beach',
        image: '🏖️',
        description: 'A pristine beach town in Kutch, Mandvi offers golden sandy beaches along the Arabian Sea coastline. The historic Vijay Vilas Palace overlooks the beach, adding royal charm to the coastal beauty. Mandvi is famous for its ship-building industry, camel rides on the beach, and water sports. The town preserves its maritime heritage while offering modern beach resort facilities. The sunset views from the beach are spectacular, making it a perfect romantic getaway.',
        location: 'Kutch',
        type: 'beach',
        highlights: ['Golden sandy beach', 'Vijay Vilas Palace', 'Ship-building heritage', 'Camel rides', 'Water sports'],
      ),
      Place(
        name: 'Champaner-Pavagadh',
        image: '🏛️',
        description: 'A UNESCO World Heritage Site, Champaner-Pavagadh represents the perfect blend of Hindu and Islamic architecture. The archaeological park contains remains of the 16th-century capital city of Gujarat, including mosques, temples, and fortifications. Pavagadh Hill houses the Kalika Mata Temple, accessible by ropeway. The area showcases the cultural synthesis during the sultanate period and offers panoramic views of the surrounding landscape.',
        location: 'Panchmahal',
        type: 'heritage',
        highlights: ['UNESCO World Heritage', 'Islamic-Hindu architecture', 'Kalika Mata Temple', 'Ropeway ride', 'Archaeological remains'],
      ),
      Place(
        name: 'Palitana Temples',
        image: '🏛️',
        description: 'The world\'s largest temple complex dedicated to Jainism, Palitana features over 3,000 temples built over 900 years. Located on Shatrunjaya Hill, these marble temples showcase exquisite craftsmanship and spiritual significance. The climb of 3,800 steps is considered a spiritual journey, offering breathtaking views and architectural marvels. The temples are built in various periods, representing different styles of Jain architecture and are considered the most sacred pilgrimage site for Jains.',
        location: 'Bhavnagar',
        type: 'temple',
        highlights: ['3,000+ temples', 'Jain pilgrimage site', '3,800 steps climb', 'Marble architecture', 'Shatrunjaya Hill'],
      ),
      Place(
        name: 'Saputara Hill Station',
        image: '🏔️',
        description: 'Gujarat\'s only hill station, Saputara is nestled in the Sahyadri range at an altitude of 875 meters. Known for its pleasant climate, lush green forests, and tribal culture, it offers a refreshing escape from the plains. The hill station features beautiful valleys, waterfalls, and boating facilities at Saputara Lake. The area is rich in tribal heritage, offering insights into the lifestyle and traditions of local communities. Adventure activities like paragliding and trekking add to its appeal.',
        location: 'Dang',
        type: 'hill_station',
        highlights: ['Only hill station in Gujarat', 'Tribal culture', 'Saputara Lake', 'Waterfalls and valleys', 'Adventure sports'],
      ),
      Place(
        name: 'Rani ki Vav',
        image: '🏛️',
        description: 'A UNESCO World Heritage Site, Rani ki Vav is an intricately designed stepwell built in the 11th century as a memorial to King Bhimdev I. This seven-story stepwell is adorned with over 1,500 sculptures depicting religious, mythological, and secular themes. The stepwell represents the pinnacle of stepwell architecture and water management systems. The detailed carvings showcase the Maru-Gurjara architectural style and demonstrate the advanced engineering skills of ancient Gujarat.',
        location: 'Patan',
        type: 'heritage',
        highlights: ['UNESCO World Heritage', '1,500+ sculptures', 'Seven-story stepwell', 'Water management system', 'Maru-Gurjara architecture'],
      ),
    ];
  }
}