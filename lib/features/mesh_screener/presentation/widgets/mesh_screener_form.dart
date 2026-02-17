import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:asint/core/theme/app_colors.dart';
import 'package:asint/core/widgets/common_textfield.dart';
import '../controllers/mesh_screener_controller.dart';
import 'steps/_step_radio_list.dart';

class MeshScreenerForm extends GetView<MeshScreenerController> {
  const MeshScreenerForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Obx(() {
          // Determine the content based on current step
          String title = "";
          Widget content = const SizedBox.shrink();
          bool isOkEnabled = false;

          switch (controller.currentStep.value) {
            case ScreenerStep.selectUnit:
              title = "Process Unit";
              content = StepRadioList(
                items: controller.processUnits,
                itemLabel: (i) => i.typeOfProcess,
                groupValue: controller.selectedProcessUnit.value,
                onChanged: controller.selectedProcessUnit,
              );
              isOkEnabled = controller.selectedProcessUnit.value != null;
              break;
              
            case ScreenerStep.selectLoop:
              title = "Corrosion Loop";
              // Depend on previous selection
              final loops = controller.selectedProcessUnit.value?.corrosionLoopData ?? [];
              content = StepRadioList(
                items: loops,
                itemLabel: (i) => i.corrosionLoop,
                groupValue: controller.selectedCorrosionLoop.value,
                onChanged: controller.selectedCorrosionLoop,
              );
              isOkEnabled = controller.selectedCorrosionLoop.value != null;
              break;
              
            case ScreenerStep.selectMaterial:
              title = "Material";
              content = StepRadioList(
                items: controller.allMaterials,
                itemLabel: (i) => i.materialName,
                groupValue: controller.selectedMaterialModel.value,
                onChanged: (val) {
                  controller.selectedMaterialModel.value = val;
                  if (val != null) controller.selectedMaterialName.value = val.materialName;
                },
              );
              isOkEnabled = controller.selectedMaterialModel.value != null;
              break;
              
            case ScreenerStep.inputTemp:
              title = "Temperature";
              content = _buildTemperatureStep();
              isOkEnabled = controller.tempInput.value.isNotEmpty;
              break;
              
            case ScreenerStep.showResult:
              title = "Probable Outcomes";
              content = _buildResultsStep();
              isOkEnabled = true; // Always can restart
              break;
          }

          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _FormHeader(
                title: title, 
                step: controller.currentStep.value.index + 1, 
                totalSteps: ScreenerStep.values.length
              ),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.6,
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: content,
                ),
              ),
              const SizedBox(height: 24),
              _FormActions(
                currentStep: controller.currentStep.value,
                isOkEnabled: isOkEnabled,
                onBack: controller.previousStep,
                onNext: controller.nextStep,
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildTemperatureStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Enter Operating Temperature",
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
        const SizedBox(height: 16),
        CommonTextFormField(
          controller: controller.tempController,
          labelText: "Temperature",
          hintText: "e.g. 450",
          keyboardType: TextInputType.number,
          enablePadding: false,
        ),
      ],
    );
  }

  Widget _buildResultsStep() {
    final mechanisms = controller.finalResultMechanisms;
    if (mechanisms.isEmpty) {
      return const Center(child: Text("No damage mechanisms found."));
    }

    return Column(
      children: mechanisms.map((mech) {
        final isWarning = mech.contains("No damage");
        
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: isWarning ? Colors.orange.shade50 : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isWarning ? Colors.orange.shade200 : Colors.grey.shade200,
            ),
          ),
          child: ListTile(
            leading: Icon(
              isWarning ? Icons.info_outline : Icons.warning_amber_rounded,
              color: isWarning ? Colors.orange : Colors.redAccent,
            ),
            title: Text(
              mech,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isWarning ? Colors.orange.shade900 : Colors.black87,
              ),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ),
        );
      }).toList(),
    );
  }
}

class _FormHeader extends StatelessWidget {
  final String title;
  final int step;
  final int totalSteps;

  const _FormHeader({
    required this.title, 
    required this.step, 
    required this.totalSteps
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Step $step of $totalSteps",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          title, 
          style: const TextStyle(
            fontSize: 24, 
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: step / totalSteps,
          backgroundColor: Colors.grey.shade200,
          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accentBlue),
          minHeight: 4,
        ),
      ],
    );
  }
}

class _FormActions extends StatelessWidget {
  final ScreenerStep currentStep;
  final bool isOkEnabled;
  final VoidCallback onBack;
  final VoidCallback onNext;

  const _FormActions({
    required this.currentStep,
    required this.isOkEnabled,
    required this.onBack,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final isLastStep = currentStep == ScreenerStep.showResult;
    final isFirstStep = currentStep == ScreenerStep.selectUnit;

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (!isFirstStep)
          TextButton(
            onPressed: onBack,
            style: TextButton.styleFrom(
              foregroundColor: Colors.grey.shade700,
            ),
            child: const Text("Back"),
          ),
        if (!isFirstStep) const SizedBox(width: 8),
        ElevatedButton(
          onPressed: isOkEnabled ? onNext : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accentBlue,
            foregroundColor: Colors.white,
            disabledBackgroundColor: Colors.grey.shade300,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          child: Text(
            isLastStep ? "Restart" : "Combine",
          ),
        ),
      ],
    );
  }
}
