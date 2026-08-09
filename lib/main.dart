import 'dart:html' as html;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const RealEstateApp());
}

class RealEstateApp extends StatelessWidget {
  const RealEstateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shri Sai Shraddha Developers',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F172A),
          primary: const Color(0xFF0F172A),
          secondary: const Color(0xFF0D9488),
          background: const Color(0xFFF8FAFC),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
          titleLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
          titleMedium: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF334155),
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            height: 1.6,
            color: Color(0xFF334155),
          ),
          bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF64748B)),
        ),
        appBarTheme: const AppBarTheme(
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          backgroundColor: Colors.transparent,
          iconTheme: IconThemeData(color: Color(0xFF0F172A)),
          titleTextStyle: TextStyle(
            color: Color(0xFF0F172A),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _ongoingKey = GlobalKey();
  final GlobalKey _upcomingKey = GlobalKey();
  final GlobalKey _completedKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  bool _showScrollToTop = false;

  static const galleryImages = [
    'assets/gallery/SaiAdhaar1.jpeg',
    'assets/gallery/SaiAdhaar2.jpeg',
    'assets/gallery/SaiAdhaar3.jpg',
    'assets/gallery/SaiAdhaar4.png',
    'assets/gallery/Bunglow1.jpeg',
    'assets/gallery/Bunglow2.jpeg',
    'assets/gallery/Bunglow3.jpeg',
    'assets/gallery/Bunglow4.jpeg',
    'assets/gallery/MeeraEnclave.jpeg',
    'assets/gallery/SaibaEnclave.jpeg',
  ];

  Future<void> _scrollToSection(GlobalKey key) async {
    final context = key.currentContext;
    if (context == null) return;

    await Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final shouldShow = _scrollController.offset > 300;
      if (shouldShow != _showScrollToTop) {
        setState(() => _showScrollToTop = shouldShow);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 920;
            final isMobile = constraints.maxWidth < 600;
            return Stack(
              children: [
                SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 16 : 32,
                          vertical: isMobile ? 16 : 24,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1320),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              HeaderBar(
                                isDesktop: isDesktop,
                                aboutKey: _aboutKey,
                                ongoingKey: _ongoingKey,
                                upcomingKey: _upcomingKey,
                                completedKey: _completedKey,
                                contactKey: _contactKey,
                                onNavigate: _scrollToSection,
                              ),
                              SizedBox(height: isMobile ? 24 : 48),
                              HeroSection(isDesktop: isDesktop),
                              SizedBox(height: isMobile ? 24 : 48),
                              AboutUsSection(key: _aboutKey),
                              SizedBox(height: isMobile ? 24 : 48),
                              Container(
                                key: _ongoingKey,
                                child: const _ProjectSection(
                                  title: 'Ongoing Projects',
                                  description:
                                      'Our ongoing developments are crafted with precision, comfort, and future-ready design.',
                                  imagePath:
                                      'assets/gallery/SaiAdhaar5BuildingImage.jpg',
                                  galleryImages: [
                                    'assets/gallery/SaiAdhaar5AddresAndDetails.png',
                                    'assets/gallery/SaiAdhaar5FloorPlan1.png',
                                    'assets/gallery/SaiAdhaar5FloorPlan2.png',
                                    'assets/gallery/SaiAdhaar5FloorPlan3.png',
                                  ],
                                  brochureAssetPath:
                                      'assets/gallery/SaiAdhhar5Brochure.pdf',
                                ),
                              ),
                              SizedBox(height: isMobile ? 24 : 48),
                              Container(
                                key: _upcomingKey,
                                child: const _ProjectSection(
                                  title: 'Upcoming Projects',
                                  description:
                                      'New landmarks are being planned to bring elegant living and enduring value to the next generation of residents.',
                                  imagePath:
                                      'assets/gallery/SaiAdhaar6BuildingImage.png',
                                  galleryImages: [
                                    'assets/gallery/SaiAdhaar6-Addressanddetailsimage.png',
                                    'assets/gallery/SaiAdhaar6FloorPlans.png',
                                    'assets/gallery/SaiAdhaar6Specification.png',
                                  ],
                                  brochureAssetPath:
                                      'assets/gallery/SaiAdhaar6Brocure.pdf',
                                ),
                              ),
                              SizedBox(height: isMobile ? 24 : 48),
                              Container(
                                key: _completedKey,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    const SectionTitle(
                                      title: 'Completed Projects',
                                    ),
                                    SizedBox(height: isMobile ? 16 : 24),
                                    GalleryGrid(images: galleryImages),
                                  ],
                                ),
                              ),
                              SizedBox(height: isMobile ? 24 : 48),
                              const ProjectIntro(),
                              SizedBox(height: isMobile ? 32 : 64),
                              Container(
                                key: _contactKey,
                                child: const FooterSection(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: isMobile ? 16 : 24,
                  bottom: isMobile ? 16 : 24,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: _showScrollToTop
                        ? FloatingActionButton(
                            key: const ValueKey('scroll-top-button'),
                            onPressed: _scrollToTop,
                            backgroundColor: const Color(0xFF0D9488),
                            child: const Icon(Icons.arrow_upward),
                          )
                        : const SizedBox.shrink(key: ValueKey('empty')),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class AboutUsSection extends StatelessWidget {
  const AboutUsSection({super.key});

  static const milestones = [
    _TimelineItem(
      year: '2014',
      title: 'Established',
      description:
          'Shri Sai Shraddha Developers was founded with a clear vision of creating premium spaces with lasting value.',
    ),
    _TimelineItem(
      year: '2017',
      title: 'First Project',
      description:
          'Our first residential development set the tone for quality craftsmanship, modern planning, and trusted delivery.',
    ),
    _TimelineItem(
      year: '2021',
      title: 'Second Project',
      description:
          'We expanded our footprint with a landmark project designed for families seeking comfort, elegance, and long-term growth.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        return Container(
          padding: EdgeInsets.all(isMobile ? 20 : 32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'About Us',
                style: TextStyle(
                  fontSize: isMobile ? 24 : 28,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0F172A),
                ),
              ),
              SizedBox(height: isMobile ? 10 : 12),
              Text(
                'We create premium real estate experiences with thoughtful planning, modern finishes, and a commitment to long-term value.',
                style: TextStyle(
                  fontSize: isMobile ? 15 : 16,
                  color: const Color(0xFF475569),
                  height: 1.75,
                ),
              ),
              SizedBox(height: isMobile ? 20 : 28),
              ...milestones.map(
                (item) => Padding(
                  padding: EdgeInsets.only(bottom: isMobile ? 14 : 18),
                  child: _TimelineEntry(item: item),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({required this.item});

  final _TimelineItem item;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        return isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: Color(0xFF0D9488),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        item.year,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0D9488),
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.description,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF64748B),
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: Color(0xFF0D9488),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Container(
                        width: 2,
                        height: 70,
                        color: const Color(0xFFCBD5E1),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.year,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0D9488),
                              letterSpacing: 0.4,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.description,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF64748B),
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
      },
    );
  }
}

class _TimelineItem {
  const _TimelineItem({
    required this.year,
    required this.title,
    required this.description,
  });

  final String year;
  final String title;
  final String description;
}

class HeaderBar extends StatelessWidget {
  const HeaderBar({
    super.key,
    required this.isDesktop,
    required this.aboutKey,
    required this.ongoingKey,
    required this.upcomingKey,
    required this.completedKey,
    required this.contactKey,
    required this.onNavigate,
  });

  final bool isDesktop;
  final GlobalKey aboutKey;
  final GlobalKey ongoingKey;
  final GlobalKey upcomingKey;
  final GlobalKey completedKey;
  final GlobalKey contactKey;
  final void Function(GlobalKey key) onNavigate;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Row(
            children: [
              Image.asset(
                'assets/images/logo.jpeg',
                width: isDesktop ? 58 : 48,
                height: isDesktop ? 58 : 48,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Shri Sai Shraddha Developers',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: isDesktop ? 18 : 15,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                    Text(
                      'Premium property development',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: isDesktop ? 12 : 11,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (isDesktop)
          Row(
            children: [
              _NavItem(
                key: const ValueKey('nav-about'),
                label: 'About Us',
                onTap: () => onNavigate(aboutKey),
              ),
              const SizedBox(width: 24),
              _NavItem(
                key: const ValueKey('nav-ongoing'),
                label: 'Ongoing Projects',
                onTap: () => onNavigate(ongoingKey),
              ),
              const SizedBox(width: 24),
              _NavItem(
                key: const ValueKey('nav-upcoming'),
                label: 'Upcoming Projects',
                onTap: () => onNavigate(upcomingKey),
              ),
              const SizedBox(width: 24),
              _NavItem(
                key: const ValueKey('nav-completed'),
                label: 'Completed Projects',
                onTap: () => onNavigate(completedKey),
              ),
              const SizedBox(width: 24),
              _NavItem(
                key: const ValueKey('nav-contact'),
                label: 'Contact Us',
                onTap: () => onNavigate(contactKey),
              ),
            ],
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _NavItem(
                    compact: true,
                    label: 'About Us',
                    onTap: () => onNavigate(aboutKey),
                  ),
                  _NavItem(
                    compact: true,
                    label: 'Ongoing',
                    onTap: () => onNavigate(ongoingKey),
                  ),
                  _NavItem(
                    compact: true,
                    label: 'Upcoming',
                    onTap: () => onNavigate(upcomingKey),
                  ),
                  _NavItem(
                    compact: true,
                    label: 'Completed',
                    onTap: () => onNavigate(completedKey),
                  ),
                  _NavItem(
                    compact: true,
                    label: 'Contact',
                    onTap: () => onNavigate(contactKey),
                  ),
                ],
              ),
            ],
          ),
      ],
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    super.key,
    required this.label,
    required this.onTap,
    this.compact = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Text(
          label,
          style: TextStyle(
            color: const Color(0xFF334155),
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
            fontSize: compact ? 12 : 14,
          ),
        ),
      ),
    );
  }
}

