import 'package:flutter/material.dart';

void main() {
  runApp(const CashFlowApp());
}

class CashFlowApp extends StatelessWidget {
  const CashFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cash Flow Calculator',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final inflows = [];
  final outflows = [];

  double get totalInflow =>
      inflows.fold(0.0, (s, e) => s + e['amount']);
  double get totalOutflow =>
      outflows.fold(0.0, (s, e) => s + e['amount']);

  void addInflow() {
    String source = "Nageshwar";
    final amount = TextEditingController();
    final date = TextEditingController();
    final remark = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Inflow"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField(
              value: source,
              items: const [
                DropdownMenuItem(value: "Nageshwar", child: Text("Nageshwar")),
                DropdownMenuItem(value: "Guddu Chacha", child: Text("Guddu Chacha")),
                DropdownMenuItem(value: "Guddu", child: Text("Guddu")),
                DropdownMenuItem(value: "Manas", child: Text("Manas")),
              ],
              onChanged: (v) => source = v!,
            ),
            TextField(controller: amount, decoration: const InputDecoration(labelText: "Amount")),
            TextField(controller: date, decoration: const InputDecoration(labelText: "Date")),
            TextField(controller: remark, decoration: const InputDecoration(labelText: "Remark")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                inflows.add({
                  "source": source,
                  "amount": double.parse(amount.text),
                  "date": date.text,
                  "remark": remark.text
                });
              });
              Navigator.pop(context);
            },
            child: const Text("SAVE"),
          )
        ],
      ),
    );
  }

  void addOutflow() {
    final account = TextEditingController();
    final amount = TextEditingController();
    final date = TextEditingController();
    final remark = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Outflow"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: account, decoration: const InputDecoration(labelText: "Account")),
            TextField(controller: amount, decoration: const InputDecoration(labelText: "Amount")),
            TextField(controller: date, decoration: const InputDecoration(labelText: "Date")),
            TextField(controller: remark, decoration: const InputDecoration(labelText: "Remark")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                outflows.add({
                  "account": account.text,
                  "amount": double.parse(amount.text),
                  "date": date.text,
                  "remark": remark.text
                });
              });
              Navigator.pop(context);
            },
            child: const Text("SAVE"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cash Flow Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Total Inflow : ₹$totalInflow"),
            Text("Total Outflow: ₹$totalOutflow"),
            Text("Balance      : ₹${totalInflow - totalOutflow}",
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: addInflow, child: const Text("Add Inflow")),
            ElevatedButton(onPressed: addOutflow, child: const Text("Add Outflow")),
          ],
        ),
      ),
    );
  }
}
