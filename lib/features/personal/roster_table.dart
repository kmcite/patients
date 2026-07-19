import 'package:flutter/material.dart';
import 'package:patients/business/roster_table_bloc.dart';
import 'package:patients/models/duty.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'table_cell_builder.dart';

class RosterTable extends SignalWidget {
  const RosterTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.of(rosterTableProvider);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Table(
        border: TableBorder.all(width: 2),
        children: [
          const TableRow(
            children: [
              TableCellBuilder(
                  child:
                      Text('Day\\Shift', textScaler: TextScaler.linear(0.8))),
              TableCellBuilder(
                  child: Text('Morning', textScaler: TextScaler.linear(0.8))),
              TableCellBuilder(
                  child: Text('Evening', textScaler: TextScaler.linear(0.8))),
              TableCellBuilder(
                  child: Text('Night', textScaler: TextScaler.linear(0.8))),
            ],
          ),
          ...DayType.values.map(
            (day) => TableRow(
              children: [
                TableCellBuilder(
                  child: Text(
                    day.name,
                    textScaler: const TextScaler.linear(0.75),
                  ),
                ),
                ...ShiftType.values.map(
                  (shift) => TableCellBuilder(
                    child: Switch(
                      value: controller.isDutyScheduled(day, shift),
                      onChanged: (value) => controller.toggleDuty(day, shift),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
