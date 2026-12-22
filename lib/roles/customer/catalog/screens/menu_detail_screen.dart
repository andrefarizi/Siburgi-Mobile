import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_checkbox.dart';
import '../../../../shared/widgets/circle_back_button.dart';
import '../../../../shared/widgets/curved_header.dart';
import '../../../../shared/widgets/rating_label.dart';
import '../../address/widgets/address_card.dart';
import '../../address/widgets/address_picker_popup.dart';
import '../../order/data/order_data.dart';
import '../../order/flows/checkout_flow.dart';
import '../../order/models/order.dart';
import '../../state/customer_store.dart';
import '../data/menu_data.dart';
import '../models/menu_detail_args.dart';
import '../models/menu_item.dart';
import '../models/menu_size.dart';
import '../widgets/option_card.dart';
import '../widgets/quantity_stepper.dart';

class MenuDetailScreen extends StatefulWidget {
  const MenuDetailScreen({super.key, required this.args});

  final MenuDetailArgs args;

  @override
  State<MenuDetailScreen> createState() => _MenuDetailScreenState();
}

class _MenuDetailScreenState extends State<MenuDetailScreen> {
  static const _drinks = [MenuData.cocaCola, MenuData.pepsi];

  late final MenuItem _item = widget.args.item;
  late final List<MenuSize> _sizes = MenuSize.forCategory(_item.category);
  late MenuSize? _size = _sizes.firstOrNull;
  late MenuItem? _drink = _isBurger ? _drinks.first : null;
  bool _isCold = false;
  int _quantity = 1;

  bool get _isBurger => _item.category == MenuCategory.burger;

  OrderDraft get _draft {
    final size = _size;
    final drink = _drink;
    return OrderDraft(
      category: _item.category.label,
      title: _item.name,
      detailTitle: _item.name,
      image: _item.image,
      rating: _item.rating,
      sections: [
        OrderSection(
          lines: [
            OrderLine(
              '${_quantity}x ${_item.name}',
              widget.args.unitPrice * _quantity,
            ),
            if (size != null && size.extraPrice > 0)
              OrderLine(
                'Ukuran ${size.label}',
                size.extraPrice * _quantity,
                type: OrderLineType.addon,
              ),
            if (drink != null)
              OrderLine(
                'Minuman (${drink.name}${_isCold ? ', dingin' : ''})',
                drink.price,
                type: OrderLineType.addon,
              ),
            const OrderLine(
              'Biaya Pengiriman',
              OrderData.deliveryFee,
              type: OrderLineType.delivery,
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width.clamp(0, 480).toDouble();
    final topPadding = MediaQuery.paddingOf(context).top;
    final heroHeight = width * 0.88;
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Stack(
                    children: [
                      CurvedHeader(height: topPadding + heroHeight * 0.8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: topPadding + 64),
                          SizedBox(
                            height: heroHeight - 64 + 28,
                            width: double.infinity,
                            child: Center(
                              child: Hero(
                                tag: 'menu-${_item.id}',
                                child: Image.asset(
                                  _item.image,
                                  width: width * 0.68,
                                  height: width * 0.57,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                            child: _buildContent(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: topPadding + 16,
                  left: 20,
                  child: const CircleBackButton(),
                ),
              ],
            ),
          ),
          _buildBottomBar(context),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(_item.name, style: AppTextStyles.heading)),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text('Penilaian', style: AppTextStyles.caption),
                RatingLabel(
                  rating: _item.rating,
                  iconSize: 20,
                  gap: 12,
                  style: AppTextStyles.subtitle,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 18),
        const _SectionTitle('Deskripsi Menu :'),
        Text(_item.description, style: AppTextStyles.bodySmall),
        const SizedBox(height: 24),
        if (_sizes.isNotEmpty) ...[
          _SectionTitle(_isBurger ? 'Ukuran Burger :' : 'Ukuran Minuman :'),
          const SizedBox(height: 14),
          Wrap(
            spacing: 15,
            runSpacing: 12,
            children: [
              for (final size in _sizes)
                OptionCard(
                  label: size.label,
                  selected: size == _size,
                  onTap: () => setState(() => _size = size),
                  image: SvgPicture.asset(
                    _isBurger
                        ? AppIllustrations.burgerFlat
                        : AppIllustrations.drinkCup,
                    height: _isBurger ? 23 + size.step * 9 : 31 + size.step * 9,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            '+Rp ${MenuSize.stepPrice} Setiap pertambahan Ukuran',
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 24),
        ],
        if (_isBurger) ...[
          const _SectionTitle('Tambah Minuman(Opsional) :'),
          const SizedBox(height: 14),
          Wrap(
            spacing: 15,
            children: [
              for (final drink in _drinks)
                OptionCard(
                  label: drink.name,
                  selected: drink == _drink,
                  onTap: () =>
                      setState(() => _drink = drink == _drink ? null : drink),
                  image: Image.asset(drink.image),
                ),
            ],
          ),
          const SizedBox(height: 10),
          AppCheckboxTile(
            label: 'Dingin',
            labelStyle: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w500,
            ),
            value: _isCold,
            onChanged: (value) => setState(() => _isCold = value),
          ),
          const SizedBox(height: 24),
        ],
        const _SectionTitle('Porsi :'),
        const SizedBox(height: 10),
        QuantityStepper(
          value: _quantity,
          onChanged: (value) => setState(() => _quantity = value),
        ),
        const SizedBox(height: 40),
        _buildAddress(context),
      ],
    );
  }

  Widget _buildAddress(BuildContext context) {
    final address = CustomerScope.watch(context).selectedAddress;
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: _SectionTitle('Alamat Pengiriman :')),
            AppButton(
              label: address == null ? 'Tambah Alamat' : 'Ganti Alamat',
              fontSize: 12,
              height: 29,
              expand: false,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              onPressed: () => address == null
                  ? Navigator.of(context).pushNamed(AppRoutes.addAddress)
                  : showAddressPicker(context),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (address != null) AddressCard(address: address),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    final draft = _draft;
    return Container(
      color: AppColors.paler,
      padding: EdgeInsets.fromLTRB(
        20,
        18,
        20,
        20 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total Harga :', style: AppTextStyles.bodySmall),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    formatRupiah(draft.total),
                    style: AppTextStyles.heading.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          AppButton(
            label: 'Order Sekarang',
            raised: true,
            expand: false,
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 19),
            onPressed: () => startCheckout(context, draft),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppTextStyles.subtitle.copyWith(color: AppColors.primary),
  );
}
