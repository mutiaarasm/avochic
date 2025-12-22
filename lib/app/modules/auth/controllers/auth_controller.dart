import 'package:get/get.dart';
import '../../../data/services/api_service.dart';
import 'package:get_storage/get_storage.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;

  // REGISTER
  Future<void> register(String name, String email, String password, String confirmPassword) async {
    try {
      isLoading.value = true;

      // 🟢 Tambahkan print di sini untuk cek data yang dikirim
      print("🟢 Request Register dikirim:");
      print("Name: $name");
      print("Email: $email");
      print("Password: $password");
      print("Confirm Password: $confirmPassword");

      final result = await ApiService.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: confirmPassword,
      );

      // 🟢 Tambahkan print di sini untuk lihat respon dari backend
      print("🟢 Response dari API Register:");
      print(result);

      if (result['status'] == true || result['success'] == true) {
        Get.snackbar('Sukses', result['message'] ?? 'OTP dikirim ke email kamu.');
        Get.toNamed('/otp', arguments: {'email': email});
      } else {
        Get.snackbar('Gagal', result['message'] ?? 'Gagal mengirim OTP.');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
      print("🔥 ERROR di register(): $e");
    } finally {
      isLoading.value = false;
    }
  }

  // VERIFY OTP
 Future<void> verifyOtp(String email, String otp) async {
    try {
      isLoading.value = true;

      print("🟢 Request Verify OTP: $email, kode: $otp");

      final result = await ApiService.verifyOtp(email: email, otp: otp);
      print("🟢 Response dari API Verify OTP:");
      print(result);

      if (result['status'] == true || result['success'] == true) {
        Get.snackbar('Sukses', result['message'] ?? 'Verifikasi berhasil!');
        Get.offAllNamed('/login');
      } else {
        Get.snackbar('Gagal', result['message'] ?? 'Kode OTP salah atau kadaluarsa.');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
      print("🔥 ERROR di verifyOtp(): $e");
    } finally {
      isLoading.value = false;
    }
  }
Future<void> login(String email, String password) async {
  if(email.isEmpty || password.isEmpty) {
    Get.snackbar('Error', 'Email dan password harus diisi');
    return;
  }

  final box = GetStorage(); // inisialisasi GetStorage

  try {
    isLoading.value = true;
    print("🟢 Request Login dikirim: Email=$email, Password=$password");

    final result = await ApiService.login(email: email, password: password);
    print("🟢 Response dari API Login:");
    print(result);

    final data = result['data'];
    print("DEBUG data: $data");
    final token = data['token'];
    final user = data['user'];
    print("DEBUG token: $token");
    print("DEBUG user: $user");

    if(result['status'] == true && data != null) {
      final token = data['token'];
      final user = data['user'];

      if(token != null && user != null) {
        await box.write('token', token);
        await box.write('user', user);

        print("✅ Token & user tersimpan di GetStorage");
        Get.snackbar('Sukses', result['message'] ?? 'Login berhasil');
        Get.offAllNamed('/main-nav');
      } else {
        Get.snackbar('Login Gagal', 'Token atau data user tidak tersedia');
      }
    } else {
      Get.snackbar('Login Gagal', result['message'] ?? 'Terjadi kesalahan');
    }

  } catch (e) {
    Get.snackbar('Error', 'Terjadi kesalahan: $e');
    print("🔥 ERROR di login(): $e");
  } finally {
    isLoading.value = false;
  }
}
}
