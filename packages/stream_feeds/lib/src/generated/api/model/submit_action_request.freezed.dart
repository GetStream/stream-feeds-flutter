// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_action_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitActionRequest {
  SubmitActionRequestActionType get actionType;
  String? get appealId;
  BanActionRequestPayload? get ban;
  BlockActionRequestPayload? get block;
  BypassActionRequest? get bypass;
  CustomActionRequestPayload? get custom;
  DeleteActivityRequestPayload? get deleteActivity;
  DeleteCommentRequestPayload? get deleteComment;
  DeleteMessageRequestPayload? get deleteMessage;
  DeleteReactionRequestPayload? get deleteReaction;
  DeleteUserRequestPayload? get deleteUser;
  DeleteUserMessagesRequestPayload? get deleteUserMessages;
  EscalatePayload? get escalate;
  FlagRequest? get flag;
  String? get itemId;
  MarkReviewedRequestPayload? get markReviewed;
  RejectAppealRequestPayload? get rejectAppeal;
  RestoreActionRequestPayload? get restore;
  ShadowBlockActionRequestPayload? get shadowBlock;
  UnbanActionRequestPayload? get unban;
  UnblockActionRequestPayload? get unblock;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitActionRequest &&
            (identical(other.actionType, actionType) || other.actionType == actionType) &&
            (identical(other.appealId, appealId) || other.appealId == appealId) &&
            (identical(other.ban, ban) || other.ban == ban) &&
            (identical(other.block, block) || other.block == block) &&
            (identical(other.bypass, bypass) || other.bypass == bypass) &&
            (identical(other.custom, custom) || other.custom == custom) &&
            (identical(other.deleteActivity, deleteActivity) || other.deleteActivity == deleteActivity) &&
            (identical(other.deleteComment, deleteComment) || other.deleteComment == deleteComment) &&
            (identical(other.deleteMessage, deleteMessage) || other.deleteMessage == deleteMessage) &&
            (identical(other.deleteReaction, deleteReaction) || other.deleteReaction == deleteReaction) &&
            (identical(other.deleteUser, deleteUser) || other.deleteUser == deleteUser) &&
            (identical(other.deleteUserMessages, deleteUserMessages) ||
                other.deleteUserMessages == deleteUserMessages) &&
            (identical(other.escalate, escalate) || other.escalate == escalate) &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.markReviewed, markReviewed) || other.markReviewed == markReviewed) &&
            (identical(other.rejectAppeal, rejectAppeal) || other.rejectAppeal == rejectAppeal) &&
            (identical(other.restore, restore) || other.restore == restore) &&
            (identical(other.shadowBlock, shadowBlock) || other.shadowBlock == shadowBlock) &&
            (identical(other.unban, unban) || other.unban == unban) &&
            (identical(other.unblock, unblock) || other.unblock == unblock));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    actionType,
    appealId,
    ban,
    block,
    bypass,
    custom,
    deleteActivity,
    deleteComment,
    deleteMessage,
    deleteReaction,
    deleteUser,
    deleteUserMessages,
    escalate,
    flag,
    itemId,
    markReviewed,
    rejectAppeal,
    restore,
    shadowBlock,
    unban,
    unblock,
  ]);

  @override
  String toString() {
    return 'SubmitActionRequest(actionType: $actionType, appealId: $appealId, ban: $ban, block: $block, bypass: $bypass, custom: $custom, deleteActivity: $deleteActivity, deleteComment: $deleteComment, deleteMessage: $deleteMessage, deleteReaction: $deleteReaction, deleteUser: $deleteUser, deleteUserMessages: $deleteUserMessages, escalate: $escalate, flag: $flag, itemId: $itemId, markReviewed: $markReviewed, rejectAppeal: $rejectAppeal, restore: $restore, shadowBlock: $shadowBlock, unban: $unban, unblock: $unblock)';
  }
}
