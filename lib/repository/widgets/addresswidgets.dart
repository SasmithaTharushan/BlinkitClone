import 'package:blinkitclone/domain/address/address_book.dart';
import 'package:flutter/material.dart';

/// The delivery address in a screen header. Tap to add or change it.
class AddressLine extends StatelessWidget {
  const AddressLine({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: addressBook,
      builder: (context, _) => Semantics(
        button: true,
        child: InkWell(
          onTap: () => showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (_) => const AddressSheet(),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
            child: Text(
              'HOME - ${addressBook.selected ?? 'Add your address'}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: color, fontSize: 14, fontWeight: FontWeight.bold, fontFamily: 'regular'),
            ),
          ),
        ),
      ),
    );
  }
}

class AddressSheet extends StatefulWidget {
  const AddressSheet({super.key});

  @override
  State<AddressSheet> createState() => _AddressSheetState();
}

class _AddressSheetState extends State<AddressSheet> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _add() {
    addressBook.add(controller.text);
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + MediaQuery.of(context).viewInsets.bottom),
      child: ListenableBuilder(
        listenable: addressBook,
        builder: (context, _) => SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Delivery address', style: TextStyle(fontSize: 18)),
              for (final address in addressBook.all)
                ListTile(
                  leading: Icon(address == addressBook.selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off),
                  title: Text(address),
                  selected: address == addressBook.selected,
                  onTap: () => addressBook.select(address),
                  trailing: IconButton(
                    tooltip: 'Delete address',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => addressBook.remove(address),
                  ),
                ),
              TextField(
                controller: controller,
                decoration: const InputDecoration(labelText: 'New address'),
                onSubmitted: (_) => _add(),
              ),
              TextButton(onPressed: _add, child: const Text('Save address')),
              const Text('Addresses are kept until you close the app.',
                  style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}
