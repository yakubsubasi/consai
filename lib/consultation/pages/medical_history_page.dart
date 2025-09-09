import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/consultation_provider.dart';
import '../models/consultation_data.dart';
import '../widgets/progress_indicator_widget.dart';

class MedicalHistoryPage extends ConsumerStatefulWidget {
  const MedicalHistoryPage({super.key});

  @override
  ConsumerState<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
}

class _MedicalHistoryPageState extends ConsumerState<MedicalHistoryPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _chiefComplaintController;
  late TextEditingController _presentIllnessController;
  late TextEditingController _pastMedicalHistoryController;
  late TextEditingController _medicationsController;
  late TextEditingController _allergiesController;
  late TextEditingController _familyHistoryController;
  late TextEditingController _socialHistoryController;
  late TextEditingController _reviewOfSystemsController;

  @override
  void initState() {
    super.initState();
    _chiefComplaintController = TextEditingController();
    _presentIllnessController = TextEditingController();
    _pastMedicalHistoryController = TextEditingController();
    _medicationsController = TextEditingController();
    _allergiesController = TextEditingController();
    _familyHistoryController = TextEditingController();
    _socialHistoryController = TextEditingController();
    _reviewOfSystemsController = TextEditingController();

    // Load existing data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final medicalHistory = ref.read(consultationProvider).medicalHistory;
      if (medicalHistory != null) {
        _chiefComplaintController.text = medicalHistory.chiefComplaint;
        _presentIllnessController.text = medicalHistory.presentIllness;
        _pastMedicalHistoryController.text =
            medicalHistory.pastMedicalHistory ?? '';
        _medicationsController.text = medicalHistory.medications ?? '';
        _allergiesController.text = medicalHistory.allergies ?? '';
        _familyHistoryController.text = medicalHistory.familyHistory ?? '';
        _socialHistoryController.text = medicalHistory.socialHistory ?? '';
        _reviewOfSystemsController.text = medicalHistory.reviewOfSystems ?? '';
      }
    });
  }

  @override
  void dispose() {
    _chiefComplaintController.dispose();
    _presentIllnessController.dispose();
    _pastMedicalHistoryController.dispose();
    _medicationsController.dispose();
    _allergiesController.dispose();
    _familyHistoryController.dispose();
    _socialHistoryController.dispose();
    _reviewOfSystemsController.dispose();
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
              // Chief Complaint
              StepCard(
                title: 'Ana Şikayet',
                subtitle: 'Hastanın başvuru nedenini detaylı olarak açıklayın',
                child: TextFormField(
                  controller: _chiefComplaintController,
                  decoration: const InputDecoration(
                    hintText: 'Hastanın ana şikayetini detaylı olarak yazın...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Ana şikayet gereklidir';
                    }
                    if (value.trim().length < 10) {
                      return 'Ana şikayet en az 10 karakter olmalıdır';
                    }
                    return null;
                  },
                  onChanged: (_) => _saveData(),
                ),
              ),

              // Present Illness
              StepCard(
                title: 'Mevcut Hastalık Öyküsü',
                subtitle: 'Şikayetin başlangıcı, seyri ve ilişkili semptomları',
                child: TextFormField(
                  controller: _presentIllnessController,
                  decoration: const InputDecoration(
                    hintText:
                        'Hastalığın başlangıcı, süresi, şiddeti, etkileyen faktörler, eşlik eden semptomlar...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 4,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Mevcut hastalık öyküsü gereklidir';
                    }
                    if (value.trim().length < 20) {
                      return 'Mevcut hastalık öyküsü en az 20 karakter olmalıdır';
                    }
                    return null;
                  },
                  onChanged: (_) => _saveData(),
                ),
              ),

              // Past Medical History
              StepCard(
                title: 'Geçmiş Tıbbi Öykü',
                subtitle: 'Önceki hastalıklar, ameliyatlar, hastane yatışları',
                child: TextFormField(
                  controller: _pastMedicalHistoryController,
                  decoration: const InputDecoration(
                    hintText:
                        'Geçirilmiş hastalıklar, ameliyatlar, hastane yatışları, kronik hastalıklar...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  onChanged: (_) => _saveData(),
                ),
              ),

              // Current Medications
              StepCard(
                title: 'Kullandığı İlaçlar',
                subtitle: 'Güncel ilaçlar, dozlar ve kullanım sıklığı',
                child: TextFormField(
                  controller: _medicationsController,
                  decoration: const InputDecoration(
                    hintText:
                        'İlaç adı, dozu, kullanım sıklığı (örn: Aspirin 100mg 1x1, Metformin 500mg 2x1)...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  onChanged: (_) => _saveData(),
                ),
              ),

              // Allergies
              StepCard(
                title: 'Alerjiler',
                subtitle: 'Bilinen ilaç, besin veya çevresel alerjiler',
                child: TextFormField(
                  controller: _allergiesController,
                  decoration: const InputDecoration(
                    hintText:
                        'Bilinen alerjiler ve reaksiyonları (örn: Penisiline karşı döküntü, fıstığa karşı anafilaksi)...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                  onChanged: (_) => _saveData(),
                ),
              ),

              // Family History
              StepCard(
                title: 'Aile Öyküsü',
                subtitle: 'Ailede görülen kalıtsal hastalıklar',
                child: TextFormField(
                  controller: _familyHistoryController,
                  decoration: const InputDecoration(
                    hintText:
                        'Ailede diabetes, hipertansiyon, kalp hastalığı, kanser vb. hastalıklar...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                  onChanged: (_) => _saveData(),
                ),
              ),

              // Social History
              StepCard(
                title: 'Sosyal Öykü',
                subtitle: 'Yaşam tarzı, sigara, alkol kullanımı',
                child: TextFormField(
                  controller: _socialHistoryController,
                  decoration: const InputDecoration(
                    hintText:
                        'Sigara/alkol kullanımı, meslek, yaşam koşulları, egzersiz alışkanlıkları...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                  onChanged: (_) => _saveData(),
                ),
              ),

              // Review of Systems
              StepCard(
                title: 'Sistem Sorgusu',
                subtitle: 'Diğer sistemlerdeki yakınmalar',
                child: Column(
                  children: [
                    TextFormField(
                      controller: _reviewOfSystemsController,
                      decoration: const InputDecoration(
                        hintText:
                            'Kardiyovasküler, solunum, gastrointestinal, genitoüriner, nörolojik sistemlerdeki şikayetler...',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 3,
                      onChanged: (_) => _saveData(),
                    ),
                    const SizedBox(height: 12),
                    _buildSystemCheckboxes(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSystemCheckboxes() {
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
            'Hızlı Sistem Sorgusu:',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              _buildSystemChip('Ateş'),
              _buildSystemChip('Nefes darlığı'),
              _buildSystemChip('Göğüs ağrısı'),
              _buildSystemChip('Karın ağrısı'),
              _buildSystemChip('Baş ağrısı'),
              _buildSystemChip('Bulantı'),
              _buildSystemChip('İshal'),
              _buildSystemChip('Kabızlık'),
              _buildSystemChip('İdrar yakınması'),
              _buildSystemChip('Cilt değişiklikleri'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSystemChip(String symptom) {
    return ActionChip(
      label: Text(symptom),
      onPressed: () {
        final currentText = _reviewOfSystemsController.text;
        final addition = currentText.isEmpty ? symptom : ', $symptom';
        _reviewOfSystemsController.text = currentText + addition;
        _saveData();
      },
    );
  }

  void _saveData() {
    if (_chiefComplaintController.text.isNotEmpty &&
        _presentIllnessController.text.isNotEmpty) {
      final medicalHistory = MedicalHistory(
        chiefComplaint: _chiefComplaintController.text,
        presentIllness: _presentIllnessController.text,
        pastMedicalHistory: _pastMedicalHistoryController.text.isNotEmpty
            ? _pastMedicalHistoryController.text
            : null,
        medications: _medicationsController.text.isNotEmpty
            ? _medicationsController.text
            : null,
        allergies: _allergiesController.text.isNotEmpty
            ? _allergiesController.text
            : null,
        familyHistory: _familyHistoryController.text.isNotEmpty
            ? _familyHistoryController.text
            : null,
        socialHistory: _socialHistoryController.text.isNotEmpty
            ? _socialHistoryController.text
            : null,
        reviewOfSystems: _reviewOfSystemsController.text.isNotEmpty
            ? _reviewOfSystemsController.text
            : null,
      );

      ref
          .read(consultationProvider.notifier)
          .updateMedicalHistory(medicalHistory);
    }
  }
}
