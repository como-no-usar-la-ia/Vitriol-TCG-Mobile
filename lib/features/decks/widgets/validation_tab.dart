import 'package:flutter/material.dart';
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
            'Formato',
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
                  ? 'Validando...'
                  : (validation != null ? 'Re-validar' : 'Validar mazo')),
            ),
          ),
          const SizedBox(height: 24),

          if (validation != null) ...[
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: validation!.isValid
                      ? Colors.green.withAlpha(30)
                      : Colors.red.withAlpha(30),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: validation!.isValid ? Colors.green : Colors.red,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      validation!.isValid ? Icons.check_circle : Icons.error,
                      color: validation!.isValid ? Colors.green : Colors.red,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      validation!.isValid
                          ? 'Válido para ${validation!.formatName}'
                          : 'Inválido para ${validation!.formatName}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: validation!.isValid ? Colors.green : Colors.red,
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
                  label: Text('Total: ${validation!.totalCards}'),
                ),
                const SizedBox(width: 8),
                Chip(
                  label: Text('Únicas: ${validation!.uniqueCards}'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            if (validation!.issues.isNotEmpty) ...[
              Text(
                'Problemas encontrados',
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
                      'Seleccioná un formato y validá tu mazo',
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
      'error' => (Icons.error, Colors.red),
      'warning' => (Icons.warning, Colors.orange),
      _ => (Icons.info, Colors.blue),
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
