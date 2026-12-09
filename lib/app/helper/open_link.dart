import 'package:url_launcher/url_launcher.dart';

Future<void> openLink(String? urlString) async {
  if (urlString == null || urlString.isEmpty) return;

  final uri = Uri.tryParse(urlString);
  if (uri != null && await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
