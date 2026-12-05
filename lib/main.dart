import 'package:flutter/material.dart';

void main() => runApp(const ShopEasyApp());

class ShopEasyApp extends StatelessWidget {
  const ShopEasyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF176B5B);
    return MaterialApp(
      title: 'ShopEasy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8F6),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F8F6),
          surfaceTintColor: Colors.transparent,
        ),
      ),
      home: const ShopHomePage(),
    );
  }
}

class Product {
  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.stock,
    required this.icon,
    required this.color,
  });

  final String id;
  final String name;
  final String category;
  final String description;
  final double price;
  int stock;
  final IconData icon;
  final Color color;
}

class OrderLine {
  const OrderLine(this.productId, this.name, this.quantity, this.price);

  final String productId;
  final String name;
  final int quantity;
  final double price;
}

class ShopOrder {
  ShopOrder({
    required this.number,
    required this.lines,
    required this.address,
    required this.total,
    required this.paymentMethod,
  });

  final int number;
  final List<OrderLine> lines;
  final String address;
  final double total;
  final String paymentMethod;
  int stage = 0;

  String get status => const ['Processing', 'Shipped', 'Delivered'][stage];
}

class ShopHomePage extends StatefulWidget {
  const ShopHomePage({super.key});

  @override
  State<ShopHomePage> createState() => _ShopHomePageState();
}

class _ShopHomePageState extends State<ShopHomePage> {
  final List<Product> _products = [
    Product(
      id: 'bag',
      name: 'Everyday Backpack',
      category: 'Accessories',
      description: 'A lightweight everyday bag with room for all your essentials.',
      price: 54.99,
      stock: 12,
      icon: Icons.backpack_outlined,
      color: const Color(0xFFE6F0E7),
    ),
    Product(
      id: 'headphones',
      name: 'Studio Headphones',
      category: 'Electronics',
      description: 'Comfortable wireless headphones with rich, balanced sound.',
      price: 89.00,
      stock: 8,
      icon: Icons.headphones_outlined,
      color: const Color(0xFFE8E8F5),
    ),
    Product(
      id: 'bottle',
      name: 'Insulated Bottle',
      category: 'Home',
      description: 'A reusable stainless-steel bottle that keeps drinks cold.',
      price: 24.50,
      stock: 20,
      icon: Icons.water_drop_outlined,
      color: const Color(0xFFE1F1F1),
    ),
    Product(
      id: 'lamp',
      name: 'Desk Lamp',
      category: 'Home',
      description: 'A warm, adjustable lamp for your desk or bedside table.',
      price: 42.00,
      stock: 6,
      icon: Icons.lightbulb_outline,
      color: const Color(0xFFF5EEDC),
    ),
    Product(
      id: 'sneakers',
      name: 'City Sneakers',
      category: 'Fashion',
      description: 'Everyday comfort in a clean, versatile design.',
      price: 76.00,
      stock: 10,
      icon: Icons.directions_run_outlined,
      color: const Color(0xFFF5E6E2),
    ),
    Product(
      id: 'mug',
      name: 'Ceramic Mug Set',
      category: 'Home',
      description: 'Two sturdy ceramic mugs for a slower morning coffee.',
      price: 19.99,
      stock: 15,
      icon: Icons.coffee_outlined,
      color: const Color(0xFFEDE7E2),
    ),
  ];

  final Map<String, int> _cart = {};
  final Set<String> _saved = {};
  final List<ShopOrder> _orders = [];
  int _tab = 0;
  int _nextOrderNumber = 1001;
  String _query = '';
  String _category = 'All';
  bool _isAdmin = false;
  bool _showAdmin = false;
  String _customerName = 'Guest Shopper';
  String _customerEmail = 'guest@example.com';

  int get _cartCount => _cart.values.fold(0, (sum, quantity) => sum + quantity);

  double get _cartTotal => _cart.entries.fold(0, (total, entry) {
        final product = _products.firstWhere((item) => item.id == entry.key);
        return total + product.price * entry.value;
      });

