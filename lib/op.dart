import 'package:flutter/material.dart';
import 'Global.dart';
import 'package:flutter/cupertino.dart';

class bmidata extends StatefulWidget {
  final String userName;

  const bmidata({super.key, required this.userName});

  @override
  State<bmidata> createState() => _bmidataState();
}

class _bmidataState extends State<bmidata> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 8, 68, 118),
              Color.fromARGB(255, 3, 33, 58),
              Color.fromARGB(255, 4, 40, 94),
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Greeting Row
              Padding(
                padding: const EdgeInsets.only(top: 50, left: 30),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Hii ",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "FontMain",
                        fontSize: 100,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 45),
                      child: Text(
                        widget.userName,
                        style: TextStyle(
                          fontFamily: "FontMain2",
                          fontSize: 50,
                          color: Colors.green[300],
                          decoration: TextDecoration.none,
                          wordSpacing: 10,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Card(
                    child: Container(
                      height: 200,
                      width: 190,
                      child: Column(
                        children: [
                          Text(
                            "$feetdata",
                            style: const TextStyle(
                              fontSize: 90,
                              color: Colors.green,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    feetdata++;
                                  });
                                },
                                icon: const Icon(
                                  Icons.add,
                                  color: Colors.green,
                                  size: 50,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    if (feetdata > 0) feetdata--;
                                  });
                                },
                                icon: const Icon(
                                  Icons.remove,
                                  color: Colors.green,
                                  size: 50,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Card(
                    child: Container(
                      height: 200,
                      width: 190,
                      child: Column(
                        children: [
                          Text(
                            "$inchdata",
                            style: const TextStyle(
                              fontSize: 90,
                              color: Colors.green,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    inchdata++;
                                  });
                                },
                                icon: const Icon(
                                  Icons.add,
                                  color: Colors.green,
                                  size: 50,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    if (inchdata > 0) inchdata--;
                                  });
                                },
                                icon: const Icon(
                                  Icons.remove,
                                  color: Colors.green,
                                  size: 50,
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

              // Labels
              Container(
                height: 50,
                width: MediaQuery.of(context).size.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    Row(
                      children: [
                        Icon(
                          Icons.keyboard_double_arrow_up_sharp,
                          color: Colors.white,
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Feet",
                          style: TextStyle(color: Colors.white, fontSize: 30),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.line_weight, color: Colors.white),
                        SizedBox(width: 10),
                        Text(
                          "Inch ",
                          style: TextStyle(color: Colors.white, fontSize: 30),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                ),
                height: 200,
                width: MediaQuery.of(context).size.width,
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      "Weight",
                      style: TextStyle(color: Colors.green, fontSize: 40),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: 300,
                      height: 80,
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller: wt,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 255, 255, 255),
                              width: 2,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(
                              color: Colors.white,
                              width: 3,
                            ),
                          ),
                          hintText: "Your Weight",
                          hintStyle: const TextStyle(
                            fontFamily: "FontMain2",
                            color: Colors.white,
                            wordSpacing: 10,
                            letterSpacing: 5,
                            fontSize: 30,
                          ),
                          suffix: Image.asset(
                            "assets/Images/kilogram-weight-silhouette-icon-with-simple-and-modern-design-free-png.webp",
                            width: 50,
                            height: 20,
                            fit: BoxFit.cover,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Button
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: FloatingActionButton(
                    backgroundColor: Colors.white,
                    onPressed: () {
                      int? weight = int.tryParse(wt.text);
                      int totalInches = (feetdata * 12) + inchdata;
                      double heightInMeters = totalInches * 2.54 / 100;

                      if (feetdata > 0 &&
                          inchdata >= 0 &&
                          weight != null &&
                          weight > 0 &&
                          heightInMeters > 0) {
                        double bmi = weight / (heightInMeters * heightInMeters);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NextPage(
                              bmiResult: bmi,
                              userName: widget.userName,
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Enter valid numbers"),
                            backgroundColor: Colors.red,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    },
                    child: const Text(
                      "Lets Calculate",
                      style: TextStyle(
                        fontFamily: "FontMain2",
                        fontSize: 30,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20), // Added extra space at bottom
            ],
          ),
        ),
      ),
    );
  }
}

class NextPage extends StatelessWidget {
  final double bmiResult;
  final String userName;

  const NextPage({super.key, required this.bmiResult, required this.userName});

  String getBmiCategory(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal weight";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }

  Color getBmiColor(double bmi) {
    if (bmi < 18.5) return Colors.blue;
    if (bmi < 25) return Colors.green;
    if (bmi < 30) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 8, 68, 118),
              Color.fromARGB(255, 3, 33, 58),
              Color.fromARGB(255, 4, 40, 94),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Text(
              "Hii, $userName",
              style: const TextStyle(
                color: Colors.white,
                fontFamily: "FontMain",
                fontSize: 40,
              ),
            ),
            const SizedBox(height: 80),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              elevation: 10,
              child: Container(
                padding: const EdgeInsets.all(30),
                height: 200,
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      bmiResult.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.bold,
                        color: getBmiColor(bmiResult),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      getBmiCategory(bmiResult),
                      style: TextStyle(
                        fontSize: 24,
                        color: getBmiColor(bmiResult),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 80),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 20,
                  ),
                  minimumSize: const Size(double.infinity, 60),
                ),
                child: const Text(
                  "Back to Calculator",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
