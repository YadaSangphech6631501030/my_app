import 'package:flutter/material.dart';

const Color bgColor = Color(0xFF202020);
const Color primaryColor = Color(0xFFFFBD73);

class Week06Ass1 extends StatelessWidget {
  const Week06Ass1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image section
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.45,
              child: Image.asset(
                'assets/images/baking.jpg',
                fit: BoxFit.cover,
              ),
            ),
            // Form section
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.55,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Sign in / Sign up
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            debugPrint("Go to Sign In");
                          },
                          child: const Text(
                            "SIGN IN",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            debugPrint("Go to Sign Up");
                          },
                          child: Text(
                            "SIGN UP",
                            style: TextStyle(
                              color: primaryColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    // Email field
                    TextField(
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.alternate_email, color: primaryColor),
                        hintText: "Email Address",
                        hintStyle: const TextStyle(color: Colors.white54),
                        enabledBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white54),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Password field
                    TextField(
                      obscureText: true,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock_open, color: primaryColor),
                        hintText: "Password",
                        hintStyle: const TextStyle(color: Colors.white54),
                        enabledBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white54),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Bottom row with icons + button
                    Row(
                      children: [
                        // Mobile icon with white border
                        ClipOval(
                          child: Material(
                            color: bgColor,
                            child: InkWell(
                              onTap: () {
                                debugPrint("Mobile icon pressed");
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.grey, width: 2),
                                ),
                                child: const Icon(Icons.adb_sharp, color: Colors.grey, size: 30),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        // Chat icon with white border
                        ClipOval(
                          child: Material(
                            color: bgColor,
                            child: InkWell(
                              onTap: () {
                                debugPrint("Chat icon pressed");
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.grey, width: 2),
                                ),
                                child: const Icon(Icons.chat, color: Colors.grey, size: 30),
                              ),
                            ),
                          ),
                        ),
                        const Spacer(),
                        ClipOval(
                          child: Material(
                            color: primaryColor,
                            child: InkWell(
                              splashColor: Colors.grey,
                              onTap: () {
                                debugPrint("Arrow button pressed");
                              },
                              child: const SizedBox(
                                width: 50,
                                height: 50,
                                child: Icon(Icons.arrow_forward, color: Colors.black),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
