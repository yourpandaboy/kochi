import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/features/vendor_profile/application/vendor_menu_item_service.dart';
import 'package:kochi/features/vendor_profile/domain/models/vendor_menu_item.model.dart';
import 'dart:io';

final vendorMenuItemControllerProvider =
    StateNotifierProvider<VendorMenuItemController, AsyncValue<void>>((ref) {
      return VendorMenuItemController(ref);
    });

class VendorMenuItemController extends StateNotifier<AsyncValue<void>> {
  VendorMenuItemController(this.ref) : super(const AsyncData(null));

  final Ref ref;

  Future<bool> saveMenuItem(VendorMenuItem item, {List<File>? photos}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref
          .read(vendorMenuItemServiceProvider)
          .saveMenuItem(item, photos: photos);
    });
    return !state.hasError;
  }
}
