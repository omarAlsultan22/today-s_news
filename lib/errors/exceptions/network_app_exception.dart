import 'base/app_exception.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import '../../../presentation/widgets/states/error_widgets/internet_unavailability.dart';


class NetworkAppException extends AppException {
  NetworkAppException({
    super.code,
    super.message
  });

  @override
  Widget buildErrorWidget({VoidCallback? onRetry}) {
    return InternetUnavailability(message: message);
  }
}