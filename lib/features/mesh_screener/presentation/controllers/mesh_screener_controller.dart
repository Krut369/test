import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/utils/common_util.dart';

import '../../data/models/mech_screener_db_model.dart';
import '../../data/models/mesh_screener_model.dart';
import '../../data/models/mesh_screener_result_model.dart';
import '../../data/models/mech_571_db_model.dart';
import '../../data/models/material_list_model.dart';
import '../../domain/repositories/mesh_screener_repository.dart';

enum ScreenerStep { selectUnit, selectLoop, selectMaterial, inputTemp, showResult }

class MeshScreenerController extends GetxController {
  final MeshScreenerRepository _repository;
  final Uuid _uuid = const Uuid();

  MeshScreenerController(this._repository);

  // State
  final currentStep = ScreenerStep.selectUnit.obs;
  final isLoading = true.obs;

  
  // Selections
  final selectedProcessUnit = Rxn<MechScreenerModel>();
  final selectedCorrosionLoop = Rxn<CorrosionLoopDatum>();
  
  // Material can be complex, but let's base it on MaterialListModel primarily
  final selectedMaterialModel = Rxn<MaterialListModel>(); 
  final selectedMaterialName = RxnString();
  
  // To handle the MechScreenerDb as material data source if needed (from old logic)
  final selectedMaterialDbData = Rxn<MechScreenerDb>();

  final TextEditingController tempController = TextEditingController();
  final tempInput = "".obs;

  // Data
  final processUnits = <MechScreenerModel>[].obs;
  final allMechDb = <MechScreenerDb>[].obs;
  final mech571DbList = <Mech571Db>[].obs;
  final allMaterials = <MaterialListModel>[].obs;
  final finalResultMechanisms = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    tempController.addListener(() {
      tempInput.value = tempController.text;
    });
    init();
  }

  Future<void> init() async {
    isLoading.value = true;
    
    try {
      final results = await Future.wait([
        _repository.getProcessUnits(),
        _repository.getMechScreenerDB(),
        _repository.getMech571DB(),
        _repository.getMaterials(),
      ]);

      processUnits.assignAll(results[0] as List<MechScreenerModel>);
      allMechDb.assignAll(results[1] as List<MechScreenerDb>);
      mech571DbList.assignAll(results[2] as List<Mech571Db>);
      allMaterials.assignAll(results[3] as List<MaterialListModel>);
    } catch (e) {
      debugPrint('Error loading Mesh Screener data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // --- Actions for Steps ---

  void setProcessUnit(MechScreenerModel? unit) {
    selectedProcessUnit.value = unit;
  }

  void setCorrosionLoop(CorrosionLoopDatum? loop) {
    selectedCorrosionLoop.value = loop;
  }

  void setMaterial(MaterialListModel? material) {
    selectedMaterialModel.value = material;
    if (material != null) {
      selectedMaterialName.value = material.materialName;
      // Reset implicit DB material if we selected explicit one
      selectedMaterialDbData.value = null;
    }
  }

  // Backwards compatibility if logic required setting MechScreenerDb as material
  // In previous code logic: if (tempSelection is MechScreenerDb) ...
  // This likely happened if the material step fell back to showing DB entries?
  // But Material Step seems to only show allMaterials (MaterialListModel).
  // I will stick to MaterialListModel for safety unless I find otherwise.
  
  void nextStep() {
    switch (currentStep.value) {
      case ScreenerStep.selectUnit:
        if (selectedProcessUnit.value != null) {
          currentStep.value = ScreenerStep.selectLoop;
        }
        break;
      case ScreenerStep.selectLoop:
         if (selectedCorrosionLoop.value != null) {
          currentStep.value = ScreenerStep.selectMaterial;
         }
        break;
      case ScreenerStep.selectMaterial:
         if (selectedMaterialName.value != null) {
          currentStep.value = ScreenerStep.inputTemp;
         }
        break;
      case ScreenerStep.inputTemp:
        if (tempController.text.isNotEmpty) {
          calculateResults();
          currentStep.value = ScreenerStep.showResult;
        }
        break;
      case ScreenerStep.showResult:
        resetToStart();
        return;
    }
  }

  void previousStep() {
    switch (currentStep.value) {
      case ScreenerStep.selectLoop:
        currentStep.value = ScreenerStep.selectUnit;
        selectedCorrosionLoop.value = null; // Optional: Reset next selection?
        break;
      case ScreenerStep.selectMaterial:
        currentStep.value = ScreenerStep.selectLoop;
        selectedMaterialModel.value = null;
        selectedMaterialName.value = null;
        break;
      case ScreenerStep.inputTemp:
        currentStep.value = ScreenerStep.selectMaterial;
        break;
      case ScreenerStep.showResult:
        currentStep.value = ScreenerStep.inputTemp;
        break;
      case ScreenerStep.selectUnit:
        break;
    }
  }



  void calculateResults() {
    final materialName = selectedMaterialName.value ?? selectedMaterialDbData.value?.materialofConstruction ?? "";
    if (materialName.isEmpty) return;

    final matchingDbEntries = allMechDb.where((e) => 
      e.typeOfUnit.toLowerCase().trim() == selectedProcessUnit.value?.typeOfProcess.toLowerCase().trim() &&
      e.corrosionLoop.toLowerCase().trim() == selectedCorrosionLoop.value?.corrosionLoop.toLowerCase().trim() &&
      e.materialofConstruction.toLowerCase().trim() == materialName.toLowerCase().trim()
    ).toList();

    final inputTemp = num.tryParse(tempController.text) ?? 0;
    final results = <String>[];

    for (var entry in matchingDbEntries) {
      final mech571 = mech571DbList.firstWhereOrNull((e) => 
        e.api571PfdDamageId.toString() == entry.hiddenDamageId.toString()
      );
      
      if (mech571 != null) {
        if (inputTemp >= mech571.minTemp && inputTemp <= mech571.maxTemp) {
          results.add(mech571.api571DamageMechanism);
        }
      } else if (entry.hiddenProbableDamageMechanisms != null && 
                 entry.hiddenProbableDamageMechanisms!.isNotEmpty) {
        final fallbackMechs = entry.hiddenProbableDamageMechanisms!.split(',').map((e) => e.trim());
        for (var m in fallbackMechs) {
          if (!results.contains(m)) results.add(m);
        }
      }
    }

    finalResultMechanisms.assignAll(results.isEmpty 
        ? ["No damage mechanisms found for this condition."] 
        : results);

    _logOutput(materialName, inputTemp);
  }

  void _logOutput(String materialName, num inputTemp) {
    final finalResult = MechScreenerResultModel()
      ..id = _uuid.v1()
      ..typeOfProcessUnit = selectedProcessUnit.value?.typeOfProcess ?? ""
      ..corrosionLoop = selectedCorrosionLoop.value?.corrosionLoop ?? ""
      ..materialOfConstruction = materialName
      ..temperature = inputTemp
      ..mech571Result = finalResultMechanisms.map((e) => {"mechanism": e}).toList()
      ..currentDate = getCurrentDateTime();

    debugPrint('--- JSON OUTPUT ---');
    debugPrint(const JsonEncoder.withIndent('  ').convert(finalResult.toJson()));
  }

  void resetToStart() {
    currentStep.value = ScreenerStep.selectUnit;
    selectedProcessUnit.value = null;
    selectedCorrosionLoop.value = null;
    selectedMaterialModel.value = null;
    selectedMaterialName.value = null;
    selectedMaterialDbData.value = null;
    tempController.clear();
    finalResultMechanisms.clear();
  }

  @override
  void onClose() {
    tempController.dispose();
    super.onClose();
  }
}
