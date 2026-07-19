import 'package:flutter/material.dart';
import 'package:patients/business/new_quick_patient_bloc.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

class NewQuickPatientView extends SignalWidget {
  const NewQuickPatientView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.of(newQuickPatientProvider);
    final theme = Theme.of(context);
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            Row(
              children: [
                Icon(
                  Icons.person_add,
                  color: theme.colorScheme.primary,
                  size: 28,
                ),
                Text(
                  'Add New Patient',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => controller.onCancelled(context),
                ),
              ],
            ),
            TextFormField(
              initialValue: controller.name,
              onChanged: controller.onNameChanged,
              decoration: const InputDecoration(
                labelText: 'Patient Name',
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Name is required';
                }
                return null;
              },
            ),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Email Address',
                prefixIcon: Icon(Icons.email),
              ),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Email is required';
                }
                if (!value!.contains('@')) {
                  return 'Invalid email format';
                }
                return null;
              },
              initialValue: controller.email,
              onChanged: controller.onEmailChanged,
            ),
            TextFormField(
              initialValue: controller.complaints,
              onChanged: controller.onComplaintsChanged,
              decoration: const InputDecoration(
                labelText: 'Chief Complaints',
                prefixIcon: Icon(Icons.medical_information),
                alignLabelWithHint: true,
              ),
              maxLines: 4,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Complaints are required';
                }
                return null;
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () => controller.onCancelled(context),
                    child: const Text('Cancel'),
                  ),
                ),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => controller.onPatientAdded(context),
                    icon: const Icon(Icons.add),
                    label: const Text('New Patient'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
