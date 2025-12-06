import 'package:flutter/material.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  int selectedTab = 0;

  final List<Map<String, dynamic>> riwayat = [
    {
      "jawa": "Sugeng enjing",
      "indo": "Selamat pagi",
      "time": "2 menit yang lalu",
      "favorite": true,
    },
    {
      "jawa": "Piye kabare?",
      "indo": "Apa kabar?",
      "time": "15 menit yang lalu",
      "favorite": false,
    },
    {
      "jawa": "Matur nuwun",
      "indo": "Terima kasih",
      "time": "1 jam yang lalu",
      "favorite": true,
    },
    {
      "jawa": "Monggo dipun dhahar",
      "indo": "Silakan makan",
      "time": "2 jam yang lalu",
      "favorite": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              "Riwayat",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Color(0xFF0E8C80),
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _searchBar(),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _tabSwitcher(),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: riwayat.length,
                itemBuilder: (context, index) {
                  final item = riwayat[index];
                  if (selectedTab == 1 && item["favorite"] == false) {
                    return const SizedBox.shrink();
                  }
                  return _buildCard(item);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _searchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(24),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: "Cari riwayat...",
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }

  Widget _tabSwitcher() {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [_tabButton("Riwayat", 0), _tabButton("Favorit", 1)],
      ),
    );
  }

  Widget _tabButton(String label, int index) {
    bool active = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: active ? Colors.teal : Colors.black54,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard(Map<String, dynamic> item) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFEFFFF7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFAEEEDC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item["jawa"],
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    item["favorite"] = !item["favorite"];
                  });
                },
                child: Icon(
                  item["favorite"] ? Icons.star : Icons.star_border,
                  color: item["favorite"] ? Colors.amber : Colors.grey,
                  size: 26,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            item["indo"],
            style: const TextStyle(
              fontSize: 15,
              color: Colors.teal,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.access_time, size: 15, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                item["time"],
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
