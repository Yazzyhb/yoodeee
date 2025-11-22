import '../models/menu_item_model.dart';

class MenuService {
  static final Map<String, List<MenuItemModel>> _menus = {
    "La Pietra": [
      MenuItemModel(
        name: "Pâtes Carbonara",
        price: 950.0,
        image: "assets/images/carbonara.jpg",
      ),
      MenuItemModel(
        name: "Pizza Margherita",
        price: 1100.0,
        image: "assets/images/marguerita.png",
      ),
      MenuItemModel(
        name: "Tiramisu",
        price: 600.0,
        image: "assets/images/tiramisu.jpg",
      ),
    ],
    "LaNapolitana": [
      MenuItemModel(
        name: "Pizza 4 Fromages",
        price: 1200.0,
        image: "assets/images/fromage.jpg",
      ),
      MenuItemModel(
        name: "Pâtes Bolognese",
        price: 1000.0,
        image: "assets/images/bolognese.jpg",
      ),
      MenuItemModel(
        name: "Gelato",
        price: 500.0,
        image: "assets/images/gelato.jpg",
      ),
    ],
    "La Bella": [
      MenuItemModel(
        name: "Lasagnes",
        price: 950.0,
        image: "assets/images/lasagne.jpg",
      ),
      MenuItemModel(
        name: "Pizza Pepperoni",
        price: 1250.0,
        image: "assets/images/peperoni.jpg",
      ),
      MenuItemModel(
        name: "Panna Cotta",
        price: 600.0,
        image: "assets/images/panacota.jpg",
      ),
    ],
     "Tacos World": [
      MenuItemModel(name: "Tacos Poulet", price: 800, image: "assets/images/Poulet.jpg"),
      MenuItemModel(name: "Tacos Viande", price: 900, image: "assets/images/viande.jpg"),
      MenuItemModel(name: "Tacos Mixte", price: 1000, image: "assets/images/mixte.jpg"),
    ],
    "Tacos King": [
      MenuItemModel(name: "Tacos Cheese", price: 850, image: "assets/images/cheese.jpg"),
      MenuItemModel(name: "Supreme Steak", price: 900, image: "assets/images/supreme.jpg"),
      MenuItemModel(name: "Tacos Zinger", price: 900, image: "assets/images/zinger.jpg"),

    ],
    "Prince Tacos": [
      MenuItemModel(name: "Tacos Gratiné", price: 850, image: "assets/images/gratiner.jpg"),
      MenuItemModel(name: "Miami Tacos", price: 900, image: "assets/images/miami.jpg"),
      MenuItemModel(name: "Twisty Tacos", price: 900, image: "assets/images/twisty.jpg"),
    ],

    "Pizza Bella": [
      MenuItemModel(name: "BBQ Poulet", price: 1200, image: "assets/images/BBQ.jpg"),
      MenuItemModel(name: "Pesto", price: 1100, image: "assets/images/pesto.jpg"),
      MenuItemModel(name: "Poulet Alfredo", price: 1100, image: "assets/images/alfredo.jpg"),
    ],
    "Savannah":[
      MenuItemModel(name: "Méditerranéenne", price: 1200, image: "assets/images/medi.jpg"),
      MenuItemModel(name: "Classic Veggie", price: 1100, image: "assets/images/veggie.jpg"),
      MenuItemModel(name: "Mushroom", price: 1100, image: "assets/images/mushroom.jpg"),
    ],
    "Pizza Fort":[
      MenuItemModel(name: "Sausage", price: 1200, image: "assets/images/sausage.jpg"),
      MenuItemModel(name: "Pizza Hawaii", price: 1100, image: "assets/images/huawai.jpg"),
      MenuItemModel(name: "Pizza New York", price: 1100, image: "assets/images/new york.jpg"),
    ],

    "Matcha House": [
      MenuItemModel(name: "Matcha Latte", price: 700, image: "assets/images/latte.jpg"),
      MenuItemModel(name: "Matcha Cake", price: 800, image: "assets/images/matchacake.jpg"),
      MenuItemModel(name: "Lemonade", price: 800, image: "assets/images/lemonade.jpg"),
    ],
    
    "Kingston": [
      MenuItemModel(name: "Matcha Vanille", price: 700, image: "assets/images/vanille.jpg"),
      MenuItemModel(name: "Chocolat Blanche", price: 800, image: "assets/images/white choc.jpg"),
      MenuItemModel(name: "Matcha Cacahuète", price: 800, image: "assets/images/peanut.jpg"),
    ],
    
    "Mouima Matcha": [
      MenuItemModel(name: "Matcha Fraise", price: 700, image: "assets/images/fraise.jpg"),
      MenuItemModel(name: "Pistachio", price: 800, image: "assets/images/pistachio.jpg"),
      MenuItemModel(name: "Caramel-Pomme", price: 800, image: "assets/images/caramel.jpg"),
    ],
    
    "Turque Délice": [
      MenuItemModel(name: "Kebab", price: 900, image: "assets/images/kebab.jpg"),
      MenuItemModel(name: "Baklava", price: 600, image: "assets/images/baklava.jpg"),
      MenuItemModel(name: "Manti", price: 600, image: "assets/images/manti.jpg"),
    ],
     "Konak": [
      MenuItemModel(name: "Borek", price: 900, image: "assets/images/borek.jpg"),
      MenuItemModel(name: "Simit", price: 600, image: "assets/images/simit.jpg"),
      MenuItemModel(name: "Beyti Kebab", price: 600, image: "assets/images/beyti.jpg"),
    ],
     "Tabaq Istanbul": [
      MenuItemModel(name: "Kasrali Pide", price: 900, image: "assets/images/pide.jpg"),
      MenuItemModel(name: "Houmous", price: 600, image: "assets/images/houmous.jpg"),
      MenuItemModel(name: "Katmar", price: 600, image: "assets/images/katmar.jpg"),
    ],
    "Milkshake Mania": [
      MenuItemModel(name: "Strawberry Shake", price: 650, image: "assets/images/strawberry.jpg"),
      MenuItemModel(name: "Chocolate Shake", price: 700, image: "assets/images/chocolate.jpg"),
      MenuItemModel(name: "Café-Noisette", price: 700, image: "assets/images/noisette.jpg"),
    ],
    "Gofrino": [
      MenuItemModel(name: "Orio-Caramel", price: 650, image: "assets/images/orio.jpg"),
      MenuItemModel(name: "Nutella-Banane", price: 700, image: "assets/images/nutella.jpg"),
      MenuItemModel(name: "Cookie Shake", price: 700, image: "assets/images/cookie.jpg"),
    ],
    "Le Monegasque": [
      MenuItemModel(name: "cerise Shake", price: 650, image: "assets/images/cerise.jpg"),
      MenuItemModel(name: "Caramel Beurre Salé", price: 700, image: "assets/images/beurre.jpg"),
      MenuItemModel(name: "Dattes Shake", price: 700, image: "assets/images/dattes.jpg"),
    ],
    "Smoothie Bar": [
      MenuItemModel(name: "Banane Smoothie", price: 600, image: "assets/images/banane.jpg"),
      MenuItemModel(name: "Mango Smoothie", price: 650, image: "assets/images/mango.jpg"),
      MenuItemModel(name: "Bowl Smoothie", price: 650, image: "assets/images/bowl.jpg"),
    ],
    "Softy": [
      MenuItemModel(name: "Tropical", price: 600, image: "assets/images/tropicale.jpg"),
      MenuItemModel(name: "Vert Smoothie", price: 650, image: "assets/images/vert.jpg"),
      MenuItemModel(name: "Protéiné", price: 650, image: "assets/images/protien.jpg"),
    ],
    "Fruitella": [
      MenuItemModel(name: "Pina Colada", price: 600, image: "assets/images/pinacolada.jpg"),
      MenuItemModel(name: "Healthy Smoothie", price: 650, image: "assets/images/healthy.jpg"),
      MenuItemModel(name: "Easy Smoothie", price: 650, image: "assets/images/easy.jpg"),
    ],
    "Glaces Paradis": [
      MenuItemModel(name: "Vanille ", price: 500, image: "assets/images/ice1.jpg"),
      MenuItemModel(name: "Chocolat ", price: 550, image: "assets/images/ice2.jpg"),
      MenuItemModel(name: "Fraise", price: 550, image: "assets/images/fraiseice.jpg"),
    ],
     "Gelato": [
      MenuItemModel(name: "Snikers", price: 500, image: "assets/images/snikers.jpg"),
      MenuItemModel(name: "Jouzia", price: 550, image: "assets/images/jouzia.jpg"),
      MenuItemModel(name: "Cassis", price: 550, image: "assets/images/cassis.jpg"),
    ],
     "Amarena": [
      MenuItemModel(name: "Pistache", price: 500, image: "assets/images/pistache.jpg"),
      MenuItemModel(name: "Mojito", price: 550, image: "assets/images/mojito.jpg"),
      MenuItemModel(name: "Orio", price: 550, image: "assets/images/orioice.jpg"),
    ],
    "Brunch Café": [
      MenuItemModel(name: "Pancakes", price: 700, image: "assets/images/pankake.jpg"),
      MenuItemModel(name: "Omelette", price: 600, image: "assets/images/omlette.jpg"),
      MenuItemModel(name: "Guaffres", price: 600, image: "assets/images/guaffre.jpg"),
    ],
    "Season Rooftop": [
      MenuItemModel(name: "Cerealo", price: 700, image: "assets/images/cerealo.jpg"),
      MenuItemModel(name: "Granola", price: 600, image: "assets/images/granola.jpg"),
      MenuItemModel(name: "Chia Pudding", price: 600, image: "assets/images/chia.jpg"),
    ],
    "Lunchy": [
      MenuItemModel(name: "Croissant Salé", price: 700, image: "assets/images/croissant.jpg"),
      MenuItemModel(name: "Sandwitch", price: 600, image: "assets/images/sandwitch.jpg"),
      MenuItemModel(name: "Healthy Lunch", price: 600, image: "assets/images/healthylunch.jpg"),
    ],
    "Indian Tandoor": [
      MenuItemModel(name: "Butter Chicken", price: 1200, image: "assets/images/butterindia.jpg"),
      MenuItemModel(name: "Biryani", price: 1100, image: "assets/images/biryani.jpg"),
      MenuItemModel(name: "Dal", price: 1100, image: "assets/images/dal.jpg"),
    ],
     "Taste Of India": [
      MenuItemModel(name: "Pani Puri", price: 1200, image: "assets/images/pani puri.jpg"),
      MenuItemModel(name: "Chaat", price: 1100, image: "assets/images/chaat.jpg"),
      MenuItemModel(name: "Gulab Jamun", price: 1100, image: "assets/images/gulab.jpg"),
    ],
     "Papadum": [
      MenuItemModel(name: "Naan", price: 1200, image: "assets/images/naan.jpg"),
      MenuItemModel(name: "Samosa", price: 1100, image: "assets/images/samosa.jpg"),
      MenuItemModel(name: "Aloo Gobi", price: 1100, image: "assets/images/allo.jpg"),
    ],
    "Iced Coffee House": [
      MenuItemModel(name: "Iced Latte", price: 600, image: "assets/images/latteice.jpg"),
      MenuItemModel(name: "Cold Brew", price: 650, image: "assets/images/brew.jpg"),
      MenuItemModel(name: "Iced Americano", price: 650, image: "assets/images/americano.jpg"),
    ],
     "The Brunch Box": [
      MenuItemModel(name: "Vietnamese Coffee", price: 600, image: "assets/images/vietnam.jpg"),
      MenuItemModel(name: "Caramel Macchiato", price: 650, image: "assets/images/machiato.jpg"),
      MenuItemModel(name: "Shaken Espresso", price: 650, image: "assets/images/espresso.jpg"),
    ],
     "Terracotta": [
      MenuItemModel(name: "Whipped Coffee", price: 600, image: "assets/images/whiped.jpg"),
      MenuItemModel(name: "Iced Cappuccino", price: 650, image: "assets/images/capuccino.jpg"),
      MenuItemModel(name: "Iced Frappé", price: 650, image: "assets/images/frappe.jpg"),
    ],
    "Sushi World": [
      MenuItemModel(name: "California Roll", price: 800, image: "assets/images/california.jpg"),
      MenuItemModel(name: "Salmon Nigiri", price: 900, image: "assets/images/salmon.jpg"),
      MenuItemModel(name: "Chirashizushi", price: 900, image: "assets/images/chira.jpg"),
    ],
    "Yuko Suchi": [
      MenuItemModel(name: "Futomaki", price: 800, image: "assets/images/futomaki.jpg"),
      MenuItemModel(name: "Uni Gunkan", price: 900, image: "assets/images/uni.jpg"),
      MenuItemModel(name: "Rainbow Uramaki ", price: 900, image: "assets/images/rainbow.jpg"),
    ],
    "Sushima": [
      MenuItemModel(name: "Ikura", price: 800, image: "assets/images/ikura.jpg"),
      MenuItemModel(name: "Hotate Nigiri", price: 900, image: "assets/images/hotate.jpg"),
      MenuItemModel(name: "Buri Nigiri", price: 900, image: "assets/images/buri.jpg"),
    ],

  };

  static List<MenuItemModel> menuFor(String restaurantName) {
    return _menus[restaurantName] ?? [];
  }
}
