import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../config/app_colors.dart';
import '../../components/custom_button.dart';
import '../../components/custom_text_field.dart';
import '../../providers/auth_provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _locationController;
  late final TextEditingController _bioController;
  bool _isLoading = false;
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    final auth = context.read<AuthProvider>();
    _nameController = TextEditingController(text: auth.name.isEmpty ? 'Alex Johnson' : auth.name);
    _emailController = TextEditingController(text: auth.email.isEmpty ? 'alex.johnson@email.com' : auth.email);
    _phoneController = TextEditingController(text: '+1 234 567 8900');
    _locationController = TextEditingController(text: 'San Francisco, CA');
    _bioController = TextEditingController(
        text: 'Adventure seeker & travel enthusiast. Exploring the world one destination at a time. 🌍✈️');
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _save() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      
      final auth = context.read<AuthProvider>();
      
      if (_imageFile != null) {
        await auth.updateProfileImage(_imageFile!.path);
      }

      if (_nameController.text.trim().isNotEmpty) {
        await auth.updateProfile(_nameController.text.trim());
      }

      await Future.delayed(const Duration(milliseconds: 500));
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile updated successfully!'),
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
        title: const Text('Edit Profile'),
        backgroundColor: AppColors.background,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 12),

              // Avatar
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: Stack(
                    children: [
                      Consumer<AuthProvider>(
                        builder: (context, auth, _) {
                          ImageProvider img;
                          if (_imageFile != null) {
                            img = FileImage(_imageFile!);
                          } else if (auth.profileImage.isNotEmpty) {
                            img = FileImage(File(auth.profileImage));
                          } else {
                            img = const NetworkImage('https://i.pravatar.cc/200?img=11');
                          }
                          return CircleAvatar(
                            radius: 52,
                            backgroundColor: AppColors.primary,
                            backgroundImage: img,
                          );
                        },
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.camera_alt_rounded,
                              color: Colors.white, size: 18),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),

              CustomTextField(
                label: 'Full Name',
                hint: 'Enter your full name',
                controller: _nameController,
                prefixIcon: Icon(Icons.person_outline_rounded,
                    color: AppColors.textHint, size: 20),
                validator: (v) =>
                    v!.isEmpty ? 'Name is required' : null,
              ),
              const SizedBox(height: 18),

              CustomTextField(
                label: 'Email Address',
                hint: 'Enter your email',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icon(Icons.mail_outline_rounded,
                    color: AppColors.textHint, size: 20),
                validator: (v) =>
                    !v!.contains('@') ? 'Invalid email' : null,
              ),
              const SizedBox(height: 18),

              CustomTextField(
                label: 'Phone Number',
                hint: 'Enter your phone number',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                prefixIcon: Icon(Icons.phone_outlined,
                    color: AppColors.textHint, size: 20),
              ),
              const SizedBox(height: 18),

              CustomTextField(
                label: 'Location',
                hint: 'Your city or country',
                controller: _locationController,
                prefixIcon: Icon(Icons.location_on_outlined,
                    color: AppColors.textHint, size: 20),
              ),
              const SizedBox(height: 18),

              CustomTextField(
                label: 'Bio',
                hint: 'Tell us about yourself...',
                controller: _bioController,
                maxLines: 3,
                prefixIcon: Icon(Icons.info_outline_rounded,
                    color: AppColors.textHint, size: 20),
              ),
              const SizedBox(height: 32),

              CustomButton(
                text: 'Save Changes',
                onPressed: _save,
                isLoading: _isLoading,
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
