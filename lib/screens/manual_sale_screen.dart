// screens/manual_sale_screen.dart
import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../services/api_service.dart';
import '../services/auth_service.dart';

class ManualSaleScreen extends StatefulWidget {
  const ManualSaleScreen({super.key});

  @override
  State<ManualSaleScreen> createState() => _ManualSaleScreenState();
}

class _ManualSaleScreenState extends State<ManualSaleScreen> {
  final _buyerPhoneController = TextEditingController();
  final _productController = TextEditingController();
  final _litersController = TextEditingController();
  bool _isLoading = false;

  Future<void> _processManualSale() async {
    setState(() => _isLoading = true);
    // Simulate token creation or direct transaction - integrate with API if needed
    final stationCode = await AuthService.getStationCode();
    final transaction = Transaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      tokenCode: 'MANUAL_${DateTime.now().millisecondsSinceEpoch}', // Placeholder
      product: _productController.text,
      liters: double.tryParse(_litersController.text) ?? 0.0,
      cost: 0.0, // Calculate based on price
      attendant: stationCode ?? 'Unknown',
      timestamp: DateTime.now(),
    );
    final success = await ApiService.createTransaction(transaction);
    setState(() => _isLoading = false);
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Manual sale recorded')),
      );
      _buyerPhoneController.clear();
      _productController.clear();
      _litersController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manual Sale')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _buyerPhoneController, decoration: const InputDecoration(labelText: 'Buyer Phone')),
            TextField(controller: _productController, decoration: const InputDecoration(labelText: 'Product')),
            TextField(
              controller: _litersController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Liters'),
            ),
            ElevatedButton(onPressed: _isLoading ? null : _processManualSale, child: const Text('Process Sale')),
            if (_isLoading) const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}