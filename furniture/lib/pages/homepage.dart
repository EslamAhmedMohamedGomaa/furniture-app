import 'package:flutter/material.dart';
import 'package:furniture/models/bestseller.dart';
import 'package:furniture/models/chairs.dart';
import 'package:furniture/pages/product_details.dart';
import 'package:furniture/widgets/custom_card.dart';
import 'package:furniture/widgets/customtext.dart';
import 'package:furniture/widgets/search.dart';
import 'package:furniture/widgets/selling_card.dart';
import 'package:gap/gap.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

List<String> names = ['All', 'cliboard', 'tables', 'chairs', 'Beds'];
int selectedIndex = 0;

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Customtext(
                fontsize: 18,
                text: 'Discover the best\n furniture ',
                color: Colors.black,
              ),
              Container(
                height: 54,
                width: 54,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Image.asset('lib/images/Ellipse 1.png'),
              ),
            ],
          ),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Search(),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Customtext(
              fontsize: 18,
              text: 'Categories',
              color: Colors.black,
            ),
          ),
          Gap(10),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                bool isSelected = selectedIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 400),
                    height: 40,
                    width: 105,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: isSelected ? Color(0xff416954) : Colors.grey[200],
                    ),
                    child: Center(
                      child: Text(
                        names[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                );
              },
              separatorBuilder: (context, int index) => SizedBox(width: 15),
              itemCount: names.length,
            ),
          ),
          Gap(10),
          SizedBox(
            height: 300,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: tables.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return ProductDetails(
                            image: tables[index].image,
                            rate: tables[index].rate,
                            title: tables[index].title,
                            description: tables[index].description,
                            price: tables[index].price,
                          );
                        },
                      ),
                    );
                  },
                  child: CustomCard(
                    image: tables[index].image,
                    rate: tables[index].rate,
                    title: tables[index].title,
                    description: tables[index].description,
                    price: tables[index].price,
                  ),
                );
              },
              separatorBuilder: (context, int index) => SizedBox(width: 15),
            ),
          ),
          Gap(10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Customtext(
              text: "Best seller",
              color: Colors.green,
              fontsize: 20,
            ),
          ),
          Gap(10),
          SizedBox(
            height: 115,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return ProductDetails(
                            image: seller[index].image,
                            rate: seller[index].rate,
                            title: seller[index].title,
                            description: seller[index].description,
                            price: seller[index].price,
                          );
                        },
                      ),
                    );
                  },
                  child: SellingCard(
                    image: seller[index].image,
                    rate: seller[index].rate,
                    title: seller[index].title,
                    description: seller[index].description,
                    price: seller[index].price,
                  ),
                );
              },
              separatorBuilder: (context, int index) => SizedBox(width: 15),
              itemCount: seller.length,
            ),
          ),
        ],
      ),
    );
  }
}
