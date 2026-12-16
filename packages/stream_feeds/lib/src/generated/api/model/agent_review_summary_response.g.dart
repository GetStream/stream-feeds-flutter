// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent_review_summary_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgentReviewSummaryResponse _$AgentReviewSummaryResponseFromJson(
  Map<String, dynamic> json,
) => AgentReviewSummaryResponse(
  confidence: (json['confidence'] as num).toDouble(),
  flagAssessment: json['flag_assessment'] as String?,
  fullContext: json['full_context'] as bool?,
  moderatorAgreement: json['moderator_agreement'] as AgentReviewSummaryResponseModeratorAgreement?,
  moderatorVerdictAgreement:
      json['moderator_verdict_agreement'] as AgentReviewSummaryResponseModeratorVerdictAgreement?,
  outcome: json['outcome'] as AgentReviewSummaryResponseOutcome?,
  recommendedAction: json['recommended_action'] as String?,
  skipDetails: json['skip_details'] == null
      ? null
      : NoraSkipDetailsResponse.fromJson(
          json['skip_details'] as Map<String, dynamic>,
        ),
  skipReason: json['skip_reason'] as String?,
  status: json['status'] as String,
  verdict: json['verdict'] as AgentReviewSummaryResponseVerdict?,
);

Map<String, dynamic> _$AgentReviewSummaryResponseToJson(
  AgentReviewSummaryResponse instance,
) => <String, dynamic>{
  'confidence': instance.confidence,
  'flag_assessment': instance.flagAssessment,
  'full_context': instance.fullContext,
  'moderator_agreement': instance.moderatorAgreement,
  'moderator_verdict_agreement': instance.moderatorVerdictAgreement,
  'outcome': instance.outcome,
  'recommended_action': instance.recommendedAction,
  'skip_details': instance.skipDetails?.toJson(),
  'skip_reason': instance.skipReason,
  'status': instance.status,
  'verdict': instance.verdict,
};
