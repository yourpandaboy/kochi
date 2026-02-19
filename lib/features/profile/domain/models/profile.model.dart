// lib/features/profile/domain/models/profile.model.dart
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

typedef ProfileID = String;

enum AppRole { consumer, vendor }

enum VendorStatus { none, pending, approved, rejected }

AppRole _appRoleFromString(String? value) {
  if (value == null) return AppRole.consumer;
  for (final role in AppRole.values) {
    if (role.name == value) return role;
  }
  return AppRole.consumer;
}

VendorStatus _vendorStatusFromString(String? value) {
  if (value == null) return VendorStatus.none;
  for (final status in VendorStatus.values) {
    if (status.name == value) return status;
  }
  return VendorStatus.none;
}

@immutable
class Profile extends Equatable {
  final ProfileID? id;
  final String? name;
  final String? bio;
  final String? phone;
  final String? photoUrl;
  final bool? profileCompleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final AppRole? activeRole;
  final VendorStatus? vendorStatus;

  const Profile({
    this.id,
    this.name,
    this.bio,
    this.phone,
    this.photoUrl,
    this.profileCompleted = false,
    this.createdAt,
    this.updatedAt,
    this.activeRole,
    this.vendorStatus,
  });

  AppRole get activeRoleResolved => activeRole ?? AppRole.consumer;
  VendorStatus get vendorStatusResolved => vendorStatus ?? VendorStatus.none;

  @override
  List<Object?> get props => [
    id,
    name,
    bio,
    phone,
    photoUrl,
    profileCompleted,
    createdAt,
    updatedAt,
    activeRoleResolved,
    vendorStatusResolved,
  ];

  Profile copyWith({
    String? id,
    String? name,
    String? bio,
    String? phone,
    String? photoUrl,
    bool? profileCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
    AppRole? activeRole,
    VendorStatus? vendorStatus,
  }) {
    return Profile(
      id: id ?? this.id,
      name: name ?? this.name,
      bio: bio ?? this.bio,
      phone: phone ?? this.phone,
      photoUrl: photoUrl ?? this.photoUrl,
      profileCompleted: profileCompleted ?? this.profileCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      activeRole: activeRole ?? this.activeRole,
      vendorStatus: vendorStatus ?? this.vendorStatus,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'bio': bio,
      'phone': phone,
      'photoUrl': photoUrl,
      'profileCompleted': profileCompleted,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      if (activeRole != null) 'activeRole': activeRole!.name,
      if (vendorStatus != null) 'vendorStatus': vendorStatus!.name,
    };
  }

  factory Profile.fromMap(Map<String, dynamic> map) {
    return Profile(
      id: map['id'] as String?,
      name: map['name'] as String?,
      bio: map['bio'] as String?,
      phone: map['phone'] as String?,
      photoUrl: map['photoUrl'] as String?,
      profileCompleted: map['profileCompleted'] as bool? ?? false,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'] as String)
          : null,
      updatedAt: map['updatedAt'] != null
          ? DateTime.parse(map['updatedAt'] as String)
          : null,
      activeRole: map.containsKey('activeRole')
          ? _appRoleFromString(map['activeRole'] as String?)
          : null,
      vendorStatus: map.containsKey('vendorStatus')
          ? _vendorStatusFromString(map['vendorStatus'] as String?)
          : null,
    );
  }
}
