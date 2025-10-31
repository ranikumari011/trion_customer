import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  String? _phoneError;

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  bool get isValid {
    final text = phoneController.text.trim();
    return text.length == 10 && RegExp(r'^[0-9]{10}$').hasMatch(text);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final controller = Get.put(FirebaseService());


    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE5EFA9), Color(0xFFFFFFFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.06,
            vertical: size.height * 0.05,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.08),
              Text(
                "Login with Phone",
                style: TextStyle(
                  fontSize: size.width * 0.07,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Enter your mobile number to receive OTP",
                style: TextStyle(
                  fontSize: size.width * 0.035,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: size.height * 0.05),

              _buildPhoneField(),

              SizedBox(height: size.height * 0.05),

              SizedBox(
                width: double.infinity,
                height: size.height * 0.06,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: isValid
                      ? () async {
                    final fullNumber = "+91${phoneController.text.trim()}";
                    await controller.sendOtp(fullNumber);
                    Get.to(() => OTPScreen(phoneNumber: fullNumber));
                  }
                      : null,

                  child: Ink(
                    decoration: BoxDecoration(
                        gradient:
                        const LinearGradient(
                          colors: [Color(0xFF5AC26D), Color(0xFFF4DA07)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        )
                    ),
                    child: const Center(
                      child: Text(
                        "Send OTP",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: size.height * 0.03),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Mobile Number",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          maxLength: 10,
          onChanged: (value) {
            setState(() {
              final cleaned = value.trim();
              if (cleaned.isEmpty) {
                _phoneError = "Please enter mobile number";
              } else if (cleaned.length != 10) {
                _phoneError = "Enter 10-digit number";
              } else if (!RegExp(r'^[0-9]{10}$').hasMatch(cleaned)) {
                _phoneError = "Only digits allowed";
              } else {
                _phoneError = null;
              }
            });
          },
          decoration: InputDecoration(
            hintText: "Enter 10-digit number",
            hintStyle: const TextStyle(color: Colors.grey),
            prefixText: "+91 ",
            prefixIcon: const Icon(Icons.phone, color: Colors.black87),
            filled: true,
            fillColor: Colors.white,
            counterText: "",
            errorText: _phoneError,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 16,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.black.withOpacity(0.1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF5AC26D), width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red),
            ),
          ),
        ),
      ],
    );
  }
}


