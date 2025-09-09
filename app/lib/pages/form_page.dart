import 'package:dpg_app/components/form/form_actions.dart';
import 'package:dpg_app/components/form/form_fields.dart';
import 'package:dpg_app/components/form/image_picker_section.dart';
import 'package:dpg_app/components/home/my_textfield.dart';
import 'package:flutter/material.dart';
import 'dart:io';


class FormPage extends StatefulWidget {
  const FormPage({Key? key}) : super(key: key);

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _selectedDepartment;
  File? _selectedImage;

  final List<String> _departments = ["Water Supply", "Electricity", "Roads"];

  void _onImageSelected(File image) {
    setState(() {
      _selectedImage = image;
    });
  }

  void _onDepartmentChanged(String? value) {
    setState(() {
      _selectedDepartment = value;
    });
  }

  Future<void> _submitGrievance() async {
    if (_selectedDepartment == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select a department"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      // Show loading
      FormActions.showLoadingDialog(context);
      
      await Future.delayed(const Duration(seconds: 2));
      
      FormActions.hideLoadingDialog(context);
      
      // Show success and navigate back
      FormActions.showSuccessDialog(
        context,
        onOkPressed: () {
          Navigator.pop(context); // Close dialog
          Navigator.pop(context); // Go back
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'File a Grievance',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Form Fields Section
                FormFields(
                  departments: _departments,
                  selectedDepartment: _selectedDepartment,
                  titleController: _titleController,
                  descriptionController: _descriptionController,
                  onDepartmentChanged: _onDepartmentChanged,
                ),
                const SizedBox(height: 16),

                // Image Picker Section
                ImagePickerSection(
                  selectedImage: _selectedImage,
                  onImageSelected: _onImageSelected,
                ),
                const SizedBox(height: 16),

                // Form Actions (Info Notice + Submit Button)
                FormActions(
                  onSubmit: _submitGrievance,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}