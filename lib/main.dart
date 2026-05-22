import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

void main() {
  runApp(const NetflixLikeApp());
}

class NetflixLikeApp extends StatelessWidget {
  const NetflixLikeApp({super.key});
  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: NetflixColors.black,
      colorScheme: ColorScheme.fromSeed(
        seedColor: NetflixColors.red,
        brightness: Brightness.dark,
      ),
    );
    return MaterialApp(
      title: 'NETAFLIX',
      debugShowCheckedModeBanner: false,
      theme: baseTheme.copyWith(
        textTheme: GoogleFonts.notoSansTextTheme(baseTheme.textTheme),
      ),
      home: const SplashScreen(),
    );
  }
}

class NetflixColors {
  static const Color black = Color(0xFF000000);
  static const Color deepBlack = Color(0xFF050505);
  static const Color cardBlack = Color(0xFF141414);
  static const Color red = Color(0xFFE50914);
  static const Color white = Color(0xFFFFFFFF);
  static const Color muted = Color(0xFF9A9A9A);
  static const Color darkGray = Color(0xFF222222);
  static const Color navGray = Color(0xCC1E1E1E);
  static const Color chip = Color(0xFF2A2A2A);
}

enum HomeCategory {
  all,
  shows,
  movies,
  games,
  newHot,
}

extension HomeCategoryLabel on HomeCategory {
  String get label {
    switch (this) {
      case HomeCategory.all:
        return 'All';
      case HomeCategory.shows:
        return 'Shows';
      case HomeCategory.movies:
        return 'Movies';
      case HomeCategory.games:
        return 'Games';
      case HomeCategory.newHot:
        return 'New & Hot';
    }
  }
}

class MovieItem {
  const MovieItem({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.posterUrl,
    required this.backdropUrl,
    required this.youtubeVideoId,
    required this.year,
    required this.rating,
    required this.seasonLabel,
    required this.category,
    required this.matchRate,
    required this.homeCategory,
  });
  final String title;
  final String subtitle;
  final String description;
  final String posterUrl;
  final String backdropUrl;
  final String youtubeVideoId;
  final String year;
  final String rating;
  final String seasonLabel;
  final String category;
  final int matchRate;
  final HomeCategory homeCategory;
}

const profileImageUrl =
    'https://images.unsplash.com/photo-1547425260-76bcadfb4f2c?w=160&h=160&fit=crop';
const movies = [
  MovieItem(
    title: 'Squid Game',
    subtitle: 'Survival thriller series',
    description:
        'Hundreds of cash-strapped players accept a strange invitation to compete in children’s games. Inside, a tempting prize awaits — with deadly high stakes.',
    posterUrl:
        'https://image.tmdb.org/t/p/w500/dDlEmu3EZ0Pgg93K2SVNLCjCSvE.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/w1280/oaGvjB0DvdhXhOAuADfHb261ZHa.jpg',
    youtubeVideoId: 'oqxAJKy0ii4',
    year: '2021',
    rating: '18+',
    seasonLabel: 'Season 1',
    category: 'TV Drama',
    matchRate: 98,
    homeCategory: HomeCategory.shows,
  ),
  MovieItem(
    title: 'Stranger Things',
    subtitle: 'Mystery, friendship, monsters',
    description:
        'When a young boy vanishes, a small town uncovers a mystery involving secret experiments, supernatural forces and one strange little girl.',
    posterUrl:
        'https://image.tmdb.org/t/p/w500/49WJfeN0moxb9IPfGn8AIqMGskD.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/w1280/56v2KjBlU4XaOv9rVYEQypROD7P.jpg',
    youtubeVideoId: 'b9EkMc79ZSU',
    year: '2016',
    rating: '16+',
    seasonLabel: 'Season 4',
    category: 'Sci-Fi',
    matchRate: 96,
    homeCategory: HomeCategory.shows,
  ),
  MovieItem(
    title: 'Money Heist',
    subtitle: 'Crime heist drama',
    description:
        'A criminal mastermind recruits eight people to carry out an ambitious plan inside the Royal Mint of Spain.',
    posterUrl:
        'https://image.tmdb.org/t/p/w500/reEMJA1uzscCbkpeRJeTT2bjqUp.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/w1280/gFZriCkpJYsApPZEF3jhxL4yLzG.jpg',
    youtubeVideoId: 'p_PJbmrX4uk',
    year: '2017',
    rating: '16+',
    seasonLabel: 'Part 5',
    category: 'Crime',
    matchRate: 94,
    homeCategory: HomeCategory.movies,
  ),
  MovieItem(
    title: 'Wednesday',
    subtitle: 'Dark comedy mystery',
    description:
        'Smart, sarcastic and a little dead inside, Wednesday Addams investigates a murder spree while making new friends and foes.',
    posterUrl:
        'https://image.tmdb.org/t/p/w500/9PFonBhy4cQy7Jz20NpMygczOkv.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/w1280/iHSwvRVsRyxpX7FE7GbviaDvgGZ.jpg',
    youtubeVideoId: 'Di310WS8zLk',
    year: '2022',
    rating: '13+',
    seasonLabel: 'Season 1',
    category: 'Mystery',
    matchRate: 95,
    homeCategory: HomeCategory.newHot,
  ),
  MovieItem(
    title: 'Dark',
    subtitle: 'Time-travel mystery',
    description:
        'A missing child sets four families on a frantic hunt for answers as they unearth a mind-bending mystery.',
    posterUrl:
        'https://image.tmdb.org/t/p/w500/apbrbWs8M9lyOpJYU5WXrpFbk1Z.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/w1280/5LoHuHWA4H8jElFlZDvsmU2n63b.jpg',
    youtubeVideoId: 'rrwycJ08PSA',
    year: '2017',
    rating: '16+',
    seasonLabel: 'Season 3',
    category: 'Thriller',
    matchRate: 93,
    homeCategory: HomeCategory.movies,
  ),
  MovieItem(
    title: 'The Witcher',
    subtitle: 'Fantasy action',
    description:
        'Geralt of Rivia, a mutated monster-hunter, journeys toward destiny in a turbulent world where people can be more wicked than beasts.',
    posterUrl:
        'https://image.tmdb.org/t/p/w500/7vjaCdMw15FEbXyLQTVa04URsPm.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/w1280/foGkPxpw9h8zln81j63mix5B7m8.jpg',
    youtubeVideoId: 'ndl1W4ltcmg',
    year: '2019',
    rating: '18+',
    seasonLabel: 'Season 3',
    category: 'Fantasy',
    matchRate: 91,
    homeCategory: HomeCategory.games,
  ),
];

