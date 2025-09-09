class ConsultationData {
  // Step 1: Patient Demographics
  final PatientDemographics? demographics;

  // Step 2: Medical History
  final MedicalHistory? medicalHistory;

  // Step 3: Physical Examination
  final PhysicalExamination? physicalExamination;

  // Step 4: Laboratory Results
  final LaboratoryResults? laboratoryResults;

  // Step 5: AI Consultation
  final AIConsultation? aiConsultation;

  final int currentStep;
  final bool isCompleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ConsultationData({
    this.demographics,
    this.medicalHistory,
    this.physicalExamination,
    this.laboratoryResults,
    this.aiConsultation,
    this.currentStep = 0,
    this.isCompleted = false,
    this.createdAt,
    this.updatedAt,
  });

  ConsultationData copyWith({
    PatientDemographics? demographics,
    MedicalHistory? medicalHistory,
    PhysicalExamination? physicalExamination,
    LaboratoryResults? laboratoryResults,
    AIConsultation? aiConsultation,
    int? currentStep,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ConsultationData(
      demographics: demographics ?? this.demographics,
      medicalHistory: medicalHistory ?? this.medicalHistory,
      physicalExamination: physicalExamination ?? this.physicalExamination,
      laboratoryResults: laboratoryResults ?? this.laboratoryResults,
      aiConsultation: aiConsultation ?? this.aiConsultation,
      currentStep: currentStep ?? this.currentStep,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'demographics': demographics?.toJson(),
      'medicalHistory': medicalHistory?.toJson(),
      'physicalExamination': physicalExamination?.toJson(),
      'laboratoryResults': laboratoryResults?.toJson(),
      'aiConsultation': aiConsultation?.toJson(),
      'currentStep': currentStep,
      'isCompleted': isCompleted,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory ConsultationData.fromJson(Map<String, dynamic> json) {
    return ConsultationData(
      demographics: json['demographics'] != null
          ? PatientDemographics.fromJson(json['demographics'])
          : null,
      medicalHistory: json['medicalHistory'] != null
          ? MedicalHistory.fromJson(json['medicalHistory'])
          : null,
      physicalExamination: json['physicalExamination'] != null
          ? PhysicalExamination.fromJson(json['physicalExamination'])
          : null,
      laboratoryResults: json['laboratoryResults'] != null
          ? LaboratoryResults.fromJson(json['laboratoryResults'])
          : null,
      aiConsultation: json['aiConsultation'] != null
          ? AIConsultation.fromJson(json['aiConsultation'])
          : null,
      currentStep: json['currentStep'] ?? 0,
      isCompleted: json['isCompleted'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
    );
  }
}

class PatientDemographics {
  final int age;
  final String gender;
  final double weight; // kg
  final double height; // cm
  final String? patientId;
  final String? name;
  final DateTime? dateOfBirth;

  const PatientDemographics({
    required this.age,
    required this.gender,
    required this.weight,
    required this.height,
    this.patientId,
    this.name,
    this.dateOfBirth,
  });

  PatientDemographics copyWith({
    int? age,
    String? gender,
    double? weight,
    double? height,
    String? patientId,
    String? name,
    DateTime? dateOfBirth,
  }) {
    return PatientDemographics(
      age: age ?? this.age,
      gender: gender ?? this.gender,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      patientId: patientId ?? this.patientId,
      name: name ?? this.name,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'age': age,
      'gender': gender,
      'weight': weight,
      'height': height,
      'patientId': patientId,
      'name': name,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
    };
  }

  factory PatientDemographics.fromJson(Map<String, dynamic> json) {
    return PatientDemographics(
      age: json['age'],
      gender: json['gender'],
      weight: json['weight'].toDouble(),
      height: json['height'].toDouble(),
      patientId: json['patientId'],
      name: json['name'],
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.parse(json['dateOfBirth'])
          : null,
    );
  }
}

class MedicalHistory {
  final String chiefComplaint;
  final String presentIllness;
  final String? pastMedicalHistory;
  final String? medications;
  final String? allergies;
  final String? familyHistory;
  final String? socialHistory;
  final String? reviewOfSystems;

  const MedicalHistory({
    required this.chiefComplaint,
    required this.presentIllness,
    this.pastMedicalHistory,
    this.medications,
    this.allergies,
    this.familyHistory,
    this.socialHistory,
    this.reviewOfSystems,
  });

  MedicalHistory copyWith({
    String? chiefComplaint,
    String? presentIllness,
    String? pastMedicalHistory,
    String? medications,
    String? allergies,
    String? familyHistory,
    String? socialHistory,
    String? reviewOfSystems,
  }) {
    return MedicalHistory(
      chiefComplaint: chiefComplaint ?? this.chiefComplaint,
      presentIllness: presentIllness ?? this.presentIllness,
      pastMedicalHistory: pastMedicalHistory ?? this.pastMedicalHistory,
      medications: medications ?? this.medications,
      allergies: allergies ?? this.allergies,
      familyHistory: familyHistory ?? this.familyHistory,
      socialHistory: socialHistory ?? this.socialHistory,
      reviewOfSystems: reviewOfSystems ?? this.reviewOfSystems,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'chiefComplaint': chiefComplaint,
      'presentIllness': presentIllness,
      'pastMedicalHistory': pastMedicalHistory,
      'medications': medications,
      'allergies': allergies,
      'familyHistory': familyHistory,
      'socialHistory': socialHistory,
      'reviewOfSystems': reviewOfSystems,
    };
  }

  factory MedicalHistory.fromJson(Map<String, dynamic> json) {
    return MedicalHistory(
      chiefComplaint: json['chiefComplaint'],
      presentIllness: json['presentIllness'],
      pastMedicalHistory: json['pastMedicalHistory'],
      medications: json['medications'],
      allergies: json['allergies'],
      familyHistory: json['familyHistory'],
      socialHistory: json['socialHistory'],
      reviewOfSystems: json['reviewOfSystems'],
    );
  }
}

class PhysicalExamination {
  // Vital Signs
  final VitalSigns? vitalSigns;

  // General Appearance
  final String? generalAppearance;

  // System Examinations
  final String? headNeckExam;
  final String? cardiovascularExam;
  final String? respiratoryExam;
  final String? abdominalExam;
  final String? neurologicalExam;
  final String? musculoskeletalExam;
  final String? skinExam;
  final String? otherFindings;

  const PhysicalExamination({
    this.vitalSigns,
    this.generalAppearance,
    this.headNeckExam,
    this.cardiovascularExam,
    this.respiratoryExam,
    this.abdominalExam,
    this.neurologicalExam,
    this.musculoskeletalExam,
    this.skinExam,
    this.otherFindings,
  });

  PhysicalExamination copyWith({
    VitalSigns? vitalSigns,
    String? generalAppearance,
    String? headNeckExam,
    String? cardiovascularExam,
    String? respiratoryExam,
    String? abdominalExam,
    String? neurologicalExam,
    String? musculoskeletalExam,
    String? skinExam,
    String? otherFindings,
  }) {
    return PhysicalExamination(
      vitalSigns: vitalSigns ?? this.vitalSigns,
      generalAppearance: generalAppearance ?? this.generalAppearance,
      headNeckExam: headNeckExam ?? this.headNeckExam,
      cardiovascularExam: cardiovascularExam ?? this.cardiovascularExam,
      respiratoryExam: respiratoryExam ?? this.respiratoryExam,
      abdominalExam: abdominalExam ?? this.abdominalExam,
      neurologicalExam: neurologicalExam ?? this.neurologicalExam,
      musculoskeletalExam: musculoskeletalExam ?? this.musculoskeletalExam,
      skinExam: skinExam ?? this.skinExam,
      otherFindings: otherFindings ?? this.otherFindings,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vitalSigns': vitalSigns?.toJson(),
      'generalAppearance': generalAppearance,
      'headNeckExam': headNeckExam,
      'cardiovascularExam': cardiovascularExam,
      'respiratoryExam': respiratoryExam,
      'abdominalExam': abdominalExam,
      'neurologicalExam': neurologicalExam,
      'musculoskeletalExam': musculoskeletalExam,
      'skinExam': skinExam,
      'otherFindings': otherFindings,
    };
  }

  factory PhysicalExamination.fromJson(Map<String, dynamic> json) {
    return PhysicalExamination(
      vitalSigns: json['vitalSigns'] != null
          ? VitalSigns.fromJson(json['vitalSigns'])
          : null,
      generalAppearance: json['generalAppearance'],
      headNeckExam: json['headNeckExam'],
      cardiovascularExam: json['cardiovascularExam'],
      respiratoryExam: json['respiratoryExam'],
      abdominalExam: json['abdominalExam'],
      neurologicalExam: json['neurologicalExam'],
      musculoskeletalExam: json['musculoskeletalExam'],
      skinExam: json['skinExam'],
      otherFindings: json['otherFindings'],
    );
  }
}

class VitalSigns {
  final double? temperature; // Celsius
  final int? systolicBP;
  final int? diastolicBP;
  final int? heartRate;
  final int? respiratoryRate;
  final double? oxygenSaturation;
  final double? bodyMassIndex;

  const VitalSigns({
    this.temperature,
    this.systolicBP,
    this.diastolicBP,
    this.heartRate,
    this.respiratoryRate,
    this.oxygenSaturation,
    this.bodyMassIndex,
  });

  VitalSigns copyWith({
    double? temperature,
    int? systolicBP,
    int? diastolicBP,
    int? heartRate,
    int? respiratoryRate,
    double? oxygenSaturation,
    double? bodyMassIndex,
  }) {
    return VitalSigns(
      temperature: temperature ?? this.temperature,
      systolicBP: systolicBP ?? this.systolicBP,
      diastolicBP: diastolicBP ?? this.diastolicBP,
      heartRate: heartRate ?? this.heartRate,
      respiratoryRate: respiratoryRate ?? this.respiratoryRate,
      oxygenSaturation: oxygenSaturation ?? this.oxygenSaturation,
      bodyMassIndex: bodyMassIndex ?? this.bodyMassIndex,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'temperature': temperature,
      'systolicBP': systolicBP,
      'diastolicBP': diastolicBP,
      'heartRate': heartRate,
      'respiratoryRate': respiratoryRate,
      'oxygenSaturation': oxygenSaturation,
      'bodyMassIndex': bodyMassIndex,
    };
  }

  factory VitalSigns.fromJson(Map<String, dynamic> json) {
    return VitalSigns(
      temperature: json['temperature']?.toDouble(),
      systolicBP: json['systolicBP'],
      diastolicBP: json['diastolicBP'],
      heartRate: json['heartRate'],
      respiratoryRate: json['respiratoryRate'],
      oxygenSaturation: json['oxygenSaturation']?.toDouble(),
      bodyMassIndex: json['bodyMassIndex']?.toDouble(),
    );
  }
}

class LaboratoryResults {
  final String? labWork;
  final String? imaging;
  final String? diagnosticTests;
  final String? clinicalImpression;
  final String? differentialDiagnosis;

  const LaboratoryResults({
    this.labWork,
    this.imaging,
    this.diagnosticTests,
    this.clinicalImpression,
    this.differentialDiagnosis,
  });

  LaboratoryResults copyWith({
    String? labWork,
    String? imaging,
    String? diagnosticTests,
    String? clinicalImpression,
    String? differentialDiagnosis,
  }) {
    return LaboratoryResults(
      labWork: labWork ?? this.labWork,
      imaging: imaging ?? this.imaging,
      diagnosticTests: diagnosticTests ?? this.diagnosticTests,
      clinicalImpression: clinicalImpression ?? this.clinicalImpression,
      differentialDiagnosis:
          differentialDiagnosis ?? this.differentialDiagnosis,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'labWork': labWork,
      'imaging': imaging,
      'diagnosticTests': diagnosticTests,
      'clinicalImpression': clinicalImpression,
      'differentialDiagnosis': differentialDiagnosis,
    };
  }

  factory LaboratoryResults.fromJson(Map<String, dynamic> json) {
    return LaboratoryResults(
      labWork: json['labWork'],
      imaging: json['imaging'],
      diagnosticTests: json['diagnosticTests'],
      clinicalImpression: json['clinicalImpression'],
      differentialDiagnosis: json['differentialDiagnosis'],
    );
  }
}

class AIConsultation {
  final String? aiResponse;
  final String? recommendedTreatment;
  final String? followUpPlan;
  final String? additionalTests;
  final String? warnings;
  final DateTime? consultationDate;
  final bool isProcessing;

  const AIConsultation({
    this.aiResponse,
    this.recommendedTreatment,
    this.followUpPlan,
    this.additionalTests,
    this.warnings,
    this.consultationDate,
    this.isProcessing = false,
  });

  AIConsultation copyWith({
    String? aiResponse,
    String? recommendedTreatment,
    String? followUpPlan,
    String? additionalTests,
    String? warnings,
    DateTime? consultationDate,
    bool? isProcessing,
  }) {
    return AIConsultation(
      aiResponse: aiResponse ?? this.aiResponse,
      recommendedTreatment: recommendedTreatment ?? this.recommendedTreatment,
      followUpPlan: followUpPlan ?? this.followUpPlan,
      additionalTests: additionalTests ?? this.additionalTests,
      warnings: warnings ?? this.warnings,
      consultationDate: consultationDate ?? this.consultationDate,
      isProcessing: isProcessing ?? this.isProcessing,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'aiResponse': aiResponse,
      'recommendedTreatment': recommendedTreatment,
      'followUpPlan': followUpPlan,
      'additionalTests': additionalTests,
      'warnings': warnings,
      'consultationDate': consultationDate?.toIso8601String(),
      'isProcessing': isProcessing,
    };
  }

  factory AIConsultation.fromJson(Map<String, dynamic> json) {
    return AIConsultation(
      aiResponse: json['aiResponse'],
      recommendedTreatment: json['recommendedTreatment'],
      followUpPlan: json['followUpPlan'],
      additionalTests: json['additionalTests'],
      warnings: json['warnings'],
      consultationDate: json['consultationDate'] != null
          ? DateTime.parse(json['consultationDate'])
          : null,
      isProcessing: json['isProcessing'] ?? false,
    );
  }
}

// Enums for structured data
enum Gender {
  male,
  female,
  other;

  String get turkishName {
    switch (this) {
      case Gender.male:
        return 'Erkek';
      case Gender.female:
        return 'Kadın';
      case Gender.other:
        return 'Diğer';
    }
  }

  String get jsonValue {
    switch (this) {
      case Gender.male:
        return 'erkek';
      case Gender.female:
        return 'kadın';
      case Gender.other:
        return 'diğer';
    }
  }

  static Gender fromJsonValue(String value) {
    switch (value) {
      case 'erkek':
        return Gender.male;
      case 'kadın':
        return Gender.female;
      case 'diğer':
        return Gender.other;
      default:
        return Gender.other;
    }
  }
}

enum ConsultationStep {
  demographics(0, 'Hasta Demografikleri'),
  medicalHistory(1, 'Tıbbi Geçmiş'),
  physicalExamination(2, 'Fizik Muayene'),
  laboratoryResults(3, 'Laboratuvar Sonuçları'),
  aiConsultation(4, 'AI Konsültasyon');

  const ConsultationStep(this.stepIndex, this.title);

  final int stepIndex;
  final String title;

  static ConsultationStep fromIndex(int index) {
    return ConsultationStep.values.firstWhere(
      (step) => step.stepIndex == index,
      orElse: () => ConsultationStep.demographics,
    );
  }
}
