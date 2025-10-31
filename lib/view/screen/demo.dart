import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:trion_customer/view/screen/web_view_screen.dart';
import '../../controllers/complaint_services.dart';
import '../../controllers/document_controller.dart';
import '../../controllers/reward_controller.dart';
import '../../controllers/search_controller.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onStartNowPressed;

  const HomeScreen({super.key, required this.onStartNowPressed});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _activeIndex = 0;

  final RewardController rewardController = Get.put(RewardController());
  final ComplaintController complaintController = Get.put(ComplaintController());
  final DocumentController documentController = Get.put(DocumentController());
  final Controller searchController = Get.put(Controller());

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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildRewardCarousel(),
                    const SizedBox(height: 30),

                    /// 🔥 Hot Deals
                    const Text(
                      "🔥 Hot Deals",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF03396A),
                      ),
                    ),
                    const SizedBox(height: 15),
                    _buildHotDeals(),

                    const SizedBox(height: 30),


                    const Text(
                      "Complaint Status",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF03396A),
                      ),
                    ),
                    const SizedBox(height: 15),
                    _buildComplaintCard("Yet To Start", [
                      const Color(0xFFFBBC05),
                      const Color(0xFF957003),
                    ]),
                    _buildComplaintCard("Pending", [
                      const Color(0xFFF39C12),
                      const Color(0xFFD35400),
                    ]),
                    _buildComplaintCard("Completed", [
                      const Color(0xFF34A853),
                      const Color(0xFF144221),
                    ]),
                  ],
                ),
              ),
            ),
          ),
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
              itemCount: rewardController.rewardCards.length,
              itemBuilder: (context, index, realIndex) {
                final card = rewardController.rewardCards[index];
                final timeLeft = rewardController.formatDuration(
                  rewardController.countdowns[index],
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
            count: rewardController.rewardCards.length,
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


  Widget _buildHotDeals() {
    return SizedBox(
      height: 200,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: [
          _buildProductCard("32INCH (80CM) LE 32TGNFL", "₹11,900.00",
              "assets/image/tv.png"),
          _buildProductCard("DIR 1021 SAPPHIRE", "₹899.00",
              "assets/image/sapp.png"),
          _buildProductCard(
              "SEMI AUTOMATIC", "₹16,500.00", "assets/image/shpphire.png"),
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


  Widget _buildProductCard(String title, String price, String imgUrl) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        Get.to(() => const WebViewScreen(url: "https://trionglobal.com/"));
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 150,
        margin: const EdgeInsets.only(right: 14),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 80,
                width: double.infinity,
                color: const Color(0xFFF8F9FA),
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
            const Spacer(),
            Text(
              price,
              style: const TextStyle(
                color: Color(0xFF03396A),
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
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
}
