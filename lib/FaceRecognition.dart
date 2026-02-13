import 'dart:async';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:foodu/CongratulationsScreen.dart';

class FaceRecognition extends StatefulWidget {
  const FaceRecognition({super.key});

  @override
  State<FaceRecognition> createState() => _FaceRecognitionState();
}

class _FaceRecognitionState extends State<FaceRecognition> {
  CameraController? _controller;
  bool _isCameraInitialized = false;
  double _progress = 0.0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    final cameras = await availableCameras();

    final frontCamera = cameras.firstWhere(
      (cam) => cam.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    _controller = CameraController(
      frontCamera,
      ResolutionPreset.medium,
      enableAudio: false,
    );
    await _controller!.initialize();

    if (!mounted) return;

    setState(() => _isCameraInitialized = true);
    _startFakeFaceScan();
  }

  void _startFakeFaceScan() {
    _timer = Timer.periodic(const Duration(milliseconds: 80), (timer) {
      setState(() {
        _progress += 0.02; // 2% increase each step
      });
      if (_progress >= 1.0) {
        timer.cancel();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const CongratulationsScreen(),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Face Recognition",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: _isCameraInitialized
          ? Stack(
              children: [
                CameraPreview(_controller!),

                // Transparent overlay
                Container(color: Colors.black.withOpacity(0.4)),

                // Green face scan frame
                Center(
                  child: Container(
                    width: 260,
                    height: 340,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.greenAccent, width: 3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),

                // Moving scanning line
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 500),
                  top: (_progress * 280) + 200,
                  left: MediaQuery.of(context).size.width / 2 - 100,
                  child: Container(
                    width: 200,
                    height: 3,
                    color: Colors.greenAccent.withOpacity(0.8),
                  ),
                ),

                // Dots overlay (for face points look)
                Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: List.generate(
                      12,
                      (index) => Positioned(
                        left: 150 + (30 * (index % 3)) - 50,
                        top: 350 + (index * 8) % 90,
                        child: const CircleAvatar(
                          radius: 3,
                          backgroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),

                // Progress and text at bottom
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 40),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "${(_progress * 100).toInt()}%",
                          style: const TextStyle(
                            color: Colors.greenAccent,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Verifying your face...",
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                        const SizedBox(height: 20),
                        LinearPercentIndicator(
                          width: 250,
                          lineHeight: 6.0,
                          percent: _progress,
                          progressColor: Colors.greenAccent,
                          backgroundColor: Colors.white10,
                          barRadius: const Radius.circular(10),
                        ),
                        const SizedBox(height: 30),
                        const SpinKitPulse(color: Colors.greenAccent, size: 40),
                      ],
                    ),
                  ),
                ),
              ],
            )
          : const Center(
              child: CircularProgressIndicator(color: Colors.greenAccent),
            ),
    );
  }
}
