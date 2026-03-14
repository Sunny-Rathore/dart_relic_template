import 'package:gsheets/gsheets.dart';

class ApplicationsRepository {
  Future<List<Map<String, dynamic>>> getApplications() async {
    const credentials = r''' ''';
    final String spreadsheetId = '';
    final gSheets = GSheets(credentials);
    final ss = await gSheets.spreadsheet(spreadsheetId);

    final sheet = ss.worksheetByTitle('Sheet1');
    if (sheet == null) throw 'Sheet not found';
    // Get all rows (including header)
    final rows = await sheet.values.allRows();

    if (rows.isEmpty) return [];

    // Use first row as keys
    final headers = rows.first.map((e) => e.toString()).toList();

    // Map the rest to List<Map>
    final result = rows
        .skip(1)
        .map((row) => Map.fromIterables(headers, row))
        .toList();

    return result;
  }
}
