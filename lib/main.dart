import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'cart_screen.dart'; // Import the new CartScreen file
import 'checkout_screen.dart'; // Import the new CheckoutScreen file
import 'order_tracking_screen.dart'; // Import the new OrderTrackingScreen file

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ใส่ URL และ Anon Key ของ Supabase ของคุณ
  await Supabase.initialize(
    url: 'https://yxqxcpkylzhctjpqtptr.supabase.co',
    anonKey: 'sb_publishable_7Arg6r4xFLPUh2ACQTCp-w_6Z4oVOlh',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GuyDeli App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}

// ================= หน้าที่ 1: หน้าต้อนรับ (WelcomeScreen) =================
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.delivery_dining, size: 100, color: Colors.deepPurple),
              )
                  .animate()
                  .scale(duration: 600.ms, curve: Curves.elasticOut)
                  .shimmer(delay: 800.ms, duration: 1000.ms),
              const SizedBox(height: 24),
              const Text(
                'GuyDeli',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.deepPurple),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2, end: 0),
              const SizedBox(height: 8),
              const Text(
                'สั่งอาหารอร่อย ส่งตรงถึงหน้าบ้านคุณ',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ).animate().fadeIn(delay: 400.ms),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  elevation: 4,
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                  );
                },
                child: const Text('เข้าสู่ระบบ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ).animate().fadeIn(delay: 600.ms).scale(),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= หน้าที่ 2: หน้า Login (LoginScreen) =================
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เข้าสู่ระบบ'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'อีเมล',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'รหัสผ่าน',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () async {
                // เพิ่มโค้ดสำหรับการเข้าสู่ระบบที่นี่
                final email = 'example@example.com'; // ควรรับจาก TextField
                final password = 'password'; // ควรรับจาก TextField

                try {
                  await Supabase.instance.client.auth.signInWithPassword(email: email, password: password);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('เข้าสู่ระบบไม่สำเร็จ: $e'), backgroundColor: Colors.red),
                  );
                }
              },
              child: const Text('เข้าสู่ระบบ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= ตัวจัดการแท็บด้านล่าง (MainNavigationScreen) =================
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const OrderHistoryScreen(),
    const CartScreen(), // Add the new CartScreen to the list
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront),
            label: 'ร้านอาหาร',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'ประวัติการสั่งซื้อ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'ตะกร้าสินค้า',
          ),
        ],
      ),
    );
  }
}

