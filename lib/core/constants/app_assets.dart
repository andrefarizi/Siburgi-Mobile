/// Lokasi semua aset, supaya tidak ada string path yang tersebar di widget.
abstract final class AppIcons {
  static const _dir = 'assets/icons';

  static const navHome = '$_dir/nav_home.svg';
  static const navFood = '$_dir/nav_food.svg';
  static const navOrder = '$_dir/nav_order.svg';
  static const navProfile = '$_dir/nav_profile.svg';
  static const notification = '$_dir/notification.svg';
  static const chevronRight = '$_dir/chevron_right.svg';
  static const check = '$_dir/check.svg';
  static const star = '$_dir/star.svg';
  static const plus = '$_dir/plus.svg';
  static const minus = '$_dir/minus.svg';
  static const home = '$_dir/home_solid.svg';
  static const homeRound = '$_dir/home_round.svg';
  static const location = '$_dir/location.svg';
  static const map = '$_dir/map.svg';
  static const cook = '$_dir/cook.svg';
  static const delivery = '$_dir/delivery.svg';
  static const trash = '$_dir/trash.svg';
  static const logout = '$_dir/logout.svg';
  static const mail = '$_dir/mail.svg';
  static const phone = '$_dir/phone.svg';
  static const lock = '$_dir/lock.svg';
  static const edit = '$_dir/edit.svg';
}

abstract final class AppIllustrations {
  static const _dir = 'assets/illustrations';

  static const logoMark = '$_dir/logo_mark.svg';
  static const logoBunTop = '$_dir/logo_bun_top.svg';
  static const logoPatty = '$_dir/logo_patty.svg';
  static const logoBunBottom = '$_dir/logo_bun_bottom.svg';
  static const logoFace = '$_dir/logo_face.svg';
  static const burgerFlat = '$_dir/burger_flat.svg';
  static const drinkCup = '$_dir/drink_cup.svg';
  static const cheeseSlice = '$_dir/cheese_slice.svg';
  static const qrDummy = '$_dir/qr_dummy.svg';
}

abstract final class AppImages {
  static const _dir = 'assets/images';

  // Maskot Burgi
  static const burgiSmile = '$_dir/mascot/smile.png';
  static const burgiWave = '$_dir/mascot/wave.png';
  static const burgiHoldBurger = '$_dir/mascot/burger.png';
  static const burgiCheer = '$_dir/mascot/cheer.png';
  static const burgiDrink = '$_dir/mascot/drink.png';
  static const burgiThink = '$_dir/mascot/think.png';

  // Avatar
  static const avatarBurgi = '$_dir/avatar/burgi.png';
  static const avatarUser = '$_dir/avatar/user.png';

  // Onboarding
  static const onboardingOrder = '$_dir/onboarding/onboarding_order.png';
  static const onboardingAssistant =
      '$_dir/onboarding/onboarding_assistant.png';
  static const onboardingStore = '$_dir/onboarding/onboarding_store.png';

  // Latar
  static const bgRestaurant = '$_dir/backgrounds/bg_restaurant.jpg';
  static const bgKitchenTable = '$_dir/backgrounds/bg_kitchen_table.jpg';
  static const mapTracking = '$_dir/backgrounds/map_tracking.jpg';
  static const mapPicker = '$_dir/backgrounds/map_picker.jpg';

  // Kategori
  static const categoryAll = '$_dir/category/all.png';
  static const categorySnack = '$_dir/category/snack.png';

  // Menu
  static const chessBurger = '$_dir/menu/chess_burger.png';
  static const veganBurger = '$_dir/menu/vegan_burger.png';
  static const beefchessCombo = '$_dir/menu/beefchess_combo.png';
  static const chickenBurger = '$_dir/menu/chicken_burger.png';
  static const cocaCola = '$_dir/menu/coca_cola.png';
  static const pepsi = '$_dir/menu/pepsi.png';
  static const kentangGoreng = '$_dir/menu/kentang_goreng.png';
  static const nugget = '$_dir/menu/nugget.png';

  // Order
  static const paperBag = '$_dir/order/paper_bag.png';
  static const paperBagBurger = '$_dir/order/paper_bag_burger.png';

  // Pembayaran
  static const qris = '$_dir/payment/qris.png';
  static const gopay = '$_dir/payment/gopay.png';
  static const dana = '$_dir/payment/dana.png';
  static const bank = '$_dir/payment/bank.png';

  /// Gambar bahan racikan, contoh: `ingredient('roti_tawar')`.
  static String ingredient(String name) => '$_dir/ingredients/$name.png';

  /// Lapisan tumpukan burger racikan, contoh: `stack('patty')`.
  static String stack(String name) => '$_dir/burger_stack/$name.png';
}
