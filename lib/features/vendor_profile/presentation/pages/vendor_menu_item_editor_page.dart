import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/features/profile/application/current_profile_provider.dart';
import 'package:kochi/features/profile/domain/models/profile.model.dart';
import 'package:kochi/features/vendor_profile/application/current_vendor_menu_items_provider.dart';
import 'package:kochi/features/vendor_profile/application/vendor_menu_item_controller.dart';
import 'package:kochi/features/vendor_profile/domain/models/vendor_menu_item.model.dart';
import 'package:kochi/localization/string_hardcoded.dart';
import 'package:kochi/utils/async_value_ui.dart';

class VendorMenuItemEditorPage extends ConsumerStatefulWidget {
  const VendorMenuItemEditorPage({super.key, this.itemId});

  final String? itemId;

  @override
  ConsumerState<VendorMenuItemEditorPage> createState() =>
      _VendorMenuItemEditorPageState();
}

class _VendorMenuItemEditorPageState
    extends ConsumerState<VendorMenuItemEditorPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  final _picker = ImagePicker();

  VendorMenuItem? _editingItem;
  File? _photoFile;
  bool _isAvailable = true;
  bool _didInit = false;

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
      maxHeight: 1200,
      imageQuality: 85,
    );
    if (picked == null) return;

    if (!mounted) return;
    setState(() {
      _photoFile = File(picked.path);
    });
  }

  Future<void> _submit() async {
    final formState = _formKey.currentState;
    if (formState == null) return;
    if (!formState.validate()) return;

    final now = DateTime.now();

    final item = VendorMenuItem(
      id: _editingItem?.id ?? '',
      name: _nameController.text.trim(),
      priceYen: int.parse(_priceController.text.trim()),
      photoUrl: _editingItem?.photoUrl,
      isAvailable: _isAvailable,
      createdAt: _editingItem?.createdAt ?? now,
      updatedAt: now,
    );

    final ok = await ref
        .read(vendorMenuItemControllerProvider.notifier)
        .saveMenuItem(item, photos: _photoFile != null ? [_photoFile!] : null);
    if (!ok) return;

    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Menu item saved'.hardcoded)));
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue>(
      vendorMenuItemControllerProvider,
      (_, state) => state.showAlertDialogOnError(context),
    );

    final profileAsync = ref.watch(currentProfileProvider);
    final menuItemsAsync = ref.watch(currentVendorMenuItemsProvider);
    final saveState = ref.watch(vendorMenuItemControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.itemId == null
              ? 'New Menu Item'.hardcoded
              : 'Edit Menu Item'.hardcoded,
        ),
      ),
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
                  'Switch to Vendor mode and get approved to edit menu.'
                      .hardcoded,
                ),
              );
            }

            return menuItemsAsync.when(
              data: (items) {
                if (!_didInit) {
                  _didInit = true;

                  if (widget.itemId != null) {
                    final existing = items
                        .where((e) => e.id == widget.itemId)
                        .cast<VendorMenuItem?>()
                        .firstWhere((e) => e != null, orElse: () => null);

                    if (existing != null) {
                      _editingItem = existing;
                      _nameController.text = existing.name;
                      _priceController.text = existing.priceYen.toString();
                      _isAvailable = existing.isAvailable;
                    }
                  }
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
                              backgroundImage: _photoFile != null
                                  ? FileImage(_photoFile!)
                                  : _editingItem?.photoUrl != null
                                  ? NetworkImage(_editingItem!.photoUrl!)
                                  : null,
                              child:
                                  _photoFile == null &&
                                      _editingItem?.photoUrl == null
                                  ? const Icon(Icons.fastfood, size: 40)
                                  : null,
                            ),
                            gapH12,
                            OutlinedButton(
                              onPressed: _pickPhoto,
                              child: Text('Upload photo'.hardcoded),
                            ),
                          ],
                        ),
                      ),
                      gapH24,
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: 'Name'.hardcoded,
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
                        controller: _priceController,
                        decoration: InputDecoration(
                          labelText: 'Price (yen)'.hardcoded,
                          border: const OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          final v = value?.trim() ?? '';
                          if (v.isEmpty) return 'Required'.hardcoded;
                          final parsed = int.tryParse(v);
                          if (parsed == null) return 'Invalid number'.hardcoded;
                          if (parsed < 0) return 'Must be >= 0'.hardcoded;
                          return null;
                        },
                      ),
                      gapH16,
                      SwitchListTile(
                        value: _isAvailable,
                        onChanged: (v) => setState(() {
                          _isAvailable = v;
                        }),
                        title: Text('Available'.hardcoded),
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