// ================= หน้าที่ 3: หน้าหลักร้านค้า (HomeScreen) =================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ดึงข้อมูลร้านค้าทั้งหมด และเรียงลำดับตาม ID
  late Future<List<Map<String, dynamic>>> _restaurantsFuture;
  
  String _searchQuery = '';
  String _selectedCategory = 'ทั้งหมด';

  final List<Map<String, dynamic>> _categories = [
    {'name': 'ทั้งหมด', 'icon': Icons.restaurant},
    {'name': 'ก๋วยเตี๋ยว', 'icon': Icons.ramen_dining},
    {'name': 'ข้าวมันไก่', 'icon': Icons.rice_bowl},
    {'name': 'เครื่องดื่ม', 'icon': Icons.local_drink},
    {'name': 'ของหวาน', 'icon': Icons.icecream},
  ];

  @override
  void initState() {
    super.initState();
    _fetchRestaurants();
  }

  void _fetchRestaurants() {
    setState(() {
      _restaurantsFuture = Supabase.instance.client
          .from('restaurants')
          .select()
          .order('id', ascending: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.location_on, size: 16, color: Colors.amber),
                SizedBox(width: 4),
                Text('จัดส่งที่: บ้านของคุณ', style: TextStyle(fontSize: 14, color: Colors.white70)),
              ],
            ),
            const Text('เลือกร้านอาหาร', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchRestaurants,
          )
        ],
      ),
      body: Column(
        children: [
          // 🔍 ช่องค้นหาร้านค้า
          Container(
            color: Colors.deepPurple,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.trim().toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: 'ค้นหาชื่อร้านอาหาร...',
                prefixIcon: const Icon(Icons.search, color: Colors.deepPurple),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 🏷️ แท็บหมวดหมู่อาหาร
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final isSelected = _selectedCategory == cat['name'];

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    selected: isSelected,
                    label: Row(
                      children: [
                        Icon(cat['icon'], size: 18, color: isSelected ? Colors.white : Colors.deepPurple),
                        const SizedBox(width: 6),
                        Text(cat['name']),
                      ],
                    ),
                    selectedColor: Colors.deepPurple,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    onSelected: (bool selected) {
                      setState(() {
                        _selectedCategory = cat['name'];
                      });
                    },
                  ),
                );
              },
            ),
          ),

          // 🏪 รายการร้านค้า
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: _restaurantsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('เกิดข้อผิดพลาดในการโหลดร้านค้า: ${snapshot.error}'),
                  );
                }

                final allRestaurants = snapshot.data ?? [];

                // กรองข้อมูลตาม Search Query และ Category
                final filteredRestaurants = allRestaurants.where((item) {
                  final String name = (item['Name'] ?? item['name'] ?? '').toString().toLowerCase();
                  final matchesSearch = name.contains(_searchQuery);
                  final matchesCategory = _selectedCategory == 'ทั้งหมด' || name.contains(_selectedCategory);
                  return matchesSearch && matchesCategory;
                }).toList();

                if (filteredRestaurants.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.search_off, size: 60, color: Colors.grey),
                        SizedBox(height: 10),
                        Text('ไม่พบร้านค้าที่ค้นหา', style: TextStyle(color: Colors.grey, fontSize: 16)),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: filteredRestaurants.length,
                  itemBuilder: (context, index) {
                    final item = filteredRestaurants[index];
                    final String name = item['Name'] ?? item['name'] ?? 'ไม่ระบุชื่อร้าน';
                    final int deliveryFee = item['Delivery_fee'] ?? item['delivery_fee'] ?? 0;

                    return Card(
                      elevation: 3,
                      margin: const EdgeInsets.only(bottom: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FoodMenuScreen(
                                restaurantId: item['id'],
                                restaurantName: name,
                                deliveryFee: deliveryFee,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Container(
                                width: 65,
                                height: 65,
                                decoration: BoxDecoration(
                                  color: Colors.deepPurple.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.storefront, size: 36, color: Colors.deepPurple),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        const Icon(Icons.two_wheeler, size: 16, color: Colors.green),
                                        const SizedBox(width: 4),
                                        Text('ค่าส่ง $deliveryFee บาท', style: TextStyle(color: Colors.grey[700], fontSize: 13)),
                                        const SizedBox(width: 12),
                                        const Icon(Icons.access_time, size: 16, color: Colors.orange),
                                        const SizedBox(width: 4),
                                        const Text('15-25 นาที', style: TextStyle(color: Colors.grey, fontSize: 13)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                            ],
                          )
                      )
                      .animate()
                      .fadeIn(duration: 350.ms, delay: (index * 80).ms)
                      .slideY(begin: 0.1, end: 0, duration: 350.ms, curve: Curves.easeOutCubic);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ================= หน้าที่ 4: หน้าประวัติการสั่งซื้อ (OrderHistoryScreen) =================
class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  late Future<List<Map<String, dynamic>>> _ordersFuture;

  @override
  void initState() {
    super.initState();
    _fetchOrders();
  }

  void _fetchOrders() {
    setState(() {
      _ordersFuture = Supabase.instance.client
          .from('orders')
          .select()
          .order('created_at', ascending: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('ประวัติการสั่งซื้อ'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchOrders,
          ),
        ],
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _ordersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text('เกิดข้อผิดพลาด: ${snapshot.error}'),
              ),
            );
          }

          final orders = snapshot.data ?? [];

          if (orders.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.receipt_long, size: 70, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('ยังไม่มีประวัติการสั่งซื้อ', style: TextStyle(fontSize: 16, color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              final restaurantName = order['restaurant_name'] ?? 'ไม่ระบุชื่อร้าน';
              final totalPrice = order['total_price'] ?? 0;
              final totalItems = order['total_items'] ?? 0;

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check_circle, color: Colors.green, size: 30),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(restaurantName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(height: 4),
                            Text('จำนวน $totalItems รายการ', style: const TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('$totalPrice บาท', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.deepPurple)),
                          const SizedBox(height: 4),
                          const Text('สั่งซื้อสำเร็จ', style: TextStyle(color: Colors.green, fontWeight: FontWeight.w600, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                )
              .animate()
              .fadeIn(duration: 300.ms, delay: (index * 60).ms)
              .slideX(begin: 0.1, end: 0);
            },
          );
        },
      ),
    );
  }
}

