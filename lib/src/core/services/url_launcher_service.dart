import 'package:url_launcher/url_launcher.dart';
import 'package:security_hrms/src/core/services/snackbar_service.dart';

class UrlLauncherService {
  final SnackBarService _snackBarService;
  final SnackBarService snackBarService;

  UrlLauncherService(this._snackBarService, this.snackBarService);

  web(String url) async {
    Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      _snackBarService.show("Could not launch url");
    }
  }

  Future<void> launchExternal(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      snackBarService.show("Could not open link");
    }
  }
}
