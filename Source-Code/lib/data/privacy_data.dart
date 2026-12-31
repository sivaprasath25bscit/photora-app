import 'package:material_ui/material_ui.dart';

import '../models/guide_item.dart';

const List<GuideItem> publicPrivacyRules = [
  GuideItem(
    id: 'privacy-article-21',
    section: GuideSection.privacy,
    category: 'Fundamental Right',
    title: 'Privacy Exists Even in Public',
    summary: 'Article 21 protects the Right to Privacy — being outdoors does not cancel all privacy.',
    details:
        'In K.S. Puttaswamy v. Union of India (2017), the Supreme Court affirmed privacy as a fundamental right under Article 21. Public presence lowers expectation of privacy only in ordinary open settings; intrusive recording can still violate rights.',
    status: RuleStatus.caution,
    icon: Icons.privacy_tip_outlined,
    legalRef: 'Constitution of India — Article 21',
    dos: [
      'Keep framing respectful and focused on the overall scene.',
      'Honour clear verbal or visual requests not to be photographed.',
    ],
    donts: [
      'Zoom tightly onto strangers in awkward or private moments.',
    ],
    tags: ['article 21', 'puttaswamy', 'privacy', 'fundamental right'],
  ),
  GuideItem(
    id: 'privacy-zones',
    section: GuideSection.privacy,
    category: 'Expectation Zones',
    title: 'Open vs. Private Zones in Public Venues',
    summary: 'Streets and parks differ sharply from restrooms, clinics, and changing rooms.',
    details:
        'Open areas (streets, parks, markets, beaches) carry a lower expectation of privacy where incidental background presence is usually fine. Semi-private areas inside public places — restrooms, changing rooms, hospitals/clinics, nursing rooms, locker rooms, and screening cabins — have a high expectation of privacy where recording is strictly illegal.',
    status: RuleStatus.restricted,
    icon: Icons.no_photography_outlined,
    legalRef: 'Reasonable Expectation of Privacy principle',
    dos: [
      'Keep cameras inside bags when entering clinics, locker rooms, or restrooms.',
    ],
    donts: [
      'Film through windows into private homes or hotel rooms.',
      'Record inside changing rooms, hospitals, or nursing spaces.',
    ],
    tags: ['zones', 'restroom', 'hospital', 'changing room', 'window'],
  ),
  GuideItem(
    id: 'privacy-bns-it-act',
    section: GuideSection.privacy,
    category: 'Criminal Law',
    title: 'Voyeurism, Stalking & IT Act Offences',
    summary: 'Intrusive capture or sharing of private images attracts serious criminal penalties.',
    details:
        'Capturing images of someone in a private space/act without consent or persistently following/recording them can violate the Bharatiya Nyaya Sanhita (BNS), 2023 (e.g., Section 77 voyeurism, Section 78 stalking). Online misuse violates the IT Act, 2000 — Section 66E (privacy violation) and Sections 67/67A (obscene or explicit content).',
    status: RuleStatus.restricted,
    icon: Icons.policy_outlined,
    legalRef: 'BNS 2023 (Sec. 77, 78) & IT Act 2000 (Sec. 66E, 67, 67A)',
    dos: [
      'Be open and transparent whenever shooting in public spaces.',
      'Immediately stop photographing if someone feels followed or unsafe.',
    ],
    donts: [
      'Follow strangers down streets while secretly filming them.',
      'Share or forward private/non-consensual images online.',
    ],
    tags: ['bns', 'voyeurism', 'stalking', 'it act', '66e'],
  ),
  GuideItem(
    id: 'privacy-minors',
    section: GuideSection.privacy,
    category: 'Protection of Minors',
    title: 'Children & Vulnerable Persons',
    summary: 'Never photograph identifiable minors close-up without parent or guardian consent.',
    details:
        'Children enjoy heightened legal protection. Always ask a parent or legal guardian before taking recognizable portraits. Any exploitative or abusive imagery involving minors carries severe penalties under the POCSO Act, 2012 and IT Act Section 67B.',
    status: RuleStatus.restricted,
    icon: Icons.child_care_outlined,
    legalRef: 'POCSO Act, 2012 & IT Act Sec. 67B',
    dos: [
      'Ask parents/guardians first and explain where the image may appear.',
      'Shoot wide silhouettes or backs if minors are incidentally in a scene.',
    ],
    donts: [
      'Post close-up photos of strangers\' children or school uniforms online.',
    ],
    tags: ['children', 'minors', 'pocso', 'consent', 'guardian'],
  ),
  GuideItem(
    id: 'privacy-commercial-release',
    section: GuideSection.privacy,
    category: 'Usage & Consent',
    title: 'Editorial vs. Commercial Use',
    summary: 'Obtain a signed model release before using an identifiable face in ads or promos.',
    details:
        'Personal, artistic, or news/editorial documentation of public life differs from commercial advertising. Using an identifiable person to promote a brand, product, or paid stock listing without written consent risks personality/publicity rights claims.',
    status: RuleStatus.caution,
    icon: Icons.assignment_ind_outlined,
    legalRef: 'Personality rights & Model Release best practice',
    dos: [
      'Collect a signed model release for every commercial portrait.',
      'Blur faces and number plates when posting sensitive scenes.',
    ],
    donts: [
      'Sell candid stranger portraits for product ads without permission.',
    ],
    tags: ['commercial', 'editorial', 'model release', 'ads', 'stock'],
  ),
  GuideItem(
    id: 'privacy-defamation',
    section: GuideSection.privacy,
    category: 'Online Sharing',
    title: 'Defamation & Misleading Captions',
    summary: 'False, mocking, or defamatory captions can create liability even for legal photos.',
    details:
        'Taking a photo legally in public does not shield you if you publish it alongside false accusations, invasive remarks, or misleading context that harms someone\'s dignity or reputation.',
    status: RuleStatus.caution,
    icon: Icons.chat_bubble_outline,
    legalRef: 'Defamation & online harassment laws',
    dos: [
      'Keep captions factual, neutral, and respectful.',
      'Remove or delete candid shots politely when a subject expresses genuine distress.',
    ],
    donts: [
      'Mock strangers or speculate about their private lives in social posts.',
    ],
    tags: ['defamation', 'captions', 'social media', 'harassment'],
  ),
];
