import 'package:flutter/material.dart';

class PaymentsPage extends StatelessWidget {
  final List<Transaction> transactions = [
    Transaction("Sent to John Doe", "- \$50.00", "Today, 12:34 PM"),
    Transaction("Received from Jane Smith", "+ \$75.00", "Yesterday, 4:56 PM"),
    Transaction("Sent to Alice Johnson", "- \$20.00", "Yesterday, 8:45 PM"),
    // Add more transactions as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payments'),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.account_balance_wallet, color: Colors.green),
            title: Text('Account Balance'),
            subtitle: Text('\$1000.00'),
            onTap: () {
              // Handle tap
            },
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Recent Transactions',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          ...transactions.map((transaction) => TransactionItem(transaction)).toList(),
          ListTile(
            leading: Icon(Icons.send, color: Colors.green),
            title: Text('Send Money'),
            onTap: () {
              // Handle send money
            },
          ),
          ListTile(
            leading: Icon(Icons.history, color: Colors.green),
            title: Text('Transaction History'),
            onTap: () {
              // Handle view transaction history
            },
          ),
          ListTile(
            leading: Icon(Icons.settings, color: Colors.green),
            title: Text('Payment Settings'),
            onTap: () {
              // Handle payment settings
            },
          ),
        ],
      ),
    );
  }
}

class Transaction {
  final String description;
  final String amount;
  final String time;

  Transaction(this.description, this.amount, this.time);
}

class TransactionItem extends StatelessWidget {
  final Transaction transaction;

  TransactionItem(this.transaction);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        transaction.amount.startsWith('-') ? Icons.arrow_upward : Icons.arrow_downward,
        color: transaction.amount.startsWith('-') ? Colors.red : Colors.green,
      ),
      title: Text(transaction.description),
      subtitle: Text(transaction.time),
      trailing: Text(
        transaction.amount,
        style: TextStyle(
          color: transaction.amount.startsWith('-') ? Colors.red : Colors.green,
        ),
      ),
      onTap: () {
        // Handle tap
      },
    );
  }
}
