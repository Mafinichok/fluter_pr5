import 'package:flutter/material.dart';

class AddEventForm extends StatefulWidget {
  final Function(String title, String description) onAdd;

  const AddEventForm({required this.onAdd});

  @override
  _AddEventFormState createState() => _AddEventFormState();
}

class _AddEventFormState extends State<AddEventForm> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  void _addEvent() {
    if (_titleController.text.isNotEmpty && _descController.text.isNotEmpty) {
      widget.onAdd(_titleController.text, _descController.text);
      _titleController.clear();
      _descController.clear();
    }
  }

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
          Text('Добавить событие', style: TextStyle(fontSize: 18)),
          SizedBox(height: 10),
          TextField(
            controller: _titleController,
            decoration: InputDecoration(labelText: 'Название события'),
          ),
          SizedBox(height: 10),
          TextField(
            controller: _descController,
            decoration: InputDecoration(labelText: 'Описание'),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: _addEvent,
            child: Text('Добавить событие'),
          ),
        ],
      ),
    );
  }
}