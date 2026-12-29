import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyActions {
  EmergencyActions._();

  static Future<void> dialNumber(BuildContext context, String rawNumber) async {
    final cleanNumber = rawNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri(scheme: 'tel', path: cleanNumber);

    try {
      final launched = await launchUrl(uri);
      if (!launched && context.mounted) {
        await copyText(
          context,
          rawNumber,
          message: 'Dialer unavailable here. Copied $rawNumber to clipboard.',
        );
      }
    } catch (_) {
      if (context.mounted) {
        await copyText(
          context,
          rawNumber,
          message: 'Dialer unavailable here. Copied $rawNumber to clipboard.',
        );
      }
    }
  }

  static Future<void> copyText(
    BuildContext context,
    String text, {
    String? message,
  }) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message ?? 'Copied "$text" to clipboard.'),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (_) {
      // Safe no-op if clipboard unavailable.
    }
  }

  static Future<void> openWebUrl(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        await copyText(
          context,
          url,
          message: 'Could not open browser. Link copied: $url',
        );
      }
    } catch (_) {
      if (context.mounted) {
        await copyText(
          context,
          url,
          message: 'Could not open browser. Link copied: $url',
        );
      }
    }
  }
}
