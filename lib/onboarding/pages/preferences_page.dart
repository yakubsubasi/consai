import 'package:consai/theme/app_theme.dart';
import 'package:consai/user/app_user.dart';
import 'package:flutter/material.dart';

class PreferencesPage extends StatefulWidget {
  final Map<String, dynamic> userData;
  final Function(String, dynamic) onDataUpdate;
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const PreferencesPage({
    super.key,
    required this.userData,
    required this.onDataUpdate,
    required this.onNext,
    required this.onPrevious,
  });

  @override
  State<PreferencesPage> createState() => _PreferencesPageState();
}

class _PreferencesPageState extends State<PreferencesPage> {
  late ResponseDetailLevel _responseDetailLevel;
  late RecommendationApproach _recommendationApproach;
  late bool _useMedicalTerminology;
  late bool _includePatientExplanations;

  @override
  void initState() {
    super.initState();
    _responseDetailLevel =
        widget.userData['responseDetailLevel'] as ResponseDetailLevel? ??
        ResponseDetailLevel.orta;
    _recommendationApproach =
        widget.userData['recommendationApproach'] as RecommendationApproach? ??
        RecommendationApproach.dengeli;
    _useMedicalTerminology =
        widget.userData['useMedicalTerminology'] as bool? ?? true;
    _includePatientExplanations =
        widget.userData['includePatientExplanations'] as bool? ?? false;
  }

  void _handleNext() {
    widget.onDataUpdate('responseDetailLevel', _responseDetailLevel);
    widget.onDataUpdate('recommendationApproach', _recommendationApproach);
    widget.onDataUpdate('useMedicalTerminology', _useMedicalTerminology);
    widget.onDataUpdate(
      'includePatientExplanations',
      _includePatientExplanations,
    );
    widget.onNext();
  }

  String _getDetailLevelDescription(ResponseDetailLevel level) {
    switch (level) {
      case ResponseDetailLevel.ozet:
        return 'Kısa ve öz yanıtlar';
      case ResponseDetailLevel.orta:
        return 'Dengeli bilgi miktarı';
      case ResponseDetailLevel.detayli:
        return 'Kapsamlı açıklamalar';
    }
  }

  String _getApproachDescription(RecommendationApproach approach) {
    switch (approach) {
      case RecommendationApproach.kanitaDayli:
        return 'Bilimsel kanıtlara odaklanır';
      case RecommendationApproach.praktikOdakli:
        return 'Pratik uygulamaya odaklanır';
      case RecommendationApproach.dengeli:
        return 'Kanıt ve pratik dengesinde';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacingL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'Kişisel Tercihleriniz',
            style: Theme.of(context).textTheme.headlineLarge,
          ),

          const SizedBox(height: AppTheme.spacingM),

          Text(
            'AI yanıtlarını nasıl almak istersiniz?',
            style: Theme.of(context).textTheme.bodyMedium,
          ),

          const SizedBox(height: AppTheme.spacingXL),

          // Preferences Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Response Detail Level
                  _buildSectionTitle('Yanıt Detay Seviyesi'),
                  const SizedBox(height: AppTheme.spacingM),
                  _buildDetailLevelSlider(),

                  const SizedBox(height: AppTheme.spacingXL),

                  // Recommendation Approach
                  _buildSectionTitle('Öneri Yaklaşımı'),
                  const SizedBox(height: AppTheme.spacingM),
                  _buildApproachToggleButtons(),

                  const SizedBox(height: AppTheme.spacingXL),

                  // Language Preferences
                  _buildSectionTitle('Dil Tercihleri'),
                  const SizedBox(height: AppTheme.spacingM),
                  _buildLanguagePreferences(),
                ],
              ),
            ),
          ),

          // Navigation Buttons
          _buildNavigationButtons(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
    );
  }

  Widget _buildDetailLevelSlider() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(AppTheme.spacingM),
          decoration: BoxDecoration(
            color: AppTheme.surfaceColor,
            borderRadius: BorderRadius.circular(AppTheme.radiusL),
            border: Border.all(color: AppTheme.borderColor),
          ),
          child: Column(
            children: [
              Text(
                _getDetailLevelDescription(_responseDetailLevel),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: AppTheme.spacingM),
              Slider(
                value: _responseDetailLevel.value.toDouble(),
                min: 1,
                max: 3,
                divisions: 2,
                label: _responseDetailLevel.displayName,
                onChanged: (value) {
                  setState(() {
                    _responseDetailLevel = ResponseDetailLevel.values
                        .firstWhere((level) => level.value == value.toInt());
                  });
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Özet', style: Theme.of(context).textTheme.bodySmall),
                  Text('Orta', style: Theme.of(context).textTheme.bodySmall),
                  Text('Detaylı', style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildApproachToggleButtons() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingS),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusL),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        children: RecommendationApproach.values.map((approach) {
          final isSelected = _recommendationApproach == approach;
          return Container(
            margin: const EdgeInsets.symmetric(vertical: AppTheme.spacingXS),
            child: ListTile(
              title: Text(
                approach.displayName,
                style: TextStyle(
                  color: isSelected
                      ? AppTheme.primaryColor
                      : AppTheme.textPrimary,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              subtitle: Text(
                _getApproachDescription(approach),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              leading: Radio<RecommendationApproach>(
                value: approach,
                groupValue: _recommendationApproach,
                onChanged: (value) {
                  setState(() {
                    _recommendationApproach = value!;
                  });
                },
              ),
              onTap: () {
                setState(() {
                  _recommendationApproach = approach;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLanguagePreferences() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingM),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusL),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Tıbbi terminoloji kullan'),
            subtitle: const Text('Profesyonel tıbbi terimler içerir'),
            value: _useMedicalTerminology,
            onChanged: (value) {
              setState(() {
                _useMedicalTerminology = value;
              });
            },
          ),
          const Divider(height: 1),
          SwitchListTile(
            title: const Text('Hasta açıklamaları ekle'),
            subtitle: const Text('Hastaya anlatacağınız açıklamalar içerir'),
            value: _includePatientExplanations,
            onChanged: (value) {
              setState(() {
                _includePatientExplanations = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Column(
      children: [
        const SizedBox(height: AppTheme.spacingL),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: widget.onPrevious,
                child: const Text('Geri'),
              ),
            ),
            const SizedBox(width: AppTheme.spacingM),
            Expanded(
              flex: 2,
              child: FilledButton(
                onPressed: _handleNext,
                child: const Text('Devam Et'),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppTheme.spacingM),
      ],
    );
  }
}
