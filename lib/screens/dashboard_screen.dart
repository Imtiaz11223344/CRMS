import 'package:flutter/material.dart';
import 'criminal_record_screen.dart';
import 'fir_record_screen.dart';
import 'search_screen.dart';
import 'report_screen.dart';
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [

          // LEFT SIDEBAR
          Container(
            width: 250,
            color: const Color(0xff062B55),

            child: Column(
              children: [

                const SizedBox(height: 25),

                // LOGO + TITLE
                Padding(
                  padding: const EdgeInsets.all(15),

                  child: const Row(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Icon(
                        Icons.security,
                        color: Colors.white,
                        size: 50,
                      ),

                      SizedBox(width: 10),

                      Expanded(
                        child: Text(
                          "CRIMINAL RECORD\nMANAGEMENT SYSTEM",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight:
                            FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // MENU ITEMS
                menuTile(
                  context,
                  Icons.dashboard,
                  "Dashboard",
                  const DashboardScreen(),
                ),

                menuTile(
                  context,
                  Icons.people,
                  "Criminal Records",
                  const CriminalRecordScreen(),
                ),

                menuTile(
                  context,
                  Icons.description,
                  "FIR Records",
                    const FirRecordScreen()                ),

                menuTile(
                  context,
                  Icons.search,
                  "Search Records",
                  const SearchScreen(),
                ),

                menuTile(
                  context,
                  Icons.bar_chart,
                  "Reports",
                    const ReportScreen()                ),

                const Spacer(),

                const Divider(color: Colors.white38),

                // SIDEBAR LOGOUT
                ListTile(
                  leading: const Icon(
                    Icons.logout,
                    color: Colors.white,
                  ),

                  title: const Text(
                    "Logout",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),

                  onTap: () {
                    Navigator.pop(context);
                  },
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),

          // RIGHT SIDE
          Expanded(
            child: Column(
              children: [

                // TOP BAR
                Container(
                  height: 80,
                  color: const Color(0xff062B55),

                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 30,
                  ),

                  child: Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                    children: [

                      const Text(
                        "Dashboard",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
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
                              fontSize: 18,
                            ),
                          ),

                          const SizedBox(width: 20),

                          // TOP LOGOUT BUTTON
                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pop(
                                  context);
                            },

                            style:
                            ElevatedButton
                                .styleFrom(
                              backgroundColor:
                              Colors.red,
                              padding:
                              const EdgeInsets
                                  .symmetric(
                                horizontal:
                                20,
                                vertical:
                                15,
                              ),
                            ),

                            icon: const Icon(
                              Icons.logout,
                              color:
                              Colors.white,
                            ),

                            label: const Text(
                              "Logout",
                              style:
                              TextStyle(
                                color: Colors
                                    .white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // BODY
                Expanded(
                  child: Container(
                    color: Colors.grey.shade200,

                    padding:
                    const EdgeInsets.all(30),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                      children: [

                        const Text(
                          "Dashboard Overview",
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          "Manage criminal records, FIR reports and searches",
                          style: TextStyle(
                            fontSize: 18,
                            color:
                            Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 30),

                        Expanded(
                          child:
                          GridView.count(
                            crossAxisCount:
                            2,

                            crossAxisSpacing:
                            20,

                            mainAxisSpacing:
                            20,

                            childAspectRatio:
                            2.4,

                            children: [

                              dashboardCard(
                                "Criminal Records",
                                Icons.people,
                                Colors.blue,
                              ),

                              dashboardCard(
                                "FIR Records",
                                Icons.description,
                                Colors.red,
                              ),

                              dashboardCard(
                                "Search Records",
                                Icons.search,
                                Colors.green,
                              ),

                              dashboardCard(
                                "Reports",
                                Icons.bar_chart,
                                Colors.orange,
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
                  height: 50,
                  color: const Color(
                      0xff062B55),

                  child: const Center(
                    child: Text(
                      "© 2025 Criminal Record Management System. All Rights Reserved.",
                      style: TextStyle(
                        color:
                        Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // MENU TILE METHOD
  static Widget menuTile(
      BuildContext context,
      IconData icon,
      String title,
      Widget screen) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius:
          BorderRadius.circular(
              12),
        ),

        child: ListTile(
          leading: Icon(
            icon,
            color: Colors.white,
          ),

          title: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),

          onTap: () {
            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) =>
                screen,
              ),
            );
          },
        ),
      ),
    );
  }

  // DASHBOARD CARD
  static Widget dashboardCard(
      String title,
      IconData icon,
      Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color:
            Colors.grey.shade300,
            blurRadius: 10,
            spreadRadius: 2,
          )
        ],
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(25),

        child: Row(
          children: [

            CircleAvatar(
              radius: 38,
              backgroundColor:
              color.withOpacity(
                  0.2),

              child: Icon(
                icon,
                color: color,
                size: 38,
              ),
            ),

            const SizedBox(width: 20),

            Expanded(
              child: Text(
                title,
                style:
                const TextStyle(
                  fontSize: 22,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}