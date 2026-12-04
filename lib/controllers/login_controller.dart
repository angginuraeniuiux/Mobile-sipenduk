import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final tmp = GetStorage();
  var isLoading = false.obs;

  void login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'NIK / Email dan Password tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );
      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        tmp.write('token', responseBody['access_token']);
        tmp.write('username', responseBody['user']['name']);
        tmp.write('email', responseBody['user']['email']);
        if (responseBody['user']['nik'] != null) {
          tmp.write('nik', responseBody['user']['nik']);
        }
        Get.snackbar(
          'Success',
          'Selamat Datang di Sipenduk',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFF43A047),
          colorText: Colors.white,
        );
        Get.offAllNamed('/dashboard');
      } else {
        Get.snackbar(
          'Error',
          responseBody['message'] ?? 'Login gagal: Periksa kembali akun Anda',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal terhubung ke server: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
