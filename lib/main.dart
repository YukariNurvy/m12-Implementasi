import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThriftMateStore(),
      child: const ThriftMateEcoApp(),
    ),
  );
}

// ============================================================
// THEME — mempertahankan identitas visual ThriftMate yang lama
// ============================================================

class EcoColors {
  static const forest = Color(0xFF304B38);
  static const leaf = Color(0xFF718A68);
  static const sage = Color(0xFFE2E9DC);
  static const pale = Color(0xFFF3F4EC);
  static const canvas = Color(0xFFFAFAF5);
  static const ink = Color(0xFF252B25);
  static const muted = Color(0xFF858B81);
  static const line = Color(0xFFE8E9E1);
  static const peach = Color(0xFFF2E5D9);
}

class ThriftMateEcoApp extends StatelessWidget {
  const ThriftMateEcoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ThriftMate',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: EcoColors.canvas,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(seedColor: EcoColors.forest),
        appBarTheme: const AppBarTheme(
          backgroundColor: EcoColors.canvas,
          foregroundColor: EcoColors.forest,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

// ============================================================
// MODEL OBJECT — contoh State bertipe Object pada Modul M10
// ============================================================

class ThriftProduct {
  final int id;
  final String name;
  final String category;
  final String condition;
  final int price;
  final String description;
  final IconData icon;
  final Color tint;

  const ThriftProduct({
    required this.id,
    required this.name,
    required this.category,
    required this.condition,
    required this.price,
    required this.description,
    required this.icon,
    required this.tint,
  });
}

// ============================================================
// PROVIDER — bool, String, int, List, Object
// ============================================================

class ThriftMateStore extends ChangeNotifier {
  bool _showGrid = true; // bool
  String _selectedCategory = 'All'; // String
  String _searchQuery = ''; // String
  int _cartCount = 0; // int
  int _selectedTab = 0; // int
  final List<int> _favoriteIds = <int>[]; // List<int>
  final List<ThriftProduct> _cart = <ThriftProduct>[]; // List<Object>
  final List<ThriftProduct> _products = const [
    ThriftProduct(
      id: 1,
      name: 'Vintage Denim Jacket',
      category: 'Outerwear',
      condition: 'Very Good',
      price: 125000,
      description: 'Jaket denim preloved dengan kondisi sangat baik. Cocok untuk gaya kasual sehari-hari.',
      icon: Icons.checkroom_outlined,
      tint: EcoColors.sage,
    ),
    ThriftProduct(
      id: 2,
      name: 'Classic Knit Sweater',
      category: 'Tops',
      condition: 'Good',
      price: 85000,
      description: 'Sweater rajut klasik yang nyaman digunakan dan mudah dipadukan.',
      icon: Icons.dry_cleaning_outlined,
      tint: EcoColors.peach,
    ),
    ThriftProduct(
      id: 3,
      name: 'Canvas Everyday Bag',
      category: 'Accessories',
      condition: 'Very Good',
      price: 65000,
      description: 'Tas kanvas sederhana untuk aktivitas harian. Masih bersih dan layak pakai.',
      icon: Icons.shopping_bag_outlined,
      tint: EcoColors.pale,
    ),
    ThriftProduct(
      id: 4,
      name: 'Relaxed Cotton Shirt',
      category: 'Tops',
      condition: 'Like New',
      price: 70000,
      description: 'Kemeja katun dengan potongan relaxed. Kondisi seperti baru.',
      icon: Icons.checkroom_outlined,
      tint: EcoColors.sage,
    ),
    ThriftProduct(
      id: 5,
      name: 'Minimalist Crossbody',
      category: 'Accessories',
      condition: 'Good',
      price: 55000,
      description: 'Tas selempang minimalis yang praktis untuk membawa barang penting.',
      icon: Icons.backpack_outlined,
      tint: EcoColors.peach,
    ),
    ThriftProduct(
      id: 6,
      name: 'Soft Linen Outer',
      category: 'Outerwear',
      condition: 'Very Good',
      price: 110000,
      description: 'Outer berbahan linen dengan warna netral dan kondisi terawat.',
      icon: Icons.checkroom_outlined,
      tint: EcoColors.pale,
    ),
  ];

  bool get showGrid => _showGrid;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  int get cartCount => _cartCount;
  int get selectedTab => _selectedTab;
  List<ThriftProduct> get products => List.unmodifiable(_products);
  List<ThriftProduct> get cart => List.unmodifiable(_cart);

  List<ThriftProduct> get favorites => _products
      .where((product) => _favoriteIds.contains(product.id))
      .toList(growable: false);

  List<ThriftProduct> get visibleProducts {
    return _products.where((product) {
      final matchesCategory = _selectedCategory == 'All' ||
          product.category == _selectedCategory;
      final query = _searchQuery.toLowerCase();
      final matchesSearch = product.name.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList(growable: false);
  }

  void selectTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void setGridView(bool value) {
    _showGrid = value;
    notifyListeners();
  }

  void toggleFavorite(ThriftProduct product) {
    if (_favoriteIds.contains(product.id)) {
      _favoriteIds.remove(product.id);
    } else {
      _favoriteIds.add(product.id);
    }
    notifyListeners();
  }

  bool isFavorite(ThriftProduct product) =>
      _favoriteIds.contains(product.id);

  void addToCart(ThriftProduct product) {
    _cart.add(product);
    _cartCount = _cart.length;
    notifyListeners();
  }

  void removeFromCart(int index) {
    if (index >= 0 && index < _cart.length) {
      _cart.removeAt(index);
      _cartCount = _cart.length;
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    _cartCount = 0;
    notifyListeners();
  }
}

// ============================================================
// M09 — NAVIGATION: BottomNavigationBar, Drawer, Navigator
// ============================================================

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  static const _pages = <Widget>[
    HomePage(),
    ExplorePage(),
    FavoritesPage(),
    EcoImpactPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ThriftMateStore>();

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 22,
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                color: EcoColors.forest,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.eco_outlined,
                  color: Colors.white, size: 19),
            ),
            const SizedBox(width: 9),
            const Text(
              'ThriftMate',
              style: TextStyle(
                color: EcoColors.forest,
                fontWeight: FontWeight.w800,
                letterSpacing: -.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Keranjang',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartPage()),
            ),
            icon: Badge(
              isLabelVisible: store.cartCount > 0,
              label: Text('${store.cartCount}'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: const ThriftMateDrawer(),
      body: IndexedStack(
        index: store.selectedTab,
        children: _pages,
      ),

      // M12 — Floating Action Button Menu untuk aksi cepat.
      floatingActionButton: FloatingActionButton(
        tooltip: 'Quick actions',
        backgroundColor: EcoColors.forest,
        foregroundColor: Colors.white,
        onPressed: () => _showQuickActions(context, store),
        child: const Icon(Icons.bolt_rounded),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: store.selectedTab,
        onDestinationSelected: store.selectTab,
        backgroundColor: Colors.white,
        indicatorColor: EcoColors.sage,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_rounded),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Icon(Icons.spa_outlined),
            label: 'Impact',
          ),
        ],
      ),
    );
  }

  // FAB Menu: beberapa tindakan dikelompokkan dalam satu panel.
  void _showQuickActions(BuildContext context, ThriftMateStore store) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: EcoColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: SizedBox(
                  width: 38,
                  child: Divider(thickness: 3, color: EcoColors.line),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Quick actions',
                style: TextStyle(
                  color: EcoColors.forest,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: const Icon(Icons.search_rounded,
                    color: EcoColors.forest),
                title: const Text('Explore collection'),
                subtitle: const Text('Browse available pre-loved items'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  store.selectTab(1);
                },
              ),
              ListTile(
                leading: const Icon(Icons.shopping_bag_outlined,
                    color: EcoColors.forest),
                title: const Text('Open shopping cart'),
                subtitle: Text('${store.cartCount} item(s) in your cart'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartPage()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.favorite_border_rounded,
                    color: EcoColors.forest),
                title: const Text('View favorites'),
                subtitle: const Text('See your saved items'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  store.selectTab(2);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ThriftMateDrawer extends StatelessWidget {
  const ThriftMateDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: EcoColors.canvas,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
              child: Row(
                children: [
                  Container(
                    width: 43,
                    height: 43,
                    decoration: const BoxDecoration(
                      color: EcoColors.forest,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.eco_outlined,
                        color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ThriftMate',
                          style: TextStyle(
                            color: EcoColors.forest,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          )),
                      Text('Pre-loved, re-loved.',
                          style: TextStyle(
                              color: EcoColors.muted, fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(color: EcoColors.line),
            _DrawerItem(
              icon: Icons.person_outline,
              title: 'Profile',
              onTap: () => _open(context, const SimpleInfoPage(
                title: 'Profile',
                message: 'Halaman profil pengguna ThriftMate.',
                icon: Icons.person_outline,
              )),
            ),
            _DrawerItem(
              icon: Icons.receipt_long_outlined,
              title: 'My Orders',
              onTap: () => _open(context, const SimpleInfoPage(
                title: 'My Orders',
                message: 'Riwayat pesanan akan ditampilkan di sini.',
                icon: Icons.receipt_long_outlined,
              )),
            ),
            _DrawerItem(
              icon: Icons.settings_outlined,
              title: 'Settings',
              onTap: () => _open(context, const SimpleInfoPage(
                title: 'Settings',
                message: 'Pengaturan aplikasi ThriftMate.',
                icon: Icons.settings_outlined,
              )),
            ),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text('THRIFTMATE • SHOP THOUGHTFULLY',
                  style: TextStyle(
                    color: EcoColors.leaf,
                    fontSize: 9,
                    letterSpacing: 1,
                    fontWeight: FontWeight.w800,
                  )),
            ),
          ],
        ),
      ),
    );
  }

  void _open(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 23),
      leading: Icon(icon, color: EcoColors.forest),
      title: Text(title,
          style: const TextStyle(
              color: EcoColors.ink, fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.chevron_right, color: EcoColors.muted),
      onTap: onTap,
    );
  }
}

// ============================================================
// HOME
// ============================================================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ThriftMateStore>();
    final featured = store.products.take(2).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
      children: [
        const Text('A MORE THOUGHTFUL WAY TO SHOP',
            style: TextStyle(
              color: EcoColors.leaf,
              fontSize: 9,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w800,
            )),
        const SizedBox(height: 8),
        const Text(
          'Find something\nworth loving again.',
          style: TextStyle(
            color: EcoColors.ink,
            fontSize: 28,
            height: 1.12,
            fontWeight: FontWeight.w800,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 9),
        const Text(
          'Discover pre-loved pieces and give them a new story.',
          style: TextStyle(color: EcoColors.muted, fontSize: 12),
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(19),
          decoration: BoxDecoration(
            color: EcoColors.forest,
            borderRadius: BorderRadius.circular(23),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('SECONDHAND, FIRST CHOICE',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 9,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w800,
                  )),
              const SizedBox(height: 12),
              const Text('Good finds.\nSmaller footprint.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                  )),
              const SizedBox(height: 14),
              Align(
                alignment: Alignment.centerLeft,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: EcoColors.forest,
                  ),
                  onPressed: () => store.selectTab(1),
                  child: const Text('Explore collection'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const SectionTitle(
          title: 'Featured finds',
          subtitle: 'A few pieces waiting for a new home.',
        ),
        const SizedBox(height: 13),
        ...featured.map((product) => Padding(
              padding: const EdgeInsets.only(bottom: 11),
              child: ProductListCard(product: product),
            )),
        const SizedBox(height: 10),
        const SectionTitle(
          title: 'Shop with purpose',
          subtitle: 'Small choices, meaningful changes.',
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: EcoColors.sage,
            borderRadius: BorderRadius.circular(17),
          ),
          child: const Row(
            children: [
              Icon(Icons.eco_outlined, color: EcoColors.forest, size: 27),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Choosing pre-loved items helps keep useful clothing in circulation.',
                  style: TextStyle(
                    color: EcoColors.forest,
                    fontSize: 11,
                    height: 1.45,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================
// M11 — DYNAMIC UI SELECTION
// Pilih kategori, pencarian, dan tampilan Grid/List.
// Ini implementasi berdasarkan konsep umum karena modul M11 tidak tersedia.
// ============================================================

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ThriftMateStore>();
    const categories = ['All', 'Tops', 'Outerwear', 'Accessories'];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle(
                title: 'Explore collection',
                subtitle: 'Find your next pre-loved favorite.',
              ),
              const SizedBox(height: 14),
              TextField(
                onChanged: store.setSearchQuery,
                decoration: InputDecoration(
                  hintText: 'Search items...',
                  hintStyle:
                      const TextStyle(color: EcoColors.muted, fontSize: 12),
                  prefixIcon: const Icon(Icons.search, color: EcoColors.leaf),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: EcoColors.line),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: EcoColors.line),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: EcoColors.leaf),
                  ),
                ),
              ),
              const SizedBox(height: 13),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((category) {
                    final selected = store.selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: selected,
                        onSelected: (_) => store.selectCategory(category),
                        selectedColor: EcoColors.sage,
                        backgroundColor: Colors.white,
                        labelStyle: TextStyle(
                          color: selected ? EcoColors.forest : EcoColors.muted,
                          fontSize: 11,
                          fontWeight:
                              selected ? FontWeight.w800 : FontWeight.w500,
                        ),
                        side: const BorderSide(color: EcoColors.line),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 9),
              Row(
                children: [
                  Text(
                    '${store.visibleProducts.length} items found',
                    style: const TextStyle(
                      color: EcoColors.muted,
                      fontSize: 10,
                    ),
                  ),
                  const Spacer(),
                  // M12 — Segmented Button: memilih satu mode tampilan.
                  SegmentedButton<bool>(
                    showSelectedIcon: false,
                    style: ButtonStyle(
                      visualDensity: VisualDensity.compact,
                      textStyle: const WidgetStatePropertyAll(
                        TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
                      ),
                      foregroundColor: WidgetStateProperty.resolveWith(
                        (states) => states.contains(WidgetState.selected)
                            ? EcoColors.forest
                            : EcoColors.muted,
                      ),
                    ),
                    segments: const [
                      ButtonSegment<bool>(
                        value: true,
                        icon: Icon(Icons.grid_view_rounded, size: 15),
                        label: Text('Grid'),
                      ),
                      ButtonSegment<bool>(
                        value: false,
                        icon: Icon(Icons.view_list_rounded, size: 15),
                        label: Text('List'),
                      ),
                    ],
                    selected: <bool>{store.showGrid},
                    onSelectionChanged: (selection) {
                      store.setGridView(selection.first);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: store.visibleProducts.isEmpty
              ? const EmptyState(
                  icon: Icons.search_off_rounded,
                  title: 'No items found',
                  message: 'Coba kata kunci atau kategori yang lain.',
                )
              : store.showGrid
                  ? GridView.builder(
                      padding: const EdgeInsets.fromLTRB(22, 0, 22, 22),
                      itemCount: store.visibleProducts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 11,
                        mainAxisSpacing: 11,
                        childAspectRatio: .78,
                      ),
                      itemBuilder: (context, index) => ProductGridCard(
                        product: store.visibleProducts[index],
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(22, 0, 22, 22),
                      itemCount: store.visibleProducts.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: 10),
                      itemBuilder: (context, index) => ProductListCard(
                        product: store.visibleProducts[index],
                      ),
                    ),
        ),
      ],
    );
  }
}

// ============================================================
// FAVORITES
// ============================================================

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<ThriftMateStore>().favorites;

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: 'Your favorites',
            subtitle: 'Pieces you have saved for later.',
          ),
          const SizedBox(height: 15),
          Expanded(
            child: favorites.isEmpty
                ? const EmptyState(
                    icon: Icons.favorite_border_rounded,
                    title: 'No favorites yet',
                    message: 'Tap the heart on an item to save it here.',
                  )
                : ListView.separated(
                    itemCount: favorites.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) =>
                        ProductListCard(product: favorites[index]),
                  ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// M12 — DYNAMIC UI ACTIONS
// Button hierarchy digunakan sesuai prioritas:
// FilledButton = aksi utama, OutlinedButton = aksi sekunder,
// TextButton = aksi ringan, IconButton = aksi berbasis ikon.
// SegmentedButton mengatur pilihan Grid/List dan FAB menyediakan
// menu tindakan cepat yang relevan dengan halaman aplikasi.
// ============================================================

// ============================================================
// PRODUCT COMPONENTS + NAVIGATOR DETAIL
// ============================================================

class ProductGridCard extends StatelessWidget {
  final ThriftProduct product;
  const ProductGridCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ThriftMateStore>();
    final favorite = store.isFavorite(product);

    return InkWell(
      borderRadius: BorderRadius.circular(17),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductDetailPage(product: product),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: EcoColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: product.tint,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(product.icon,
                        color: EcoColors.forest, size: 42),
                  ),
                  Positioned(
                    top: 5,
                    right: 5,
                    child: _FavoriteButton(
                      selected: favorite,
                      onTap: () => store.toggleFavorite(product),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 9),
            Text(product.category.toUpperCase(),
                style: const TextStyle(
                  color: EcoColors.leaf,
                  fontSize: 8,
                  letterSpacing: .8,
                  fontWeight: FontWeight.w800,
                )),
            const SizedBox(height: 4),
            Text(product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: EcoColors.ink,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                )),
            const SizedBox(height: 5),
            Text(_rupiah(product.price),
                style: const TextStyle(
                  color: EcoColors.forest,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                )),
          ],
        ),
      ),
    );
  }
}

class ProductListCard extends StatelessWidget {
  final ThriftProduct product;
  const ProductListCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ThriftMateStore>();
    final favorite = store.isFavorite(product);

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductDetailPage(product: product),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: EcoColors.line),
        ),
        child: Row(
          children: [
            Container(
              width: 67,
              height: 67,
              decoration: BoxDecoration(
                color: product.tint,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(product.icon, color: EcoColors.forest, size: 29),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.category.toUpperCase(),
                      style: const TextStyle(
                        color: EcoColors.leaf,
                        fontSize: 8,
                        letterSpacing: .8,
                        fontWeight: FontWeight.w800,
                      )),
                  const SizedBox(height: 4),
                  Text(product.name,
                      style: const TextStyle(
                        color: EcoColors.ink,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      )),
                  const SizedBox(height: 5),
                  Text(_rupiah(product.price),
                      style: const TextStyle(
                        color: EcoColors.forest,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      )),
                ],
              ),
            ),
            _FavoriteButton(
              selected: favorite,
              onTap: () => store.toggleFavorite(product),
            ),
          ],
        ),
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  final bool selected;
  final VoidCallback onTap;
  const _FavoriteButton({required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withOpacity(.92),
      shape: const CircleBorder(),
      child: IconButton(
        tooltip: selected ? 'Remove from favorites' : 'Add to favorites',
        visualDensity: VisualDensity.compact,
        constraints: const BoxConstraints.tightFor(width: 34, height: 34),
        onPressed: onTap,
        icon: Icon(
          selected ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: 17,
          color: selected ? EcoColors.forest : EcoColors.muted,
        ),
      ),
    );
  }
}

