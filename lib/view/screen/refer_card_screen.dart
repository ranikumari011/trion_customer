import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';


class ReferCard extends StatelessWidget {
  final String referralCode;
  final int friendsJoined;
  final double progress;

  const ReferCard({
    super.key,
    required this.referralCode,
    this.friendsJoined = 0,
    this.progress = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: const Text("Refer & Earn",style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF5AC26D),
        elevation: 0,
      ),
      body: Center(
        child: Container(
          width: size.width * 0.92,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.15),
                blurRadius: 15,
                spreadRadius: 1,
                offset: const Offset(0, 5),
              ),
            ],
            border: Border.all(
              color: const Color(0xFF5AC26D).withOpacity(0.4),
              width: 2,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTopSection(),
              const SizedBox(height: 20),
              _buildProgressSection(),
              const SizedBox(height: 20),
              _buildQRCodeSection(size),
              const SizedBox(height: 20),
              _buildInviteButton(),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildTopSection() {
    return Column(
      children: [
        Image.asset(
          "assets/image/Group 1000006547 (1).png",
          height: 110,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 10),
        const Text(
          "Refer Friends, Earn Rewards!",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Share your code and earn exciting rewards\nfor every friend who joins.",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.black54,
            fontSize: 14,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$friendsJoined friends joined",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            backgroundColor: Colors.grey.shade200,
            color: const Color(0xFF5AC26D),
          ),
        ),
      ],
    );
  }

  Widget _buildQRCodeSection(Size size) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: QrImageView(
            data: referralCode,
            version: QrVersions.auto,
            size: size.width * 0.35,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              referralCode,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.copy, color: Color(0xFF5AC26D)),
              onPressed: () {
                Clipboard.setData(ClipboardData(text: referralCode));
                Get.snackbar(
                  "Copied",
                  "Referral code copied to clipboard",
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.share, color: Color(0xFF5AC26D)),
              onPressed: () {
                Share.share(
                    "Join using my referral code: $referralCode and earn rewards!");
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInviteButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
          backgroundColor: const Color(0xFF5AC26D),
          elevation: 4,
        ),
        onPressed: () {
          Share.share(
              "Join using my referral code: $referralCode and earn rewards!");
        },
        child: const Text(
          "Invite Now",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
