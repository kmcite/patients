import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:patients/business/authentication.dart';
import 'package:patients/business/settings.dart';
import 'package:patients/features/screens/authentication.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

class SettingsPage extends SignalWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authentication = context.of(authenticationProvider);
    final settings = context.of(settingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authentication.logout(
              () => context.clearAndPush(AuthenticationScreen()),
            ),
            tooltip: 'Logout',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          // Theme Settings Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.palette,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Appearance',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Theme Mode',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: settings.onThemeModeToggled,
                    child: Text(settings.themeMode().name.toUpperCase()),
                  ),
                  SizedBox(height: 4),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Hospital Settings Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.local_hospital,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Hospital Information',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: settings.hospitalNameSignal(),
                    decoration: const InputDecoration(
                      labelText: 'Hospital / Clinic Name',
                      prefixIcon: Icon(Icons.business),
                    ),
                    onChanged: settings.hospitalNameSignal.set,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: settings.hospitalCitySignal(),
                    decoration: const InputDecoration(
                      labelText: 'City',
                      prefixIcon: Icon(Icons.location_city),
                    ),
                    onChanged: settings.hospitalCitySignal.set,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: settings.hospitalInfoSignal(),
                    decoration: const InputDecoration(
                      labelText: 'Additional Information',
                      prefixIcon: Icon(Icons.info),
                    ),
                    maxLines: 3,
                    onChanged: settings.hospitalInfoSignal.set,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // User Information Card
          // if (controller.isAuthenticated) ...[
          //   Card(
          //     child: Padding(
          //       padding: const EdgeInsets.all(16.0),
          //       child: Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           Row(
          //             children: [
          //               Icon(
          //                 Icons.account_circle,
          //                 color: theme.colorScheme.primary,
          //               ),
          //               const SizedBox(width: 8),
          //               Text(
          //                 'User Information',
          //                 style: theme.textTheme.titleLarge?.copyWith(
          //                   fontWeight: FontWeight.bold,
          //                 ),
          //               ),
          //             ],
          //           ),
          //           const SizedBox(height: 16),
          //           _buildInfoRow(
          //               context, 'Name', controller.userName, Icons.person),
          //           const SizedBox(height: 8),
          //           _buildInfoRow(
          //               context, 'Email', controller.userEmail, Icons.email),
          //           const SizedBox(height: 8),
          //           _buildInfoRow(context, 'Role',
          //               controller.userType.toUpperCase(), Icons.badge),
          //         ],
          //       ),
          //     ),
          //   ),
          // ],
        ],
      ),
    );
  }

  // ignore: unused_element
  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
