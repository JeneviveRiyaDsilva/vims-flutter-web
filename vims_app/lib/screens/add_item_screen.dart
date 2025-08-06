import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/inventory_item.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final vendorController = TextEditingController();
  final quantityController = TextEditingController();
  final thresholdController = TextEditingController();
  final priceController = TextEditingController();

  Future<void> saveItem() async {
    if (_formKey.currentState!.validate()) {
      final item = InventoryItem(
        id: '',
        name: nameController.text.trim(),
        vendor: vendorController.text.trim(),
        quantity: int.parse(quantityController.text),
        threshold: int.parse(thresholdController.text),
        price: double.parse(priceController.text),
      );

      await FirebaseFirestore.instance
          .collection('inventory')
          .add(item.toMap());

      if (!mounted) return;

      Navigator.pop(context, true); // pass success result

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Item added successfully'),
          backgroundColor: Colors.green,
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
        title: const Text('Add Inventory Item'),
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
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                onPressed: saveItem,
                child: const Text('Save Item'),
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
        keyboardType:
            isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Enter $label';
          }
          if (isNumber && double.tryParse(value) == null) {
            return 'Enter a valid number';
          }
          return null;
        },
      ),
    );
  }
}
