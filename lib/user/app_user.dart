import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_user.g.dart';

enum UserTitle {
  pratisyenHekim('Pratisyen Hekim'),
  asistanDoktor('Asistan Doktor'),
  uzmanDoktor('Uzman Doktor'),
  tipOgrencisi('Tıp Öğrencisi');

  const UserTitle(this.displayName);
  final String displayName;
}

enum WorkExperience {
  ogrenciStajyer('Öğrenci/Stajyer'),
  zeroToOne('0-1 yıl'),
  oneToFive('1-5 yıl'),
  fiveToTen('5-10 yıl'),
  tenPlus('10+ yıl');

  const WorkExperience(this.displayName);
  final String displayName;
}

enum WorkArea {
  acilServis('Acil Servis'),
  poliklinik('Poliklinik'),
  servisKlinik('Servis/Klinik'),
  yogunBakim('Yoğun Bakım');

  const WorkArea(this.displayName);
  final String displayName;
}

enum InstitutionLevel {
  birinciBasamak('Birinci Basamak', 'Aile Sağlığı Merkezi, Muayenehane', '🏥'),
  ikinciBasamak('İkinci Basamak', 'Devlet Hastanesi, Özel Hastane', '🏨'),
  ucuncuBasamak(
    'Üçüncü Basamak',
    'Üniversite, Eğitim Araştırma Hastanesi',
    '🏛️',
  );

  const InstitutionLevel(this.displayName, this.description, this.icon);
  final String displayName;
  final String description;
  final String icon;
}

enum DiagnosticCapability {
  // Temel Testler
  rutinLaboratuvar('Rutin Laboratuvar'),
  titIdrarKulturu('TİT, İdrar Kültürü'),
  ekg('EKG'),

  // Görüntüleme
  direktGrafi('Direkt Grafi (Röntgen)'),
  ultrasonografi('Ultrasonografi (USG)'),
  dopplerUsg('Doppler USG'),

  // İleri Tetkikler
  bilgisayarliBt('Bilgisayarlı Tomografi (BT)'),
  manyetikRezonans('Manyetik Rezonans (MR)'),

  // Özel Testler
  endoskopiKolonoskopi('Endoskopi/Kolonoskopi'),
  ekokardiyografi('Ekokardiyografi'),
  emgEeg('EMG/EEG');

  const DiagnosticCapability(this.displayName);
  final String displayName;
}

enum ResponseDetailLevel {
  ozet(1, 'Özet'),
  orta(2, 'Orta'),
  detayli(3, 'Detaylı');

  const ResponseDetailLevel(this.value, this.displayName);
  final int value;
  final String displayName;
}

enum RecommendationApproach {
  kanitaDayli('Kanıta Dayalı'),
  praktikOdakli('Pratik Odaklı'),
  dengeli('Dengeli');

  const RecommendationApproach(this.displayName);
  final String displayName;
}

class AppUser {
  final String id;
  final UserTitle? title;
  final WorkExperience? experience;
  final WorkArea? workArea;
  final InstitutionLevel? institutionLevel;
  final Set<DiagnosticCapability> diagnosticCapabilities;
  final ResponseDetailLevel responseDetailLevel;
  final RecommendationApproach recommendationApproach;
  final bool useMedicalTerminology;
  final bool includePatientExplanations;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const AppUser({
    required this.id,
    this.title,
    this.experience,
    this.workArea,
    this.institutionLevel,
    this.diagnosticCapabilities = const {},
    this.responseDetailLevel = ResponseDetailLevel.orta,
    this.recommendationApproach = RecommendationApproach.dengeli,
    this.useMedicalTerminology = true,
    this.includePatientExplanations = false,
    required this.createdAt,
    this.updatedAt,
  });

  AppUser copyWith({
    String? id,
    UserTitle? title,
    WorkExperience? experience,
    WorkArea? workArea,
    InstitutionLevel? institutionLevel,
    Set<DiagnosticCapability>? diagnosticCapabilities,
    ResponseDetailLevel? responseDetailLevel,
    RecommendationApproach? recommendationApproach,
    bool? useMedicalTerminology,
    bool? includePatientExplanations,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AppUser(
      id: id ?? this.id,
      title: title ?? this.title,
      experience: experience ?? this.experience,
      workArea: workArea ?? this.workArea,
      institutionLevel: institutionLevel ?? this.institutionLevel,
      diagnosticCapabilities:
          diagnosticCapabilities ?? this.diagnosticCapabilities,
      responseDetailLevel: responseDetailLevel ?? this.responseDetailLevel,
      recommendationApproach:
          recommendationApproach ?? this.recommendationApproach,
      useMedicalTerminology:
          useMedicalTerminology ?? this.useMedicalTerminology,
      includePatientExplanations:
          includePatientExplanations ?? this.includePatientExplanations,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title?.name,
      'experience': experience?.name,
      'workArea': workArea?.name,
      'institutionLevel': institutionLevel?.name,
      'diagnosticCapabilities': diagnosticCapabilities
          .map((e) => e.name)
          .toList(),
      'responseDetailLevel': responseDetailLevel.name,
      'recommendationApproach': recommendationApproach.name,
      'useMedicalTerminology': useMedicalTerminology,
      'includePatientExplanations': includePatientExplanations,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'] as String,
      title: json['title'] != null
          ? UserTitle.values.firstWhere((e) => e.name == json['title'])
          : null,
      experience: json['experience'] != null
          ? WorkExperience.values.firstWhere(
              (e) => e.name == json['experience'],
            )
          : null,
      workArea: json['workArea'] != null
          ? WorkArea.values.firstWhere((e) => e.name == json['workArea'])
          : null,
      institutionLevel: json['institutionLevel'] != null
          ? InstitutionLevel.values.firstWhere(
              (e) => e.name == json['institutionLevel'],
            )
          : null,
      diagnosticCapabilities:
          (json['diagnosticCapabilities'] as List<dynamic>?)
              ?.map(
                (e) => DiagnosticCapability.values.firstWhere(
                  (cap) => cap.name == e,
                ),
              )
              .toSet() ??
          {},
      responseDetailLevel: json['responseDetailLevel'] != null
          ? ResponseDetailLevel.values.firstWhere(
              (e) => e.name == json['responseDetailLevel'],
            )
          : ResponseDetailLevel.orta,
      recommendationApproach: json['recommendationApproach'] != null
          ? RecommendationApproach.values.firstWhere(
              (e) => e.name == json['recommendationApproach'],
            )
          : RecommendationApproach.dengeli,
      useMedicalTerminology: json['useMedicalTerminology'] as bool? ?? true,
      includePatientExplanations:
          json['includePatientExplanations'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  bool get isComplete {
    return title != null &&
        experience != null &&
        workArea != null &&
        institutionLevel != null;
  }
}

// Riverpod provider for the current user
@riverpod
class CurrentUser extends _$CurrentUser {
  @override
  AppUser? build() {
    return null;
  }

  void updateUser(AppUser user) {
    state = user;
  }

  void clearUser() {
    state = null;
  }
}
