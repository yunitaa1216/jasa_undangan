import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isSmallMobile = width < 390;
    final isMobile = width < 650;
    final isTablet = width >= 650 && width < 1050;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final availableWidth = constraints.maxWidth;

          double cardWidth;

          if (isSmallMobile) {
            cardWidth = availableWidth;
          } else if (isMobile) {
            cardWidth = (availableWidth - 14) / 2;
          } else if (isTablet) {
            cardWidth = (availableWidth - 32) / 3;
          } else {
            cardWidth = 220;
          }

          final cardHeight = cardWidth * 1.22;

          return Wrap(
            spacing: isMobile ? 14 : 24,
            runSpacing: isMobile ? 18 : 28,
            alignment: WrapAlignment.center,
            children: DummyData.categories.map((item) {
              return CategoryImageCard(
                image: item.image,
                width: cardWidth,
                height: cardHeight,
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class CategoryImageCard extends StatelessWidget {
  final String image;
  final double width;
  final double height;

  const CategoryImageCard({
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
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(isMobile ? 22 : 28),
          border: Border.all(
            color: AppColors.softBorder,
            width: 1.1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.pink.withOpacity(0.09),
              blurRadius: isMobile ? 16 : 24,
              offset: Offset(0, isMobile ? 8 : 12),
            ),
            BoxShadow(
              color: AppColors.blue.withOpacity(0.07),
              blurRadius: isMobile ? 18 : 28,
              offset: Offset(0, isMobile ? 10 : 14),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(isMobile ? 22 : 28),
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