import 'dart:async';
import 'dart:html' as html;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const RealEstateApp());
}

class RealEstateApp extends StatelessWidget {
  const RealEstateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shree Sai Shraddha Developers',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFEC4899), // Vibrant Brand Pink
          primary: const Color(0xFF111827), // Deep Charcoal
          secondary: const Color(0xFFEC4899), // Vibrant Brand Pink
          background: const Color(0xFFF9FAFB), // Off-white
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF9FAFB),
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.w700,
            color: Color(0xFFEC4899),
          ),
          titleLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xFFEC4899),
          ),
          titleMedium: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFFEC4899),
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            height: 1.6,
            color: Color(0xFFEC4899),
          ),
          bodyMedium: TextStyle(fontSize: 14, color: Color(0xFFEC4899)),
        ),
        appBarTheme: const AppBarTheme(
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          backgroundColor: Colors.transparent,
          iconTheme: IconThemeData(color: Color(0xFFEC4899)),
          titleTextStyle: TextStyle(
            color: Color(0xFFEC4899),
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
  Timer? _visitDialogTimer;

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

    _scheduleVisitPopup();
  }

  void _scheduleVisitPopup() {
    _visitDialogTimer?.cancel();
    _visitDialogTimer = Timer(const Duration(seconds: 45), () {
      if (!mounted) return;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        showDialog(
          context: context,
          builder: (context) => const BookVisitDialog(),
        ).then((_) {
          _scheduleVisitPopup();
        });
      });
    });
  }

  @override
  void dispose() {
    _visitDialogTimer?.cancel();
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
                              ImageMarquee(images: galleryImages),
                              SizedBox(height: isMobile ? 24 : 48),
                              AboutUsSection(key: _aboutKey),
                              SizedBox(height: isMobile ? 24 : 48),
                              Container(
                                key: _ongoingKey,
                                child: const _ProjectSection(
                                  title: 'Ongoing Project',
                                  description:
                                      'Sai Adhaar V, A boutique residential enclave of premium flats, crafted for those who value spacious interiors, high-quality finishes, and peaceful living.',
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
                                  title: 'Upcoming Project',
                                  description:
                                      'Sai Adhaar VI, Taking our commitment to comfort even higher, our newest project features enhanced modern finishes, optimized living spaces, and a perfected approach to peaceful living.',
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
                                    SizedBox(height: isMobile ? 24 : 32),
                                    const Text(
                                      'Our Journey',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFFEC4899),
                                      ),
                                    ),
                                    SizedBox(height: isMobile ? 16 : 20),
                                    ...AboutUsSection.milestones.map(
                                      (item) => Padding(
                                        padding: EdgeInsets.only(
                                          bottom: isMobile ? 14 : 18,
                                        ),
                                        child: _TimelineEntry(item: item),
                                      ),
                                    ),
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
                            backgroundColor: const Color(0xFFEC4899),
                            child: const Icon(
                              Icons.arrow_upward,
                              color: Color(0xFFF9FAFB),
                            ),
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

class ImageMarquee extends StatefulWidget {
  const ImageMarquee({super.key, required this.images});

  final List<String> images;

  @override
  State<ImageMarquee> createState() => _ImageMarqueeState();
}

class _ImageMarqueeState extends State<ImageMarquee> {
  late final ScrollController _controller;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController();
    _timer = Timer.periodic(const Duration(milliseconds: 24), (_) {
      if (!_controller.hasClients) return;

      final maxScroll = _controller.position.maxScrollExtent;
      if (_controller.offset >= maxScroll) {
        _controller.jumpTo(0);
        return;
      }

      _controller.jumpTo(_controller.offset + 1);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = [...widget.images, ...widget.images];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEC4899), width: 1),
      ),
      child: SizedBox(
        height: 210,
        child: ListView.builder(
          controller: _controller,
          scrollDirection: Axis.horizontal,
          itemCount: items.length,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          itemBuilder: (context, index) {
            final imagePath = items[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFEC4899),
                      width: 1,
                    ),
                  ),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    width: 200,
                    height: 210,
                  ),
                ),
              ),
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
          'Shree Sai Shraddha Developers was founded with a clear vision of creating premium apartments with lasting value.',
    ),
    _TimelineItem(
      year: '2017',
      title: 'Hari Residency',
      description:
          'Our first residential development set the tone for quality craftsmanship, modern planning, and trusted delivery.',
    ),
    _TimelineItem(
      year: '2021',
      title: 'Meera Enclave',
      description:
          'We expanded our footprint with a landmark project designed for families seeking comfort, elegance, and long-term growth.',
    ),
    _TimelineItem(
      year: '2021',
      title: 'Sai Adhaar',
      description:
          'First Project of our Sai Adhaar portfolio, showcasing our commitment to quality and innovation.',
    ),
    _TimelineItem(
      year: '2021',
      title: 'Sai Adhaar II',
      description:
          'Second Project of our Sai Adhaar portfolio, With modern design and premium finishes.',
    ),
    _TimelineItem(
      year: '2021',
      title: 'Sai Adhaar III',
      description:
          'Third Project of our Sai Adhaar portfolio, showcasing our design and comfort.',
    ),
    _TimelineItem(
      year: '2021',
      title: 'Sai Adhaar IV',
      description:
          'Fourth Project of our Sai Adhaar portfolio, very well improoved in every aspect.',
    ),
    _TimelineItem(
      year: '2021',
      title: 'Saiba Enclave',
      description:
          'Our first partnership project and new teretory for us, showcasing our ability to collaborate and deliver excellence in residential development.',
    ),
    _TimelineItem(
      year: '2021',
      title: 'Sai Adhaar V',
      description:
          'Fifth Project of our Sai Adhaar portfolio, continuing our legacy of quality and innovation. and kind of perfecting our approach to residential development.',
    ),
    _TimelineItem(
      year: '2021',
      title: 'Sai Adhaar VI',
      description:
          'Sixth Project of our Sai Adhaar portfolio, making us more confident in our approach to residential development, and showcasing our ability to deliver excellence in every project.',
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
                  color: const Color(0xFFEC4899),
                ),
              ),
              SizedBox(height: isMobile ? 10 : 12),
              Text(
                'With over a decade of dedicated experience in residential development, Shree Sai Shraddha Developers has built a legacy of trust, quality, and precision. We specialize in crafting premium, thoughtfully designed apartments that prioritize spaciousness, modern aesthetics, and peaceful community living.',
                style: TextStyle(
                  fontSize: isMobile ? 15 : 16,
                  color: const Color(0xFF475569),
                  height: 1.75,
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
                          color: Color(0xFFEC4899),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        item.year,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFEC4899),
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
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
                            color: Color(0xFFEC4899),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.description,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF6B7280),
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
                          color: Color(0xFFEC4899),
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
                        color: const Color(0xFFF9FAFB),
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
                              color: Color(0xFFEC4899),
                              letterSpacing: 0.4,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFEC4899),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.description,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF6B7280),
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
    // Shared Logo and Brand Name Widget
    final brandIdentity = Row(
      children: [
        Image.asset(
          'assets/images/logo.jpeg',
          width: isDesktop ? 68 : 58,
          height: isDesktop ? 68 : 58,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sai Shraddha Developers',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: isDesktop ? 18 : 15,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFFEC4899),
                ),
              ),
              Text(
                'Building Apartments and Trust together.',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: isDesktop ? 12 : 11,
                  color: const Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
      ],
    );

    // Desktop Layout: Side-by-side
    if (isDesktop) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: brandIdentity),
          Row(
            children: [
              _NavItem(label: 'About Us', onTap: () => onNavigate(aboutKey)),
              const SizedBox(width: 24),
              _NavItem(
                label: 'Ongoing Project',
                onTap: () => onNavigate(ongoingKey),
              ),
              const SizedBox(width: 24),
              _NavItem(
                label: 'Upcoming Project',
                onTap: () => onNavigate(upcomingKey),
              ),
              const SizedBox(width: 24),
              _NavItem(
                label: 'Completed Projects',
                onTap: () => onNavigate(completedKey),
              ),
              const SizedBox(width: 24),
              _NavItem(
                label: 'Contact Us',
                onTap: () => onNavigate(contactKey),
              ),
            ],
          ),
        ],
      );
    }
    // Mobile Layout: Stacked vertically
    else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          brandIdentity,
          const SizedBox(height: 16),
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
      );
    }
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
            color: const Color(0xFFEC4899),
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
                        color: Color(0xFFEC4899),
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
                        spacing: 12,
                        runSpacing: 12,
                        // We use .asMap().entries to get both the index and the image path
                        children: galleryImages.asMap().entries.map((entry) {
                          final int index = entry.key;
                          final String imagePath = entry.value;

                          return MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: GestureDetector(
                              onTap: () {
                                // Open the slideshow dialog when tapped
                                showDialog(
                                  context: context,
                                  useSafeArea:
                                      false, // Allows image to go edge-to-edge
                                  builder: (context) => ProjectImageGallery(
                                    images: galleryImages,
                                    initialIndex: index,
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: const Color(0xFFEC4899),
                                    width: 1,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                    imagePath,
                                    fit: BoxFit.cover,
                                    width: isMobile ? 92 : 110,
                                    height: isMobile ? 74 : 86,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                    const SizedBox(height: 16),
                    if (brochureAssetPath != null)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              _downloadBrochure(brochureAssetPath!),
                          icon: const Icon(Icons.download_rounded),
                          label: const Text(
                            'Download Brochure',
                            style: TextStyle(color: Color(0xFFF9FAFB)),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFEC4899),
                            foregroundColor: const Color(0xFFF9FAFB),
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
                              color: Color(0xFFEC4899),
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
                              // We use .asMap().entries to get both the index and the image path
                              children: galleryImages.asMap().entries.map((
                                entry,
                              ) {
                                final int index = entry.key;
                                final String imagePath = entry.value;

                                return MouseRegion(
                                  cursor: SystemMouseCursors.click,
                                  child: GestureDetector(
                                    onTap: () {
                                      // Open the slideshow dialog when tapped
                                      showDialog(
                                        context: context,
                                        useSafeArea:
                                            false, // Allows image to go edge-to-edge
                                        builder: (context) =>
                                            ProjectImageGallery(
                                              images: galleryImages,
                                              initialIndex: index,
                                            ),
                                      );
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        border: Border.all(
                                          color: const Color(0xFFEC4899),
                                          width: 1,
                                        ),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.asset(
                                          imagePath,
                                          fit: BoxFit.cover,
                                          width: isMobile ? 92 : 110,
                                          height: isMobile ? 74 : 86,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                          if (brochureAssetPath != null) ...[
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              onPressed: () =>
                                  _downloadBrochure(brochureAssetPath!),
                              icon: const Icon(Icons.download_rounded),
                              label: const Text(
                                'Download Brochure',
                                style: TextStyle(color: Color(0xFFF9FAFB)),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFEC4899),
                                foregroundColor: const Color(0xFFF9FAFB),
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
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFFEC4899),
                              width: 1,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Image.asset(
                              imagePath,
                              fit: BoxFit.contain,
                              width: 320,
                              height: 220,
                            ),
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
    // 1. Extract the text and buttons into a reusable variable
    final textContent = Column(
      crossAxisAlignment: isDesktop
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.stretch,
      children: [
        Text(
          'Modern Apartments and premium spaces built for life.',
          style: TextStyle(
            fontSize: isDesktop ? 42 : 30,
            fontWeight: FontWeight.w800,
            height: 1.1,
            color: const Color(0xFFEC4899),
          ),
        ),
        SizedBox(height: isDesktop ? 20 : 16),
        Text(
          'Discover award-worthy residential developments crafted for comfort, quality, and lasting value.',
          style: TextStyle(
            fontSize: isDesktop ? 18 : 16,
            color: const Color(0xFF475569),
            height: 1.7,
          ),
        ),
        SizedBox(height: isDesktop ? 28 : 20),
        if (isDesktop)
          Wrap(
            spacing: 16,
            runSpacing: 12,
            children: [
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => const BookVisitDialog(),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEC4899),
                  foregroundColor: const Color(0xFFF9FAFB),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Book a Visit',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => const BookVisitDialog(),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEC4899),
                  foregroundColor: const Color(0xFFF9FAFB),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Book a Visit',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
      ],
    );

    // 2. Extract the image into a reusable variable
    final imageContent = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFEC4899), width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: Image.asset(
          'assets/gallery/project-1.jpg',
          fit: BoxFit.cover,
          width: double.infinity,
          height: isDesktop ? 420 : 240,
        ),
      ),
    );

    // 3. Render side-by-side on desktop, or stacked on mobile
    if (isDesktop) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(flex: 5, child: textContent),
          const SizedBox(width: 32),
          Expanded(flex: 4, child: imageContent),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [textContent, const SizedBox(height: 24), imageContent],
      );
    }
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
          style: TextStyle(fontSize: 16, color: Color(0xFF6B7280)),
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
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFEC4899), width: 1),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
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
                          color: Color(0xFFEC4899),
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
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => const BookVisitDialog(),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFEC4899),
                            foregroundColor: const Color(0xFFF9FAFB),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Book a Visit',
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
                                color: Color(0xFFEC4899),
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
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => const BookVisitDialog(),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEC4899),
                          foregroundColor: const Color(0xFFF9FAFB),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 34,
                            vertical: 20,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Book a Visit',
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
        color: const Color(0xFF111827),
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
            'Shree Sai Shraddha Developers · Koradi Road · Nagpur, Maharashtra, India',
            style: TextStyle(
              color: Color(0xFFCBD5E1),
              fontSize: 14,
              height: 1.8,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Email: shreeshraddhadevelopers@gmail.com | Mobile: +91 98239 70755',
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

class ProjectImageGallery extends StatefulWidget {
  const ProjectImageGallery({
    super.key,
    required this.images,
    required this.initialIndex,
  });

  final List<String> images;
  final int initialIndex;

  @override
  State<ProjectImageGallery> createState() => _ProjectImageGalleryState();
}

class _ProjectImageGalleryState extends State<ProjectImageGallery> {
  late PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentIndex < widget.images.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      child: Scaffold(
        backgroundColor: Colors.black.withOpacity(0.95),
        body: Stack(
          children: [
            // Swipeable Image Viewer with Pinch-to-Zoom
            PageView.builder(
              controller: _pageController,
              itemCount: widget.images.length,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
              },
              itemBuilder: (context, index) {
                return InteractiveViewer(
                  minScale: 1.0,
                  maxScale: 4.0, // Allows users to pinch and zoom in
                  child: Image.asset(widget.images[index], fit: BoxFit.contain),
                );
              },
            ),

            // Top Bar: Close Button and Counter
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_currentIndex + 1} / ${widget.images.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 30,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
            ),

            // Desktop Left/Right Navigation Arrows
            if (MediaQuery.of(context).size.width > 600) ...[
              if (_currentIndex > 0)
                Positioned(
                  left: 16,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                        size: 40,
                      ),
                      onPressed: _previousPage,
                    ),
                  ),
                ),
              if (_currentIndex < widget.images.length - 1)
                Positioned(
                  right: 16,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 40,
                      ),
                      onPressed: _nextPage,
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class BookVisitDialog extends StatefulWidget {
  const BookVisitDialog({super.key});

  @override
  State<BookVisitDialog> createState() => _BookVisitDialogState();
}

// Add this state class to replace your previous _BookVisitDialogState
class _BookVisitDialogState extends State<BookVisitDialog> {
  final _formKey = GlobalKey<FormState>();

  String? _name;
  String? _email;
  String? _mobile;
  String? _preferredTime;

  bool _isSubmitting = false; // Tracks loading state

  final List<String> _timeOptions = ['Morning', 'Afternoon', 'Evening'];

  final _inputDecoration = InputDecoration(
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFEC4899), width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  );

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      setState(() {
        _isSubmitting = true;
      });

      // PASTE YOUR GOOGLE SCRIPT WEB APP URL HERE
      final String scriptUrl =
          'https://script.google.com/macros/s/AKfycbza_wCb_RTMadQLzdTNyMnnjkPQx4tEqgAfu5Gyu-SvZNsQlKXQ7Q7p879HJCbpHabJ/exec';

      try {
        // Instead of sending a JSON body, we attach the data directly to the URL
        final Uri urlWithParams = Uri.parse(scriptUrl).replace(
          queryParameters: {
            'name': _name,
            'email': _email != null && _email!.isNotEmpty
                ? _email
                : 'No email provided',
            'mobile': _mobile,
            'time': _preferredTime,
          },
        );

        final response = await http.get(urlWithParams);

        if (response.statusCode == 200 || response.statusCode == 302) {
          if (mounted) {
            Navigator.of(context).pop(); // Close dialog
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text(
                  'Thank you! Our team will contact you soon.',
                ),
                backgroundColor: const Color(0xFFEC4899),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }
        } else {
          throw Exception('Failed to submit form');
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text(
                'Something went wrong. Please try again or call us.',
              ),
              backgroundColor: Colors.redAccent,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isSubmitting = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: Colors.white,
      child: Container(
        padding: const EdgeInsets.all(32),
        constraints: const BoxConstraints(maxWidth: 420),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Book a Visit',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFEC4899),
                      ),
                    ),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: const Icon(Icons.close, color: Color(0xFF6B7280)),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Leave your details below and our team will get back to you to schedule your visit.',
                  style: TextStyle(color: Color(0xFF6B7280), height: 1.5),
                ),
                const SizedBox(height: 24),

                TextFormField(
                  decoration: _inputDecoration.copyWith(labelText: 'Full Name'),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter your name'
                      : null,
                  onSaved: (value) => _name = value,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  decoration: _inputDecoration.copyWith(
                    labelText: 'Email Address (Optional)',
                  ),
                  keyboardType: TextInputType.emailAddress,
                  onSaved: (value) => _email = value,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  decoration: _inputDecoration.copyWith(
                    labelText: 'Mobile Number',
                    prefixText: '+91 ',
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter your mobile number'
                      : null,
                  onSaved: (value) => _mobile = value,
                ),
                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  decoration: _inputDecoration.copyWith(
                    labelText: 'Preferred time to call',
                  ),
                  items: _timeOptions.map((String time) {
                    return DropdownMenuItem<String>(
                      value: time,
                      child: Text(time),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _preferredTime = newValue;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'Please select a preferred time' : null,
                ),
                const SizedBox(height: 32),

                ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFEC4899),
                    foregroundColor: const Color(0xFFF9FAFB),
                    disabledBackgroundColor: const Color(
                      0xFFEC4899,
                    ).withOpacity(0.7),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: _isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Submit Details',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