class _ProjectSection extends StatelessWidget {
  const _ProjectSection({
    required this.title,
    required this.description,
    required this.imagePath,
    this.galleryImages = const [],
    this.brochureAssetPath,
  });

  final String title;
  final String description;
  final String imagePath;
  final List<String> galleryImages;
  final String? brochureAssetPath;

  void _downloadBrochure(String assetPath) {
    if (!kIsWeb) {
      return;
    }

    final anchor = html.AnchorElement(href: assetPath)
      ..setAttribute('download', assetPath.split('/').last)
      ..click();
    anchor.remove();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;
          return isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 15,
                        color: Color(0xFF475569),
                        height: 1.7,
                      ),
                    ),
                    if (galleryImages.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: galleryImages
                            .map(
                              (item) => ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: Image.asset(
                                  item,
                                  fit: BoxFit.cover,
                                  width: 92,
                                  height: 74,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                    const SizedBox(height: 16),
                    if (brochureAssetPath != null)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _downloadBrochure(brochureAssetPath!),
                          icon: const Icon(Icons.download_rounded),
                          label: const Text('Download Brochure'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0D9488),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.contain,
                        width: double.infinity,
                        height: 240,
                      ),
                    ),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            description,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF475569),
                              height: 1.7,
                            ),
                          ),
                          if (galleryImages.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: galleryImages
                                  .map(
                                    (item) => ClipRRect(
                                      borderRadius: BorderRadius.circular(14),
                                      child: Image.asset(
                                        item,
                                        fit: BoxFit.cover,
                                        width: 110,
                                        height: 86,
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                          if (brochureAssetPath != null) ...[
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              onPressed: () => _downloadBrochure(brochureAssetPath!),
                              icon: const Icon(Icons.download_rounded),
                              label: const Text('Download Brochure'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0D9488),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            imagePath,
                            fit: BoxFit.contain,
                            width: 320,
                            height: 220,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
        },
      ),
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.isDesktop});

  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final isMobile = !isDesktop;

    return Flex(
      direction: isDesktop ? Axis.horizontal : Axis.vertical,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: isDesktop
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: isDesktop ? 5 : 0,
          child: Column(
            crossAxisAlignment: isDesktop
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.stretch,
            children: [
              Text(
                'Modern homes and premium spaces built for life.',
                style: TextStyle(
                  fontSize: isDesktop ? 42 : 30,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                  color: const Color(0xFF0F172A),
                ),
              ),
              SizedBox(height: isMobile ? 16 : 20),
              Text(
                'Discover award-worthy residential and commercial developments crafted for comfort, quality, and lasting value.',
                style: TextStyle(
                  fontSize: isDesktop ? 18 : 16,
                  color: const Color(0xFF475569),
                  height: 1.7,
                ),
              ),
              SizedBox(height: isMobile ? 20 : 28),
              if (isDesktop)
                Wrap(
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D9488),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 18,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'View Projects',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF0D9488)),
                        foregroundColor: const Color(0xFF0F172A),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 18,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Contact Us',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0D9488),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'View Projects',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFF0D9488)),
                          foregroundColor: const Color(0xFF0F172A),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Contact Us',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
        SizedBox(width: isDesktop ? 32 : 0, height: isDesktop ? 0 : 24),
        Expanded(
          flex: 4,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Image.asset(
              'assets/gallery/project-1.jpg',
              fit: BoxFit.cover,
              width: double.infinity,
              height: isDesktop ? 420 : 240,
            ),
          ),
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        const Text(
          'Handpicked completed projects showcasing modern architecture, elegant interiors, and community-led design.',
          style: TextStyle(fontSize: 16, color: Color(0xFF64748B)),
        ),
      ],
    );
  }
}

