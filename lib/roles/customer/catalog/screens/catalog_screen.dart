import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../shell/widgets/customer_nav_bar.dart';
import '../data/menu_data.dart';
import '../models/menu_detail_args.dart';
import '../models/menu_item.dart';
import '../widgets/burgi_banner.dart';
import '../widgets/catalog_mode_switch.dart';
import '../widgets/category_chips.dart';
import '../widgets/menu_card.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  MenuCategory? _category;

  @override
  Widget build(BuildContext context) {
    final items = MenuData.byCategory(_category);
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
            child: Column(
              children: [
                const BurgiBanner(message: 'Pilihlah menu favorit anda disini'),
                const SizedBox(height: 20),
                CatalogModeSwitch(
                  current: CatalogMode.menu,
                  onChanged: (_) =>
                      Navigator.of(context).pushNamed(AppRoutes.racikBurger),
                ),
                const SizedBox(height: 20),
                CategoryChips(
                  selected: _category,
                  onSelected: (value) => setState(() => _category = value),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              key: ValueKey(_category),
              padding: EdgeInsets.fromLTRB(
                20,
                4,
                20,
                CustomerNavBar.height +
                    MediaQuery.paddingOf(context).bottom +
                    12,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                mainAxisExtent: MenuCard.height,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) => MenuCard(
                item: items[index],
                onTap: () => Navigator.of(context).pushNamed(
                  AppRoutes.menuDetail,
                  arguments: MenuDetailArgs(item: items[index]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
