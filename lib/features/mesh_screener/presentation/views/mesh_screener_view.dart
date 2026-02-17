import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/mesh_screener_controller.dart';
import '../widgets/mesh_screener_form.dart';

class MeshScreenerView extends GetView<MeshScreenerController> {
  const MeshScreenerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Mesh Screener",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Obx(() => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : const Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  physics: BouncingScrollPhysics(),
                  child: MeshScreenerForm(),
                ),
              )),
      ),
    );
  }
}
