import 'citations.dart';

class DonneesCitations {
  static const List<Citation> allQuotes = [
    Citation(
      id: 'motivation-1',
      author: 'Winston Churchill',
      text: "Le succes n'est pas final, l'echec n'est pas fatal : c'est le courage de continuer qui compte.",
      category: QuoteCategory.motivation,
    ),
    Citation(
      id: 'motivation-2',
      author: 'Mark Twain',
      text: "Ils ne savaient pas que c'etait impossible, alors ils l'ont fait.",
      category: QuoteCategory.motivation,
    ),
    Citation(
      id: 'motivation-3',
      author: 'Peter Drucker',
      text: "La meilleure facon de predire l'avenir, c'est de le creer.",
      category: QuoteCategory.motivation,
    ),
    Citation(
      id: 'motivation-4',
      author: 'Vidal Sassoon',
      text: "Le seul endroit ou le succes vient avant le travail, c'est dans le dictionnaire.",
      category: QuoteCategory.motivation,
    ),
    Citation(
      id: 'citation-1',
      author: 'Albert Einstein',
      text: "La logique vous menera d'un point A a un point B. L'imagination vous menera partout.",
      category: QuoteCategory.citation,
    ),
    Citation(
      id: 'citation-2',
      author: 'Confucius',
      text: "Choisissez un travail que vous aimez et vous n'aurez pas a travailler un seul jour de votre vie.",
      category: QuoteCategory.citation,
    ),
    Citation(
      id: 'citation-3',
      author: 'Oscar Wilde',
      text: "Soyez vous-meme, tous les autres sont deja pris.",
      category: QuoteCategory.citation,
    ),
    Citation(
      id: 'citation-4',
      author: 'Victor Hugo',
      text: "La forme, c'est le fond qui remonte a la surface.",
      category: QuoteCategory.citation,
    ),
    Citation(
      id: 'proverbe-1',
      author: 'Proverbe',
      text: "Petit a petit, l'oiseau fait son nid.",
      category: QuoteCategory.proverbe,
    ),
    Citation(
      id: 'proverbe-2',
      author: 'Proverbe',
      text: "Qui va lentement va surement.",
      category: QuoteCategory.proverbe,
    ),
    Citation(
      id: 'proverbe-3',
      author: 'Proverbe',
      text: "Apres la pluie vient le beau temps.",
      category: QuoteCategory.proverbe,
    ),
    Citation(
      id: 'proverbe-4',
      author: 'Proverbe',
      text: "L'union fait la force.",
      category: QuoteCategory.proverbe,
    ),
    Citation(
      id: 'africain-1',
      author: 'Proverbe africain',
      text: "Seul on va plus vite, ensemble on va plus loin.",
      category: QuoteCategory.africain,
    ),
    Citation(
      id: 'africain-2',
      author: 'Proverbe africain',
      text: "Quand les racines sont profondes, il n'y a pas de raison de craindre le vent.",
      category: QuoteCategory.africain,
    ),
    Citation(
      id: 'africain-3',
      author: 'Proverbe africain',
      text: "Le mensonge donne des fleurs mais pas de fruits.",
      category: QuoteCategory.africain,
    ),
    Citation(
      id: 'africain-4',
      author: 'Proverbe africain',
      text: "L'enfant qui n'est pas embrace par le village le brulera pour sentir sa chaleur.",
      category: QuoteCategory.africain,
    ),
    Citation(
      id: 'amour-1',
      author: 'Victor Hugo',
      text: "Aimer, c'est savoir dire je t'aime sans parler.",
      category: QuoteCategory.amour,
    ),
    Citation(
      id: 'amour-2',
      author: 'Antoine de Saint-Exupery',
      text: "Aimer, ce n'est pas se regarder l'un l'autre, c'est regarder ensemble dans la meme direction.",
      category: QuoteCategory.amour,
    ),
    Citation(
      id: 'amour-3',
      author: 'Paul Valery',
      text: "L'amour consiste a etre bete ensemble.",
      category: QuoteCategory.amour,
    ),
    Citation(
      id: 'amour-4',
      author: 'Mere Teresa',
      text: "La ou il y a de l'amour, il y a de la vie.",
      category: QuoteCategory.amour,
    ),
    Citation(
      id: 'vie-1',
      author: 'Victor Hugo',
      text: "La vie est une fleur dont l'amour est le miel.",
      category: QuoteCategory.vie,
    ),
    Citation(
      id: 'vie-2',
      author: 'Mahatma Gandhi',
      text: "La vie est un mystere qu'il faut vivre, et non un probleme a resoudre.",
      category: QuoteCategory.vie,
    ),
    Citation(
      id: 'vie-3',
      author: 'George Sand',
      text: "Il n'y a qu'un bonheur dans la vie, c'est d'aimer et d'etre aime.",
      category: QuoteCategory.vie,
    ),
    Citation(
      id: 'vie-4',
      author: 'Seneque',
      text: "La vie, ce n'est pas d'attendre que les orages passent, c'est d'apprendre a danser sous la pluie.",
      category: QuoteCategory.vie,
    ),
    Citation(
      id: 'amitie-1',
      author: 'Aristote',
      text: "L'amitie est une ame en deux corps.",
      category: QuoteCategory.amitie,
    ),
    Citation(
      id: 'amitie-2',
      author: 'Francis Bacon',
      text: "L'amitie double les joies et reduit de moitie les peines.",
      category: QuoteCategory.amitie,
    ),
    Citation(
      id: 'amitie-3',
      author: 'Walter Winchell',
      text: "Un veritable ami est celui qui entre quand le reste du monde sort.",
      category: QuoteCategory.amitie,
    ),
    Citation(
      id: 'amitie-4',
      author: 'Edna Buchanan',
      text: "Les amis sont la famille que nous choisissons pour nous-memes.",
      category: QuoteCategory.amitie,
    ),
  ];

  static List<Citation> getQuotesByCategory(QuoteCategory category) {
    return allQuotes.where((quote) => quote.category == category).toList();
  }
}
