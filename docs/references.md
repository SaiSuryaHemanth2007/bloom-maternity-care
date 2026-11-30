# Reference register

**Checked:** 2026-12-01
**Purpose:** Record primary sources that can inform product research and architecture. This register does not itself approve clinical content, a product claim, a treatment, or legal compliance.

## How to use this register

- Use authoritative sources as inputs for review, not as instructions to generate unreviewed medical advice.
- A qualified local clinical reviewer must approve the exact patient-facing content, wording, applicability, translation, and escalation process.
- Record source version, license/permission, reviewer, region, language, review date, and next review date for every item ingested into a RAG knowledge base.
- Do not copy or embed full documents without checking copyright and reuse terms. Prefer short attributed references and links.
- Legal and regulatory references require review by qualified counsel for the launch jurisdiction and current effective dates.
- Competitor-gap statements in product discussions are hypotheses, not facts established by the sources below.

## Clinical and public-health sources

| ID | Publisher and reference | Relevance to Bloom | Use boundary |
|---|---|---|---|
| C1 | WHO, [Recommendations on antenatal care for a positive pregnancy experience](https://iris.who.int/items/9a90617b-f771-4d4d-a538-a51f87c51685) (2016) | Person-centred antenatal care and service-design background | Local clinicians choose applicable recommendations and content |
| C2 | WHO, [Guidelines on physical activity and sedentary behaviour](https://www.who.int/publications/i/item/9789240014886) (2020) | Background for reviewing pregnancy/postpartum movement education | Not an individualized exercise prescription; clinician review and patient-specific restrictions apply |
| C3 | WHO, [Recommendations on maternal and newborn care for a positive postnatal experience](https://www.who.int/publications/i/item/9789240044074) (2022) | Postpartum continuity and maternal/newborn care design | Use to inform content review, not automated clinical decisions |
| C4 | WHO, [Perinatal mental health](https://www.who.int/teams/mental-health-and-substance-use/promotion-prevention/perinatal-mental-health) | Rationale for integrating mental-health promotion and care during pregnancy and postpartum | Screening, crisis routing, and treatment pathways require local clinical ownership |
| C5 | India's National Health Mission, [Maternal Health guidelines index](https://nhm.gov.in/images/pdf/programmes/maternalhealth/guidelines/index1.php?lang=1&level=3&sublinkid=839&lid=377) | Source directory including national guidance such as gestational-diabetes and pregnancy hypothyroidism guidance | Check current version, scope, and local/state protocols with clinical owner |
| C6 | National Health Mission, [Pregnancy care standard treatment guidance](https://nhm.gov.in/images/pdf/guidelines/nrhm-guidelines/stg/pregnancy-care.pdf) | India-context reference for clinical review and care pathways | Not a direct app rulebook; do not turn thresholds or treatment text into software without approved protocol |

## India digital-health and privacy references

| ID | Publisher and reference | Relevance to Bloom | Use boundary |
|---|---|---|---|
| I1 | National Resource Centre for EHR Standards, [ABDM FHIR Implementation Guide, R4](https://nrces.in/ndhm/fhir/r4/index.html) | Interoperability profiles and data-exchange requirements for an India-context integration | Integration requires current conformance, ecosystem onboarding, consent and security review |
| I2 | Government of India / MeitY, [Digital Personal Data Protection Act, 2023](https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf) | Primary statutory text for privacy-law review | This link is not a legal interpretation; check commencement notifications, rules, and obligations with counsel |
| I3 | Government of India, [Emergency Response Support System (112)](https://www.112.gov.in/) | Official entry point for the India ERSS emergency number | Verify connectivity, local operating details, and wording before launch; the app cannot promise dispatch |
| I4 | Press Information Bureau, [Tele-MANAS helpline 14416](https://pib.gov.in/PressReleseDetailm.aspx?PRID=2321522&lang=1&reg=1) | Government source for mental-health support number and service description | Mental-health support is not emergency dispatch; reverify number, availability, languages, and service scope |

## Technical, security, and accessibility references

| ID | Publisher and reference | Relevance to Bloom |
|---|---|---|
| T1 | HL7, [FHIR R4 specification](https://hl7.org/fhir/R4/) | Base health-data interoperability standard; use the relevant implementation guide as well |
| T2 | OWASP, [Application Security Verification Standard](https://asvs.owasp.org/) | Web application security verification requirements |
| T3 | OWASP, [Mobile Application Security Verification Standard](https://mas.owasp.org/MASVS/) | Mobile application security requirements |
| T4 | W3C, [Web Content Accessibility Guidelines 2.2](https://www.w3.org/TR/WCAG22/) | Accessibility requirements and test criteria for web experiences |
| T5 | Flutter, [Flutter documentation](https://docs.flutter.dev/) | Official framework documentation for building multiplatform user experiences |
| T6 | Next.js, [Next.js documentation](https://nextjs.org/docs) | Official framework documentation for the separate responsive care-team portal |
| T7 | NestJS, [NestJS documentation](https://docs.nestjs.com/) | Official framework documentation for the modular API |

## Product and design assumptions (not source-backed claims)

- That users need offline-first access, non-advertising privacy, localized content, and pregnancy-loss-sensitive controls.
- That current competitors systematically lack the capabilities listed in the product brief.
- That any particular framework, database, or AI provider is best for the eventual deployment.

Validate these through interviews, usability tests, technical spikes, and a current competitor review. Do not use this reference page as marketing evidence that Bloom is clinically safer or more effective than another product.
