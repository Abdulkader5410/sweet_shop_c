import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';

class CartWidget extends StatefulWidget {
  final Map<String, dynamic> cart;

  const CartWidget({
    super.key,
    required this.cart,
  });

  @override
  State<CartWidget> createState() => _CartWidgetState();
}

class _CartWidgetState extends State<CartWidget> {
  String displayImage() {
    String originalImage = widget.cart['image'];
    return originalImage.replaceAll("localhost", "192.168.153.31");
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: lightColor.withOpacity(0.5),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  image: DecorationImage(image: NetworkImage(displayImage()))),
            ),
            const SizedBox(
              width: 20,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 200,
                  child: Text(
                    widget.cart['name'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  "${widget.cart['price']}",
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            Container(
              width: 30,
              height: 90,
              decoration: BoxDecoration(
                color: white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                      onTap: () {
                        // setState(() {
                        //   widget.qun = widget.qun + 1;
                        //   Map<String, dynamic> c = {
                        //     'id_cart': widget.cart['id_cart'],
                        //     'id_pro': widget.cart['id_pro'],
                        //     'qun': widget.qun,
                        //   };
                        //   DatabaseHelper.updateCart(c);
                        //   DatabaseHelper.getCart()
                        //       .then((value) => print(value));
                        // });
                      },
                      child: const Icon(Icons.add_circle)),
                  Text("${widget.cart['qun']}"),
                  GestureDetector(
                      onTap: () {
                        // setState(() {
                        //   if (widget.qun != 1) {
                        //     widget.qun = widget.qun - 1;

                        //     Map<String, dynamic> c = {
                        //       'id_cart': widget.cart['id_cart'],
                        //       'id_pro': widget.cart['id_pro'],
                        //       'qun': widget.qun,
                        //     };
                        //     DatabaseHelper.updateCart(c);
                        //     DatabaseHelper.getCart()
                        //         .then((value) => print(value));
                        //   }
                        // });
                      },
                      child: const Icon(Icons.remove_circle)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
