import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class PortfolioSection extends StatelessWidget {
  const PortfolioSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isMobile = width < 650;
    final isTablet = width >= 650 && width < 1050;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 0 : Responsive.horizontalPadding(context),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final availableWidth = constraints.maxWidth;

          if (isMobile) {
            return Column(
              children: [
                SizedBox(
                  height: 335,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: Responsive.horizontalPadding(context),
                    ),
                    itemCount: DummyData.portfolios.length,
                    separatorBuilder: (context, index) {
                      return const SizedBox(width: 18);
                    },
                    itemBuilder: (context, index) {
                      final item = DummyData.portfolios[index];

                      return PortfolioImageCard(
                        image: item.image,
                        width: 205,
                        height: 310,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 26),

                const _SwipeHint(),

                const SizedBox(height: 28),

                const _SeeAllButton(isMobile: true),
              ],
            );
          }

          double cardWidth;

          if (isTablet) {
            cardWidth = (availableWidth - 40) / 3;
          } else {
            cardWidth = 205;
          }

          final cardHeight = cardWidth * 1.46;

          return Column(
            children: [
              Wrap(
                spacing: 24,
                runSpacing: 28,
                alignment: WrapAlignment.center,
                children: DummyData.portfolios.map((item) {
                  return PortfolioImageCard(
                    image: item.image,
                    width: cardWidth,
                    height: cardHeight,
                  );
                }).toList(),
              ),

              const SizedBox(height: 34),

              const _SeeAllButton(isMobile: false),
            ],
          );
        },
      ),
    );
  }
}

class PortfolioImageCard extends StatelessWidget {
  final String image;
  final double width;
  final double height;

  const PortfolioImageCard({
    super.key,
    required this.image,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 650;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        width: width,
        height: height,
        padding: EdgeInsets.all(isMobile ? 8 : 9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(isMobile ? 24 : 26),
          border: Border.all(
            color: AppColors.softBorder,
            width: 1.1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.pink.withOpacity(0.10),
              blurRadius: isMobile ? 18 : 24,
              offset: Offset(0, isMobile ? 8 : 12),
            ),
            BoxShadow(
              color: AppColors.blue.withOpacity(0.07),
              blurRadius: isMobile ? 20 : 28,
              offset: Offset(0, isMobile ? 10 : 14),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(isMobile ? 18 : 20),
          child: Image.asset(
            image,
            width: width,
            height: height,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: AppColors.softPink,
                alignment: Alignment.center,
                padding: const EdgeInsets.all(14),
                child: const Text(
                  'Gambar tidak ditemukan',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.dark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SwipeHint extends StatelessWidget {
  const _SwipeHint();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.75),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(
          color: AppColors.softBorder,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.swipe_rounded,
            size: 16,
            color: AppColors.pink,
          ),
          const SizedBox(width: 7),
          Text(
            'Geser untuk lihat desain lainnya',
            style: TextStyle(
              color: AppColors.dark.withOpacity(0.62),
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SeeAllButton extends StatelessWidget {
  final bool isMobile;

  const _SeeAllButton({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.pink,
            AppColors.purple,
            AppColors.blue,
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.pink.withOpacity(0.22),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 24 : 34,
            vertical: isMobile ? 15 : 18,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: () {},
        icon: Icon(
          Icons.auto_awesome_rounded,
          size: isMobile ? 17 : 18,
        ),
        label: Text(
          isMobile ? 'Semua Portofolio' : 'Lihat Semua Portofolio',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: isMobile ? 13 : 14,
          ),
        ),
      ),
    );
  }
}