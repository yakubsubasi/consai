import 'package:consai/theme/app_theme.dart';
import 'package:consai/user/app_user.dart';
import 'package:flutter/material.dart';

class DiagnosticCapabilitiesPage extends StatefulWidget {
  final Map<String, dynamic> userData;
  final Function(String, dynamic) onDataUpdate;
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const DiagnosticCapabilitiesPage({
    super.key,
    required this.userData,
    required this.onDataUpdate,
    required this.onNext,
    required this.onPrevious,
  });

  @override
  State<DiagnosticCapabilitiesPage> createState() =>
      _DiagnosticCapabilitiesPageState();
}

class _DiagnosticCapabilitiesPageState
    extends State<DiagnosticCapabilitiesPage> {
  Set<DiagnosticCapability> _selectedCapabilities = {};

  // Default selections based on requirement
  final Map<DiagnosticCapability, bool> _defaultSelections = {
    DiagnosticCapability.rutinLaboratuvar: true,
    DiagnosticCapability.titIdrarKulturu: true,
    DiagnosticCapability.ekg: true,
    DiagnosticCapability.direktGrafi: true,
    DiagnosticCapability.ultrasonografi: false,
    DiagnosticCapability.dopplerUsg: false,
    DiagnosticCapability.bilgisayarliBt: true,
    DiagnosticCapability.manyetikRezonans: false,
    DiagnosticCapability.endoskopiKolonoskopi: false,
    DiagnosticCapability.ekokardiyografi: false,
    DiagnosticCapability.emgEeg: false,
  };

  @override
  void initState() {
    super.initState();
    _selectedCapabilities =
        widget.userData['diagnosticCapabilities']
            as Set<DiagnosticCapability>? ??
        {};

    // If no previous selection, apply defaults
    if (_selectedCapabilities.isEmpty) {
      _selectedCapabilities = _defaultSelections.entries
          .where((entry) => entry.value)
          .map((entry) => entry.key)
          .toSet();
    }
  }

  void _handleNext() {
    widget.onDataUpdate('diagnosticCapabilities', _selectedCapabilities);
    widget.onNext();
  }

  void _selectAll() {
    setState(() {
      _selectedCapabilities = DiagnosticCapability.values.toSet();
    });
  }

  void _clearAll() {
    setState(() {
      _selectedCapabilities = {};
    });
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
            'Mevcut İmkanlarınız',
            style: Theme.of(context).textTheme.headlineLarge,
          ),

          const SizedBox(height: AppTheme.spacingM),

          Text(
            'Hangi tanı yöntemlerine erişiminiz var? Önerilerimizi buna göre ayarlayacağız',
            style: Theme.of(context).textTheme.bodyMedium,
          ),

          const SizedBox(height: AppTheme.spacingL),

          // Select All / Clear All
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _selectAll,
                  icon: const Icon(Icons.select_all, size: 18),
                  label: const Text('Tümünü Seç'),
                ),
              ),
              const SizedBox(width: AppTheme.spacingM),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _clearAll,
                  icon: const Icon(Icons.clear_all, size: 18),
                  label: const Text('Temizle'),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppTheme.spacingL),

          // Capabilities List
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCapabilitySection('Temel Testler', [
                    DiagnosticCapability.rutinLaboratuvar,
                    DiagnosticCapability.titIdrarKulturu,
                    DiagnosticCapability.ekg,
                  ]),

                  const SizedBox(height: AppTheme.spacingL),

                  _buildCapabilitySection('Görüntüleme', [
                    DiagnosticCapability.direktGrafi,
                    DiagnosticCapability.ultrasonografi,
                    DiagnosticCapability.dopplerUsg,
                  ]),

                  const SizedBox(height: AppTheme.spacingL),

                  _buildCapabilitySection('İleri Tetkikler', [
                    DiagnosticCapability.bilgisayarliBt,
                    DiagnosticCapability.manyetikRezonans,
                  ]),

                  const SizedBox(height: AppTheme.spacingL),

                  _buildCapabilitySection('Özel Testler', [
                    DiagnosticCapability.endoskopiKolonoskopi,
                    DiagnosticCapability.ekokardiyografi,
                    DiagnosticCapability.emgEeg,
                  ]),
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

  Widget _buildCapabilitySection(
    String title,
    List<DiagnosticCapability> capabilities,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: AppTheme.spacingM),
        Wrap(
          spacing: AppTheme.spacingS,
          runSpacing: AppTheme.spacingS,
          children: capabilities.map((capability) {
            final isSelected = _selectedCapabilities.contains(capability);
            return FilterChip(
              label: Text(
                capability.displayName,
                style: TextStyle(
                  color: isSelected
                      ? AppTheme.primaryColor
                      : AppTheme.textPrimary,
                ),
              ),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedCapabilities.add(capability);
                  } else {
                    _selectedCapabilities.remove(capability);
                  }
                });
              },
              backgroundColor: AppTheme.surfaceColor,
              selectedColor: AppTheme.primaryColor.withValues(alpha: 0.1),
              checkmarkColor: AppTheme.primaryColor,
            );
          }).toList(),
        ),
      ],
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
