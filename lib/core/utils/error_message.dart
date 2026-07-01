import 'package:lanely/core/network/api_error.dart';
import 'package:lanely/l10n/app_localizations.dart';

String describeError(AppLocalizations l10n, Object error) {
  if (error is ApiError) {
    return error.isNetworkError ? l10n.errorNetwork : error.message;
  }
  return l10n.commonError;
}
