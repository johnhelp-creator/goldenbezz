import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../theme/app_theme.dart';
import '../computer/my_computer_screen.dart';
import '../../services/user_stats_service.dart';

class QrScreen extends StatefulWidget {
  final bool isActive;
  const QrScreen({super.key, this.isActive = true});
  @override
  State<QrScreen> createState() => _QrScreenState();
}

class _QrScreenState extends State<QrScreen> with SingleTickerProviderStateMixin {
  bool _isScanMode = true;
  bool _scannerActive = true;
  late MobileScannerController cameraController;
  late AnimationController _scanLineCtrl;
  late Animation<double> _scanLineAnim;

  @override
  void initState() {
    super.initState();
    cameraController = MobileScannerController(
      autoStart: true,
    );
    _scanLineCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _scanLineAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _scanLineCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(QrScreen old) {
    super.didUpdateWidget(old);
    if (widget.isActive == old.isActive) return;
    if (widget.isActive) {
      // Screen became visible — restart scanner if in scan mode
      if (_isScanMode) {
        cameraController.start();
        setState(() => _scannerActive = true);
      }
    } else {
      // Screen became hidden — stop camera so it can't fire on other tabs
      cameraController.stop();
      setState(() => _scannerActive = false);
    }
  }

  @override
  void dispose() {
    _scanLineCtrl.dispose();
    cameraController.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (!_scannerActive) return;
    if (capture.barcodes.isNotEmpty) {
      final value = capture.barcodes.first.rawValue ?? '';
      setState(() => _scannerActive = false);
      cameraController.stop();

      if (value.startsWith('goldenbezz_pc_')) {
        _showActivationDialog();
      } else {
        _showInvalidDialog();
      }
    }
  }

  void _showInvalidDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: AppColors.divider)),
        title: const Icon(Icons.error_outline, color: Colors.redAccent, size: 60),
        content: const Text(
          'Invalid QR code.\nOnly GoldenBezz QR codes are supported.',
          textAlign: TextAlign.center,
          style: TextStyle(
              color: AppColors.textSecondary, fontSize: 15, height: 1.5),
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.pop(context);
                if (mounted) {
                  cameraController.start();
                  setState(() => _scannerActive = true);
                }
              },
              child: const Text('Try Again',
                  style: TextStyle(
                      color: AppColors.gold,
                      fontWeight: FontWeight.w800,
                      fontSize: 16)),
            ),
          )
        ],
      ),
    );
  }

  void _showActivationDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: AppColors.gold)),
        title: const Icon(Icons.check_circle, color: AppColors.gold, size: 60),
        content: const Text(
          'Your PC has been activated.\nEnjoy the game!',
          textAlign: TextAlign.center,
          style: TextStyle(
              color: AppColors.textPrimary, fontSize: 16, height: 1.5),
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () async {
                await UserStatsService.instance.incrementVisit();
                if (context.mounted) {
                  Navigator.pop(context);
                  await Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const MyComputerScreen()));
                  if (mounted) {
                    cameraController.start();
                    setState(() => _scannerActive = true);
                  }
                }
              },
              child: const Text('Go to My PC',
                  style: TextStyle(
                      color: AppColors.gold,
                      fontWeight: FontWeight.w800,
                      fontSize: 16)),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: RichText(
                text: const TextSpan(
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
                  children: [
                    TextSpan(
                        text: 'Golden',
                        style: TextStyle(color: AppColors.gold)),
                    TextSpan(
                        text: 'Bezz',
                        style: TextStyle(color: AppColors.textPrimary)),
                  ],
                ),
              ),
            ),
            // Main content — scanner or QR code
            Expanded(
              child: _isScanMode ? _buildScanner() : _buildMyQr(),
            ),
            // Bottom Buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFEFC45A), Color(0xFFD4A017)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.gold.withOpacity(0.45),
                            blurRadius: 16,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                        child: InkWell(
                          onTap: () {
                            if (!_isScanMode) {
                              cameraController.start();
                              setState(() {
                                _isScanMode = true;
                                _scannerActive = true;
                              });
                            }
                          },
                          borderRadius: BorderRadius.circular(14),
                          splashColor: Colors.white.withOpacity(0.1),
                          child: const Center(
                            child: Text('Scan',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.background)),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        if (_isScanMode) {
                          cameraController.stop();
                          setState(() {
                            _isScanMode = false;
                            _scannerActive = false;
                          });
                        }
                      },
                      icon: const Icon(Icons.qr_code_2,
                          color: AppColors.textPrimary),
                      label: const Text('My QR Code',
                          style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.divider),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScanner() {
    final boxFraction = 0.72;
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        final boxSize = w * boxFraction;
        final boxLeft = (w - boxSize) / 2;
        final boxTop = (h - boxSize) / 2 - 40;

        return Stack(
          children: [
            MobileScanner(
              controller: cameraController,
              onDetect: _onDetect,
              errorBuilder: (context, error, child) => const SizedBox.shrink(),
            ),
            // Corner brackets overlay
            Positioned.fill(
              child: CustomPaint(
                painter: _ScannerBracketsPainter(),
              ),
            ),
            // Animated scan line
            if (_scannerActive)
              AnimatedBuilder(
                animation: _scanLineAnim,
                builder: (_, __) => Positioned(
                  left: boxLeft,
                  top: boxTop + _scanLineAnim.value * boxSize,
                  child: Container(
                    width: boxSize,
                    height: 2,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.gold.withOpacity(0),
                          AppColors.gold,
                          AppColors.gold.withOpacity(0),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildMyQr() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: QrImageView(
              data: 'goldenbezz_user_12345',
              version: QrVersions.auto,
              size: 220,
              eyeStyle: const QrEyeStyle(
                  eyeShape: QrEyeShape.square, color: Colors.black),
              dataModuleStyle: const QrDataModuleStyle(
                  dataModuleShape: QrDataModuleShape.square,
                  color: Colors.black),
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'Show this code at the reception',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary),
          ),
          const SizedBox(height: 8),
          const Text(
            'to use your loyalty points or promos',
            style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _ScannerBracketsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final boxSize = size.width * 0.72;
    final left = (size.width - boxSize) / 2;
    final top = (size.height - boxSize) / 2 - 40;
    final right = left + boxSize;
    final bottom = top + boxSize;
    const armLen = 32.0;
    const radius = 22.0;

    // draw one rounded corner bracket using arc + two arms
    void drawCorner(
        Canvas c, Offset center, double startAngle, double sweepAngle,
        Offset arm1Start, Offset arm1End,
        Offset arm2Start, Offset arm2End) {
      final path = Path();
      // first arm
      path.moveTo(arm1Start.dx, arm1Start.dy);
      path.lineTo(arm1End.dx, arm1End.dy);
      // arc
      path.addArc(
          Rect.fromCircle(center: center, radius: radius),
          startAngle,
          sweepAngle);
      // second arm
      path.moveTo(arm2Start.dx, arm2Start.dy);
      path.lineTo(arm2End.dx, arm2End.dy);
      c.drawPath(path, paint);
    }

    final pi = 3.141592653589793;

    // Top-left corner (arc from 180° to 270°)
    drawCorner(
      canvas,
      Offset(left + radius, top + radius),
      pi, pi / 2,
      Offset(left + radius, top), Offset(left + radius + armLen, top),
      Offset(left, top + radius), Offset(left, top + radius + armLen),
    );

    // Top-right corner (arc from 270° to 360°)
    drawCorner(
      canvas,
      Offset(right - radius, top + radius),
      pi * 1.5, pi / 2,
      Offset(right - radius - armLen, top), Offset(right - radius, top),
      Offset(right, top + radius), Offset(right, top + radius + armLen),
    );

    // Bottom-left corner (arc from 90° to 180°)
    drawCorner(
      canvas,
      Offset(left + radius, bottom - radius),
      pi / 2, pi / 2,
      Offset(left, bottom - radius - armLen), Offset(left, bottom - radius),
      Offset(left + radius, bottom), Offset(left + radius + armLen, bottom),
    );

    // Bottom-right corner (arc from 0° to 90°)
    drawCorner(
      canvas,
      Offset(right - radius, bottom - radius),
      0, pi / 2,
      Offset(right, bottom - radius - armLen), Offset(right, bottom - radius),
      Offset(right - radius - armLen, bottom), Offset(right - radius, bottom),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
