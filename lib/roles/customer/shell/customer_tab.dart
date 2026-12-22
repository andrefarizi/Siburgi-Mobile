import '../../../core/constants/app_assets.dart';

enum CustomerTab {
  home('Beranda', AppIcons.navHome),
  catalog('Menu', AppIcons.navFood),
  order('Pesanan', AppIcons.navOrder),
  profile('Profil', AppIcons.navProfile);

  const CustomerTab(this.label, this.icon);

  final String label;
  final String icon;
}
