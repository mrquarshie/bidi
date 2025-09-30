// screens/enter_token_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/token.dart';
import '../models/transaction.dart';
import '../models/product.dart';
import '../services/api_service.dart';
import '../services/auth_service.dart';

class EnterTokenScreen extends StatefulWidget {
  const EnterTokenScreen({super.key});

  @override
  State<EnterTokenScreen> createState() => _EnterTokenScreenState();
}

class _EnterTokenScreenState extends State<EnterTokenScreen> {
  final _tokenController = TextEditingController();
  Token? _token;
  List<Product> _products = [];
  Product? _selectedProduct;
  double _liters = 0.0;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final stationCode = await AuthService.getStationCode();
    if (stationCode != null) {
      _products = await ApiService.getProducts(stationCode); // Assume stationId is code
      if (mounted) setState(() {});
    }
  }

  Future<void> _validateToken() async {
    setState(() => _isLoading = true);
    _token = await ApiService.validateToken(_tokenController.text);
    setState(() => _isLoading = false);
    if (_token != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Token valid. Expiry: ${DateFormat('yyyy-MM-dd HH:mm').format(_token!.expiry)}')),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid or expired token')),
      );
    }
  }

  Future<void> _confirmDispense() async {
    if (_token == null || _selectedProduct == null || _liters <= 0) return;

    final cost = _liters * _selectedProduct!.pricePerLiter;
    final stationCode = await AuthService.getStationCode();
    final transaction = Transaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      tokenCode: _token!.code,
      product: _selectedProduct!.type,
      liters: _liters,
      cost: cost,
      attendant: stationCode ?? 'Unknown', // Use real attendant ID
      timestamp: DateTime.now(),
    );

    final success = await ApiService.createTransaction(transaction);
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaction saved. SMS sent to buyer.')),
      );
      _tokenController.clear();
      setState(() {
        _token = null;
        _selectedProduct = null;
        _liters = 0.0;
      });
      // Simulate SMS send via API or external service
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Enter Token')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _tokenController,
              decoration: const InputDecoration(labelText: 'Token Code'),
              onSubmitted: (_) => _validateToken(),
            ),
            ElevatedButton(onPressed: _validateToken, child: const Text('Validate')),
            if (_isLoading) const CircularProgressIndicator(),
            if (_token != null) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Amount: ${_token!.amount}'),
                      Text('Buyer: ${_token!.buyerPhone}'),
                      Text('Station: ${_token!.station}'),
                      Text('Product: ${_token!.product}'),
                      Text('Expiry: ${DateFormat('yyyy-MM-dd HH:mm').format(_token!.expiry)}'),
                    ],
                  ),
                ),
              ),
              const Text('Select Product and Liters:'),
              DropdownButton<Product>(
                value: _selectedProduct,
                hint: const Text('Select Product'),
                items: _products.map((p) => DropdownMenuItem(value: p, child: Text(p.type))).toList(),
                onChanged: (value) => setState(() => _selectedProduct = value),
              ),
              TextField(
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Liters'),
                onChanged: (value) => _liters = double.tryParse(value) ?? 0.0,
              ),
              ElevatedButton(onPressed: _confirmDispense, child: const Text('Confirm Dispense')),
            ],
          ],
        ),
      ),
    );
  }
}