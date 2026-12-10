// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_config_with_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelConfigWithInfo {
  List<String>? get allowedFlagReasons;
  ChannelConfigWithInfoAutomod get automod;
  ChannelConfigWithInfoAutomodBehavior get automodBehavior;
  Thresholds? get automodThresholds;
  String? get blocklist;
  ChannelConfigWithInfoBlocklistBehavior? get blocklistBehavior;
  List<BlockListOptions>? get blocklists;
  ChatPreferences? get chatPreferences;
  List<Command> get commands;
  bool get connectEvents;
  bool get countMessages;
  DateTime get createdAt;
  bool get customEvents;
  bool get deliveryEvents;
  Map<String, List<String>>? get grants;
  bool get markMessagesPending;
  int get maxMessageLength;
  String get messageRetention;
  bool get mutes;
  String get name;
  int? get partitionSize;
  String? get partitionTtl;
  bool get polls;
  ChannelConfigWithInfoPushLevel? get pushLevel;
  bool get pushNotifications;
  bool get quotes;
  bool get reactions;
  bool get readEvents;
  bool get reminders;
  bool get replies;
  bool get search;
  bool get sharedLocations;
  bool get skipLastMsgUpdateForSystemMsgs;
  bool get typingEvents;
  DateTime get updatedAt;
  bool get uploads;
  bool get urlEnrichment;
  bool get userMessageReminders;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelConfigWithInfo &&
            const DeepCollectionEquality().equals(
              other.allowedFlagReasons,
              allowedFlagReasons,
            ) &&
            (identical(other.automod, automod) || other.automod == automod) &&
            (identical(other.automodBehavior, automodBehavior) || other.automodBehavior == automodBehavior) &&
            (identical(other.automodThresholds, automodThresholds) || other.automodThresholds == automodThresholds) &&
            (identical(other.blocklist, blocklist) || other.blocklist == blocklist) &&
            (identical(other.blocklistBehavior, blocklistBehavior) || other.blocklistBehavior == blocklistBehavior) &&
            const DeepCollectionEquality().equals(
              other.blocklists,
              blocklists,
            ) &&
            (identical(other.chatPreferences, chatPreferences) || other.chatPreferences == chatPreferences) &&
            const DeepCollectionEquality().equals(other.commands, commands) &&
            (identical(other.connectEvents, connectEvents) || other.connectEvents == connectEvents) &&
            (identical(other.countMessages, countMessages) || other.countMessages == countMessages) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.customEvents, customEvents) || other.customEvents == customEvents) &&
            (identical(other.deliveryEvents, deliveryEvents) || other.deliveryEvents == deliveryEvents) &&
            const DeepCollectionEquality().equals(other.grants, grants) &&
            (identical(other.markMessagesPending, markMessagesPending) ||
                other.markMessagesPending == markMessagesPending) &&
            (identical(other.maxMessageLength, maxMessageLength) || other.maxMessageLength == maxMessageLength) &&
            (identical(other.messageRetention, messageRetention) || other.messageRetention == messageRetention) &&
            (identical(other.mutes, mutes) || other.mutes == mutes) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.partitionSize, partitionSize) || other.partitionSize == partitionSize) &&
            (identical(other.partitionTtl, partitionTtl) || other.partitionTtl == partitionTtl) &&
            (identical(other.polls, polls) || other.polls == polls) &&
            (identical(other.pushLevel, pushLevel) || other.pushLevel == pushLevel) &&
            (identical(other.pushNotifications, pushNotifications) || other.pushNotifications == pushNotifications) &&
            (identical(other.quotes, quotes) || other.quotes == quotes) &&
            (identical(other.reactions, reactions) || other.reactions == reactions) &&
            (identical(other.readEvents, readEvents) || other.readEvents == readEvents) &&
            (identical(other.reminders, reminders) || other.reminders == reminders) &&
            (identical(other.replies, replies) || other.replies == replies) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.sharedLocations, sharedLocations) || other.sharedLocations == sharedLocations) &&
            (identical(
                  other.skipLastMsgUpdateForSystemMsgs,
                  skipLastMsgUpdateForSystemMsgs,
                ) ||
                other.skipLastMsgUpdateForSystemMsgs == skipLastMsgUpdateForSystemMsgs) &&
            (identical(other.typingEvents, typingEvents) || other.typingEvents == typingEvents) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.uploads, uploads) || other.uploads == uploads) &&
            (identical(other.urlEnrichment, urlEnrichment) || other.urlEnrichment == urlEnrichment) &&
            (identical(other.userMessageReminders, userMessageReminders) ||
                other.userMessageReminders == userMessageReminders));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(allowedFlagReasons),
    automod,
    automodBehavior,
    automodThresholds,
    blocklist,
    blocklistBehavior,
    const DeepCollectionEquality().hash(blocklists),
    chatPreferences,
    const DeepCollectionEquality().hash(commands),
    connectEvents,
    countMessages,
    createdAt,
    customEvents,
    deliveryEvents,
    const DeepCollectionEquality().hash(grants),
    markMessagesPending,
    maxMessageLength,
    messageRetention,
    mutes,
    name,
    partitionSize,
    partitionTtl,
    polls,
    pushLevel,
    pushNotifications,
    quotes,
    reactions,
    readEvents,
    reminders,
    replies,
    search,
    sharedLocations,
    skipLastMsgUpdateForSystemMsgs,
    typingEvents,
    updatedAt,
    uploads,
    urlEnrichment,
    userMessageReminders,
  ]);

  @override
  String toString() {
    return 'ChannelConfigWithInfo(allowedFlagReasons: $allowedFlagReasons, automod: $automod, automodBehavior: $automodBehavior, automodThresholds: $automodThresholds, blocklist: $blocklist, blocklistBehavior: $blocklistBehavior, blocklists: $blocklists, chatPreferences: $chatPreferences, commands: $commands, connectEvents: $connectEvents, countMessages: $countMessages, createdAt: $createdAt, customEvents: $customEvents, deliveryEvents: $deliveryEvents, grants: $grants, markMessagesPending: $markMessagesPending, maxMessageLength: $maxMessageLength, messageRetention: $messageRetention, mutes: $mutes, name: $name, partitionSize: $partitionSize, partitionTtl: $partitionTtl, polls: $polls, pushLevel: $pushLevel, pushNotifications: $pushNotifications, quotes: $quotes, reactions: $reactions, readEvents: $readEvents, reminders: $reminders, replies: $replies, search: $search, sharedLocations: $sharedLocations, skipLastMsgUpdateForSystemMsgs: $skipLastMsgUpdateForSystemMsgs, typingEvents: $typingEvents, updatedAt: $updatedAt, uploads: $uploads, urlEnrichment: $urlEnrichment, userMessageReminders: $userMessageReminders)';
  }
}
