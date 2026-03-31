import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';

/// Status states for a sensor card.
enum SensorCardStatus {
  available,
  unavailable,
  searching,  // GPS-specific: acquiring fix
  connected,  // GPS-specific: fix acquired
}

/// A compact card showing sensor name + status indicator.
class SensorStatusCard extends StatelessWidget {
  const SensorStatusCard({
    super.key,
    required this.icon,
    required this.label,
    required this.status,
    this.subtitle,
  });

  final IconData icon;
  final String label;
  final SensorCardStatus status;

  /// Optional small text below the label (e.g. "Locked ±8m" for GPS).
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _borderColor, width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: _iconColor),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(label, style: AppTextStyles.labelM),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: AppTextStyles.caption,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          _StatusIndicator(status: status),
        ],
      ),
    );
  }

  Color get _iconColor {
    return switch (status) {
      SensorCardStatus.available => AppColors.gaugeNormal,
      SensorCardStatus.connected => AppColors.faster,
      SensorCardStatus.searching => AppColors.caution,
      SensorCardStatus.unavailable => AppColors.iconInactive,
    };
  }

  Color get _borderColor {
    return switch (status) {
      SensorCardStatus.available => AppColors.divider,
      SensorCardStatus.connected => AppColors.faster.withOpacity(0.3),
      SensorCardStatus.searching => AppColors.caution.withOpacity(0.3),
      SensorCardStatus.unavailable => AppColors.divider,
    };
  }
}

/// Status dot — static for available/unavailable/connected, pulsing for searching.
class _StatusIndicator extends StatefulWidget {
  const _StatusIndicator({required this.status});
  final SensorCardStatus status;

  @override
  State<_StatusIndicator> createState() => _StatusIndicatorState();
}

class _StatusIndicatorState extends State<_StatusIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _opacity = Tween<double>(begin: 0.25, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _syncAnimation();
  }

  @override
  void didUpdateWidget(_StatusIndicator old) {
    super.didUpdateWidget(old);
    if (old.status != widget.status) _syncAnimation();
  }

  void _syncAnimation() {
    if (widget.status == SensorCardStatus.searching) {
      _controller.repeat(reverse: true);
    } else {
      _controller.stop();
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = switch (widget.status) {
      SensorCardStatus.available => AppColors.gaugeNormal,
      SensorCardStatus.connected => AppColors.faster,
      SensorCardStatus.searching => AppColors.caution,
      SensorCardStatus.unavailable => AppColors.iconInactive,
    };

    if (widget.status == SensorCardStatus.searching) {
      return AnimatedBuilder(
        animation: _opacity,
        builder: (_, __) => _dot(color.withOpacity(_opacity.value)),
      );
    }

    if (widget.status == SensorCardStatus.unavailable) {
      return const Icon(Icons.close, size: 14, color: AppColors.iconInactive);
    }

    return _dot(color);
  }

  Widget _dot(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}
