import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ToastService {
  ToastService._();,

  static String _webSolid(Color color) {
    final String hex = color.toARGB32().toRadixString(16).padLeft(8, '0');
    return '#${hex.substring(2)}';
  }

  static Future<bool?> _show({
    required String message,
    Toast toastLength = Toast.LENGTH_SHORT,
    ToastGravity gravity = ToastGravity.BOTTOM,
    required Color backgroundColor,
    Color textColor = Colors.white,
    double fontSize = 16,
    int timeInSecForIosWeb = 1,
    String webPosition = 'right',
    String? webBgColor,
    bool webShowClose = false,
  }) {
    return Fluttertoast.showToast(
      msg: message,
      toastLength: toastLength,
      gravity: gravity,
      backgroundColor: backgroundColor,
      textColor: textColor,
      fontSize: fontSize,
      timeInSecForIosWeb: timeInSecForIosWeb,
      webPosition: webPosition,
      webBgColor: webBgColor ?? _webSolid(backgroundColor),
      webShowClose: webShowClose,
    );
  }

  static Future<bool?> showCorrectToast() {
    return _show(
      message: 'Jawaban benar. Kerja bagus!',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.green.shade700,
      textColor: Colors.white,
      fontSize: 16,
      timeInSecForIosWeb: 1,
      webPosition: 'center',
      webBgColor: 'linear-gradient(to right, #0f9b0f, #38ef7d)',
      webShowClose: false,
    );
  }

  static Future<bool?> showWrongToast() {
    return _show(
      message: 'Jawaban salah. Tetap semangat!',
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.TOP,
      backgroundColor: Colors.red.shade700,
      textColor: Colors.white,
      fontSize: 15,
      timeInSecForIosWeb: 2,
      webPosition: 'left',
      webBgColor: 'linear-gradient(to right, #93291e, #ed213a)',
      webShowClose: true,
    );
  }

  static Future<bool?> showStartToast() {
    return _show(
      message: 'Kuis dimulai. Semoga berhasil!',
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.CENTER,
      backgroundColor: Colors.blue.shade700,
      textColor: Colors.white,
      fontSize: 17,
      timeInSecForIosWeb: 2,
      webPosition: 'center',
      webBgColor: 'linear-gradient(to right, #1d2b64, #4b79a1)',
      webShowClose: false,
    );
  }

  static Future<bool?> showEndToast() {
    return _show(
      message: 'Kuis selesai!',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      backgroundColor: Colors.deepPurple.shade600,
      textColor: Colors.white,
      fontSize: 16,
      timeInSecForIosWeb: 2,
      webPosition: 'right',
      webBgColor: 'linear-gradient(to right, #41295a, #2f0743)',
      webShowClose: false,
    );
  }

  static Future<bool?> showHighScoreToast() {
    return _show(
      message: 'Skor tinggi. Performa luar biasa!',
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.CENTER,
      backgroundColor: Colors.teal.shade700,
      textColor: Colors.yellow.shade100,
      fontSize: 18,
      timeInSecForIosWeb: 3,
      webPosition: 'center',
      webBgColor: 'linear-gradient(to right, #134e5e, #71b280)',
      webShowClose: true,
    );
  }

  static Future<bool?> showLowScoreToast() {
    return _show(
      message: 'Skor rendah. Pelajari lagi dan coba ulang!',
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.orange.shade800,
      textColor: Colors.white,
      fontSize: 15,
      timeInSecForIosWeb: 3,
      webPosition: 'left',
      webBgColor: 'linear-gradient(to right, #f7971e, #ffd200)',
      webShowClose: true,
    );
  }

  static Future<bool?> showNextQuestionToast(int nextQuestionNumber) {
    return _show(
      message: 'Lanjut ke soal $nextQuestionNumber',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      backgroundColor: Colors.indigo.shade700,
      textColor: Colors.white,
      fontSize: 14,
      timeInSecForIosWeb: 1,
      webPosition: 'right',
      webBgColor: 'linear-gradient(to right, #283048, #859398)',
      webShowClose: false,
    );
  }

  static Future<bool?> showRetryToast() {
    return _show(
      message: 'Kuis diulang. Kamu pasti bisa!',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      backgroundColor: Colors.cyan.shade800,
      textColor: Colors.white,
      fontSize: 16,
      timeInSecForIosWeb: 2,
      webPosition: 'center',
      webBgColor: 'linear-gradient(to right, #0f2027, #2c5364)',
      webShowClose: true,
    );
  }

  static Future<bool?> showAnswerSelectedToast(String selectedAnswer) {
    return _show(
      message: 'Dipilih: $selectedAnswer',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.blueGrey.shade700,
      textColor: Colors.white,
      fontSize: 14,
      timeInSecForIosWeb: 1,
      webPosition: 'left',
      webBgColor: 'linear-gradient(to right, #232526, #414345)',
      webShowClose: false,
    );
  }

  static Future<bool?> showErrorToast() {
    return _show(
      message: 'Kamu sudah memilih jawaban untuk soal ini.',
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.TOP,
      backgroundColor: Colors.black87,
      textColor: Colors.red.shade100,
      fontSize: 14,
      timeInSecForIosWeb: 2,
      webPosition: 'right',
      webBgColor: 'linear-gradient(to right, #000000, #434343)',
      webShowClose: true,
    );
  }
}
