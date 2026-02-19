import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/features/profile/application/current_profile_provider.dart';
import 'package:kochi/features/profile/domain/models/profile.model.dart';
import 'package:kochi/features/vendor_profile/application/current_vendor_profile_provider.dart';
import 'package:kochi/features/vendor_profile/application/vendor_profile_controller.dart';
import 'package:kochi/features/vendor_profile/application/vendor_profile_service.dart';
import 'package:kochi/features/vendor_profile/data/vendor_profile_repository.dart';
import 'package:kochi/features/vendor_profile/domain/vendor_categories.dart';
import 'package:kochi/localization/string_hardcoded.dart';
import 'package:kochi/utils/async_value_ui.dart';

class VendorProfileSetupPage extends ConsumerStatefulWidget {
  const VendorProfileSetupPage({super.key});

  @override
  ConsumerState<VendorProfileSetupPage> createState() =>
      _VendorProfileSetupPageState();
}

class _VendorProfileSetupPageState
    extends ConsumerState<VendorProfileSetupPage> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _selectedCategory;
  String? _logoUrl;
  bool _didInit = false;
  bool _isUploadingLogo = false;

  final _picker = ImagePicker();

  @override
  void dispose() {
    _businessNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadLogo() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1000,
      maxHeight: 1000,
      imageQuality: 85,
    );
    if (picked == null) return;

    setState(() {
      _isUploadingLogo = true;
    });

    try {
      final url = await ref
          .read(vendorProfileRepositoryProvider)
          .uploadVendorLogo(File(picked.path));
      if (!mounted) return;
      setState(() {
        _logoUrl = url;
      });
      ref.read(vendorProfileServiceProvider).updateLogoUrl(url);
    } finally {
      if (!mounted) return;
      setState(() {
        _isUploadingLogo = false;
      });
    }
  }

  Future<void> _submit() async {
    final formState = _formKey.currentState;
    if (formState == null) return;
    if (!formState.validate()) return;

    await ref
        .read(vendorProfileControllerProvider.notifier)
        .saveVendorProfile(
          businessName: _businessNameController.text.trim(),
          description: _descriptionController.text.trim(),
          category: _selectedCategory ?? vendorFoodCategories.first,
          logoUrl: _logoUrl,
        );

    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Vendor profile saved'.hardcoded)));
      context.go('/vendor');
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue>(
      vendorProfileControllerProvider,
      (_, state) => state.showAlertDialogOnError(context),
    );

    final profileAsync = ref.watch(currentProfileProvider);
    final vendorProfileAsync = ref.watch(currentVendorProfileProvider);
    final saveState = ref.watch(vendorProfileControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Vendor Profile Setup'.hardcoded)),
      body: Padding(
        padding: const EdgeInsets.all(Sizes.p16),
        child: profileAsync.when(
          data: (profile) {
            final vendorStatus =
                profile?.vendorStatusResolved ?? VendorStatus.none;
            final activeRole = profile?.activeRoleResolved ?? AppRole.consumer;

            if (activeRole != AppRole.vendor ||
                vendorStatus != VendorStatus.approved) {
              return Center(
                child: Text(
                  'Switch to Vendor mode and get approved to edit vendor profile.'
                      .hardcoded,
                ),
              );
            }

            return vendorProfileAsync.when(
              data: (vendorProfile) {
                if (!_didInit) {
                  _didInit = true;
                  _businessNameController.text =
                      vendorProfile?.businessName ?? '';
                  _descriptionController.text =
                      vendorProfile?.description ?? '';
                  _selectedCategory = vendorProfile?.category;
                  _logoUrl = vendorProfile?.logoUrl;
                }

                return Form(
                  key: _formKey,
                  child: ListView(
                    children: [
                      Center(
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 48,
                              backgroundImage: _logoUrl != null
                                  ? NetworkImage(_logoUrl!)
                                  : null,
                              child: _logoUrl == null
                                  ? const Icon(Icons.store, size: 40)
                                  : null,
                            ),
                            gapH12,
                            OutlinedButton(
                              onPressed: _isUploadingLogo
                                  ? null
                                  : _pickAndUploadLogo,
                              child: _isUploadingLogo
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text('Upload logo'.hardcoded),
                            ),
                          ],
                        ),
                      ),
                      gapH24,
                      TextFormField(
                        controller: _businessNameController,
                        decoration: InputDecoration(
                          labelText: 'Business name'.hardcoded,
                          border: const OutlineInputBorder(),
                        ),
                        validator: (value) {
                          final v = value?.trim() ?? '';
                          if (v.isEmpty) return 'Required'.hardcoded;
                          return null;
                        },
                      ),
                      gapH16,
                      TextFormField(
                        controller: _descriptionController,
                        decoration: InputDecoration(
                          labelText: 'Description'.hardcoded,
                          border: const OutlineInputBorder(),
                        ),
                        maxLines: 4,
                        validator: (value) {
                          final v = value?.trim() ?? '';
                          if (v.isEmpty) return 'Required'.hardcoded;
                          return null;
                        },
                      ),
                      gapH16,
                      DropdownButtonFormField<String>(
                        value: _selectedCategory,
                        decoration: InputDecoration(
                          labelText: 'Category'.hardcoded,
                          border: const OutlineInputBorder(),
                        ),
                        items: vendorFoodCategories
                            .map(
                              (c) => DropdownMenuItem(value: c, child: Text(c)),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedCategory = value;
                          });
                        },
                        validator: (value) {
                          if ((value ?? '').isEmpty)
                            return 'Required'.hardcoded;
                          return null;
                        },
                      ),
                      gapH24,
                      ElevatedButton(
                        onPressed: saveState.isLoading ? null : _submit,
                        child: saveState.isLoading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text('Save'.hardcoded),
                      ),
                    ],
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(child: Text(e.toString())),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, st) => Center(child: Text(e.toString())),
        ),
      ),
    );
  }
}
