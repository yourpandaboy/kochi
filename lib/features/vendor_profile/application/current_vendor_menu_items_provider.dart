import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/features/vendor_profile/data/vendor_menu_repository.dart';
import 'package:kochi/features/vendor_profile/domain/models/vendor_menu_item.model.dart';

final currentVendorMenuItemsProvider =
    StreamProvider<List<VendorMenuItem>>((ref) {
  final repo = ref.watch(vendorMenuRepositoryProvider);
  return repo.watchMenuItems();
});
