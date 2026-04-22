import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';
import '../../../models/deck_validation.dart';

class ValidationTab extends StatelessWidget {
  final List<String> formats;
  final String selectedFormat;
  final DeckValidation? validation;
  final bool isValidating;
  final ValueChanged<String> onFormatChanged;
  final VoidCallback onValidate;

  const ValidationTab({
    super.key,
    required this.formats,
    required this.selectedFormat,
    required this.validation,
    required this.isValidating,
    required this.onFormatChanged,
    required this.onValidate,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.labelFormat,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: selectedFormat,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            items: formats.map((format) {
              return DropdownMenuItem(
                value: format,
                child: Text(format.toUpperCase()),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) onFormatChanged(value);
            },
          ),
          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: isValidating ? null : onValidate,
              icon: isValidating
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.check_circle_outline),
              label: Text(isValidating
                  ? context.l10n.msgValidating
                  : (validation != null ? context.l10n.actionRevalidate : context.l10n.actionValidateDeck)),
            ),
          ),
          const SizedBox(height: 24),

          if (validation != null) ...[
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: validation!.isValid
                      ? VitrioleColors.vitriolPrimary.withOpacity(0.12)
                      : VitrioleColors.rustWarning.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: validation!.isValid
                        ? VitrioleColors.vitriolPrimary
                        : VitrioleColors.rustWarning,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      validation!.isValid ? Icons.check_circle : Icons.error,
                      color: validation!.isValid
                          ? VitrioleColors.vitriolPrimary
                          : VitrioleColors.rustWarning,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      validation!.isValid
                          ? context.l10n.msgValidFor(validation!.formatName)
                          : context.l10n.msgInvalidFor(validation!.formatName),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: validation!.isValid
                            ? VitrioleColors.vitriolPrimary
                            : VitrioleColors.rustWarning,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Chip(
                  label: Text(context.l10n.labelValidationTotal(validation!.totalCards)),
                ),
                const SizedBox(width: 8),
                Chip(
                  label: Text(context.l10n.labelValidationUnique(validation!.uniqueCards)),
                ),
              ],
            ),
            const SizedBox(height: 16),

            if (validation!.issues.isNotEmpty) ...[
              Text(
                context.l10n.labelIssuesFound,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...validation!.issues.map((issue) => IssueCard(issue: issue)),
            ],
          ] else
            Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    Icon(
                      Icons.checklist_rtl,
                      size: 64,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      context.l10n.hintSelectFormatAndValidate,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class IssueCard extends StatelessWidget {
  final ValidationIssue issue;

  const IssueCard({super.key, required this.issue});

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (issue.severity) {
      'error' => (Icons.error, VitrioleColors.rustWarning),
      'warning' => (Icons.warning, VitrioleColors.rustSoft),
      _ => (Icons.info, VitrioleColors.vitriolDim),
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(issue.message),
        subtitle: Text(
          issue.code,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ),
    );
  }
}