class ProductDetailPage extends StatelessWidget {
  final ThriftProduct product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product detail')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Container(
            height: 240,
            decoration: BoxDecoration(
              color: product.tint,
              borderRadius: BorderRadius.circular(23),
            ),
            child: Icon(product.icon, color: EcoColors.forest, size: 90),
          ),
          const SizedBox(height: 22),
          Text(product.category.toUpperCase(),
              style: const TextStyle(
                color: EcoColors.leaf,
                fontSize: 10,
                letterSpacing: 1,
                fontWeight: FontWeight.w800,
              )),
          const SizedBox(height: 7),
          Text(product.name,
              style: const TextStyle(
                color: EcoColors.ink,
                fontSize: 24,
                fontWeight: FontWeight.w800,
              )),
          const SizedBox(height: 8),
          Text(_rupiah(product.price),
              style: const TextStyle(
                color: EcoColors.forest,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              )),
          const SizedBox(height: 18),
          _InfoTile(label: 'Condition', value: product.condition),
          const SizedBox(height: 9),
          _InfoTile(label: 'Category', value: product.category),
          const SizedBox(height: 18),
          const Text('Description',
              style: TextStyle(
                color: EcoColors.ink,
                fontWeight: FontWeight.w800,
              )),
          const SizedBox(height: 7),
          Text(product.description,
              style: const TextStyle(
                color: EcoColors.muted,
                height: 1.5,
                fontSize: 12,
              )),
          const SizedBox(height: 25),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: EcoColors.forest,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {
              context.read<ThriftMateStore>().addToCart(product);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Produk ditambahkan ke keranjang')),
              );
            },
            icon: const Icon(Icons.shopping_bag_outlined),
            label: const Text('Add to cart'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: EcoColors.forest,
              side: const BorderSide(color: EcoColors.leaf),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartPage()),
            ),
            child: const Text('View cart'),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;
  const _InfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: EcoColors.line),
      ),
      child: Row(
        children: [
          Text(label,
              style: const TextStyle(color: EcoColors.muted, fontSize: 11)),
          const Spacer(),
          Text(value,
              style: const TextStyle(
                color: EcoColors.ink,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              )),
        ],
      ),
    );
  }
}

