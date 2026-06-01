import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class NavbarWidget extends StatelessWidget {
  final String activeMenu;

  final VoidCallback onBeranda;
  final VoidCallback onKatalog;
  final VoidCallback onPortofolio;
  final VoidCallback onHarga;
  final VoidCallback onKontak;

  const NavbarWidget({
    super.key,
    required this.activeMenu,
    required this.onBeranda,
    required this.onKatalog,
    required this.onPortofolio,
    required this.onHarga,
    required this.onKontak,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isMobile = width < 700;
    final isTablet = width >= 700 && width < 1100;

    return Container(
      width: double.infinity,
      color: AppColors.background,
      child: SafeArea(
        bottom: false,
        child: Container(
          margin: EdgeInsets.symmetric(
            horizontal: isMobile ? 14 : isTablet ? 28 : 70,
            vertical: isMobile ? 10 : 14,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 14 : 28,
            vertical: isMobile ? 10 : 14,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.95),
            borderRadius: BorderRadius.circular(isMobile ? 24 : 28),
            border: Border.all(
              color: AppColors.softBorder,
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.pink.withOpacity(0.10),
                blurRadius: 26,
                offset: const Offset(0, 10),
              ),
              BoxShadow(
                color: AppColors.blue.withOpacity(0.07),
                blurRadius: 28,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: isMobile
              ? _mobileNavbar(context)
              : isTablet
                  ? _tabletNavbar()
                  : _desktopNavbar(),
        ),
      ),
    );
  }

  Widget _desktopNavbar() {
    return Row(
      children: [
        GestureDetector(
          onTap: onBeranda,
          child: _logo(false),
        ),
        const Spacer(),
        _navItem('Beranda', activeMenu == 'Beranda', onBeranda),
        _navItem('Katalog', activeMenu == 'Katalog', onKatalog),
        _navItem('Portofolio', activeMenu == 'Portofolio', onPortofolio),
        _navItem('Harga', activeMenu == 'Harga', onHarga),
        _navItem('Kontak', activeMenu == 'Kontak', onKontak),
        const SizedBox(width: 22),
        _orderButton(fullText: true),
      ],
    );
  }

  Widget _tabletNavbar() {
    return Row(
      children: [
        GestureDetector(
          onTap: onBeranda,
          child: _logo(false),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _navItem('Beranda', activeMenu == 'Beranda', onBeranda),
                _navItem('Katalog', activeMenu == 'Katalog', onKatalog),
                _navItem('Portofolio', activeMenu == 'Portofolio', onPortofolio),
                _navItem('Harga', activeMenu == 'Harga', onHarga),
                _navItem('Kontak', activeMenu == 'Kontak', onKontak),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        _orderButton(fullText: false),
      ],
    );
  }

  Widget _mobileNavbar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: onBeranda,
            child: _logo(true),
          ),
        ),
        const SizedBox(width: 8),
        _mobileOrderButton(),
        const SizedBox(width: 8),
        _mobileMenuButton(context),
      ],
    );
  }

  Widget _logo(bool isMobile) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: isMobile ? 42 : 50,
          height: isMobile ? 42 : 50,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.pink,
                AppColors.purple,
                AppColors.blue,
              ],
            ),
            borderRadius: BorderRadius.circular(isMobile ? 15 : 18),
            boxShadow: [
              BoxShadow(
                color: AppColors.pink.withOpacity(0.22),
                blurRadius: 16,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: const Icon(
            Icons.favorite_rounded,
            color: Colors.white,
            size: 22,
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'MomenKita',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.dark,
                  fontSize: isMobile ? 17 : 23,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.7,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Digital Invitation',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.dark.withOpacity(0.45),
                  fontSize: isMobile ? 10 : 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.1,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _navItem(String title, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(99),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 11,
        ),
        decoration: BoxDecoration(
          color: active ? AppColors.softPink : Colors.transparent,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(
            color: active ? AppColors.softBorder : Colors.transparent,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: active ? AppColors.pink : AppColors.dark.withOpacity(0.68),
            fontSize: 14,
            fontWeight: active ? FontWeight.w900 : FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _orderButton({required bool fullText}) {
    return Container(
      decoration: _buttonGradientDecoration(),
      child: ElevatedButton.icon(
        onPressed: onKontak,
        icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
        label: Text(fullText ? 'Pesan Sekarang' : ''),
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(
            horizontal: fullText ? 24 : 14,
            vertical: fullText ? 17 : 14,
          ),
          minimumSize: fullText ? null : const Size(46, 46),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(99),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _mobileOrderButton() {
    return InkWell(
      onTap: onKontak,
      borderRadius: BorderRadius.circular(99),
      child: Container(
        height: 42,
        width: 42,
        decoration: _buttonGradientDecoration(),
        child: const Icon(
          Icons.chat_bubble_outline_rounded,
          color: Colors.white,
          size: 19,
        ),
      ),
    );
  }

  Widget _mobileMenuButton(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: 'Menu',
      offset: const Offset(0, 50),
      color: Colors.white,
      elevation: 12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(
          color: AppColors.softBorder,
        ),
      ),
      onSelected: (value) {
        if (value == 'Beranda') onBeranda();
        if (value == 'Katalog') onKatalog();
        if (value == 'Portofolio') onPortofolio();
        if (value == 'Harga') onHarga();
        if (value == 'Kontak') onKontak();
      },
      itemBuilder: (context) => [
        _popupItem('Beranda', Icons.home_rounded),
        _popupItem('Katalog', Icons.grid_view_rounded),
        _popupItem('Portofolio', Icons.auto_awesome_rounded),
        _popupItem('Harga', Icons.sell_rounded),
        _popupItem('Kontak', Icons.chat_bubble_outline_rounded),
      ],
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: AppColors.softPink,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: AppColors.softBorder,
          ),
        ),
        child: const Icon(
          Icons.menu_rounded,
          color: AppColors.pink,
          size: 25,
        ),
      ),
    );
  }

  PopupMenuItem<String> _popupItem(String title, IconData icon) {
    final active = activeMenu == title;

    return PopupMenuItem<String>(
      value: title,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Icon(
              icon,
              color: active ? AppColors.pink : AppColors.dark.withOpacity(0.55),
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                color: active ? AppColors.pink : AppColors.dark,
                fontSize: 14,
                fontWeight: active ? FontWeight.w900 : FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration _buttonGradientDecoration() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [
          AppColors.pink,
          AppColors.purple,
          AppColors.blue,
        ],
      ),
      borderRadius: BorderRadius.circular(99),
      boxShadow: [
        BoxShadow(
          color: AppColors.pink.withOpacity(0.22),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}