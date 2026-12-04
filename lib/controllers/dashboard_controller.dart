import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sipenduk/binding/dashboard.dart';

import 'dart:convert';

import 'package:http/http.dart' as http;

class DashboardController extends GetxController {
  final tmp = GetStorage();
  var token = ''.obs;
  var username = ''.obs;
  var email = ''.obs;
  var nik = ''.obs;
  var noKk = ''.obs;
  var alamat = ''.obs;
  var noHp = ''.obs;
  var role = ''.obs;
  var tabIndex = 0.obs;

  final isLoading = false.obs;
  final isLoadingProfile = false.obs;
  final totalUser = 0.obs;
  final totalRuangan = 0.obs;
  final totalBooking = 0.obs;
  final ruanganTersedia = 0.obs;

  void changeTabIndex(int index) {
    tabIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    token.value = tmp.read('token') ?? '';
    username.value = tmp.read('username') ?? 'Warga Tasikmalaya';
    email.value = tmp.read('email') ?? '-';
    dashboard();
    getUserProfile();
  }

  void dashboard() async {
    isLoading.value = true;

    try {
      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/dashboard'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${tmp.read('token')}',
        },
      );

      final Map<String, dynamic> responseBody = json.decode(response.body);
      DashboardModel.fromJson(responseBody);

      if (response.statusCode == 200) {
        totalUser.value = responseBody['totalUser'] ?? 0;
        totalRuangan.value = responseBody['totalRuangan'] ?? 0;
        totalBooking.value = responseBody['totalBooking'] ?? 0;
        ruanganTersedia.value = responseBody['ruanganTersedia'] ?? 0;
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getUserProfile() async {
    isLoadingProfile.value = true;

    try {
      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/user'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${tmp.read('token')}',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        final Map<String, dynamic> userData =
            responseBody['data'] is Map<String, dynamic>
            ? responseBody['data']
            : responseBody;

        username.value =
            (userData['name'] ?? userData['username'] ?? username.value)
                .toString();
        email.value = (userData['email'] ?? email.value).toString();
        nik.value = (userData['nik'] ?? '-').toString();
        noKk.value = (userData['no_kk'] ?? '-').toString();
        alamat.value = (userData['alamat'] ?? 'Kota Tasikmalaya').toString();
        noHp.value = (userData['no_hp'] ?? userData['telepon'] ?? '-')
            .toString();
        role.value = (userData['role'] ?? 'Masyarakat').toString();
      }
    } catch (e) {
      print('Error getUserProfile: $e');
    } finally {
      isLoadingProfile.value = false;
    }
  }

  void logout() {
    tmp.erase();
    Get.offAllNamed('/login');
  }
}