// ============================================================
// M09 — LINEAR NAVIGATION: Cart -> Checkout -> Confirmation
// ============================================================

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ThriftMateStore>();
    final cart = store.cart;
    final total = cart.fold<int>(0, (sum, item) => sum + item.price);

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping cart')),
      body: cart.isEmpty
          ? const EmptyState(
              icon: Icons.shopping_bag_outlined,
              title: 'Your cart is empty',
              message: 'Produk yang ditambahkan akan muncul di sini.',
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(22),
                    itemCount: cart.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final product = cart[index];
                      return Container(
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: EcoColors.line),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 55,
                              height: 55,
                              decoration: BoxDecoration(
                                color: product.tint,
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: Icon(product.icon,
                                  color: EcoColors.forest),
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(product.name,
                                      style: const TextStyle(
                                        color: EcoColors.ink,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                      )),
                                  const SizedBox(height: 5),
                                  Text(_rupiah(product.price),
                                      style: const TextStyle(
                                        color: EcoColors.forest,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                      )),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () => store.removeFromCart(index),
                              icon: const Icon(Icons.delete_outline,
                                  color: EcoColors.muted),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(22, 15, 22, 22),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(top: BorderSide(color: EcoColors.line)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Text('Total',
                              style: TextStyle(
                                  color: EcoColors.muted, fontSize: 12)),
                          const Spacer(),
                          Text(_rupiah(total),
                              style: const TextStyle(
                                color: EcoColors.forest,
                                fontWeight: FontWeight.w800,
                                fontSize: 17,
                              )),
                        ],
                      ),
                      const SizedBox(height: 13),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: EcoColors.forest,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CheckoutPage(total: total),
                            ),
                          ),
                          child: const Text('Continue to checkout'),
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

