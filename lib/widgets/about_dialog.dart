import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/app_info.dart';

class CustomAboutDialog extends StatelessWidget {
  const CustomAboutDialog({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('About ${AppInfo.appName}'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Version: ${AppInfo.version} (Build ${AppInfo.buildNumber})',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            Text(
              AppInfo.appDescription,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'Developer: ${AppInfo.developerName}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => _launchUrl('mailto:${AppInfo.developerEmail}'),
              child: Text(
                AppInfo.developerEmail,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Text('Links:', style: Theme.of(context).textTheme.titleSmall),
            // ...AppInfo.appLinks.entries.map(
            //   (entry) => GestureDetector(
            //     onTap: () => _launchUrl(entry.value),
            //     child: Padding(
            //       padding: const EdgeInsets.symmetric(vertical: 4),
            //       child: Text(
            //         entry.key,
            //         style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            //           color: Colors.blue,
            //           decoration: TextDecoration.underline,
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
