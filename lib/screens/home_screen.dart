import 'package:flutter/material.dart';

class PetShowApp extends StatelessWidget {
  const PetShowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '4-PAWS',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        fontFamily: 'Roboto',
      ),
      home: const PetShowScreen(),
    );
  }
}

class PetShowScreen extends StatelessWidget {
  const PetShowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.0,
        title: const Text(
          '4-PAWS',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 16),
          Icon(Icons.add, color: Colors.black),
          SizedBox(width: 16),
          Icon(Icons.notifications_outlined, color: Colors.black),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pet Show Banner
            Container(
              color: Colors.lightBlue.shade100,
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Image.network(
                      'https://via.placeholder.com/150/87CEEB/FFFFFF?Text=Pet%20Show%20Image', // Placeholder image
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pets Show',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text('16-May, 06:00PM'),
                        Text('Join us at Park Venus'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Nearby You Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Nearby you',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle view more
                    },
                    child: const Text('View more', style: TextStyle(color: Colors.grey)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _buildEventCard(
              image: 'https://via.placeholder.com/100/ADD8E6/FFFFFF?Text=Nearby',
              petName: '(Pet name)',
              dateTime: 'date/time',
              location: '(location)',
              postedBy: '(Posted by: owner name)',
              color: Colors.lightBlue.shade50,
            ),
            const SizedBox(height: 16),

            // Dogs Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Dogs',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle view more
                    },
                    child: const Text('View more', style: TextStyle(color: Colors.grey)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _buildDogEventCard(
              image: 'https://via.placeholder.com/100/F08080/FFFFFF?Text=Dog1',
              petName: 'Lucci',
              dateTime: '14-May, 06:30PM',
              location: '2464 Royal Ln, Mesa,\nNew Jersey 45463',
              postedBy: 'Posted by: Wade Weber',
              color: Colors.orange.shade100,
            ),
            const SizedBox(height: 8),
            _buildDogEventCard(
              image: 'https://via.placeholder.com/100/FFA07A/FFFFFF?Text=Dog2',
              petName: 'Bella',
              dateTime: '15-May, 06:00PM',
              location: '1901 Thornridge Cir,\nShiloh, Hawaii 81063',
              postedBy: 'Posted by: Ronald Richards',
              color: Colors.orange.shade100,
            ),
            const SizedBox(height: 8),
            _buildEventCard(
              image: 'https://via.placeholder.com/100/ADD8E6/FFFFFF?Text=DogEvent',
              petName: '(Pet name)',
              dateTime: 'date/time',
              location: '(location)',
              postedBy: '(Posted by: owner name)',
              color: Colors.orange.shade100,
            ),
            const SizedBox(height: 16),

            // Cats Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Cats',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle view more
                    },
                    child: const Text('View more', style: TextStyle(color: Colors.grey)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _buildCatEventCard(
              image: 'https://via.placeholder.com/100/FFDAB9/FFFFFF?Text=Cat1',
              petName: 'Neko',
              dateTime: '14-May, 06:30PM',
              location: '4517 W. Gray St. Utica,\nPennsylvania 57890',
              postedBy: 'Posted by: Darrell Steward',
              color: Colors.lightBlue.shade50,
            ),
            const SizedBox(height: 8),
            _buildCatEventCard(
              image: 'https://via.placeholder.com/100/D3D3D3/FFFFFF?Text=Cat2',
              petName: 'Luna',
              dateTime: '15-May, 06:00PM',
              location: '6391 Elgin St. Celina,\nDelaware 10299',
              postedBy: 'Posted by: Cody Fisher',
              color: Colors.lightBlue.shade50,
            ),
            const SizedBox(height: 8),
            _buildEventCard(
              image: 'https://via.placeholder.com/100/ADD8E6/FFFFFF?Text=CatEvent',
              petName: '(Pet name)',
              dateTime: 'date/time',
              location: '(location)',
              postedBy: '(Posted by: owner name)',
              color: Colors.lightBlue.shade50,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: 'Schedule'),
          BottomNavigationBarItem(icon: Icon(Icons.pets_outlined), label: 'Pets'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
        selectedItemColor: Colors.blueGrey,
        unselectedItemColor: Colors.grey,
      ),
    );
  }

  Widget _buildEventCard({
    required String image,
    required String petName,
    required String dateTime,
    required String location,
    required String postedBy,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(image),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      petName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(dateTime),
                    Text(location),
                    Text(
                      postedBy,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDogEventCard({
    required String image,
    required String petName,
    required String dateTime,
    required String location,
    required String postedBy,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(image),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      petName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(dateTime),
                    Text(location),
                    Text(
                      postedBy,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCatEventCard({
    required String image,
    required String petName,
    required String dateTime,
    required String location,
    required String postedBy,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 80,
                height: 80,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    image,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      petName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(dateTime),
                    Text(location),
                    Text(
                      postedBy,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}