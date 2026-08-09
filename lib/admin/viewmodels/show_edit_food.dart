part of '../views/fetched_inside_foods.dart';
void _showEditFoodDialog(int index,BuildContext context, FoodModel food, Function onSave) {
  TextEditingController nameController = TextEditingController(text: food.name);
  TextEditingController imageController = TextEditingController(text:  food.image);
  TextEditingController descriptionController = TextEditingController(text:  food.description);
  TextEditingController priceController = TextEditingController(text: food.price);
  TextEditingController discountController = TextEditingController(text: food.discount);
  TextEditingController keysController=TextEditingController(text: food.keys);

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
              Text("Edit Food Item", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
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
                decoration: InputDecoration(labelText: "Food Name", border: OutlineInputBorder()),
              ),
              SizedBox(height: 10),

              // Description
              TextField(
                controller: descriptionController,
                decoration: InputDecoration(labelText: "Description", border: OutlineInputBorder()),
                maxLines: 3,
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
                      controller: priceController,
                      decoration: InputDecoration(labelText: "Price", border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: discountController,
                      decoration: InputDecoration(labelText: "Discount", border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                    ),
                  ), SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: keysController,
                      decoration: InputDecoration(labelText: "Keys", border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Delete Button
                  TextButton.icon(
                    onPressed: () {
                      context.read<FoodItemProvider>().deleteFoodItem(index,keysController.text);
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.delete, color: Colors.red),
                    label: Text("Delete", style: TextStyle(color: Colors.red)),
                  ),

                  // Save Button
                  ElevatedButton(
                    onPressed: () async{
                     await context.read<FoodItemProvider>().updateFoodItem(index,nameController.text, descriptionController.text, imageController.text, priceController.text , discountController.text, keysController.text);
                     nameController.dispose();
                     descriptionController.dispose();
                     imageController.dispose();
                     priceController.dispose();
                     discountController.dispose();
                     keysController.dispose();

                     if (context.mounted) {
                       Navigator.pop(context);
                     }
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                    child: Text("Save", style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
