import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'scan_state.g.dart';

enum ScanStatus { initial, checkingPermission, ready, completed, error }

class ScanState {
  final ScanStatus status;
  final String? errorCode;
  final TorchState torchState;

  const ScanState({
    this.status = ScanStatus.initial,
    this.errorCode,
    this.torchState = TorchState.off,
  });

  ScanState copyWith({
    ScanStatus? status,
    String? errorCode,
    TorchState? torchState,
  }) {
    return ScanState(
      status: status ?? this.status,
      errorCode: errorCode ?? this.errorCode,
      torchState: torchState ?? this.torchState,
    );
  }
}

@riverpod
class ScanNotifier extends _$ScanNotifier {
  @override
  ScanState build() {
    return const ScanState();
  }

  void setStatus(ScanStatus status) {
    state = state.copyWith(status: status);
  }

  void setErrorCode(String? errorCode) {
    state = state.copyWith(errorCode: errorCode);
  }

  void setTorchState(TorchState torchState) {
    state = state.copyWith(torchState: torchState);
  }

  void completeScan() {
    state = state.copyWith(status: ScanStatus.completed);
  }
}
