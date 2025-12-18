import 'package:flutter/material.dart';
import 'package:techlink/Screens/addphoto_screen.dart';

class JourneyScreen extends StatelessWidget {
  const JourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF2DC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Top Icon
              CircleAvatar(
                radius: 22,
                backgroundColor: Colors.orange,
                child: Icon(Icons.timeline, color: Colors.black),
              ),

              const SizedBox(height: 16),

              /// Title
              const Text(
                "When did you start your\nprofessional journey?",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              /// Month & Year Inputs
              Row(
                children: [
                  Expanded(
                    child: _buildInputField(label: "Month"),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildInputField(label: "Year"),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              /// Helper Text
              const Text(
                "This helps match you with relevant\nopportunities.",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),

              const Spacer(),

              /// Bottom Navigation
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Back", style: TextStyle(color: Colors.black),),
                  ),
                  FloatingActionButton(
                    shape: const CircleBorder(),
                    backgroundColor: const Color(0xFFFFB703),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>AddphotoScreen()));
                    },
                    child: const Icon(Icons.chevron_right, color: Colors.white,),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Reusable Input Field
  Widget _buildInputField({required String label}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 6),
        TextField(
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.orange,
                width: 1.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.orange,
                width: 2,
              ),
            ),
          ),
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }
}