class CheckoutPage extends StatelessWidget {
  final int total;
  const CheckoutPage({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const SectionTitle(
            title: 'Order summary',
            subtitle: 'Review your purchase before confirming.',
          ),
          const SizedBox(height: 15),
          _InfoTile(label: 'Payment method', value: 'Cash on delivery (demo)'),
          const SizedBox(height: 10),
          _InfoTile(label: 'Delivery', value: 'Standard delivery (demo)'),
          const SizedBox(height: 10),
          _InfoTile(label: 'Total payment', value: _rupiah(total)),
          const SizedBox(height: 25),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: EcoColors.forest,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {
              context.read<ThriftMateStore>().clearCart();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const OrderConfirmationPage(),
                ),
                (route) => route.isFirst,
              );
            },
            child: const Text('Confirm order'),
          ),
        ],
      ),
    );
  }
}

class OrderConfirmationPage extends StatelessWidget {
  const OrderConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order status')),
      body: EmptyState(
        icon: Icons.check_circle_outline_rounded,
        title: 'Order confirmed!',
        message: 'Ini simulasi alur checkout untuk praktikum. Belum terhubung ke pembayaran atau backend.',
        action: TextButton(
          onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
          child: const Text('Back to ThriftMate'),
        ),
      ),
    );
  }
}

