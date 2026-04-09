import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Color.fromARGB(255, 70, 64, 227),
                          child: Text(
                            "U",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Welcome back,",
                              style: TextStyle(color: Colors.grey),
                            ),
                            Text(
                              "Ummay Humaira Rashid",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Stack(
                      children: const [
                        Icon(Icons.notifications_none, size: 28),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: CircleAvatar(
                            radius: 4,
                            backgroundColor: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xff5F5AEF), Color(0xff7B6EF6)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Total Balance",
                        style: TextStyle(color: Colors.white70),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: const [
                          Text(
                            "\$8,945",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            ".32",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "Savings: \$5,500",
                            style: TextStyle(color: Colors.white70),
                          ),
                          Row(
                            children: [
                              Text(
                                "Last 30 days: +\$300",
                                style: TextStyle(color: Colors.white70),
                              ),
                              SizedBox(width: 5),
                              Icon(
                                Icons.arrow_forward,
                                color: Colors.white70,
                                size: 16,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    actionButton(Icons.compare_arrows, "Transfer"),
                    actionButton(Icons.account_balance, "Pay Bills"),
                    actionButton(Icons.link, "Invest"),
                  ],
                ),

                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Recent Transactions",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "View All",
                      style: TextStyle(color: Color(0xff5F5AEF)),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                transactionTile(
                  Icons.movie,
                  "Netflix Subscription",
                  "Entertainment • Today",
                  "\$19.99",
                  Colors.red,
                ),

                transactionTile(
                  Icons.local_cafe,
                  "Coffee Shop",
                  "Food & Drink • Today",
                  "\$4.50",
                  Colors.red,
                ),

                transactionTile(
                  Icons.attach_money,
                  "Salary Deposit",
                  "Income • Yesterday",
                  "+\$3500.00",
                  Colors.green,
                ),

                transactionTile(
                  Icons.shopping_cart,
                  "Grocery Store",
                  "Shopping • Yesterday",
                  "\$55.80",
                  Colors.red,
                ),

                transactionTile(
                  Icons.shopping_bag,
                  "Amazon Purchase",
                  "Shopping • 2 days ago",
                  "\$120.45",
                  Colors.red,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget actionButton(IconData icon, String text) {
    return Column(
      children: [
        Container(
          width: 90,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 10)],
          ),
          child: Center(child: Icon(icon, color: Color(0xff5F5AEF))),
        ),
        const SizedBox(height: 8),
        Text(text),
      ],
    );
  }

  Widget transactionTile(
    IconData icon,
    String title,
    String subtitle,
    String amount,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey.shade200,
            child: Icon(icon, color: Colors.black54),
          ),
          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),

          Text(
            amount,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
