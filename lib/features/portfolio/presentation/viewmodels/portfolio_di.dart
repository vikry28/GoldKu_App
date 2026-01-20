import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/usecases/portfolio_usecases.dart';

part 'portfolio_di.g.dart';

@riverpod
ExportReportUseCase exportReportUseCase(Ref ref) {
  return ExportReportUseCase();
}
