import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../components/custom_button.dart';
import '../../components/custom_text_field.dart';
import '../../models/destination_model.dart';
import '../../providers/destination_provider.dart';

/// Halaman AddTravelScreen digunakan untuk menambahkan destinasi wisata baru
/// ke dalam aplikasi. Pengguna dapat mengisi nama tempat, lokasi, gambar dari Galeri,
/// dan menyimpannya. Data baru ini akan dikelola oleh DestinationProvider.
class AddTravelScreen extends StatefulWidget {
  const AddTravelScreen({super.key});

  @override
  State<AddTravelScreen> createState() => _AddTravelScreenState();
}

class _AddTravelScreenState extends State<AddTravelScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedCategory = 'Mountains';
  bool _isLoading = false;
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  final List<String> _categories = [
    'Mountains', 'Islands', 'Lakes', 'Waterfalls', 'Volcanoes'
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  /// Fungsi ini dipanggil saat tombol "Save Destination" ditekan.
  /// Membungkus semua teks dan foto yang di-input menjadi sebuah objek DestinationModel,
  /// lalu mengirimkannya ke fungsi addDestination() milik DestinationProvider.
  void _save() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 1)); // Simulate processing

      if (mounted) {
        final newDestination = DestinationModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: _nameController.text.trim(),
          location: _locationController.text.trim(),
          description: _descriptionController.text.trim().isEmpty 
              ? 'A beautiful new destination added by you.' 
              : _descriptionController.text.trim(),
          imageUrl: _imageFile != null 
              ? _imageFile!.path 
              : 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=600',
          rating: 5.0,
          reviewCount: 0,
          price: double.tryParse(_priceController.text) ?? 0.0,
          distance: '0 km',
          category: _selectedCategory,
        );

        context.read<DestinationProvider>().addDestination(newDestination);

        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Travel destination added successfully!'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Add Travel'),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Destination Details', style: AppTextStyles.headlineSmall),
              const SizedBox(height: 20),

              CustomTextField(
                label: 'Name',
                hint: 'e.g. Mount Bromo',
                controller: _nameController,
                validator: (v) => v!.isEmpty ? 'Name is required' : null,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Wilayah / Location',
                hint: 'e.g. East Java, Indonesia',
                controller: _locationController,
                validator: (v) => v!.isEmpty ? 'Location is required' : null,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Description / Keterangan',
                hint: 'Ceritakan tentang tempat ini...',
                controller: _descriptionController,
                maxLines: 3,
                validator: (v) => v!.isEmpty ? 'Description is required' : null,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Price (\$)',
                hint: 'e.g. 150',
                controller: _priceController,
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Price is required' : null,
              ),
              const SizedBox(height: 16),

              const SizedBox(height: 16),

              Text('Image / Gambar', style: AppTextStyles.titleSmall),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.inputBorder),
                    image: _imageFile != null
                        ? DecorationImage(
                            image: FileImage(_imageFile!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: _imageFile == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_photo_alternate_outlined, size: 40, color: AppColors.textHint),
                            const SizedBox(height: 8),
                            Text('Tap to select an image', style: AppTextStyles.bodySmall),
                          ],
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 16),

              Text('Category', style: AppTextStyles.titleSmall),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.inputBorder),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedCategory,
                    isExpanded: true,
                    items: _categories.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value, style: AppTextStyles.bodyMedium),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        _selectedCategory = newValue!;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 32),

              CustomButton(
                text: 'Save Destination',
                onPressed: _save,
                isLoading: _isLoading,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
