import 'package:flutter/material.dart';
import 'package:techlink/Screens/address_screen.dart';

class BirthdayScreen extends StatelessWidget {
  const BirthdayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xFFFFB703),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.cake,
                  color: Colors.black,
                  size: 26,
                ),
              ),

              const SizedBox(height: 24),

              // Title
              const Text(
                "What’s your Date of Birth?",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              // Labels
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Date', style: TextStyle(color: Colors.black54)),
                  Text('Month', style: TextStyle(color: Colors.black54)),
                  Text('Year', style: TextStyle(color: Colors.black54)),
                ],
              ),

              const SizedBox(height: 6),

              // Date / Month / Year fields
              Row(
                children: [
                  _dobField(hint: ''),
                  const SizedBox(width: 12),
                  _dobField(hint: ''),
                  const SizedBox(width: 12),
                  _dobField(hint: ''),
                ],
              ),

              const Spacer(),

              // Bottom controls
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Back',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 14,
                      ),
                    ),
                  ),

                  // Next arrow
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>AddressScreen()));
                    },
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(16),
                      backgroundColor: const Color(0xFFFFB703),
                    ),
                    child: const Icon(
                      Icons.chevron_right,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ],
              ),

              // Invisible field to force numeric keyboard
              const Opacity(
                opacity: 0,
                child: TextField(
                  keyboardType: TextInputType.number,
                  autofocus: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // DOB input field widget
  static Expanded _dobField({required String hint}) {
    return Expanded(
      child: TextField(
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
            const BorderSide(color: Color(0xFFFFB703), width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
            const BorderSide(color: Color(0xFFFFB703), width: 2),
          ),
        ),
      ),
    );
  }
}
