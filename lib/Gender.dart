import 'package:flutter/material.dart';
import 'Age.dart';
import 'fitnessgoal.dart';

class Gender extends StatefulWidget {
  final String selectedGender;
  const Gender({super.key, required this.selectedGender});

  @override
  State<Gender> createState() => _GenderState();
}

class _GenderState extends State<Gender> {
  String? gender;

  @override
  void initState() {
    gender = widget.selectedGender;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Assessment'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Title
            const Text(
              "Select Your Gender",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),

            const SizedBox(height: 30),

            // MALE CARD
            genderCard(
              image: 'assets/images/man.png',
              title: "Male",
              value: "male",
            ),

            const SizedBox(height: 20),

            // FEMALE CARD
            genderCard(
              image: 'assets/images/woman.png',
              title: "Female",
              value: "female",
            ),

            const Spacer(),

            // NEXT BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (gender != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FitnessGoalScreen(),
                      ),
                    );
                  }
                },
                child: const Text("Continue", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // CUSTOM CARD WIDGET
  Widget genderCard({
    required String image,
    required String title,
    required String value,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          gender = value;
        });
      },
      child: Container(
        height: 170,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: gender == value ? Colors.orange : Colors.grey.shade300,
            width: 2,
          ),
          image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
        ),

        child: Stack(
          children: [
            // DARK OVERLAY
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Colors.black.withOpacity(0.25),
              ),
            ),

            // RADIO BUTTON (BOTTOM LEFT)
            Positioned(
              bottom: 12,
              left: 12,
              child: Row(
                children: [
                  Radio(
                    value: value,
                    groupValue: gender,
                    activeColor: Colors.orange,
                    onChanged: (val) {
                      setState(() {
                        gender = val.toString();
                      });
                    },
                  ),

                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
