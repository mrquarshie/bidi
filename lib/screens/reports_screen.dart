// screens/reports_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';
import '../services/api_service.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  List<Transaction> _transactions = [];
  DateTime? _selectedDate;
  bool _isLoading = false;

  Future<void> _generateReport() async {
    setState(() => _isLoading = true);
    final dateStr = _selectedDate != null ? DateFormat('yyyy-MM-dd').format(_selectedDate!) : null;
    _transactions = await ApiService.getTransactions(date: dateStr);
    setState(() => _isLoading = false);
  }

  double _getTotalLiters() => _transactions.fold(0.0, (sum, tx) => sum + tx.liters);
  double _getTotalAmount() => _transactions.fold(0.0, (sum, tx) => sum + tx.cost);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                );
                if (date != null) {
                  setState(() => _selectedDate = date);
                  _generateReport();
                }
              },
              child: Text(_selectedDate == null ? 'Select Date' : DateFormat('yyyy-MM-dd').format(_selectedDate!)),
            ),
            if (_isLoading) const CircularProgressIndicator(),
            if (_transactions.isNotEmpty) ...[
              Text('Total Liters: ${_getTotalLiters()}'),
              Text('Total Amount: ${_getTotalAmount()} GHC'),
              Expanded(
                child: ListView.builder(
                  itemCount: _transactions.length,
                  itemBuilder: (context, index) {
                    final tx = _transactions[index];
                    return ListTile(
                      title: Text('${tx.product} - ${tx.liters}L'),
                      subtitle: Text(DateFormat('HH:mm').format(tx.timestamp)),
                      trailing: Text('${tx.cost} GHC'),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}