import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int _selectedImageIndex = 0;
  bool _isExpanded = false;

  final List<String> _images = [
    'https://picsum.photos/seed/rajaampat1/800/500',
    'https://picsum.photos/seed/rajaampat2/800/500',
    'https://picsum.photos/seed/rajaampat3/800/500',
    'https://picsum.photos/seed/rajaampat4/800/500',
  ];

  final List<Map<String, dynamic>> _reviewers = [
    {'avatar': 'https://i.pravatar.cc/100?img=11'},
    {'avatar': 'https://i.pravatar.cc/100?img=22'},
    {'avatar': 'https://i.pravatar.cc/100?img=33'},
  ];

  final List<String> _photoVideos = [
    'https://picsum.photos/seed/rv1/200/200',
    'https://picsum.photos/seed/rv2/200/200',
  ];

  static const Color _scaffold = Color(0xFFF5F0EB);
  static const Color _card = Color(0xFFFFFFFF);
  static const Color _navy = Color(0xFF1A1A2E);
  static const Color _blue = Color(0xFF4A90D9);
  static const Color _textPrimary = Color(0xFF1A1A2E);
  static const Color _textGrey = Color(0xFF9E9E9E);
  static const Color _star = Color(0xFFFFC107);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: _scaffold,
      ),
      home: Scaffold(
        backgroundColor: _scaffold,
        body: Stack(
          children: [
            // ── Scrollable body ──
            CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.only(bottom: 100),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildHeroImage(),
                      _buildThumbnailStrip(),
                      const SizedBox(height: 16),
                      _buildInfoCard(),
                      const SizedBox(height: 12),
                      _buildAboutCard(),
                      const SizedBox(height: 12),
                      _buildTestimonialCard(),
                      const SizedBox(height: 12),
                    ]),
                  ),
                ),
              ],
            ),

            // ── App Bar ──
            Positioned(top: 0, left: 0, right: 0, child: _buildAppBar(context)),

            // ── Bottom Bar ──
            Positioned(bottom: 0, left: 0, right: 0, child: _buildBottomBar()),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F0EB), // ← sama dengan warna scaffold
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.of(context).padding.top + 12,
        20,
        12,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _circleButton(
            Icons.arrow_back_rounded,
            onTap: () => Navigator.maybePop(context),
          ),
          const Text(
            'Details',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          _circleButton(Icons.more_horiz_rounded),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: _card,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, size: 20, color: _textPrimary),
      ),
    );
  }

  Widget _buildHeroImage() {
    return Padding(
      padding: EdgeInsets.only(
        top:
            MediaQuery.of(context).padding.top +
            64, // status bar + tinggi app bar
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: SizedBox(
          key: ValueKey(_selectedImageIndex),
          height: 260,
          width: double.infinity,
          child: Image.network(_images[_selectedImageIndex], fit: BoxFit.cover),
        ),
      ),
    );
  }

  // ── THUMBNAIL STRIP ──
  Widget _buildThumbnailStrip() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: List.generate(_images.length, (index) {
          final isSelected = _selectedImageIndex == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedImageIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 10),
              width: 72,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? _blue : Colors.transparent,
                  width: 2.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  _images[index],
                  fit: BoxFit.cover,
                  color: isSelected ? null : Colors.black.withOpacity(0.15),
                  colorBlendMode: BlendMode.darken,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // ── INFO CARD ──
  Widget _buildInfoCard() {
    return _card_(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Raja Ampat Salawati Island',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // Location
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Location',
                      style: TextStyle(fontSize: 12, color: _textGrey),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: _textGrey,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Papua, Indonesia',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Rating
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Rating',
                    style: TextStyle(fontSize: 12, color: _textGrey),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Text(
                        '4.8',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _textPrimary,
                        ),
                      ),
                      const SizedBox(width: 4),
                      ...List.generate(
                        5,
                        (i) => const Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: _star,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── ABOUT CARD ──
  Widget _buildAboutCard() {
    const fullText =
        'Lorem Ipsum is simply dummy text of the printing and typesetting industry. '
        'Lorem Ipsum has been the standard dummy text ever since the 1500s, when an '
        'unknown printer took a galley of type and scrambled it to make a type specimen book.';
    const previewText =
        'Lorem Ipsum is simply dummy text of the printing and typesetting industry. '
        'Lorem Ipsum has been the...';

    return _card_(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'About Destination',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 13,
                color: _textGrey,
                height: 1.6,
                fontFamily: 'Poppins',
              ),
              children: [
                TextSpan(text: _isExpanded ? fullText : previewText),
                if (!_isExpanded)
                  WidgetSpan(
                    child: GestureDetector(
                      onTap: () => setState(() => _isExpanded = true),
                      child: const Text(
                        ' Read More',
                        style: TextStyle(
                          fontSize: 13,
                          color: _blue,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (_isExpanded) ...[
            const SizedBox(height: 6),
            GestureDetector(
              onTap: () => setState(() => _isExpanded = false),
              child: const Text(
                'Show Less',
                style: TextStyle(
                  fontSize: 13,
                  color: _blue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ── TESTIMONIAL CARD ──
  Widget _buildTestimonialCard() {
    return _card_(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Testimonial',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 14),

          // Reviewer row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(
                      'https://i.pravatar.cc/100?img=8',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Arif and Lisa',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _textPrimary,
                        ),
                      ),
                      Text(
                        '1 Week ago',
                        style: TextStyle(fontSize: 11, color: _textGrey),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: List.generate(
                  5,
                  (i) => const Icon(Icons.star_rounded, size: 16, color: _star),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          const Text(
            'The view was good, also i really love the weather. It\'s very warm and good for healing.',
            style: TextStyle(fontSize: 13, color: _textGrey, height: 1.6),
          ),
          const SizedBox(height: 16),

          // Reviews & Photo Video
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Reviews
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: '2.547 ',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: _textPrimary,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          TextSpan(
                            text: 'Reviews',
                            style: TextStyle(
                              fontSize: 14,
                              color: _textGrey,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: _reviewers.map((r) {
                        return Container(
                          margin: const EdgeInsets.only(right: 6),
                          child: CircleAvatar(
                            radius: 18,
                            backgroundImage: NetworkImage(
                              r['avatar'] as String,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 16),

              // Photo & Video
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Photo & Video',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: _textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        ..._photoVideos.map(
                          (url) => Container(
                            margin: const EdgeInsets.only(right: 6),
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: NetworkImage(url),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        // +101 badge
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: _navy,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Center(
                            child: Text(
                              '101+',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),
          const Divider(height: 1, color: Color(0xFFEEEEEE)),
          const SizedBox(height: 12),

          // Read more reviews
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Read 2.546 more review',
                style: TextStyle(
                  fontSize: 13,
                  color: _blue,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(color: _blue, shape: BoxShape.circle),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── BOTTOM BAR ──
  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      decoration: BoxDecoration(
        color: _scaffold,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Total Price
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Total Price',
                  style: TextStyle(fontSize: 12, color: _textGrey),
                ),
                const SizedBox(height: 2),
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'Rp. 900.000',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: _blue,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      TextSpan(
                        text: '/pack',
                        style: TextStyle(
                          fontSize: 12,
                          color: _textGrey,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),

          // Book Now button
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              decoration: BoxDecoration(
                color: _blue,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: _blue.withOpacity(0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Text(
                'Book Now',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── HELPER: Card wrapper ──
  Widget _card_({required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}
