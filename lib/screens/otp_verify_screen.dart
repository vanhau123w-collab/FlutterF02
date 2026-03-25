import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../services/api_service.dart';

class OtpVerifyScreen extends StatefulWidget {
  const OtpVerifyScreen({super.key});

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  String _otpCode = "";
  bool _isLoading = false;
  late Map<String, dynamic> _regData;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _regData = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
  }

  Future<void> _handleVerify() async {
    if (_otpCode.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập đầy đủ mã OTP')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final result = await ApiService().verifyRegistrationOtp(
        email: _regData['email'],
        otpCode: _otpCode,
        username: _regData['username'],
        password: _regData['password'],
        fullName: _regData['fullName'],
        role: 'USER', // Default for registration
      );

      if (mounted) {
        if (result['success'] == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Xác thực thành công! Hãy đăng nhập.')),
          );
          Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(result['message'] ?? 'Xác thực thất bại')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Lỗi: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1F3C), Color(0xFF2C3E50)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.mark_email_read_outlined,
                    size: 80,
                    color: Color(0xFFD4A017),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'XÁC THỰC OTP',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD4A017),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Mã xác thực đã được gửi đến:\n${_regData['email']}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 50),
                  
                  // OTP Input
                  PinCodeTextField(
                    appContext: context,
                    length: 6,
                    onChanged: (value) => setState(() => _otpCode = value),
                    textStyle: const TextStyle(color: Colors.white),
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(10),
                      fieldHeight: 50,
                      fieldWidth: 45,
                      activeFillColor: Colors.white.withOpacity(0.1),
                      inactiveFillColor: Colors.white.withOpacity(0.05),
                      selectedFillColor: Colors.white.withOpacity(0.2),
                      activeColor: const Color(0xFFD4A017),
                      inactiveColor: Colors.white24,
                      selectedColor: const Color(0xFFD4A017),
                    ),
                    enableActiveFill: true,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 40),
                  
                  // Verify Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleVerify,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD4A017),
                        foregroundColor: const Color(0xFF1A1F3C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Color(0xFF1A1F3C))
                          : const Text(
                              'XÁC NHẬN',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Resend Link
                  TextButton(
                    onPressed: () {
                      // Logic gửi lại OTP
                      ApiService().sendRegistrationOtp(
                        email: _regData['email'],
                        username: _regData['username'],
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Đã gửi lại mã OTP')),
                      );
                    },
                    child: const Text(
                      'Gửi lại mã OTP',
                      style: TextStyle(color: Color(0xFFD4A017)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
