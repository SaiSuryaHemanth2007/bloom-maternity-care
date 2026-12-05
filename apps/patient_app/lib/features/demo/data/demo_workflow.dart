enum BloomDemoRole { mother, frontlineWorker, clinician }

enum BloomDemoLanguage { english, telugu, hindi }

enum DemoVerificationStatus { unverified, verified, needsReview }

class DemoClinicalFact {
  const DemoClinicalFact({
    required this.field,
    required this.value,
    required this.sourceLine,
    this.isMissing = false,
    this.status = DemoVerificationStatus.unverified,
  });

  final String field;
  final String value;
  final int sourceLine;
  final bool isMissing;
  final DemoVerificationStatus status;

  DemoClinicalFact withStatus(DemoVerificationStatus nextStatus) {
    return DemoClinicalFact(
      field: field,
      value: value,
      sourceLine: sourceLine,
      isMissing: isMissing,
      status: nextStatus,
    );
  }
}

class DemoMaternalRecord {
  const DemoMaternalRecord({
    required this.recordId,
    required this.gestationalAge,
    required this.facts,
    required this.sourceLines,
  });

  final String recordId;
  final String gestationalAge;
  final List<DemoClinicalFact> facts;
  final List<String> sourceLines;
}

const demoMaternalRecord = DemoMaternalRecord(
  recordId: 'BLOOM-SYN-001',
  gestationalAge: '28 weeks',
  sourceLines: [
    'Record ID: BLOOM-SYN-001',
    'Gestational age: 28 weeks',
    'Blood pressure: 118/76 mmHg',
    'Haemoglobin: 10.2 g/dL',
    'Blood group: not documented',
    'Follow-up date: not documented',
  ],
  facts: [
    DemoClinicalFact(
      field: 'Gestational age',
      value: '28 weeks',
      sourceLine: 2,
    ),
    DemoClinicalFact(
      field: 'Blood pressure',
      value: '118/76 mmHg',
      sourceLine: 3,
    ),
    DemoClinicalFact(field: 'Haemoglobin', value: '10.2 g/dL', sourceLine: 4),
    DemoClinicalFact(
      field: 'Blood group',
      value: 'Not documented',
      sourceLine: 5,
      isMissing: true,
    ),
    DemoClinicalFact(
      field: 'Follow-up date',
      value: 'Not documented',
      sourceLine: 6,
      isMissing: true,
    ),
  ],
);

class DemoAssistantReply {
  const DemoAssistantReply({
    required this.answer,
    required this.route,
    this.citations = const [],
  });

  final String answer;
  final String route;
  final List<String> citations;
}

abstract interface class BloomAiProvider {
  DemoAssistantReply answer(String question);
}

class MockBloomAiProvider implements BloomAiProvider {
  const MockBloomAiProvider();

  @override
  DemoAssistantReply answer(String question) {
    return const DemoAssistantReply(
      route: 'abstain',
      answer:
          'No approved evidence source is connected in this demo, so Bloom '
          'cannot answer this health question. This prototype does not assess '
          'symptoms or contact a care team.',
    );
  }
}