// ============================================================
// ECO IMPACT — mempertahankan konten dan gaya halaman awal
// ============================================================

class EcoImpactPage extends StatelessWidget {
  const EcoImpactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 30),
      children: const [
        _ImpactIntro(),
        SizedBox(height: 22),
        _ImpactHero(),
        SizedBox(height: 25),
        SectionTitle(
          title: 'Your positive footprint',
          subtitle: 'Small choices, meaningful changes.',
        ),
        SizedBox(height: 13),
        _MetricGrid(),
        SizedBox(height: 25),
        SectionTitle(
          title: 'Your impact journey',
          subtitle: 'A look at your thrifting activity.',
        ),
        SizedBox(height: 13),
        _JourneyCard(),
        SizedBox(height: 25),
        SectionTitle(
          title: 'Good habits to keep',
          subtitle: 'Simple ways to make each find count.',
        ),
        SizedBox(height: 13),
        _HabitCard(
          icon: Icons.checkroom_outlined,
          title: 'Choose pre-loved first',
          description:
              'Give quality clothing another chapter before buying new.',
          tag: 'SHOP THOUGHTFULLY',
        ),
        SizedBox(height: 10),
        _HabitCard(
          icon: Icons.favorite_border_rounded,
          title: 'Care for what you own',
          description:
              'Wash gently, repair small issues, and wear your pieces longer.',
          tag: 'MAKE IT LAST',
        ),
        SizedBox(height: 22),
        _FooterNote(),
      ],
    );
  }
}

