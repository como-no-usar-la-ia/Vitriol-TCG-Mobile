import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../models/library.dart';
import '../../../providers/location_provider.dart';
import '../../shared/widgets/error_snackbar.dart';

class LocationFormSheet extends ConsumerStatefulWidget {
  final Location? location;

  const LocationFormSheet.add({super.key}) : location = null;
  const LocationFormSheet.edit({super.key, required Location this.location});

  @override
  ConsumerState<LocationFormSheet> createState() => _LocationFormSheetState();
}

class _LocationFormSheetState extends ConsumerState<LocationFormSheet> {
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  LocationType _type = LocationType.binder;
  bool _isSaving = false;

  bool get _isEdit => widget.location != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      final loc = widget.location!;
      _nameController.text = loc.name;
      _type = loc.locationType;
      _descriptionController.text = loc.description ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      showErrorSnackBar(context, Exception(context.l10n.errorNameRequired));
      return;
    }
    setState(() => _isSaving = true);
    try {
      final desc = _descriptionController.text.trim();
      final notifier = ref.read(locationNotifierProvider.notifier);
      if (_isEdit) {
        await notifier.update(
          widget.location!.id,
          name: name,
          type: _type,
          description: desc.isNotEmpty ? desc : null,
        );
      } else {
        await notifier.create(
          name,
          _type,
          description: desc.isNotEmpty ? desc : null,
        );
      }
      if (mounted) {
        Navigator.of(context).pop();
        showSuccessSnackBar(
          context,
          _isEdit ? context.l10n.msgContainerUpdated : context.l10n.msgContainerCreated,
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        showErrorSnackBar(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    _isEdit ? context.l10n.locationEditContainer : context.l10n.locationNewContainer,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: '${context.l10n.labelName} *',
                  border: const OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 16),
              Text(context.l10n.labelType, style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 8),
              DropdownButtonFormField<LocationType>(
                value: _type,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: LocationType.values
                    .map((t) => DropdownMenuItem(
                          value: t,
                          child: Text(t.displayName),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => _type = v!),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: context.l10n.labelDescriptionOptional,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _isSaving ? null : _save,
                  child: _isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : Text(context.l10n.actionSave),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
