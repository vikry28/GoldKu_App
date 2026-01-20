import '../../../../core/services/export_service.dart';

class ExportReportUseCase {
  Future<String?> execute({
    required String format,
    required String fileName,
    required List<String> headers,
    required List<List<dynamic>> rows,
    String? title,
    String? sheetName,
    Map<String, String>? summary,
  }) async {
    switch (format) {
      case 'csv':
        return await ExportService.exportToCSV(
          fileName: fileName,
          headers: headers,
          rows: rows,
        );
      case 'xlsx':
        return await ExportService.exportToExcel(
          fileName: fileName,
          sheetName: sheetName ?? 'Report',
          headers: headers,
          rows: rows,
        );
      case 'pdf':
        return await ExportService.exportToPDF(
          fileName: fileName,
          title: title ?? 'Report',
          headers: headers,
          rows: rows,
          summary: summary,
        );
      default:
        return null;
    }
  }
}
