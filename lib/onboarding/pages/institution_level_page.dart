import 'package:consai/theme/app_theme.dart';
import 'package:consai/user/app_user.dart';
import 'package:flutter/material.dart';

class InstitutionLevelPage extends StatefulWidget {
  final Map<String, dynamic> userData;
  final Function(String, dynamic) onDataUpdate;
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const InstitutionLevelPage({
    super.key,
    required this.userData,
    required this.onDataUpdate,
    required this.onNext,
    required this.onPrevious,
  });

  @override
  State<InstitutionLevelPage> createState() => _InstitutionLevelPageState();
}

class _InstitutionLevelPageState extends State<InstitutionLevelPage> {
  InstitutionLevel? _selectedLevel;

  @override
  void initState() {
    super.initState();
    _selectedLevel = widget.userData['institutionLevel'] as InstitutionLevel?;
  }

  bool get _canContinue => _selectedLevel != null;

  void _handleNext() {
    if (_canContinue) {
      widget.onDataUpdate('institutionLevel', _selectedLevel);
      widget.onNext();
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
            'Çalıştığınız Kurum',
            style: Theme.of(context).textTheme.headlineLarge,
          ),

          const SizedBox(height: AppTheme.spacingM),

          Text(
            'AI Konsültan, önerilerini kurumunuzun imkanlarına göre özelleştirecek',
            style: Theme.of(context).textTheme.bodyMedium,
          ),

          const SizedBox(height: AppTheme.spacingXL),

          // Institution Level Cards
          Expanded(
            child: ListView.builder(
              itemCount: InstitutionLevel.values.length,
              itemBuilder: (context, index) {
                final level = InstitutionLevel.values[index];
                final isSelected = _selectedLevel == level;

                return Container(
                  margin: const EdgeInsets.only(bottom: AppTheme.spacingM),
                  child: Card(
                    elevation: isSelected ? 4 : 2,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedLevel = level;
                        });
                      },
                      borderRadius: BorderRadius.circular(AppTheme.radiusL),
                      child: Container(
                        padding: const EdgeInsets.all(AppTheme.spacingL),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppTheme.radiusL),
                          border: isSelected
                              ? Border.all(
                                  color: AppTheme.primaryColor,
                                  width: 2,
                                )
                              : null,
                        ),
                        child: Row(
                          children: [
                            // Icon
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppTheme.primaryColor.withValues(
                                        alpha: 0.1,
                                      )
                                    : AppTheme.surfaceColor,
                                borderRadius: BorderRadius.circular(
                                  AppTheme.radiusM,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  level.icon,
                                  style: const TextStyle(fontSize: 30),
                                ),
                              ),
                            ),

                            const SizedBox(width: AppTheme.spacingM),

                            // Content
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    level.displayName,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: isSelected
                                              ? AppTheme.primaryColor
                                              : AppTheme.textPrimary,
                                        ),
                                  ),
                                  const SizedBox(height: AppTheme.spacingS),
                                  Text(
                                    level.description,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            ),

                            // Selection indicator
                            if (isSelected)
                              Container(
                                width: 24,
                                height: 24,
                                decoration: const BoxDecoration(
                                  color: AppTheme.primaryColor,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Navigation Buttons
          _buildNavigationButtons(),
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
                onPressed: _canContinue ? _handleNext : null,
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
