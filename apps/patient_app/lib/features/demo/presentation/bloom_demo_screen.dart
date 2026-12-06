import 'package:material_ui/material_ui.dart';

import '../../../core/localization/demo_strings.dart';
import '../../../core/responsive/bloom_responsive.dart';
import '../../../core/theme/bloom_colors.dart';
import '../../../core/theme/bloom_dimensions.dart';
import '../../../shared/widgets/bloom_button.dart';
import '../data/demo_workflow.dart';

class BloomDemoScreen extends StatefulWidget {
  const BloomDemoScreen({
    super.key,
    this.initialRole = BloomDemoRole.mother,
    this.onSignOut,
  });

  /// When launched from the prototype login, switch roles by signing out.
  final VoidCallback? onSignOut;

  final BloomDemoRole initialRole;

  @override
  State<BloomDemoScreen> createState() => _BloomDemoScreenState();
}

class _BloomDemoScreenState extends State<BloomDemoScreen> {
  late BloomDemoRole _role;
  BloomDemoLanguage _language = BloomDemoLanguage.english;
  int _selectedIndex = 0;
  late List<DemoClinicalFact> _facts;
  String _reviewStatus = 'Pending · synthetic demo';
  DemoAssistantReply? _assistantReply;
  final TextEditingController _questionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _role = widget.initialRole;
    _facts = demoMaternalRecord.facts;
  }

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  DemoStrings get _strings => DemoStrings(_language);

  List<_Destination> get _destinations {
    if (_role == BloomDemoRole.mother) {
      return [
        _Destination(_strings.overview, Icons.dashboard_outlined),
        _Destination(_strings.records, Icons.folder_open_outlined),
        _Destination(_strings.assistant, Icons.chat_bubble_outline),
        _Destination(_strings.wellness, Icons.favorite_border),
      ];
    }

    return [
      _Destination(_strings.reviewQueue, Icons.inbox_outlined),
      _Destination(_strings.records, Icons.folder_open_outlined),
      _Destination(_strings.humanReview, Icons.fact_check_outlined),
      _Destination('Activity', Icons.history_outlined),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isMobile = BloomResponsive.isMobile(width);
        final isDesktop = BloomResponsive.isDesktop(width);
        final destinations = _destinations;
        final selectedIndex = _selectedIndex
            .clamp(0, destinations.length - 1)
            .toInt();

        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                if (!isMobile)
                  _buildSideNavigation(
                    destinations,
                    selectedIndex,
                    extended: isDesktop,
                  ),
                Expanded(
                  child: Column(
                    children: [
                      _buildHeader(isMobile),
                      Expanded(child: _buildSelectedPage(selectedIndex, width)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: isMobile
              ? NavigationBar(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() => _selectedIndex = index);
                  },
                  destinations: [
                    for (final destination in destinations)
                      NavigationDestination(
                        icon: Icon(destination.icon),
                        label: destination.label,
                      ),
                  ],
                )
              : null,
        );
      },
    );
  }

  Widget _buildHeader(bool isMobile) {
    final brand = Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: BloomColors.softAqua,
            borderRadius: BorderRadius.circular(BloomDimensions.radiusMd),
          ),
          child: const Icon(
            Icons.local_florist_outlined,
            color: BloomColors.medicalTeal,
          ),
        ),
        const SizedBox(width: BloomDimensions.spacingMd),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bloom Maternity Care',
                style: Theme.of(context).textTheme.titleMedium,
                overflow: TextOverflow.ellipsis,
              ),
              if (!isMobile)
                Text(
                  'Better information. Safer care.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
            ],
          ),
        ),
      ],
    );
    final controls = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _buildLanguageSelector(),
        const SizedBox(width: BloomDimensions.spacingSm),
        if (widget.onSignOut == null)
          _buildRoleSelector()
        else
          IconButton(
            key: const ValueKey('demo-sign-out'),
            tooltip: 'Sign out',
            onPressed: widget.onSignOut,
            icon: const Icon(Icons.logout),
          ),
      ],
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile
            ? BloomDimensions.spacingLg
            : BloomDimensions.spacingXl,
        vertical: BloomDimensions.spacingMd,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? BloomColors.darkSurface
            : BloomColors.pureWhite,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                brand,
                const SizedBox(height: BloomDimensions.spacingSm),
                controls,
              ],
            )
          : Row(
              children: [
                Expanded(child: brand),
                controls,
              ],
            ),
    );
  }

  Widget _buildLanguageSelector() {
    return Semantics(
      label: 'Prototype interface language',
      child: DropdownButton<BloomDemoLanguage>(
        value: _language,
        underline: const SizedBox.shrink(),
        onChanged: (language) {
          if (language != null) {
            setState(() => _language = language);
          }
        },
        items: const [
          DropdownMenuItem(value: BloomDemoLanguage.english, child: Text('EN')),
          DropdownMenuItem(
            value: BloomDemoLanguage.telugu,
            child: Text('తెలుగు'),
          ),
          DropdownMenuItem(
            value: BloomDemoLanguage.hindi,
            child: Text('हिन्दी'),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleSelector() {
    return Semantics(
      label: 'Demo role selector; this is not authentication',
      child: DropdownButton<BloomDemoRole>(
        key: const ValueKey('demo-role-selector'),
        value: _role,
        isDense: true,
        underline: const SizedBox.shrink(),
        selectedItemBuilder: (context) => const [
          Align(alignment: Alignment.centerLeft, child: Text('Mother')),
          Align(alignment: Alignment.centerLeft, child: Text('Worker')),
          Align(alignment: Alignment.centerLeft, child: Text('Clinician')),
        ],
        onChanged: (role) {
          if (role != null) {
            setState(() {
              _role = role;
              _selectedIndex = 0;
            });
          }
        },
        items: [
          DropdownMenuItem(
            value: BloomDemoRole.mother,
            child: Text(_strings.mother),
          ),
          DropdownMenuItem(
            value: BloomDemoRole.frontlineWorker,
            child: Text(_strings.frontlineWorker),
          ),
          DropdownMenuItem(
            value: BloomDemoRole.clinician,
            child: Text(_strings.clinician),
          ),
        ],
      ),
    );
  }

  Widget _buildSideNavigation(
    List<_Destination> destinations,
    int selectedIndex, {
    required bool extended,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? BloomColors.darkSurface
            : BloomColors.pureWhite,
        border: Border(
          right: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),
      child: NavigationRail(
        extended: extended,
        minExtendedWidth: 224,
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        leading: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: BloomDimensions.spacingLg,
          ),
          child: extended
              ? Text(
                  _strings.prototype,
                  style: Theme.of(context).textTheme.labelSmall,
                )
              : const Icon(Icons.shield_outlined),
        ),
        destinations: [
          for (final destination in destinations)
            NavigationRailDestination(
              icon: Icon(destination.icon),
              label: Text(destination.label),
            ),
        ],
      ),
    );
  }

  Widget _buildSelectedPage(int selectedIndex, double width) {
    final page = _role == BloomDemoRole.mother
        ? switch (selectedIndex) {
            1 => _buildRecordPage(width),
            2 => _buildAssistantPage(),
            3 => _buildWellnessPage(),
            _ => _buildMotherOverview(width),
          }
        : switch (selectedIndex) {
            1 => _buildRecordPage(width),
            2 => _buildReviewPage(),
            3 => _buildActivityPage(),
            _ => _buildCareQueue(width),
          };

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 180),
      child: KeyedSubtree(key: ValueKey('$_role-$selectedIndex'), child: page),
    );
  }

  Widget _buildMotherOverview(double width) {
    return _pageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageTitle(
            'Good day, Ananya',
            'Human-centred healthcare. Intelligent technology.',
          ),
          _prototypeBanner(),
          _responsiveGrid(width, [
            _metricCard(
              'Pregnancy stage',
              demoMaternalRecord.gestationalAge,
              'Synthetic profile · clinician confirmation not connected',
              Icons.calendar_month_outlined,
            ),
            _metricCard(
              'Record status',
              _verifiedCount == _facts.length
                  ? 'Reviewed'
                  : 'Review in progress',
              '$_verifiedCount of ${_facts.length} fields verified in this demo',
              Icons.fact_check_outlined,
            ),
            _metricCard(
              'Care-team review',
              _reviewStatus.startsWith('Reviewed') ? 'Updated' : 'Pending',
              _reviewStatus,
              Icons.support_agent_outlined,
            ),
          ]),
          const SizedBox(height: BloomDimensions.spacingLg),
          _sectionCard(
            title: _strings.syntheticRecord,
            subtitle: demoMaternalRecord.recordId,
            child: Column(
              children: [
                for (final fact in _facts.where((fact) => !fact.isMissing))
                  _factSummaryRow(fact),
                const Divider(),
                _statusLine(
                  'Information not documented',
                  '${_facts.where((fact) => fact.isMissing).length} fields',
                  icon: Icons.info_outline,
                  color: BloomColors.information,
                ),
              ],
            ),
          ),
          const SizedBox(height: BloomDimensions.spacingLg),
          _sectionCard(
            title: 'Demo boundaries',
            subtitle: 'This prototype is not a clinical service.',
            child: const Text(
              'No real accounts, patient data, medical sources, or care-team '
              'connections are used. The role switch is for demonstration '
              'only and does not provide authentication or access control.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCareQueue(double width) {
    final missingCount = _facts.where((fact) => fact.isMissing).length;
    return _pageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageTitle(
            _role == BloomDemoRole.clinician
                ? 'Clinical review workspace'
                : 'Care coordination queue',
            'Synthetic cases only · no real patient information',
          ),
          _prototypeBanner(),
          _responsiveGrid(width, [
            _metricCard(
              'Pending record review',
              '1',
              'Synthetic record ${demoMaternalRecord.recordId}',
              Icons.pending_actions_outlined,
            ),
            _metricCard(
              'Missing information',
              '$missingCount fields',
              'Flagged for clarification; no values inferred',
              Icons.find_in_page_outlined,
            ),
            _metricCard(
              'Human review request',
              _reviewStatus.startsWith('Reviewed') ? 'Reviewed' : 'Pending',
              _reviewStatus,
              Icons.medical_services_outlined,
            ),
          ]),
          const SizedBox(height: BloomDimensions.spacingLg),
          _sectionCard(
            title: 'Assigned synthetic record',
            subtitle: 'BLOOM-SYN-001 · ${demoMaternalRecord.gestationalAge}',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _statusLine(
                  'Source-linked facts',
                  '${_facts.length - missingCount} documented',
                  icon: Icons.link_outlined,
                  color: BloomColors.medicalTeal,
                ),
                _statusLine(
                  'Missing information',
                  '$missingCount items',
                  icon: Icons.help_outline,
                  color: BloomColors.warning,
                ),
                const SizedBox(height: BloomDimensions.spacingMd),
                BloomButton(
                  label: 'Open record review',
                  icon: Icons.open_in_new,
                  onPressed: () => setState(() => _selectedIndex = 1),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecordPage(double width) {
    final isDesktop = BloomResponsive.isDesktop(width);
    final isMother = _role == BloomDemoRole.mother;

    final source = _sectionCard(
      title: 'Original synthetic source',
      subtitle: 'Plain-text fixture · page 1',
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(BloomDimensions.spacingLg),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(BloomDimensions.radiusMd),
        ),
        child: SelectableText(
          demoMaternalRecord.sourceLines
              .asMap()
              .entries
              .map((entry) => '${entry.key + 1}. ${entry.value}')
              .join('\n'),
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(fontFamily: 'monospace', height: 1.8),
        ),
      ),
    );

    final extracted = _sectionCard(
      title: 'Extracted information',
      subtitle: isMother
          ? 'Review status is shown for transparency.'
          : 'Simulated extraction · verify against the source before use.',
      child: Column(
        children: [
          for (final fact in _facts)
            _factReviewCard(fact, canReview: !isMother),
        ],
      ),
    );

    return _pageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageTitle(
            _strings.records,
            '${_strings.syntheticRecord} · ${demoMaternalRecord.recordId}',
          ),
          _prototypeBanner(),
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: source),
                const SizedBox(width: BloomDimensions.spacingLg),
                Expanded(child: extracted),
              ],
            )
          else ...[
            source,
            const SizedBox(height: BloomDimensions.spacingLg),
            extracted,
          ],
        ],
      ),
    );
  }

  Widget _factReviewCard(DemoClinicalFact fact, {required bool canReview}) {
    final statusColor = switch (fact.status) {
      DemoVerificationStatus.unverified => BloomColors.warning,
      DemoVerificationStatus.verified => BloomColors.success,
      DemoVerificationStatus.needsReview => BloomColors.urgent,
    };
    final statusLabel = switch (fact.status) {
      DemoVerificationStatus.unverified => 'Unverified',
      DemoVerificationStatus.verified => 'Verified in demo',
      DemoVerificationStatus.needsReview => 'Needs review',
    };

    return Container(
      padding: const EdgeInsets.symmetric(vertical: BloomDimensions.spacingMd),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fact.field,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: BloomDimensions.spacingXs),
                    Text(fact.value),
                    const SizedBox(height: BloomDimensions.spacingXs),
                    Text(
                      'Source · page 1, line ${fact.sourceLine}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              _statusChip(statusLabel, statusColor),
            ],
          ),
          if (fact.isMissing)
            Padding(
              padding: const EdgeInsets.only(top: BloomDimensions.spacingSm),
              child: _statusLine(
                'Missing information',
                'Do not infer a value',
                icon: Icons.warning_amber_outlined,
                color: BloomColors.warning,
              ),
            ),
          if (canReview) ...[
            const SizedBox(height: BloomDimensions.spacingSm),
            Wrap(
              spacing: BloomDimensions.spacingSm,
              runSpacing: BloomDimensions.spacingSm,
              children: [
                OutlinedButton.icon(
                  onPressed: () => _setFactStatus(
                    fact,
                    fact.isMissing
                        ? DemoVerificationStatus.needsReview
                        : DemoVerificationStatus.verified,
                  ),
                  icon: Icon(
                    fact.isMissing
                        ? Icons.flag_outlined
                        : Icons.check_circle_outline,
                  ),
                  label: Text(
                    fact.isMissing ? 'Request clarification' : 'Verify',
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      _setFactStatus(fact, DemoVerificationStatus.needsReview),
                  child: const Text('Mark uncertain'),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAssistantPage() {
    final provider = const MockBloomAiProvider();
    return _pageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageTitle(
            _strings.assistant,
            'Evidence-grounded companion · demonstration mode',
          ),
          _prototypeBanner(),
          _sectionCard(
            title: 'Ask a question',
            subtitle:
                'Navigation labels switch between English, Telugu, and '
                'Hindi; health content remains English in this milestone.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _questionController,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Your question',
                    hintText: 'Type a question for the demonstration',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: BloomDimensions.spacingMd),
                BloomButton(
                  label: 'Ask demo assistant',
                  icon: Icons.search,
                  onPressed: () {
                    final question = _questionController.text.trim();
                    if (question.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Enter a question to continue.'),
                        ),
                      );
                      return;
                    }
                    setState(() {
                      _assistantReply = provider.answer(question);
                    });
                  },
                ),
                const SizedBox(height: BloomDimensions.spacingMd),
                if (_assistantReply != null)
                  _assistantResponse(_assistantReply!),
                const SizedBox(height: BloomDimensions.spacingMd),
                const Text(
                  'This prototype has no approved medical knowledge base, '
                  'language model, or live care-team connection. It abstains '
                  'rather than inventing a medical answer.',
                ),
              ],
            ),
          ),
          const SizedBox(height: BloomDimensions.spacingLg),
          _sectionCard(
            title: 'Human review workflow preview',
            subtitle: 'Static synthetic scenario from the project brief.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'The sample concern is not detected or triaged by this '
                  'prototype. You can create a simulated review request below; '
                  'no clinical decision is made and no one is contacted.',
                ),
                const SizedBox(height: BloomDimensions.spacingMd),
                _statusLine(
                  _strings.humanReview,
                  _reviewStatus,
                  icon: Icons.support_agent_outlined,
                  color: BloomColors.information,
                ),
                const SizedBox(height: BloomDimensions.spacingMd),
                BloomButton(
                  label: 'Create simulated review request',
                  icon: Icons.outgoing_mail,
                  onPressed: () {
                    setState(() => _reviewStatus = 'Pending · simulated only');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _assistantResponse(DemoAssistantReply reply) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      key: const ValueKey('assistant-abstention'),
      width: double.infinity,
      padding: const EdgeInsets.all(BloomDimensions.spacingLg),
      decoration: BoxDecoration(
        color: isDark ? BloomColors.darkSurface : BloomColors.softAqua,
        borderRadius: BorderRadius.circular(BloomDimensions.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Demo route: ${reply.route}',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: isDark ? BloomColors.darkText : BloomColors.clinicalNavy,
            ),
          ),
          const SizedBox(height: BloomDimensions.spacingSm),
          Text(reply.answer),
          if (reply.citations.isEmpty) ...[
            const SizedBox(height: BloomDimensions.spacingSm),
            Text(
              _strings.noEvidence,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildWellnessPage() {
    return _pageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageTitle(
            _strings.wellness,
            'A future feature area · no personal health tracking is stored.',
          ),
          _prototypeBanner(),
          _sectionCard(
            title: 'Wellness tracking is not enabled',
            subtitle:
                'This first demo focuses on record provenance and review.',
            child: const Text(
              'Hydration, activity, and meal logging are planned separately. '
              'Any future goals or guidance must be configurable and reviewed; '
              'this prototype does not set a medical target.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewPage() {
    return _pageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageTitle(
            _strings.humanReview,
            'Professional decisions remain with qualified people.',
          ),
          _prototypeBanner(),
          _sectionCard(
            title: 'Synthetic review request',
            subtitle: demoMaternalRecord.recordId,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Demo-only concern: persistent headache during a supplied '
                  'heat scenario. No triage advice or treatment is generated.',
                ),
                const SizedBox(height: BloomDimensions.spacingMd),
                _statusLine(
                  'Review status',
                  _reviewStatus,
                  icon: Icons.pending_actions_outlined,
                  color: BloomColors.information,
                ),
                const SizedBox(height: BloomDimensions.spacingMd),
                BloomButton(
                  label: 'Mark reviewed in demo',
                  icon: Icons.check_circle_outline,
                  onPressed: () {
                    setState(() => _reviewStatus = 'Reviewed · simulated only');
                  },
                ),
                const SizedBox(height: BloomDimensions.spacingSm),
                const Text(
                  'This action records only local demo state; it is not a '
                  'clinical decision and is not sent to anyone.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityPage() {
    return _pageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageTitle('Demo activity', 'Local interactions only.'),
          _prototypeBanner(),
          _sectionCard(
            title: 'Record review history',
            subtitle: demoMaternalRecord.recordId,
            child: Column(
              children: [
                for (final fact in _facts)
                  _statusLine(
                    fact.field,
                    switch (fact.status) {
                      DemoVerificationStatus.unverified => 'Not reviewed',
                      DemoVerificationStatus.verified => 'Verified in demo',
                      DemoVerificationStatus.needsReview => 'Needs review',
                    },
                    icon: fact.status == DemoVerificationStatus.verified
                        ? Icons.check_circle_outline
                        : Icons.history,
                    color: fact.status == DemoVerificationStatus.verified
                        ? BloomColors.success
                        : BloomColors.warning,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pageScaffold({required Widget child}) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(BloomDimensions.spacingXl),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: BloomDimensions.maxContentWidth,
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _pageTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: BloomDimensions.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: BloomDimensions.spacingXs),
          Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }

  Widget _prototypeBanner() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: BloomDimensions.spacingLg),
      padding: const EdgeInsets.all(BloomDimensions.spacingMd),
      decoration: BoxDecoration(
        color: isDark
            ? BloomColors.darkSurface
            : BloomColors.informationSurface,
        borderRadius: BorderRadius.circular(BloomDimensions.radiusMd),
        border: Border.all(
          color: isDark ? BloomColors.darkBorder : BloomColors.borderGrey,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.science_outlined,
            color: isDark
                ? BloomColors.darkInformationForeground
                : BloomColors.information,
          ),
          const SizedBox(width: BloomDimensions.spacingSm),
          Expanded(
            child: Text(
              _strings.prototype,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: isDark ? BloomColors.darkText : BloomColors.clinicalNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _responsiveGrid(double width, List<Widget> children) {
    final columns = BloomResponsive.gridColumns(width);
    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = BloomDimensions.spacingMd;
        final itemWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final child in children)
              SizedBox(width: itemWidth, child: child),
          ],
        );
      },
    );
  }

  Widget _metricCard(String title, String value, String detail, IconData icon) {
    return _sectionCard(
      title: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: BloomColors.medicalTeal),
          const SizedBox(height: BloomDimensions.spacingMd),
          Text(value, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: BloomDimensions.spacingXs),
          Text(detail, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    String? subtitle,
    required Widget child,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(BloomDimensions.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            if (subtitle != null) ...[
              const SizedBox(height: BloomDimensions.spacingXs),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
            const SizedBox(height: BloomDimensions.spacingMd),
            child,
          ],
        ),
      ),
    );
  }

  Widget _factSummaryRow(DemoClinicalFact fact) {
    return _statusLine(
      fact.field,
      fact.value,
      icon: fact.status == DemoVerificationStatus.verified
          ? Icons.verified_outlined
          : Icons.description_outlined,
      color: fact.status == DemoVerificationStatus.verified
          ? BloomColors.success
          : BloomColors.secondarySlate,
    );
  }

  Widget _statusLine(
    String label,
    String value, {
    required IconData icon,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: BloomDimensions.spacingSm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: BloomDimensions.iconMd),
          const SizedBox(width: BloomDimensions.spacingSm),
          Expanded(child: Text(label)),
          const SizedBox(width: BloomDimensions.spacingSm),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusChip(String label, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final (foreground, surface) = switch (color) {
      BloomColors.success => (
        isDark
            ? BloomColors.darkSuccessForeground
            : BloomColors.successForeground,
        isDark ? BloomColors.darkSurface : BloomColors.successSurface,
      ),
      BloomColors.warning => (
        isDark
            ? BloomColors.darkWarningForeground
            : BloomColors.warningForeground,
        isDark ? BloomColors.darkSurface : BloomColors.warningSurface,
      ),
      BloomColors.urgent => (
        isDark
            ? BloomColors.darkUrgentForeground
            : BloomColors.urgentForeground,
        isDark ? BloomColors.darkSurface : BloomColors.urgentSurface,
      ),
      _ => (
        isDark
            ? BloomColors.darkInformationForeground
            : BloomColors.informationForeground,
        isDark ? BloomColors.darkSurface : BloomColors.informationSurface,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: BloomDimensions.spacingSm,
        vertical: BloomDimensions.spacingXs,
      ),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(BloomDimensions.radiusFull),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: foreground),
      ),
    );
  }

  int get _verifiedCount => _facts
      .where((fact) => fact.status == DemoVerificationStatus.verified)
      .length;

  void _setFactStatus(
    DemoClinicalFact selected,
    DemoVerificationStatus status,
  ) {
    setState(() {
      _facts = [
        for (final fact in _facts)
          if (fact.field == selected.field) fact.withStatus(status) else fact,
      ];
    });
  }
}

class _Destination {
  const _Destination(this.label, this.icon);

  final String label;
  final IconData icon;
}
