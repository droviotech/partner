import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/core/native/scan_gateway.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  bool _handled = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final gateway = getIt<ScanGateway>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          titleTextStyle: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
          systemOverlayStyle: SystemUiOverlayStyle.light,
          title: Text(l10n.scan),
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final scanSize = (constraints.maxWidth * 0.72)
                .clamp(220.0, 300.0)
                .toDouble();
            final topInset =
                MediaQuery.paddingOf(context).top + kToolbarHeight + 44;
            final scanTop = math.max(
              topInset,
              (constraints.maxHeight - scanSize) * 0.42,
            );
            final scanWindow = Rect.fromLTWH(
              (constraints.maxWidth - scanSize) / 2,
              scanTop,
              scanSize,
              scanSize,
            );
            return Stack(
              fit: StackFit.expand,
              children: [
                MobileScanner(
                  controller: gateway.controller,
                  fit: BoxFit.cover,
                  scanWindow: scanWindow,
                  onDetect: (capture) {
                    gateway.handleCapture(capture);
                    for (final barcode in capture.barcodes) {
                      final value = barcode.rawValue?.trim();
                      if (value != null && value.isNotEmpty && !_handled) {
                        _handled = true;
                        HapticFeedback.mediumImpact();
                        context.pop(value);
                        break;
                      }
                    }
                  },
                ),
                const IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xB3000000),
                          Colors.transparent,
                          Colors.transparent,
                          Color(0xA6000000),
                        ],
                        stops: [0, 0.2, 0.68, 1],
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: AppScannerOverlay(scanWindow: scanWindow),
                ),
                Positioned(
                  left: 24,
                  right: 24,
                  bottom: 20,
                  child: SafeArea(
                    top: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.38),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.12),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.qr_code_scanner,
                                color: Colors.white70,
                                size: 19,
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  l10n.scanGuidance,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        ValueListenableBuilder<MobileScannerState>(
                          valueListenable: gateway.controller,
                          builder: (context, state, _) {
                            final unavailable =
                                state.torchState == TorchState.unavailable;
                            final enabled = state.torchState == TorchState.on;
                            return IconButton(
                              tooltip: l10n.flashlight,
                              onPressed: unavailable
                                  ? null
                                  : gateway.controller.toggleTorch,
                              icon: Icon(
                                enabled
                                    ? Icons.flashlight_on
                                    : Icons.flashlight_off,
                              ),
                              style: IconButton.styleFrom(
                                fixedSize: const Size.square(56),
                                backgroundColor: Colors.white.withValues(
                                  alpha: unavailable ? 0.08 : 0.16,
                                ),
                                foregroundColor: Colors.white,
                                disabledForegroundColor: Colors.white38,
                                side: BorderSide(
                                  color: Colors.white.withValues(alpha: 0.2),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
