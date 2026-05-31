import 'package:flutter/material.dart';

class FirRecordScreen extends StatelessWidget {
  const FirRecordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      body: Column(
        children: [

          // TOP BAR
          Container(
            height: 80,
            color: const Color(0xff062B55),
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
            ),

            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [

                const Text(
                  "FIR Records",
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

                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        Colors.red,
                      ),

                      icon: const Icon(
                        Icons.logout,
                        color: Colors.white,
                      ),

                      label: const Text(
                        "Logout",
                        style: TextStyle(
                          color: Colors.white,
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
              const EdgeInsets.all(25),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(
                    "FIR Records",
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // BUTTON + SEARCH
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      ElevatedButton.icon(
                        onPressed: () {

                          showDialog(
                            context: context,

                            builder: (context) {

                              return Dialog(

                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(20),
                                ),

                                child: Container(
                                  width: 500,
                                  height: 650,

                                  padding:
                                  const EdgeInsets.all(20),

                                  child:
                                  SingleChildScrollView(

                                    child: Column(
                                      children: [

                                        const Text(
                                          "Add FIR Record",

                                          style: TextStyle(
                                            fontSize: 24,
                                            fontWeight:
                                            FontWeight.bold,
                                            color:
                                            Color(0xff062B55),
                                          ),
                                        ),

                                        const SizedBox(height: 10),

                                        CircleAvatar(
                                          radius: 35,
                                          backgroundColor:
                                          Colors.grey.shade300,

                                          child: const Icon(
                                            Icons.description,
                                            size: 40,
                                            color: Colors.grey,
                                          ),
                                        ),

                                        const SizedBox(height: 10),

                                        ElevatedButton.icon(
                                          onPressed: () {},

                                          icon:
                                          const Icon(Icons.image),

                                          label:
                                          const Text(
                                            "Upload FIR Image",
                                          ),
                                        ),

                                        const SizedBox(height: 15),

                                        // FIR ID + STATUS
                                        Row(
                                          children: [

                                            Expanded(
                                              child: TextField(
                                                decoration:
                                                inputDecoration(
                                                    "FIR ID"),
                                              ),
                                            ),

                                            const SizedBox(
                                                width: 10),

                                            Expanded(
                                              child: TextField(
                                                decoration:
                                                inputDecoration(
                                                    "Status"),
                                              ),
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 10),

                                        // COMPLAINANT
                                        TextField(
                                          decoration:
                                          inputDecoration(
                                              "Complainant Name"),
                                        ),

                                        const SizedBox(height: 10),

                                        // CRIME TYPE
                                        TextField(
                                          decoration:
                                          inputDecoration(
                                              "Crime Type"),
                                        ),

                                        const SizedBox(height: 10),

                                        // LOCATION
                                        TextField(
                                          decoration:
                                          inputDecoration(
                                              "Location"),
                                        ),

                                        const SizedBox(height: 10),

                                        // DESCRIPTION
                                        SizedBox(
                                          height: 120,

                                          child: TextField(
                                            maxLines: 5,

                                            decoration:
                                            inputDecoration(
                                                "Description"),
                                          ),
                                        ),

                                        const SizedBox(height: 20),

                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.end,

                                          children: [

                                            ElevatedButton.icon(
                                              onPressed: () {
                                                Navigator.pop(
                                                    context);
                                              },

                                              style:
                                              ElevatedButton.styleFrom(
                                                backgroundColor:
                                                Colors.grey,
                                              ),

                                              icon:
                                              const Icon(
                                                Icons.close,
                                                color:
                                                Colors.white,
                                              ),

                                              label:
                                              const Text(
                                                "Cancel",

                                                style:
                                                TextStyle(
                                                  color:
                                                  Colors.white,
                                                ),
                                              ),
                                            ),

                                            const SizedBox(width: 10),

                                            ElevatedButton.icon(
                                              onPressed: () {
                                                Navigator.pop(
                                                    context);
                                              },

                                              style:
                                              ElevatedButton.styleFrom(
                                                backgroundColor:
                                                Colors.green,
                                              ),

                                              icon:
                                              const Icon(
                                                Icons.save,
                                                color:
                                                Colors.white,
                                              ),

                                              label:
                                              const Text(
                                                "Save FIR Record",

                                                style:
                                                TextStyle(
                                                  color:
                                                  Colors.white,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );

                        },

                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.green,
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 18,
                          ),
                        ),

                        icon: const Icon(
                          Icons.add,
                          color: Colors.white,
                        ),

                        label: const Text(
                          "Add FIR Record",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),

                      SizedBox(
                        width: 280,

                        child: TextField(
                          decoration:
                          InputDecoration(
                            hintText:
                            "Search FIR...",

                            filled: true,
                            fillColor:
                            Colors.white,

                            border:
                            OutlineInputBorder(
                              borderRadius:
                              BorderRadius.circular(
                                  10),
                            ),

                            suffixIcon:
                            const Icon(
                              Icons.search,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // TABLE
                  Expanded(
                    child: Card(
                      elevation: 5,

                      child:
                      SingleChildScrollView(
                        scrollDirection:
                        Axis.horizontal,

                        child: DataTable(

                          headingRowColor:
                          MaterialStateProperty.all(
                            const Color(
                                0xff062B55),
                          ),

                          columns: const [

                            DataColumn(
                              label: Text(
                                "FIR ID",
                                style: TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label: Text(
                                "Complainant",
                                style: TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label: Text(
                                "Crime Type",
                                style: TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label: Text(
                                "Location",
                                style: TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label: Text(
                                "Status",
                                style: TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label: Text(
                                "Actions",
                                style: TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),
                            ),
                          ],

                          rows: [

                            firRow(
                              "101",
                              "Ali Hassan",
                              "Robbery",
                              "Peshawar",
                              "Under Investigation",
                            ),

                            firRow(
                              "102",
                              "Usman Khan",
                              "Theft",
                              "Islamabad",
                              "Pending",
                            ),

                            firRow(
                              "103",
                              "Bilal Ahmed",
                              "Assault",
                              "Lahore",
                              "Completed",
                            ),
                          ],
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
            const Color(0xff062B55),

            child: const Center(
              child: Text(
                "© 2025 Criminal Record Management System. All Rights Reserved.",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  DataRow firRow(
      String id,
      String complainant,
      String crime,
      String location,
      String status,
      ) {
    return DataRow(
      cells: [

        DataCell(Text(id)),
        DataCell(Text(complainant)),
        DataCell(Text(crime)),
        DataCell(Text(location)),
        DataCell(Text(status)),

        DataCell(
          Row(
            children: [

              ElevatedButton(
                onPressed: () {},

                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.blue,
                ),

                child: const Text(
                  "Edit",
                  style: TextStyle(
                    color:
                    Colors.white,
                  ),
                ),
              ),

              const SizedBox(width: 10),

              ElevatedButton(
                onPressed: () {},

                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.red,
                ),

                child: const Text(
                  "Delete",
                  style: TextStyle(
                    color:
                    Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
InputDecoration inputDecoration(
    String label) {

  return InputDecoration(

    labelText: label,

    border:
    OutlineInputBorder(
      borderRadius:
      BorderRadius.circular(12),
    ),

    enabledBorder:
    OutlineInputBorder(
      borderRadius:
      BorderRadius.circular(12),

      borderSide:
      const BorderSide(
        color: Colors.grey,
      ),
    ),

    focusedBorder:
    OutlineInputBorder(
      borderRadius:
      BorderRadius.circular(12),

      borderSide:
      const BorderSide(
        color:
        Color(0xff062B55),
        width: 2,
      ),
    ),
  );
}