// ================= หน้าที่ 5: หน้ารายการอาหาร (FoodMenuScreen) =================
class FoodMenuScreen extends StatefulWidget {
  final dynamic restaurantId;
  final String restaurantName;
  final int deliveryFee;

  const FoodMenuScreen({
    super.key,
    this.restaurantId,
    required this.restaurantName,
    required this.deliveryFee,
  });

  @override
  State<FoodMenuScreen> createState() => _FoodMenuScreenState();
}

class _FoodMenuScreenState extends State<FoodMenuScreen> {
  late Future<List<Map<String, dynamic>>> _menusFuture;
  final Map<int, int> _cartQuantities = {};
  bool _isOrdering = false;

  @override
  void initState() {
    super.initState();
    // ดึงข้อมูลเมนูโดยกรองจาก restaurant_id ของร้านที่ถูกเลือก
    if (widget.restaurantId != null) {
      _menusFuture = Supabase.instance.client
          .from('food_menus')
          .select()
          .eq('restaurant_id', widget.restaurantId);
    } else {
      _menusFuture = Supabase.instance.client.from('food_menus').select();
    }
  }

  int get _totalItems => _cartQuantities.values.fold(0, (sum, count) => sum + count);

  int _calculateSubtotal(List<Map<String, dynamic>> menus) {
    int total = 0;
    _cartQuantities.forEach((index, qty) {
      final price = (menus[index]['Price'] ?? menus[index]['price'] ?? 0) as int;
      total += price * qty;
    });
    return total;
  }

  Future<void> _placeOrder(List<Map<String, dynamic>> menus) async {
    setState(() => _isOrdering = true);

    try {
      final subtotal = _calculateSubtotal(menus);
      final grandTotal = subtotal + widget.deliveryFee;

      await Supabase.instance.client.from('orders').insert({
        'restaurant_name': widget.restaurantName,
        'total_items': _totalItems,
        'total_price': grandTotal,
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('สั่งซื้ออาหารเรียบร้อยแล้ว!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('เกิดข้อผิดพลาด: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isOrdering = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(widget.restaurantName),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _menusFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('เกิดข้อผิดพลาดในการโหลดเมนู: ${snapshot.error}'));
          }

          final menus = snapshot.data ?? [];

          if (menus.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.restaurant_menu, size: 60, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('ไม่มีรายการอาหารในร้านนี้', style: TextStyle(color: Colors.grey, fontSize: 16)),
                ],
              ),
            );
          }

          final subtotal = _calculateSubtotal(menus);

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: menus.length,
                  itemBuilder: (context, index) {
                    final menu = menus[index];
                    final String name = menu['name'] ?? 'ไม่มีชื่อเมนู';
                    final int price = menu['Price'] ?? menu['price'] ?? 0;
                    final int qty = _cartQuantities[index] ?? 0;

                    return Card(
                      elevation: 2,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.deepPurple.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.fastfood, color: Colors.deepPurple, size: 30),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  const SizedBox(height: 4),
                                  Text('$price บาท', style: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                if (qty > 0) ...[
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                                    onPressed: () {
                                      setState(() {
                                        if (qty > 1) {
                                          _cartQuantities[index] = qty - 1;
                                        } else {
                                          _cartQuantities.remove(index);
                                        }
                                      });
                                    },
                                  ),
                                  Text('$qty', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                ],
                                IconButton(
                                  icon: const Icon(Icons.add_circle, color: Colors.deepPurple),
                                  onPressed: () {
                                    setState(() {
                                      _cartQuantities[index] = qty + 1;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              if (_totalItems > 0)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, -3)),
                    ],
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: SafeArea(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('รวม $_totalItems รายการ', style: const TextStyle(fontSize: 13, color: Colors.grey)),
                            Text(
                              '${subtotal + widget.deliveryFee} บาท',
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                            ),
                            Text('(รวมค่าส่ง ${widget.deliveryFee} บ.)', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                          ],
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: _isOrdering ? null : () => _placeOrder(menus),
                          child: _isOrdering
                              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : const Text('ยืนยันการสั่งซื้อ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
