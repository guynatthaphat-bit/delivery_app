import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CheckoutScreen extends StatefulWidget {
  final int deliveryFee;
  final List<Map<String, dynamic>> cartItems;

  const CheckoutScreen({
    super.key,
    required this.deliveryFee,
    required this.cartItems,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _selectedPaymentMethod = 0; // 0: Credit/Debit Card, 1: PromptPay / QR Scan, 2: Cash on Delivery

  @override
  Widget build(BuildContext context) {
    final subtotal = widget.cartItems.map((item) => item['price'] * item['quantity']).reduce((a, b) => a + b);
    final total = subtotal + widget.deliveryFee;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ชำระเงิน'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Delivery Address
            Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.deepPurple, size: 30),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('ที่อยู่ปัจจุบัน', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('123 ถนนหลัก, แขวงบางใหญ่, เขตบางกอก, กรุงเทพฯ', style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.edit, color: Colors.deepPurple),
                      onPressed: () {
                        // Navigate to address selection screen
                      },
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0),
            ),

            // Payment Methods
            Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    RadioListTile(
                      title: Text('บัตรเครดิต/เดbit', style: TextStyle(fontSize: 16)),
                      value: 0,
                      groupValue: _selectedPaymentMethod,
                      onChanged: (value) {
                        setState(() => _selectedPaymentMethod = value as int);
                      },
                      activeColor: Colors.deepPurple,
                    ),
                    RadioListTile(
                      title: Text('PromptPay / QR Scan', style: TextStyle(fontSize: 16)),
                      value: 1,
                      groupValue: _selectedPaymentMethod,
                      onChanged: (value) {
                        setState(() => _selectedPaymentMethod = value as int);
                      },
                      activeColor: Colors.deepPurple,
                    ),
                    RadioListTile(
                      title: Text('ชำระเงินปลายทาง', style: TextStyle(fontSize: 16)),
                      value: 2,
                      groupValue: _selectedPaymentMethod,
                      onChanged: (value) {
                        setState(() => _selectedPaymentMethod = value as int);
                      },
                      activeColor: Colors.deepPurple,
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0),
            ),

            // Order Summary
            Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('รวม', style: TextStyle(fontSize: 13, color: Colors.grey)),
                        Text('$subtotal บาท', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('ค่าส่ง', style: TextStyle(fontSize: 13, color: Colors.grey)),
                        Text('${widget.deliveryFee} บาท', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('ส่วนลด/คูปอง', style: TextStyle(fontSize: 13, color: Colors.grey)),
                        Text('-0 บาท', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Divider(color: Colors.deepPurple.withOpacity(0.5), height: 1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('ยอดชำระ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                        Text('$total บาท', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0),
            ),

            // Delivery Note
            Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text('หมายเหตุการส่ง', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'โปรดระบุคำแนะนำเพิ่มเติม',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0),
            ),

            // Place Order Button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: Offset(0, -3)),
                ],
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: SafeArea(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    // Add place order logic here
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('ยืนยันการสั่งซื้อ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Icon(Icons.arrow_forward_ios, color: Colors.white),
                    ],
                  ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
