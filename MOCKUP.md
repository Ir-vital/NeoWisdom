# NeoWisdom — Aperçu visuel de l'app

---

## Écran 1 — Accueil `HomeScreen`

> Fond : dégradé violet sombre (haut-gauche → bas-droite)
> Header : titre + sous-titre + icônes recherche et menu

```
┌─────────────────────────────────────┐
│                                     │
│  NeoWisdom              🔍  ☰       │
│  Choisissez une catégorie           │
│  et explorez vos citations.         │
│                                     │
│  ┌──────────────┐ ┌──────────────┐  │
│  │ ⚡            │ │ ❝            │  │
│  │              │ │              │  │
│  │              │ │              │  │
│  │ Motivation   │ │ Citations    │  │
│  │ 4 citations  │ │ 4 citations  │  │
│  └──────────────┘ └──────────────┘  │
│                                     │
│  ┌──────────────┐ ┌──────────────┐  │
│  │ 📖            │ │ 🌍            │  │
│  │              │ │              │  │
│  │              │ │              │  │
│  │ Proverbes    │ │ Afrique      │  │
│  │ 4 citations  │ │ 4 citations  │  │
│  └──────────────┘ └──────────────┘  │
│                                     │
│  ┌──────────────┐ ┌──────────────┐  │
│  │ ❤️            │ │ ☀️            │  │
│  │              │ │              │  │
│  │              │ │              │  │
│  │ Amour        │ │ Vie          │  │
│  │ 4 citations  │ │ 4 citations  │  │
│  └──────────────┘ └──────────────┘  │
│                                     │
│  ┌──────────────┐                   │
│  │ 👥            │                   │
│  │              │                   │
│  │              │                   │
│  │ Amitié       │                   │
│  │ 4 citations  │                   │
│  └──────────────┘                   │
│                                     │
└─────────────────────────────────────┘
```

**Menu ☰ (haut droite) :**
```
┌─────────────────────┐
│ Voir mes favoris    │
│ Citation aléatoire  │
│ À propos            │
└─────────────────────┘
```

**Recherche 🔍 :**
```
┌─────────────────────────────────────┐
│ ←  [ Rechercher une citation...   ] │
├─────────────────────────────────────┤
│ ┌─────────────────────────────────┐ │
│ │ "La logique vous menera d'un…"  │ │
│ │ Albert Einstein • Citations   › │ │
│ └─────────────────────────────────┘ │
│ ┌─────────────────────────────────┐ │
│ │ "Petit à petit, l'oiseau…"      │ │
│ │ Proverbe • Proverbes          › │ │
│ └─────────────────────────────────┘ │
│  ...                                │
└─────────────────────────────────────┘
```

---

## Écran 2 — Affichage d'une citation `QuoteDisplayScreen`

> Fond : image de la catégorie + overlay dégradé sombre
> Navigation : swipe gauche/droite OU flèches latérales

```
┌─────────────────────────────────────┐
│                                     │
│  ← NeoWisdom                    ☰  │
│                                     │
│                                     │
│                        ╔══════════╗ │
│                        ║  AMOUR   ║ │
│                        ╚══════════╝ │
│                                     │
│                                     │
│                                     │
│  ‹   « Lorem ipsum dolor sit    ›   │
│      amet, consectetur              │
│      adipiscing elit,               │
│      sed do eiusmod. »              │
│                                     │
│           - Auteur                  │
│                                     │
│                                     │
│                                     │
│              1 / 4                  │
│                                     │
│        🔁              ❤️           │
│                        📋           │
│                        ↗️           │
│                                     │
└─────────────────────────────────────┘
```

**Détail de la barre du bas :**
```
┌─────────────────────────────────────┐
│                                     │
│     🔁 (repeat/aléatoire)    ❤️     │  ← favori (rouge si actif)
│                              📋     │  ← copier
│                              ↗️     │  ← partager
│                                     │
└─────────────────────────────────────┘
```

**Menu ☰ (haut droite) :**
```
┌──────────────────────┐
│ Citation aléatoire   │
│ Voir mes favoris     │
│ Enregistrer          │
└──────────────────────┘
```

---

## Écran 3 — Favoris

> Même écran que `QuoteDisplayScreen`, mais avec `titleOverride: 'Favoris'`
> Le badge affiche la catégorie réelle de chaque citation

```
┌─────────────────────────────────────┐
│                                     │
│  ← Favoris                      ☰  │
│                                     │
│                        ╔══════════╗ │
│                        ║ MOTIVATION║ │
│                        ╚══════════╝ │
│                                     │
│  ‹   « Le succès n'est pas      ›   │
│      final, l'échec n'est pas       │
│      fatal… »                       │
│                                     │
│        - Winston Churchill          │
│                                     │
│              1 / 3                  │
│                                     │
│        🔁              ❤️ (rouge)   │
│                        📋           │
│                        ↗️           │
│                                     │
└─────────────────────────────────────┘
```

---

## Navigation globale

```
HomeScreen
    │
    ├── tap sur une carte ──────────────► QuoteDisplayScreen (catégorie)
    │                                           │
    ├── menu ☰ → Citation aléatoire ────────────┤
    │                                           │
    ├── menu ☰ → Voir mes favoris ──────────► QuoteDisplayScreen (favoris)
    │                                           │
    └── 🔍 recherche → tap résultat ────────────┘
```

---

## Palette de couleurs

| Rôle                  | Couleur hex   | Aperçu        |
|-----------------------|---------------|---------------|
| Fond principal        | `#13051F`     | Violet très sombre |
| Dégradé haut          | `#17051F`     | Violet nuit   |
| Dégradé milieu        | `#2A0B46`     | Violet profond |
| Dégradé bas           | `#14051D`     | Presque noir  |
| Badge catégorie       | `#4512A8` 78% | Violet moyen  |
| Carte recherche       | `#25113B`     | Violet foncé  |
| Favori actif          | `redAccent`   | Rouge vif     |
| Texte principal       | `white`       | Blanc         |
| Texte secondaire      | `white70`     | Blanc 70%     |
| Flèches nav           | `white54`     | Blanc 54%     |
