import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'restaurant_list.dart';
// HomePage is a StatelessWidget because it doesn't need to change after being built
// All the data is static (hardcoded) for now
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Sets the background color for the entire page
      backgroundColor: Colors.grey[50],
      
      // body: The main content of the page
      // Column arranges children vertically (top to bottom)
      body: Column(
        children: [
          // ==================== HEADER SECTION ====================
          // This is the top part with gradient background, welcome text, and search bar
          _buildHeader(),
          
          // Expanded: Takes up all remaining space
          // This makes the scrollable content fill the screen
          Expanded(
            // SingleChildScrollView: Makes content scrollable
            // When content is too long, user can scroll down
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  
                  // ==================== CATEGORIES SECTION ====================
                  // The 4 category buttons (Restaurant, Fast food, etc.)
                  _buildCategories(),
                  
                  const SizedBox(height: 24),
                  
                  // ==================== DEALS SECTION ====================
                  // The grid of food cards with discounts
                  _buildDealsSection(),
                  
                  const SizedBox(height: 80), // Space for bottom nav
                ],
              ),
            ),
          ),
        ],
      ),
      
      // ==================== BOTTOM NAVIGATION ====================
      // The navigation bar at the bottom with 5 icons
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ==================== HEADER WIDGET ====================
  // This builds the top section with gradient background
  Widget _buildHeader() {
    return Container(
      // decoration: Adds styling to the container
      decoration: BoxDecoration(
        // gradient: Creates a smooth color transition
        // LinearGradient: Color changes in a straight line
        gradient: LinearGradient(
          // begin/end: Direction of gradient (top-left to bottom-right)
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          // colors: The colors to blend together - more vibrant!
          colors: [
            Color(0xFFFF6B35),  // Bright orange
            Color(0xFFFF8C61),  // Lighter orange
            Color(0xFFFFB088),  // Peachy orange
          ],
        ),
        // borderRadius: Curved bottom for fun look
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      // padding: Space inside the container (around the content)
      padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
      // Stack: Allows overlapping widgets for decorative circles
      child: Stack(
        children: [
          // Decorative circles in background for fun look
          Positioned(
            top: 20,
            right: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: -30,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          // Main content
          Column(
            // crossAxisAlignment: Horizontal alignment
            // start = align to the left
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ========== Welcome Text with emoji ==========
              Row(
                children: const [
                  Text(
                    '👋',
                    style: TextStyle(fontSize: 28),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Bienvenue dans yodee',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Prêt(e) à découvrir les bons plans ? 🍽️',
                style: TextStyle(
                  color: Colors.white,  // Full white instead of 70%
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 24),
              
              // ========== Search Bar with Icons ==========
              Row(
                children: [
                  // Notification Icon (left side)
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3), // More visible
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.notifications_outlined,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  
                  // Search Bar (middle - takes remaining space)
                  // Expanded: Makes this widget take all available space
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25), // Pill shape
                        // Add subtle shadow for depth
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 8),
                          Text(
                            'Rechercher...',
                            style: TextStyle(color: Colors.grey, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  
                  // QR Scanner Icon (right side)
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.qr_code_scanner,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==================== CATEGORIES WIDGET ====================
  // This builds the 4 category buttons
  Widget _buildCategories() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        // mainAxisAlignment: How to space children horizontally
        // spaceBetween: Equal space between items
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Each category button
          // Icons.soup_kitchen = soup bowl icon for traditional restaurant
          _buildCategoryButton(Icons.soup_kitchen, 'Restaurant\nTraditionnel','traditionnel'),
          _buildCategoryButton(Icons.dinner_dining, 'Restaurant ','restau'),
          _buildCategoryButton(Icons.fastfood, 'Fast food','fastfood'),
          // Icons.coffee = coffee cup icon (nicer than local_cafe)
          _buildCategoryButton(Icons.coffee, 'Coffee\nshops' ,'coffeeshops'),
        ],
      ),
    );
  }

  // ==================== SINGLE CATEGORY BUTTON ====================
  // This builds one category button (reusable)
  // Parameters: icon (the icon to show), label (the text below)
    Widget _buildCategoryButton(IconData icon, String label, String category) {
  return GestureDetector(
    onTap: () {
      // NAVIGATION VERS VOS PAGES - CHANGEZ SEULEMENT LE TEXTE 'traditionnel' SI BESOIN
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RestaurantListPage(category: category),
        ),
      );
    },
    child: Container(
      width: 80,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: Colors.red,
            size: 32,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}

  // ==================== DEALS SECTION ====================
  // This builds the grid of food cards
  Widget _buildDealsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.count(
          // GridView: Arranges children in a grid (rows and columns)
          // shrinkWrap: true = Grid only takes space it needs
          // physics: NeverScrollableScrollPhysics() = Disable grid scrolling
          // (We want the whole page to scroll, not just the grid)
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,  // 2 columns
            crossAxisSpacing: 16, // Space between columns
            mainAxisSpacing: 16,  // Space between rows
            childAspectRatio: 0.75, // Width/Height ratio of each card
            children: [
              _buildDealCard(
                'Chicken Fried',
                'Morceaux de poulet marinés au babeurre, panés aux épices',
                '600DA',
                '-7%',
                Icons.fastfood, // Placeholder icon (replace with image later)
              ),
              _buildDealCard(
                'Pizza peperoni',
                'pâte croustillante, fromage fondant, pepperoni croquant',
                '900DA',
                '-10%',
                Icons.local_pizza,
              ),
              _buildDealCard(
                'Chakchouka',
                'Galettes émiettées, sauce tomate épicée, viande hachée, œufs pochés',
                '400DA',
                '-7%',
                Icons.restaurant,
              ),
              _buildDealCard(
                'Gratin poulet',
                'Poulet tendre, pommes de terre, sauce béchamel crémeuse',
                '600DA',
                '-7%',
                Icons.dinner_dining,
              ),
            ],
          ),
    );
  }

  // ==================== SINGLE DEAL CARD ====================
  // This builds one food card (reusable)
  Widget _buildDealCard(
    String name,
    String description,
    String price,
    String discount,
    IconData icon,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ========== Image Section with Discount Badge ==========
          // Stack: Allows widgets to overlap
          // Used here to put discount badge on top of image
          Stack(
            children: [
              // Food Image (using icon as placeholder)
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Center(
                  child: Icon(
                    icon,
                    size: 60,
                    color: Colors.grey[400],
                  ),
                ),
              ),
              
              // Discount Badge (positioned on top-right)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    discount,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          // ========== Card Content ==========
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Food Name
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,  // Only 1 line
                  overflow: TextOverflow.ellipsis, // Add ... if too long
                ),
                const SizedBox(height: 4),
                
                // Description
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  maxLines: 2,  // Maximum 2 lines
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                
                // Price and Favorite Icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Icon(
                      Icons.favorite_border,
                      color: Colors.grey[400],
                      size: 20,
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

  // ==================== BOTTOM NAVIGATION ====================
  // This builds the bottom navigation bar with 5 icons
  Widget _buildBottomNav() {
    return Container(
      // decoration: Adds top border
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2), // Shadow goes upward
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Home icon (selected - orange)
          Icon(Icons.home, color: AppColors.primary, size: 28),
          // Explore icon (compass/map)
          Icon(Icons.explore_outlined, color: Colors.grey, size: 28),
          // Quiz icon (question mark)
          Icon(Icons.quiz_outlined, color: Colors.grey, size: 28),
          // Badge/Points icon (star/award)
          Icon(Icons.stars_outlined, color: Colors.grey, size: 28),
          // Profile icon (person)
          Icon(Icons.person_outline, color: Colors.grey, size: 28),
        ],
      ),
    );
  }
}