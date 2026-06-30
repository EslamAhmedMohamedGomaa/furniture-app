import 'package:flutter/material.dart';
import 'package:furniture/widgets/customtext.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        height: 52,
        width: 362,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey),
        ),
        child: Row(
          children: [
            const SizedBox(width: 10),
            const Icon(Icons.search, color: Colors.grey),
            const SizedBox(width: 10),
            Customtext(
              fontsize: 16,
              text: 'Search furniture',
              color: Colors.grey,
            ),
            SizedBox(width: 110),
            Image.asset("lib/images/Icon.png"),
          ],
        ),
      ),
    );
  }
}
