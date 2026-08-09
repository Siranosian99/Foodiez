part of '../widgets/items_list.dart';
void _showEditCategoryDialog(int index,BuildContext context,CategoryModel categories) {
  TextEditingController nameController = TextEditingController(text: categories.name);
  TextEditingController imageController = TextEditingController(text: categories.image);
  TextEditingController keysController=TextEditingController(text: categories.keys);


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
              Text("Edit Category", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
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
                      context.read<CategoryProvider>().deleteCategory(index);
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.delete, color: Colors.red),
                    label: Text("Delete", style: TextStyle(color: Colors.red)),
                  ),

                  // Save Button
                  ElevatedButton(
                    onPressed: ()async {
                     await context.read<CategoryProvider>().updateCategory(index, nameController.text, imageController.text,keysController.text);
                      nameController.dispose();
                      imageController.dispose();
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
