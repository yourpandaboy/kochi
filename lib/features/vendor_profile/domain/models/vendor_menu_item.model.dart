import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
class VendorMenuItem extends Equatable {
  final String id;
  final String name;
  final int priceYen;
  final String? photoUrl;
  final bool isAvailable;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const VendorMenuItem({
    required this.id,
    required this.name,
    required this.priceYen,
    this.photoUrl,
    this.isAvailable = true,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        priceYen,
        photoUrl,
        isAvailable,
        createdAt,
        updatedAt,
      ];

  VendorMenuItem copyWith({
    String? id,
    String? name,
    int? priceYen,
    String? photoUrl,
    bool? isAvailable,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VendorMenuItem(
      id: id ?? this.id,
      name: name ?? this.name,
      priceYen: priceYen ?? this.priceYen,
      photoUrl: photoUrl ?? this.photoUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'priceYen': priceYen,
      'photoUrl': photoUrl,
      'isAvailable': isAvailable,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory VendorMenuItem.fromMap(Map<String, dynamic> map) {
    return VendorMenuItem(
      id: map['id'] as String,
      name: map['name'] as String,
      priceYen: (map['priceYen'] as num).toInt(),
      photoUrl: map['photoUrl'] as String?,
      isAvailable: (map['isAvailable'] as bool?) ?? true,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'] as String)
          : null,
      updatedAt: map['updatedAt'] != null
          ? DateTime.parse(map['updatedAt'] as String)
          : null,
    );
  }
}
