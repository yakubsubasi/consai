import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/consultation_provider.dart';
import '../models/consultation_data.dart';
import '../widgets/progress_indicator_widget.dart';

class LaboratoryResultsPage extends ConsumerStatefulWidget {
  const LaboratoryResultsPage({super.key});

  @override
  ConsumerState<LaboratoryResultsPage> createState() =>
      _LaboratoryResultsPageState();
}

class _LaboratoryResultsPageState extends ConsumerState<LaboratoryResultsPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _labWorkController;
  late TextEditingController _imagingController;
  late TextEditingController _diagnosticTestsController;
  late TextEditingController _clinicalImpressionController;
  late TextEditingController _differentialDiagnosisController;

  @override
  void initState() {
    super.initState();
    _labWorkController = TextEditingController();
    _imagingController = TextEditingController();
    _diagnosticTestsController = TextEditingController();
    _clinicalImpressionController = TextEditingController();
    _differentialDiagnosisController = TextEditingController();

    // Load existing data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final labResults = ref.read(consultationProvider).laboratoryResults;
      if (labResults != null) {
        _labWorkController.text = labResults.labWork ?? '';
        _imagingController.text = labResults.imaging ?? '';
        _diagnosticTestsController.text = labResults.diagnosticTests ?? '';
        _clinicalImpressionController.text =
            labResults.clinicalImpression ?? '';
        _differentialDiagnosisController.text =
            labResults.differentialDiagnosis ?? '';
      }
    });
  }

  @override
  void dispose() {
    _labWorkController.dispose();
    _imagingController.dispose();
    _diagnosticTestsController.dispose();
    _clinicalImpressionController.dispose();
    _differentialDiagnosisController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Laboratory Work
              StepCard(
                title: 'Laboratuvar Sonuçları',
                subtitle:
                    'Kan tahlilleri, idrar tetkikleri ve diğer laboratuvar testleri',
                child: Column(
                  children: [
                    TextFormField(
                      controller: _labWorkController,
                      decoration: const InputDecoration(
                        hintText: '''Kan Sayımı:
Hb: 14.2 g/dL, Hct: %42, WBC: 8200/µL, PLT: 280000/µL

Biyokimya:
Glikoz: 95 mg/dL, BUN: 18 mg/dL, Kreatinin: 0.9 mg/dL
ALT: 25 U/L, AST: 30 U/L

Elektrolit:
Na: 140 mEq/L, K: 4.2 mEq/L, Cl: 102 mEq/L

İdrar Tetkiki:
Renk: sarı, berrak, protein (-), glukoz (-), lökosit (-), eritrosit (-)''',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 8,
                      onChanged: (_) => _saveData(),
                    ),
                    const SizedBox(height: 12),
                    _buildCommonLabTests(),
                  ],
                ),
              ),

              // Imaging Studies
              StepCard(
                title: 'Görüntüleme Sonuçları',
                subtitle:
                    'Radyoloji, ultrason, MR, BT ve diğer görüntüleme tetkikleri',
                child: Column(
                  children: [
                    TextFormField(
                      controller: _imagingController,
                      decoration: const InputDecoration(
                        hintText: '''Akciğer Grafisi:
Kalp gölgesi normal boyutlarda, akciğer parankimi doğal, hilus normal

EKG:
Sinüs ritmi, kalp hızı: 72/dk, PR: 0.16 sn, QRS: 0.08 sn, normal EKG

Abdominal USG:
Karaciğer, safra kesesi, böbrekler normal görünümde

Ekokardiyografi:
LVEF: %60, kapak fonksiyonları normal''',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 6,
                      onChanged: (_) => _saveData(),
                    ),
                    const SizedBox(height: 12),
                    _buildCommonImagingStudies(),
                  ],
                ),
              ),

              // Diagnostic Tests
              StepCard(
                title: 'Özel Tanı Testleri',
                subtitle: 'Spirometri, holter, stres testi, endoskopi vb.',
                child: TextFormField(
                  controller: _diagnosticTestsController,
                  decoration: const InputDecoration(
                    hintText: '''Spirometri:
FVC: %85 beklenen, FEV1: %82 beklenen, FEV1/FVC: %78

Holter Monitörizasyonu:
24 saatlik kayıt: sinüs ritmi, aritmik episod saptanmadı

Endoskopi:
Üst GIS endoskopi: normal özofagus, mide ve duodenum''',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 4,
                  onChanged: (_) => _saveData(),
                ),
              ),

              // Clinical Impression
              StepCard(
                title: 'Klinik İzlenim',
                subtitle:
                    'Tüm bulgular ışığında klinik değerlendirme ve izlenim',
                child: TextFormField(
                  controller: _clinicalImpressionController,
                  decoration: const InputDecoration(
                    hintText: '''Hasta verilerinin toplu değerlendirilmesi:
- Ana şikayet ve sempatomlar
- Fizik muayene bulguları 
- Laboratuvar ve görüntüleme sonuçları
- Klinik tablo uyumu
- Muhtemel tanı yönelimi''',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 5,
                  onChanged: (_) => _saveData(),
                ),
              ),

              // Differential Diagnosis
              StepCard(
                title: 'Ayırıcı Tanı',
                subtitle: 'Benzer semptomlarla seyreden diğer hastalıklar',
                child: Column(
                  children: [
                    TextFormField(
                      controller: _differentialDiagnosisController,
                      decoration: const InputDecoration(
                        hintText: '''1. Primer tanı:
   - En olası tanı ve gerekçeleri

2. Ayırıcı tanılar:
   - Benzer belirtilerle seyreden hastalıklar
   - Ek inceleme gerektiren durumlar
   - Dışlanması gereken ciddi hastalıklar

3. Klinik karar:
   - Tanıya yönelik güven seviyesi
   - Ek tetkik ihtiyacı''',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 6,
                      onChanged: (_) => _saveData(),
                    ),
                    const SizedBox(height: 12),
                    _buildDifferentialDiagnosisHelpers(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCommonLabTests() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sık Kullanılan Lab Testleri:',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              _buildLabTestChip('Hemogram'),
              _buildLabTestChip('Biyokimya'),
              _buildLabTestChip('CRP'),
              _buildLabTestChip('Sedimentasyon'),
              _buildLabTestChip('Troponin'),
              _buildLabTestChip('D-Dimer'),
              _buildLabTestChip('HbA1c'),
              _buildLabTestChip('Tiroid Fonk.'),
              _buildLabTestChip('Lipid Profili'),
              _buildLabTestChip('B12-Folat'),
              _buildLabTestChip('İdrar Tetkiki'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCommonImagingStudies() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sık Kullanılan Görüntüleme:',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              _buildImagingChip('Akciğer Grafisi'),
              _buildImagingChip('EKG'),
              _buildImagingChip('Abdomen USG'),
              _buildImagingChip('Ekokardiyografi'),
              _buildImagingChip('Toraks BT'),
              _buildImagingChip('Abdomen BT'),
              _buildImagingChip('Kranial MR'),
              _buildImagingChip('Doppler USG'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDifferentialDiagnosisHelpers() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ayırıcı Tanı Kategorileri:',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              _buildDiagnosisChip('Enfeksiyöz'),
              _buildDiagnosisChip('Kardiyak'),
              _buildDiagnosisChip('Pulmoner'),
              _buildDiagnosisChip('Gastrointestinal'),
              _buildDiagnosisChip('Nörolojik'),
              _buildDiagnosisChip('Endokrin'),
              _buildDiagnosisChip('Onkolojik'),
              _buildDiagnosisChip('Romatizmal'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLabTestChip(String test) {
    return ActionChip(
      label: Text(test),
      onPressed: () {
        final addition = '\n\n$test:\n';
        _labWorkController.text += addition;
        _saveData();
      },
    );
  }

  Widget _buildImagingChip(String imaging) {
    return ActionChip(
      label: Text(imaging),
      onPressed: () {
        final addition = '\n\n$imaging:\n';
        _imagingController.text += addition;
        _saveData();
      },
    );
  }

  Widget _buildDiagnosisChip(String category) {
    return ActionChip(
      label: Text(category),
      onPressed: () {
        final addition = _differentialDiagnosisController.text.isEmpty
            ? '$category nedenler:\n- '
            : '\n\n$category nedenler:\n- ';
        _differentialDiagnosisController.text += addition;
        _saveData();
      },
    );
  }

  void _saveData() {
    final laboratoryResults = LaboratoryResults(
      labWork: _labWorkController.text.isNotEmpty
          ? _labWorkController.text
          : null,
      imaging: _imagingController.text.isNotEmpty
          ? _imagingController.text
          : null,
      diagnosticTests: _diagnosticTestsController.text.isNotEmpty
          ? _diagnosticTestsController.text
          : null,
      clinicalImpression: _clinicalImpressionController.text.isNotEmpty
          ? _clinicalImpressionController.text
          : null,
      differentialDiagnosis: _differentialDiagnosisController.text.isNotEmpty
          ? _differentialDiagnosisController.text
          : null,
    );

    ref
        .read(consultationProvider.notifier)
        .updateLaboratoryResults(laboratoryResults);
  }
}
