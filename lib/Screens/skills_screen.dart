import 'package:flutter/material.dart';
import 'package:techlink/Screens/work_screen.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  final List<String> skills = [
    "Java",
    "React",
    "Python",
    "UI/UX Design",
    "Node.js",
    "Figma",
  ];

  final Set<String> selectedSkills = {};
  bool visibleOnProfile = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF6EA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Icon
              CircleAvatar(
                radius: 22,
                backgroundColor: Colors.orange,
                child: Icon(Icons.psychology, color: Colors.black),
              ),
              const SizedBox(height: 16),

              /// Title
              const Text(
                "What are your top skills or tech stack?",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              /// Search Field
              TextField(
                decoration: InputDecoration(
                  hintText: "Search & multi-select chips",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// Chips
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: skills.map((skill) {
                  final isSelected = selectedSkills.contains(skill);
                  return FilterChip(
                    label: Text(skill),
                    selected: isSelected,
                    selectedColor: Colors.orange.shade200,
                    checkmarkColor: Colors.black,
                    onSelected: (value) {
                      setState(() {
                        value
                            ? selectedSkills.add(skill)
                            : selectedSkills.remove(skill);
                      });
                    },
                  );
                }).toList(),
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
                        onChanged: (val) {
                          setState(() {
                            visibleOnProfile = val ?? true;
                          });
                        },
                      ),
                      const Text("Visible on profile"),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Get feedback", style: TextStyle(color: Colors.black),),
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
                    child: const Text("Back", style: TextStyle(color: Colors.black),),
                  ),
                  FloatingActionButton(
                    shape: const CircleBorder(),
                    backgroundColor: const Color(0xFFFFB703),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>WorkScreen()));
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
}
