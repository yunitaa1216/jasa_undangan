import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isMobile = width < 650;
    final isTablet = width >= 650 && width < 1050;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        Responsive.horizontalPadding(context),
        isMobile
            ? 34
            : isTablet
                ? 50
                : 72,
        Responsive.horizontalPadding(context),
        isMobile
            ? 48
            : isTablet
                ? 66
                : 88,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFF9FC),
            Color(0xFFFFEEF6),
            Color(0xFFF3F0FF),
            Color(0xFFEAF4FF),
          ],
        ),
      ),
      child: isMobile
          ? const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroContent(),
                SizedBox(height: 34),
                PhonePreview(),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: const [
                Expanded(
                  flex: 6,
                  child: _HeroContent(),
                ),
                SizedBox(width: 46),
                Expanded(
                  flex: 5,
                  child: PhonePreview(),
                ),
              ],
            ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isMobile = width < 650;
    final isSmallMobile = width < 390;
    final isTablet = width >= 650 && width < 1050;

    final titleSize = isSmallMobile
        ? 34.0
        : isMobile
            ? 39.0
            : isTablet
                ? 52.0
                : 68.0;

    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        const _Badge(),

        SizedBox(height: isMobile ? 22 : 26),

        Text(
          'Undangan Digital\nModern & Elegan',
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            color: AppColors.dark,
            fontSize: titleSize,
            fontWeight: FontWeight.w900,
            height: 1.03,
            letterSpacing: isMobile ? -1.3 : -2.2,
          ),
        ),

        SizedBox(height: isMobile ? 18 : 20),

        Container(
          constraints: const BoxConstraints(maxWidth: 610),
          child: Text(
            'Buat undangan digital yang cantik, praktis, dan siap dibagikan lewat link. '
            'Cocok untuk wedding, lamaran, ulang tahun, aqiqah, dan acara spesial lainnya.',
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            style: TextStyle(
              color: AppColors.dark.withOpacity(0.62),
              fontSize: isMobile ? 14 : 17,
              height: 1.7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        SizedBox(height: isMobile ? 26 : 32),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: const [
            _GradientButton(
              text: 'Lihat Portofolio',
              icon: Icons.auto_awesome_rounded,
            ),
            _OutlineButton(
              text: 'Order WhatsApp',
              icon: Icons.chat_bubble_outline_rounded,
            ),
          ],
        ),

        SizedBox(height: isMobile ? 26 : 34),

        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: const [
            _FeatureChip(
              icon: Icons.favorite_border_rounded,
              text: 'Custom Nama',
            ),
            _FeatureChip(
              icon: Icons.music_note_rounded,
              text: 'Musik',
            ),
            _FeatureChip(
              icon: Icons.location_on_outlined,
              text: 'Maps',
            ),
            _FeatureChip(
              icon: Icons.photo_library_outlined,
              text: 'Galeri',
            ),
            _FeatureChip(
              icon: Icons.check_circle_outline_rounded,
              text: 'RSVP',
            ),
          ],
        ),

        SizedBox(height: isMobile ? 26 : 34),

        Wrap(
  spacing: 8,
  runSpacing: 10,
  alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
  children: const [
    _StatCard(number: '50+', label: 'Template'),
    _StatCard(number: '1 Hari', label: 'Pengerjaan'),
    _StatCard(number: '100%', label: 'Mobile\nFriendly'),
  ],
),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge();

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 650;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 14 : 16,
        vertical: isMobile ? 9 : 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.72),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white),
        boxShadow: [
          BoxShadow(
            color: AppColors.pink.withOpacity(0.08),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.auto_awesome_rounded,
            color: AppColors.pink,
            size: 17,
          ),
          const SizedBox(width: 8),
          Text(
            'MomenKita Digital Invitation',
            style: TextStyle(
              color: AppColors.dark,
              fontSize: isMobile ? 11 : 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _GradientButton extends StatelessWidget {
  final String text;
  final IconData icon;

  const _GradientButton({
    required this.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 650;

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
        onPressed: () {},
        icon: Icon(icon, size: isMobile ? 17 : 18),
        label: Text(text),
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 18 : 22,
            vertical: isMobile ? 15 : 18,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: isMobile ? 13 : 14,
          ),
        ),
      ),
    );
  }
}

