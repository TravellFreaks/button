import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SimpleUserApp(),
    ));

class SimpleUserApp extends StatefulWidget {
  const SimpleUserApp({super.key});
  @override
  State<SimpleUserApp> createState() => _SimpleUserAppState();
}

class _SimpleUserAppState extends State<SimpleUserApp> {
  // Variables to store user data
  String name = "Loading...";
  String email = "";
  String imageUrl = "";
  bool isLoading = false;

  // Function to fetch data from Random User API
  Future<void> getUser() async {
    setState(() => isLoading = true);
    try {
      final response = await http.get(Uri.parse('https://randomuser.me/api/'));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        var user = data['results'][0];
        setState(() {
          name = "${user['name']['first']} ${user['name']['last']}";
          email = user['email'];
          imageUrl = user['picture']['large'];
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        name = "Error loading user";
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getUser(); // Fetch initial user on startup
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // Background to make card visible
      appBar: AppBar(
        title: const Text("User Profile Card"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min, // Centers content vertically
          children: [
            // THE CARD: Contains Image and Text
            isLoading
                ? const CircularProgressIndicator()
                : Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    margin: const EdgeInsets.symmetric(horizontal: 25),
                    child: Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        children: [
                          // Square Image with slight rounding
                          if (imageUrl.isNotEmpty)
                            Container(
                              width: 150,
                              height: 150,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                image: DecorationImage(
                                  image: NetworkImage(imageUrl),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          const SizedBox(height: 25),
                          // Labeled Name
                          Text(
                            "Name: $name",
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 10),
                          // Labeled Gmail
                          Text(
                            "Gmail: $email",
                            style: const TextStyle(
                                fontSize: 16, color: Colors.blueGrey),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),

            const SizedBox(height: 30), // Space between Card and Button

            // THE SQUARE BUTTON: Outside the Card
            ElevatedButton(
              onPressed: getUser,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2), // Makes it square
                ),
              ),
              child: const Text("Next User"),
            ),
          ],
        ),
      ),
    );
  }
}