import 'package:yoodee1/models/plats.dart';
import 'package:yoodee1/models/restaurants.dart';

class RestaurantService {
  List<Restaurant> _getMockRestaurants() {
    return [
      // ========== RESTAURANTS TRADITIONNELS ==========
      Restaurant(
        id: 'le_tajine',
        name: 'Le Tajine',
        address: 'Mustapha ali koudja, El Biar',
        phone: '+213 56174 80 55',
        imageUrl: 'assets/restaurants/le_tajine.jpg',
        category: 'traditionnel',
        rating: 4.7,
        description:
            "Un restaurant traditionnel proposant des tajines et couscous authentiques, avec une ambiance chaleureuse.",
        plats: [
          Plat(
            id: '1',
            name: 'Couscous royal',
            description:
                'Couscous riche en légumes, viandes et merguez savoureuses.',
            originalPrice: 1000,
            discountedPrice: 900,
            discountPercentage: 10,
            imageUrl: 'assets/plats/couscous.jpg',
          ),
          Plat(
            id: '2',
            name: 'Tajine poulet légumes',
            description:
                'Tajine au poulet tendre avec légumes frais et épices traditionnelles.',
            originalPrice: 1200,
            discountedPrice: 1080,
            discountPercentage: 10,
            imageUrl: 'assets/plats/tajine_poulet.jpg',
          ),
          Plat(
            id: '3',
            name: 'Tajine agneau pruneaux',
            description:
                'Tajine d’agneau mijoté aux pruneaux et amandes, parfumé aux épices.',
            originalPrice: 1400,
            discountedPrice: 1260,
            discountPercentage: 10,
            imageUrl: 'assets/plats/tajine_agneau.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'el_walima',
        name: 'El Walima',
        address: '22, rue Ahmed Zabana, Alger Centre',
        phone: '+213 549049664',
        imageUrl: 'assets/restaurants/el_walima.jpg',
        category: 'traditionnel',
        rating: 4.5,
        description:
            "Cuisine algérienne raffinée avec plats traditionnels et ambiance conviviale.",
        plats: [
          Plat(
            id: '4',
            name: 'Couscous viande',
            description:
                'Couscous préparé avec de la viande tendre et légumes frais.',
            originalPrice: 1500,
            discountedPrice: 1350,
            discountPercentage: 10,
            imageUrl: 'assets/plats/couscous_viande.jpg',
          ),
          Plat(
            id: '5',
            name: 'Tajine poulet aux olives',
            description:
                'Tajine de poulet mijoté avec olives et citron confit.',
            originalPrice: 1300,
            discountedPrice: 1170,
            discountPercentage: 10,
            imageUrl: 'assets/plats/tajine_olives.jpg',
          ),
          Plat(
            id: '6',
            name: 'Chakhchoukha',
            description:
                'Plat traditionnel à base de pâte et viande, épicé à souhait.',
            originalPrice: 1400,
            discountedPrice: 1260,
            discountPercentage: 10,
            imageUrl: 'assets/plats/chakhchooukha.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'dar_el_soltane',
        name: 'Dar el Soltane',
        address: 'Casbah, Alger centre',
        phone: '+213 6257 47 61',
        imageUrl: 'assets/restaurants/dar_el_soltane.jpg',
        category: 'traditionnel',
        rating: 4.3,
        description:
            "Restaurant historique au cœur de la Casbah, proposant plats traditionnels algériens.",
        plats: [
          Plat(
            id: '7',
            name: 'Couscous poisson',
            description: 'Couscous parfumé avec filet de poisson frais.',
            originalPrice: 1600,
            discountedPrice: 1440,
            discountPercentage: 10,
            imageUrl: 'assets/plats/couscous_poisson.jpg',
          ),
          Plat(
            id: '8',
            name: 'Tajine kefta',
            description:
                'Tajine aux boulettes de viande avec sauce tomate et épices.',
            originalPrice: 1400,
            discountedPrice: 1260,
            discountPercentage: 10,
            imageUrl: 'assets/plats/tajine_kefta.jpg',
          ),
          Plat(
            id: '9',
            name: 'Baklava maison',
            description: 'Dessert sucré traditionnel, aux noix et miel.',
            originalPrice: 600,
            discountedPrice: 540,
            discountPercentage: 10,
            imageUrl: 'assets/plats/baklava.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'el_maida',
        name: 'El Maida',
        address: 'Ben Aknoun, Alger',
        phone: '+213 540049664',
        imageUrl: 'assets/restaurants/el_maida.jpg',
        category: 'traditionnel',
        rating: 4.2,
        description:
            "Plats traditionnels savoureux avec une touche moderne dans un cadre convivial.",
        plats: [
          Plat(
            id: '10',
            name: 'Couscous végétarien',
            description: 'Couscous riche en légumes frais et épices légères.',
            originalPrice: 1200,
            discountedPrice: 1080,
            discountPercentage: 10,
            imageUrl: 'assets/plats/couscous_vegetarien.jpg',
          ),
          Plat(
            id: '12',
            name: 'Salade mechouia',
            description: 'Salade grillée aux poivrons et tomates fraîches.',
            originalPrice: 600,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/salade_mechouia.jpg',
          ),
        ],
      ),

      // ========== COFFEE SHOPS ==========
      Restaurant(
        id: 'the_heaven',
        name: 'The Heaven',
        address: 'Place Didouche Mourad - Alger',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/the_heaven.jpg',
        category: 'coffeeshops',
        rating: 4.6,
        description:
            "Café moderne offrant cafés, desserts et snacks gourmands.",
        plats: [
          Plat(
            id: '13',
            name: 'Cappuccino',
            description: 'Café crémeux au lait mousseux.',
            originalPrice: 500,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/cappuccino.jpg',
          ),
          Plat(
            id: '14',
            name: 'Cheesecake',
            description: 'Dessert au fromage frais et base biscuitée.',
            originalPrice: 800,
            discountedPrice: 720,
            discountPercentage: 10,
            imageUrl: 'assets/plats/cheesecake.jpg',
          ),
          Plat(
            id: '15',
            name: 'Latte Macchiato',
            description: 'Café au lait avec mousse légère et caramel.',
            originalPrice: 550,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/latte.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'kahwa_wa_kitab',
        name: 'Kahwa wa Kitab',
        address: '18 rue cinta, Hydra - Alger',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/kahwa_wa_kitab.jpg',
        category: 'coffeeshops',
        rating: 4.4,
        description:
            "Café cosy idéal pour étudier ou se détendre, avec pâtisseries et boissons chaudes.",
        plats: [
          Plat(
            id: '16',
            name: 'Thé à la menthe',
            description: 'Thé marocain traditionnel à la menthe fraîche.',
            originalPrice: 300,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/the_menthe.jpg',
          ),
          Plat(
            id: '17',
            name: 'Croissant au beurre',
            description: 'Croissant frais et feuilleté pour le petit déjeuner.',
            originalPrice: 350,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/croissant.jpg',
          ),
          Plat(
            id: '18',
            name: 'Muffin chocolat',
            description: 'Muffin moelleux au chocolat noir.',
            originalPrice: 400,
            discountedPrice: 360,
            discountPercentage: 10,
            imageUrl: 'assets/plats/muffin.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'librosia',
        name: 'Librosia',
        address: 'Rue Sfindja, El Biar - Alger',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/librosia.jpg',
        category: 'coffeeshops',
        rating: 4.3,
        description:
            "Café chaleureux avec une sélection de cafés spéciaux et pâtisseries maison.",
        plats: [
          Plat(
            id: '19',
            name: 'Americano',
            description: 'Café filtre classique et corsé.',
            originalPrice: 400,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/americano.jpg',
          ),
          Plat(
            id: '20',
            name: 'Brownie chocolat',
            description: 'Brownie fondant au chocolat noir.',
            originalPrice: 500,
            discountedPrice: 450,
            discountPercentage: 10,
            imageUrl: 'assets/plats/brownie.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'laurel_cafe',
        name: 'Laurel Café',
        address: 'Rue Didouche Mourad - Alger',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/laurel_cafe.jpg',
        category: 'coffeeshops',
        rating: 4.2,
        description:
            "Petit café cosy avec boissons chaudes, pâtisseries et ambiance relaxante.",
        plats: [
          Plat(
            id: '22',
            name: 'Mocha',
            description: 'Café au chocolat et lait mousseux.',
            originalPrice: 550,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/mocha.jpg',
          ),
          Plat(
            id: '23',
            name: 'Tarte aux pommes',
            description: 'Tarte sucrée aux pommes caramélisées.',
            originalPrice: 700,
            discountedPrice: 630,
            discountPercentage: 10,
            imageUrl: 'assets/plats/tarte_pommes.jpg',
          ),
        ],
      ),

      // ======= FAST FOOD =======
      Restaurant(
        id: 'burger_house',
        name: 'Burger House',
        address: 'Cité 40 logements BI 3C local 7, Babezzouar',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/burger_house.jpg',
        category: 'fastfood',
        rating: 4.3,
        description:
            "Burgers gourmands et frites croustillantes pour un repas rapide et savoureux.",
        plats: [
          Plat(
            id: '25',
            name: 'Classic Burger',
            description:
                'Burger classique avec cheddar, salade et sauce maison.',
            originalPrice: 900,
            discountedPrice: 810,
            discountPercentage: 10,
            imageUrl: 'assets/plats/classic_burger.jpg',
          ),
          Plat(
            id: '26',
            name: 'Cheeseburger',
            description: 'Burger avec double cheddar et sauce spéciale.',
            originalPrice: 1000,
            discountedPrice: 900,
            discountPercentage: 10,
            imageUrl: 'assets/plats/cheeseburger.jpg',
          ),
          Plat(
            id: '27',
            name: 'Frites maison',
            description:
                'Frites dorées et croustillantes, parfaites en accompagnement.',
            originalPrice: 400,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/frites.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'eat_club',
        name: 'EAT CLUB',
        address: '15, rue Abane Ramdane, Alger centre',
        phone: '+215 655 45 45 61',
        imageUrl: 'assets/restaurants/eat_club.jpg',
        category: 'fastfood',
        rating: 4.1,
        description:
            "Fast-food moderne proposant burgers, wraps et snacks gourmands.",
        plats: [
          Plat(
            id: '28',
            name: 'Wrap poulet',
            description: 'Wrap garni de poulet mariné et légumes frais.',
            originalPrice: 850,
            discountedPrice: 765,
            discountPercentage: 10,
            imageUrl: 'assets/plats/wrap_poulet.jpg',
          ),
          Plat(
            id: '30',
            name: 'Nuggets',
            description: 'Nuggets de poulet croustillants et savoureux.',
            originalPrice: 500,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/nuggets.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'taccozza',
        name: 'Taccozza',
        address: 'Garidi, Kouba',
        phone: '+215 561 74 88 89',
        imageUrl: 'assets/restaurants/taccozza.jpg',
        category: 'fastfood',
        rating: 4.2,
        description: "Pizzeria et fast-food avec pizzas, burgers et pâtes.",
        plats: [
          Plat(
            id: '31',
            name: 'Pizza Margherita',
            description: 'Pizza classique avec sauce tomate et mozzarella.',
            originalPrice: 1200,
            discountedPrice: 1080,
            discountPercentage: 10,
            imageUrl: 'assets/plats/pizza_margherita.jpg',
          ),
          Plat(
            id: '32',
            name: 'Pizza Pepperoni',
            description: 'Pizza avec pepperoni et fromage fondu.',
            originalPrice: 1400,
            discountedPrice: 1260,
            discountPercentage: 10,
            imageUrl: 'assets/plats/pizza_pepperoni.jpg',
          ),
          Plat(
            id: '33',
            name: 'Pâtes Alfredo',
            description: 'Pâtes à la sauce crémeuse Alfredo.',
            originalPrice: 1300,
            discountedPrice: 1170,
            discountPercentage: 10,
            imageUrl: 'assets/plats/pates_alfredo.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'two_guys',
        name: 'Two guys',
        address: '17, Rue Didouche Mourad, Alger Centre',
        phone: '+213 54-90-49-724',
        imageUrl: 'assets/restaurants/two_guys.jpg',
        category: 'fastfood',
        rating: 4.0,
        description:
            "Fast-food branché avec burgers, sandwichs et boissons fraîches.",
        plats: [
          Plat(
            id: '34',
            name: 'Double Cheeseburger',
            description: 'Burger avec double fromage et steak juteux.',
            originalPrice: 1100,
            discountedPrice: 990,
            discountPercentage: 10,
            imageUrl: 'assets/plats/double_cheeseburger.jpg',
          ),
          Plat(
            id: '35',
            name: 'Hot Dog',
            description: 'Hot dog classique avec moutarde et ketchup.',
            originalPrice: 600,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/hotdog.jpg',
          ),
        ],
      ),

      // ======= RESTAURANTS INTERNATIONAUX ==========
      Restaurant(
        id: 'alfredo_trattoria',
        name: 'Alfredo Trattoria',
        address: 'Rue KHODJAT EL DIELD, Bir Mourad Rais',
        phone: '+213 55123698',
        imageUrl: 'assets/restaurants/alfredo_trattoria.jpg',
        category: 'restau',
        rating: 4.6,
        description:
            "Restaurant italien authentique proposant pizzas, pâtes et plats raffinés.",
        plats: [
          Plat(
            id: '37',
            name: 'Spaghetti Carbonara',
            description:
                'Pâtes spaghetti avec sauce crémeuse, lardons et parmesan.',
            originalPrice: 1400,
            discountedPrice: 1260,
            discountPercentage: 10,
            imageUrl: 'assets/plats/spaghetti_carbonara.jpg',
          ),
          Plat(
            id: '38',
            name: 'Pizza Quattro Formaggi',
            description:
                'Pizza aux quatre fromages fondus et délicatement parfumée.',
            originalPrice: 1500,
            discountedPrice: 1350,
            discountPercentage: 10,
            imageUrl: 'assets/plats/pizza_quattro.jpg',
          ),
          Plat(
            id: '39',
            name: 'Lasagne Bolognese',
            description:
                'Lasagne traditionnelle à la sauce bolognaise et fromage gratiné.',
            originalPrice: 1600,
            discountedPrice: 1440,
            discountPercentage: 10,
            imageUrl: 'assets/plats/lasagne.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'beef_cote',
        name: 'Beef Côte',
        address: '7 Bd du 11 Decembre 1960, El Biar',
        phone: '+213 554 22 245',
        imageUrl: 'assets/restaurants/beef_cote.jpg',
        category: 'restau',
        rating: 4.5,
        description:
            "Steakhouse haut de gamme avec viandes de qualité et plats généreux.",
        plats: [
          Plat(
            id: '40',
            name: 'Entrecôte',
            description:
                'Entrecôte grillée servie avec frites et sauce au choix.',
            originalPrice: 2000,
            discountedPrice: 1800,
            discountPercentage: 10,
            imageUrl: 'assets/plats/entrecote.jpg',
          ),
          Plat(
            id: '41',
            name: 'Côte de bœuf',
            description:
                'Côte de bœuf fondante accompagnée de légumes grillés.',
            originalPrice: 2500,
            discountedPrice: 2250,
            discountPercentage: 10,
            imageUrl: 'assets/plats/cote_boeuf.jpg',
          ),
          Plat(
            id: '42',
            name: 'Salade César',
            description:
                'Salade fraîche avec poulet grillé, croûtons et parmesan.',
            originalPrice: 800,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/salade_cesar.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'le_bardo',
        name: 'Le Bardo',
        address: '135 Rue Didouche Mourad, Sidi M\'Hamed',
        phone: '+213 77182325',
        imageUrl: 'assets/restaurants/le_bardo.jpg',
        category: 'restau',
        rating: 4.4,
        description:
            "Cuisine raffinée internationale et méditerranéenne dans un cadre élégant.",
        plats: [
          Plat(
            id: '43',
            name: 'Filet de saumon',
            description: 'Saumon grillé servi avec légumes et sauce citronnée.',
            originalPrice: 1800,
            discountedPrice: 1620,
            discountPercentage: 10,
            imageUrl: 'assets/plats/saumon.jpg',
          ),
          Plat(
            id: '44',
            name: 'Risotto aux champignons',
            description: 'Risotto crémeux aux champignons frais et parmesan.',
            originalPrice: 1500,
            discountedPrice: 1350,
            discountPercentage: 10,
            imageUrl: 'assets/plats/risotto.jpg',
          ),
          Plat(
            id: '45',
            name: 'Tiramisu',
            description:
                'Dessert italien traditionnel avec café et mascarpone.',
            originalPrice: 700,
            discountedPrice: 630,
            discountPercentage: 10,
            imageUrl: 'assets/plats/tiramisu.jpg',
          ),
        ],
      ),
      Restaurant(
        id: 'new_town',
        name: 'New Town',
        address: 'Rue Mohamed Khider, Zéralda',
        phone: '+213 667985641',
        imageUrl: 'assets/restaurants/new_town.jpg',
        category: 'restau',
        rating: 4.3,
        description:
            "Restaurant moderne proposant une cuisine variée pour tous les goûts.",
        plats: [
          Plat(
            id: '46',
            name: 'Burger Gourmet',
            description: 'Burger avec fromage, bacon et sauce spéciale.',
            originalPrice: 1200,
            discountedPrice: 1080,
            discountPercentage: 10,
            imageUrl: 'assets/plats/burger_gourmet.jpg',
          ),
          Plat(
            id: '47',
            name: 'Poulet rôti',
            description: 'Poulet rôti aux herbes servi avec pommes de terre.',
            originalPrice: 1400,
            discountedPrice: 1260,
            discountPercentage: 10,
            imageUrl: 'assets/plats/poulet_roti.jpg',
          ),
          Plat(
            id: '48',
            name: 'Salade méditerranéenne',
            description:
                'Salade fraîche avec tomates, concombre, olives et feta.',
            originalPrice: 800,
            discountedPrice: null,
            discountPercentage: null,
            imageUrl: 'assets/plats/salade_mediterraneenne.jpg',
          ),
        ],
      ),
    ];
  }

  // Récupère les restaurants par catégorie
  Future<List<Restaurant>> getRestaurantsByCategory(String category) async {
    await Future.delayed(Duration(milliseconds: 500));
    final restaurants = _getMockRestaurants();
    return restaurants
        .where((restaurant) => restaurant.category == category)
        .toList();
  }

  // Récupère un restaurant par son ID
  Future<Restaurant?> getRestaurantById(String restaurantId) async {
    await Future.delayed(Duration(milliseconds: 300));
    final restaurants = _getMockRestaurants();
    try {
      return restaurants.firstWhere(
        (restaurant) => restaurant.id == restaurantId,
      );
    } catch (e) {
      return null;
    }
  }
}
