import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_ai/firebase_ai.dart';
import '../providers/consultation_provider.dart';
import '../models/consultation_data.dart';
import '../widgets/progress_indicator_widget.dart';

class AIConsultationPage extends ConsumerStatefulWidget {
  const AIConsultationPage({super.key});

  @override
  ConsumerState<AIConsultationPage> createState() => _AIConsultationPageState();
}

class _AIConsultationPageState extends ConsumerState<AIConsultationPage> {
  bool _isProcessing = false;
  late TextEditingController _responseController;
  late TextEditingController _treatmentController;
  late TextEditingController _followUpController;
  late TextEditingController _additionalTestsController;
  late TextEditingController _warningsController;

  @override
  void initState() {
    super.initState();
    _responseController = TextEditingController();
    _treatmentController = TextEditingController();
    _followUpController = TextEditingController();
    _additionalTestsController = TextEditingController();
    _warningsController = TextEditingController();

    // Load existing data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final aiConsultation = ref.read(consultationProvider).aiConsultation;
      if (aiConsultation != null) {
        _responseController.text = aiConsultation.aiResponse ?? '';
        _treatmentController.text = aiConsultation.recommendedTreatment ?? '';
        _followUpController.text = aiConsultation.followUpPlan ?? '';
        _additionalTestsController.text = aiConsultation.additionalTests ?? '';
        _warningsController.text = aiConsultation.warnings ?? '';
        _isProcessing = aiConsultation.isProcessing;
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _responseController.dispose();
    _treatmentController.dispose();
    _followUpController.dispose();
    _additionalTestsController.dispose();
    _warningsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final consultationData = ref.watch(consultationProvider);
    final hasExistingAIResponse =
        consultationData.aiConsultation?.aiResponse?.isNotEmpty ?? false;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Patient Summary Card
            StepCard(
              title: 'Hasta Özeti',
              subtitle: 'AI konsültasyonu için toplanan veriler',
              child: _buildPatientSummary(consultationData),
            ),

            // AI Consultation Button
            if (!hasExistingAIResponse)
              StepCard(
                title: 'AI Konsültasyon',
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).colorScheme.primaryContainer.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.psychology,
                            size: 48,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'AI Konsültasyon Başlat',
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Toplanan hasta verilerini AI ile analiz ederek klinik değerlendirme ve öneriler alın.',
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          if (_isProcessing)
                            const Column(
                              children: [
                                CircularProgressIndicator(),
                                SizedBox(height: 8),
                                Text('AI analizi yapılıyor...'),
                              ],
                            )
                          else
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton.icon(
                                onPressed:
                                    _canStartConsultation(consultationData)
                                    ? () =>
                                          _startAIConsultation(consultationData)
                                    : null,
                                icon: const Icon(Icons.smart_toy),
                                label: const Text('AI Konsültasyonu Başlat'),
                                style: FilledButton.styleFrom(
                                  minimumSize: const Size(double.infinity, 56),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (!_canStartConsultation(consultationData)) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.errorContainer.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.warning,
                              color: Theme.of(context).colorScheme.error,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'AI konsültasyonu için minimum hasta demografik bilgileri ve ana şikayet gereklidir.',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.error,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

            // AI Response Display
            if (hasExistingAIResponse) ...[
              StepCard(
                title: 'AI Değerlendirme Sonucu',
                subtitle: 'AI tarafından oluşturulan klinik analiz',
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Theme.of(
                        context,
                      ).colorScheme.outline.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.smart_toy,
                            color: Theme.of(context).colorScheme.primary,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'AI Klinik Değerlendirme',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SelectableText(
                        _responseController.text,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),

              // Recommended Treatment
              StepCard(
                title: 'Önerilen Tedavi',
                subtitle: 'AI tarafından önerilen tedavi yaklaşımları',
                child: TextFormField(
                  controller: _treatmentController,
                  decoration: const InputDecoration(
                    hintText: 'AI tarafından önerilen tedavi planı...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 4,
                  onChanged: (_) => _saveAIData(),
                ),
              ),

              // Follow-up Plan
              StepCard(
                title: 'Takip Planı',
                subtitle: 'Önerilen kontrol ve takip programı',
                child: TextFormField(
                  controller: _followUpController,
                  decoration: const InputDecoration(
                    hintText:
                        'Kontrol sıklığı, takip testleri, gözlem kriterleri...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  onChanged: (_) => _saveAIData(),
                ),
              ),

              // Additional Tests
              StepCard(
                title: 'Ek Tetkik Önerileri',
                subtitle: 'Tanıyı desteklemek için önerilen ek incelemeler',
                child: TextFormField(
                  controller: _additionalTestsController,
                  decoration: const InputDecoration(
                    hintText:
                        'Önerilen ek laboratuvar, görüntüleme veya özel testler...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  onChanged: (_) => _saveAIData(),
                ),
              ),

              // Warnings and Precautions
              StepCard(
                title: 'Uyarılar ve Dikkat Edilecek Noktalar',
                subtitle: 'Önemli uyarılar ve izlem gerektiren durumlar',
                child: TextFormField(
                  controller: _warningsController,
                  decoration: const InputDecoration(
                    hintText:
                        'Kritik bulgular, acil durumlar, komplikasyon riskleri...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  onChanged: (_) => _saveAIData(),
                ),
              ),

              // Regenerate Button
              StepCard(
                title: 'Yeniden Analiz',
                child: OutlinedButton.icon(
                  onPressed: _isProcessing
                      ? null
                      : () => _startAIConsultation(
                          consultationData,
                          isRegeneration: true,
                        ),
                  icon: const Icon(Icons.refresh),
                  label: const Text('AI Analizi Yenile'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPatientSummary(ConsultationData data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (data.demographics != null) ...[
          _buildSummarySection('Hasta Bilgileri:', [
            'Yaş: ${data.demographics!.age}',
            'Cinsiyet: ${Gender.fromJsonValue(data.demographics!.gender).turkishName}',
            'Kilo: ${data.demographics!.weight} kg',
            'Boy: ${data.demographics!.height} cm',
            if (data.demographics!.name?.isNotEmpty == true)
              'Ad: ${data.demographics!.name}',
          ]),
        ],

        if (data.medicalHistory != null) ...[
          const SizedBox(height: 12),
          _buildSummarySection('Tıbbi Öykü:', [
            'Ana Şikayet: ${data.medicalHistory!.chiefComplaint}',
            'Mevcut Hastalık: ${data.medicalHistory!.presentIllness}',
            if (data.medicalHistory!.pastMedicalHistory?.isNotEmpty == true)
              'Geçmiş Öykü: ${data.medicalHistory!.pastMedicalHistory}',
            if (data.medicalHistory!.medications?.isNotEmpty == true)
              'İlaçlar: ${data.medicalHistory!.medications}',
          ]),
        ],

        if (data.physicalExamination != null) ...[
          const SizedBox(height: 12),
          _buildSummarySection('Fizik Muayene:', [
            if (data.physicalExamination!.vitalSigns != null)
              'Vital Bulgular: Mevcut',
            if (data.physicalExamination!.generalAppearance?.isNotEmpty == true)
              'Genel Görünüm: ${data.physicalExamination!.generalAppearance}',
          ]),
        ],

        if (data.laboratoryResults != null) ...[
          const SizedBox(height: 12),
          _buildSummarySection('Laboratuvar/Görüntüleme:', [
            if (data.laboratoryResults!.labWork?.isNotEmpty == true)
              'Lab Sonuçları: Mevcut',
            if (data.laboratoryResults!.imaging?.isNotEmpty == true)
              'Görüntüleme: Mevcut',
            if (data.laboratoryResults!.clinicalImpression?.isNotEmpty == true)
              'Klinik İzlenim: Mevcut',
          ]),
        ],
      ],
    );
  }

  Widget _buildSummarySection(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 2),
            child: Text(
              '• $item',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ),
      ],
    );
  }

  bool _canStartConsultation(ConsultationData data) {
    return data.demographics != null &&
        data.medicalHistory != null &&
        data.medicalHistory!.chiefComplaint.isNotEmpty;
  }

  Future<void> _startAIConsultation(
    ConsultationData data, {
    bool isRegeneration = false,
  }) async {
    setState(() {
      _isProcessing = true;
    });

    final notifier = ref.read(consultationProvider.notifier);
    notifier.setAIProcessing(true);

    try {
      // Prepare structured data for AI
      final structuredData = notifier.getStructuredDataForAI();

      // Create AI prompt
      final prompt = _createAIPrompt(structuredData);

      // Call Firebase AI (Gemini)
      final model = FirebaseAI.googleAI().generativeModel(
        model: 'gemini-2.5-flash-lite',
      );

      final response = await model.generateContent([Content.text(prompt)]);

      final aiResponse = response.text ?? 'AI yanıtı alınamadı.';

      // Parse AI response and extract sections
      final parsedResponse = _parseAIResponse(aiResponse);

      // Update consultation data
      final aiConsultation = AIConsultation(
        aiResponse: parsedResponse['analysis'] ?? aiResponse,
        recommendedTreatment: parsedResponse['treatment'],
        followUpPlan: parsedResponse['followUp'],
        additionalTests: parsedResponse['tests'],
        warnings: parsedResponse['warnings'],
        consultationDate: DateTime.now(),
        isProcessing: false,
      );

      notifier.updateAIConsultation(aiConsultation);

      // Update text controllers
      _responseController.text = aiConsultation.aiResponse ?? '';
      _treatmentController.text = aiConsultation.recommendedTreatment ?? '';
      _followUpController.text = aiConsultation.followUpPlan ?? '';
      _additionalTestsController.text = aiConsultation.additionalTests ?? '';
      _warningsController.text = aiConsultation.warnings ?? '';
    } catch (e) {
      // Handle error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('AI konsültasyonu sırasında hata oluştu: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      setState(() {
        _isProcessing = false;
      });
      notifier.setAIProcessing(false);
    }
  }

  String _createAIPrompt(Map<String, dynamic> data) {
    return '''
Sen deneyimli bir doktorsun. Aşağıdaki hasta verilerini analiz et ve kapsamlı bir tıbbi değerlendirme yap.

HASTA VERİLERİ:
${data.toString()}

Lütfen aşağıdaki başlıklar altında detaylı analiz yap:

## KLİNİK ANALİZ
- Hasta verilerinin toplu değerlendirmesi
- Ana şikayet ve semptomların analizi
- Fizik muayene bulgularının yorumu
- Laboratuvar/görüntüleme sonuçlarının değerlendirmesi

## ÖNERİLEN TEDAVİ
- Primer tedavi yaklaşımları
- İlaç önerileri (genel kategoriler)
- Non-farmakolojik yaklaşımlar
- Yaşam tarzı önerileri

## TAKİP PLANI
- Kontrol sıklığı
- İzlenmesi gereken parametreler
- Hastalık progresyonu kriterleri
- Hasta eğitimi konuları

## EK TESTLERİ
- Tanıyı destekleyecek ek tetkikler
- Ayırıcı tanı için gerekli incelemeler
- İleriye dönük risk değerlendirme testleri

## UYARILAR
- Kritik bulgular ve kırmızı bayraklar
- Acil müdahale gerektiren durumlar
- Komplikasyon riskleri
- Hasta güvenliği önlemleri

ÖNEMLI: Bu değerlendirme sadece eğitim amaçlıdır. Kesin tanı ve tedavi için mutlaka uzman doktor görüşü alınmalıdır.
''';
  }

  Map<String, String> _parseAIResponse(String response) {
    final sections = <String, String>{};

    // Try to extract different sections based on headers
    final lines = response.split('\n');
    String currentSection = 'analysis';
    String currentContent = '';

    for (final line in lines) {
      if (line.toLowerCase().contains('tedavi')) {
        sections[currentSection] = currentContent.trim();
        currentSection = 'treatment';
        currentContent = '';
      } else if (line.toLowerCase().contains('takip')) {
        sections[currentSection] = currentContent.trim();
        currentSection = 'followUp';
        currentContent = '';
      } else if (line.toLowerCase().contains('test') ||
          line.toLowerCase().contains('tetkik')) {
        sections[currentSection] = currentContent.trim();
        currentSection = 'tests';
        currentContent = '';
      } else if (line.toLowerCase().contains('uyarı') ||
          line.toLowerCase().contains('dikkat')) {
        sections[currentSection] = currentContent.trim();
        currentSection = 'warnings';
        currentContent = '';
      } else {
        currentContent += '$line\n';
      }
    }

    // Add the last section
    sections[currentSection] = currentContent.trim();

    return sections;
  }

  void _saveAIData() {
    final currentAI = ref.read(consultationProvider).aiConsultation;
    if (currentAI != null) {
      final updatedAI = currentAI.copyWith(
        recommendedTreatment: _treatmentController.text.isNotEmpty
            ? _treatmentController.text
            : null,
        followUpPlan: _followUpController.text.isNotEmpty
            ? _followUpController.text
            : null,
        additionalTests: _additionalTestsController.text.isNotEmpty
            ? _additionalTestsController.text
            : null,
        warnings: _warningsController.text.isNotEmpty
            ? _warningsController.text
            : null,
      );

      ref.read(consultationProvider.notifier).updateAIConsultation(updatedAI);
    }
  }
}
