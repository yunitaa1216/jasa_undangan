import 'package:flutter/material.dart';
import '../widgets/navbar_widget.dart';
import '../widgets/hero_section.dart';
import '../widgets/section_title.dart';
import '../widgets/category_section.dart';
import '../widgets/portfolio_section.dart';
import '../widgets/pricing_section.dart';
import '../widgets/about_section.dart';
import '../widgets/footer_section.dart';
import '../utils/app_colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController scrollController = ScrollController();

  final GlobalKey berandaKey = GlobalKey();
  final GlobalKey katalogKey = GlobalKey();
  final GlobalKey portofolioKey = GlobalKey();
  final GlobalKey hargaKey = GlobalKey();
  final GlobalKey kontakKey = GlobalKey();

  String activeMenu = 'Beranda';

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      updateActiveMenuOnScroll();
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void scrollToSection(GlobalKey key, String menuName) {
    setState(() {
      activeMenu = menuName;
    });

    final context = key.currentContext;

    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
        alignment: 0.02,
      );
    }
  }

  void updateActiveMenuOnScroll() {
    final positions = {
      'Beranda': getSectionPosition(berandaKey),
      'Katalog': getSectionPosition(katalogKey),
      'Portofolio': getSectionPosition(portofolioKey),
      'Harga': getSectionPosition(hargaKey),
      'Kontak': getSectionPosition(kontakKey),
    };

    String currentMenu = activeMenu;
    double closestDistance = double.infinity;

    positions.forEach((menu, position) {
      if (position != null) {
        final distance = position.abs();

        if (distance < closestDistance) {
          closestDistance = distance;
          currentMenu = menu;
        }
      }
    });

    if (currentMenu != activeMenu) {
      setState(() {
        activeMenu = currentMenu;
      });
    }
  }

  double? getSectionPosition(GlobalKey key) {
    final context = key.currentContext;

    if (context == null) return null;

    final box = context.findRenderObject() as RenderBox?;
    if (box == null) return null;

    final position = box.localToGlobal(Offset.zero).dy;

    return position - 120;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          final bool isMobile = width < 650;
          final bool isTablet = width >= 650 && width < 1050;
          final bool isDesktop = width >= 1050;

          return Column(
            children: [
              NavbarWidget(
                activeMenu: activeMenu,
                onBeranda: () => scrollToSection(berandaKey, 'Beranda'),
                onKatalog: () => scrollToSection(katalogKey, 'Katalog'),
                onPortofolio: () =>
                    scrollToSection(portofolioKey, 'Portofolio'),
                onHarga: () => scrollToSection(hargaKey, 'Harga'),
                onKontak: () => scrollToSection(kontakKey, 'Kontak'),
              ),

              Expanded(
                child: Scrollbar(
                  controller: scrollController,
                  thumbVisibility: isDesktop,
                  child: SingleChildScrollView(
                    controller: scrollController,
                    physics: const BouncingScrollPhysics(),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: 1600,
                        ),
                        child: Column(
                          children: [
                            Container(
                              key: berandaKey,
                              child: const HeroSection(),
                            ),

                            _sectionWrapper(
                              keyValue: katalogKey,
                              child: const SectionTitle(
                                title: 'KATALOG UNDANGAN',
                              ),
                            ),

                            const CategorySection(),

                            _sectionSpacing(
                              isMobile: isMobile,
                              isTablet: isTablet,
                            ),

                            _sectionWrapper(
                              keyValue: portofolioKey,
                              child: const SectionTitle(
                                title: 'PORTOFOLIO TERBARU',
                              ),
                            ),

                            const PortfolioSection(),

                            _sectionSpacing(
                              isMobile: isMobile,
                              isTablet: isTablet,
                            ),

                            _sectionWrapper(
                              keyValue: hargaKey,
                              child: const SectionTitle(
                                title: 'PAKET HARGA',
                              ),
                            ),

                            const PricingSection(),

                            _sectionSpacing(
                              isMobile: isMobile,
                              isTablet: isTablet,
                            ),

                            const AboutSection(),

                            Container(
                              key: kontakKey,
                              child: const FooterSection(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _sectionWrapper({
    required GlobalKey keyValue,
    required Widget child,
  }) {
    return Container(
      key: keyValue,
      width: double.infinity,
      child: child,
    );
  }

  Widget _sectionSpacing({
    required bool isMobile,
    required bool isTablet,
  }) {
    return SizedBox(
      height: isMobile
          ? 34
          : isTablet
              ? 44
              : 56,
    );
  }
}