  @override
  Widget build(BuildContext context) {
    final title = _showAdmin
        ? 'Store management'
        : const ['Discover', 'Saved items', 'Your cart', 'Your orders', 'Account'][_tab];
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.shopping_bag_rounded, color: Color(0xFF176B5B)),
            const SizedBox(width: 9),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
        actions: [
          if (!_showAdmin)
            IconButton(
              tooltip: 'Open cart',
              onPressed: () => setState(() => _tab = 2),
              icon: Badge(
                isLabelVisible: _cartCount > 0,
                label: Text('$_cartCount'),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          const SizedBox(width: 8),
        ],
      ),
      body: _showAdmin ? _buildAdmin() : _buildSelectedTab(),
      bottomNavigationBar: _showAdmin
          ? null
          : NavigationBar(
              selectedIndex: _tab,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              onDestinationSelected: (index) => setState(() => _tab = index),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.storefront_outlined), label: 'Shop'),
                NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Saved'),
                NavigationDestination(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart'),
                NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
                NavigationDestination(icon: Icon(Icons.person_outline), label: 'Account'),
              ],
            ),
    );
  }

  Widget _buildSelectedTab() {
    switch (_tab) {
      case 1:
        return _buildProductCollection(
          heading: 'Your wishlist',
          products: _products.where((product) => _saved.contains(product.id)).toList(),
          emptyMessage: 'Save products you love to find them here.',
        );
      case 2:
        return _buildCart();
      case 3:
        return _buildOrders();
      case 4:
        return _buildAccount();
      default:
        return _buildShop();
    }
  }

  Widget _buildShop() {
    final categories = ['All', ..._products.map((item) => item.category).toSet()];
    final products = _products.where((product) {
      final matchesCategory = _category == 'All' || product.category == _category;
      final normalizedQuery = _query.trim().toLowerCase();
      final matchesQuery = normalizedQuery.isEmpty ||
          product.name.toLowerCase().contains(normalizedQuery) ||
          product.category.toLowerCase().contains(normalizedQuery) ||
          product.description.toLowerCase().contains(normalizedQuery);
      return matchesCategory && matchesQuery;
    }).toList();

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Good things, picked for you',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        )),
                const SizedBox(height: 5),
                Text('Find something you’ll love today.',
                    style: TextStyle(color: Colors.grey.shade700)),
                const SizedBox(height: 18),
                TextField(
                  key: const Key('product-search'),
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search products',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFE9ECE9)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFE9ECE9)),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return ChoiceChip(
                        label: Text(category),
                        selected: _category == category,
                        onSelected: (_) => setState(() => _category = category),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        if (products.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: _EmptyState(
              icon: Icons.search_off,
              title: 'No matches found',
              message: 'Try another search or category.',
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.68,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => _ProductCard(
                  product: products[index],
                  saved: _saved.contains(products[index].id),
                  onSave: () => _toggleSaved(products[index]),
                  onAdd: () => _addToCart(products[index]),
                  onOpen: () => _showProductDetails(products[index]),
                ),
                childCount: products.length,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProductCollection({
    required String heading,
    required List<Product> products,
    required String emptyMessage,
  }) {
    if (products.isEmpty) {
      return _EmptyState(
        icon: Icons.favorite_border,
        title: heading,
        message: emptyMessage,
      );
    }
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
            child: Text(heading,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800)),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.68,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => _ProductCard(
                product: products[index],
                saved: true,
                onSave: () => _toggleSaved(products[index]),
                onAdd: () => _addToCart(products[index]),
                onOpen: () => _showProductDetails(products[index]),
              ),
              childCount: products.length,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCart() {
    if (_cart.isEmpty) {
      return const _EmptyState(
        icon: Icons.shopping_cart_outlined,
        title: 'Your cart is waiting',
        message: 'Add something you like and it will show up here.',
      );
    }
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            children: [
              for (final entry in _cart.entries)
                _CartLine(
                  product: _products.firstWhere((item) => item.id == entry.key),
                  quantity: entry.value,
                  onDecrease: () => _changeQuantity(entry.key, -1),
                  onIncrease: () => _changeQuantity(entry.key, 1),
                  onRemove: () => setState(() => _cart.remove(entry.key)),
                ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE9ECE9))),
            ),
            child: Column(
              children: [
                _PriceRow(label: 'Subtotal', amount: _cartTotal),
                const SizedBox(height: 5),
                const Text('Shipping and taxes calculated at checkout',
                    style: TextStyle(color: Colors.black54, fontSize: 12)),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _checkout,
                    icon: const Icon(Icons.lock_outline),
                    label: const Text('Continue to checkout'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOrders() {
    if (_orders.isEmpty) {
      return const _EmptyState(
        icon: Icons.receipt_long_outlined,
        title: 'No orders yet',
        message: 'When you place an order, its tracking updates will appear here.',
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      children: [
        for (final order in _orders.reversed)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text('Order #${order.number}',
                            style: const TextStyle(fontWeight: FontWeight.w700)),
                      ),
                      _StatusPill(status: order.status),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(order.lines.map((line) => '${line.quantity} × ${line.name}').join(', '),
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 5),
                  Text('Total  ${_money(order.total)}'),
                  Text(order.paymentMethod,
                      style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
                  const SizedBox(height: 12),
                  _TrackingSteps(stage: order.stage),
                  const SizedBox(height: 8),
                  Text('Delivering to ${order.address}',
                      style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildAccount() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        CircleAvatar(
          radius: 34,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(Icons.person_outline,
              size: 34, color: Theme.of(context).colorScheme.primary),
        ),
        const SizedBox(height: 12),
        const Text('Welcome to ShopEasy',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
        const SizedBox(height: 5),
        Text('Manage your shopping and order updates.',
            textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade700)),
        const SizedBox(height: 24),
        Card(
          child: Column(
            children: [
              const ListTile(
                leading: Icon(Icons.person_outline),
                title: Text('Shopping profile'),
                subtitle: Text('Guest account · no sign-in required'),
              ),
              const Divider(height: 1, indent: 56),
              ListTile(
                leading: const Icon(Icons.account_circle_outlined),
                title: Text(_customerName),
                subtitle: Text(_customerEmail),
                trailing: const Icon(Icons.edit_outlined),
                onTap: _editProfile,
              ),
              const Divider(height: 1, indent: 56),
              ListTile(
                leading: const Icon(Icons.receipt_long_outlined),
                title: const Text('Your orders'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => setState(() => _tab = 3),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: SwitchListTile(
            value: _isAdmin,
            onChanged: (value) => setState(() {
              _isAdmin = value;
              _showAdmin = false;
            }),
            secondary: const Icon(Icons.admin_panel_settings_outlined),
            title: const Text('Admin preview'),
            subtitle: const Text('Local demo only — not an access control system'),
          ),
        ),
        if (_isAdmin) ...[
          const SizedBox(height: 12),
          FilledButton.tonalIcon(
            onPressed: () => setState(() => _showAdmin = true),
            icon: const Icon(Icons.inventory_2_outlined),
            label: const Text('Manage products and orders'),
          ),
        ],
        const SizedBox(height: 18),
        Text(
          'Checkout in this preview is simulated. No payment details are collected and no charge is made.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildAdmin() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: Text('Inventory',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800)),
            ),
            FilledButton.tonalIcon(
              onPressed: _showAddProductDialog,
              icon: const Icon(Icons.add),
              label: const Text('Add product'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final product in _products)
          Card(
            child: ListTile(
              leading: _ProductIcon(product: product, size: 46),
              title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text('${product.category} · ${_money(product.price)} · '
                  '${product.stock} in stock'),
              trailing: PopupMenuButton<String>(
                tooltip: 'Manage ${product.name}',
                onSelected: (action) {
                  setState(() {
                    if (action == 'add') {
                      product.stock++;
                    } else if (action == 'remove' && product.stock > 0) {
                      product.stock--;
                    } else if (action == 'delete') {
                      _products.remove(product);
                      _cart.remove(product.id);
                      _saved.remove(product.id);
                    }
                  });
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'add', child: Text('Increase stock')),
                  PopupMenuItem(value: 'remove', child: Text('Decrease stock')),
                  PopupMenuItem(value: 'delete', child: Text('Remove product')),
                ],
              ),
            ),
          ),
        const SizedBox(height: 16),
        Text('Order management',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        if (_orders.isEmpty)
          const Card(
            child: ListTile(
              leading: Icon(Icons.inbox_outlined),
              title: Text('No customer orders yet'),
            ),
          )
        else
          for (final order in _orders.reversed)
            Card(
              child: ListTile(
                title: Text('Order #${order.number} · ${_money(order.total)}'),
                subtitle: Text('${order.status} · ${order.address}'),
                trailing: order.stage < 2
                    ? TextButton(
                        onPressed: () => setState(() => order.stage++),
                        child: Text(order.stage == 0 ? 'Mark shipped' : 'Mark delivered'),
                      )
                    : const Icon(Icons.check_circle_outline),
              ),
            ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => setState(() => _showAdmin = false),
          icon: const Icon(Icons.arrow_back),
          label: const Text('Back to shopping'),
        ),
      ],
    );
  }

  void _toggleSaved(Product product) {
    setState(() {
      if (!_saved.add(product.id)) _saved.remove(product.id);
    });
  }

  void _addToCart(Product product) {
    if ((_cart[product.id] ?? 0) >= product.stock) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No more ${product.name} available in stock.')),
      );
      return;
    }
    setState(() => _cart.update(product.id, (quantity) => quantity + 1, ifAbsent: () => 1));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} added to cart'),
        duration: const Duration(milliseconds: 900),
      ),
    );
  }

  void _changeQuantity(String productId, int change) {
    setState(() {
      final quantity = (_cart[productId] ?? 0) + change;
      if (quantity <= 0) {
        _cart.remove(productId);
      } else if (quantity <= _products.firstWhere((item) => item.id == productId).stock) {
        _cart[productId] = quantity;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('The requested quantity is not available.')),
        );
      }
    });
  }

  Future<void> _editProfile() async {
    final nameController = TextEditingController(text: _customerName);
    final emailController = TextEditingController(text: _customerEmail);
    final result = await showDialog<(String, String)>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = nameController.text.trim();
              final email = emailController.text.trim();
              if (name.isEmpty || !email.contains('@') || email.startsWith('@')) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Enter a name and a valid email address.')),
                );
                return;
              }
              Navigator.pop(dialogContext, (name, email));
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    nameController.dispose();
    emailController.dispose();
    if (result != null && mounted) {
      setState(() {
        _customerName = result.$1;
        _customerEmail = result.$2;
      });
    }
  }

  Future<void> _showProductDetails(Product product) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: _ProductIcon(product: product, size: 76),
        title: Text(product.name),
        content: Text('${product.description}\n\n${_money(product.price)}'
            '\n${product.stock > 0 ? '${product.stock} available' : 'Out of stock'}'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
          FilledButton(
            onPressed: product.stock > 0
                ? () {
                    Navigator.pop(context);
                    _addToCart(product);
                  }
                : null,
            child: const Text('Add to cart'),
          ),
        ],
      ),
    );
  }

  Future<void> _checkout() async {
    final addressController = TextEditingController();
    String paymentMethod = 'Demo payment (no charge)';
    final address = await showDialog<String>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Checkout'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Order total: ${_money(_cartTotal)}',
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 14),
                TextField(
                  controller: addressController,
                  decoration: const InputDecoration(
                    labelText: 'Delivery address',
                    hintText: 'Street, city, postal code',
                    border: OutlineInputBorder(),
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 14),
                const Text('Payment method'),
                RadioListTile<String>(
                  contentPadding: EdgeInsets.zero,
                  value: 'Demo payment (no charge)',
                  groupValue: paymentMethod,
                  title: const Text('Demo payment (no charge)'),
                  onChanged: (value) =>
                      setDialogState(() => paymentMethod = value!),
                ),
                RadioListTile<String>(
                  contentPadding: EdgeInsets.zero,
                  value: 'Cash on delivery',
                  groupValue: paymentMethod,
                  title: const Text('Cash on delivery'),
                  onChanged: (value) =>
                      setDialogState(() => paymentMethod = value!),
                ),
                Text(
                  'This prototype does not process payments or collect card details.',
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final value = addressController.text.trim();
                if (value.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Enter a delivery address to continue.')),
                  );
                  return;
                }
                final unavailable = _cart.entries.any((entry) =>
                    _products.firstWhere((product) => product.id == entry.key).stock <
                    entry.value);
                if (unavailable) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Some cart quantities are no longer in stock.'),
                    ),
                  );
                  return;
                }
                Navigator.pop(dialogContext, value);
              },
              child: const Text('Place order'),
            ),
          ],
        ),
      ),
    );
    addressController.dispose();
    if (!mounted || address == null || _cart.isEmpty) return;

    setState(() {
      final lines = _cart.entries.map((entry) {
        final product = _products.firstWhere((item) => item.id == entry.key);
        return OrderLine(product.id, product.name, entry.value, product.price);
      }).toList();
      final total = _cartTotal;
      for (final line in lines) {
        final product = _products.firstWhere((item) => item.id == line.productId);
        product.stock =
            (product.stock - line.quantity).clamp(0, product.stock).toInt();
      }
      _orders.add(ShopOrder(
        number: _nextOrderNumber++,
        lines: lines,
        address: address,
        total: total,
        paymentMethod: paymentMethod,
      ));
      _cart.clear();
      _tab = 3;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order placed. You can track its progress below.')),
    );
  }

  Future<void> _showAddProductDialog() async {
    final nameController = TextEditingController();
    final categoryController = TextEditingController();
    final priceController = TextEditingController();
    final stockController = TextEditingController(text: '1');
    final product = await showDialog<Product>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add a product'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
              TextField(
                  controller: categoryController,
                  decoration: const InputDecoration(labelText: 'Category')),
              TextField(
                controller: priceController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Price'),
              ),
              TextField(
                controller: stockController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Stock quantity'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = nameController.text.trim();
              final category = categoryController.text.trim();
              final price = double.tryParse(priceController.text);
              final stock = int.tryParse(stockController.text);
              if (name.isEmpty ||
                  category.isEmpty ||
                  price == null ||
                  !price.isFinite ||
                  price <= 0 ||
                  stock == null ||
                  stock < 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Enter a name, category, valid price and stock.')),
                );
                return;
              }
              Navigator.pop(
                dialogContext,
                Product(
                  id: 'custom-${DateTime.now().microsecondsSinceEpoch}',
                  name: name,
                  category: category,
                  description: '$name from our $category collection.',
                  price: price,
                  stock: stock,
                  icon: Icons.inventory_2_outlined,
                  color: const Color(0xFFE6F0E7),
                ),
              );
            },
            child: const Text('Save product'),
          ),
        ],
      ),
    );
    nameController.dispose();
    categoryController.dispose();
    priceController.dispose();
    stockController.dispose();
    if (product != null && mounted) setState(() => _products.add(product));
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.product,
    required this.saved,
    required this.onSave,
    required this.onAdd,
    required this.onOpen,
  });

  final Product product;
  final bool saved;
  final VoidCallback onSave;
  final VoidCallback onAdd;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                InkWell(
                  onTap: onOpen,
                  child: _ProductIcon(product: product, size: 72, expanded: true),
                ),
                Positioned(
                  top: 5,
                  right: 5,
                  child: IconButton.filledTonal(
                    tooltip: saved ? 'Remove from saved items' : 'Save item',
                    onPressed: onSave,
                    icon: Icon(saved ? Icons.favorite : Icons.favorite_border),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(11, 9, 11, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.category.toUpperCase(),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.7,
                    )),
                const SizedBox(height: 3),
                Text(product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Expanded(
                      child: Text(_money(product.price),
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                    ),
                    IconButton(
                      tooltip: 'Add to cart',
                      onPressed: product.stock > 0 ? onAdd : null,
                      icon: const Icon(Icons.add_shopping_cart),
                      visualDensity: VisualDensity.compact,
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

class _ProductIcon extends StatelessWidget {
  const _ProductIcon({
    required this.product,
    required this.size,
    this.expanded = false,
  });

  final Product product;
  final double size;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: expanded ? null : size,
      height: expanded ? null : size,
      color: product.color,
      alignment: Alignment.center,
      child: Icon(product.icon, size: size * 0.58, color: const Color(0xFF426A5C)),
    );
  }
}

class _CartLine extends StatelessWidget {
  const _CartLine({
    required this.product,
    required this.quantity,
    required this.onDecrease,
    required this.onIncrease,
    required this.onRemove,
  });

  final Product product;
  final int quantity;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _ProductIcon(product: product, size: 66),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(_money(product.price * quantity)),
                  Row(
                    children: [
                      IconButton(
                        tooltip: 'Decrease quantity',
                        onPressed: onDecrease,
                        icon: const Icon(Icons.remove_circle_outline),
                        visualDensity: VisualDensity.compact,
                      ),
                      Text('$quantity'),
                      IconButton(
                        tooltip: 'Increase quantity',
                        onPressed: onIncrease,
                        icon: const Icon(Icons.add_circle_outline),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Remove ${product.name}',
              onPressed: onRemove,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.label, required this.amount});

  final String label;
  final double amount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(_money(amount),
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFE6F0E7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Text(status,
            style: const TextStyle(
                color: Color(0xFF176B5B), fontSize: 12, fontWeight: FontWeight.w700)),
      ),
    );
  }
}

class _TrackingSteps extends StatelessWidget {
  const _TrackingSteps({required this.stage});

  final int stage;

  @override
  Widget build(BuildContext context) {
    const labels = ['Processing', 'Shipped', 'Delivered'];
    return Row(
      children: [
        for (var index = 0; index < labels.length; index++) ...[
          if (index > 0)
            Expanded(
              child: Container(
                height: 2,
                color: index <= stage ? const Color(0xFF176B5B) : Colors.grey.shade300,
              ),
            ),
          Column(
            children: [
              Icon(
                index <= stage ? Icons.check_circle : Icons.circle_outlined,
                size: 19,
                color: index <= stage ? const Color(0xFF176B5B) : Colors.grey,
              ),
              const SizedBox(height: 3),
              Text(labels[index], style: const TextStyle(fontSize: 10)),
            ],
          ),
        ],
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 52, color: const Color(0xFF176B5B)),
            const SizedBox(height: 14),
            Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text(message,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade700)),
          ],
        ),
      ),
    );
  }
}

String _money(double amount) => '\$${amount.toStringAsFixed(2)}';
