import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isMobile = width < 650;
    final isTablet = width >= 650 && width < 1050;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: isMobile
            ? 44
            : isTablet
                ? 54
                : 64,
      ),
      decoration: const BoxDecoration(
        color: AppColors.dark,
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
                    _FooterCTA(isMobile: true),
                    SizedBox(height: 36),
                    _FooterInfo(isMobile: true),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    Expanded(
                      flex: 6,
                      child: _FooterCTA(isMobile: false),
                    ),
                    SizedBox(width: 50),
                    Expanded(
                      flex: 5,
                      child: _FooterInfo(isMobile: false),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _FooterCTA extends StatelessWidget {
  final bool isMobile;

  const _FooterCTA({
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
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(99),
            border: Border.all(
              color: Colors.white.withOpacity(0.12),
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                color: AppColors.pink,
                size: 16,
              ),
              SizedBox(width: 8),
              Text(
                'MomenKita Invitation',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        Text(
          'Siap membuat momen\nspesial lebih berkesan?',
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            color: Colors.white,
            fontSize: isMobile ? 30 : 42,
            fontWeight: FontWeight.w900,
            height: 1.12,
            letterSpacing: -1.2,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          'Buat undangan digital modern, elegan, dan mudah dibagikan lewat link.',
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            color: Colors.white.withOpacity(0.68),
            fontSize: isMobile ? 14 : 16,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 26),

        const _WhatsAppButton(),
      ],
    );
  }
}

class _WhatsAppButton extends StatelessWidget {
  const _WhatsAppButton();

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
        borderRadius: BorderRadius.circular(99),
        boxShadow: [
          BoxShadow(
            color: AppColors.pink.withOpacity(0.25),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: Icon(
          Icons.chat_bubble_outline_rounded,
          size: isMobile ? 18 : 20,
        ),
        label: Text(
          'Pesan via WhatsApp',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: isMobile ? 13 : 14,
          ),
        ),
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 22 : 28,
            vertical: isMobile ? 16 : 18,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(99),
          ),
        ),
      ),
    );
  }
}

class _FooterInfo extends StatelessWidget {
  final bool isMobile;

  const _FooterInfo({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 22 : 28),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: Colors.white.withOpacity(0.10),
        ),
      ),
      child: Column(
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Container(
                width: isMobile ? 48 : 54,
                height: isMobile ? 48 : 54,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.pink,
                      AppColors.purple,
                      AppColors.blue,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.favorite_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 13),
              Column(
                crossAxisAlignment: isMobile
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                children: [
                  Text(
                    'MomenKita',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 22 : 25,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.8,
                    ),
                  ),
                  Text(
                    'Digital Invitation',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.55),
                      fontSize: isMobile ? 11 : 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 26),

          const _ContactItem(
            icon: Icons.phone_rounded,
            text: '0877-3492-5736',
          ),
          const SizedBox(height: 14),
          const _ContactItem(
            icon: Icons.camera_alt_outlined,
            text: '@momenkita.invitation',
          ),
          const SizedBox(height: 14),
          const _ContactItem(
            icon: Icons.email_outlined,
            text: 'momenkitainvitation@gmail.com',
          ),

          const SizedBox(height: 26),

          Divider(
            color: Colors.white.withOpacity(0.10),
          ),

          const SizedBox(height: 16),

          Text(
            '© MomenKita Invitation. All rights reserved.',
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            style: TextStyle(
              color: Colors.white.withOpacity(0.42),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 650;

    return Row(
      mainAxisAlignment:
          isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(
            icon,
            color: AppColors.pink,
            size: 18,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            text,
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withOpacity(0.72),
              fontSize: isMobile ? 13 : 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}