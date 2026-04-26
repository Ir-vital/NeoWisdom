import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import 'affichage_citation.dart';
import 'citations.dart';
import 'donnees_citations.dart';
import 'historique_store.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<_CategoryConfig> _categories = [
    _CategoryConfig(
      category: QuoteCategory.motivation,
      imagePaths: [
        'assets/images/motivation_bg_1.png',
        'assets/images/motivation_bg_2.png',
        'assets/images/motivation_bg_3.png',
      ],
      icon: Icons.bolt_rounded,
    ),
    _CategoryConfig(
      category: QuoteCategory.citation,
      imagePaths: [
        'assets/images/citation_bg_1.png',
        'assets/images/citation_bg_2.png',
        'assets/images/nature_soleil_lac.png',
      ],
      icon: Icons.format_quote_rounded,
    ),
    _CategoryConfig(
      category: QuoteCategory.proverbe,
      imagePaths: [
        'assets/images/proverbe_bg_1.png',
        'assets/images/proverbe_bg_2.png',
      ],
      icon: Icons.menu_book_rounded,
    ),
    _CategoryConfig(
      category: QuoteCategory.africain,
      imagePaths: [
        'assets/images/proverbe_africain_1.png',
        'assets/images/proverbe_africain_2.png',
      ],
      icon: Icons.public_rounded,
    ),
    _CategoryConfig(
      category: QuoteCategory.amour,
      imagePaths: ['assets/images/amour_bg.png'],
      icon: Icons.favorite_rounded,
    ),
    _CategoryConfig(
      category: QuoteCategory.vie,
      imagePaths: ['assets/images/vie_bg.png'],
      icon: Icons.wb_sunny_outlined,
    ),
    _CategoryConfig(
      category: QuoteCategory.amitie,
      imagePaths: ['assets/images/amitie_bg.png'],
      icon: Icons.people_alt_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/nuit_etoilee_bg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xAA0D0120),
                Color(0x881A0535),
                Color(0xCC0D0120),
              ],
            ),
          ),
          child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image(
                                  image: AssetImage(
                                      'assets/images/neowisdom_logo_transparent.png'),
                                  height: 38,
                                  width: 38,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  'NeoWisdom',
                                  style: TextStyle(
                                    fontSize: 34,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Choisissez une catégorie et explorez vos citations.',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Recherche',
                        onPressed: () => showSearch<void>(
                          context: context,
                          delegate: _QuoteSearchDelegate(_categories),
                        ),
                        icon: const Icon(Icons.search_rounded, size: 30),
                      ),
                      PopupMenuButton<_HomeMenuAction>(
                        icon: const Icon(Icons.menu_rounded, size: 30),
                        onSelected: (action) => _handleMenuAction(context, action),
                        itemBuilder: (context) => const [
                          PopupMenuItem(
                            value: _HomeMenuAction.favorites,
                            child: Text('Voir mes favoris'),
                          ),
                          PopupMenuItem(
                            value: _HomeMenuAction.random,
                            child: Text('Citation aléatoire'),
                          ),
                          PopupMenuItem(
                            value: _HomeMenuAction.historique,
                            child: Text('Historique'),
                          ),
                          PopupMenuDivider(),
                          PopupMenuItem(
                            value: _HomeMenuAction.shareApp,
                            child: Text('Partager l\'app'),
                          ),
                          PopupMenuItem(
                            value: _HomeMenuAction.rate,
                            child: Text('Noter l\'app'),
                          ),
                          PopupMenuDivider(),
                          PopupMenuItem(
                            value: _HomeMenuAction.about,
                            child: Text('À propos'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 8),
                  child: GestureDetector(
                    onTap: () => _handleMenuAction(context, _HomeMenuAction.random),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6C63FF), Color(0xFFB44FFF)],
                        ),
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x556C63FF),
                            blurRadius: 18,
                            offset: Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.shuffle_rounded,
                              color: Colors.white, size: 22),
                          SizedBox(width: 10),
                          Text(
                            'Tout voir — aléatoire',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final config = _categories[index];
                      final quotes =
                          DonneesCitations.getQuotesByCategory(config.category);

                      return _CategoryCard(
                        config: config,
                        quoteCount: quotes.length,
                        onTap: () => _openCategory(context, config),
                      );
                    },
                    childCount: _categories.length,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.84,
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

  void _handleMenuAction(BuildContext context, _HomeMenuAction action) {
    switch (action) {
      case _HomeMenuAction.favorites:
        final favorites = DonneesCitations.allQuotes
            .where((quote) => FavoritesStore.instance.contains(quote.id))
            .toList();

        if (favorites.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Aucune citation favorite pour le moment.')),
          );
          return;
        }

        final first = favorites.first;
        final config = _categories.firstWhere(
          (item) => item.category == first.category,
        );

        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => QuoteDisplayScreen(
              category: first.category,
              backgroundImages: config.imagePaths,
              initialIndex: favorites.indexOf(first),
              customQuotes: favorites,
              titleOverride: 'Favoris',
            ),
          ),
        );
        return;

      case _HomeMenuAction.random:
        final allShuffled = [...DonneesCitations.allQuotes]..shuffle();
        // On prend toutes les images de toutes les catégories
        final allImages = _categories
            .expand((c) => c.imagePaths)
            .toList();

        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => QuoteDisplayScreen(
              category: allShuffled.first.category,
              backgroundImages: allImages,
              initialIndex: 0,
              customQuotes: allShuffled,
              titleOverride: 'Aléatoire',
            ),
          ),
        );
        return;

      case _HomeMenuAction.historique:
        final ids = HistoriqueStore.instance.ids;
        final vues = DonneesCitations.allQuotes
            .where((q) => ids.contains(q.id))
            .toList();
        if (vues.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Aucune citation vue pour le moment.')),
          );
          return;
        }
        final hConfig = _categories.firstWhere(
          (item) => item.category == vues.first.category,
        );
        Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => QuoteDisplayScreen(
            category: vues.first.category,
            backgroundImages: hConfig.imagePaths,
            customQuotes: vues,
            titleOverride: 'Historique',
          ),
        ));
        return;

      case _HomeMenuAction.shareApp:
        SharePlus.instance.share(
          ShareParams(
            text:
                'Découvre NeoWisdom — citations, proverbes et sagesses du monde entier !',
            subject: 'NeoWisdom',
          ),
        );
        return;

      case _HomeMenuAction.rate:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Merci pour votre soutien ! 🙏'),
          ),
        );
        return;

      case _HomeMenuAction.about:
        showDialog<void>(
          context: context,
          builder: (_) => AlertDialog(
            backgroundColor: const Color(0xFF1A0535),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text(
              'À propos',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 22,
              ),
            ),
            content: const SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'NeoWisdom',
                    style: TextStyle(
                      color: Color(0xFFB44FFF),
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Application de citations, proverbes et sagesses du monde entier.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Formation Flutter — Afrinas',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Cette application est le projet final réalisé par les apprenants de la formation Flutter dispensée par le formateur Vizane au sein de Afrinas.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Collaborateurs',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(height: 8),
                  _AboutItem(name: 'Shukuru Joel'),
                  _AboutItem(name: 'Jeys Gul'),
                  _AboutItem(name: 'Sam Harvard'),
                  SizedBox(height: 20),
                  Text(
                    'Version 1.0.0',
                    style: TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text(
                  'Fermer',
                  style: TextStyle(color: Color(0xFFB44FFF)),
                ),
              ),
            ],
          ),
        );
        return;
    }
  }

  void _openCategory(BuildContext context, _CategoryConfig config) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuoteDisplayScreen(
          category: config.category,
          backgroundImages: config.imagePaths,
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.config,
    required this.quoteCount,
    required this.onTap,
  });

  final _CategoryConfig config;
  final int quoteCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            image: DecorationImage(
              image: AssetImage(config.imagePaths.first),
              fit: BoxFit.cover,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x55000000),
                blurRadius: 22,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x22000000),
                  Color(0x9912071B),
                ],
              ),
              border: Border.all(color: Colors.white24),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(
                    config.icon,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
                const Spacer(),
                Text(
                  config.category.label,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$quoteCount citations',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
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

class _QuoteSearchDelegate extends SearchDelegate<void> {
  _QuoteSearchDelegate(this.categories);

  final List<_CategoryConfig> categories;

  @override
  String get searchFieldLabel => 'Rechercher une citation ou une categorie';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          onPressed: () => query = '',
          icon: const Icon(Icons.close_rounded),
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, null),
      icon: const Icon(Icons.arrow_back_rounded),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildMatches(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildMatches(context);
  }

  Widget _buildMatches(BuildContext context) {
    final search = query.trim().toLowerCase();
    final matches = search.isEmpty
        ? DonneesCitations.allQuotes.take(10).toList()
        : DonneesCitations.allQuotes.where((quote) {
            return quote.text.toLowerCase().contains(search) ||
                quote.author.toLowerCase().contains(search) ||
                quote.category.label.toLowerCase().contains(search);
          }).toList();

    if (matches.isEmpty) {
      return const Center(
        child: Text('Aucun resultat.'),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: matches.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final quote = matches[index];
        final config = categories.firstWhere(
          (item) => item.category == quote.category,
        );
        final categoryQuotes =
            DonneesCitations.getQuotesByCategory(quote.category);
        final quoteIndex =
            categoryQuotes.indexWhere((item) => item.id == quote.id);

        return Card(
          color: const Color(0xFF25113B),
          child: ListTile(
            title: Text(
              quote.text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text('${quote.author} • ${quote.category.label}'),
            trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
            onTap: () {
              final navigator = Navigator.of(context);
              close(context, null);
              navigator.push(
                MaterialPageRoute<void>(
                  builder: (_) => QuoteDisplayScreen(
                    category: quote.category,
                    backgroundImages: config.imagePaths,
                    initialIndex: quoteIndex < 0 ? 0 : quoteIndex,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

enum _HomeMenuAction { favorites, random, historique, shareApp, rate, about }

class _CategoryConfig {
  const _CategoryConfig({
    required this.category,
    required this.imagePaths,
    required this.icon,
  });

  final QuoteCategory category;
  final List<String> imagePaths;
  final IconData icon;
}

class _AboutItem extends StatelessWidget {
  const _AboutItem({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Icon(Icons.person_rounded,
              color: Color(0xFFB44FFF), size: 16),
          const SizedBox(width: 8),
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
