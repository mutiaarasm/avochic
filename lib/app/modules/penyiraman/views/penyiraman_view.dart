import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/penyiraman_controller.dart';

class PenyiramanView extends GetView<PenyiramanController> {
  const PenyiramanView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PenyiramanView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'PenyiramanView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
