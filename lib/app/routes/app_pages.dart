import 'package:app_avocado/app/modules/kebun/views/detail_kebun_view.dart';
import 'package:app_avocado/app/modules/kebun/views/tambah_kebun_view.dart';
import 'package:app_avocado/app/modules/penyiraman/views/tambah_jadwal_penyiraman.dart';
import 'package:app_avocado/app/modules/tanam/views/tanam_form_view.dart';
import 'package:get/get.dart';

import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/views/auth_view.dart';
import '../modules/auth/views/login_view.dart';
import '../modules/auth/views/otp_view.dart';
import '../modules/auth/views/register_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/jobs/bindings/jobs_binding.dart';
import '../modules/jobs/views/jobs_view.dart';
import '../modules/kebun/bindings/kebun_binding.dart';
import '../modules/kebun/views/kebun_view.dart';
import '../modules/laporan/bindings/laporan_binding.dart';
import '../modules/laporan/views/laporan_view.dart';
import '../modules/main_nav/bindings/main_nav_binding.dart';
import '../modules/main_nav/views/main_nav_view.dart';
import '../modules/panen/bindings/panen_binding.dart';
import '../modules/panen/views/panen_view.dart';
import '../modules/pemupukan/bindings/pemupukan_binding.dart';
import '../modules/pemupukan/views/pemupukan_view.dart';
import '../modules/penyiraman/bindings/penyiraman_binding.dart';
import '../modules/penyiraman/views/penyiraman_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/tanam/bindings/tanam_binding.dart';
import '../modules/tanam/views/tanam_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () =>  LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.AUTH,
      page: () => const AuthView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: '/register',
      page: () => RegisterView(),
      binding: AuthBinding(),
    ),
    // GetPage(
    //   name: '/forgot-password',
    //   page: () => const ForgotPasswordView(),
    //   binding: AuthBinding(),
    // ),
    GetPage(
      name: '/otp',
      page: () => OtpView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.TANAM,
      page: () => const TanamView(),
      binding: TanamBinding(),
    ),
    GetPage(
      name: _Paths.PANEN,
      page: () => const PanenView(),
      binding: PanenBinding(),
    ),
    GetPage(
      name: _Paths.PENYIRAMAN,
      page: () =>  PenyiramanView(),
      binding: PenyiramanBinding(),
    ),
    GetPage(
      name: _Paths.PEMUPUKAN,
      page: () => const PemupukanView(),
      binding: PemupukanBinding(),
    ),
    GetPage(
      name: _Paths.LAPORAN,
      page: () => const LaporanView(),
      binding: LaporanBinding(),
    ),
    GetPage(
      name: _Paths.MAIN_NAV,
      page: () => const MainNavView(),
      binding: MainNavBinding(),
    ),
    GetPage(
      name: _Paths.JOBS,
      page: () => const JobsView(),
      binding: JobsBinding(),
    ),
    GetPage(
      name: _Paths.KEBUN,
      page: () =>  KebunView(),
      binding: KebunBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: '/tambah-kebun',
      page: () => TambahKebunView()
      ),
    GetPage(
      name: '/detail-kebun', 
      page: () => const DetailKebunView()
      ),

    GetPage(
      name: '/tanam-form',
      page: () => TanamFormView(),
      binding: TanamBinding(),
      ),
      GetPage(
      name: '/tambah-penyiraman',
      page: () => TambahJadwalPenyiramanView(),
      binding: PenyiramanBinding(), 
    )

  ];
}
