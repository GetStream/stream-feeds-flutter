// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'decay_function_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DecayFunctionConfig {
  String? get base;
  String? get decay;
  String? get direction;
  String? get offset;
  String? get origin;
  String? get scale;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DecayFunctionConfig &&
            (identical(other.base, base) || other.base == base) &&
            (identical(other.decay, decay) || other.decay == decay) &&
            (identical(other.direction, direction) || other.direction == direction) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.origin, origin) || other.origin == origin) &&
            (identical(other.scale, scale) || other.scale == scale));
  }

  @override
  int get hashCode => Object.hash(runtimeType, base, decay, direction, offset, origin, scale);

  @override
  String toString() {
    return 'DecayFunctionConfig(base: $base, decay: $decay, direction: $direction, offset: $offset, origin: $origin, scale: $scale)';
  }
}
