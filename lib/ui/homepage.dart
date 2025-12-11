import 'package:expance_app/ui/app/statistic_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header( context),
              SizedBox(height: 18),
              expenseCard(),
              SizedBox(height: 18),
               Text(
                "Expense List",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                ),
              ),
              SizedBox(height: 12),
              Expanded(child: expenseList()),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------TOP HEADER -----------------------------
  Widget header(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            Text('Monety'),
            SizedBox(height: 10,),
            CircleAvatar(
             radius: 22,
             backgroundImage: AssetImage(
               "assets/icons/boy.png",
             ),
            ),
          ],
        ),
        Column(mainAxisAlignment: MainAxisAlignment.start,crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           Text("Morning",
               style:
               TextStyle(fontSize: 14, color: Colors.grey[800])),
           Text(
             "Blaszczykowski", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),],
        ),
        Column(
          children: [
            Icon(Icons.search),
            SizedBox(height: 10,),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Text("This month"),
                  Icon(Icons.arrow_drop_down)
                ],
              ),
            ),
          ],
        ),
        Column(
          children: [
        Container(
        padding: const EdgeInsets.symmetric(
    horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    ),
    child: GestureDetector(onTap: (){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>StatisticPage()));
    },
        child: Icon(Icons.arrow_drop_down)),
        )
          ],
        )
      ],
    );
  }

  // --------------------- EXPENSE CARD ------------------------
  Widget expenseCard() {
    return Container(
      width: double.infinity,
      height: 140,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xff6A5AE0), Color(0xff8F8CFF)],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Expense total",
                    style: TextStyle(
                        color: Colors.white70)),
                SizedBox(height: 8),
                Text(
                  "\$3,734",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text(
                  "+\$240 than last month",
                  style: TextStyle(
                      color: Colors.orangeAccent,
                      fontSize: 12),
                ),
              ],
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset("assets/icons/homeImage.png"),
            ],
          )
        ],
      ),
    );
  }

  Widget _chartBar(double height, Color color) {
    return Container(
      width: 22,
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  // ------------------- EXPENSE LIST ------------------------
  Widget expenseList() {
    return ListView(
      children: [
        _dateCard(
          date: "Tuesday, 14",
          total: "-\$1380",
          children: [
            _expenseTile(
                Icons.shopping_cart,
                "Shop",
                "Buy new clothes",
                "-\$90",
                Colors.blue.shade100),
            _expenseTile(
                Icons.phone_android,
                "Electronic",
                "Buy new iPhone 14",
                "-\$1290",
                Colors.orange.shade100),
          ],
        ),
        const SizedBox(height: 12),
        _dateCard(
          date: "Monday, 13",
          total: "-\$60",
          children: [
            _expenseTile(
                Icons.directions_car,
                "Transportation",
                "Trip to Malang",
                "-\$60",
                Colors.red.shade100),
          ],
        ),
      ],
    );
  }

  Widget _dateCard({
    required String date,
    required String total,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              Text(date,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold)),
              Text(total,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold)),
            ],
          ),
          const Divider(),
          ...children,
        ],
      ),
    );
  }

  Widget _expenseTile(IconData icon,
      String title,
      String subtitle,
      String price,
      Color bgColor,) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight:
                        FontWeight.bold)),
                Text(subtitle,
                    style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12)),
              ],
            ),
          ),
          Text(
            price,
            style: const TextStyle(
                color: Colors.pink,
                fontWeight:
                FontWeight.bold),
          )
        ],
      ),
    );
  }

}
