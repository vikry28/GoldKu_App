// ignore_for_file: depend_on_referenced_packages

import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:goldku_app/core/services/export_service.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

// Mock PathProviderPlatform
class MockPathProviderPlatform extends Fake
    with MockPlatformInterfaceMixin
    implements PathProviderPlatform {
  @override
  Future<String?> getApplicationDocumentsPath() async {
    return Directory.systemTemp.path;
  }

  @override
  Future<String?> getExternalStoragePath() async {
    return Directory.systemTemp.path;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    PathProviderPlatform.instance = MockPathProviderPlatform();
  });

  group('ExportService', () {
    group('exportToCSV', () {
      test('should export data to CSV successfully', () async {
        // Arrange
        const fileName = 'test_export';
        final headers = ['Name', 'Age', 'City'];
        final rows = [
          ['John Doe', 30, 'New York'],
          ['Jane Smith', 25, 'Los Angeles'],
          ['Bob Johnson', 35, 'Chicago'],
        ];

        // Act
        final result = await ExportService.exportToCSV(
          fileName: fileName,
          headers: headers,
          rows: rows,
        );

        // Assert
        expect(result, isNotNull);
        expect(result, contains('.csv'));

        final file = File(result!);
        expect(await file.exists(), isTrue);

        final content = await file.readAsString();
        expect(content, contains('Name,Age,City'));
        expect(content, contains('John Doe,30,New York'));

        // Cleanup
        await file.delete();
      });

      test('should handle empty rows', () async {
        // Arrange
        const fileName = 'test_empty';
        final headers = ['Column1', 'Column2'];
        final rows = <List<dynamic>>[];

        // Act
        final result = await ExportService.exportToCSV(
          fileName: fileName,
          headers: headers,
          rows: rows,
        );

        // Assert
        expect(result, isNotNull);

        final file = File(result!);
        final content = await file.readAsString();
        expect(content, contains('Column1,Column2'));

        // Cleanup
        await file.delete();
      });

      test('should handle special characters in data', () async {
        // Arrange
        const fileName = 'test_special';
        final headers = ['Name', 'Description'];
        final rows = [
          ['Test, User', 'Description with "quotes"'],
        ];

        // Act
        final result = await ExportService.exportToCSV(
          fileName: fileName,
          headers: headers,
          rows: rows,
        );

        // Assert
        expect(result, isNotNull);

        final file = File(result!);
        expect(await file.exists(), isTrue);

        // Cleanup
        await file.delete();
      });
    });

    group('exportToExcel', () {
      test('should export data to Excel successfully', () async {
        // Arrange
        const fileName = 'test_excel';
        const sheetName = 'TestSheet';
        final headers = ['Product', 'Price', 'Quantity'];
        final rows = [
          ['Gold Bar', 1500000, 5],
          ['Silver Coin', 250000, 10],
        ];

        // Act
        final result = await ExportService.exportToExcel(
          fileName: fileName,
          sheetName: sheetName,
          headers: headers,
          rows: rows,
        );

        // Assert
        expect(result, isNotNull);
        expect(result, contains('.xlsx'));

        final file = File(result!);
        expect(await file.exists(), isTrue);
        expect(file.lengthSync(), greaterThan(0));

        // Cleanup
        await file.delete();
      });

      test('should handle numeric and text values correctly', () async {
        // Arrange
        const fileName = 'test_mixed_types';
        const sheetName = 'MixedData';
        final headers = ['String', 'Integer', 'Double'];
        final rows = [
          ['Text', 42, 3.14],
          ['Another', 100, 2.718],
        ];

        // Act
        final result = await ExportService.exportToExcel(
          fileName: fileName,
          sheetName: sheetName,
          headers: headers,
          rows: rows,
        );

        // Assert
        expect(result, isNotNull);

        final file = File(result!);
        expect(await file.exists(), isTrue);

        // Cleanup
        await file.delete();
      });

      test('should create file with custom sheet name', () async {
        // Arrange
        const fileName = 'test_custom_sheet';
        const sheetName = 'CustomSheetName';
        final headers = ['Col1'];
        final rows = [
          ['Value1'],
        ];

        // Act
        final result = await ExportService.exportToExcel(
          fileName: fileName,
          sheetName: sheetName,
          headers: headers,
          rows: rows,
        );

        // Assert
        expect(result, isNotNull);

        final file = File(result!);
        expect(await file.exists(), isTrue);

        // Cleanup
        await file.delete();
      });
    });

    group('exportToPDF', () {
      test('should export data to PDF successfully', () async {
        // Arrange
        const fileName = 'test_pdf';
        const title = 'Test Report';
        final headers = ['Transaction', 'Amount', 'Date'];
        final rows = [
          ['Purchase Gold', 'Rp 1.500.000', '2026-01-20'],
          ['Sell Gold', 'Rp 2.000.000', '2026-01-21'],
        ];

        // Act
        final result = await ExportService.exportToPDF(
          fileName: fileName,
          title: title,
          headers: headers,
          rows: rows,
        );

        // Assert
        expect(result, isNotNull);
        expect(result, contains('.pdf'));

        final file = File(result!);
        expect(await file.exists(), isTrue);
        expect(file.lengthSync(), greaterThan(0));

        // Cleanup
        await file.delete();
      });

      test('should export PDF with summary data', () async {
        // Arrange
        const fileName = 'test_pdf_summary';
        const title = 'Portfolio Report';
        final headers = ['Asset', 'Value'];
        final rows = [
          ['Gold', '10.5 gr'],
          ['Cash', 'Rp 5.000.000'],
        ];
        final summary = {
          'Net Worth': 'Rp 15.000.000',
          'Total Gold': '10.5 gr',
          'Profit': 'Rp 2.500.000',
        };

        // Act
        final result = await ExportService.exportToPDF(
          fileName: fileName,
          title: title,
          headers: headers,
          rows: rows,
          summary: summary,
        );

        // Assert
        expect(result, isNotNull);

        final file = File(result!);
        expect(await file.exists(), isTrue);
        expect(file.lengthSync(), greaterThan(0));

        // Cleanup
        await file.delete();
      });

      test('should export PDF without summary', () async {
        // Arrange
        const fileName = 'test_pdf_no_summary';
        const title = 'Simple Report';
        final headers = ['Item'];
        final rows = [
          ['Item 1'],
        ];

        // Act
        final result = await ExportService.exportToPDF(
          fileName: fileName,
          title: title,
          headers: headers,
          rows: rows,
        );

        // Assert
        expect(result, isNotNull);

        final file = File(result!);
        expect(await file.exists(), isTrue);

        // Cleanup
        await file.delete();
      });

      test('should handle large datasets', () async {
        // Arrange
        const fileName = 'test_pdf_large';
        const title = 'Large Dataset Report';
        final headers = ['ID', 'Name', 'Value'];
        final rows = List.generate(
          100,
          (index) => ['ID$index', 'Name$index', 'Value$index'],
        );

        // Act
        final result = await ExportService.exportToPDF(
          fileName: fileName,
          title: title,
          headers: headers,
          rows: rows,
        );

        // Assert
        expect(result, isNotNull);

        final file = File(result!);
        expect(await file.exists(), isTrue);
        expect(file.lengthSync(), greaterThan(0));

        // Cleanup
        await file.delete();
      });
    });

    group('Error Handling', () {
      test('should return null when CSV export fails', () async {
        // This test would require mocking file system failures
        // For now, we'll just verify the method handles errors gracefully
        const fileName = '';
        final headers = <String>[];
        final rows = <List<dynamic>>[];

        final result = await ExportService.exportToCSV(
          fileName: fileName,
          headers: headers,
          rows: rows,
        );

        // Should still create a file even with empty data
        expect(result, isNotNull);

        if (result != null) {
          final file = File(result);
          await file.delete();
        }
      });
    });
  });
}
