import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isMobile = width < 650;
    final isTablet = width >= 650 && width < 1050;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(
        top: isMobile ? 46 : 70,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: isMobile
            ? 42
            : isTablet
                ? 54
                : 68,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFF9FC),
            Color(0xFFFFEAF4),
            Color(0xFFEAF4FF),
            Color(0xFFF1EAFF),
          ],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 1200,
          ),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    _AboutText(isMobile: true),
                    SizedBox(height: 32),
                    _WhyGrid(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    Expanded(
                      flex: 5,
                      child: _AboutText(isMobile: false),
                    ),
                    SizedBox(width: 46),
                    Expanded(
                      flex: 5,
                      child: _WhyGrid(),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _AboutText extends StatelessWidget {
  final bool isMobile;

  const _AboutText({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 9,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.72),
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: Colors.white),
            boxShadow: [
              BoxShadow(
                color: AppColors.pink.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.favorite_rounded,
                color: AppColors.pink,
                size: 16,
              ),
              SizedBox(width: 8),
              Text(
                'TENTANG KAMI',
                style: TextStyle(
                  color: AppColors.dark,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: isMobile ? 18 : 22),

        Text(
          'MomenKita Invitation',
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            color: AppColors.dark,
            fontSize: isMobile ? 30 : 40,
            fontWeight: FontWeight.w900,
            height: 1.1,
            letterSpacing: -1.2,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          'MomenKita Invitation hadir untuk membantu Anda merayakan setiap '
          'momen berharga dengan undangan digital yang elegan, modern, praktis, '
          'dan mudah dibagikan lewat link.',
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            color: AppColors.dark.withOpacity(0.66),
            fontSize: isMobile ? 14 : 16,
            height: 1.75,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 24),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: const [
            _MiniBadge(text: 'Premium Design'),
            _MiniBadge(text: 'Fast Order'),
            _MiniBadge(text: 'Mobile Friendly'),
          ],
        ),
      ],
    );
  }
}

class _MiniBadge extends StatelessWidget {
  final String text;

  const _MiniBadge({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.62),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.dark.withOpacity(0.68),
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _WhyGrid extends StatelessWidget {
  const _WhyGrid();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isSmallMobile = width < 390;
    final isMobile = width < 650;

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;

        double itemWidth;

        if (isSmallMobile) {
          itemWidth = availableWidth;
        } else if (isMobile) {
          itemWidth = (availableWidth - 14) / 2;
        } else {
          itemWidth = (availableWidth - 18) / 2;
        }

        return Wrap(
          spacing: isMobile ? 14 : 18,
          runSpacing: isMobile ? 14 : 18,
          alignment: WrapAlignment.center,
          children: const [
            WhyItem(
              icon: Icons.auto_awesome_rounded,
              text: 'Desain Elegan',
              description: 'Tampilan modern dan premium.',
            ),
            WhyItem(
              icon: Icons.chat_bubble_outline_rounded,
              text: 'Order via WA',
              description: 'Pemesanan mudah dan cepat.',
            ),
            WhyItem(
              icon: Icons.schedule_rounded,
              text: 'Hemat Waktu',
              description: 'Undangan siap dibagikan online.',
            ),
            WhyItem(
              icon: Icons.favorite_border_rounded,
              text: 'Revisi Puas',
              description: 'Bisa disesuaikan kebutuhan acara.',
            ),
          ].map((item) {
            return SizedBox(
              width: itemWidth,
              child: item,
            );
          }).toList(),
        );
      },
    );
  }
}

class WhyItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final String description;

  const WhyItem({
    super.key,
    required this.icon,
    required this.text,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 650;

    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.76),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white),
        boxShadow: [
          BoxShadow(
            color: AppColors.pink.withOpacity(0.08),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: AppColors.blue.withOpacity(0.06),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Container(
            width: isMobile ? 48 : 52,
            height: isMobile ? 48 : 52,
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
                  color: AppColors.pink.withOpacity(0.18),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: isMobile ? 22 : 24,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            text,
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            style: TextStyle(
              color: AppColors.dark,
              fontSize: isMobile ? 14 : 16,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            description,
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            style: TextStyle(
              color: AppColors.dark.withOpacity(0.56),
              fontSize: isMobile ? 12 : 13,
              height: 1.45,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}