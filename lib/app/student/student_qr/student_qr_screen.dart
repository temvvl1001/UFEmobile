import 'package:flutter/material.dart';
import 'dart:io' show Platform;
import 'dart:convert';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:geolocator/geolocator.dart';
import 'package:ufe/app/student/student_qr/student_qr_action_screen.dart';
import 'package:ufe/client/student_client.dart';

const secret = "UFE2025QRSECRETfooGuess";

Future<Map<String, dynamic>> decryptQR(String input) async {
  debugPrint('================ QR DECRYPT START ================');
  debugPrint('🔐 Input (base64): $input');

  final jsonString = utf8.decode(base64Decode(input));
  debugPrint('📄 Decoded JSON: $jsonString');

  final data = jsonDecode(jsonString) as Map<String, dynamic>;
  debugPrint('✅ Parsed data: $data');
  debugPrint('================ QR DECRYPT END ==================');

  return data;
}

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({Key? key}) : super(key: key);

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;

  final StudentClient studentClient = StudentClient();

  bool isCheckingLocation = true;
  bool isWithinSchoolArea = false;
  bool isFetchingData = false;

  String? locationError;
  Position? currentPosition;

  String? scannedQR;
  Map<String, dynamic>? decryptedQR;

  final double schoolLatitude = 47.9184;
  final double schoolLongitude = 106.9177;
  final double allowedDistanceInMeters = 1200;

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
  }

  Future<void> _checkLocationPermission() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return _setError('Location service асаагаагүй байна');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return _setError('Location зөвшөөрөл олгогдоогүй');
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      if (Platform.isAndroid && position.isMocked) {
        return _setError('Mock location илэрлээ');
      }

      final distance = Geolocator.distanceBetween(
        schoolLatitude,
        schoolLongitude,
        position.latitude,
        position.longitude,
      );

      if (distance > allowedDistanceInMeters) {
        return _setError('Сургуулийн орчинд биш байна');
      }

      setState(() {
        currentPosition = position;
        isWithinSchoolArea = true;
        isCheckingLocation = false;
      });
    } catch (_) {
      _setError('Location алдаа');
    }
  }

  void _setError(String msg) {
    setState(() {
      locationError = msg;
      isWithinSchoolArea = false;
      isCheckingLocation = false;
    });
  }

  Future<void> _onContinuePressed() async {
    debugPrint('👉 CONTINUE PRESSED');
    if (scannedQR == null) return;

    setState(() => isFetchingData = true);
    try {
      debugPrint('📨 Raw QR data: $scannedQR');

      final decrypted = await decryptQR(scannedQR!);

      debugPrint('📄 Decrypted JSON map: $decrypted');

      setState(() => decryptedQR = decrypted);

      final lessonGroupId =
          int.tryParse(decrypted['lessonGroupId'] ?? '0') ?? 0;
      final lessonGroupDateId = decrypted['lessonGroupDateId'] ?? '';

      final res = await studentClient.getAttendanceInfo(
        lessonGroupId,
        lessonGroupDateId,
      );

      if (res.isSuccess && mounted) {
        final data = res.json;

        final lessonGroupCode = data['lessonGroupCode'].string ?? '';
        final lessonCode = data['lessonCode'].string ?? '';
        final lessonName = data['lessonName'].string ?? '';
        final teacher = data['teacher'].string ?? '';
        final date = data['date'].string ?? '';

        debugPrint('✅ Lesson Group Code: $lessonGroupCode');
        debugPrint('✅ Lesson Code: $lessonCode');
        debugPrint('✅ Lesson Name: $lessonName');
        debugPrint('✅ Teacher: $teacher');
        debugPrint('✅ Date: $date');

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => StudentQRActionScreen(
                lessonGroupCode: lessonGroupCode,
                lessonCode: lessonCode,
                lessonName: lessonName,
                teacher: teacher,
                date: date,
                rawData: jsonEncode(decrypted),
                latitude: currentPosition?.latitude,
                longitude: currentPosition?.longitude,
                createAt: decrypted['createdAt'] ?? DateTime.now().toString(),
                lessonGroupId: lessonGroupId.toString(),
                lessonGroupDateId: lessonGroupDateId),
          ),
        );
      } else {
        debugPrint('❌ API Request failed: ${res.message}');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${res.message}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      debugPrint('❌ Error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Алдаа гарлаа: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => isFetchingData = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QR Scanner')),
      body: isCheckingLocation
          ? const Center(child: CircularProgressIndicator())
          : !isWithinSchoolArea
              ? _buildLocationError()
              : _buildContent(),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        Expanded(child: _buildQRScanner()),
        if (scannedQR != null) _buildBottomPanel(),
      ],
    );
  }

  Widget _buildBottomPanel() {
    return Container(
      padding: const EdgeInsets.all(40),
      color: Colors.black87,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'QR уншигдлаа',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 25),
          ElevatedButton(
            onPressed: isFetchingData ? null : _onContinuePressed,
            child: isFetchingData
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text('Үргэлжлүүлэх'),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.location_off, size: 60),
          Text(locationError ?? ''),
          ElevatedButton(
            onPressed: () {
              setState(() {
                isCheckingLocation = true;
                locationError = null;
              });
              _checkLocationPermission();
            },
            child: const Text('Дахин шалгах'),
          ),
        ],
      ),
    );
  }

  Widget _buildQRScanner() {
    return QRView(
      key: qrKey,
      onQRViewCreated: _onQRViewCreated,
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;

    controller.scannedDataStream.listen((scanData) {
      if (scannedQR != null) return;

      final code = scanData.code;
      if (code == null || code.isEmpty) return;

      controller.pauseCamera();

      setState(() {
        scannedQR = code;
      });
    });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
