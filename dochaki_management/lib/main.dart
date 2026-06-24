import 'package:flutter/material.dart';

void main() {
  runApp(const InventoryApp());
}

class InventoryApp extends StatelessWidget {
  const InventoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Dochaki Management",
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
      ),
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
  // Stocks list ko state mein rakha hai
  final List<Map<String, dynamic>> stocks = [
    {
      "name": "A4 Size Pages",
      "stock": 35,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1586075010923-2dd4570fb338?w=150&q=80"
    },
    {
      "name": "Pen Packet",
      "stock": 12,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=150&q=80"
    },
    {
      "name": "Marker",
      "stock": 20,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1519750783826-e2420f4d687f?w=150&q=80"
    },
    {
      "name": "Paper Cutter with Blade",
      "stock": 4,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1513151233558-d860c5398176?w=150&q=80"
    },
    {
      "name": "Roll Tape",
      "stock": 25,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1603796846097-bee99e4a60c9?w=150&q=80"
    },
    {
      "name": "Brown Tape",
      "stock": 30,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1562259949-e8e7689d7828?w=150&q=80"
    },
    {
      "name": "Handle With Care Tape",
      "stock": 2,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1589939705384-5185137a7f0f?w=150&q=80"
    },
    {
      "name": "Transparent Tape",
      "stock": 14,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1603796846097-bee99e4a60c9?w=150&q=80"
    },
    {
      "name": "Glue Fevicol",
      "stock": 18,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1562259949-e8e7689d7828?w=150&q=80"
    },
    {
      "name": "Feviquick",
      "stock": 3,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1530587191325-3db32d826c18?w=150&q=80"
    },
    {
      "name": "Bubble Roll Cushion",
      "stock": 8,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1589939705384-5185137a7f0f?w=150&q=80"
    },
    {
      "name": "A Size Backrest",
      "stock": 11,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1580481072645-022f9a6dbf27?w=150&q=80"
    },
    {
      "name": "Footrest",
      "stock": 6,
      "max": 50,
      "image": "https://images.unsplash.com/photo-1592078615290-033ee584e267?w=150&q=80"
    },
  ];

  @override
  void initState() {
    super.initState();
    // Shuruat mein list ko sort kar rahe hain ek baar
    _sortStocks();
  }

  void _sortStocks() {
    stocks.sort((a, b) => a["stock"].compareTo(b["stock"]));
  }

  // Stock update karne wala Pop-up Dialog
  void _showEditDialog(int index) {
    final item = stocks[index];
    final TextEditingController stockController =
        TextEditingController(text: item["stock"].toString());

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            "Update Stock:\n${item["name"]}",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          content: TextField(
            controller: stockController,
            keyboardType: TextInputType.number,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: "Enter New Stock Quantity",
              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
              prefixIcon: Icon(Icons.inventory),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                final int? newStock = int.tryParse(stockController.text);
                if (newStock != null && newStock >= 0) {
                  setState(() {
                    stocks[index]["stock"] = newStock;
                    _sortStocks(); // Update ke baad re-sort hoga properly
                  });
                  Navigator.pop(context);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please enter a valid number"),
                      backgroundColor: Colors.redAccent,
                    ),
                  );
                }
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Note: Yahan se main stocks.sort() hata diya hai bugs rokne ke liye
    final int totalItems = stocks.length;
    final int lowStockCount = stocks.where((item) => item["stock"] <= 5).length;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "Dochaki Inventory",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          )
        ],
      ),
      body: Column(
        children: [
          // Header Stats Section
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 25),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatColumn("Total Items", totalItems.toString(), Colors.white),
                  Container(width: 1, height: 35, color: Colors.white24),
                  _buildStatColumn("Critical Low", lowStockCount.toString(), Colors.orangeAccent),
                ],
              ),
            ),
          ),

          // Title Info Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Stock Overview",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                    Text(
                      "Sorted by priority (Low stock first)",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.filter_list, color: Colors.indigo),
                  onPressed: () {},
                )
              ],
            ),
          ),

          // Main Inventory List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: stocks.length,
              itemBuilder: (context, index) {
                final item = stocks[index];
                final int stock = item["stock"];
                final int max = item["max"];
                final double progress = (stock / max).clamp(0.0, 1.0); // Safe boundary logic

                Color statusColor;
                String statusText;
                if (stock <= 5) {
                  statusColor = Colors.red.shade600;
                  statusText = "Restock Immediately";
                } else if (stock <= 15) {
                  statusColor = Colors.orange.shade700;
                  statusText = "Low Stock";
                } else {
                  statusColor = Colors.green.shade600;
                  statusText = "Healthy";
                }

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 0.5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: Colors.grey.shade200, width: 1),
                  ),
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            // Clean Rounded Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                item["image"],
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 60,
                                    height: 60,
                                    color: Colors.indigo.shade50,
                                    child: const Icon(Icons.image_not_supported, color: Colors.indigo),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 12),

                            // Product details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item["name"],
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: statusColor.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      statusText,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: statusColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Stock Count Badge
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "$stock",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: statusColor,
                                  ),
                                ),
                                Text(
                                  "of $max max",
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 6),

                            // Action Button
                            IconButton(
                              icon: const Icon(Icons.edit_note, color: Colors.indigo, size: 26),
                              onPressed: () => _showEditDialog(index),
                              tooltip: "Update Stock",
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Sleek Progress Bar
                        LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          borderRadius: BorderRadius.circular(4),
                          color: statusColor,
                          backgroundColor: Colors.grey.shade200,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String title, String value, Color valueColor) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 12, color: Colors.white70, fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: valueColor),
        ),
      ],
    );
  }
}