class _ImpactIntro extends StatelessWidget {
  const _ImpactIntro();

  @override
  Widget build(BuildContext context) => const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('YOUR ECO JOURNEY',
              style: TextStyle(
                color: EcoColors.leaf,
                fontSize: 9,
                letterSpacing: 1.7,
                fontWeight: FontWeight.w800,
              )),
          SizedBox(height: 8),
          Text(
            'Good for your closet.\nKinder to the planet.',
            style: TextStyle(
              color: EcoColors.ink,
              fontSize: 28,
              height: 1.12,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Every pre-loved find is a chance to make fashion more circular.',
            style: TextStyle(
              color: EcoColors.muted,
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      );
}

class _ImpactHero extends StatelessWidget {
  const _ImpactHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: EcoColors.forest,
        borderRadius: BorderRadius.circular(23),
        image: const DecorationImage(
          image: NetworkImage(
              'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=1000'),
          fit: BoxFit.cover,
          opacity: .13,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text('YOUR THRIFT IMPACT',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 9,
                      letterSpacing: 1.4,
                      fontWeight: FontWeight.w800,
                    )),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('THIS YEAR',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                      letterSpacing: .8,
                    )),
              ),
            ],
          ),
          const SizedBox(height: 17),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('12',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 49,
                    height: 1,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -2,
                  )),
              Padding(
                padding: EdgeInsets.only(left: 9, bottom: 6),
                child: Text('items re-loved',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    )),
              ),
            ],
          ),
          const SizedBox(height: 9),
          const Text(
            'You are helping good clothes stay in circulation.',
            style: TextStyle(
                color: Colors.white70, fontSize: 10.5, height: 1.4),
          ),
          const SizedBox(height: 19),
          Container(height: 1, color: Colors.white.withOpacity(.2)),
          const SizedBox(height: 13),
          const Row(
            children: [
              Icon(Icons.auto_awesome,
                  color: Color(0xFFD9E6C9), size: 16),
              SizedBox(width: 7),
              Expanded(
                child: Text(
                  'Keep going — your next find adds to the story.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(Icons.arrow_forward_rounded,
                  color: Colors.white, size: 17),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricGrid extends StatelessWidget {
  const _MetricGrid();

  @override
  Widget build(BuildContext context) {
    const metrics = [
      _MetricData(Icons.recycling_outlined, '12', 'Pre-loved items',
          'CLOTHING', EcoColors.sage),
      _MetricData(Icons.water_drop_outlined, '—', 'Water saved',
          'NOT TRACKED', EcoColors.peach),
      _MetricData(Icons.park_outlined, '—', 'CO₂ avoided',
          'NOT TRACKED', EcoColors.pale),
      _MetricData(Icons.favorite_border_rounded, '8', 'Items shared',
          'COMMUNITY', Color(0xFFEDE8DE)),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: metrics.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 11,
        mainAxisSpacing: 11,
        childAspectRatio: 1.22,
      ),
      itemBuilder: (context, index) => _MetricCard(data: metrics[index]),
    );
  }
}

class _MetricData {
  final IconData icon;
  final String value;
  final String label;
  final String footnote;
  final Color tint;

  const _MetricData(
      this.icon, this.value, this.label, this.footnote, this.tint);
}

class _MetricCard extends StatelessWidget {
  final _MetricData data;
  const _MetricCard({required this.data});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: EcoColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: data.tint,
                borderRadius: BorderRadius.circular(10),
              ),
              child:
                  Icon(data.icon, color: EcoColors.forest, size: 17),
            ),
            const Spacer(),
            Text(data.value,
                style: const TextStyle(
                  color: EcoColors.ink,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -.7,
                )),
            const SizedBox(height: 2),
            Text(data.label,
                style: const TextStyle(
                  color: EcoColors.ink,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                )),
            const SizedBox(height: 5),
            Text(data.footnote,
                style: const TextStyle(
                  color: EcoColors.muted,
                  fontSize: 7.5,
                  letterSpacing: .8,
                  fontWeight: FontWeight.w700,
                )),
          ],
        ),
      );
}

