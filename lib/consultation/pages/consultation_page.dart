import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/consultation_provider.dart';
import '../models/consultation_data.dart';
import '../widgets/progress_indicator_widget.dart';
import 'patient_demographics_page.dart';
import 'medical_history_page.dart';
import 'physical_examination_page.dart';
import 'laboratory_results_page.dart';
import 'ai_consultation_page.dart';

class ConsultationPage extends ConsumerWidget {
  const ConsultationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final consultationData = ref.watch(consultationProvider);
    final consultationNotifier = ref.read(consultationProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Progress Indicator
            Container(
              padding: const EdgeInsets.all(16),
              color: Theme.of(context).colorScheme.surface,
              child: ConsultationProgressIndicator(
                currentStep: consultationData.currentStep,
                onStepTapped: (step) {
                  // Allow navigation to previous completed steps
                  if (step <= consultationData.currentStep) {
                    consultationNotifier.goToStep(step);
                  }
                },
              ),
            ),

            // Page Content
            Expanded(child: _buildCurrentPage(consultationData.currentStep)),

            // Navigation Bar
            _buildNavigationBar(
              context,
              consultationData,
              consultationNotifier,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentPage(int currentStep) {
    switch (currentStep) {
      case 0:
        return const PatientDemographicsPage();
      case 1:
        return const MedicalHistoryPage();
      case 2:
        return const PhysicalExaminationPage();
      case 3:
        return const LaboratoryResultsPage();
      case 4:
        return const AIConsultationPage();
      default:
        return const PatientDemographicsPage();
    }
  }

  Widget _buildNavigationBar(
    BuildContext context,
    ConsultationData consultationData,
    ConsultationNotifier consultationNotifier,
  ) {
    final canProceed = consultationNotifier.canProceedToNextStep();
    final isFirstStep = consultationData.currentStep == 0;
    final isLastStep = consultationData.currentStep == 4;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Previous Button
          if (!isFirstStep)
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => consultationNotifier.previousStep(),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Önceki'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
            ),

          if (!isFirstStep) const SizedBox(width: 16),

          // Next/Complete Button
          Expanded(
            flex: isFirstStep ? 1 : 1,
            child: FilledButton.icon(
              onPressed: canProceed
                  ? () {
                      if (isLastStep) {
                        consultationNotifier.completeConsultation();
                        _showCompletionDialog(context);
                      } else {
                        consultationNotifier.nextStep();
                      }
                    }
                  : null,
              icon: Icon(isLastStep ? Icons.check : Icons.arrow_forward),
              label: Text(isLastStep ? 'Konsültasyonu Tamamla' : 'Sonraki'),
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showCompletionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konsültasyon Tamamlandı'),
        content: const Text(
          'Konsültasyon başarıyla tamamlandı. AI analizi ve önerileri kaydedildi.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop(); // Return to main screen
            },
            child: const Text('Tamam'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Start new consultation
              final consultationNotifier = ProviderScope.containerOf(
                context,
              ).read(consultationProvider.notifier);
              consultationNotifier.startNewConsultation();
            },
            child: const Text('Yeni Konsültasyon'),
          ),
        ],
      ),
    );
  }
}
