import 'package:blinkitclone/domain/cart/cart.dart';
import 'package:blinkitclone/repository/widgets/cartwidgets.dart';
import 'package:blinkitclone/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();

  CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      children: [
        const SizedBox(
          height: 40,
        ),
        Stack(
          children: [
            Container(
              height: 190,
              width: double.infinity,
              color: const Color(0XFFF7CB45),
              child: Column(
                children: [
                  const SizedBox(
                    height: 30,
                  ),
                  Row(
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      Uihelper.CustomText(
                          text: "Blinkit in",
                          color: const Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 15,
                          fontfamily: "bold"),
                    ],
                  ),
                  Row(
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      Uihelper.CustomText(
                          text: "16 minutes",
                          color: const Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 20,
                          fontfamily: "bold")
                    ],
                  ),
                  Row(
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      Uihelper.CustomText(
                          text: "HOME ",
                          color: const Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 14),
                      Uihelper.CustomText(
                          text: "- Sujal Dave, Ratanada, Jodhpur (Raj)",
                          color: const Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 14)
                    ],
                  ),
                ],
              ),
            ),
            const Positioned(
              right: 20,
              bottom: 100,
              child: CircleAvatar(
                radius: 15,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person,
                  color: Colors.black,
                  size: 20,
                ),
              ),
            ),
            Positioned(
                bottom: 30,
                left: 20,
                right: 20,
                child: Uihelper.CustomTextField(controller: searchController))
          ],
        ),
        Expanded(
          child: ListenableBuilder(
            listenable: cart,
            builder: (context, _) => ListView(
              padding: EdgeInsets.zero,
              children: [
                if (cart.isEmpty) ...[
        const SizedBox(
          height: 20,
        ),
        Uihelper.CustomImage(img: "cart.png"),
        const SizedBox(
          height: 20,
        ),
        Uihelper.CustomText(
            text: "Reordering will be easy",
            color: const Color(0XFF000000),
            fontweight: FontWeight.bold,
            fontsize: 16,
            fontfamily: "bold"),
        Uihelper.CustomText(
          text: "Items you order will show up here so you can buy",
          color: const Color(0XFF000000),
          fontweight: FontWeight.bold,
          fontsize: 12,
        ),
        Uihelper.CustomText(
          text: "them again easily.",
          color: const Color(0XFF000000),
          fontweight: FontWeight.bold,
          fontsize: 12,
        ),
        const SizedBox(
          height: 30,
        ),
                ] else
                  const CartSummary(),
                const SizedBox(height: 20),
        Row(
          children: [
            const SizedBox(
              width: 20,
            ),
            Uihelper.CustomText(
                text: "Bestsellers",
                color: const Color(0XFF000000),
                fontweight: FontWeight.bold,
                fontsize: 16,
                fontfamily: "bold")
          ],
        ),
        const SizedBox(
          height: 10,
        ),
                Row(
                  children: [
                    const SizedBox(width: 20),
                    for (final product in bestsellers) ...[
                      SizedBox(
                        width: 96,
                        height: 108,
                        child: Stack(
                          children: [
                            Uihelper.CustomImage(img: product.image),
                            Positioned(right: 2, bottom: 2, child: AddButton(product)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 15),
                    ],
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ],
    ));
  }
}
