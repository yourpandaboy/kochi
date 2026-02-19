import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
class VendorProfile extends Equatable {
  final String? id;
  final String? businessName;
  final String? description;
  final String? category;
  final String? logoUrl;
  final bool isOnline;
  final double? latitude;
  final double? longitude;
  final DateTime? lastOnlineAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const VendorProfile({
    this.id,
    this.businessName,
    this.description,
    this.category,
    this.logoUrl,
    this.isOnline = false,
    this.latitude,
    this.longitude,
    this.lastOnlineAt,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    businessName,
    description,
    category,
    logoUrl,
    isOnline,
    latitude,
    longitude,
    lastOnlineAt,
    createdAt,
    updatedAt,
  ];

  VendorProfile copyWith({
    String? id,
    String? businessName,
    String? description,
    String? category,
    String? logoUrl,
    bool? isOnline,
    double? latitude,
    double? longitude,
    DateTime? lastOnlineAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VendorProfile(
      id: id ?? this.id,
      businessName: businessName ?? this.businessName,
      description: description ?? this.description,
      category: category ?? this.category,
      logoUrl: logoUrl ?? this.logoUrl,
      isOnline: isOnline ?? this.isOnline,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      lastOnlineAt: lastOnlineAt ?? this.lastOnlineAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'businessName': businessName,
      'description': description,
      'category': category,
      'logoUrl': logoUrl,
      'isOnline': isOnline,
      'latitude': latitude,
      'longitude': longitude,
      'lastOnlineAt': lastOnlineAt?.toIso8601String(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory VendorProfile.fromMap(Map<String, dynamic> map) {
    return VendorProfile(
      id: map['id'] as String?,
      businessName: map['businessName'] as String?,
      description: map['description'] as String?,
      category: map['category'] as String?,
      logoUrl: map['logoUrl'] as String?,
      isOnline: (map['isOnline'] as bool?) ?? false,
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      lastOnlineAt: map['lastOnlineAt'] != null
          ? DateTime.parse(map['lastOnlineAt'] as String)
          : null,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'] as String)
          : null,
      updatedAt: map['updatedAt'] != null
          ? DateTime.parse(map['updatedAt'] as String)
          : null,
    );
  }
}
