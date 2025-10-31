import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:trion_customer/view/screen/refer_card_screen.dart';
import 'package:trion_customer/view/screen/search_screen.dart';
import 'package:trion_customer/view/screen/web_view_screen.dart';
import '../../controllers/complaint_services.dart';
import '../../controllers/document_controller.dart';
import '../../controllers/reward_controller.dart';
import '../../controllers/search_controller.dart';
import 'digilocker_screen.dart';


class HomeScreen1 extends StatefulWidget {
  final VoidCallback onStartNowPressed;

  const HomeScreen1({super.key, required this.onStartNowPressed});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  int _activeIndex = 0;
  final Controller controller2 = Get.put(Controller());
  final DocumentController controller3 = Get.put(DocumentController());
  final RewardController controller = Get.put(RewardController());
  final ComplaintController complaintController = Get.put(ComplaintController());


  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE5EFA9), Color(0xFFFFFFFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        StreamBuilder<DocumentSnapshot>(
                          stream:
                          FirebaseFirestore.instance
                              .collection('users')
                              .doc(user!.uid)
                              .snapshots(),
                          builder: (context, snapshot) {
                            String name = "User";
                            if (snapshot.hasData && snapshot.data!.exists) {
                              final data =
                              snapshot.data!.data() as Map<String, dynamic>;
                              name = data['name'] ?? "User";
                            }
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Hello $name",
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text(
                                  "Start your amazing learning journey",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            );
                          },
                        ),
                        Container(
                          height: 42,
                          width: 42,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black26),
                          ),
                          child: const Icon(
                            Icons.notifications_outlined,
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => const SearchScreen());
                      },
                      child: AbsorbPointer(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Search products...",
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: Colors.grey),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Color(0xFF5AC26D),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildRewardCarousel(),
                    const SizedBox(height: 25),
                    const Text(
                      "Hot Deals",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 170,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildProductCard(
                            "32INCH (80CM) LE 32TGNFL",
                            "₹11,900.00",
                            "assets/image/tv.png",
                            context,
                          ),
                          _buildProductCard(
                            "DIR 1021 SAPPHIRE",
                            "₹899.00",
                            "assets/image/sapp.png",
                            context,
                          ),
                          _buildProductCard(
                            "SEMI AUTOMATIC",
                            "₹16,500.00",
                            "assets/image/shpphire.png",
                            context,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),
                    _buildSectionTitle("DigiLocker", onTap: () {}),
                    const SizedBox(height: 10),
                    Obx(() {
                      int aadhaarCount =
                          controller3.documentsList
                              .where((doc) => doc['category'] == 'Aadhaar')
                              .length;
                      int invoiceCount =
                          controller3.documentsList
                              .where((doc) => doc['category'] == 'Invoice')
                              .length;
                      int documentCount =
                          controller3.documentsList
                              .where((doc) => doc['category'] == 'Document')
                              .length;
                      int vehicleCount =
                          controller3.documentsList
                              .where((doc) => doc['category'] == 'Vehicle')
                              .length;

                      return GridView.count(
                        crossAxisCount: size.width < 410 ? 2 : 4,
                        shrinkWrap: true,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        physics: const NeverScrollableScrollPhysics(),
                        childAspectRatio: 1.9,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.to(
                                    () => DigilockerScreen(initialTabIndex: 0),
                              );
                            },
                            child: _buildLockerCard(
                              "Aadhaar",
                              Icons.credit_card,
                              aadhaarCount,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(
                                    () => DigilockerScreen(initialTabIndex: 1),
                              );
                            },
                            child: _buildLockerCard(
                              "Invoice",
                              Icons.receipt,
                              invoiceCount,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(
                                    () => DigilockerScreen(initialTabIndex: 2),
                              );
                            },
                            child: _buildLockerCard(
                              "Document",
                              Icons.description,
                              documentCount,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(
                                    () => DigilockerScreen(initialTabIndex: 3),
                              );
                            },
                            child: _buildLockerCard(
                              "Vehicle Insurance",
                              Icons.directions_car,
                              vehicleCount,
                            ),
                          ),
                        ],
                      );
                    }),
                    const SizedBox(height: 25),
                    _buildSectionTitle("Complaints", onTap: () {}),
                    const SizedBox(height: 10),
                    _buildComplaintCard("Yet To Start", [
                      Color(0xFFFBBC05),
                      Color(0xFF957003),
                    ]),
                    _buildComplaintCard("Pending", [
                      Color(0xFFF39C12),
                      Color(0xFFD35400),
                    ]),
                    _buildComplaintCard("Completed", [
                      Color(0xFF34A853),
                      Color(0xFF144221),
                    ]),
                    const SizedBox(height: 25),
                    _buildReferCard(size),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget _buildProductCard(
      String title,
      String price,
      String imgUrl,
      BuildContext context,
      ) {
    return InkWell(
      onTap: () {
        Get.to(() => const WebViewScreen(url: "https://trionglobal.com/"),);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 150,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.white, Color(0xFFF8F9FA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 61,
                width: double.infinity,
                color: Colors.grey.shade100,
                child: Image.asset(imgUrl, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              price,
              style: const TextStyle(
                color: Colors.black45,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildRewardCarousel() {
    return SizedBox(
      height: 220,
      child: Column(
        children: [
          Expanded(
            child: CarouselSlider.builder(
              itemCount: controller.rewardCards.length,
              itemBuilder: (context, index, realIndex) {
                final card = controller.rewardCards[index];
                final timeLeft = controller.formatDuration(
                  controller.countdowns[index],
                );
                return _buildAnimatedCard(
                  delay: index * 250,
                  child: _rewardCard(timeLeft, card['image']),
                );
              },
              options: CarouselOptions(
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                enlargeCenterPage: true,
                viewportFraction: 0.9,
                enableInfiniteScroll: true,
                onPageChanged: (index, reason) {
                  setState(() => _activeIndex = index);
                },
              ),
            ),
          ),
          const SizedBox(height: 10),
          AnimatedSmoothIndicator(
            activeIndex: _activeIndex,
            count: controller.rewardCards.length,
            effect: const ExpandingDotsEffect(
              dotHeight: 8,
              dotWidth: 8,
              activeDotColor: Color(0xFF5AC26D),
              dotColor: Colors.grey,
              expansionFactor: 3,
            ),
          ),
        ],
      ),
    );
  }
  Widget _rewardCard(String time, String imagePath) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.95,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5AC26D), Color(0xFFF4DA07)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      const TextSpan(
                        text: "Available in ",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      TextSpan(
                        text: time,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Exciting Rewards Await You!",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: widget.onStartNowPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text("Start Now"),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Image.asset(imagePath, width: 120, fit: BoxFit.contain),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedCard({required Widget child, int delay = 0}) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 600 + delay),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutBack,
      builder: (context, value, _) {
        final clampedValue = value.clamp(0.0, 1.0);
        return Transform.scale(
          scale: clampedValue,
          child: Opacity(opacity: clampedValue, child: child),
        );
      },
    );
  }

  static Widget _buildSectionTitle(String title, {VoidCallback? onTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: onTap,
          child: const Text(
            "See All",
            style: TextStyle(
              color: Color(0xFF26227F),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  static Widget _buildLockerCard(String title, IconData icon, int count) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF80C853),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(0, 0)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.white),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "$count documents",
            style: const TextStyle(fontSize: 10, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildComplaintCard(String status, List<Color> colors) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(5, 5)),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Image.asset("assets/image/work user.png", height: 50, width: 50),
            const SizedBox(width: 10),
            Expanded(
              child: Obx(() {
                if (complaintController.complaints.isEmpty) {
                  return const Text(
                    "No complaints found.",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  );
                }
                final firstComplaint = complaintController.complaints.first;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Complaint ID: ${firstComplaint.complaintNo ?? 'N/A'}"),
                    Text("Location: ${firstComplaint.locality ?? 'N/A'}"),
                    Text("Engineer: ${firstComplaint.firstName ?? 'N/A'}"),
                    Text("Issue: ${firstComplaint.description ?? 'N/A'}"),
                  ],
                );
              }),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text("8m ago",
                    style: TextStyle(color: Color(0xFF5AC26D))),
                const Text("Work Status"),
                Container(
                  margin: const EdgeInsets.only(top: 5),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: colors),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    status,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildReferCard(Size size) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(2, 3)),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Refer & Earn ",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Invite friends and earn exciting rewards!",
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 35,
                  width: 120,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: EdgeInsets.zero,
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                    ),
                    onPressed: () {
                      Get.to(() => const ReferCard(
                        referralCode: "ABC123XYZ",
                        friendsJoined: 3,
                        progress: 0.4,
                      ));
                    },
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF5AC26D), Color(0xFFF4DA07)],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        child: const Text(
                          "Click Here",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Image.asset(
            "assets/image/Group 1000006547 (1).png",
            width: size.width * 0.25,
          ),
        ],
      ),
    );
  }
}