class _JourneyCard extends StatelessWidget {
  const _JourneyCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: EcoColors.line),
      ),
      child: const Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Your 2026 activity',
                    style: TextStyle(
                      color: EcoColors.ink,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    )),
              ),
              _SmallTag(text: '12 ITEMS'),
            ],
          ),
          SizedBox(height: 17),
          _JourneyRow(
            month: 'JAN — MAR',
            detail: 'Building your pre-loved collection',
            count: '3',
            active: true,
          ),
          _JourneyRow(
            month: 'APR — JUN',
            detail: 'Finding new stories for old pieces',
            count: '5',
            active: true,
          ),
          _JourneyRow(
            month: 'JUL — SEP',
            detail: 'Sharing and re-loving more',
            count: '4',
            active: true,
          ),
          _JourneyRow(
            month: 'OCT — DEC',
            detail: 'Your next chapter starts here',
            count: '—',
            active: false,
            last: true,
          ),
        ],
      ),
    );
  }
}

class _SmallTag extends StatelessWidget {
  final String text;
  const _SmallTag({required this.text});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: EcoColors.sage,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(text,
            style: const TextStyle(
              color: EcoColors.forest,
              fontSize: 8,
              fontWeight: FontWeight.w800,
            )),
      );
}

class _JourneyRow extends StatelessWidget {
  final String month;
  final String detail;
  final String count;
  final bool active;
  final bool last;

