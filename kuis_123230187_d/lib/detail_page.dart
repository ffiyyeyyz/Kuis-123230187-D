import 'package:flutter/material.dart';
import 'model/menu_model.dart';

class DetailPage extends StatefulWidget {
  final int menuIndex;

  const DetailPage({super.key, required this.menuIndex});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final reviewController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final menu = MenuModel.menuList[widget.menuIndex];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Image.network(
              menu.image,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    menu.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    "Total Disukai: ${menu.totalLike}",
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 10),

                  Text(menu.desc),

                  const SizedBox(height: 20),

                  const Text(
                    "Review Terakhir:",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 5),

                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(200, 230, 201, 1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(menu.lastReview),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Tulis Review Baru",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 5),

                  TextField(
                    controller: reviewController,
                    decoration: InputDecoration(
                      hintText: "Tulis review...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.send),
                      label: const Text("Upload Review"),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(200, 230, 201, 1),
                      ),

                      onPressed: () {
                        if (reviewController.text.isNotEmpty) {
                          setState(() {
                            menu.lastReview = reviewController.text;
                          });

                          reviewController.clear();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
