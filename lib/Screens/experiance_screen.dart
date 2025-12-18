import 'package:flutter/material.dart';
import 'package:techlink/Screens/skills_screen.dart';

class ExperianceScreen extends StatefulWidget {
  const ExperianceScreen({super.key});

  @override
  State<ExperianceScreen> createState() =>
      _ExperienceLevelScreenState();
}

class _ExperienceLevelScreenState extends State<ExperianceScreen> {
  String selectedLevel = 'Fresher';
  bool visibleOnProfile = true;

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
                  Icons.work_outline,
                  color: Colors.black,
                  size: 26,
                ),
              ),

              const SizedBox(height: 24),

              // Title
              const Text(
                "What’s your current\nexperience level?",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              // Options
              _radioTile('Fresher'),
              const Divider(height: 1),
              _radioTile('Intermediate'),
              const Divider(height: 1),
              _radioTile('Expert'),
              const Divider(height: 1),

              const Spacer(),

              // Visible + feedback row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: visibleOnProfile,
                        activeColor: const Color(0xFFFFB703),
                        onChanged: (value) {
                          setState(() {
                            visibleOnProfile = value!;
                          });
                        },
                      ),
                      const Text(
                        'Visible on profile',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Get feedback',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Bottom controls
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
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
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>SkillsScreen()));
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
            ],
          ),
        ),
      ),
    );
  }

  // Radio tile widget
  Widget _radioTile(String title) {
    return RadioListTile<String>(
      value: title,
      groupValue: selectedLevel,
      activeColor: const Color(0xFFFFB703),
      title: Text(
        title,
        style: const TextStyle(fontSize: 15),
      ),
      onChanged: (value) {
        setState(() {
          selectedLevel = value!;
        });
      },
    );
  }
}
