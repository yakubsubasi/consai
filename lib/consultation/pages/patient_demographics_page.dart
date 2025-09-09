import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/consultation_provider.dart';
import '../models/consultation_data.dart';
import '../widgets/progress_indicator_widget.dart';

class PatientDemographicsPage extends ConsumerStatefulWidget {
  const PatientDemographicsPage({super.key});

  @override
  ConsumerState<PatientDemographicsPage> createState() =>
      _PatientDemographicsPageState();
}

class _PatientDemographicsPageState
    extends ConsumerState<PatientDemographicsPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _ageController;
  late TextEditingController _weightController;
  late TextEditingController _heightController;
  late TextEditingController _nameController;

  String _selectedGender = Gender.male.jsonValue;

  @override
  void initState() {
    super.initState();
    _ageController = TextEditingController();
    _weightController = TextEditingController();
    _heightController = TextEditingController();
    _nameController = TextEditingController();

    // Load existing data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final demographics = ref.read(consultationProvider).demographics;
      if (demographics != null) {
        _ageController.text = demographics.age.toString();
        _weightController.text = demographics.weight.toString();
        _heightController.text = demographics.height.toString();
        _nameController.text = demographics.name ?? '';
        _selectedGender = demographics.gender;
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    _nameController.dispose();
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
              StepCard(
                title: 'Hasta Demografik Bilgileri',
                subtitle: 'Hasta hakkında temel demografik bilgileri girin',
                child: Column(
                  children: [
                    // Patient Name (Optional)
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Hasta Adı (İsteğe bağlı)',
                        hintText: 'Hasta adını girin',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      textInputAction: TextInputAction.next,
                      onChanged: (_) => _saveData(),
                    ),
                    const SizedBox(height: 16),

                    // Age and Gender Row
                    Row(
                      children: [
                        // Age
                        Expanded(
                          child: TextFormField(
                            controller: _ageController,
                            decoration: const InputDecoration(
                              labelText: 'Yaş *',
                              hintText: '0',
                              prefixIcon: Icon(Icons.cake_outlined),
                              suffixText: 'yıl',
                            ),
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(3),
                            ],
                            textInputAction: TextInputAction.next,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Yaş gereklidir';
                              }
                              final age = int.tryParse(value);
                              if (age == null || age <= 0 || age > 150) {
                                return 'Geçerli bir yaş girin (1-150)';
                              }
                              return null;
                            },
                            onChanged: (_) => _saveData(),
                          ),
                        ),
                        const SizedBox(width: 16),

                        // Gender
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _selectedGender,
                            decoration: const InputDecoration(
                              labelText: 'Cinsiyet *',
                              prefixIcon: Icon(Icons.people_outline),
                            ),
                            items: Gender.values.map((gender) {
                              return DropdownMenuItem(
                                value: gender.jsonValue,
                                child: Text(gender.turkishName),
                              );
                            }).toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  _selectedGender = value;
                                });
                                _saveData();
                              }
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Cinsiyet gereklidir';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Weight and Height Row
                    Row(
                      children: [
                        // Weight
                        Expanded(
                          child: TextFormField(
                            controller: _weightController,
                            decoration: const InputDecoration(
                              labelText: 'Kilo *',
                              hintText: '0.0',
                              prefixIcon: Icon(Icons.monitor_weight_outlined),
                              suffixText: 'kg',
                            ),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d+\.?\d{0,1}'),
                              ),
                            ],
                            textInputAction: TextInputAction.next,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Kilo gereklidir';
                              }
                              final weight = double.tryParse(value);
                              if (weight == null ||
                                  weight <= 0 ||
                                  weight > 500) {
                                return 'Geçerli bir kilo girin (0.1-500 kg)';
                              }
                              return null;
                            },
                            onChanged: (_) => _saveData(),
                          ),
                        ),
                        const SizedBox(width: 16),

                        // Height
                        Expanded(
                          child: TextFormField(
                            controller: _heightController,
                            decoration: const InputDecoration(
                              labelText: 'Boy *',
                              hintText: '0',
                              prefixIcon: Icon(Icons.height_outlined),
                              suffixText: 'cm',
                            ),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d+\.?\d{0,1}'),
                              ),
                            ],
                            textInputAction: TextInputAction.done,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Boy gereklidir';
                              }
                              final height = double.tryParse(value);
                              if (height == null ||
                                  height <= 0 ||
                                  height > 300) {
                                return 'Geçerli bir boy girin (1-300 cm)';
                              }
                              return null;
                            },
                            onChanged: (_) => _saveData(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // BMI Display
                    _buildBMIDisplay(),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Information Card
              StepCard(
                title: 'Bilgilendirme',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow(
                      Icons.info_outline,
                      'Tüm bilgiler gizli tutulur ve sadece tıbbi konsültasyon için kullanılır.',
                    ),
                    const SizedBox(height: 8),
                    _buildInfoRow(
                      Icons.star,
                      'Kırmızı yıldız (*) ile işaretli alanlar zorunludur.',
                    ),
                    const SizedBox(height: 8),
                    _buildInfoRow(
                      Icons.calculate,
                      'BMI otomatik olarak hesaplanır ve fizik muayene bölümünde kullanılır.',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBMIDisplay() {
    final weight = double.tryParse(_weightController.text);
    final height = double.tryParse(_heightController.text);

    if (weight != null && height != null && weight > 0 && height > 0) {
      final bmi = weight / ((height / 100) * (height / 100));
      final bmiCategory = _getBMICategory(bmi);

      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).colorScheme.primaryContainer.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calculate,
              color: Theme.of(context).colorScheme.primary,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              'BMI: ${bmi.toStringAsFixed(1)} kg/m² ($bmiCategory)',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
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

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    );
  }

  void _saveData() {
    if (_formKey.currentState?.validate() ?? false) {
      final age = int.tryParse(_ageController.text);
      final weight = double.tryParse(_weightController.text);
      final height = double.tryParse(_heightController.text);

      if (age != null && weight != null && height != null) {
        final demographics = PatientDemographics(
          age: age,
          gender: _selectedGender,
          weight: weight,
          height: height,
          name: _nameController.text.isNotEmpty ? _nameController.text : null,
        );

        ref
            .read(consultationProvider.notifier)
            .updateDemographics(demographics);
      }
    }
  }
}
