# NeoWisdom 🌳

Application mobile de citations, proverbes et sagesses du monde entier.  
Projet final de la formation Flutter dispensée par **Vizane** au sein de **Afrinas**.

---

## Aperçu

- 7 catégories : Motivation, Citations, Proverbes, Afrique, Amour, Vie, Amitié
- Navigation par swipe ou flèches
- Favoris persistants
- Historique des citations vues
- Recherche globale
- Sauvegarde dans la galerie photo
- Partage de citations
- Splash screen animé

---

## Prérequis

Avant de cloner ce projet, assure-toi d'avoir installé :

| Outil | Version recommandée | Lien |
|---|---|---|
| Flutter SDK | 3.10.x ou supérieur | https://docs.flutter.dev/get-started/install |
| Dart SDK | inclus avec Flutter | — |
| Android Studio | dernière version | https://developer.android.com/studio |
| Git | n'importe quelle version récente | https://git-scm.com |

Pour vérifier que Flutter est bien installé :

```bash
flutter doctor
```

Tous les éléments doivent afficher ✓ (sauf iOS si tu es sur Windows, c'est normal).

---

## Installation

### 1. Cloner le projet

```bash
git clone https://github.com/Ir-vital/NeoWisdom.git
cd NeoWisdom
```

### 2. Installer les dépendances

```bash
flutter pub get
```

### 3. Lancer l'app

Connecte un téléphone Android ou lance un émulateur, puis :

```bash
flutter run
```

Pour choisir un appareil spécifique :

```bash
flutter devices          # liste les appareils disponibles
flutter run -d <id>      # lance sur l'appareil choisi
```

---

## Structure du projet

```
lib/
├── main.dart                 → Point d'entrée de l'app
├── splash_screen.dart        → Écran de démarrage animé
├── home_screen.dart          → Écran d'accueil avec les catégories
├── affichage_citation.dart   → Écran de lecture des citations
├── citations.dart            → Modèles de données (Citation, FavoritesStore)
├── donnees_citations.dart    → Base de données des citations (28 citations)
└── historique_store.dart     → Gestion de l'historique des citations vues

assets/
└── images/                   → Images de fond par catégorie + logo + splash
```

---

## Dépendances principales

| Package | Rôle |
|---|---|
| `shared_preferences` | Persistance des favoris et de l'historique |
| `share_plus` | Partage de citations |
| `screenshot` | Capture de l'écran citation |
| `gal` | Sauvegarde dans la galerie photo Android/iOS |

---

## Construire l'APK (Android)

Pour générer un fichier `.apk` installable :

```bash
flutter build apk --release
```

Le fichier sera disponible dans :
```
build/app/outputs/flutter-apk/app-release.apk
```

---

## Problèmes fréquents

**`flutter pub get` échoue**
→ Vérifie ta connexion internet et relance la commande.

**L'émulateur ne démarre pas**
→ Ouvre Android Studio → Device Manager → démarre un émulateur.

**Erreur de disque plein pendant le build**
→ Libère de l'espace sur ton disque C: (minimum 2 GB recommandé).

**Les images n'apparaissent pas**
→ Vérifie que le dossier `assets/images/` est bien présent après le clone.

---

## Équipe

Projet réalisé dans le cadre de la formation Flutter — **Afrinas**

- **Vizane** — Formateur
- **Joël Shukuru** — Apprenant
- **Josué** — Apprenant
- **Sam Harvard** — Apprenant

---

## Licence

Projet éducatif — usage libre dans le cadre de la formation.
