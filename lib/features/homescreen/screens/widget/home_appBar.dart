import 'package:elite_shop/features/homescreen/screens/widget/appBar.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EHomeAppBar extends StatelessWidget {
  const EHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return EAppBar(
      backgroundColor: Colors.blue,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Good Day for Shopping",
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: Colors.white),
          ),

          Text(
            "Md Hadi",
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.apply(color: Colors.white),
          ),
        ],
      ),

      actions: [
        Stack(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Iconsax.shopping_bag),
              color: Colors.white,
            ),
            Positioned(
              right: 3,
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Center(
                  child: Text(
                    "2",
                    style: Theme.of(context).textTheme.labelLarge!.apply(
                      color: Colors.white,
                      fontSizeFactor: 0.8,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