class _OutlineButton extends StatelessWidget {
  final String text;
  final IconData icon;

  const _OutlineButton({
    required this.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 650;

    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: isMobile ? 17 : 18),
      label: Text(text),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.dark,
        side: const BorderSide(
          color: AppColors.softBorder,
          width: 1.4,
        ),
        backgroundColor: Colors.white.withOpacity(0.58),
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 18 : 22,
          vertical: isMobile ? 15 : 18,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        textStyle: TextStyle(
          fontWeight: FontWeight.w800,
          fontSize: isMobile ? 13 : 14,
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _FeatureChip({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 650;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 15,
        vertical: isMobile ? 9 : 11,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.62),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.pink, size: isMobile ? 15 : 17),
          const SizedBox(width: 7),
          Text(
            text,
            style: TextStyle(
              color: AppColors.dark.withOpacity(0.70),
              fontSize: isMobile ? 12 : 13,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String number;
  final String label;

  const _StatCard({
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isSmallMobile = width < 390;
    final isMobile = width < 650;

    return Container(
      width: isSmallMobile
          ? 104
          : isMobile
              ? 112
              : 155,
      height: isMobile ? 82 : 110,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 8 : 18,
        vertical: isMobile ? 10 : 18,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.72),
        borderRadius: BorderRadius.circular(isMobile ? 18 : 24),
        border: Border.all(color: Colors.white),
        boxShadow: [
          BoxShadow(
            color: AppColors.blue.withOpacity(0.10),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              number,
              maxLines: 1,
              softWrap: false,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.pink,
                fontSize: isMobile ? 20 : 27,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.3,
                height: 1.0,
              ),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.visible,
            style: TextStyle(
              color: AppColors.dark.withOpacity(0.58),
              fontSize: isMobile ? 10 : 12,
              height: 1.15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class PhonePreview extends StatelessWidget {
  const PhonePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = MediaQuery.of(context).size.width;

          final isSmallMobile = screenWidth < 390;
          final isMobile = screenWidth < 650;
          final isTablet = screenWidth >= 650 && screenWidth < 1050;

          final maxWidth = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : screenWidth;

          final phoneWidth = isSmallMobile
              ? maxWidth * 0.56
              : isMobile
                  ? maxWidth * 0.60
                  : isTablet
                      ? 300.0
                      : 330.0;

          final phoneHeight = phoneWidth * 1.68;

          return SizedBox(
            width: isMobile ? maxWidth : phoneWidth + 140,
            height: isMobile ? phoneHeight + 40 : phoneHeight + 72,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: isMobile ? 12 : 0,
                  right: isMobile ? maxWidth * 0.15 : 18,
                  child: _softBubble(
                    size: isMobile ? 78 : 118,
                    colors: const [
                      AppColors.pink,
                      AppColors.purple,
                    ],
                  ),
                ),

                Positioned(
                  bottom: isMobile ? 18 : 8,
                  left: isMobile ? maxWidth * 0.12 : 18,
                  child: _softBubble(
                    size: isMobile ? 92 : 138,
                    colors: const [
                      AppColors.blue,
                      AppColors.purple,
                    ],
                  ),
                ),

                Transform.rotate(
                  angle: isMobile ? -0.01 : -0.018,
                  child: Container(
                    width: phoneWidth,
                    height: phoneHeight,
                    padding: EdgeInsets.all(isMobile ? 8 : 11),
                    decoration: BoxDecoration(
                      color: AppColors.dark,
                      borderRadius: BorderRadius.circular(isMobile ? 36 : 46),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.purple.withOpacity(0.18),
                          blurRadius: 38,
                          offset: const Offset(0, 20),
                        ),
                        BoxShadow(
                          color: AppColors.pink.withOpacity(0.10),
                          blurRadius: 30,
                          offset: const Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      padding: EdgeInsets.fromLTRB(
                        isMobile ? 10 : 18,
                        isMobile ? 12 : 18,
                        isMobile ? 10 : 18,
                        isMobile ? 10 : 16,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          isMobile ? 28 : 36,
                        ),
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFFFFF9FC),
                            Color(0xFFFFEAF4),
                            Color(0xFFEAF4FF),
                          ],
                        ),
                      ),

                      // INI YANG MENCEGAH OVERFLOW
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.topCenter,
                        child: SizedBox(
                          width: phoneWidth - (isMobile ? 36 : 58),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: isMobile ? 46 : 64,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: AppColors.dark.withOpacity(0.13),
                                  borderRadius: BorderRadius.circular(99),
                                ),
                              ),

                              SizedBox(height: isMobile ? 13 : 24),

                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isMobile ? 10 : 16,
                                  vertical: isMobile ? 6 : 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.82),
                                  borderRadius: BorderRadius.circular(99),
                                  border: Border.all(color: Colors.white),
                                ),
                                child: Text(
                                  'SAVE THE DATE',
                                  style: TextStyle(
                                    color: AppColors.pink,
                                    fontSize: isMobile ? 8 : 10,
                                    letterSpacing: 1.4,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),

                              SizedBox(height: isMobile ? 13 : 24),

                              Text(
                                'The Wedding Of',
                                style: TextStyle(
                                  color: AppColors.dark.withOpacity(0.48),
                                  fontSize: isMobile ? 11 : 14,
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                              SizedBox(height: isMobile ? 8 : 12),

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
                                  'Aurel\n& Rangga',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: isSmallMobile
                                        ? 24
                                        : isMobile
                                            ? 28
                                            : 41,
                                    fontWeight: FontWeight.w900,
                                    height: 1.02,
                                    letterSpacing: -1,
                                  ),
                                ),
                              ),

                              SizedBox(height: isMobile ? 10 : 16),

                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isMobile ? 12 : 17,
                                  vertical: isMobile ? 7 : 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.84),
                                  borderRadius: BorderRadius.circular(99),
                                  border: Border.all(color: Colors.white),
                                ),
                                child: Text(
                                  '20 JULI 2026',
                                  style: TextStyle(
                                    color: AppColors.dark,
                                    fontSize: isMobile ? 9.8 : 12,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),

                              SizedBox(height: isMobile ? 12 : 18),

                              const _PreviewItem(
                                icon: Icons.location_on_outlined,
                                text: 'Maps Lokasi Acara',
                              ),

                              SizedBox(height: isMobile ? 7 : 10),

                              const _PreviewItem(
                                icon: Icons.photo_library_outlined,
                                text: 'Galeri Foto Couple',
                              ),

                              if (!isMobile) ...[
                                const SizedBox(height: 10),
                                const _PreviewItem(
                                  icon: Icons.check_circle_outline_rounded,
                                  text: 'RSVP Tamu Undangan',
                                ),
                              ],

                              SizedBox(height: isMobile ? 12 : 18),

                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  vertical: isMobile ? 10 : 14,
                                ),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      AppColors.pink,
                                      AppColors.purple,
                                      AppColors.blue,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(22),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.pink.withOpacity(0.20),
                                      blurRadius: 18,
                                      offset: const Offset(0, 9),
                                    ),
                                  ],
                                ),
                                child: Text(
                                  'Open Invitation ✨',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: isMobile ? 11.5 : 14,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static Widget _softBubble({
    required double size,
    required List<Color> colors,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(colors: colors),
        boxShadow: [
          BoxShadow(
            color: colors.first.withOpacity(0.18),
            blurRadius: 36,
            offset: const Offset(0, 18),
          ),
        ],
      ),
    );
  }
}

class _FloatingMiniCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FloatingMiniCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.82),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white),
        boxShadow: [
          BoxShadow(
            color: AppColors.pink.withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: AppColors.blue.withOpacity(0.08),
            blurRadius: 26,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  AppColors.pink,
                  AppColors.purple,
                  AppColors.blue,
                ],
              ),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: Colors.white, size: 17),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.dark,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  subtitle,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.dark.withOpacity(0.50),
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _PreviewItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 650;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 9 : 12,
        vertical: isMobile ? 7 : 9,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.64),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.pink,
            size: isMobile ? 14 : 17,
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.dark.withOpacity(0.68),
                fontSize: isMobile ? 10 : 11.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}