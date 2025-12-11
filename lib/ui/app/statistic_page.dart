import 'package:flutter/material.dart';

class StatisticPage extends StatelessWidget {
  const StatisticPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ------------------ TOP BAR ------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Statistic",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Text("This month"),
                        Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // ------------------ TOTAL EXPENSE CARD ------------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    colors: [Color(0xff6A5AE0), Color(0xff8F8CFF)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Total expense",
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "\$3,734",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Text(
                          "\$4000 per month",
                          style: TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: LinearProgressIndicator(
                            value: 0.93,
                            backgroundColor:
                            Colors.white.withOpacity(0.3),
                            valueColor:
                            const AlwaysStoppedAnimation(Colors.orange),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // ------------------ EXPENSE BREAKDOWN ------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Expense Breakdown",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Text("Week"),
                        Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                ],
              ),

             SizedBox(height: 8),
              Text("Limit \$900 / week",
                  style: TextStyle(color: Colors.grey)),

             SizedBox(height: 16),

             
              // ------------------ SPENDING DETAILS ------------------
           Text(
                "Spending Details",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 4),
              Text(
                "Your expenses are divided into 6 categories",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),

               SizedBox(height: 16),

              // ------------------ CATEGORY GRID ------------------
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.8,
                  children: [
                    categoryCard(Icons.shopping_cart,
                        "Shop", "-\$1190", Colors.blue.shade100),
                    categoryCard(Icons.directions_car,
                        "Transport", "-\$867", Colors.red.shade100),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  // ------------------ CATEGORY CARD ------------------
  Widget categoryCard(
      IconData icon, String title, String amount, Color bg) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold)),
              Text(amount,
                  style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}
