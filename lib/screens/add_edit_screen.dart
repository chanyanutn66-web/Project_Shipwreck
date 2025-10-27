import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/wreck.dart';
import '../services/wreck_service.dart';
import 'package:uuid/uuid.dart';

class AddEditScreen extends StatefulWidget {
  final Wreck? wreck;
  const AddEditScreen({super.key, this.wreck});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _locationController = TextEditingController();
  final _imageUrlController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  File? _pickedImage;

  @override
  void initState() {
    super.initState();
    if (widget.wreck != null) {
      _nameController.text = widget.wreck!.name;
      _descController.text = widget.wreck!.description;
      _locationController.text = widget.wreck!.location;
      _imageUrlController.text = widget.wreck!.imageUrl ?? '';
      _selectedDate = widget.wreck!.discoveredDate;
    }
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1500),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _pickedImage = File(pickedFile.path));
    }
  }

  void _saveForm() {
    if (!_formKey.currentState!.validate()) return;

    final newWreck = Wreck(
      id: widget.wreck?.id ?? const Uuid().v4(),
      name: _nameController.text,
      description: _descController.text,
      location: _locationController.text,
      imageUrl: _pickedImage?.path.isNotEmpty == true
          ? _pickedImage!.path
          : _imageUrlController.text.isNotEmpty
              ? _imageUrlController.text
              : null,
      discoveredDate: _selectedDate,
    );

    final service = Provider.of<WreckService>(context, listen: false);
    widget.wreck == null
        ? service.addWreck(newWreck)
        : service.updateWreck(widget.wreck!.id, newWreck);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.wreck == null ? 'เพิ่มซากเรือ' : 'แก้ไขซากเรือ')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'ชื่อเรือ'),
                  validator: (v) => v!.isEmpty ? 'กรุณากรอกชื่อ' : null,
                ),
                TextFormField(
                  controller: _descController,
                  decoration: const InputDecoration(labelText: 'รายละเอียด'),
                  maxLines: 3,
                ),
                TextFormField(
                  controller: _locationController,
                  decoration: const InputDecoration(labelText: 'สถานที่ค้นพบ'),
                ),
                TextFormField(
                  controller: _imageUrlController,
                  decoration: const InputDecoration(labelText: 'ลิงก์รูปภาพ (URL)'),
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.image),
                  label: const Text('เลือกรูปจากเครื่อง'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'วันที่ค้นพบ: ${DateFormat('yyyy-MM-dd').format(_selectedDate)}',
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.calendar_today),
                      onPressed: _pickDate,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saveForm,
                  child: const Text('บันทึก'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
