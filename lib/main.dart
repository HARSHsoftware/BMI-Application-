import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'op.dart';

import 'Global.dart';

void main() {
  runApp(const BMI());
}

class BMI extends StatefulWidget {
  const BMI({super.key});

  @override
  State<BMI> createState() => _BMIState();
}

class _BMIState extends State<BMI> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: home()),
    );
  }
}

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          colors: [
            Color.fromARGB(255, 8, 68, 118),
            Color.fromARGB(255, 3, 33, 58),
            Color.fromARGB(255, 4, 40, 94),
          ],
        ),
      ),
      child: Column(
        children: [
          Flexible(
            flex: 5, // Added flex ratio
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          "assets/Images/pngimg.com - fitness_PNG68.png",
                        ),

                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Check your Fitness",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 40,
                fontFamily: "FontMain2",
              ),
            ),
          ),

          const SizedBox(height: 10),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Calculate your BMI and understand your body better\nKnow your numbers—stay ahead of your health",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontFamily: "FontMain",
                fontSize: 20,
              ),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            flex: 6,

            child: Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
              ),

              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      "Your body is more than just a number, but understanding that number is the first step toward balance. BMI isn't about judgment—it's about awareness. With every calculation, you gain insight into your health, your habits, and your potential. Let this be your starting point, not your limit. Because wellness begins with knowing where you stand",
                      textAlign: TextAlign.justify,
                      style: const TextStyle(
                        letterSpacing: 1,
                        fontFamily: "FontMain2",
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color.fromARGB(255, 8, 68, 118),
                      ),
                    ),
                    const SizedBox(height: 50),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextField(
                        keyboardType: TextInputType.name,
                        controller: naam,
                        decoration: const InputDecoration(
                          hintText: "Enter Your Name",
                          hintStyle: TextStyle(fontWeight: FontWeight.w700),
                          prefixIcon: Icon(
                            Icons.person_2_sharp,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 50),

                    SizedBox(
                      width: 150,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            8,
                            68,
                            118,
                          ),
                          foregroundColor: Colors.white,
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          if (naam.text != "" && naam.text.length <= 11) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    bmidata(userName: naam.text),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Please enter your name to continue \n Dont Enter More than 11  Words",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                backgroundColor: Colors.red,
                                duration: Duration(seconds: 5),
                              ),
                            );
                          }
                        },

                        child: const Text(
                          "Let's Check",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
