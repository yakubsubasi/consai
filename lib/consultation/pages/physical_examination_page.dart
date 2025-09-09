import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/consultation_provider.dart';
import '../models/consultation_data.dart';
import '../widgets/progress_indicator_widget.dart';

class PhysicalExaminationPage extends ConsumerStatefulWidget {
  const PhysicalExaminationPage({super.key});

  @override
  ConsumerState<PhysicalExaminationPage> createState() =>
      _PhysicalExaminationPageState();
}

class _PhysicalExaminationPageState
    extends ConsumerState<PhysicalExaminationPage> {
  final _formKey = GlobalKey<FormState>();

  // Vital Signs Controllers
  late TextEditingController _temperatureController;
  late TextEditingController _systolicBPController;
  late TextEditingController _diastolicBPController;
  late TextEditingController _heartRateController;
  late TextEditingController _respiratoryRateController;
  late TextEditingController _oxygenSaturationController;

  // Examination Controllers
  late TextEditingController _generalAppearanceController;
  late TextEditingController _headNeckController;
  late TextEditingController _cardiovascularController;
  late TextEditingController _respiratoryController;
  late TextEditingController _abdominalController;
  late TextEditingController _neurologicalController;
  late TextEditingController _musculoskeletalController;
  late TextEditingController _skinController;
  late TextEditingController _otherFindingsController;

  @override
  void initState() {
    super.initState();
    _initializeControllers();

    // Load existing data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final physicalExam = ref.read(consultationProvider).physicalExamination;
      if (physicalExam != null) {
        _loadExistingData(physicalExam);
      }
    });
  }

  void _initializeControllers() {
    _temperatureController = TextEditingController();
    _systolicBPController = TextEditingController();
    _diastolicBPController = TextEditingController();
    _heartRateController = TextEditingController();
    _respiratoryRateController = TextEditingController();
    _oxygenSaturationController = TextEditingController();
    _generalAppearanceController = TextEditingController();
    _headNeckController = TextEditingController();
    _cardiovascularController = TextEditingController();
    _respiratoryController = TextEditingController();
    _abdominalController = TextEditingController();
    _neurologicalController = TextEditingController();
    _musculoskeletalController = TextEditingController();
    _skinController = TextEditingController();
    _otherFindingsController = TextEditingController();
  }

  void _loadExistingData(PhysicalExamination physicalExam) {
    final vitalSigns = physicalExam.vitalSigns;
    if (vitalSigns != null) {
      _temperatureController.text = vitalSigns.temperature?.toString() ?? '';
      _systolicBPController.text = vitalSigns.systolicBP?.toString() ?? '';
      _diastolicBPController.text = vitalSigns.diastolicBP?.toString() ?? '';
      _heartRateController.text = vitalSigns.heartRate?.toString() ?? '';
      _respiratoryRateController.text =
          vitalSigns.respiratoryRate?.toString() ?? '';
      _oxygenSaturationController.text =
          vitalSigns.oxygenSaturation?.toString() ?? '';
    }

    _generalAppearanceController.text = physicalExam.generalAppearance ?? '';
    _headNeckController.text = physicalExam.headNeckExam ?? '';
    _cardiovascularController.text = physicalExam.cardiovascularExam ?? '';
    _respiratoryController.text = physicalExam.respiratoryExam ?? '';
    _abdominalController.text = physicalExam.abdominalExam ?? '';
    _neurologicalController.text = physicalExam.neurologicalExam ?? '';
    _musculoskeletalController.text = physicalExam.musculoskeletalExam ?? '';
    _skinController.text = physicalExam.skinExam ?? '';
    _otherFindingsController.text = physicalExam.otherFindings ?? '';

    setState(() {});
  }

  @override
  void dispose() {
    _temperatureController.dispose();
    _systolicBPController.dispose();
    _diastolicBPController.dispose();
    _heartRateController.dispose();
    _respiratoryRateController.dispose();
    _oxygenSaturationController.dispose();
    _generalAppearanceController.dispose();
    _headNeckController.dispose();
    _cardiovascularController.dispose();
    _respiratoryController.dispose();
    _abdominalController.dispose();
    _neurologicalController.dispose();
    _musculoskeletalController.dispose();
    _skinController.dispose();
    _otherFindingsController.dispose();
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
              // Vital Signs
              StepCard(
                title: 'Vital Bulgular',
                subtitle: 'Temel yaşam bulguları ve BMI bilgileri',
                child: Column(
                  children: [
                    // Temperature and Blood Pressure
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _temperatureController,
                            decoration: const InputDecoration(
                              labelText: 'Vücut Sıcaklığı',
                              hintText: '36.5',
                              suffixText: '°C',
                              prefixIcon: Icon(Icons.thermostat),
                            ),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d+\.?\d{0,1}'),
                              ),
                            ],
                            onChanged: (_) => _saveData(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: _systolicBPController,
                                  decoration: const InputDecoration(
                                    labelText: 'Sistolik',
                                    hintText: '120',
                                    prefixIcon: Icon(Icons.favorite),
                                  ),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  onChanged: (_) => _saveData(),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text('/'),
                              ),
                              Expanded(
                                child: TextFormField(
                                  controller: _diastolicBPController,
                                  decoration: const InputDecoration(
                                    labelText: 'Diyastolik',
                                    hintText: '80',
                                    suffixText: 'mmHg',
                                  ),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  onChanged: (_) => _saveData(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Heart Rate, Respiratory Rate, Oxygen Saturation
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _heartRateController,
                            decoration: const InputDecoration(
                              labelText: 'Nabız',
                              hintText: '72',
                              suffixText: '/dk',
                              prefixIcon: Icon(Icons.monitor_heart),
                            ),
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            onChanged: (_) => _saveData(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: _respiratoryRateController,
                            decoration: const InputDecoration(
                              labelText: 'Solunum',
                              hintText: '16',
                              suffixText: '/dk',
                              prefixIcon: Icon(Icons.air),
                            ),
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            onChanged: (_) => _saveData(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: _oxygenSaturationController,
                            decoration: const InputDecoration(
                              labelText: 'SpO2',
                              hintText: '98',
                              suffixText: '%',
                              prefixIcon: Icon(Icons.bloodtype),
                            ),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d+\.?\d{0,1}'),
                              ),
                            ],
                            onChanged: (_) => _saveData(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // BMI Display from Demographics
                    _buildBMIDisplay(),
                  ],
                ),
              ),

              // General Appearance
              StepCard(
                title: 'Genel Görünüm',
                subtitle: 'Hastanın genel durumu ve görünümü',
                child: TextFormField(
                  controller: _generalAppearanceController,
                  decoration: const InputDecoration(
                    hintText:
                        'Hastanın genel durumu, bilinç durumu, kooperasyon, oryantasyon...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                  onChanged: (_) => _saveData(),
                ),
              ),

              // System Examinations
              StepCard(
                title: 'Sistem Muayeneleri',
                subtitle: 'Organal sistem muayene bulguları',
                child: Column(
                  children: [
                    _buildSystemExamField(
                      'Baş-Boyun Muayenesi',
                      _headNeckController,
                      'Gözler, kulaklar, burun, boğaz, boyun palpasyonu...',
                    ),
                    const SizedBox(height: 16),
                    _buildSystemExamField(
                      'Kardiyovasküler Muayene',
                      _cardiovascularController,
                      'Kalp sesleri, üfürüm, nabız, ödem...',
                    ),
                    const SizedBox(height: 16),
                    _buildSystemExamField(
                      'Solunum Sistemi Muayenesi',
                      _respiratoryController,
                      'Solunum sesleri, ral, ronküs, wheezing...',
                    ),
                    const SizedBox(height: 16),
                    _buildSystemExamField(
                      'Abdominal Muayene',
                      _abdominalController,
                      'İnspeksiyon, auskültasyon, palpasyon, perküsyon...',
                    ),
                    const SizedBox(height: 16),
                    _buildSystemExamField(
                      'Nörolojik Muayene',
                      _neurologicalController,
                      'Bilinç, motor, duyusal, refleksler...',
                    ),
                    const SizedBox(height: 16),
                    _buildSystemExamField(
                      'Kas-İskelet Sistemi',
                      _musculoskeletalController,
                      'Eklem hareket açıklığı, kas gücü, deformite...',
                    ),
                    const SizedBox(height: 16),
                    _buildSystemExamField(
                      'Cilt-Deri Muayenesi',
                      _skinController,
                      'Renk, nemlilik, lezyonlar, döküntüler...',
                    ),
                  ],
                ),
              ),

              // Other Findings
              StepCard(
                title: 'Diğer Bulgular',
                subtitle: 'Ek muayene bulguları ve gözlemler',
                child: TextFormField(
                  controller: _otherFindingsController,
                  decoration: const InputDecoration(
                    hintText: 'Diğer önemli bulgular, gözlemler...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  onChanged: (_) => _saveData(),
                ),
              ),

              // Quick Assessment Tools
              StepCard(
                title: 'Hızlı Değerlendirme Araçları',
                child: _buildQuickAssessmentTools(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSystemExamField(
    String title,
    TextEditingController controller,
    String hint,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            border: const OutlineInputBorder(),
          ),
          maxLines: 2,
          onChanged: (_) => _saveData(),
        ),
      ],
    );
  }

  Widget _buildBMIDisplay() {
    final demographics = ref.watch(consultationProvider).demographics;
    if (demographics != null) {
      final bmi =
          demographics.weight /
          ((demographics.height / 100) * (demographics.height / 100));
      final bmiCategory = _getBMICategory(bmi);

      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).colorScheme.secondaryContainer.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(Icons.calculate, size: 20),
            const SizedBox(width: 8),
            Text(
              'BMI: ${bmi.toStringAsFixed(1)} kg/m² ($bmiCategory)',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      );
    }
    return const SizedBox.shrink();
  }

  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Zayıf';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Fazla kilolu';
    return 'Obez';
  }

  Widget _buildQuickAssessmentTools() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hızlı Eklemeler:',
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            _buildQuickFindingChip('Normal', ''),
            _buildQuickFindingChip('Doğal', ''),
            _buildQuickFindingChip('Patolojik bulgu yok', ''),
            _buildQuickFindingChip('Hassasiyet (+)', ''),
            _buildQuickFindingChip('Organomegali (-)', ''),
            _buildQuickFindingChip('Ödem (-)', ''),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickFindingChip(String label, String systemKey) {
    return ActionChip(
      label: Text(label),
      onPressed: () {
        // Add to the currently focused field or general findings
        _otherFindingsController.text +=
            (_otherFindingsController.text.isEmpty ? '' : '. ') + label;
        _saveData();
      },
    );
  }

  void _saveData() {
    final vitalSigns = VitalSigns(
      temperature: double.tryParse(_temperatureController.text),
      systolicBP: int.tryParse(_systolicBPController.text),
      diastolicBP: int.tryParse(_diastolicBPController.text),
      heartRate: int.tryParse(_heartRateController.text),
      respiratoryRate: int.tryParse(_respiratoryRateController.text),
      oxygenSaturation: double.tryParse(_oxygenSaturationController.text),
    );

    final physicalExamination = PhysicalExamination(
      vitalSigns: vitalSigns,
      generalAppearance: _generalAppearanceController.text.isNotEmpty
          ? _generalAppearanceController.text
          : null,
      headNeckExam: _headNeckController.text.isNotEmpty
          ? _headNeckController.text
          : null,
      cardiovascularExam: _cardiovascularController.text.isNotEmpty
          ? _cardiovascularController.text
          : null,
      respiratoryExam: _respiratoryController.text.isNotEmpty
          ? _respiratoryController.text
          : null,
      abdominalExam: _abdominalController.text.isNotEmpty
          ? _abdominalController.text
          : null,
      neurologicalExam: _neurologicalController.text.isNotEmpty
          ? _neurologicalController.text
          : null,
      musculoskeletalExam: _musculoskeletalController.text.isNotEmpty
          ? _musculoskeletalController.text
          : null,
      skinExam: _skinController.text.isNotEmpty ? _skinController.text : null,
      otherFindings: _otherFindingsController.text.isNotEmpty
          ? _otherFindingsController.text
          : null,
    );

    ref
        .read(consultationProvider.notifier)
        .updatePhysicalExamination(physicalExamination);
  }
}
