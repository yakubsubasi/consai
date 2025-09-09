import 'package:flutter/material.dart';
import '../models/consultation_data.dart';

class ConsultationProgressIndicator extends StatelessWidget {
  final int currentStep;
  final Function(int)? onStepTapped;

  const ConsultationProgressIndicator({
    super.key,
    required this.currentStep,
    this.onStepTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Step indicators
        Row(
          children: List.generate(5, (index) {
            final step = ConsultationStep.fromIndex(index);
            final isActive = index == currentStep;
            final isCompleted = index < currentStep;
            final isClickable = index <= currentStep && onStepTapped != null;

            return Expanded(
              child: GestureDetector(
                onTap: isClickable ? () => onStepTapped!(index) : null,
                child: Container(
                  margin: EdgeInsets.only(right: index < 4 ? 8 : 0),
                  child: Column(
                    children: [
                      // Step circle
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: _getStepColor(context, isActive, isCompleted),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _getStepBorderColor(
                              context,
                              isActive,
                              isCompleted,
                            ),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: _getStepIcon(index, isActive, isCompleted),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Step title
                      Text(
                        step.title,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: _getTextColor(context, isActive, isCompleted),
                          fontWeight: isActive
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 16),
        // Progress bar
        Container(
          height: 4,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(2),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: (currentStep + 1) / 5,
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Color _getStepColor(BuildContext context, bool isActive, bool isCompleted) {
    if (isCompleted) {
      return Theme.of(context).colorScheme.primary;
    } else if (isActive) {
      return Theme.of(context).colorScheme.primaryContainer;
    } else {
      return Theme.of(context).colorScheme.surface;
    }
  }

  Color _getStepBorderColor(
    BuildContext context,
    bool isActive,
    bool isCompleted,
  ) {
    if (isCompleted || isActive) {
      return Theme.of(context).colorScheme.primary;
    } else {
      return Theme.of(context).colorScheme.outline;
    }
  }

  Color _getTextColor(BuildContext context, bool isActive, bool isCompleted) {
    if (isCompleted || isActive) {
      return Theme.of(context).colorScheme.primary;
    } else {
      return Theme.of(context).colorScheme.onSurfaceVariant;
    }
  }

  Widget _getStepIcon(int index, bool isActive, bool isCompleted) {
    if (isCompleted) {
      return const Icon(Icons.check, size: 20, color: Colors.white);
    }

    IconData iconData;
    switch (index) {
      case 0:
        iconData = Icons.person;
        break;
      case 1:
        iconData = Icons.medical_information;
        break;
      case 2:
        iconData = Icons.health_and_safety;
        break;
      case 3:
        iconData = Icons.science;
        break;
      case 4:
        iconData = Icons.psychology;
        break;
      default:
        iconData = Icons.circle;
    }

    return Builder(
      builder: (context) => Icon(
        iconData,
        size: 20,
        color: isActive
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class StepCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const StepCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.child,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                subtitle!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}
