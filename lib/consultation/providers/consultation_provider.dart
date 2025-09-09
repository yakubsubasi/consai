import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/consultation_data.dart';

// Consultation Data Provider
final consultationProvider =
    StateNotifierProvider<ConsultationNotifier, ConsultationData>((ref) {
      return ConsultationNotifier();
    });

class ConsultationNotifier extends StateNotifier<ConsultationData> {
  ConsultationNotifier() : super(const ConsultationData()) {
    _loadFromStorage();
  }

  static const String _storageKey = 'consultation_draft';

  // Navigation Methods
  void nextStep() {
    if (state.currentStep < 4) {
      state = state.copyWith(currentStep: state.currentStep + 1);
      _saveToStorage();
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(currentStep: state.currentStep - 1);
      _saveToStorage();
    }
  }

  void goToStep(int step) {
    if (step >= 0 && step <= 4) {
      state = state.copyWith(currentStep: step);
      _saveToStorage();
    }
  }

  // Data Update Methods
  void updateDemographics(PatientDemographics demographics) {
    state = state.copyWith(
      demographics: demographics,
      updatedAt: DateTime.now(),
    );
    _saveToStorage();
  }

  void updateMedicalHistory(MedicalHistory medicalHistory) {
    state = state.copyWith(
      medicalHistory: medicalHistory,
      updatedAt: DateTime.now(),
    );
    _saveToStorage();
  }

  void updatePhysicalExamination(PhysicalExamination physicalExamination) {
    state = state.copyWith(
      physicalExamination: physicalExamination,
      updatedAt: DateTime.now(),
    );
    _saveToStorage();
  }

  void updateLaboratoryResults(LaboratoryResults laboratoryResults) {
    state = state.copyWith(
      laboratoryResults: laboratoryResults,
      updatedAt: DateTime.now(),
    );
    _saveToStorage();
  }

  void updateAIConsultation(AIConsultation aiConsultation) {
    state = state.copyWith(
      aiConsultation: aiConsultation,
      updatedAt: DateTime.now(),
    );
    _saveToStorage();
  }

  // AI Processing
  void setAIProcessing(bool isProcessing) {
    final currentAI = state.aiConsultation ?? const AIConsultation();
    state = state.copyWith(
      aiConsultation: currentAI.copyWith(isProcessing: isProcessing),
    );
  }

  // Consultation Management
  void startNewConsultation() {
    state = ConsultationData(
      currentStep: 0,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    _clearStorage();
  }

  void completeConsultation() {
    state = state.copyWith(isCompleted: true, updatedAt: DateTime.now());
    _saveToStorage();
  }

  // Validation Methods
  bool isStepValid(int step) {
    switch (step) {
      case 0: // Demographics
        return state.demographics != null;
      case 1: // Medical History
        return state.medicalHistory != null &&
            state.medicalHistory!.chiefComplaint.isNotEmpty &&
            state.medicalHistory!.presentIllness.isNotEmpty;
      case 2: // Physical Examination
        return state.physicalExamination != null;
      case 3: // Laboratory Results
        return state.laboratoryResults != null;
      case 4: // AI Consultation
        return state.aiConsultation != null;
      default:
        return false;
    }
  }

  bool canProceedToNextStep() {
    return isStepValid(state.currentStep);
  }

  // Storage Methods
  Future<void> _saveToStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = jsonEncode(state.toJson());
      await prefs.setString(_storageKey, jsonString);
    } catch (e) {
      // Handle storage error silently
    }
  }

  Future<void> _loadFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_storageKey);
      if (jsonString != null) {
        final jsonData = jsonDecode(jsonString);
        state = ConsultationData.fromJson(jsonData);
      }
    } catch (e) {
      // Handle load error silently
    }
  }

  Future<void> _clearStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_storageKey);
    } catch (e) {
      // Handle clear error silently
    }
  }

  // Generate structured data for AI
  Map<String, dynamic> getStructuredDataForAI() {
    return {
      'patientDemographics': state.demographics?.toJson(),
      'medicalHistory': state.medicalHistory?.toJson(),
      'physicalExamination': state.physicalExamination?.toJson(),
      'laboratoryResults': state.laboratoryResults?.toJson(),
      'consultationDate': DateTime.now().toIso8601String(),
    };
  }
}
