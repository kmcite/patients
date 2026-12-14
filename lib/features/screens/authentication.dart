import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:patients/business/authentication.dart';
import 'package:patients/features/doctor_shell/doctor_shell_screen.dart';
import 'package:patients/features/patient_shell/shell.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

class AuthenticationScreen extends SignalWidget {
  const AuthenticationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authentication = context.of(authenticationProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Authentication'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              // Tab selector
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => authentication.indexSignal.set(0),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: authentication.indexSignal() == 0
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.surface,
                            foregroundColor: authentication.indexSignal() == 0
                                ? Theme.of(context).colorScheme.onPrimary
                                : Theme.of(context).colorScheme.onSurface,
                          ),
                          child: const Text('DOCTOR'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => authentication.indexSignal.set(1),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: authentication.indexSignal() == 1
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.surface,
                            foregroundColor: authentication.indexSignal() == 1
                                ? Theme.of(context).colorScheme.onPrimary
                                : Theme.of(context).colorScheme.onSurface,
                          ),
                          child: const Text('PATIENT'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Form fields
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextFormField(
                        onChanged: authentication.name.set,
                        initialValue: authentication.name(),
                        decoration: const InputDecoration(
                          labelText: 'Name',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        onChanged: authentication.email.set,
                        initialValue: authentication.email(),
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        onChanged: authentication.password.set,
                        initialValue: authentication.password(),
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(),
                        ),
                        obscureText: true,
                      ),
                    ],
                  ),
                ),
              ),

              // Action buttons
              FilledButton(
                onPressed: authentication.invalidCredentials()
                    ? null
                    : () {
                        authentication.login();
                        context.clearAndPush(
                          authentication.indexSignal.value == 0
                              ? DoctorShellScreen()
                              : ShellScreen(),
                        );
                      },
                child: const Text('Login'),
              ),
              OutlinedButton(
                onPressed: authentication.bypassLogin,
                child: const Text('Bypass Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
