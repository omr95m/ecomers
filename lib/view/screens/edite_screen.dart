import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecomers_/consts.dart';
import 'package:ecomers_/model/product_model/product.dart';
import 'package:ecomers_/viewModel/services/fire_stor.dart';
import 'package:flutter/material.dart';

class EditeScreen extends StatefulWidget {
  static String screenRout = 'editeScreen';
  const EditeScreen({super.key});

  @override
  State<EditeScreen> createState() => _EditeScreenState();
}

// if (snapshot.hasData) {
//   // 1. تعريف القائمة داخل الـ builder مباشرة
//   List<ProductModel> products = [];

//   // 2. استخدام اللووب بشكل طبيعي
//   for (var doc in snapshot.data!.docs) {
//     var data = doc.data() as Map<String, dynamic>;
//     products.add(
//       ProductModel(
//         name: data[productName] ?? '',
//         price: data[productPrice] ?? '',
//         descreption: data[productDescreption] ?? '',
//         category: data[productCategory] ?? '',
//         location: data[productLocation] ?? '',
//       ),
//     );
//   }

//   return ListView.builder(
//     itemCount: products.length,
//     itemBuilder: (context, index) {
//       return Padding(
//         padding: const EdgeInsets.all(30),
//         child: Text(products[index].name),
//       );
//     },
//   );
// }
class _EditeScreenState extends State<EditeScreen> {
  final FireStorClass stor = FireStorClass();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: stor.loadProduct(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {
                  List<ProductModel> products = snapshot.data!.docs.map((doc) {
                    var data = doc.data() as Map<String, dynamic>;
                    return ProductModel(
                      name: data[productName] ?? '',
                      price: data[productPrice] ?? '',
                      descreption: data[productDescreption] ?? '',
                      category: data[productCategory] ?? '',
                      location: data[productLocation] ?? '',
                    );
                  }).toList();

                  return Column(
                    children: [
                      Expanded(
                        child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                childAspectRatio: .8,
                                crossAxisCount: 2,
                              ),
                          itemCount: products.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                                vertical: 10,
                              ),
                              child: GestureDetector(
                                onTapUp: (detiles) {
                                  double dx = detiles.globalPosition.dx;
                                  double dy = detiles.globalPosition.dy;
                                  double dx2 =
                                      MediaQuery.of(context).size.width - dx;
                                  double dy2 =
                                      MediaQuery.of(context).size.width - dy;
                                  showMenu(
                                    context: context,
                                    position: RelativeRect.fromLTRB(
                                      dx,
                                      dy,
                                      dx2,
                                      dy2,
                                    ),
                                    items: [
                                      PopupMenuItem(child: Text('Deite')),
                                      PopupMenuItem(child: Text('Delete')),
                                    ],
                                  );
                                },
                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                      child: Image(
                                        fit: BoxFit.fill,
                                        image: AssetImage(
                                          products[index].location,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 0,
                                      child: Opacity(
                                        opacity: .6,
                                        child: Container(
                                          height: 60,
                                          width: MediaQuery.of(
                                            context,
                                          ).size.width,
                                          color: Colors.white,
                                          child: Padding(
                                            padding: const EdgeInsets.all(4.0),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  products[index].name,
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                Text(
                                                  '\$ ${products[index].price}',
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 19,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }

                return const Center(child: Text('No products found'));
              },
            ),
          ),
        ],
      ),
    );
  }
}
