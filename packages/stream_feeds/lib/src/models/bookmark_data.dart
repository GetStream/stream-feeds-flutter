import 'package:freezed_annotation/freezed_annotation.dart';

import '../generated/api/models.dart';
import 'activity_data.dart';
import 'bookmark_folder_data.dart';
import 'comment_data.dart';
import 'user_data.dart';

part 'bookmark_data.freezed.dart';

/// A bookmark in the Stream Feeds system.
///
/// Allows users to save activities and comments for later reference. Can be
/// organized into folders and provides efficient retrieval of saved content
/// across devices.
@freezed
class BookmarkData with _$BookmarkData {
  const BookmarkData({
    required this.activity,
    this.comment,
    required this.createdAt,
    required this.objectId,
    required this.objectType,
    this.folder,
    required this.updatedAt,
    required this.user,
    this.custom,
  });

  /// The activity that has been bookmarked, or the activity of the
  /// bookmarked [comment].
  @override
  final ActivityData activity;

  /// The comment that has been bookmarked, if this is a comment bookmark.
  @override
  final CommentData? comment;

  /// The date and time when the bookmark was created.
  @override
  final DateTime createdAt;

  /// The bookmark folder this bookmark belongs to, if any.
  @override
  final BookmarkFolderData? folder;

  /// The date and time when the bookmark was last updated.
  @override
  final DateTime updatedAt;

  /// The user who created the bookmark.
  @override
  final UserData user;

  /// Custom data associated with the bookmark.
  @override
  final Map<String, Object?>? custom;

  /// The ID of the bookmarked object: the comment ID for a comment bookmark,
  /// otherwise the [activity] ID.
  @override
  final String objectId;

  /// The type of the bookmarked object, such as `activity` or `comment`.
  @override
  final String objectType;

  /// Unique identifier for the bookmark, generated from the [objectId] and the user ID.
  /// This identifier is used for simpler identification of bookmarks.
  String get id => '$objectId${user.id}';
}

/// Extension function to convert a [BookmarkResponse] to a [BookmarkData] model.
extension BookmarkResponseMapper on BookmarkResponse {
  /// Converts this API bookmark response to a domain [BookmarkData] instance.
  ///
  /// Returns a [BookmarkData] instance containing all the bookmark information
  /// from the API response with proper type conversions and null handling.
  BookmarkData toModel() {
    return BookmarkData(
      activity: activity.toModel(),
      comment: comment?.toModel(),
      createdAt: createdAt,
      objectId: objectId,
      objectType: objectType,
      folder: folder?.toModel(),
      updatedAt: updatedAt,
      user: user.toModel(),
      custom: custom,
    );
  }
}
