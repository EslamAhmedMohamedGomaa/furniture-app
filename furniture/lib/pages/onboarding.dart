import 'package:flutter/material.dart';
import 'package:furniture/pages/homepage.dart';
import 'package:furniture/widgets/customtext.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('lib/images/unsplash_FkKClUPUURU.png'),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Customtext(
              fontsize: 15,
              text: 'Enjoy Your Online \n Shopping.',
              color: Color.fromARGB(255, 0, 0, 0),
            ),
          ),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Customtext(
              fontsize: 15,
              text:
                  'Browser through all categories and shop the best furniture  for your dream house.',
              color: Color(0xff676767),
            ),
          ),
          SizedBox(height: 5),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Homepage()),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                child: Center(
                  child: Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color.fromARGB(255, 255, 255, 255),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                height: 54,
                width: 370,
                decoration: BoxDecoration(
                  color: Color(0xff2C4939),
                  borderRadius: BorderRadius.all(Radius.circular(30)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
