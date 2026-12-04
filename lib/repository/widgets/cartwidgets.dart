import 'package:blinkitclone/domain/cart/cart.dart';
import 'package:flutter/material.dart';

const _green = Color(0XFF27AF34);

/// Small "Add" button that shows how many are already in the cart.
class AddButton extends StatelessWidget {
  const AddButton(this.product, {super.key});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        final count = cart.quantityOf(product);
        return Semantics(
          button: true,
          label: 'Add ${product.name} to cart',
          child: GestureDetector(
            key: ValueKey('add-${product.id}'),
            onTap: () => cart.add(product),
            child: Container(
              height: 24,
              width: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: _green),
                  borderRadius: BorderRadius.circular(4)),
              child: Text(count == 0 ? 'Add' : '+$count',
                  style: const TextStyle(fontSize: 10, color: _green)),
            ),
          ),
        );
      },
    );
  }
}

/// The items in the cart with quantity controls and the total.
class CartSummary extends StatelessWidget {
  const CartSummary({super.key});

  Future<void> _placeOrder(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Place order?'),
        content: Text('Total ₹${cart.total}. This is a demo, so nothing is charged.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Confirm')),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    cart.clear();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Demo order placed')));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final entry in cart.items.entries)
          ListTile(
            leading: Image.asset('assets/images/${entry.key.image}', width: 40),
            title: Text(entry.key.name.replaceAll('\n', '')),
            subtitle: Text('₹${entry.key.price} each'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                    tooltip: 'Remove one',
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: () => cart.remove(entry.key)),
                Text('${entry.value}'),
                IconButton(
                    tooltip: 'Add one',
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: () => cart.add(entry.key)),
              ],
            ),
          ),
        const Divider(),
        Text('Total: ₹${cart.total}',
            style: const TextStyle(fontSize: 16, fontFamily: 'bold')),
        const SizedBox(height: 8),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: _green, foregroundColor: Colors.white),
          onPressed: () => _placeOrder(context),
          child: const Text('Place order (demo)'),
        ),
      ],
    );
  }
}
