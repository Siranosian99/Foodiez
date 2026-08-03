// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:foodiez/constants/my_texts.dart';
//
// class RestaurantOrders extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(MyTexts().ordersHistory),
//       ),
//       body: StreamBuilder<QuerySnapshot>(
//         stream: FirebaseFirestore.instance.collection('Request').snapshots(), // 🔥 Real-time updates
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           }
//
//           if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//             return Center(child: Text("No Orders found."));
//           }
//
//           var requestData = snapshot.data!.docs;
//
//           return ListView.builder(
//             itemCount: requestData.length,
//             itemBuilder: (context, index) {
//               var item = requestData[index].data() as Map<String, dynamic>;
//               List<dynamic> orders=(item['foodList'] as List<dynamic>)
//                   .map((foodItem) => Text("- ${foodItem['name']}"))
//                   .toList();
//               // Check if the order has a comment
//               String? comments = item['comments'];  // Assuming 'comments' is a field in your Firestore
//
//               return Card(
//                 margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 child: ListTile(
//                   title: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Address: ${item['address'] ?? 'No Address'}",
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                       SizedBox(height: 5),
//                       Text("Food Items:"),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: (item['foodList'] as List<dynamic>)
//                             .map((foodItem) => Text("- ${foodItem['name']}"))
//                             .toList(),
//                       ),
//                       SizedBox(height: 10),
//
//                       // Show the comment if it exists
//                       comments != null && comments.isNotEmpty
//                           ? Text(
//                         "Comments: $comments",
//                         style: TextStyle(color: Colors.red, fontStyle: FontStyle.italic),
//                       )
//                           : SizedBox.shrink(),  // If no comments, show nothing
//                     ],
//                   ),
//                   trailing: Column(
//                     children: [
//                       Text("Total: \$${item['total'] ?? '0'}"),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
