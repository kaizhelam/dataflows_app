import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

const Color primaryColor = Color(0xFF244B3A);

class MallScreen extends StatefulWidget {
  const MallScreen({super.key});

  @override
  State<MallScreen> createState() => _MallScreenState();
}

class _MallScreenState extends State<MallScreen> {
  final searchTextEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              topAppBar(),
              Expanded(child: SingleChildScrollView(child: gridViewContent())),
            ],
          ),
        ),
      ),
    );
  }

  Widget topAppBar() {
    return ClipRect(
      clipper: const _BottomOnlyShadowClipper(),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Row(
          children: [
            Icon(Icons.arrow_back_ios),
            SizedBox(width: 20),
            Expanded(
              child: Container(
                height: 54,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 20),
                    const Icon(
                      Icons.search,
                      size: 30,
                      color: Color(0xFF8E8E8E),
                    ),

                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: searchTextEditingController,
                        decoration: InputDecoration(
                          hintText: "Search Salon",
                          hintStyle: TextStyle(
                            fontSize: 18,
                            color: Color(0xFF7A7A7A),
                            fontWeight: FontWeight.w400,
                          ),
                          border: InputBorder.none,
                          isCollapsed: true,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 18),
                      child: Icon(
                        Icons.tune,
                        size: 28,
                        color: Colors.black.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget gridViewContent() {
    const String shortText =
        "Lorem ipsum dolor sit amet consectetur adipiscing elit";

    return Container(
      color: Colors.grey[100],
      padding: const EdgeInsets.all(22),
      child: MasonryGridView.count(
        padding: EdgeInsets.all(0),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 8,
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        itemBuilder: (BuildContext context, index) {
          final bool isDiscounted = index % 2 == 1;
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Image.asset(
                        'assets/images/Image.jpg',
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                    if (isDiscounted)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Image.asset(
                          'assets/images/50.png',
                          width: 50,
                          height: 50,
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Lorem Ipsum",
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                      Text(
                        shortText,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          height: 1.3,
                        ),
                      ),
                      SizedBox(height: 10),
                      if (isDiscounted)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "RM 100.00",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              "RM 50.00",
                              style: TextStyle(
                                fontSize: 18,
                                color: Color.fromARGB(255, 91, 144, 30),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        )
                      else
                        const Text(
                          "RM 100.00",
                          style: TextStyle(
                            fontSize: 18,
                            color: Color.fromARGB(255, 91, 144, 30),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BottomOnlyShadowClipper extends CustomClipper<Rect> {
  const _BottomOnlyShadowClipper();

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, size.width, size.height + 20);
  }

  @override
  bool shouldReclip(CustomClipper<Rect> oldClipper) => false;
}
