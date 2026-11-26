import 'package:cupertino_ui/cupertino_ui.dart';
import '../../../../presentation/widgets/states/error_widgets/error_state_widget.dart';


abstract class AppException implements Exception {
  final int? statusCode;
  final String? message;
  final dynamic error;
  final String? code;

  const AppException({
    this.statusCode,
    this.message,
    this.error,
    this.code,
  });

  @override
  String toString() {
    return error.message;
  }

  Widget buildErrorWidget({required VoidCallback onRetry}) {
    return ErrorStateWidget(error: message, onRetry: onRetry);
  }
}