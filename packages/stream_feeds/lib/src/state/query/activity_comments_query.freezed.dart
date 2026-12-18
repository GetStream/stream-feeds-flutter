// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_comments_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivityCommentsQuery {
  String get objectId;
  String get objectType;
  CommentsSort? get sort;
  int? get depth;
  int? get limit;
  int? get repliesLimit;
  String? get idAround;
  bool? get includeTopLevelCommentCount;
  String? get next;
  String? get previous;

  /// Create a copy of ActivityCommentsQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivityCommentsQueryCopyWith<ActivityCommentsQuery> get copyWith =>
      _$ActivityCommentsQueryCopyWithImpl<ActivityCommentsQuery>(
        this as ActivityCommentsQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivityCommentsQuery &&
            (identical(other.objectId, objectId) || other.objectId == objectId) &&
            (identical(other.objectType, objectType) || other.objectType == objectType) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.depth, depth) || other.depth == depth) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.repliesLimit, repliesLimit) || other.repliesLimit == repliesLimit) &&
            (identical(other.idAround, idAround) || other.idAround == idAround) &&
            (identical(
                  other.includeTopLevelCommentCount,
                  includeTopLevelCommentCount,
                ) ||
                other.includeTopLevelCommentCount == includeTopLevelCommentCount) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.previous, previous) || other.previous == previous));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    objectId,
    objectType,
    sort,
    depth,
    limit,
    repliesLimit,
    idAround,
    includeTopLevelCommentCount,
    next,
    previous,
  );

  @override
  String toString() {
    return 'ActivityCommentsQuery(objectId: $objectId, objectType: $objectType, sort: $sort, depth: $depth, limit: $limit, repliesLimit: $repliesLimit, idAround: $idAround, includeTopLevelCommentCount: $includeTopLevelCommentCount, next: $next, previous: $previous)';
  }
}

/// @nodoc
abstract mixin class $ActivityCommentsQueryCopyWith<$Res> {
  factory $ActivityCommentsQueryCopyWith(
    ActivityCommentsQuery value,
    $Res Function(ActivityCommentsQuery) _then,
  ) = _$ActivityCommentsQueryCopyWithImpl;
  @useResult
  $Res call({
    String objectId,
    String objectType,
    CommentsSort? sort,
    int? depth,
    int? limit,
    int? repliesLimit,
    String? idAround,
    bool? includeTopLevelCommentCount,
    String? next,
    String? previous,
  });
}

/// @nodoc
class _$ActivityCommentsQueryCopyWithImpl<$Res> implements $ActivityCommentsQueryCopyWith<$Res> {
  _$ActivityCommentsQueryCopyWithImpl(this._self, this._then);

  final ActivityCommentsQuery _self;
  final $Res Function(ActivityCommentsQuery) _then;

  /// Create a copy of ActivityCommentsQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? objectId = null,
    Object? objectType = null,
    Object? sort = freezed,
    Object? depth = freezed,
    Object? limit = freezed,
    Object? repliesLimit = freezed,
    Object? idAround = freezed,
    Object? includeTopLevelCommentCount = freezed,
    Object? next = freezed,
    Object? previous = freezed,
  }) {
    return _then(
      ActivityCommentsQuery(
        objectId: null == objectId
            ? _self.objectId
            : objectId // ignore: cast_nullable_to_non_nullable
                  as String,
        objectType: null == objectType
            ? _self.objectType
            : objectType // ignore: cast_nullable_to_non_nullable
                  as String,
        sort: freezed == sort
            ? _self.sort
            : sort // ignore: cast_nullable_to_non_nullable
                  as CommentsSort?,
        depth: freezed == depth
            ? _self.depth
            : depth // ignore: cast_nullable_to_non_nullable
                  as int?,
        limit: freezed == limit
            ? _self.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
        repliesLimit: freezed == repliesLimit
            ? _self.repliesLimit
            : repliesLimit // ignore: cast_nullable_to_non_nullable
                  as int?,
        idAround: freezed == idAround
            ? _self.idAround
            : idAround // ignore: cast_nullable_to_non_nullable
                  as String?,
        includeTopLevelCommentCount: freezed == includeTopLevelCommentCount
            ? _self.includeTopLevelCommentCount
            : includeTopLevelCommentCount // ignore: cast_nullable_to_non_nullable
                  as bool?,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
        previous: freezed == previous
            ? _self.previous
            : previous // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
