import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/pemupukan_controller.dart';

class PemupukanView extends GetView<PemupukanController> {
  const PemupukanView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PemupukanView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'PemupukanView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
