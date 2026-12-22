import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../catalog/models/menu_detail_args.dart';
import '../../shell/widgets/customer_nav_bar.dart';
import '../data/promo_data.dart';
import '../widgets/burgi_stage.dart';
import '../widgets/promo_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final sheetTop = constraints.maxWidth * BurgiStage.sheetTopRatio;
        return SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Stack(
            children: [
              const BurgiStage(),
              Positioned(
                top: padding.top + 12,
                right: 20,
                child: AppButton(
                  label: 'Notifikasi',
                  leadingIcon: AppIcons.notification,
                  fontSize: 13,
                  height: 32,
                  raised: true,
                  expand: false,
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.notifications),
                ),
              ),
              Container(
                width: double.infinity,
                margin: EdgeInsets.only(top: sheetTop),
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - sheetTop).clamp(
                    0,
                    double.infinity,
                  ),
                ),
                padding: EdgeInsets.fromLTRB(
                  20,
                  12,
                  20,
                  CustomerNavBar.height + padding.bottom + 4,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: Column(
                  children: [
                    Text(
                      'Promo Hari Ini',
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.primaryDarker,
                      ),
                    ),
                    const SizedBox(height: 18),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final (index, promo) in todayPromos.indexed) ...[
                            if (index > 0) const SizedBox(width: 20),
                            Expanded(
                              child: PromoCard(
                                promo: promo,
                                onTap: () => Navigator.of(context).pushNamed(
                                  AppRoutes.menuDetail,
                                  arguments: MenuDetailArgs(
                                    item: promo.item,
                                    promoPrice: promo.promoPrice,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
