import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Máy tính lãi suất',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: InterestCalculatorPage(),
    );
  }
}

class InterestCalculatorPage extends StatefulWidget {
  @override
  _InterestCalculatorPageState createState() => _InterestCalculatorPageState();
}

class _InterestCalculatorPageState extends State<InterestCalculatorPage> {
  final TextEditingController moneyController = TextEditingController();
  final TextEditingController rateController = TextEditingController();

  String result = "";

  void calculateYears() {
    double principal = double.tryParse(moneyController.text) ?? 0;
    double rate = double.tryParse(rateController.text) ?? 0;

    if (principal <= 0 || rate <= 0) {
      setState(() {
        result = "⚠️ Nhập dữ liệu hợp lệ!";
      });
      return;
    }

    double r = rate / 100;
    double years = log(2) / log(1 + r);

    setState(() {
      result = "⏱ ${years.toStringAsFixed(2)} năm để tiền gấp đôi";
    });
  }

  Widget buildTextField(
    String label,
    IconData icon,
    TextEditingController controller,
  ) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("💰 Máy tính lãi suất"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade100, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  buildTextField("Số tiền", Icons.money, moneyController),
                  SizedBox(height: 15),
                  buildTextField(
                    "Lãi hàng năm (%)",
                    Icons.percent,
                    rateController,
                  ),
                  SizedBox(height: 20),

                  // Button đẹp
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: calculateYears,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        backgroundColor: Colors.blue,
                      ),
                      child: Text("Tính toán", style: TextStyle(fontSize: 16)),
                    ),
                  ),

                  SizedBox(height: 20),

                  // Result
                  Text(
                    result,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
