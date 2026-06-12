import 'package:flutter/material.dart';
import 'package:lively_works/widgets/common.dart';

class Calendar extends StatefulWidget {
  const Calendar({super.key});

  @override
  State<Calendar> createState() => _CalendarState();
}

class _CalendarState extends State<Calendar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: customAppBar('Data table'),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.white,
                offset: Offset(-5, -5),
                blurRadius: 10,
              ),
              BoxShadow(
                color: Color(0xFFD0D3CC),
                offset: Offset(5, 5),
                blurRadius: 10,
              ),
            ],
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor:
              WidgetStatePropertyAll(Color(0xffD9F26E)),
              columns: const [
                DataColumn(
                  label: Text(
                    "Date",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                  label: Text(
                    "Event",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                  label: Text(
                    "Time",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                    label: Text(
                      'Day',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                ),
              ],
              rows: const [
                DataRow(
                  cells: [
                    DataCell(Text("10 Jun")),
                    DataCell(Text("Team Meeting")),
                    DataCell(Text("10:00 AM")),
                    DataCell(Text('tuesday')),
                  ],
                ),
                DataRow(
                  cells: [
                    DataCell(Text("12 Jun")),
                    DataCell(Text("Project Review")),
                    DataCell(Text("02:00 PM")),
                    DataCell(Text('sunday')),
                  ],
                ),
                DataRow(
                  cells: [
                    DataCell(Text("15 Jun")),
                    DataCell(Text("Client Call")),
                    DataCell(Text("11:30 AM")),
                    DataCell(Text('monday')),
                  ],
                ),
                DataRow(
                  cells: [
                    DataCell(Text("18 Jun")),
                    DataCell(Text("Presentation")),
                    DataCell(Text("04:00 PM")),
                    DataCell(Text('friday')),
                  ],
                ),
                DataRow(cells:
                [
                  DataCell(Text('18 jun')),
                  DataCell(Text('training')),
                  DataCell(Text('06:00 pm')),
                  DataCell(Text('tuesday')),

                ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}