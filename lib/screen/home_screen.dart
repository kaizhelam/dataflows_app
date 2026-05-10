import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:latlong2/latlong.dart';

const Color primaryColor = Color(0xFF244B3A);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header(),
              Image.asset("assets/images/Home Banner.jpg"),
              rowImage(),
              listViewImage(),
              SizedBox(height: 20),
              newServicesWidget(),
              gridViewHeader(),
              gridViewContent(),
              location(),
            ],
          ),
        ),
      ),
    );
  }

  Widget header() {
    return Container(
      color: primaryColor,
      child: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: Column(
          children: [
            Center(
              child: Text(
                "LOGO",
                style: TextStyle(
                  fontSize: 46,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: Divider(color: Colors.white, thickness: 1)),
                SizedBox(width: 8),
                Text("Next Appointment", style: TextStyle(color: Colors.white)),

                SizedBox(width: 8),
                Expanded(child: Divider(color: Colors.white, thickness: 1)),
              ],
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Expanded(
                    child: iconWithText(
                      image: 'assets/images/Icon - Calender.png',
                      text: '14 Oct 2020',
                    ),
                  ),

                  Expanded(
                    child: iconWithText(
                      image: 'assets/images/Icon -Clock.png',
                      text: '12 : 30 PM',
                    ),
                  ),

                  Expanded(
                    child: iconWithText(
                      image: 'assets/images/Icon -Location.png',
                      text: '123 Plant Street, 1/1',
                    ),
                  ),

                  SizedBox(width: 10),

                  Image.asset(
                    'assets/images/Icon -Arrow.png',
                    height: 30,
                    width: 30,
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            headerBanner(),
          ],
        ),
      ),
    );
  }

  Widget iconWithText({required String image, required String text}) {
    return Row(
      children: [
        Image.asset(image, height: 20, width: 20),
        SizedBox(width: 6),
        Expanded(
          child: Text(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            text,
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget headerBanner() {
    return Padding(
      padding: const EdgeInsets.only(top: 0, left: 16, right: 16, bottom: 16),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.06,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(36),
        ),
        child: Row(
          children: [
            Expanded(child: bannerItem("CREDIT", "RM 100.00")),

            verticalLine(),

            Expanded(child: bannerItem("POINTS", "10")),

            verticalLine(),

            Expanded(child: bannerItem("PACKAGE", "1")),
          ],
        ),
      ),
    );
  }

  Widget rowImage() {
    return SizedBox(
      height: 90,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            Expanded(
              child: Image.asset(
                'assets/images/Button - Shop.png',
                fit: BoxFit.contain,
              ),
            ),
            Expanded(
              child: Image.asset(
                'assets/images/Button - Services.png',
                fit: BoxFit.contain,
              ),
            ),
            Expanded(
              child: Image.asset(
                'assets/images/Button - Posts.png',
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget bannerItem(String title, String amount) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(title, style: TextStyle(fontSize: 12)),
        Text(
          amount,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: primaryColor,
          ),
        ),
      ],
    );
  }

  Widget verticalLine() {
    return Container(
      width: 1,
      height: MediaQuery.of(context).size.height * 0.07,
      color: Colors.grey.shade300,
    );
  }

  Widget listViewImage() {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        separatorBuilder: (context, index) {
          return SizedBox(width: 15);
        },
        padding: EdgeInsets.zero,
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (BuildContext context, index) {
          return Image.asset(
            fit: BoxFit.contain,
            'assets/images/Button - Icon ${index + 1}.png',
            width: 100,
            height: 100,
          );
        },
      ),
    );
  }

  Widget newServicesWidget() {
    return Container(
      padding: EdgeInsets.all(22),
      color: Colors.grey[300],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "NEW SERVICE",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Text("View All"),
            ],
          ),
          Text("Recommended on your preference"),
          SizedBox(height: 20),
          SizedBox(
            height: 290,
            child: ListView.separated(
              separatorBuilder: (context, index) {
                return SizedBox(width: 10);
              },
              padding: EdgeInsets.zero,
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (BuildContext context, index) {
                return Container(
                  width: 180,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                        child: Image.asset(
                          'assets/images/Image.jpg',
                          width: double.infinity,
                          height: 180,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Lorem Ipsum",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                            const Text(
                              "Lorem ipsum dolor sit amet consectetur",
                              maxLines: 2,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                height: 1.3,
                              ),
                            ),
                            Text(
                              "RM 10.00",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: const Color.fromARGB(255, 83, 144, 13),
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
          ),
          SizedBox(height: 12),
          SizedBox(
            height: 120,
            child: Row(
              children: [
                Image.asset(
                  'assets/images/Shop Plants - Icon Main.png',
                  width: 120,
                  height: 120,
                ),
                Expanded(
                  child: ListView.separated(
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 15);
                    },
                    padding: EdgeInsets.zero,
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (BuildContext context, index) {
                      return Image.asset(
                        fit: BoxFit.contain,
                        'assets/images/Button - Icon ${index + 1}.png',
                        width: 80,
                        height: 80,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Stack(
            alignment: const Alignment(-0.5, 0),
            children: [
              Divider(thickness: 1, color: primaryColor),
              Container(
                width: 70,
                height: 10,
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget gridViewHeader() {
    return ClipRect(
      child: SizedBox(
        width: double.infinity,
        height: 220,
        child: Transform.scale(
          scale: 1.2,
          child: Image.asset(
            'assets/images/Trending Discoveries.jpg',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget gridViewContent() {
    const String shortText =
        "Lorem ipsum dolor sit amet consectetur adipiscing elit";
    const String longText =
        "Lorem ipsum dolor sit amet consectetur adipiscing elit. Lorem ipsum dolor sit amet";

    final List<String> descriptions = [
      shortText,
      longText,
      longText,
      shortText,
    ];

    return Container(
      color: Color(0xFF112F23),
      padding: const EdgeInsets.all(12),
      child: MasonryGridView.count(
        padding: EdgeInsets.all(0),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 8,
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        itemBuilder: (BuildContext context, index) {
          final String description = descriptions[index % 4];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                        description,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          height: 1.3,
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

  Widget location() {
    const LatLng shopLocation = LatLng(3.1390, 101.6869);

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "LOCATION",
            style: TextStyle(
              color: primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 220,
              width: double.infinity,
              child: FlutterMap(
                options: const MapOptions(
                  initialCenter: shopLocation,
                  initialZoom: 15,
                  interactionOptions: InteractionOptions(
                    flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
                  ),
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.dataflows_app',
                  ),
                  const MarkerLayer(
                    markers: [
                      Marker(
                        point: shopLocation,
                        width: 40,
                        height: 40,
                        child: Icon(
                          Icons.location_on,
                          color: primaryColor,
                          size: 40,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Sunway Pyramind",
            style: TextStyle(
              color: primaryColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),
          iconWithUnderLineText(
            image: 'assets/images/Icon - Location.png',
            text:
                "10 Floor, Lorem Ipsum Mall, Jalan ss23 Lorem, Selangor, Malaysia",
          ),
          SizedBox(height: 10),
          iconWithUnderLineText(
            image: 'assets/images/Icon - Clock.png',
            text: "10am - 10pm",
            isUnderline: false,
          ),
          const SizedBox(height: 30),
          Text(
            "The Gardens Mall",
            style: TextStyle(
              color: primaryColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),
          iconWithUnderLineText(
            image: 'assets/images/Icon - Location.png',
            text:
                "10 Floor, Lorem Ipsum Mall, Jalan ss23 Lorem, Selangor, Malaysia",
          ),

          SizedBox(height: 10),
          iconWithUnderLineText(
            image: 'assets/images/Icon - Clock.png',
            text: "10am - 10pm",
            isUnderline: false,
          ),
        ],
      ),
    );
  }

  Widget iconWithUnderLineText({
    required String image,
    required String text,
    bool isUnderline = true,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(image, height: 20, width: 20),
        SizedBox(width: 15),
        Expanded(
          child: Text(
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            text,
            style: TextStyle(
              color: isUnderline ? Colors.blue : primaryColor,
              fontSize: 16,
              decoration: isUnderline
                  ? TextDecoration.underline
                  : TextDecoration.none,
              decorationColor: Colors.blue,
            ),
          ),
        ),
      ],
    );
  }
}
