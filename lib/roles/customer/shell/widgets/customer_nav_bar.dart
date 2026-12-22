import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_icon.dart';
import '../customer_tab.dart';

/// Navigasi bawah; tab aktif tampil sebagai lingkaran hijau yang menonjol.
class CustomerNavBar extends StatelessWidget {
  const CustomerNavBar({
    super.key,
    required this.current,
    required this.onSelected,
  });

  final CustomerTab current;
  final ValueChanged<CustomerTab> onSelected;

  static const _barHeight = 62.0;
  static const _circleSize = 70.0;
  static const _overflow = 18.0;

  /// Tinggi total yang menutupi isi layar, tanpa safe area bawah.
  static const height = _barHeight + _overflow;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    return SizedBox(
      height: height + bottom,
      child: Stack(
        children: [
          Positioned.fill(
            top: _overflow,
            child: DecoratedBox(
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x26000000),
                    blurRadius: 5,
                    offset: Offset(0, -1),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 8,
            right: 8,
            top: 0,
            height: height,
            child: Row(
              children: [
                for (final tab in CustomerTab.values)
                  Expanded(child: _buildItem(tab)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(CustomerTab tab) {
    final active = tab == current;
    return Semantics(
      button: true,
      selected: active,
      label: tab.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onSelected(tab),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: active ? Alignment.topCenter : const Alignment(0, 0.45),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: active ? _circleSize : 40,
            height: active ? _circleSize : 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: active
                  ? AppColors.primary
                  : AppColors.primary.withValues(alpha: 0),
              shape: BoxShape.circle,
            ),
            child: AppIcon(
              tab.icon,
              size: active ? 40 : 36,
              color: active ? Colors.white : AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
