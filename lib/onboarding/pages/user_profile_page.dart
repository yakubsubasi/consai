import 'package:consai/theme/app_theme.dart';
import 'package:consai/user/app_user.dart';
import 'package:flutter/material.dart';

class UserProfilePage extends StatefulWidget {
  final Map<String, dynamic> userData;
  final Function(String, dynamic) onDataUpdate;
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const UserProfilePage({
    super.key,
    required this.userData,
    required this.onDataUpdate,
    required this.onNext,
    required this.onPrevious,
  });

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  UserTitle? _selectedTitle;
  WorkExperience? _selectedExperience;
  WorkArea? _selectedWorkArea;

  @override
  void initState() {
    super.initState();
    _selectedTitle = widget.userData['title'] as UserTitle?;
    _selectedExperience = widget.userData['experience'] as WorkExperience?;
    _selectedWorkArea = widget.userData['workArea'] as WorkArea?;
  }

  bool get _canContinue {
    return _selectedTitle != null &&
        _selectedExperience != null &&
        _selectedWorkArea != null;
  }

  void _handleNext() {
    if (_canContinue) {
      widget.onDataUpdate('title', _selectedTitle);
      widget.onDataUpdate('experience', _selectedExperience);
      widget.onDataUpdate('workArea', _selectedWorkArea);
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
          // Form Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sizi Tanıyalım',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),

                  const SizedBox(height: AppTheme.spacingM),

                  Text(
                    'Size en uygun deneyimi sunabilmek için birkaç bilgiye ihtiyacımız var',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  const SizedBox(height: AppTheme.spacingXL),
                  // Title Selection
                  _buildSectionTitle('Ünvan'),
                  const SizedBox(height: AppTheme.spacingM),
                  _buildTitleChips(),

                  const SizedBox(height: AppTheme.spacingXL),

                  // Experience Selection
                  _buildSectionTitle('Mesleki Deneyim'),
                  const SizedBox(height: AppTheme.spacingM),
                  _buildExperienceDropdown(),

                  const SizedBox(height: AppTheme.spacingXL),

                  // Work Area Selection
                  _buildSectionTitle('Çalışma Alanı'),
                  const SizedBox(height: AppTheme.spacingM),
                  _buildWorkAreaChips(),
                  const SizedBox(height: AppTheme.spacingXL),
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

  Widget _buildTitleChips() {
    return Wrap(
      spacing: AppTheme.spacingM,
      runSpacing: AppTheme.spacingS,
      children: UserTitle.values.map((title) {
        final isSelected = _selectedTitle == title;
        return ChoiceChip(
          label: Text(title.displayName),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              _selectedTitle = selected ? title : null;
            });
          },
        );
      }).toList(),
    );
  }

  Widget _buildExperienceDropdown() {
    return DropdownButtonFormField<WorkExperience>(
      initialValue: _selectedExperience,
      decoration: const InputDecoration(hintText: 'Deneyim seviyenizi seçin'),
      items: WorkExperience.values.map((experience) {
        return DropdownMenuItem(
          value: experience,
          child: Text(experience.displayName),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedExperience = value;
        });
      },
    );
  }

  Widget _buildWorkAreaChips() {
    return Wrap(
      spacing: AppTheme.spacingM,
      runSpacing: AppTheme.spacingS,
      children: WorkArea.values.map((area) {
        final isSelected = _selectedWorkArea == area;
        return ChoiceChip(
          label: Text(area.displayName),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              _selectedWorkArea = selected ? area : null;
            });
          },
        );
      }).toList(),
    );
  }

  Widget _buildNavigationButtons() {
    return Column(
      children: [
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
      ],
    );
  }
}
