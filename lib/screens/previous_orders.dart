import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foodiez/constants/my_texts.dart';
import 'package:intl/intl.dart';

class PrevoiusOrders extends StatefulWidget {
  const PrevoiusOrders({super.key});

  @override
  _PrevoiusOrdersState createState() => _PrevoiusOrdersState();
}

class _PrevoiusOrdersState extends State<PrevoiusOrders> {
  List<Map<String, dynamic>> requestData = [];
  bool isLoading = false;
  String formatDate(Timestamp timestamp) {
    DateTime date = timestamp.toDate();
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(date); // Example: 2025-02-16 14:30:45
  }


  Future<void> fetchDataByUid() async {
    setState(() {
      isLoading = true;
    });

    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print("No user is logged in.");
        return;
      }

      // Query Firestore for documents where 'uid' matches the current user's UID
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('Request')
          .where('uid', isEqualTo: user.uid)
          .get();

      // Loop through the documents and update the requestData list
      List<Map<String, dynamic>> fetchedData = [];
      for (var doc in querySnapshot.docs) {
        fetchedData.add(doc.data() as Map<String, dynamic>);
      }

      setState(() {
        requestData = fetchedData;
        isLoading = false;
      });
    } catch (e) {
      print("Error fetching data: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchDataByUid(); // Automatically fetch data when the screen loads
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(MyTexts.ordersHistory),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : requestData.isEmpty
          ? Center(child: Text("No requests found."))
          : ListView.builder(
        itemCount: requestData.length,
        itemBuilder: (context, index) {
          var item = requestData[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              title: SizedBox(
                width: 12,
                height: 250,
                child: ListView.builder(
                  itemCount: item['foodList'].length,
                  itemBuilder: (context, index) {
                    return Text(item['foodList'][index]['name'].toString());
                  },
                ),
              ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Address: ${item['address'] ?? 'No Address'}"),
                    Text(
                      "Order Date: ${formatDate(requestData[index]['orderDate'])}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,      // Make text bold
                        fontSize: 16,                     // Set a good readable font size
                        color: Colors.white,              // Set the text color to black for better contrast
                        backgroundColor: Colors.black,   // Optional: Highlight background color for visibility
                      ),
                    )

                  ],
                ),
              trailing: Text("Total: \$${item['total'] ?? '0'}"),
            ),
          );
        },
      ),
    );
  }
}
