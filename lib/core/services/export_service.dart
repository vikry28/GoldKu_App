import 'dart:io';
import 'package:csv/csv.dart';
import 'package:excel/excel.dart';
import 'package:goldku_app/core/utils/logger.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ExportService {
  ExportService._();

  /// Export data to CSV and return path
  static Future<String?> exportToCSV({
    required String fileName,
    required List<String> headers,
    required List<List<dynamic>> rows,
  }) async {
    try {
      AppLogger.info('Exporting to CSV: $fileName');
      List<List<dynamic>> csvData = [headers, ...rows];
      String csv = const ListToCsvConverter().convert(csvData);

      final directory = await getExternalStorageDirectory();
      final dir = directory ?? await getApplicationDocumentsDirectory();

      // Ensure directory exists
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }

      final file = File('${dir.path}/$fileName.csv');
      await file.writeAsString(csv, flush: true);
      AppLogger.info('CSV saved at: ${file.path}');
      return file.path;
    } catch (e, stack) {
      AppLogger.error('Failed to export CSV', e, stack);
      return null;
    }
  }

  /// Export data to Excel and return path
  static Future<String?> exportToExcel({
    required String fileName,
    required String sheetName,
    required List<String> headers,
    required List<List<dynamic>> rows,
  }) async {
    try {
      AppLogger.info('Exporting to Excel: $fileName');
      var excel = Excel.createExcel();
      Sheet sheetObject = excel[sheetName];

      // Styling headers
      CellStyle headerStyle = CellStyle(
        bold: true,
        backgroundColorHex: ExcelColor.fromHexString('#FDBF00'),
        fontColorHex: ExcelColor.fromHexString('#FFFFFF'),
      );

      // Add headers
      for (var i = 0; i < headers.length; i++) {
        var cell = sheetObject.cell(
          CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0),
        );
        cell.value = TextCellValue(headers[i]);
        cell.cellStyle = headerStyle;
      }

      // Add rows
      for (var r = 0; r < rows.length; r++) {
        for (var c = 0; c < rows[r].length; c++) {
          var cell = sheetObject.cell(
            CellIndex.indexByColumnRow(columnIndex: c, rowIndex: r + 1),
          );
          var val = rows[r][c];
          if (val is num) {
            cell.value = DoubleCellValue(val.toDouble());
          } else {
            cell.value = TextCellValue(val.toString());
          }
        }
      }

      final directory = await getExternalStorageDirectory();
      final dir = directory ?? await getApplicationDocumentsDirectory();

      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }

      final filePath = '${dir.path}/$fileName.xlsx';
      final fileBytes = excel.save();

      if (fileBytes != null) {
        final file = File(filePath);
        await file.writeAsBytes(fileBytes, flush: true);
        AppLogger.info('Excel saved at: $filePath');
        return filePath;
      }
      return null;
    } catch (e, stack) {
      AppLogger.error('Failed to export Excel', e, stack);
      return null;
    }
  }

  /// Export data to PDF and return path
  static Future<String?> exportToPDF({
    required String fileName,
    required String title,
    required List<String> headers,
    required List<List<dynamic>> rows,
    Map<String, String>? summary,
  }) async {
    try {
      AppLogger.info('Exporting to PDF: $fileName');
      final pdf = pw.Document();

      final goldColor = PdfColor.fromInt(0xFFFDBF00);

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(32),
          header: (context) => pw.Column(
            children: [
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'GoldKu',
                        style: pw.TextStyle(
                          color: goldColor,
                          fontSize: 28,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        'Premium Gold Investment Report',
                        style: const pw.TextStyle(
                          color: PdfColors.grey700,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'Report Date:',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                      ),
                      pw.Text(DateTime.now().toString().split(' ')[0]),
                    ],
                  ),
                ],
              ),
              pw.Divider(thickness: 2, color: goldColor),
              pw.SizedBox(height: 10),
            ],
          ),
          footer: (context) => pw.Column(
            children: [
              pw.Divider(),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'Page ${context.pageNumber} of ${context.pagesCount}',
                    style: const pw.TextStyle(fontSize: 10),
                  ),
                  pw.Text(
                    '© 2026 GoldKu. All rights reserved.',
                    style: const pw.TextStyle(fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
          build: (context) => [
            pw.SizedBox(height: 20),
            pw.Text(
              title,
              style: pw.TextStyle(
                fontSize: 20,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.black,
              ),
            ),
            pw.SizedBox(height: 20),

            // Summary Section
            if (summary != null) ...[
              pw.Container(
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  color: PdfColors.grey100,
                  borderRadius: const pw.BorderRadius.all(
                    pw.Radius.circular(8),
                  ),
                  border: pw.Border.all(color: PdfColors.grey300),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'Account Summary',
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 14,
                        color: goldColor,
                      ),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Wrap(
                      spacing: 20,
                      runSpacing: 10,
                      children: summary.entries.map((e) {
                        return pw.Container(
                          width: 140, // Fixed width to simulate grid
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                e.key,
                                style: const pw.TextStyle(
                                  color: PdfColors.grey600,
                                  fontSize: 10,
                                ),
                              ),
                              pw.Text(
                                e.value,
                                style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 30),
            ],

            pw.TableHelper.fromTextArray(
              headers: headers,
              data: rows,
              headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.white,
              ),
              headerDecoration: pw.BoxDecoration(color: goldColor),
              cellHeight: 25,
              cellStyle: const pw.TextStyle(fontSize: 9),
              rowDecoration: const pw.BoxDecoration(
                border: pw.Border(
                  bottom: pw.BorderSide(color: PdfColors.grey200),
                ),
              ),
              cellAlignments: {
                for (var i = 0; i < headers.length; i++)
                  i: pw.Alignment.centerLeft,
              },
            ),
            pw.SizedBox(height: 40),
            pw.Text(
              'Disclaimer: This report is automatically generated and should be used for personal investment tracking only.',
              style: pw.TextStyle(
                fontSize: 8,
                color: PdfColors.grey500,
                fontStyle: pw.FontStyle.italic,
              ),
            ),
          ],
        ),
      );

      final directory = await getExternalStorageDirectory();
      final dir = directory ?? await getApplicationDocumentsDirectory();

      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }

      final file = File('${dir.path}/$fileName.pdf');
      await file.writeAsBytes(await pdf.save(), flush: true);
      AppLogger.info('PDF saved at: ${file.path}');
      return file.path;
    } catch (e, stack) {
      AppLogger.error('Failed to export PDF', e, stack);
      return null;
    }
  }
}
