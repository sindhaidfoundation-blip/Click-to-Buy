import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/auth_service.dart';
import '../services/product_service.dart';
import 'seller/add_product_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = ProductService();
    final user = AuthService().currentUser;
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopConnect'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: () async {
              await AuthService().signOut();
              if (context.mounted) Navigator.of(context).pop();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: StreamBuilder<List<Product>>(
        stream: products.watchAvailableProducts(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text('Could not load products. Check Firestore rules.'));
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return const Center(child: Text('No products yet. Seller listings will appear here.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: item.imageUrl.isEmpty
                      ? const CircleAvatar(child: Icon(Icons.inventory_2))
                      : CircleAvatar(backgroundImage: NetworkImage(item.imageUrl)),
                  title: Text(item.title),
                  subtitle: Text('${item.category} · ${item.description}'),
                  trailing: Text('$ ${item.price.toStringAsFixed(2)}'),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: user == null ? null : FloatingActionButton(
        tooltip: 'Add product',
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const AddProductScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _SellerHint extends StatelessWidget {
  const _SellerHint();

  @override
  Widget build(BuildContext context) => const FloatingActionButton(
    onPressed: null,
    child: Icon(Icons.add),
  );
}
