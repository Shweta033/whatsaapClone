import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whatsaapclone/auth_Module/phonesetup_screen.dart';

class OtpVerifyScreen extends StatefulWidget {
  const OtpVerifyScreen({super.key, required this.phone});

  final String phone;

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  final _controller = TextEditingController();

  static const Color _waGreen = Color(0xFF128C7E);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _verifyOtp() {
    final otp = _controller.text.trim();
    if (otp.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid 6-digit OTP')),
      );
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const ProfileSetupScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Verifying your number',
          style: TextStyle(
            color: _waGreen,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),
              Text(
                'Waiting to automatically detect an SMS sent to',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 14,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                widget.phone,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(foregroundColor: _waGreen),
                child: const Text('Wrong number?'),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  letterSpacing: 10,
                  fontWeight: FontWeight.w500,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6),
                ],
                decoration: const InputDecoration(
                  counterText: '',
                  hintText: '- - - - - -',
                  hintStyle: TextStyle(
                    letterSpacing: 10,
                    color: Colors.black38,
                    fontSize: 24,
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: _waGreen, width: 1.4),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: _waGreen, width: 2),
                  ),
                ),
                maxLength: 6,
                onChanged: (value) {
                  if (value.length == 6) _verifyOtp();
                },
              ),
              const SizedBox(height: 18),
              Text(
                'Enter 6-digit code',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
              ),
              const SizedBox(height: 28),
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.message_outlined, color: _waGreen),
                title: const Text('Resend SMS'),
                subtitle: const Text('Try again in 00:30'),
                onTap: () {},
              ),
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.call_outlined, color: _waGreen),
                title: const Text('Call me'),
                subtitle: const Text('Try again in 01:30'),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _verifyOtp,
        backgroundColor: _waGreen,
        child: const Icon(Icons.arrow_forward, color: Colors.white),
      ),
    );
  }
}
