import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/widgets/data_tile.dart';
import '../../splits/providers/splits_provider.dart';

/// Settings screen — all local, no accounts, no sync.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final splitDistance = ref.watch(splitDistanceProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('SETTINGS', style: AppTextStyles.headingM),
        backgroundColor: AppColors.surface,
        elevation: 0,
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _SectionHeader('SPLITS'),
          _SettingTile(
            label: 'Split Distance',
            value: splitDistance >= 1000
                ? '${(splitDistance / 1000).toStringAsFixed(0)} KM'
                : '${splitDistance.toStringAsFixed(0)} M',
            onTap: () => _showSplitDistancePicker(context, splitDistance),
          ),

          _SectionHeader('DISPLAY'),
          _SettingTile(
            label: 'Speed Unit',
            value: 'KM/H',
            onTap: () {},  // TODO: toggle km/h vs mph
          ),
          _SettingTile(
            label: 'Max Speed Display',
            value: '260 KM/H',
            onTap: () {},
          ),

          _SectionHeader('RIDE'),
          _SettingTile(
            label: 'Speed Limit Warning',
            value: 'OFF',
            onTap: () {},
          ),
          _SettingTile(
            label: 'Fatigue Break Reminder',
            value: 'Every 2 hours',
            onTap: () {},
          ),

          _SectionHeader('ABOUT'),
          _SettingTile(
            label: 'DriveData',
            value: 'v1.0.0',
            onTap: () {},
          ),
          _SettingTile(
            label: 'Data Storage',
            value: 'Phone only',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  void _showSplitDistancePicker(BuildContext context, double current) {
    const options = <double>[500, 1000, 2000, 5000, 10000];
    final labels = {
      500.0: '500 M',
      1000.0: '1 KM',
      2000.0: '2 KM',
      5000.0: '5 KM',
      10000.0: '10 KM',
    };

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Split Distance', style: AppTextStyles.headingM),
          ),
          ...options.map(
            (opt) => ListTile(
              title: Text(labels[opt]!, style: AppTextStyles.valueM),
              trailing: opt == current
                  ? const Icon(Icons.check, color: AppColors.faster)
                  : null,
              onTap: () {
                ref.read(splitDistanceProvider.notifier).state = opt;
                Navigator.pop(context);
              },
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(title, style: AppTextStyles.labelL),
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DataTile(
      label: label,
      value: value,
      onTap: onTap,
    );
  }
}
