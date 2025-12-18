import 'package:flutter/material.dart';
import 'package:techlink/Screens/journey_screen.dart';

class WorkScreen extends StatefulWidget {
  const WorkScreen({super.key});

  @override
  State<WorkScreen> createState() =>
      _LocationPreferenceScreenState();
}

class _LocationPreferenceScreenState extends State<WorkScreen> {
  String selectedOption = "Remote";
  bool visibleOnProfile = true;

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
                child: Icon(Icons.work_outline, color: Colors.black),
              ),

              const SizedBox(height: 16),

              /// Title
              const Text(
                "Where are you based or\nprefer to work from?",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              /// Radio Options
              _buildRadioTile("Remote"),
              _buildRadioTile("Hybrid"),
              _buildRadioTile("On-site"),

              const SizedBox(height: 20),

              /// City Input
              const Text(
                "Enter city or country",
                style: TextStyle(color: Colors.grey),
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
              ),

              const Spacer(),

              /// Bottom Options
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: visibleOnProfile,
                        activeColor: Colors.orange,
                        onChanged: (value) {
                          setState(() {
                            visibleOnProfile = value ?? true;
                          });
                        },
                      ),
                      const Text("Visible on profile"),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Get feedback" , style: TextStyle(color: Colors.black),),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              /// Navigation Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Back" , style: TextStyle(color: Colors.black),),
                  ),
                  FloatingActionButton(
                    shape: const CircleBorder(),
                    backgroundColor: const Color(0xFFFFB703),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>JourneyScreen()));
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

  Widget _buildRadioTile(String value) {
    return Column(
      children: [
        RadioListTile<String>(
          value: value,
          groupValue: selectedOption,
          activeColor: Colors.orange,
          contentPadding: EdgeInsets.zero,
          title: Text(value),
          onChanged: (val) {
            setState(() {
              selectedOption = val!;
            });
          },
        ),
        const Divider(height: 1),
      ],
    );
  }
}
