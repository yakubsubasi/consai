import 'package:consai/theme/app_theme.dart';
import 'package:consai/user/app_user.dart';
import 'package:flutter/material.dart';

class CompletionPage extends StatelessWidget {
  final Map<String, dynamic> userData;
  final VoidCallback onComplete;
  final VoidCallback onPrevious;

  const CompletionPage({
    super.key,
    required this.userData,
    required this.onComplete,
    required this.onPrevious,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacingL),
      child: Column(
        children: [
          const SizedBox(height: AppTheme.spacingXL),

          // Success Icon and Animation
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppTheme.secondaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusRound),
            ),
            child: const Icon(
              Icons.celebration,
              size: 60,
              color: AppTheme.secondaryColor,
            ),
          ),

          const SizedBox(height: AppTheme.spacingXL),

          // Main Title
          Text(
            'Her Şey Hazır! 🎉',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppTheme.spacingM),

          // Subtitle
          Text(
            'Profiliniz oluşturuldu',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppTheme.secondaryColor,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppTheme.spacingXL),

          // Profile Summary Card
          Expanded(
            child: SingleChildScrollView(child: _buildProfileSummary(context)),
          ),

          const SizedBox(height: AppTheme.spacingL),

          // Info Note
          Container(
            padding: const EdgeInsets.all(AppTheme.spacingM),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusL),
              border: Border.all(
                color: AppTheme.primaryColor.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
                const SizedBox(width: AppTheme.spacingM),
                Expanded(
                  child: Text(
                    'AI Konsültan artık size özel öneriler sunmaya hazır. Dilediğiniz zaman ayarlarınızı değiştirebilirsiniz.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppTheme.spacingL),

          // Navigation Buttons
          _buildNavigationButtons(context),
        ],
      ),
    );
  }

  Widget _buildProfileSummary(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.person, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacingM),
                Text(
                  'Profil Özeti',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),

            const SizedBox(height: AppTheme.spacingL),

            if (userData['title'] != null)
              _buildSummaryItem(
                context,
                'Ünvan',
                (userData['title'] as UserTitle).displayName,
                Icons.badge,
              ),

            if (userData['experience'] != null)
              _buildSummaryItem(
                context,
                'Deneyim',
                (userData['experience'] as WorkExperience).displayName,
                Icons.work_history,
              ),

            if (userData['workArea'] != null)
              _buildSummaryItem(
                context,
                'Çalışma Alanı',
                (userData['workArea'] as WorkArea).displayName,
                Icons.domain,
              ),

            if (userData['institutionLevel'] != null)
              _buildSummaryItem(
                context,
                'Kurum',
                (userData['institutionLevel'] as InstitutionLevel).displayName,
                Icons.business,
              ),

            if (userData['diagnosticCapabilities'] != null)
              _buildCapabilitiesSummary(context),

            if (userData['responseDetailLevel'] != null)
              _buildSummaryItem(
                context,
                'Yanıt Detayı',
                (userData['responseDetailLevel'] as ResponseDetailLevel)
                    .displayName,
                Icons.tune,
              ),

            if (userData['recommendationApproach'] != null)
              _buildSummaryItem(
                context,
                'Öneri Yaklaşımı',
                (userData['recommendationApproach'] as RecommendationApproach)
                    .displayName,
                Icons.psychology,
              ),

            const SizedBox(height: AppTheme.spacingM),

            // Edit Profile Link
            Center(
              child: TextButton.icon(
                onPressed: onPrevious,
                icon: const Icon(Icons.edit, size: 18),
                label: const Text('Profili düzenle'),
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.primaryColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.spacingM),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppTheme.textSecondary),
          const SizedBox(width: AppTheme.spacingM),
          Text(
            '$label: ',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCapabilitiesSummary(BuildContext context) {
    final capabilities =
        userData['diagnosticCapabilities'] as Set<DiagnosticCapability>?;
    if (capabilities == null || capabilities.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.spacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.medical_services,
                size: 18,
                color: AppTheme.textSecondary,
              ),
              const SizedBox(width: AppTheme.spacingM),
              Text(
                'Tanı İmkanları: ',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary),
              ),
              Text(
                '${capabilities.length} seçildi',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingS),
          Wrap(
            spacing: AppTheme.spacingS,
            runSpacing: AppTheme.spacingXS,
            children:
                capabilities.take(3).map((capability) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.spacingS,
                      vertical: AppTheme.spacingXS,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppTheme.radiusS),
                    ),
                    child: Text(
                      capability.displayName,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  );
                }).toList()..addAll(
                  capabilities.length > 3
                      ? [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppTheme.spacingS,
                              vertical: AppTheme.spacingXS,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.textSecondary.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: BorderRadius.circular(
                                AppTheme.radiusS,
                              ),
                            ),
                            child: Text(
                              '+${capabilities.length - 3} daha',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: AppTheme.textSecondary),
                            ),
                          ),
                        ]
                      : [],
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: onComplete,
            icon: const Icon(Icons.rocket_launch),
            label: const Text('Konsültana Başla'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: AppTheme.spacingL),
            ),
          ),
        ),
        const SizedBox(height: AppTheme.spacingM),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: onPrevious,
            child: const Text('Geri Dön'),
          ),
        ),
        const SizedBox(height: AppTheme.spacingM),
      ],
    );
  }
}
