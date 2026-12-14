import 'package:flutter/material.dart';
import 'package:patients/business/search.dart';
import 'package:patients/features/patients/edit_patient.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

class SearchPage extends SignalWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final search = context.of(searchProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Patients'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextFormField(
              decoration: const InputDecoration(
                labelText: 'Search patients...',
                hintText: 'Enter name, email, or phone',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              initialValue: search.searchQuery(),
              onChanged: search.searchQuery.set,
            ),
          ),
          Expanded(
            child: search.searchResultsSignal.isEmpty
                ? Center(
                    child: Text(
                      search.searchQuery.isEmpty
                          ? 'Enter search terms to find patients'
                          : 'No patients found',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  )
                : ListView.builder(
                    itemCount: search.searchResultsSignal.length,
                    itemBuilder: (context, index) {
                      return EditPatientView(
                        patient: search.searchResultsSignal[index],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
