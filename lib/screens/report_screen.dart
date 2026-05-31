import 'package:flutter/material.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      body: Column(
        children: [

          // TOP BAR
          Container(
            height: 70,
            color: const Color(0xff062B55),
            padding:
            const EdgeInsets.symmetric(horizontal: 25),

            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [

                const Text(
                  "Reports",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                Row(
                  children: [

                    const Text(
                      "Welcome Admin",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(width: 15),

                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        Colors.red,
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 12,
                        ),
                      ),

                      icon: const Icon(
                        Icons.logout,
                        color: Colors.white,
                        size: 18,
                      ),

                      label: const Text(
                        "Logout",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),

          // BODY
          Expanded(
            child: Padding(
              padding:
              const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(
                    "Reports Overview",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    "Monitor criminal records and FIR statistics",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Expanded(
                    child: GridView.count(
                      physics:
                      const NeverScrollableScrollPhysics(),

                      crossAxisCount: 2,

                      crossAxisSpacing: 15,

                      mainAxisSpacing: 15,

                      childAspectRatio: 3.6,

                      children: [

                        reportCard(
                          "Total Criminals",
                          "120",
                          Icons.people,
                          Colors.blue,
                        ),

                        reportCard(
                          "Total FIRs",
                          "85",
                          Icons.description,
                          Colors.red,
                        ),

                        reportCard(
                          "Pending Cases",
                          "34",
                          Icons.pending_actions,
                          Colors.orange,
                        ),

                        reportCard(
                          "Closed Cases",
                          "51",
                          Icons.check_circle,
                          Colors.green,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // FOOTER
          Container(
            height: 40,
            color:
            const Color(0xff062B55),

            child: const Center(
              child: Text(
                "© 2025 Criminal Record Management System. All Rights Reserved.",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget reportCard(
      String title,
      String value,
      IconData icon,
      Color color) {

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(16),

        boxShadow: [
          BoxShadow(
            color:
            Colors.grey.shade300,
            blurRadius: 8,
          ),
        ],
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(15),

        child: Row(
          children: [

            CircleAvatar(
              radius: 26,

              backgroundColor:
              color.withOpacity(0.15),

              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    title,
                    style:
                    const TextStyle(
                      fontSize: 16,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    value,
                    style:
                    TextStyle(
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}