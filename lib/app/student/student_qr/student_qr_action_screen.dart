import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_qr/student_qr_screen.dart';
import 'package:ufe/client/student_client.dart';
import 'package:ufe/app/student/student_tabbar/student_tabbar_screen.dart';

class StudentQRActionScreen extends StatefulWidget {
  final String lessonGroupCode;
  final String lessonCode;
  final String lessonName;
  final String date;
  final String teacher;
  final String rawData;
  final String createAt;
  final String lessonGroupId;
  final String lessonGroupDateId;
  final double? latitude;
  final double? longitude;

  const StudentQRActionScreen({
    super.key,
    required this.lessonGroupCode,
    required this.lessonCode,
    required this.lessonName,
    required this.date,
    required this.teacher,
    required this.rawData,
    required this.createAt,
    required this.lessonGroupId,
    required this.lessonGroupDateId,
    this.latitude,
    this.longitude,
  });

  @override
  State<StudentQRActionScreen> createState() => _StudentQRActionScreenState();
}

class _StudentQRActionScreenState extends State<StudentQRActionScreen> {
  final StudentClient apiService = StudentClient();

  bool isLoading = false;
  bool isSuccess = false;
  String? attendanceTime;
  String? backendMessage;

  late Duration remainingTime;
  Timer? countdownTimer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    final createdTime = DateTime.parse(widget.createAt).toUtc();
    final expireTime = createdTime.add(const Duration(minutes: 15));

    remainingTime = expireTime.difference(DateTime.now().toUtc());
    if (remainingTime.isNegative) remainingTime = Duration.zero;

    countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      final diff = expireTime.difference(DateTime.now().toUtc());
      setState(() {
        remainingTime = diff.isNegative ? Duration.zero : diff;

        if (remainingTime.inSeconds <= 0) {
          countdownTimer?.cancel();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('⏰ Таны QR хугацаа дууслаа'),
              backgroundColor: Colors.red,
            ),
          );
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (_) => const QRScannerScreen()));
        }
      });
    });
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    super.dispose();
  }

  Future<void> submitAttendance() async {
    setState(() => isLoading = true);
    try {
      final response = await apiService.putAttendanceInfo(
          int.parse(widget.lessonGroupId), widget.lessonGroupDateId);
      debugPrint('✅ Response statusCode: ${response.statusCode}');
      debugPrint('✅ Response data: ${response.data}');

      if (response.isSuccess) {
        setState(() {
          isSuccess = true;
          attendanceTime = DateTime.now().toString();
        });

        countdownTimer?.cancel();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Ирц амжилттай бүртгэгдлээ!'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 3),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.message ?? 'Ирц бүртгэхэд алдаа гарлаа'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void goBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final minutes =
        remainingTime.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds =
        remainingTime.inSeconds.remainder(60).toString().padLeft(2, '0');

    return Scaffold(
      appBar: AppBar(title: const Text('QR Ирц'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                    child: _buildInfoCard('Грүппийн код',
                        widget.lessonGroupCode, Icons.school, Colors.blue)),
                const SizedBox(width: 12),
                Expanded(
                    child: _buildInfoCard(
                        'Огноо', widget.date, Icons.date_range, Colors.purple)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                    child: _buildInfoCard('Хичээлийн нэр', widget.lessonName,
                        Icons.menu_book, Colors.orange)),
                const SizedBox(width: 12),
                Expanded(
                    child: _buildInfoCard(
                        'Багш', widget.teacher, Icons.person, Colors.green)),
              ],
            ),
            const SizedBox(height: 30),
            _buildCountdownTimer(minutes, seconds),
            const SizedBox(height: 30),
            _buildAttendanceSection(),
            const SizedBox(height: 30),
            _buildBackButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
      String title, String value, IconData icon, Color color) {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(height: 8),
          Text(title,
              style: const TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 4),
          Text(value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildCountdownTimer(String minutes, String seconds) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.yellow.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.yellow.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.timer, color: Colors.orange),
          const SizedBox(width: 12),
          Text(
            '⏳ Үлдсэн хугацаа: $minutes:$seconds',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.orange.shade900),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        children: [
          Icon(isSuccess ? Icons.check_circle : Icons.touch_app,
              size: 60, color: isSuccess ? Colors.green : Colors.blue),
          const SizedBox(height: 16),
          Text(isSuccess ? 'Ирц амжилттай!' : 'Ирц өгөх',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isSuccess
                      ? Colors.green.shade900
                      : Colors.blue.shade900)),
          const SizedBox(height: 8),
          Text(
            isSuccess
                ? 'Таны ирц амжилттай бүртгэгдлээ'
                : 'Доорх товчийг дарж ирцээ өгнө үү',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade700),
          ),
          if (isSuccess && attendanceTime != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text('Таны ирц өгсөн цаг:\n$attendanceTime',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.green.shade800)),
            ),
          if (!isSuccess) const SizedBox(height: 20),
          if (!isSuccess)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : submitAttendance,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Ирц өгөх', style: TextStyle(fontSize: 16)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBackButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => StudentTabbarScreen()),
          );
        },
        icon: const Icon(Icons.arrow_back),
        label: const Text('Буцах'),
      ),
    );
  }
}
