import '../../features/demo/data/demo_workflow.dart';

class DemoStrings {
  const DemoStrings(this.language);

  final BloomDemoLanguage language;

  String get prototype => _value(
    english: 'Research prototype · synthetic data only',
    telugu: 'పరిశోధన నమూనా · కృత్రిమ డేటా మాత్రమే',
    hindi: 'अनुसंधान प्रोटोटाइप · केवल कृत्रिम डेटा',
  );

  String get mother => _value(english: 'Mother', telugu: 'తల్లి', hindi: 'माँ');

  String get frontlineWorker => _value(
    english: 'Frontline worker',
    telugu: 'ఫ్రంట్‌లైన్ ఆరోగ్య కార్యకర్త',
    hindi: 'फ्रंटलाइन स्वास्थ्यकर्मी',
  );

  String get clinician => _value(
    english: 'Clinical professional',
    telugu: 'వైద్య నిపుణుడు',
    hindi: 'चिकित्सा पेशेवर',
  );

  String get overview =>
      _value(english: 'Overview', telugu: 'అవలోకనం', hindi: 'अवलोकन');

  String get records =>
      _value(english: 'Records', telugu: 'రికార్డులు', hindi: 'रिकॉर्ड');

  String get assistant =>
      _value(english: 'Bloom AI', telugu: 'బ్లూమ్ AI', hindi: 'ब्लूम AI');

  String get wellness =>
      _value(english: 'Wellness', telugu: 'ఆరోగ్యం', hindi: 'स्वास्थ्य');

  String get reviewQueue => _value(
    english: 'Review queue',
    telugu: 'సమీక్ష జాబితా',
    hindi: 'समीक्षा सूची',
  );

  String get syntheticRecord => _value(
    english: 'Synthetic maternal record',
    telugu: 'కృత్రిమ మాతృ ఆరోగ్య రికార్డు',
    hindi: 'कृत्रिम मातृ स्वास्थ्य रिकॉर्ड',
  );

  String get humanReview => _value(
    english: 'Human review',
    telugu: 'మానవ సమీక్ష',
    hindi: 'मानव समीक्षा',
  );

  String get noEvidence => _value(
    english: 'No approved evidence is connected in this demo.',
    telugu: 'ఈ డెమోలో ఆమోదించిన ఆధారాలు అనుసంధానించబడలేదు.',
    hindi: 'इस डेमो में स्वीकृत साक्ष्य उपलब्ध नहीं हैं।',
  );

  String _value({
    required String english,
    required String telugu,
    required String hindi,
  }) {
    return switch (language) {
      BloomDemoLanguage.english => english,
      BloomDemoLanguage.telugu => telugu,
      BloomDemoLanguage.hindi => hindi,
    };
  }
}
