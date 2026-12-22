import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_popup.dart';
import '../../catalog/widgets/burgi_banner.dart';
import '../../catalog/widgets/catalog_mode_switch.dart';
import '../../order/flows/checkout_flow.dart';
import '../data/ingredient_data.dart';
import '../models/burger_recipe.dart';
import '../models/ingredient.dart';
import '../widgets/burger_stack.dart';
import '../widgets/ingredient_card.dart';
import '../widgets/ingredient_group_tabs.dart';

class RacikBurgerScreen extends StatefulWidget {
  const RacikBurgerScreen({super.key});

  @override
  State<RacikBurgerScreen> createState() => _RacikBurgerScreenState();
}

class _RacikBurgerScreenState extends State<RacikBurgerScreen> {
  IngredientGroup _group = IngredientGroup.bread;
  BurgerRecipe _recipe = BurgerRecipe.initial();

  Future<void> _confirm() async {
    final done = await showBurgiPopup(
      context,
      image: AppImages.burgiThink,
      title: 'Selesai Meracik?',
      message: 'Apakah anda sudah puas dengan racikan burgernya?',
      confirmLabel: 'Konfirmasi',
      cancelLabel: 'Lanjut Meracik',
    );
    if (done && mounted) await startCheckout(context, _recipe.toDraft());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Expanded(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  // Latar dilebihkan ke bawah agar mengisi lengkungan lembar.
                  bottom: -24,
                  child: Image.asset(
                    AppImages.bgKitchenTable,
                    fit: BoxFit.cover,
                    alignment: Alignment.bottomCenter,
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
                        child: Column(
                          children: [
                            const BurgiBanner(
                              message: 'Kreasikan burger versi kamu sendiri',
                            ),
                            const SizedBox(height: 20),
                            CatalogModeSwitch(
                              current: CatalogMode.racik,
                              onChanged: (_) => Navigator.of(context).pop(),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 18),
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxHeight: 300),
                              child: BurgerStack(recipe: _recipe),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _buildSheet(context),
        ],
      ),
    );
  }

  Widget _buildSheet(BuildContext context) {
    final ingredients = IngredientData.byGroup(_group);
    return Container(
      padding: EdgeInsets.only(
        top: 21,
        bottom: 24 + MediaQuery.paddingOf(context).bottom,
      ),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          IngredientGroupTabs(
            current: _group,
            onChanged: (group) => setState(() => _group = group),
          ),
          const SizedBox(height: 19),
          SizedBox(
            height: IngredientCard.height,
            child: ListView.separated(
              key: ValueKey(_group),
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: ingredients.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, index) {
                final ingredient = ingredients[index];
                return IngredientCard(
                  ingredient: ingredient,
                  selected: _recipe.contains(ingredient),
                  onTap: () =>
                      setState(() => _recipe = _recipe.toggle(ingredient)),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 12, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Total Harga :', style: AppTextStyles.caption),
                      Text(
                        formatRupiah(_recipe.total),
                        style: AppTextStyles.subtitle,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: AppButton(
                    label: 'Konfirmasi',
                    height: 41,
                    onPressed: _confirm,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
