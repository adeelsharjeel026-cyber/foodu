import 'package:flutter/material.dart';
import 'package:foodu/SetFingerprintScreen.dart';

class PinPage extends StatefulWidget {
  const PinPage({super.key});
  @override
  State<PinPage> createState() => _PinPageState();
}

class _PinPageState extends State<PinPage> {
  final int pinLength = 4;
  List<String> _pinDigits = [];

  void _onDigitPressed(String digit) {
    if (_pinDigits.length < pinLength) {
      setState(() {
        _pinDigits.add(digit);
      });
    }
  }

  void _onBackspace() {
    if (_pinDigits.isNotEmpty) {
      setState(() {
        _pinDigits.removeLast();
      });
    }
  }

  void _onUtilityButtonPressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Utility button pressed (e.g., biometric login)"),
      ),
    );
  }

  void _onVerifyTapped() {
    if (_isPinComplete) {
      _pinDigits.join();
      // Yahan par aap biometric / fingerprint page navigation karen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => SetFingerprintScreen()),
      );
    }
  }

  bool get _isPinComplete => _pinDigits.length == pinLength;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Create New Pin",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Add a PIN number to make your account more secure.",
              style: TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 60),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(pinLength, (index) {
              bool isEntered = index < _pinDigits.length;
              bool isNext = index == _pinDigits.length;

              Widget content;
              if (isEntered) {
                content = const Icon(
                  Icons.circle,
                  color: Colors.white,
                  size: 20,
                );
              } else {
                content = const SizedBox.shrink();
              }

              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isNext ? Colors.green : Colors.grey.shade800,
                    width: isNext ? 2 : 1,
                  ),
                ),
                child: Center(child: content),
              );
            }),
          ),
          const SizedBox(height: 118),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: GestureDetector(
              onTap: _onVerifyTapped,
              behavior: HitTestBehavior.opaque,
              child: Container(
                // style like a button
                height: 56,
                decoration: BoxDecoration(
                  color: _isPinComplete ? Colors.green : Colors.green.shade900,
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Verify',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const Spacer(),
          _buildKeypad(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildKeypad() {
    return Column(
      children: [
        _buildKeypadRow(["1", "2", "3"]),
        _buildKeypadRow(["4", "5", "6"]),
        _buildKeypadRow(["7", "8", "9"]),
        _buildKeypadRow(["asterisk", "0", "delete"]),
      ],
    );
  }

  Widget _buildKeypadRow(List<String> keys) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: keys.map((key) {
        const double keySize = 80;

        if (key == "delete") {
          return _buildKey(
            child: const Icon(
              Icons.backspace_outlined,
              color: Colors.white,
              size: 28,
            ),
            onTap: _onBackspace,
            keyWidth: keySize,
          );
        } else if (key == "asterisk") {
          return _buildKey(
            child: const Text(
              '*',
              style: TextStyle(fontSize: 32, color: Colors.white),
            ),
            onTap: _onUtilityButtonPressed,
            keyWidth: keySize,
          );
        } else {
          return _buildKey(
            child: Text(
              key,
              style: const TextStyle(
                fontSize: 32,
                color: Colors.white,
                fontWeight: FontWeight.w400,
              ),
            ),
            onTap: () => _onDigitPressed(key),
            keyWidth: keySize,
          );
        }
      }).toList(),
    );
  }

  Widget _buildKey({
    required Widget child,
    required VoidCallback onTap,
    required double keyWidth,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(keyWidth / 2),
      child: SizedBox(
        width: keyWidth,
        height: keyWidth,
        child: Center(child: child),
      ),
    );
  }
}
