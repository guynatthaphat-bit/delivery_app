import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class OrderTrackingScreen extends StatefulWidget {
  final String orderId;
  final int estimatedDeliveryTime;

  const OrderTrackingScreen({
    super.key,
    required this.orderId,
    required this.estimatedDeliveryTime,
  });

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  List<String> orderStatuses = [
    'Order Confirmed',
    'Kitchen Preparing Food',
    'Rider Picked Up',
    'Delivered',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('การติดตามคำสั่งซื้อ'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Estimated Delivery Time
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('เวลาส่ง', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('${widget.estimatedDeliveryTime} min', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
              ],
            ),
            SizedBox(height: 24),

            // Order Status Timeline
            Column(
              children: orderStatuses.map((status) {
                int index = orderStatuses.indexOf(status);
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: index == 0 ? Colors.green : Colors.grey[300],
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(status, style: TextStyle(fontSize: 16)),
                    ],
                  ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0),
                );
              }).toList(),
            ),
            SizedBox(height: 24),

            // Rider Profile Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: Offset(0, -3)),
                ],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.person, size: 32, color: Colors.deepPurple),
                  ),
                  SizedBox(height: 8),
                  Text('ช่างส่ง', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('ทะเบียนรถ: ABC-123', style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      SizedBox(width: 4),
                      Text('4.5', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () {
                          // Call Driver Logic
                        },
                        child: Text('โทร', style: TextStyle(fontSize: 14)),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () {
                          // Chat Logic
                        },
                        child: Text('แชท', style: TextStyle(fontSize: 14)),
                      ),
                    ],
                  ),
                ],
              ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0),
            ),
            SizedBox(height: 24),

            // Map Simulation Area
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: Offset(0, -3)),
                ],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text('ตำแหน่งปัจจุบัน', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(child: Text('Map Simulation', style: TextStyle(fontSize: 14))),
                  ),
                ],
              ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0),
            ),
            SizedBox(height: 24),

            // Order Summary Brief
            ExpansionTile(
              title: Text('สรุปคำสั่งซื้อ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              children: [
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('รายการที่สั่ง', style: TextStyle(fontSize: 14)),
                        Text('จำนวน', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    Divider(color: Colors.grey[300], height: 1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('ข้าวมันไก่', style: TextStyle(fontSize: 14)),
                        Text('2', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    Divider(color: Colors.grey[300], height: 1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('ก๋วยเตี๋ยว', style: TextStyle(fontSize: 14)),
                        Text('1', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    Divider(color: Colors.grey[300], height: 1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('รวม', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        Text('90 บาท', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
