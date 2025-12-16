import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'SOS.dart';

class DetailEntry extends StatefulWidget {
  const DetailEntry({super.key});

  @override
  State<DetailEntry> createState() => _DetailEntryState();
}

class _DetailEntryState extends State<DetailEntry> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController rollController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  final TextEditingController fatherNameController = TextEditingController();
  final TextEditingController fatherPhoneController = TextEditingController();
  final TextEditingController fatherOccupationController =
      TextEditingController();

  final TextEditingController motherNameController = TextEditingController();
  final TextEditingController motherPhoneController = TextEditingController();
  final TextEditingController motherOccupationController =
      TextEditingController();

  String selectedBranch = "CSM";

  final List<String> branches = [
    "CSM",
    "CSD",
    "CSE",
    "EEE",
    "ECE",
    "Civil"
  ];

  // 📅 Date Picker
  Future<void> selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2005),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        dobController.text =
            "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  // 🎨 Common Decoration
  InputDecoration fieldDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  // 💾 Save Data Locally
  Future<void> saveDetails() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("fullName", fullNameController.text);
    await prefs.setString("roll", rollController.text);
    await prefs.setString("dob", dobController.text);
    await prefs.setString("branch", selectedBranch);
    await prefs.setString("contact", contactController.text);
    await prefs.setString("address", addressController.text);

    await prefs.setString("fatherName", fatherNameController.text);
    await prefs.setString("fatherPhone", fatherPhoneController.text);
    await prefs.setString("fatherOccupation", fatherOccupationController.text);

    await prefs.setString("motherName", motherNameController.text);
    await prefs.setString("motherPhone", motherPhoneController.text);
    await prefs.setString("motherOccupation", motherOccupationController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Complete Your Profile"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // 👤 Profile Photo
              Stack(
                children: [
                  const CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.school, size: 50, color: Colors.white),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: IconButton(
                        icon: const Icon(Icons.camera_alt,
                            color: Colors.white),
                        onPressed: () {},
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: fullNameController,
                decoration: fieldDecoration("Full Name", Icons.person),
              ),

              const SizedBox(height: 12),
              TextFormField(
                controller: rollController,
                decoration: fieldDecoration("Roll Number", Icons.badge),
              ),

              const SizedBox(height: 12),
              TextFormField(
                controller: dobController,
                readOnly: true,
                onTap: selectDate,
                decoration:
                    fieldDecoration("Date of Birth", Icons.calendar_today),
              ),

              const SizedBox(height: 12),
              DropdownButtonFormField(
                value: selectedBranch,
                decoration:
                    fieldDecoration("Branch / Department", Icons.apartment),
                items: branches
                    .map(
                      (branch) => DropdownMenuItem(
                        value: branch,
                        child: Text(branch),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedBranch = value!;
                  });
                },
              ),

              const SizedBox(height: 12),
              TextFormField(
                controller: contactController,
                keyboardType: TextInputType.phone,
                decoration:
                    fieldDecoration("Contact Number", Icons.phone),
              ),

              const SizedBox(height: 12),
              TextFormField(
                controller: addressController,
                decoration:
                    fieldDecoration("Address", Icons.location_on),
              ),

              const SizedBox(height: 20),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Father Details",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 8),
              TextFormField(
                controller: fatherNameController,
                decoration:
                    fieldDecoration("Father Name", Icons.person),
              ),

              const SizedBox(height: 12),
              TextFormField(
                controller: fatherPhoneController,
                keyboardType: TextInputType.phone,
                decoration:
                    fieldDecoration("Father Phone Number", Icons.phone),
              ),

              const SizedBox(height: 12),
              TextFormField(
                controller: fatherOccupationController,
                decoration:
                    fieldDecoration("Father Occupation", Icons.work),
              ),

              const SizedBox(height: 20),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Mother Details",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 8),
              TextFormField(
                controller: motherNameController,
                decoration:
                    fieldDecoration("Mother Name", Icons.person),
              ),

              const SizedBox(height: 12),
              TextFormField(
                controller: motherPhoneController,
                keyboardType: TextInputType.phone,
                decoration:
                    fieldDecoration("Mother Phone Number", Icons.phone),
              ),

              const SizedBox(height: 12),
              TextFormField(
                controller: motherOccupationController,
                decoration:
                    fieldDecoration("Mother Occupation", Icons.work),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () async {
                    await saveDetails();

                    // ✅ MARK USER AS LOGGED IN
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool("isLoggedIn", true);

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SOSPage(),
                      ),
                    );
                  },

                  child: const Text(
                    "Save & Continue",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
