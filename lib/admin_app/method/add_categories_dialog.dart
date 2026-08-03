part of '../screens/fetched_food_data.dart';
void _showAddCatagoriesDialog(String key,BuildContext context) {
  TextEditingController nameController = TextEditingController();
  TextEditingController imageController = TextEditingController();
  TextEditingController keysController=TextEditingController();
  TextEditingController menuIdController=TextEditingController();
  FirebaseCall call =FirebaseCall();

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          left: 16, right: 16,
          top: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16, // Adjust for keyboard
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Add Category", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),

              // Image Preview
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(imageController.text, height: 120, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Icon(Icons.image, size: 100, color: Colors.grey)),
              ),
              SizedBox(height: 10),

              // Food Name
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Category Name", border: OutlineInputBorder()),
              ),
              SizedBox(height: 10),

              // Image URL
              TextField(
                controller: imageController,
                decoration: InputDecoration(labelText: "Image URL", border: OutlineInputBorder()),
                onChanged: (_) {
                  // Refresh UI when URL changes
                  (context as Element).markNeedsBuild();
                },
              ),
              SizedBox(height: 10),

              // Price & Discount Row
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: keysController,
                      decoration: InputDecoration(labelText: "Keys", border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: menuIdController,
                      decoration: InputDecoration(labelText: "Menu ID", border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  call.addCategory(nameController.text, imageController.text, keysController.text);
                  nameController.clear();
                  imageController.clear();
                  keysController.clear();
                  menuIdController.clear();
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: Text("Add", style: TextStyle(color: Colors.white)),
              ),

              // Save Button

            ],
          ),
        ),
      );
    },
  );
}
