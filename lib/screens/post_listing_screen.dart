import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_routes.dart';
import '../models/category.dart';
import '../providers/listings_provider.dart';
import '../theme.dart';
import '../utils/photo_picker.dart';
import '../widgets/photo_view.dart';

class PostListingScreen extends StatefulWidget {
  const PostListingScreen({super.key});

  @override
  State<PostListingScreen> createState() => _PostListingScreenState();
}

class _PostListingScreenState extends State<PostListingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _category;
  String? _condition;
  String _photo = '';
  bool _isPosting = false;
  final _photoPicker = PhotoPicker();

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final photo = await _photoPicker.pickFromGallery();
      if (photo == null || !mounted) return;
      setState(() => _photo = photo);
    } on PhotoTooLargeException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.toString())));
    } catch (e) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text(
            "Couldn't open your photos. Check the app's photo permission.",
          ),
        ),
      );
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fix the fields marked in red.')),
      );
      return;
    }
    setState(() => _isPosting = true);
    try {
      final listing = await context.read<ListingsProvider>().addListing(
        title: _titleController.text,
        price: double.parse(_priceController.text.trim()),
        category: _category!,
        condition: _condition!,
        location: _locationController.text,
        description: _descriptionController.text,
        photo: _photo,
      );
      if (!mounted) return;
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.posted,
        arguments: listing.id,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isPosting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Couldn't post your listing. Please try again."),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: SouqColors.background,
      appBar: AppBar(
        title: const Text('Post a Listing'),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(18)),
        ),
      ),
      body: AbsorbPointer(
        absorbing: _isPosting,
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
            children: [
              Material(
                color: theme.colorScheme.surface,
                elevation: 1,
                shadowColor: Colors.black.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  key: const Key('post_photo'),
                  borderRadius: BorderRadius.circular(20),
                  onTap: _pickPhoto,
                  child: Container(
                    height: _photo.isEmpty ? 136 : 210,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: SouqColors.teal.withValues(alpha: 0.25),
                        width: 1.2,
                      ),
                    ),
                    child: _photo.isEmpty
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: SouqColors.teal.withValues(alpha: 0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.add_a_photo_rounded,
                                  color: SouqColors.teal,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Add a photo (optional)',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: SouqColors.text,
                                ),
                              ),
                            ],
                          )
                        : Stack(
                            fit: StackFit.expand,
                            children: [
                              PhotoView(photo: _photo),
                              Positioned(
                                top: 10,
                                right: 10,
                                child: IconButton.filledTonal(
                                  tooltip: 'Remove photo',
                                  icon: const Icon(Icons.close_rounded),
                                  onPressed: () =>
                                      setState(() => _photo = ''),
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: SouqColors.border.withValues(alpha: 0.7),
                  ),
                ),
                child: Column(
                  children: [
                    TextFormField(
                      controller: _titleController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Title',
                        hintText: 'e.g. Calculus textbook',
                      ),
                      validator: (value) {
                        final text = value?.trim() ?? '';
                        if (text.isEmpty) return 'Title is required';
                        if (text.length < 3) {
                          return 'Title must be at least 3 characters';
                        }
                        if (text.length > 60) {
                          return 'Title must be 60 characters or less';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _priceController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Price (SAR)',
                        hintText: 'e.g. 50',
                      ),
                      validator: (value) {
                        final text = value?.trim() ?? '';
                        if (text.isEmpty) return 'Price is required';
                        final price = double.tryParse(text);
                        if (price == null) return 'Enter numbers only';
                        if (price <= 0) return 'Price must be more than 0';
                        if (price > 100000) return 'Price is too high';
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      initialValue: _category,
                      decoration: const InputDecoration(labelText: 'Category'),
                      items: [
                        for (final c in kCategories)
                          DropdownMenuItem(value: c, child: Text(c)),
                      ],
                      onChanged: (v) => setState(() => _category = v),
                      validator: (v) => v == null ? 'Choose a category' : null,
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      initialValue: _condition,
                      decoration: const InputDecoration(labelText: 'Condition'),
                      items: [
                        for (final c in kConditions)
                          DropdownMenuItem(value: c, child: Text(c)),
                      ],
                      onChanged: (v) => setState(() => _condition = v),
                      validator: (v) =>
                          v == null ? 'Choose the condition' : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _locationController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Pickup location',
                        hintText: 'e.g. Building 57',
                      ),
                      validator: (value) => (value?.trim() ?? '').isEmpty
                          ? 'Pickup location is required'
                          : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 4,
                      maxLength: 500,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                        alignLabelWithHint: true,
                      ),
                      validator: (value) {
                        final text = value?.trim() ?? '';
                        if (text.isEmpty) return 'Description is required';
                        if (text.length < 10) {
                          return 'Write at least 10 characters';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: _isPosting ? null : _submit,
                child: _isPosting
                    ? const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 12),
                          Text('Posting...'),
                        ],
                      )
                    : const Text('Post listing'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
