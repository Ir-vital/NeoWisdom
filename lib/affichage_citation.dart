import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gal/gal.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

import 'citations.dart';
import 'donnees_citations.dart';
import 'historique_store.dart';

class QuoteDisplayScreen extends StatefulWidget {
  const QuoteDisplayScreen({
    super.key,
    required this.category,
    required this.backgroundImages,
    this.initialIndex = 0,
    this.customQuotes,
    this.titleOverride,
  });

  final QuoteCategory category;
  final List<String> backgroundImages;
  final int initialIndex;
  final List<Citation>? customQuotes;
  final String? titleOverride;

  @override
  State<QuoteDisplayScreen> createState() => _QuoteDisplayScreenState();
}

class _QuoteDisplayScreenState extends State<QuoteDisplayScreen> {
  late final List<Citation> _quotes;
  late final PageController _pageController;
  late int _currentIndex;
  final ScreenshotController _screenshotController = ScreenshotController();

  @override
  void initState() {
    super.initState();
    _quotes = widget.customQuotes ??
        DonneesCitations.getQuotesByCategory(widget.category);
    _currentIndex = _safeIndex(widget.initialIndex);
    _pageController = PageController(initialPage: _currentIndex);
    // Enregistre la première citation vue
    if (_quotes.isNotEmpty) {
      HistoriqueStore.instance.add(_quotes[_currentIndex].id);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  int _safeIndex(int value) {
    if (_quotes.isEmpty) return 0;
    if (value < 0) return 0;
    if (value >= _quotes.length) return _quotes.length - 1;
    return value;
  }

  Citation get _currentQuote => _quotes[_currentIndex];

  Future<void> _goToPage(int index) async {
    if (_quotes.isEmpty) return;
    final nextIndex = (index + _quotes.length) % _quotes.length;
    await _pageController.animateToPage(
      nextIndex,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _showRandomQuote() async {
    if (_quotes.length <= 1) return;
    final random = Random();
    int nextIndex = _currentIndex;
    while (nextIndex == _currentIndex) {
      nextIndex = random.nextInt(_quotes.length);
    }
    await _goToPage(nextIndex);
  }

  Future<void> _copyQuote() async {
    await Clipboard.setData(ClipboardData(text: _currentQuote.shareText));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Citation copiée dans le presse-papiers.')),
    );
  }

  Future<void> _shareQuote() async {
    await SharePlus.instance.share(
      ShareParams(
        text: _currentQuote.shareText,
        subject: 'Citation NeoWisdom',
      ),
    );
  }

  /// Capture l'écran de la citation et sauvegarde dans la galerie photo
  Future<void> _saveToGallery() async {
    try {
      final imageBytes = await _screenshotController.capture(pixelRatio: 3.0);
      if (imageBytes == null) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Impossible de capturer la citation.')),
        );
        return;
      }

      await Gal.putImageBytes(imageBytes);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Image sauvegardée dans la galerie ✓')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erreur lors de la sauvegarde.')),
      );
    }
  }

  Future<void> _toggleFavorite() async {
    final isFavorite = await FavoritesStore.instance.toggle(_currentQuote.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite ? 'Ajoutée aux favoris.' : 'Retirée des favoris.',
        ),
      ),
    );
  }

  void _openFavorites(BuildContext context) {
    final favorites = DonneesCitations.allQuotes
        .where((q) => FavoritesStore.instance.contains(q.id))
        .toList();

    if (favorites.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Aucune citation favorite pour le moment.')),
      );
      return;
    }

    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => QuoteDisplayScreen(
        category: favorites.first.category,
        backgroundImages: widget.backgroundImages,
        customQuotes: favorites,
        titleOverride: 'Favoris',
      ),
    ));
  }

  void _openHistorique(BuildContext context) {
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

    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => QuoteDisplayScreen(
        category: vues.first.category,
        backgroundImages: widget.backgroundImages,
        customQuotes: vues,
        titleOverride: 'Historique',
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    if (_quotes.isEmpty) {
      return const Scaffold(
        body: Center(child: Text('Aucune citation disponible.')),
      );
    }

    // Screenshot enveloppe tout l'écran pour capturer le fond + citation
    return Screenshot(
      controller: _screenshotController,
      child: Scaffold(
        body: Stack(
          children: [
            // ── Background ──────────────────────────────────────────────
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: Container(
                key: ValueKey<String>(
                  widget.backgroundImages[
                      _currentIndex % widget.backgroundImages.length],
                ),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      widget.backgroundImages[
                          _currentIndex % widget.backgroundImages.length],
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x880F0417),
                        Color(0x55320E48),
                        Color(0xCC12041D),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // ── Foreground ───────────────────────────────────────────────
            SafeArea(
              child: Column(
                children: [
                  // ── Header ────────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 8, 0),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            widget.titleOverride ?? 'NeoWisdom',
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        PopupMenuButton<_QuoteMenuAction>(
                          icon: const Icon(
                            Icons.menu_rounded,
                            color: Colors.white,
                            size: 30,
                          ),
                          onSelected: (action) async {
                            switch (action) {
                              case _QuoteMenuAction.random:
                                await _showRandomQuote();
                              case _QuoteMenuAction.favorites:
                                _openFavorites(context);
                              case _QuoteMenuAction.historique:
                                _openHistorique(context);
                              case _QuoteMenuAction.copy:
                                await _copyQuote();
                              case _QuoteMenuAction.share:
                                await _shareQuote();
                              case _QuoteMenuAction.saveGallery:
                                await _saveToGallery();
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: _QuoteMenuAction.random,
                              child: _MenuItem(
                                icon: Icons.shuffle_rounded,
                                label: 'Citation aléatoire',
                              ),
                            ),
                            PopupMenuItem(
                              value: _QuoteMenuAction.favorites,
                              child: _MenuItem(
                                icon: Icons.favorite_rounded,
                                label: 'Mes favoris',
                              ),
                            ),
                            PopupMenuItem(
                              value: _QuoteMenuAction.historique,
                              child: _MenuItem(
                                icon: Icons.history_rounded,
                                label: 'Historique',
                              ),
                            ),
                            PopupMenuDivider(),
                            PopupMenuItem(
                              value: _QuoteMenuAction.copy,
                              child: _MenuItem(
                                icon: Icons.copy_all_rounded,
                                label: 'Copier',
                              ),
                            ),
                            PopupMenuItem(
                              value: _QuoteMenuAction.share,
                              child: _MenuItem(
                                icon: Icons.ios_share_rounded,
                                label: 'Partager',
                              ),
                            ),
                            PopupMenuItem(
                              value: _QuoteMenuAction.saveGallery,
                              child: _MenuItem(
                                icon: Icons.download_rounded,
                                label: 'Enregistrer dans la galerie',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // ── Corps : flèches + PageView ─────────────────────────
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _SideArrow(
                          icon: Icons.arrow_back_ios_new_rounded,
                          onTap: () => _goToPage(_currentIndex - 1),
                        ),
                        Expanded(
                          child: PageView.builder(
                            controller: _pageController,
                            itemCount: _quotes.length,
                            onPageChanged: (i) {
                              setState(() => _currentIndex = i);
                              HistoriqueStore.instance.add(_quotes[i].id);
                            },
                            itemBuilder: (context, index) {
                              final quote = _quotes[index];
                              return _QuotePage(
                                quote: quote,
                                index: index,
                                total: _quotes.length,
                                titleOverride: widget.titleOverride,
                                category: widget.category,
                              );
                            },
                          ),
                        ),
                        _SideArrow(
                          icon: Icons.arrow_forward_ios_rounded,
                          onTap: () => _goToPage(_currentIndex + 1),
                        ),
                      ],
                    ),
                  ),

                  // ── Barre du bas ───────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Colonne d'icônes — définit la hauteur du Stack
                        Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 16),
                            child: ValueListenableBuilder<Set<String>>(
                              valueListenable:
                                  FavoritesStore.instance.favorites,
                              builder: (context, favorites, _) {
                                final isFav =
                                    favorites.contains(_currentQuote.id);
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    _AnimatedFavoriteIcon(
                                      isFavorite: isFav,
                                      onTap: _toggleFavorite,
                                    ),
                                    _ActionIcon(
                                      icon: Icons.copy_all_rounded,
                                      onTap: _copyQuote,
                                    ),
                                    _ActionIcon(
                                      icon: Icons.ios_share_rounded,
                                      onTap: _shareQuote,
                                    ),
                                    _ActionIcon(
                                      icon: Icons.download_rounded,
                                      onTap: _saveToGallery,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                        // Repeat — centre absolu
                        IconButton(
                          tooltip: 'Aléatoire',
                          onPressed: _showRandomQuote,
                          iconSize: 34,
                          color: Colors.white70,
                          icon: const Icon(Icons.repeat_rounded),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Page individuelle ────────────────────────────────────────────────────────

class _QuotePage extends StatelessWidget {
  const _QuotePage({
    required this.quote,
    required this.index,
    required this.total,
    required this.category,
    this.titleOverride,
  });

  final Citation quote;
  final int index;
  final int total;
  final QuoteCategory category;
  final String? titleOverride;

  @override
  Widget build(BuildContext context) {
    final cat = titleOverride != null ? quote.category : category;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        children: [
          // Badge
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: cat.badgeColor,
                borderRadius: BorderRadius.circular(999),
                boxShadow: [
                  BoxShadow(
                    color: cat.badgeColor.withValues(alpha: 0.45),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                cat.badge,
                style: TextStyle(
                  color: cat.badgeTextColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                ),
              ),
            ),
          ),

          // Texte centré
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.42,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      quote.text,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontStyle: FontStyle.italic,
                        height: 1.45,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      '- ${quote.author}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (quote.origin != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        quote.origin!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),

          // Compteur
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              '${index + 1} / $total',
              style: const TextStyle(color: Colors.white54, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widgets utilitaires ──────────────────────────────────────────────────────

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: IconButton(
        onPressed: onTap,
        iconSize: 34,
        color: Colors.white,
        icon: Icon(icon),
      ),
    );
  }
}

class _SideArrow extends StatelessWidget {
  const _SideArrow({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      child: IconButton(
        onPressed: onTap,
        iconSize: 28,
        color: Colors.white54,
        icon: Icon(icon),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 12),
        Text(label),
      ],
    );
  }
}

enum _QuoteMenuAction {
  random,
  favorites,
  historique,
  copy,
  share,
  saveGallery,
}

// ── Animation favori ─────────────────────────────────────────────────────────

class _AnimatedFavoriteIcon extends StatefulWidget {
  const _AnimatedFavoriteIcon({
    required this.isFavorite,
    required this.onTap,
  });

  final bool isFavorite;
  final Future<void> Function() onTap;

  @override
  State<_AnimatedFavoriteIcon> createState() => _AnimatedFavoriteIconState();
}

class _AnimatedFavoriteIconState extends State<_AnimatedFavoriteIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
      lowerBound: 0.0,
      upperBound: 1.0,
    );
    _scale = Tween<double>(begin: 1.0, end: 1.35).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    await _ctrl.forward();
    await _ctrl.reverse();
    await widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: GestureDetector(
        onTap: _handleTap,
        child: ScaleTransition(
          scale: _scale,
          child: Icon(
            widget.isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            color: widget.isFavorite ? Colors.redAccent : Colors.white,
            size: 34,
          ),
        ),
      ),
    );
  }
}
