import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CriminalRecordScreen extends StatelessWidget {
  const CriminalRecordScreen({super.key});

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

            padding:
            const EdgeInsets.symmetric(
              horizontal: 30,
            ),

            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.start,

              children: [

                const Text(
                  "Criminal Records",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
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
                        Navigator.pop(
                            context);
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
              const EdgeInsets.all(
                  25),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  const Text(
                    "Criminal Records",
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 25),

                  // BUTTON + SEARCH
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                    children: [

                      ElevatedButton.icon(
                        onPressed: () {
                          showDialog(
                          context: context,
                          builder: (context) {

                          final TextEditingController idController =
                          TextEditingController();

                          final TextEditingController ageController =
                          TextEditingController();

                          final TextEditingController nameController =
                          TextEditingController();

                          final TextEditingController cnicController =
                          TextEditingController();

                          final TextEditingController crimeTypeController =
                          TextEditingController();

                          final TextEditingController statusController =
                          TextEditingController();

                          final TextEditingController addressController =
                          TextEditingController();

                          return Dialog(
                          shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          ),

                          child: Container(
                          width: 500,
                          height: 650,
                          padding: const EdgeInsets.all(20),

                          child: SingleChildScrollView(
                          child: Column(
                          children: [

                          const Text(
                          "Add Criminal Record",
                          style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff062B55),
                          ),
                          ),

                          const SizedBox(height: 10),

                          CircleAvatar(
                          radius: 35,
                          backgroundColor: Colors.grey.shade300,
                          child: const Icon(
                          Icons.person,
                          size: 40,
                          color: Colors.grey,
                          ),
                          ),

                          const SizedBox(height: 10),

                          ElevatedButton.icon(
                          onPressed: () {},

                          icon: const Icon(Icons.image),

                          label: const Text(
                          "Upload Picture",
                          ),
                          ),

                          const SizedBox(height: 15),

                          // ID + AGE
                          Row(
                          children: [

                          Expanded(
                          child: TextField(
                          controller: idController,
                          decoration:
                          inputDecoration("ID"),
                          ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                          child: TextField(
                          controller: ageController,
                          decoration:
                          inputDecoration("Age"),
                          ),
                          ),
                          ],
                          ),

                          const SizedBox(height: 10),

                          // NAME
                          TextField(
                          controller: nameController,
                          decoration:
                          inputDecoration("Full Name"),
                          ),

                          const SizedBox(height: 10),

                          // CNIC
                          TextField(
                          controller: cnicController,
                          decoration:
                          inputDecoration("CNIC"),
                          ),

                          const SizedBox(height: 10),

                          // CRIME TYPE
                          TextField(
                          controller: crimeTypeController,
                          decoration:
                          inputDecoration("Crime Type"),
                          ),

                          const SizedBox(height: 10),

                          // STATUS
                          TextField(
                          controller: statusController,
                          decoration:
                          inputDecoration("Status"),
                          ),

                          const SizedBox(height: 10),

                          // ADDRESS
                          SizedBox(
                          height: 120,

                          child: TextField(
                          controller: addressController,
                          maxLines: 5,

                          decoration:
                          inputDecoration("Address"),
                          ),
                          ),

                          const SizedBox(height: 20),

                          Row(
                          mainAxisAlignment:
                          MainAxisAlignment.end,

                          children: [

                          // CANCEL BUTTON
                          ElevatedButton.icon(
                          onPressed: () {
                          Navigator.pop(context);
                          },

                          style:
                          ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.grey,
                          ),

                          icon: const Icon(
                          Icons.close,
                          color: Colors.white,
                          ),

                          label: const Text(
                          "Cancel",
                          style: TextStyle(
                          color: Colors.white,
                          ),
                          ),
                          ),

                          const SizedBox(width: 10),

                          // SAVE BUTTON
                          ElevatedButton.icon(
                          onPressed: () async {

                          try {

                          await FirebaseFirestore
                              .instance
                              .collection(
                          'criminal_records')
                              .add({

                          'id':
                          idController.text,

                          'name':
                          nameController.text,

                          'cnic':
                          cnicController.text,

                          'age':
                          int.tryParse(
                          ageController.text)
                          ?? 0,

                          'crimeType':
                          crimeTypeController
                              .text,

                          'status':
                          statusController.text,

                          'address':
                          addressController.text,
                          });

                          ScaffoldMessenger.of(
                          context)
                              .showSnackBar(
                          const SnackBar(
                          content: Text(
                          "Record Saved Successfully",
                          ),
                          ),
                          );

                          Navigator.pop(context);

                          } catch (e) {

                          print(e);

                          ScaffoldMessenger.of(
                          context)
                              .showSnackBar(
                          SnackBar(
                          content: Text(
                          "Error: $e",
                          ),
                          ),
                          );
                          }
                          },

                          style:
                          ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.green,
                          ),

                          icon: const Icon(
                          Icons.save,
                          color: Colors.white,
                          ),

                          label: const Text(
                          "Save Record",
                          style: TextStyle(
                          color: Colors.white,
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
                          "Add New Record",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),



                    ],
                  ),

                  const SizedBox(
                      height: 30),

                  // TABLE
                  Expanded(
                    child: Card(
                      elevation: 5,

                      child:
                      SingleChildScrollView(
                        scrollDirection:
                        Axis.horizontal,

                        child: StreamBuilder<QuerySnapshot>(

                            stream: FirebaseFirestore.instance
                                .collection('criminal_records')
                                .snapshots(),

                            builder: (context, snapshot) {

                              if (!snapshot.hasData) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }

                              return  DataTable(

                          headingRowColor:
                          MaterialStateProperty
                              .all(
                            const Color(
                                0xff062B55),
                          ),

                          columns:
                          const [
                            DataColumn(
                              label: Text(
                                "Picture",
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label: Text(
                                "ID",
                                style:
                                TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label: Text(
                                "Name",
                                style:
                                TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label: Text(
                                "CNIC",
                                style:
                                TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label: Text(
                                "Age",
                                style:
                                TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label: Text(
                                "Crime Type",
                                style:
                                TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            DataColumn(
                              label: Text(
                                "Status",
                                style:
                                TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),


                          ],

                          rows: (snapshot.data?.docs ?? [])
                              .map((document) {

                            var data =
                            document.data()
                            as Map<String, dynamic>;

                            return dataRow(
                              data['image'] ?? '',
                              data['id']?.toString() ?? '',
                              data['name'] ?? '',
                              data['cnic'] ?? '',
                              data['age']?.toString() ?? '',
                              data['crimeType'] ?? '',
                              data['status'] ?? '',
                            );
                          }).toList(),
                              );
                            },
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
    );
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
  DataRow dataRow(
      String imageUrl,
      String id,
      String name,
      String cnic,
      String age,
      String crime,
      String status,
      ) {
    return DataRow(
      cells: [
        DataCell(
          CircleAvatar(
            radius: 22,
            backgroundImage:
            imageUrl.isNotEmpty
                ? NetworkImage(imageUrl)
                : null,

            child: imageUrl.isEmpty
                ? const Icon(Icons.person)
                : null,
          ),
        ),
        DataCell(Text(id)),
        DataCell(Text(name)),
        DataCell(Text(cnic)),
        DataCell(Text(age)),
        DataCell(Text(crime)),
        DataCell(Text(status)),


      ],
    );
  }
}