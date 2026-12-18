import 'package:freezed_annotation/freezed_annotation.dart';

import '../generated/api/models.dart';

part 'poll_option_data.freezed.dart';

/// A poll option in the Stream Feeds system.
///
/// Contains identifier, display text, and custom metadata for a single
/// option within a poll.
@freezed
class PollOptionData with _$PollOptionData {
  /// Creates a new [PollOptionData] instance.
  const PollOptionData({
    required this.id,
    required this.text,
    this.textI18n,
    this.custom,
  });

  /// Unique identifier for the poll option.
  @override
  final String id;

  /// The text of the poll option.
  @override
  final String text;

  /// Translations of [text], keyed by language code.
  @override
  final Map<String, String>? textI18n;

  /// Custom data as a map.
  @override
  final Map<String, Object?>? custom;
}

/// Extension function to convert a [PollOptionResponseData] to a [PollOptionData] model.
extension PollOptionResponseMapper on PollOptionResponseData {
  /// Converts this API poll option response to a domain [PollOptionData] instance.
  ///
  /// Returns a [PollOptionData] instance containing all the poll option information
  /// from the API response with proper type conversions and null handling.
  PollOptionData toModel() {
    return PollOptionData(
      id: id,
      text: text,
      textI18n: textI18n,
      custom: custom,
    );
  }
}
