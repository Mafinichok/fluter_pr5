import 'package:flutter/material.dart';

class AddPlantForm extends StatefulWidget {
  final TextEditingController nameController;
  final VoidCallback onAdd;
  final VoidCallback onCatalog;

  const AddPlantForm({
    required this.nameController,
    required this.onAdd,
    required this.onCatalog,
  });

  @override
  _AddPlantFormState createState() => _AddPlantFormState();
}

class _AddPlantFormState extends State<AddPlantForm> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        border: Border(top: BorderSide(color: Colors.grey)),
      ),
      child: Column(
        children: [
          Text('Добавить растение', style: TextStyle(fontSize: 18)),
          SizedBox(height: 10),
          TextField(
            controller: widget.nameController,
            decoration: InputDecoration(labelText: 'Название растения'),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: widget.onAdd,
                  child: Text('Добавить'),
                ),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: widget.onCatalog,
                child: Text('Каталог'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}