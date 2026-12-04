import 'package:blinkitclone/domain/cart/cart.dart';
import 'package:blinkitclone/repository/widgets/cartwidgets.dart';
import 'package:flutter/material.dart';

/// Products whose name contains the typed words, ignoring case and line breaks.
List<Product> searchProducts(String query) {
  final wanted = query.trim().toLowerCase();
  return [...bestsellers, ...festiveProducts]
      .where((p) => plainName(p).toLowerCase().contains(wanted))
      .toList();
}

String plainName(Product p) => p.name.replaceAll(RegExp(r'\s+'), ' ');

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.initialQuery = ''});

  final String initialQuery;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController controller =
      TextEditingController(text: widget.initialQuery);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = searchProducts(controller.text);
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Search products'),
          onChanged: (_) => setState(() {}),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: results.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Nothing matches "${controller.text.trim()}"'),
                  TextButton(
                    onPressed: () => setState(controller.clear),
                    child: const Text('Show all products'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, i) {
                final product = results[i];
                return ListTile(
                  leading: Image.asset('assets/images/${product.image}', width: 48),
                  title: Text(plainName(product)),
                  subtitle: Text('₹${product.price}'),
                  trailing: SizedBox(width: 72, height: 36, child: AddButton(product)),
                );
              },
            ),
    );
  }
}