class GalleryGrid extends StatelessWidget {
  const GalleryGrid({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth >= 1100
            ? 3
            : constraints.maxWidth >= 720
            ? 2
            : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: images.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1.2,
          ),
          itemBuilder: (context, index) {
            return GalleryCard(imagePath: images[index]);
          },
        );
      },
    );
  }
}

class GalleryCard extends StatefulWidget {
  const GalleryCard({super.key, required this.imagePath});

  final String imagePath;

  @override
  State<GalleryCard> createState() => _GalleryCardState();
}

class _GalleryCardState extends State<GalleryCard> {
  bool _hovered = false;

  String _projectNameFor(String imagePath) {
    final fileName = imagePath.split('/').last.split('.').first;

    switch (fileName) {
      case 'SaiAdhaar1':
        return 'Sai Adhaar 1';
      case 'SaiAdhaar2':
        return 'Sai Adhaar 2';
      case 'SaiAdhaar3':
        return 'Sai Adhaar 3';
      case 'SaiAdhaar4':
        return 'Sai Adhaar 4';
      case 'Bunglow1':
        return 'Bungalow 1';
      case 'Bunglow2':
        return 'Bungalow 2';
      case 'Bunglow3':
        return 'Bungalow 3';
      case 'Bunglow4':
        return 'Bungalow 4';
      case 'MeeraEnclave':
        return 'Meera Enclave';
      case 'SaibaEnclave':
        return 'Saiba Enclave';
      default:
        return fileName.replaceAllMapped(
          RegExp(r'([a-z0-9])([A-Z])'),
          (match) => '${match.group(1)} ${match.group(2)}',
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        margin: EdgeInsets.all(_hovered ? 4 : 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_hovered ? 0.12 : 0.08),
              blurRadius: _hovered ? 28 : 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(widget.imagePath, fit: BoxFit.contain),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.18),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isCompact = constraints.maxWidth < 280;
                    return isCompact
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _projectNameFor(widget.imagePath),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.18),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: const Text(
                                  'View',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _projectNameFor(widget.imagePath),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.18),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: const Text(
                                  'View',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectIntro extends StatelessWidget {
  const ProjectIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 32,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 600;
            return isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'From concept to completion, every property reflects meticulous planning and modern design.',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Our team delivers spaces that feel welcoming, functional, and beautifully finished for families, professionals, and communities.',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF475569),
                          height: 1.75,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0D9488),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Schedule a Consultation',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'From concept to completion, every property reflects meticulous planning and modern design.',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Our team delivers spaces that feel welcoming, functional, and beautifully finished for families, professionals, and communities.',
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF475569),
                                height: 1.75,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0D9488),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 34,
                            vertical: 20,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Schedule a Consultation',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  );
          },
        ),
      ),
    );
  }
}

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Contact',
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 14),
          Text(
            'Shri Sai Shraddha Developers · Koradi Road · Nagpur, Maharashtra, India',
            style: TextStyle(
              color: Color(0xFFCBD5E1),
              fontSize: 14,
              height: 1.8,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Email: hello@shrisaishraddhadevelopers.com | Phone: (555) 123-4567',
            style: TextStyle(
              color: Color(0xFFCBD5E1),
              fontSize: 14,
              height: 1.8,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Designed for modern living and future-ready investment.',
            style: TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 14,
              height: 1.8,
            ),
          ),
        ],
      ),
    );
  }
}
