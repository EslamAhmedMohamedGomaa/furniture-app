import 'package:flutter/material.dart';
import 'package:furniture/pages/confirming.dart';

import 'package:furniture/widgets/customtext.dart';
import 'package:gap/gap.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({
    super.key,
    required this.image,
    required this.rate,
    required this.title,
    required this.description,
    required this.price,
  });
  final String image;
  final String rate;
  final String title;
  final String description;
  final String price;

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

int selecting = 0;
int count = 0;
double price = 0;
List<Color> colors = [
  Color.fromARGB(255, 5, 8, 8),
  Color(0xff626060),
  Color(0xffff3434),
];

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xff3E3E3E3),
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Image.asset("lib/images/Group 7.png", width: 40),
            ),
            Gap(220),
            Image.asset("lib/images/Icon.png", width: 40),
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 428,
            height: 360,
            decoration: BoxDecoration(color: Color(0xff3E3E3E3)),
            child: Stack(
              children: [
                Positioned(
                  left: 60,
                  top: 60,
                  child: Image.asset(widget.image, width: 230),
                ),
              ],
            ),
          ),
          Gap(10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                Customtext(
                  text: widget.title,
                  color: Colors.black,
                  fontsize: 17,
                ),
                Gap(155),
                Container(
                  width: 40,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 10),
                      Text(
                        widget.rate,
                        style: TextStyle(color: Colors.orange, fontSize: 10),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Customtext(
              text: widget.description,
              color: Colors.grey,
              fontsize: 15,
            ),
          ),
          Gap(10),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(
              "it is very suitable ,comfortable ,there is three types of it  and won,t be expensive, ther is three colors and three size",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
          Gap(10),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Row(
              children: [
                Image.asset(width: 40, "lib/images/Rectangle 38.png"),
                Gap(10),
                Image.asset(width: 40, "lib/images/Rectangle 37.png"),
                Gap(10),
                Image.asset(width: 40, "lib/images/Rectangle 36.png"),
              ],
            ),
          ),
          Gap(10),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Row(
              children: [
                Customtext(text: "color", color: Colors.black, fontsize: 15),
                Row(
                  children: List.generate(colors.length, (int) {
                    final isselect = selecting == int;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selecting = int;
                        });
                      },
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                        margin: EdgeInsets.symmetric(horizontal: 5),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isselect
                                ? colors[int].withOpacity(.6)
                                : Colors.transparent,
                            width: isselect ? 3 : 0,
                          ),
                        ),
                        child: Container(
                          height: 24,
                          width: 24,
                          decoration: BoxDecoration(
                            color: colors[int],
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                Gap(50),
                Container(
                  width: 80,
                  height: 20,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              if (count >= 0) {
                                count++;
                                price = count * 200;
                              }
                            });
                          },

                          child: Text(
                            "+",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                      Text("$count", style: TextStyle(color: Colors.black)),
                      Padding(
                        padding: const EdgeInsets.only(right: 9),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              if (count > 0) {
                                count--;
                                price = count * 200;
                              }
                            });
                          },
                          child: Text(
                            "-",
                            style: TextStyle(color: Colors.black, fontSize: 22),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return Confirming();
                    },
                  ),
                );
              },
              child: Container(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 80),
                    child: Row(
                      children: [
                        Text(
                          'Get card ',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 255, 255, 255),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Gap(20),
                        Text(
                          "$price",
                          style: TextStyle(
                            fontSize: 15,
                            color: Color.fromARGB(255, 255, 255, 255),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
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
