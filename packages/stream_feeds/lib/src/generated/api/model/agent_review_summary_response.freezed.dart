// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agent_review_summary_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgentReviewSummaryResponse {
  double get confidence;
  String? get flagAssessment;
  bool? get fullContext;
  AgentReviewSummaryResponseModeratorAgreement? get moderatorAgreement;
  AgentReviewSummaryResponseModeratorVerdictAgreement? get moderatorVerdictAgreement;
  AgentReviewSummaryResponseOutcome? get outcome;
  String? get recommendedAction;
  NoraSkipDetailsResponse? get skipDetails;
  String? get skipReason;
  String get status;
  AgentReviewSummaryResponseVerdict? get verdict;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AgentReviewSummaryResponse &&
            (identical(other.confidence, confidence) || other.confidence == confidence) &&
            (identical(other.flagAssessment, flagAssessment) || other.flagAssessment == flagAssessment) &&
            (identical(other.fullContext, fullContext) || other.fullContext == fullContext) &&
            (identical(other.moderatorAgreement, moderatorAgreement) ||
                other.moderatorAgreement == moderatorAgreement) &&
            (identical(
                  other.moderatorVerdictAgreement,
                  moderatorVerdictAgreement,
                ) ||
                other.moderatorVerdictAgreement == moderatorVerdictAgreement) &&
            (identical(other.outcome, outcome) || other.outcome == outcome) &&
            (identical(other.recommendedAction, recommendedAction) || other.recommendedAction == recommendedAction) &&
            (identical(other.skipDetails, skipDetails) || other.skipDetails == skipDetails) &&
            (identical(other.skipReason, skipReason) || other.skipReason == skipReason) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.verdict, verdict) || other.verdict == verdict));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    confidence,
    flagAssessment,
    fullContext,
    moderatorAgreement,
    moderatorVerdictAgreement,
    outcome,
    recommendedAction,
    skipDetails,
    skipReason,
    status,
    verdict,
  );

  @override
  String toString() {
    return 'AgentReviewSummaryResponse(confidence: $confidence, flagAssessment: $flagAssessment, fullContext: $fullContext, moderatorAgreement: $moderatorAgreement, moderatorVerdictAgreement: $moderatorVerdictAgreement, outcome: $outcome, recommendedAction: $recommendedAction, skipDetails: $skipDetails, skipReason: $skipReason, status: $status, verdict: $verdict)';
  }
}
