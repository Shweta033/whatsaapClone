import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'otpverify_screen.dart';

class PhoneLoginScreen extends StatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _countryCode = '+91';


  // WhatsApp-like green
  static const Color _waGreen = Color(0xFF128C7E);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _sendOtp() {
    if (_formKey.currentState?.validate() ?? false) {
      final digits = _controller.text.replaceAll(RegExp(r'\D'), '');
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => OtpVerifyScreen(phone: '+91 $digits'),
        ),
      );
    }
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
          'Enter your phone number',
          style: TextStyle(
            color: _waGreen,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 8),
                const Text(
                  'SpotChat will send an SMS message to verify your phone number.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.4),
                ),
                const SizedBox(height: 28),

                // Country row (WhatsApp style)
              // state me add karo:

// old InkWell ke place par:
          InkWell(
          onTap: () async {
        final code = await showModalBottomSheet<String>(
        context: context,
        builder: (context) => SafeArea(
        child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
        ListTile(
        title: const Text('India (+91)'),
        onTap: () => Navigator.pop(context, '+91'),
        ),
        ListTile(
        title: const Text('USA (+1)'),
        onTap: () => Navigator.pop(context, '+1'),
        ),
        ListTile(
        title: const Text('UAE (+971)'),
        onTap: () => Navigator.pop(context, '+971'),
        ),
        ],
        ),
        ),
        );

        if (code != null) {
        setState(() => _countryCode = code);
        }
        },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: _waGreen, width: 1.2)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _countryCode,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 17, color: Colors.black87),
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
              ],
            ),
          ),
        ),


        const SizedBox(height: 14),

                // Phone input row
                Row(
                  children: [
                    Container(
                      width: 80,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: const BoxDecoration(
                        border: Border(bottom: BorderSide(color: _waGreen, width: 1.2)),
                      ),
                      child: const Text(
                        '+91',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: TextFormField(
                        controller: _controller,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        decoration: const InputDecoration(
                          hintText: 'Phone number',
                          counterText: '', // hides maxLength counter
                          border: InputBorder.none,
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: _waGreen, width: 1.2),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: _waGreen, width: 2),
                          ),
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                        ),
                        maxLength: 10,
                        validator: (value) {
                          final digits = value ?? '';
                          if (digits.length != 10) {
                            return 'Enter a valid 10-digit number';
                          }
                          return null;
                        },
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 12),
                const Text(
                  'Carrier charges may apply',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),

                const Spacer(),

                FilledButton(
                  onPressed: _sendOtp,
                  style: FilledButton.styleFrom(
                    backgroundColor: _waGreen,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    'NEXT',
                    style: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.5),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
