import '../../features/demo/data/demo_workflow.dart';

class DemoStrings {
  const DemoStrings(this.language);

  final BloomDemoLanguage language;

  String get prototype => _value(
    english: 'Research prototype · synthetic data only',
    telugu: 'పరిశోధన నమూనా · కృత్రిమ డేటా మాత్రమే',
    hindi: 'अनुसंधान प्रोटोटाइप · केवल कृत्रिम डेटा',
  );

  String get welcomeTagline => _value(
    english: 'Better information. Safer care.',
    telugu: 'మెరుగైన సమాచారం. సురక్షితమైన సంరక్షణ.',
    hindi: 'बेहतर जानकारी। सुरक्षित देखभाल।',
  );

  String get welcomeDescription => _value(
    english:
        'Explore a maternal-care research prototype designed around clear '
        'information and human oversight.',
    telugu:
        'స్పష్టమైన సమాచారం మరియు మానవ పర్యవేక్షణతో రూపొందించిన మాతృ సంరక్షణ '
        'పరిశోధన నమూనాను చూడండి.',
    hindi:
        'स्पष्ट जानकारी और मानवीय निगरानी पर आधारित मातृ-देखभाल अनुसंधान '
        'प्रोटोटाइप देखें।',
  );

  String get chooseDemoView => _value(
    english: 'Choose a demo view',
    telugu: 'డెమో వీక్షణను ఎంచుకోండి',
    hindi: 'डेमो दृश्य चुनें',
  );

  String get chooseDemoViewDescription => _value(
    english:
        'Select a role to preview the concept. This does not sign you in or '
        'grant access.',
    telugu:
        'భావనను చూడటానికి ఒక పాత్రను ఎంచుకోండి. ఇది సైన్ ఇన్ చేయదు లేదా '
        'అనుమతులను ఇవ్వదు.',
    hindi: 'डेमो देखने के लिए भूमिका चुनें। इससे साइन इन या कोई अनुमति नहीं मिलती।',
  );

  String get expectingMother => _value(
    english: 'Expecting mother',
    telugu: 'గర్భిణీ తల్లి',
    hindi: 'गर्भवती महिला',
  );

  String get motherDemoDescription => _value(
    english: 'Pregnancy care journey preview',
    telugu: 'గర్భధారణ సంరక్షణ ప్రయాణం డెమో',
    hindi: 'गर्भावस्था देखभाल यात्रा का डेमो',
  );

  String get frontlineDemoDescription => _value(
    english: 'Record and follow-up concept',
    telugu: 'రికార్డు మరియు ఫాలో-అప్ నమూనా',
    hindi: 'रिकॉर्ड और फ़ॉलो-अप का नमूना',
  );

  String get clinicianDemoDescription => _value(
    english: 'Clinical review concept',
    telugu: 'వైద్య సమీక్ష నమూనా',
    hindi: 'चिकित्सकीय समीक्षा का नमूना',
  );

  String get continueToDemo => _value(
    english: 'Continue to demo',
    telugu: 'డెమోకు కొనసాగండి',
    hindi: 'डेमो जारी रखें',
  );

  String get noAuthenticationNotice => _value(
    english:
        'Demo only · Synthetic data · Role selection is not authentication',
    telugu: 'డెమో మాత్రమే · కృత్రిమ డేటా · పాత్ర ఎంపిక సైన్-ఇన్ కాదు',
    hindi: 'केवल डेमो · कृत्रिम डेटा · भूमिका चुनना साइन-इन नहीं है',
  );

  String get designPrinciples => _value(
    english:
        'Source-aware information · Language-conscious design · Human review',
    telugu: 'ఆధారాలతో సమాచారం · భాషా అనుకూల రూపకల్పన · మానవ సమీక్ష',
    hindi: 'स्रोत-आधारित जानकारी · भाषा-अनुकूल डिज़ाइन · मानवीय समीक्षा',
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
