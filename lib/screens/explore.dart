import 'package:flutter/material.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const Color _primary = Color(0xFF13A4EC);
  static const Color _bgLight = Color(0xFFF6F7F8);
  static const Color _bgDark = Color(0xFF101C22);
  static const Color _contentLight = Color(0xFF101C22);
  static const Color _contentDark = Color(0xFFF6F7F8);
  static const Color _subtleLight = Color(0xFF6B7280);
  static const Color _subtleDark = Color(0xFF9CA3AF);

  final List<String> _categories = const [
    'Turlar',
    'Yemekler',
    'Gezilecek Yerler',
    'Etkinlikler',
    'Konaklama',
  ];
  int _selectedCategory = 0;
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bg = isDark ? _bgDark : _bgLight;
    final Color content = isDark ? _contentDark : _contentLight;
    final Color subtle = isDark ? _subtleDark : _subtleLight;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const SizedBox(width: 40),
                  Expanded(
                    child: Text(
                      'GoCelebi',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: content,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.settings_outlined,
                      color: content,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: _SearchField(
                        hint: 'Nereye gitmek istersin?',
                        fillColor: isDark
                            ? _bgDark.withAlpha((0.05 * 255).round())
                            : _bgLight.withAlpha((0.05 * 255).round()),
                        textColor: content,
                        hintColor: subtle,
                      ),
                    ),
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final bool selected = index == _selectedCategory;
                          final Color bg = selected
                              ? _primary.withAlpha((0.10 * 255).round())
                              : (isDark
                                  ? _bgLight.withAlpha((0.05 * 255).round())
                                  : _bgDark.withAlpha((0.05 * 255).round()));
                          final Color fg = selected ? _primary : content;
                          final FontWeight fw =
                              selected ? FontWeight.w600 : FontWeight.w500;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedCategory = index),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: bg,
                                borderRadius: BorderRadius.circular(9999),
                              ),
                              child: Center(
                                child: Text(
                                  _categories[index],
                                  style: TextStyle(
                                    color: fg,
                                    fontWeight: fw,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: Text(
                        'Yakındaki Turlar',
                        style: TextStyle(
                          color: content,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 240 + 48,
                      child: ListView.separated(
                        padding: const EdgeInsets.only(left: 16, right: 16),
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        separatorBuilder: (_, __) => const SizedBox(width: 16),
                        itemBuilder: (context, index) {
                          final data = _tourData[index];
                          return SizedBox(
                            width: 240,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: AspectRatio(
                                    aspectRatio: 3 / 4,
                                    child: Image.network(
                                      data.image,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  data.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: content,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  data.subtitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: subtle,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: Text(
                        'Popüler Rehberler',
                        style: TextStyle(
                          color: content,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 112 + 48,
                      child: ListView.separated(
                        padding: const EdgeInsets.only(left: 16, right: 16),
                        scrollDirection: Axis.horizontal,
                        itemCount: _guides.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 24),
                        itemBuilder: (context, index) {
                          final g = _guides[index];
                          return SizedBox(
                            width: 112,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ClipOval(
                                  child: Image.network(
                                    g.image,
                                    width: 112,
                                    height: 112,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  g.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: content,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  g.role,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: subtle,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            _BottomNav(
              selected: _selectedTab,
              onTap: (i) => setState(() => _selectedTab = i),
              isDark: isDark,
            ),
          ],
        ),
      ),
    );
  }

  static final List<_TourItem> _tourData = [
    const _TourItem(
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCIo_yZlVb0nc0icuuXCsjRP42lDidUCJqzdkXQlcj7TqnDjpbBnGHXic-tQ2tntn2Mfdgfwf_2Hm6Y7QZq1LsfKkZz5B1cIeDCBuSDJbYgZK5IJy3Ku19m5eg3YQM0s4abWhpmtf7ewIBOX0r_HMeK7QwG2JdYkZIqQTj3k98c1BJc5IK_Yc5CLw_tsB9GVQR7xli6gAV7A_TszV2TJ6AZYz7JIyn3ppJj9w4GWFWap6DFIoeViS5gja3desSQrId1kpkT5xPpaGmU',
      title: "İstanbul'un Tarihi Sokakları",
      subtitle: 'Yerel rehberlerle unutulmaz bir deneyim',
    ),
    const _TourItem(
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBWoCBmrkO5UWuT_QZT3i8aPphN-N-3PXTCODoC-62dyZHjaXZEJmu0RmEytE6P7_xmywLDQfEmsVgWA8yQUFAOZu5gA7adnXw4ls5s8I4ffuHqNxULw1wKyZoNoho5DXOZC2tM8LCEOiVNDP1WVsHcVH5lPI0eW3-FAXmdFHsMsNltF9HGrZBzHh8wogwdlP5gW-4JclAv_x5vEsuDEosNmBncv8EhzKN2oFHXGBZ7ZKGynZGq40iV36Xct_vWDTXmWwYr_BvyP9d4',
      title: "Kapadokya'nın Gizemli Vadileri",
      subtitle: 'Balonlarla gökyüzüne yüksel',
    ),
    const _TourItem(
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDOv32ZhO_tSkhphKMlUWt2T8_tKIoHF6PH3sg4aMnIFrGuTFRy0PSlc1kptSbd-DAMDPcDrJZ0zrG4vOVbBO6sxvS8nK0nZ7FBTJ-xAWC729oesw2aUnsGmtfJ_0pvjh7bCk-HclG0En8enktQXbvRPtbIBOqbVW1EZXlI05APB0-s2LYCurCOZPR4MP7nVPqhrwRlDUP3OBuikitJpDkNOr9x0m1X43J5kqVvOLDBueWdQzD1kmS__6yBVoYMD1xJRChZDXln5SFJ',
      title: "Antalya'nın Saklı Cennetleri",
      subtitle: 'Doğanın kalbinde huzur dolu anlar',
    ),
  ];

  static final List<_GuideItem> _guides = [
    const _GuideItem(
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCxMbDo86MBNlvj2H7I5K7I6qrF6sFUcoVaFSQqbAtn6DbErvuRFPwtmoI4glUEYj-Enq2P6WqxJE-ZJ8kJcqrL2nCApOkHj104HnZgzyukIq2QAp5XGWbAc4AH8nqA_qEDnKG0CQscRl3189dD1un1CLiAUg8ajJ8NaoM-8JAPUop41xfOMoPagOlSAhzh-mxDIrM8mfTI9GdF_P-_TVwaI99g11VZbifD2I7fr2SmKpeVuMi2n9saPl1BypBQPLVJbKXoPfYyr6hL',
      name: 'Elif',
      role: 'Tarih Uzmanı',
    ),
    const _GuideItem(
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBRrWbnKgMkDvAfDt5aZGcgjH27ByBzipEmRdlLopC6UXL8vXiZolXRhztEoNISaalW1O9jgq6kZRQrT5bmn_3LAsYWzSJx2ST3YQuPo-GyxI8jvfWEYLv5tmn8n10ZuhgSla7RG8NussnxN3yr1tCiomveDkuhZhbs1OLi-eqfhuAAiZI6oRkPjtMD4BkODkX5l_iwbA7lQPZyALl84X4aKVVzl02qVpq0XUaI_TeXke59rjudOwnieWWDxfZlG1zOz-Pn_PWk2fdE',
      name: 'Mehmet',
      role: 'Doğa Rehberi',
    ),
    const _GuideItem(
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuD0XmlLUv5VngXYD4C7xgKQDQQ62iFTu9OGOwnbisnVU_55PaqfxbVb1D59U0C3TXK1XgoMJoorpxUT2tnDZK_yhSY_U3yeOL8gKhAShSHCyTbh0FYCwm2ICJehK4lyOZ4SSb-1Xb9d__53CnLXZL9bpua4xA1mIg8QrXtZULBQ1at0ZlgUUBkdWHABSBvN8A6Or52ZLeDE2TNYGqj5A8jmE9_1mTI8wRptJwPLp8S2lyg_AYgFW3_lkh8sZGeLD6mta23PNQYFp98z',
      name: 'Ayşe',
      role: 'Kültür Elçisi',
    ),
  ];
}

class _TourItem {
  final String image;
  final String title;
  final String subtitle;
  const _TourItem({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

class _GuideItem {
  final String image;
  final String name;
  final String role;
  const _GuideItem({
    required this.image,
    required this.name,
    required this.role,
  });
}

class _SearchField extends StatelessWidget {
  final String hint;
  final Color fillColor;
  final Color textColor;
  final Color hintColor;
  const _SearchField({
    required this.hint,
    required this.fillColor,
    required this.textColor,
    required this.hintColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: hintColor),
        filled: true,
        fillColor: fillColor,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        prefixIcon: Icon(Icons.search, color: hintColor),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _ExploreScreenState._primary, width: 2),
        ),
      ),
      style: TextStyle(color: textColor, fontSize: 16),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onTap;
  final bool isDark;
  const _BottomNav({
    required this.selected,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final int alpha = (0.06 * 255).round();
    final Color baseColor = isDark
      ? _ExploreScreenState._contentDark
      : _ExploreScreenState._contentLight;
    final Color divider = baseColor.withAlpha(alpha);
    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border(top: BorderSide(color: divider)),
      ),
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        height: 72,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              icon: Icons.search,
              label: 'Keşfet',
              selected: selected == 0,
              onTap: () => onTap(0),
            ),
            _NavItem(
              icon: Icons.map_outlined,
              label: 'Harita',
              selected: selected == 1,
              onTap: () => onTap(1),
            ),
            _NavItem(
              icon: Icons.chat_bubble_outline,
              label: 'Mesajlar',
              selected: selected == 2,
              onTap: () => onTap(2),
            ),
            _NavItem(
              icon: Icons.person_outline,
              label: 'Profil',
              selected: selected == 3,
              onTap: () => onTap(3),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color primary = _ExploreScreenState._primary;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color subtle =
        isDark ? _ExploreScreenState._subtleDark : _ExploreScreenState._subtleLight;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: selected ? primary : subtle, size: 28),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: selected ? primary : subtle,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