  const _JourneyRow({
    required this.month,
    required this.detail,
    required this.count,
    required this.active,
    this.last = false,
  });

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 22,
            child: Column(
              children: [
                Container(
                  width: 19,
                  height: 19,
                  decoration: BoxDecoration(
                    color: active ? EcoColors.forest : EcoColors.pale,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    active
                        ? Icons.check_rounded
                        : Icons.more_horiz_rounded,
                    color: active ? Colors.white : EcoColors.muted,
                    size: 12,
                  ),
                ),
                if (!last)
                  Container(width: 1, height: 34, color: EcoColors.line),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 1, bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(month,
                      style: TextStyle(
                        color:
                            active ? EcoColors.forest : EcoColors.muted,
                        fontSize: 8,
                        letterSpacing: .8,
                        fontWeight: FontWeight.w800,
                      )),
                  const SizedBox(height: 3),
                  Text(detail,
                      style: const TextStyle(
                          color: EcoColors.ink, fontSize: 9.5)),
                ],
              ),
            ),
          ),
          Text(count,
              style: TextStyle(
                color: active ? EcoColors.forest : EcoColors.muted,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              )),
        ],
      );
}

class _HabitCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String tag;

  const _HabitCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.tag,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: EcoColors.line),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: EcoColors.sage,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, color: EcoColors.forest, size: 21),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                        color: EcoColors.ink,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      )),
                  const SizedBox(height: 4),
                  Text(description,
                      style: const TextStyle(
                        color: EcoColors.muted,
                        fontSize: 9,
                        height: 1.4,
                      )),
                  const SizedBox(height: 6),
                  Text(tag,
                      style: const TextStyle(
                        color: EcoColors.leaf,
                        fontSize: 7,
                        letterSpacing: .9,
                        fontWeight: FontWeight.w800,
                      )),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded,
                color: EcoColors.muted, size: 13),
          ],
        ),
      );
}

class _FooterNote extends StatelessWidget {
  const _FooterNote();

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: EcoColors.pale,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline_rounded,
                color: EcoColors.leaf, size: 16),
            SizedBox(width: 9),
            Expanded(
              child: Text(
                'Impact figures shown here are sample interface data. Water and CO₂ estimates are not calculated; connect verified product or lifecycle data before presenting them as real savings.',
                style: TextStyle(
                  color: EcoColors.muted,
                  fontSize: 8.5,
                  height: 1.45,
                ),
              ),
            ),
          ],
        ),
      );
}

// ============================================================
// SHARED UI
// ============================================================

class SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  const SectionTitle({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                color: EcoColors.ink,
                fontSize: 16,
                fontWeight: FontWeight.w800,
                letterSpacing: -.35,
              )),
          const SizedBox(height: 4),
          Text(subtitle,
              style: const TextStyle(
                  color: EcoColors.muted, fontSize: 10.5)),
        ],
      );
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: EcoColors.leaf, size: 43),
              const SizedBox(height: 12),
              Text(title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: EcoColors.ink,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  )),
              const SizedBox(height: 6),
              Text(message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: EcoColors.muted,
                    fontSize: 11,
                    height: 1.5,
                  )),
              if (action != null) ...[
                const SizedBox(height: 12),
                action!,
              ],
            ],
          ),
        ),
      );
}

class SimpleInfoPage extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;

  const SimpleInfoPage({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: EmptyState(icon: icon, title: title, message: message),
    );
  }
}

String _rupiah(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    buffer.write(digits[i]);
    final remaining = digits.length - i - 1;
    if (remaining > 0 && remaining % 3 == 0) buffer.write('.');
  }
  return 'Rp${buffer.toString()}';
}
