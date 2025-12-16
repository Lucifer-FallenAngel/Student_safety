import 'package:flutter/material.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server/gmail.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'profile.dart';

class SOSPage extends StatefulWidget {
  const SOSPage({super.key});

  @override
  State<SOSPage> createState() => _SOSPageState();
}

class _SOSPageState extends State<SOSPage> {
  // 🔴 ADMIN EMAIL
  final String adminEmail = "22u41a4210@diet.edu.in";

  // 🔐 SENDER CREDENTIALS
  final String senderEmail = "vijaykumarchinni24122004@gmail.com";
  final String appPassword = "gjty cyni raag zpgf";

  // 📍 LOCATION HANDLING
  Future<Position> _getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw "Location services are disabled";
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw "Location permission denied";
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  // 🚨 SEND SOS
  Future<void> sendSOS() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final position = await _getLocation();

      final latitude = position.latitude;
      final longitude = position.longitude;

      // 📌 Convert coordinates to address
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);

      Placemark place = placemarks.first;

      String currentAddress =
          "${place.name}, ${place.street}, ${place.locality}, "
          "${place.administrativeArea}, ${place.postalCode}, ${place.country}";

      final mapsLink =
          "https://www.google.com/maps/search/?api=1&query=$latitude,$longitude";

      // 📄 LOAD STUDENT DETAILS
      String studentDetails = """
🚨 SOS EMERGENCY 🚨

👤 Student Details
Name: ${prefs.getString("fullName") ?? ""}
Roll Number: ${prefs.getString("roll") ?? ""}
DOB: ${prefs.getString("dob") ?? ""}
Branch: ${prefs.getString("branch") ?? ""}
Contact: ${prefs.getString("contact") ?? ""}
Address: ${prefs.getString("address") ?? ""}

👨 Father Details
Name: ${prefs.getString("fatherName") ?? ""}
Phone: ${prefs.getString("fatherPhone") ?? ""}
Occupation: ${prefs.getString("fatherOccupation") ?? ""}

👩 Mother Details
Name: ${prefs.getString("motherName") ?? ""}
Phone: ${prefs.getString("motherPhone") ?? ""}
Occupation: ${prefs.getString("motherOccupation") ?? ""}

📍 Live Location
Latitude: $latitude
Longitude: $longitude

🏠 Current Address
$currentAddress

🗺️ Google Maps
$mapsLink
""";

      final smtpServer = gmail(senderEmail, appPassword);

      final message = Message()
        ..from = Address(senderEmail, "Student Safety App")
        ..recipients.add(adminEmail)
        ..subject = "🚨 SOS ALERT - Student Emergency"
        ..text = studentDetails;

      await send(message, smtpServer);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("SOS Sent Successfully"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to send SOS: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // 🎨 UI (UNCHANGED)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // 🔝 TOP BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ProfilePage(),
                        ),
                      );
                    },
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundImage: AssetImage("assets/profile.png"),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    "Student Safety",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),

            const Spacer(),

            // 🔴 SOS BUTTON
            GestureDetector(
              onTap: sendSOS,
              child: Container(
                height: 260,
                width: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.red,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(0.6),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    "SOS",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Tap in case of emergency",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 6),
            const Text(
              "Use this if the power button SOS doesn't work",
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
