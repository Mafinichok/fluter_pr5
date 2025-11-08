import 'package:flutter/material.dart';

class AddCatalogForm extends StatefulWidget {
  final Function(String name, String description) onAdd;

  const AddCatalogForm({required this.onAdd});

  @override
  _AddCatalogFormState createState() => _AddCatalogFormState();
}

class _AddCatalogFormState extends State<AddCatalogForm> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();

  void _addPlant() {
    if (_nameController.text.isNotEmpty) {
      widget.onAdd(_nameController.text, _descController.text);
      _nameController.clear();
      _descController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        border: Border(bottom: BorderSide(color: Colors.grey)),
      ),
      child: Column(
        children: [
          Text('Добавить в каталог', style: TextStyle(fontSize: 18)),
          SizedBox(height: 10),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(labelText: 'Название растения'),
          ),
          SizedBox(height: 10),
          TextField(
            controller: _descController,
            decoration: InputDecoration(labelText: 'Описание'),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: _addPlant,
            child: Text('Добавить в каталог'),
          ),
        ],
      ),
    );
  }
}