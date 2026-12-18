import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../stream_feeds.dart' as api;
// Freezed writes the field type without the api prefix in the generated part.
import '../../generated/api/models.dart' show Attachment;

part 'activity_update_comment_request.freezed.dart';

/// A request for updating a comment to an activity.
@freezed
class ActivityUpdateCommentRequest with _$ActivityUpdateCommentRequest {
  const ActivityUpdateCommentRequest({
    this.comment,
    this.attachments,
    this.handleMentionNotifications,
    this.mentionedUserIds,
    this.skipEnrichUrl,
    this.skipPush,
    this.custom,
  });

  @override
  final String? comment;

  /// The new attachments of the comment.
  ///
  /// Replaces all existing attachments when set. Leaves them unchanged when
  /// `null`.
  @override
  final List<Attachment>? attachments;

  /// Whether to create notification activities for newly mentioned users,
  /// and delete them for users that are no longer mentioned.
  @override
  final bool? handleMentionNotifications;

  /// The IDs of the users mentioned in the comment.
  @override
  final List<String>? mentionedUserIds;

  /// Whether to skip URL enrichment for this comment.
  ///
  /// When `true`, the backend will not scrape links found in [comment] to
  /// build an Open Graph preview attachment.
  @override
  final bool? skipEnrichUrl;

  @override
  final bool? skipPush;

  @override
  final Map<String, Object?>? custom;
}

extension ActivityUpdateCommentRequestMapper on ActivityUpdateCommentRequest {
  api.UpdateCommentRequest toRequest() => api.UpdateCommentRequest(
    comment: comment,
    attachments: attachments,
    custom: custom,
    handleMentionNotifications: handleMentionNotifications,
    mentionedUserIds: mentionedUserIds,
    skipEnrichUrl: skipEnrichUrl,
    skipPush: skipPush,
  );
}
