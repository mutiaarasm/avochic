import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/panen_controller.dart';

class PanenView extends GetView<PanenController> {
  const PanenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PanenView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'PanenView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
