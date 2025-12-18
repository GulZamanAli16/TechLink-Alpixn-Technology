import 'package:flutter/material.dart';
import 'package:techlink/Screens/ready_screen.dart';

class AddphotoScreen extends StatefulWidget {
  const AddphotoScreen({super.key});

  @override
  State<AddphotoScreen> createState() =>
      _UploadProfilePhotoScreenState();
}

class _UploadProfilePhotoScreenState extends State<AddphotoScreen> {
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
                child: Icon(Icons.image_outlined, color: Colors.black),
              ),

              const SizedBox(height: 16),

              /// Title
              const Text(
                "Upload your profile photo",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              /// Image Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 6,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  return _imagePlaceholder();
                },
              ),

              const SizedBox(height: 12),

              /// Helper Text
              const Text(
                "Tap to edit; drag to reorder\n3 is required",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 16),

              /// Info Card
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.wb_sunny_outlined, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: RichText(
                        text: const TextSpan(
                          style: TextStyle(color: Colors.black),
                          children: [
                            TextSpan(text: "Not sure which photos to use?\n"),
                            TextSpan(
                              text: "See what works ",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            TextSpan(
                              text: "based on research.",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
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
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ReadyScreen()));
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

  /// Image Placeholder Widget
  Widget _imagePlaceholder() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFF6EA),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.image, size: 32, color: Colors.grey.shade400),
          Positioned(
            bottom: 8,
            right: 8,
            child: CircleAvatar(
              radius: 12,
              backgroundColor: Colors.black,
              child: Icon(Icons.add, size: 16, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
