import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() =>
      _SearchScreenState();
}

class _SearchScreenState
    extends State<SearchScreen> {

  TextEditingController
  searchController =
  TextEditingController();

  List<Map<String, String>>
  criminalRecords = [

    {
      "id": "1",
      "name": "Ali Hassan",
      "crime": "Robbery",
      "status": "Under Trial",
    },

    {
      "id": "2",
      "name": "Usman Khan",
      "crime": "Theft",
      "status": "Convicted",
    },

    {
      "id": "3",
      "name": "Bilal Ahmed",
      "crime": "Drug Case",
      "status": "Pending",
    },
  ];

  List<Map<String, String>>
  filteredRecords = [];

  @override
  void initState() {
    super.initState();

    filteredRecords =
        criminalRecords;
  }

  void searchRecord() {

    String searchText =
    searchController.text
        .toLowerCase();

    setState(() {

      filteredRecords =
          criminalRecords.where((record) {

            return record["name"]!
                .toLowerCase()
                .contains(searchText);

          }).toList();
    });
  }

  void clearSearch() {

    searchController.clear();

    setState(() {

      filteredRecords =
          criminalRecords;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      Colors.grey.shade200,

      body: Column(
        children: [

          // TOP BAR
          Container(
            height: 80,

            color:
            const Color(
                0xff062B55),

            padding:
            const EdgeInsets
                .symmetric(
              horizontal: 30,
            ),

            child: Row(
              mainAxisAlignment:
              MainAxisAlignment
                  .spaceBetween,

              children: [

                const Text(
                  "Search Records",

                  style:
                  TextStyle(
                    color:
                    Colors
                        .white,

                    fontSize: 30,

                    fontWeight:
                    FontWeight
                        .bold,
                  ),
                ),

                Row(
                  children: [

                    const Text(
                      "Welcome Admin",

                      style:
                      TextStyle(
                        color:
                        Colors
                            .white,

                        fontSize:
                        18,
                      ),
                    ),

                    const SizedBox(
                        width:
                        20),

                    ElevatedButton
                        .icon(

                      onPressed:
                          () {
                        Navigator.pop(
                            context);
                      },

                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        Colors.red,
                      ),

                      icon:
                      const Icon(
                        Icons
                            .logout,
                        color: Colors
                            .white,
                      ),

                      label:
                      const Text(
                        "Logout",

                        style:
                        TextStyle(
                          color:
                          Colors.white,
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
              const EdgeInsets
                  .all(25),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  const Text(
                    "Search Criminal Records",

                    style:
                    TextStyle(
                      fontSize:
                      35,

                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),

                  const SizedBox(
                      height:
                      25),

                  Row(
                    children: [

                      Expanded(
                        child:
                        TextField(

                          controller:
                          searchController,

                          decoration:
                          InputDecoration(

                            hintText:
                            "Enter Criminal Name",

                            filled:
                            true,

                            fillColor:
                            Colors.white,

                            border:
                            OutlineInputBorder(
                              borderRadius:
                              BorderRadius.circular(
                                  10),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(
                          width:
                          15),

                      ElevatedButton(
                        onPressed:
                        searchRecord,

                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.green,

                          padding:
                          const EdgeInsets.symmetric(
                            horizontal:
                            25,

                            vertical:
                            20,
                          ),
                        ),

                        child:
                        const Text(
                          "Search",

                          style:
                          TextStyle(
                            color:
                            Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(
                          width:
                          10),

                      ElevatedButton(
                        onPressed:
                        clearSearch,

                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.red,

                          padding:
                          const EdgeInsets.symmetric(
                            horizontal:
                            25,

                            vertical:
                            20,
                          ),
                        ),

                        child:
                        const Text(
                          "Clear",

                          style:
                          TextStyle(
                            color:
                            Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                      height:
                      30),

                  Expanded(
                    child: Card(
                      elevation:
                      5,

                      child:
                      SingleChildScrollView(
                        scrollDirection:
                        Axis.horizontal,

                        child:
                        DataTable(

                          headingRowColor:
                          MaterialStateProperty.all(
                            const Color(
                                0xff062B55),
                          ),

                          columns:
                          const [

                            DataColumn(
                              label:
                              Text(
                                "ID",

                                style:
                                TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label:
                              Text(
                                "Name",

                                style:
                                TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label:
                              Text(
                                "Crime",

                                style:
                                TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label:
                              Text(
                                "Status",

                                style:
                                TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),
                            ),
                          ],

                          rows:
                          filteredRecords
                              .map(
                                (
                                record,
                                ) {

                              return DataRow(
                                cells: [

                                  DataCell(
                                    Text(
                                      record["id"]!,
                                    ),
                                  ),

                                  DataCell(
                                    Text(
                                      record["name"]!,
                                    ),
                                  ),

                                  DataCell(
                                    Text(
                                      record["crime"]!,
                                    ),
                                  ),

                                  DataCell(
                                    Text(
                                      record["status"]!,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ).toList(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // FOOTER
          Container(
            height: 50,

            color:
            const Color(
                0xff062B55),

            child:
            const Center(
              child: Text(
                "© 2025 Criminal Record Management System. All Rights Reserved.",

                style:
                TextStyle(
                  color:
                  Colors
                      .white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}