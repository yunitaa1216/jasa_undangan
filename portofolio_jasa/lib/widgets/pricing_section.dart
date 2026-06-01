import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/pricing_model.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class PricingSection extends StatelessWidget {
  const PricingSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isMobile = width < 650;
    final isTablet = width >= 650 && width < 1050;
    final isDesktop = width >= 1050;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? Responsive.horizontalPadding(context) : 0,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (isMobile || isTablet) {
            final cardWidth = isMobile ? 285.0 : 315.0;
            final cardHeight = isMobile ? 440.0 : 455.0;

            return Column(
              children: [
                SizedBox(
                  height: cardHeight + 10,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: Responsive.horizontalPadding(context),
                    ),
                    itemCount: DummyData.pricings.length,
                    separatorBuilder: (context, index) {
                      return SizedBox(width: isMobile ? 18 : 24);
                    },
                    itemBuilder: (context, index) {
                      return PriceCard(
                        item: DummyData.pricings[index],
                        width: cardWidth,
                        height: cardHeight,
                        isMobile: isMobile,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                const _SwipeHint(),
              ],
            );
          }

          return Wrap(
            spacing: 28,
            runSpacing: 28,
            alignment: WrapAlignment.center,
            children: DummyData.pricings.map((item) {
              return PriceCard(
                item: item,
                width: 320,
                height: 455,
                isMobile: false,
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class PriceCard extends StatelessWidget {
  final PricingModel item;
  final double width;
  final double height;
  final bool isMobile;

  const PriceCard({
    super.key,
    required this.item,
    required this.width,
    required this.height,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(isMobile ? 22 : 26),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.96),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: item.popular ? AppColors.pink : AppColors.softBorder,
          width: item.popular ? 1.8 : 1.1,
        ),
        boxShadow: [
          BoxShadow(
            color: item.popular
                ? AppColors.pink.withOpacity(0.14)
                : AppColors.blue.withOpacity(0.08),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          if (item.popular)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              margin: const EdgeInsets.only(bottom: 18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    AppColors.pink,
                    AppColors.purple,
                    AppColors.blue,
                  ],
                ),
                borderRadius: BorderRadius.circular(99),
              ),
              child: const Text(
                'MOST POPULAR',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
            )
          else
            const SizedBox(height: 26),

          Text(
            item.title,
            style: TextStyle(
              color: item.popular ? AppColors.pink : AppColors.dark,
              fontSize: 13,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),

          const SizedBox(height: 10),

          ShaderMask(
            shaderCallback: (bounds) {
              return const LinearGradient(
                colors: [
                  AppColors.pink,
                  AppColors.purple,
                  AppColors.blue,
                ],
              ).createShader(bounds);
            },
            child: Text(
              item.price,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: isMobile ? 27 : 30,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.8,
              ),
            ),
          ),

          const SizedBox(height: 22),

          Expanded(
            child: Column(
              children: item.features.map((feature) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 11),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: AppColors.softPink,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          color: AppColors.pink,
                          size: 15,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          feature,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.dark.withOpacity(0.68),
                            fontSize: isMobile ? 13 : 14,
                            height: 1.35,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),

          SizedBox(
            width: double.infinity,
            child: item.popular
                ? const _GradientButton(text: 'Pilih Paket')
                : const _OutlineButton(text: 'Pilih Paket'),
          ),
        ],
      ),
    );
  }
}

class _GradientButton extends StatelessWidget {
  final String text;

  const _GradientButton({
    required this.text,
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
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.pink.withOpacity(0.20),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.check_rounded, size: 18),
        label: Text(text),
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class _OutlineButton extends StatelessWidget {
  final String text;

  const _OutlineButton({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.check_rounded, size: 18),
      label: Text(text),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.pink,
        side: const BorderSide(
          color: AppColors.softBorder,
          width: 1.4,
        ),
        backgroundColor: AppColors.softPink.withOpacity(0.35),
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: 14,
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
            'Geser untuk lihat paket lainnya',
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