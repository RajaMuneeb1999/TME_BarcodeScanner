import 'package:barcode_scanner/Barcode%20Scanner/barcodeHomePage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class BarcodeScanScreen extends StatefulWidget {
  const BarcodeScanScreen({super.key});

  @override
  State<BarcodeScanScreen> createState() => _BarcodeScanScreenState();
}

class _BarcodeScanScreenState extends State<BarcodeScanScreen>
    with WidgetsBindingObserver {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    // facing: CameraFacing.back, // optional
  );

  bool _isPopping = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // optional: start explicitly
    // _controller.start();
  }

  void _onDetect(BarcodeCapture capture) async {
    if (_isPopping) return;

    final code = capture.barcodes.first.rawValue;
    if (code == null || code.isEmpty) return;

    _isPopping = true;

    // ✅ stop scanning immediately
    try {
      await _controller.stop();
    } catch (_) {}

    if (!mounted) return;

    Navigator.pop(context, code);
  }

  // ✅ Stop camera when app goes background, start on resume
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    try {
      if (state == AppLifecycleState.inactive ||
          state == AppLifecycleState.paused) {
        _controller.stop();
      } else if (state == AppLifecycleState.resumed) {
        // only resume if screen is still here and user hasn't popped it
        if (!_isPopping) _controller.start();
      }
    } catch (_) {}
  }

  Future<bool> _onWillPop() async {
    // ✅ Back pressed: stop camera first
    try {
      await _controller.stop();
    } catch (_) {}
    return true;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    // ✅ Ensure camera is stopped before dispose
    try {
      _controller.stop();
    } catch (_) {}

    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF1A87DE),
          title: Text("Scan Barcode", style: TextStyle(color: Colors.white)),
          iconTheme: const IconThemeData(color: Colors.white),
          actions: [
            IconButton(
              color: Colors.white,
              onPressed: () async {
                try {
                  await _controller.toggleTorch();
                } catch (_) {}
              },
              icon: const Icon(Icons.flash_on),
            ),
          ],
        ),
        body: MobileScanner(controller: _controller, onDetect: _onDetect),
      ),
    );
  }
}
