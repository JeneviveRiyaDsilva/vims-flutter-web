import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/inventory_item.dart';

class EditItemScreen extends StatefulWidget {
  final InventoryItem item;

  const EditItemScreen({super.key, required this.item});

  @override
  State<EditItemScreen> createState() => _EditItemScreenState();
}

class _EditItemScreenState extends State<EditItemScreen> {
  late TextEditingController nameController;
  late TextEditingController vendorController;
  late TextEditingController quantityController;
  late TextEditingController thresholdController;
  late TextEditingController priceController;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.item.name);
    vendorController = TextEditingController(text: widget.item.vendor);
    quantityController = TextEditingController(text: widget.item.quantity.toString());
    thresholdController = TextEditingController(text: widget.item.threshold.toString());
    priceController = TextEditingController(text: widget.item.price.toString());
  }

  Future<void> saveChanges() async {
    if (_formKey.currentState!.validate()) {
      await FirebaseFirestore.instance
          .collection('inventory')
          .doc(widget.item.id)
          .update({
        'name': nameController.text.trim(),
        'vendor': vendorController.text.trim(),
        'quantity': int.parse(quantityController.text),
        'threshold': int.parse(thresholdController.text),
        'price': double.parse(priceController.text),
      });

      if (!mounted) return;

      Navigator.pop(context, true); // pass success result

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Item updated successfully'),
          backgroundColor: Colors.teal,
        ),
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    vendorController.dispose();
    quantityController.dispose();
    thresholdController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Edit Item'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _inputField(nameController, 'Item Name'),
              _inputField(vendorController, 'Vendor'),
              _inputField(quantityController, 'Quantity', isNumber: true),
              _inputField(thresholdController, 'Threshold', isNumber: true),
              _inputField(priceController, 'Price', isNumber: true),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveChanges,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                child: const Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField(TextEditingController controller, String label,
      {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        validator: (value) {
          if (value == null || value.trim().isEmpty) return 'Enter $label';
          if (isNumber && double.tryParse(value) == null) return 'Enter valid number';
          return null;
        },
      ),
    );
  }
}