Rect shareOriginFromContext(BuildContext context) {
  final size = MediaQuery.sizeOf(context);

  return Rect.fromLTWH(
    1,
    1,
    size.width <= 2 ? 1 : size.width - 2,
    size.height <= 2 ? 1 : size.height - 2,
  );
}

Future<void> shareNetaflixMovie({
  required BuildContext context,
  required MovieItem movie,
}) async {
  await SharePlus.instance.share(
    ShareParams(
      text:
          'NETAFLIXで「${movie.title}」をチェック！\nhttps://www.youtube.com/watch?v=${movie.youtubeVideoId}',
      subject: movie.title,
      sharePositionOrigin: shareOriginFromContext(context),
    ),
  );
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController animationController;
  late final Animation<double> fadeAnimation;
  late final Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    fadeAnimation = CurvedAnimation(
      parent: animationController,
      curve: Curves.easeOut,
    );

    scaleAnimation = Tween<double>(
      begin: 0.94,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: animationController,
        curve: Curves.easeOutBack,
      ),
    );

    animationController.forward();

    Future<void>.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) {
        return;
      }

      Navigator.of(context).pushReplacement(
        PageRouteBuilder<void>(
          pageBuilder: (context, animation, secondaryAnimation) {
            return const NetflixShellPage();
          },
          transitionDuration: const Duration(milliseconds: 420),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curvedAnimation = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
            );

            return FadeTransition(
              opacity: curvedAnimation,
              child: child,
            );
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NetflixColors.black,
      body: SafeArea(
        child: Center(
          child: FadeTransition(
            opacity: fadeAnimation,
            child: ScaleTransition(
              scale: scaleAnimation,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const NetflixWordLogo(height: 54),
                  const SizedBox(height: 18),
                  Text(
                    'このアプリは授業の一環で作成しました。',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: NetflixColors.white.withValues(alpha: 0.72),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NetflixShellPage extends StatefulWidget {
  const NetflixShellPage({super.key});
  @override
  State<NetflixShellPage> createState() => _NetflixShellPageState();
}

class _NetflixShellPageState extends State<NetflixShellPage> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      const NetflixHomePage(),
      const ClipsPage(),
      const SearchPage(),
      const MyNetflixPage(),
    ];
    return Scaffold(
      backgroundColor: NetflixColors.black,
      body: pages[selectedIndex],
      bottomNavigationBar: NetflixBottomNav(
        selectedIndex: selectedIndex,
        onChanged: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}

class NetflixBottomNav extends StatelessWidget {
  const NetflixBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  @override
  Widget build(BuildContext context) {
    final items = [
      const BottomNavEntry(icon: Icons.home_filled, label: 'Home'),
      const BottomNavEntry(
        icon: Icons.play_circle_fill_rounded,
        label: 'Clips',
      ),
      const BottomNavEntry(icon: Icons.search_rounded, label: 'Search'),
      const BottomNavEntry(icon: Icons.person_rounded, label: 'My Netaflix'),
    ];
    return Container(
      height: 66 + MediaQuery.of(context).padding.bottom,
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      decoration: const BoxDecoration(
        color: Color(0xF0000000),
        border: Border(
          top: BorderSide(color: Color(0xFF151515), width: 0.8),
        ),
      ),
      child: Row(
        children: List.generate(items.length, (index) {
          final item = items[index];
          final selected = selectedIndex == index;
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onChanged(index),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item.icon,
                    color: selected ? NetflixColors.white : NetflixColors.muted,
                    size: 24,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.label,
                    style: TextStyle(
                      color:
                          selected ? NetflixColors.white : NetflixColors.muted,
                      fontSize: 10.5,
                      fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class BottomNavEntry {
  const BottomNavEntry({
    required this.icon,
    required this.label,
  });
  final IconData icon;
  final String label;
}

class NetflixHomePage extends StatefulWidget {
  const NetflixHomePage({super.key});
  @override
  State<NetflixHomePage> createState() => _NetflixHomePageState();
}

class _NetflixHomePageState extends State<NetflixHomePage> {
  HomeCategory selectedCategory = HomeCategory.all;
  List<MovieItem> get filteredMovies {
    if (selectedCategory == HomeCategory.all) {
      return movies;
    }
    return movies.where((movie) {
      return movie.homeCategory == selectedCategory;
    }).toList();
  }

  void openMenu() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return const NetflixMenuSheet();
      },
    );
  }

  void selectCategory(HomeCategory category) {
    setState(() {
      selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = filteredMovies.isEmpty ? movies : filteredMovies;
    final hero = items.first;
    return Scaffold(
      backgroundColor: NetflixColors.black,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: NetflixTopArea(
              hero: hero,
              selectedCategory: selectedCategory,
              onTapMenu: openMenu,
              onSelectCategory: selectCategory,
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 14),
          ),
          SliverToBoxAdapter(
            child: CategoryStatusBar(
              selectedCategory: selectedCategory,
              itemCount: items.length,
            ),
          ),
          SliverToBoxAdapter(
            child: ContentRow(
              title: selectedCategory == HomeCategory.all
                  ? 'Popular on NETAFLIX'
                  : 'Popular ${selectedCategory.label}',
              items: items,
              large: false,
            ),
          ),
          SliverToBoxAdapter(
            child: ContentRow(
              title: selectedCategory == HomeCategory.all
                  ? 'Trending Neta'
                  : 'Trending ${selectedCategory.label}',
              items: [...items.reversed],
              large: false,
            ),
          ),
          SliverToBoxAdapter(
            child: ContentRow(
              title: selectedCategory == HomeCategory.all
                  ? 'Top 10 TV Shows in Japan Today'
                  : 'Top ${selectedCategory.label} Today',
              items: items,
              large: true,
              showRank: true,
            ),
          ),
          SliverToBoxAdapter(
            child: ContentRow(
              title: selectedCategory == HomeCategory.all
                  ? 'Only on NETAFLIX'
                  : 'Only ${selectedCategory.label}',
              items: [...items.reversed],
              large: false,
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 30),
          ),
        ],
      ),
    );
  }
}

class NetflixTopArea extends StatelessWidget {
  const NetflixTopArea({
    super.key,
    required this.hero,
    required this.selectedCategory,
    required this.onTapMenu,
    required this.onSelectCategory,
  });
  final MovieItem hero;
  final HomeCategory selectedCategory;
  final VoidCallback onTapMenu;
  final ValueChanged<HomeCategory> onSelectCategory;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 610,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              hero.backdropUrl,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    NetflixColors.black,
                    Colors.black.withValues(alpha: 0.92),
                    Colors.black.withValues(alpha: 0.28),
                    Colors.black.withValues(alpha: 0.78),
                    NetflixColors.black,
                  ],
                  stops: const [0.0, 0.16, 0.38, 0.78, 1.0],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: NetflixHeader(
              selectedCategory: selectedCategory,
              onTapMenu: onTapMenu,
              onSelectCategory: onSelectCategory,
            ),
          ),
          Positioned(
            left: 18,
            right: 18,
            bottom: 34,
            child: Column(
              children: [
                const NetflixWordLogo(height: 38),
                const SizedBox(height: 18),
                Text(
                  hero.title.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: NetflixColors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2.4,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  '${hero.category} • ${hero.seasonLabel} • ${hero.rating}',
                  style: const TextStyle(
                    color: NetflixColors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    HeroActionButton(
                      icon: Icons.add,
                      label: 'My List',
                      onTap: () {},
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: PlayButton(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) =>
                                  YouTubePlayerPage(movie: hero),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    HeroActionButton(
                      icon: Icons.info_outline,
                      label: 'Info',
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) => MovieDetailPage(movie: hero),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NetflixHeader extends StatelessWidget {
  const NetflixHeader({
    super.key,
    required this.selectedCategory,
    required this.onTapMenu,
    required this.onSelectCategory,
  });

  final HomeCategory selectedCategory;
  final VoidCallback onTapMenu;
  final ValueChanged<HomeCategory> onSelectCategory;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 154,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            NetflixColors.black,
            Colors.black.withValues(alpha: 0.92),
            Colors.black.withValues(alpha: 0.55),
            Colors.black.withValues(alpha: 0.0),
          ],
          stops: const [0.0, 0.42, 0.72, 1.0],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 4, 18, 0),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: onTapMenu,
                    child: const Icon(
                      Icons.menu_rounded,
                      color: NetflixColors.white,
                      size: 32,
                    ),
                  ),
                  const Spacer(),
                  const NetflixWordLogo(height: 28),
                  const Spacer(),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.network(
                      profileImageUrl,
                      width: 28,
                      height: 28,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              TopCategoryTabs(
                selectedCategory: selectedCategory,
                onSelectCategory: onSelectCategory,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TopCategoryTabs extends StatelessWidget {
  const TopCategoryTabs({
    super.key,
    required this.selectedCategory,
    required this.onSelectCategory,
  });
  final HomeCategory selectedCategory;
  final ValueChanged<HomeCategory> onSelectCategory;
  @override
  Widget build(BuildContext context) {
    final tabs = [
      HomeCategory.shows,
      HomeCategory.movies,
      HomeCategory.games,
      HomeCategory.newHot,
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: tabs.map((tab) {
        final selected = selectedCategory == tab;
        return GestureDetector(
          onTap: () {
            if (selected) {
              onSelectCategory(HomeCategory.all);
            } else {
              onSelectCategory(tab);
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: selected
                  ? NetflixColors.white
                  : Colors.black.withValues(alpha: 0.34),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: selected
                    ? NetflixColors.white
                    : Colors.white.withValues(alpha: 0.22),
              ),
            ),
            child: Text(
              tab.label,
              style: TextStyle(
                color: selected ? NetflixColors.black : NetflixColors.white,
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class CategoryStatusBar extends StatelessWidget {
  const CategoryStatusBar({
    super.key,
    required this.selectedCategory,
    required this.itemCount,
  });
  final HomeCategory selectedCategory;
  final int itemCount;
  @override
  Widget build(BuildContext context) {
    if (selectedCategory == HomeCategory.all) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 18),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: NetflixColors.darkGray,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              '${selectedCategory.label} selected',
              style: const TextStyle(
                color: NetflixColors.white,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '$itemCount titles',
            style: const TextStyle(
              color: NetflixColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class NetflixMenuSheet extends StatelessWidget {
  const NetflixMenuSheet({super.key});
  @override
  Widget build(BuildContext context) {
    final items = [
      const NetflixMenuItem(
        icon: Icons.notifications_none_rounded,
        title: 'Notifications',
        subtitle: 'New releases and reminders',
      ),
      const NetflixMenuItem(
        icon: Icons.download_rounded,
        title: 'Downloads',
        subtitle: 'Watch offline',
      ),
      const NetflixMenuItem(
        icon: Icons.check_rounded,
        title: 'My List',
        subtitle: 'Saved titles',
      ),
      const NetflixMenuItem(
        icon: Icons.settings_outlined,
        title: 'App Settings',
        subtitle: 'Playback and account settings',
      ),
      const NetflixMenuItem(
        icon: Icons.help_outline_rounded,
        title: 'Help',
        subtitle: 'Support and guide',
      ),
    ];
    return Container(
      decoration: const BoxDecoration(
        color: NetflixColors.black,
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: NetflixColors.darkGray,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      profileImageUrl,
                      width: 42,
                      height: 42,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Arton',
                          style: TextStyle(
                            color: NetflixColors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Manage Profiles',
                          style: TextStyle(
                            color: NetflixColors.muted,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.edit_outlined,
                    color: NetflixColors.white,
                    size: 22,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Divider(color: Color(0xFF222222), height: 1),
              const SizedBox(height: 8),
              ...items.map((item) {
                return item;
              }),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: NetflixColors.white,
                    side: const BorderSide(color: Color(0xFF333333)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    'Close',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NetflixMenuItem extends StatelessWidget {
  const NetflixMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        icon,
        color: NetflixColors.white,
        size: 26,
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: NetflixColors.white,
          fontSize: 15,
          fontWeight: FontWeight.w900,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          color: NetflixColors.muted,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: NetflixColors.muted,
      ),
      onTap: () {},
    );
  }
}

class NetflixWordLogo extends StatelessWidget {
  const NetflixWordLogo({
    super.key,
    required this.height,
  });
  final double height;
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/images/logo.svg',
      height: height,
      fit: BoxFit.contain,
      semanticsLabel: 'NETAFLIX logo',
      placeholderBuilder: (context) {
        return SizedBox(
          height: height,
          child: const Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: NetflixColors.red,
            ),
          ),
        );
      },
    );
  }
}

class HeroActionButton extends StatelessWidget {
  const HeroActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          children: [
            Icon(icon, color: NetflixColors.white, size: 28),
            const SizedBox(height: 5),
            Text(
              label,
              style: const TextStyle(
                color: NetflixColors.white,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PlayButton extends StatelessWidget {
  const PlayButton({
    super.key,
    required this.onTap,
  });
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ElevatedButton.icon(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: NetflixColors.white,
          foregroundColor: NetflixColors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        icon: const Icon(Icons.play_arrow_rounded, size: 28),
        label: const Text(
          'Play',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

class ContentRow extends StatelessWidget {
  const ContentRow({
    super.key,
    required this.title,
    required this.items,
    this.large = false,
    this.showRank = false,
  });
  final String title;
  final List<MovieItem> items;
  final bool large;
  final bool showRank;
  @override
  Widget build(BuildContext context) {
    final itemWidth = large ? 132.0 : 116.0;
    final itemHeight = large ? 190.0 : 164.0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RowTitle(title: title),
          const SizedBox(height: 10),
          SizedBox(
            height: itemHeight,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              separatorBuilder: (context, index) => const SizedBox(width: 9),
              itemBuilder: (context, index) {
                final movie = items[index];
                return MoviePosterCard(
                  movie: movie,
                  width: itemWidth,
                  height: itemHeight,
                  rank: showRank ? index + 1 : null,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class RowTitle extends StatelessWidget {
  const RowTitle({
    super.key,
    required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Text(
        title,
        style: const TextStyle(
          color: NetflixColors.white,
          fontSize: 18,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class MoviePosterCard extends StatelessWidget {
  const MoviePosterCard({
    super.key,
    required this.movie,
    required this.width,
    required this.height,
    this.rank,
  });
  final MovieItem movie;
  final double width;
  final double height;
  final int? rank;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => MovieDetailPage(movie: movie),
          ),
        );
      },
      child: SizedBox(
        width: rank == null ? width : width + 18,
        height: height,
        child: Stack(
          children: [
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.network(
                  movie.posterUrl,
                  width: width,
                  height: height,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (rank != null)
              Positioned(
                left: 0,
                bottom: -9,
                child: Text(
                  '$rank',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 84,
                    fontWeight: FontWeight.w900,
                    height: 1,
                    shadows: [
                      Shadow(
                        color: Colors.white,
                        blurRadius: 1.6,
                        offset: Offset(1.1, 1.1),
                      ),
                      Shadow(
                        color: Colors.white,
                        blurRadius: 1.6,
                        offset: Offset(-1.1, -1.1),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class MovieDetailPage extends StatefulWidget {
  const MovieDetailPage({
    super.key,
    required this.movie,
  });

  final MovieItem movie;

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  bool isAddedToList = false;
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;

    return Scaffold(
      backgroundColor: NetflixColors.black,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: DetailHero(
              movie: movie,
              isLiked: isLiked,
              onTapHeart: () {
                setState(() {
                  isLiked = !isLiked;
                });
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MetaLine(movie: movie),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) => YouTubePlayerPage(
                              movie: movie,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: NetflixColors.white,
                        foregroundColor: NetflixColors.black,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      icon: const Icon(
                        Icons.play_arrow_rounded,
                        size: 28,
                      ),
                      label: const Text(
                        'Play Trailer on YouTube',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: NetflixColors.darkGray,
                        foregroundColor: NetflixColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      icon: const Icon(
                        Icons.download_rounded,
                        size: 24,
                      ),
                      label: const Text(
                        'Download',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    movie.description,
                    style: const TextStyle(
                      color: NetflixColors.white,
                      fontSize: 14,
                      height: 1.42,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Starring: Lee Jung-jae, Park Hae-soo, Jung Ho-yeon',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.62),
                      fontSize: 12.5,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      DetailAction(
                        icon: isAddedToList ? Icons.check : Icons.add,
                        label: 'My List',
                        active: isAddedToList,
                        onTap: () {
                          setState(() {
                            isAddedToList = !isAddedToList;
                          });
                        },
                      ),
                      DetailAction(
                        icon: isLiked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        label: 'Like',
                        active: isLiked,
                        onTap: () {
                          setState(() {
                            isLiked = !isLiked;
                          });
                        },
                      ),
                      Builder(
                        builder: (shareButtonContext) {
                          return DetailAction(
                            icon: Icons.share_outlined,
                            label: 'Share',
                            active: false,
                            onTap: () {
                              shareNetaflixMovie(
                                context: context,
                                movie: movie,
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),
                  const SectionTabHeader(),
                  const SizedBox(height: 14),
                  EpisodeTile(movie: movie, index: 1),
                  EpisodeTile(movie: movies[1], index: 2),
                  EpisodeTile(movie: movies[2], index: 3),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailHero extends StatelessWidget {
  const DetailHero({
    super.key,
    required this.movie,
    required this.isLiked,
    required this.onTapHeart,
  });
  final MovieItem movie;
  final bool isLiked;
  final VoidCallback onTapHeart;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 410,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              movie.backdropUrl,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    NetflixColors.black,
                    Colors.black.withValues(alpha: 0.34),
                    Colors.black.withValues(alpha: 0.18),
                    Colors.black.withValues(alpha: 0.84),
                    NetflixColors.black,
                  ],
                  stops: const [0.0, 0.18, 0.42, 0.82, 1.0],
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Container(
              height: 58,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              color: NetflixColors.black,
              child: Row(
                children: [
                  CircleIconButton(
                    icon: Icons.arrow_back_ios_new_rounded,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  const Spacer(),
                  const NetflixWordLogo(height: 24),
                  const Spacer(),
                  CircleIconButton(
                    icon: isLiked
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    onTap: onTapHeart,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 32,
            child: Column(
              children: [
                const NetflixWordLogo(height: 22),
                const SizedBox(height: 8),
                Text(
                  movie.title.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: NetflixColors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2.2,
                    height: 1.05,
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

class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
  });
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(
        icon,
        color: NetflixColors.white,
        size: 27,
      ),
    );
  }
}

class MetaLine extends StatelessWidget {
  const MetaLine({
    super.key,
    required this.movie,
  });
  final MovieItem movie;
  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 9,
      runSpacing: 8,
      children: [
        Text(
          '${movie.matchRate}% Match',
          style: const TextStyle(
            color: Color(0xFF46D369),
            fontSize: 13,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(
          movie.year,
          style: const TextStyle(
            color: NetflixColors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        RatingPill(label: movie.rating),
        Text(
          movie.seasonLabel,
          style: const TextStyle(
            color: NetflixColors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          movie.category,
          style: const TextStyle(
            color: NetflixColors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Icon(Icons.hd_rounded, color: NetflixColors.white, size: 19),
      ],
    );
  }
}

class RatingPill extends StatelessWidget {
  const RatingPill({
    super.key,
    required this.label,
  });
  final String label;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 7),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: NetflixColors.darkGray,
        borderRadius: BorderRadius.circular(3),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: NetflixColors.white,
          fontSize: 11,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class DetailAction extends StatelessWidget {
  const DetailAction({
    super.key,
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final color = active ? NetflixColors.white : NetflixColors.muted;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        width: 88,
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SectionTabHeader extends StatelessWidget {
  const SectionTabHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 88,
              height: 4,
              child: DecoratedBox(
                decoration: BoxDecoration(color: NetflixColors.red),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Episodes',
              style: TextStyle(
                color: NetflixColors.white,
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        const SizedBox(width: 24),
        Text(
          'More Like This',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.55),
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class EpisodeTile extends StatelessWidget {
  const EpisodeTile({
    super.key,
    required this.movie,
    required this.index,
  });
  final MovieItem movie;
  final int index;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.network(
                  movie.backdropUrl,
                  width: 122,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white70),
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: NetflixColors.white,
                  size: 30,
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Episode $index: ${movie.title}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: NetflixColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    movie.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.62),
                      fontSize: 12,
                      height: 1.28,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Padding(
            padding: EdgeInsets.only(top: 14),
            child: Icon(
              Icons.download_rounded,
              color: NetflixColors.white,
              size: 25,
            ),
          ),
        ],
      ),
    );
  }
}

class YouTubePlayerPage extends StatefulWidget {
  const YouTubePlayerPage({
    super.key,
    required this.movie,
  });
  final MovieItem movie;
  @override
  State<YouTubePlayerPage> createState() => _YouTubePlayerPageState();
}

class _YouTubePlayerPageState extends State<YouTubePlayerPage> {
  late final YoutubePlayerController controller;
  @override
  void initState() {
    super.initState();
    controller = YoutubePlayerController.fromVideoId(
      videoId: widget.movie.youtubeVideoId,
      autoPlay: true,
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
        playsInline: true,
        strictRelatedVideos: true,
        enableCaption: true,
      ),
    );
  }

  @override
  void dispose() {
    controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerScaffold(
      controller: controller,
      builder: (context, player) {
        return Scaffold(
          backgroundColor: NetflixColors.black,
          appBar: AppBar(
            backgroundColor: NetflixColors.black,
            surfaceTintColor: NetflixColors.black,
            title: Text(
              widget.movie.title,
              style: const TextStyle(
                color: NetflixColors.white,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          body: Column(
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: player,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: ListView(
                    children: [
                      Text(
                        widget.movie.title,
                        style: const TextStyle(
                          color: NetflixColors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 12),
                      MetaLine(movie: widget.movie),
                      const SizedBox(height: 18),
                      Text(
                        widget.movie.description,
                        style: const TextStyle(
                          color: NetflixColors.white,
                          fontSize: 14,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ClipsPage extends StatefulWidget {
  const ClipsPage({super.key});
  @override
  State<ClipsPage> createState() => _ClipsPageState();
}

class _ClipsPageState extends State<ClipsPage> {
  late final PageController pageController;
  final Set<int> likedIndexes = {};
  final Set<int> savedIndexes = {};
  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: movies.length * 1000);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  int movieIndexFromPage(int pageIndex) {
    return pageIndex % movies.length;
  }

  void toggleLike(int movieIndex) {
    setState(() {
      if (likedIndexes.contains(movieIndex)) {
        likedIndexes.remove(movieIndex);
      } else {
        likedIndexes.add(movieIndex);
      }
    });
  }

  void toggleSave(int movieIndex) {
    setState(() {
      if (savedIndexes.contains(movieIndex)) {
        savedIndexes.remove(movieIndex);
      } else {
        savedIndexes.add(movieIndex);
      }
    });
  }

  void shareMovie(MovieItem movie) {
    shareNetaflixMovie(
      context: context,
      movie: movie,
    );
  }

  void playMovie(MovieItem movie) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => YouTubePlayerPage(movie: movie),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NetflixColors.black,
      body: PageView.builder(
        controller: pageController,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, pageIndex) {
          final movieIndex = movieIndexFromPage(pageIndex);
          final item = movies[movieIndex];
          return ClipMoviePage(
            movie: item,
            isLiked: likedIndexes.contains(movieIndex),
            isSaved: savedIndexes.contains(movieIndex),
            onTapLike: () => toggleLike(movieIndex),
            onTapSave: () => toggleSave(movieIndex),
            onTapShare: () => shareMovie(item),
            onTapPlay: () => playMovie(item),
          );
        },
      ),
    );
  }
}

class ClipMoviePage extends StatelessWidget {
  const ClipMoviePage({
    super.key,
    required this.movie,
    required this.isLiked,
    required this.isSaved,
    required this.onTapLike,
    required this.onTapSave,
    required this.onTapShare,
    required this.onTapPlay,
  });
  final MovieItem movie;
  final bool isLiked;
  final bool isSaved;
  final VoidCallback onTapLike;
  final VoidCallback onTapSave;
  final VoidCallback onTapShare;
  final VoidCallback onTapPlay;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.network(
            movie.backdropUrl,
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  NetflixColors.black,
                  Colors.black.withValues(alpha: 0.24),
                  Colors.black.withValues(alpha: 0.16),
                  Colors.black.withValues(alpha: 0.84),
                ],
                stops: const [0.0, 0.22, 0.55, 1.0],
              ),
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 92),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Clips',
                      style: TextStyle(
                        color: NetflixColors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Spacer(),
                    const NetflixWordLogo(height: 24),
                  ],
                ),
                const Spacer(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movie.title,
                              style: const TextStyle(
                                color: NetflixColors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${movie.matchRate}% Match • ${movie.year} • ${movie.rating} • ${movie.category}',
                              style: const TextStyle(
                                color: NetflixColors.white,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              movie.description,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: NetflixColors.white,
                                fontSize: 14,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 18),
                            SizedBox(
                              height: 42,
                              child: ElevatedButton.icon(
                                onPressed: onTapPlay,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: NetflixColors.white,
                                  foregroundColor: NetflixColors.black,
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.play_arrow_rounded,
                                  size: 28,
                                ),
                                label: const Text(
                                  'Play',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        ClipAction(
                          icon: isLiked
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          label: 'Like',
                          active: isLiked,
                          onTap: onTapLike,
                        ),
                        const SizedBox(height: 24),
                        ClipAction(
                          icon: isSaved ? Icons.check_rounded : Icons.add,
                          label: 'My List',
                          active: isSaved,
                          onTap: onTapSave,
                        ),
                        const SizedBox(height: 24),
                        ClipAction(
                          icon: Icons.share_outlined,
                          label: 'Share',
                          onTap: onTapShare,
                        ),
                        const SizedBox(height: 26),
                        GestureDetector(
                          onTap: onTapPlay,
                          child: Container(
                            width: 58,
                            height: 58,
                            decoration: const BoxDecoration(
                              color: NetflixColors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.play_arrow_rounded,
                              color: NetflixColors.white,
                              size: 40,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ClipAction extends StatelessWidget {
  const ClipAction({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;
  @override
  Widget build(BuildContext context) {
    final color = active ? NetflixColors.white : NetflixColors.white;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 30,
            shadows: const [
              Shadow(
                color: Colors.black87,
                blurRadius: 12,
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              color: NetflixColors.white,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              shadows: [
                Shadow(
                  color: Colors.black87,
                  blurRadius: 12,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController searchController = TextEditingController();

  String keyword = '';

  List<MovieItem> get filteredMovies {
    final query = keyword.trim().toLowerCase();

    if (query.isEmpty) {
      return movies;
    }

    return movies.where((movie) {
      final title = movie.title.toLowerCase();
      final subtitle = movie.subtitle.toLowerCase();
      final description = movie.description.toLowerCase();
      final category = movie.category.toLowerCase();
      final year = movie.year.toLowerCase();
      final seasonLabel = movie.seasonLabel.toLowerCase();

      return title.contains(query) ||
          subtitle.contains(query) ||
          description.contains(query) ||
          category.contains(query) ||
          year.contains(query) ||
          seasonLabel.contains(query);
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void clearSearch() {
    searchController.clear();

    setState(() {
      keyword = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final results = filteredMovies;

    return Scaffold(
      backgroundColor: NetflixColors.black,
      appBar: AppBar(
        backgroundColor: NetflixColors.black,
        surfaceTintColor: NetflixColors.black,
        elevation: 0,
        titleSpacing: 14,
        title: Container(
          height: 42,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: NetflixColors.darkGray,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.search_rounded,
                color: NetflixColors.muted,
                size: 22,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: searchController,
                  autofocus: false,
                  cursorColor: NetflixColors.white,
                  style: const TextStyle(
                    color: NetflixColors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Search games, shows, movies',
                    hintStyle: TextStyle(
                      color: NetflixColors.muted,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    border: InputBorder.none,
                    isCollapsed: true,
                  ),
                  onChanged: (value) {
                    setState(() {
                      keyword = value;
                    });
                  },
                ),
              ),
              if (keyword.isNotEmpty)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: clearSearch,
                  child: const Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: Icon(
                      Icons.close_rounded,
                      color: NetflixColors.muted,
                      size: 22,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 90),
        children: [
          Text(
            keyword.trim().isEmpty ? 'Top Searches' : 'Search Results',
            style: const TextStyle(
              color: NetflixColors.white,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            keyword.trim().isEmpty
                ? '人気の作品を表示しています'
                : '${results.length}件の作品が見つかりました',
            style: const TextStyle(
              color: NetflixColors.muted,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          if (results.isEmpty)
            const EmptySearchResult()
          else
            ...results.map((movie) {
              return SearchResultTile(movie: movie);
            }),
        ],
      ),
    );
  }
}

class EmptySearchResult extends StatelessWidget {
  const EmptySearchResult({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 42, 18, 42),
      decoration: BoxDecoration(
        color: NetflixColors.cardBlack,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(
            Icons.search_off_rounded,
            color: NetflixColors.white.withValues(alpha: 0.72),
            size: 42,
          ),
          const SizedBox(height: 14),
          const Text(
            '作品が見つかりませんでした',
            style: TextStyle(
              color: NetflixColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            '別のキーワードで検索してください。',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: NetflixColors.muted,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class SearchResultTile extends StatelessWidget {
  const SearchResultTile({
    super.key,
    required this.movie,
  });
  final MovieItem movie;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => MovieDetailPage(movie: movie),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 9),
        color: NetflixColors.cardBlack,
        child: Row(
          children: [
            Image.network(
              movie.backdropUrl,
              width: 132,
              height: 74,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                movie.title,
                style: const TextStyle(
                  color: NetflixColors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(
                Icons.play_circle_outline_rounded,
                color: NetflixColors.white,
                size: 34,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyNetflixPage extends StatelessWidget {
  const MyNetflixPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NetflixColors.black,
      appBar: AppBar(
        backgroundColor: NetflixColors.black,
        surfaceTintColor: NetflixColors.black,
        title: const Text(
          'My Netaflix',
          style: TextStyle(
            color: NetflixColors.white,
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),
        actions: [
          const Icon(Icons.cast_rounded, color: NetflixColors.white),
          const SizedBox(width: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: Image.network(
              profileImageUrl,
              width: 28,
              height: 28,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 90),
        children: [
          Center(
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: Image.network(
                    profileImageUrl,
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Arton',
                  style: TextStyle(
                    color: NetflixColors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          const MyNetflixCard(
            icon: Icons.notifications_none_rounded,
            title: 'Notifications',
            subtitle: 'New trailers and release reminders',
          ),
          const MyNetflixCard(
            icon: Icons.download_rounded,
            title: 'Downloads',
            subtitle: 'Watch offline anytime',
          ),
          const MyNetflixCard(
            icon: Icons.check_rounded,
            title: 'My List',
            subtitle: 'Titles you saved',
          ),
          const SizedBox(height: 24),
          const RowTitle(title: 'Continue Watching'),
          const SizedBox(height: 10),
          SizedBox(
            height: 164,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              scrollDirection: Axis.horizontal,
              itemCount: movies.length,
              separatorBuilder: (context, index) => const SizedBox(width: 9),
              itemBuilder: (context, index) {
                final movie = movies[index];
                return MoviePosterCard(
                  movie: movie,
                  width: 116,
                  height: 164,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MyNetflixCard extends StatelessWidget {
  const MyNetflixCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: NetflixColors.cardBlack,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: NetflixColors.white, size: 29),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: NetflixColors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: NetflixColors.muted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: NetflixColors.muted,
            size: 26,
          ),
        ],
      ),
    );
  }
}
