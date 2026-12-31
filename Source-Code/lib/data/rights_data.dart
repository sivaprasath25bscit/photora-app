import 'package:material_ui/material_ui.dart';

import '../models/guide_item.dart';

const List<GuideItem> photographerLegalRights = [
  GuideItem(
    id: 'right-freedom-public',
    section: GuideSection.rights,
    category: 'Constitutional',
    title: 'Freedom to Photograph in Public',
    summary: 'Right to shoot in open public spaces unless restricted by law or privacy.',
    details:
        'Article 19(1)(a) protects freedom of speech and expression, which supports lawful photography in open public spaces. It remains subject to reasonable restrictions under Article 19(2) such as national security, public order, and decency.',
    status: RuleStatus.allowed,
    icon: Icons.public_outlined,
    legalRef: 'Constitution of India — Art. 19(1)(a) & 19(2)',
    dos: [
      'Confirm you are standing on public property.',
      'Stay polite and transparent about what you are photographing.',
    ],
    donts: [
      'Assume this overrides Official Secrets Act or privacy laws.',
    ],
    tags: ['freedom', 'public', 'constitution', 'expression'],
  ),
  GuideItem(
    id: 'right-auto-copyright',
    section: GuideSection.rights,
    category: 'Ownership',
    title: 'Automatic Copyright Ownership',
    summary: 'You own copyright the instant you press the shutter — no registration needed.',
    details:
        'Original photographs receive automatic protection under the Copyright Act, 1957 from the moment of creation. Exceptions apply if you created the image as an employee in the course of employment or signed a contract assigning rights.',
    status: RuleStatus.allowed,
    icon: Icons.verified_outlined,
    legalRef: 'Copyright Act, 1957',
    dos: [
      'Preserve untouched RAW/original files and shoot dates.',
      'Add your name in camera EXIF/IPTC copyright metadata.',
    ],
    donts: [
      'Give up full ownership unintentionally in casual email agreements.',
    ],
    tags: ['copyright', 'automatic', 'metadata', 'ownership'],
  ),
  GuideItem(
    id: 'right-moral-rights',
    section: GuideSection.rights,
    category: 'Ownership',
    title: 'Moral Rights (Credit & Integrity)',
    summary: 'Right to be credited and to object to distortion harming your reputation.',
    details:
        'Even after you license or assign copyright to a client or publication, Section 57 protects your right to attribution (paternity) and your right to stop mutilation, distortion, or modification that prejudices your honour or reputation.',
    status: RuleStatus.allowed,
    icon: Icons.badge_outlined,
    legalRef: 'Copyright Act, 1957 — Section 57',
    dos: [
      'Request clear photo credit clauses in editorial and brand licenses.',
      'Keep records of how and where you licensed your work.',
    ],
    donts: [
      'Ignore unauthorized heavy edits that misrepresent your work.',
    ],
    tags: ['moral rights', 'credit', 'attribution', 'integrity'],
  ),
  GuideItem(
    id: 'right-monetize',
    section: GuideSection.rights,
    category: 'Business',
    title: 'Control & Monetization Rights',
    summary: 'You decide how your photos are copied, published, printed, licensed, or sold.',
    details:
        'As copyright holder, you set terms for exclusive, non-exclusive, editorial, or commercial licenses, as well as duration, territory, and usage fees.',
    status: RuleStatus.allowed,
    icon: Icons.receipt_long_outlined,
    legalRef: 'Copyright Act, 1957 — Economic Rights',
    dos: [
      'Spell out print, social media, and ad usage separately on invoices.',
      'State license duration and territory clearly.',
    ],
    donts: [
      'Deliver high-res unwatermarked images without payment terms.',
    ],
    tags: ['license', 'commercial', 'editorial', 'monetize', 'pricing'],
  ),
  GuideItem(
    id: 'right-no-forced-delete',
    section: GuideSection.rights,
    category: 'Protection',
    title: 'Protection Against Forced Deletion',
    summary: 'Bystanders and security guards cannot seize your gear or force you to delete photos.',
    details:
        'Private citizens and private security personnel have no legal authority to snatch your camera, unlawfully detain you, or compel deletion. Police officers must also follow lawful grounds and proper procedure (such as an official seizure memo when evidence is involved).',
    status: RuleStatus.caution,
    icon: Icons.security_outlined,
    legalRef: 'Due process & lawful seizure principles',
    dos: [
      'Stay calm, keep your hands steady, and politely ask what rule applies.',
      'Ask for a written basis or official memo before any device handover.',
      'Step off private property promptly if asked to leave.',
    ],
    donts: [
      'Escalate physically or shout during confrontations.',
      'Resist a lawful written court or police order.',
    ],
    tags: ['seizure', 'delete', 'guard', 'police', 'camera'],
  ),
  GuideItem(
    id: 'right-freedom-panorama',
    section: GuideSection.rights,
    category: 'Public Art',
    title: 'Freedom of Panorama',
    summary: 'Photograph public buildings and permanent sculptures without infringing their copyright.',
    details:
        'Indian copyright law permits making and publishing photographs of works of architecture and sculptures permanently situated in a public place or premises to which the public has access.',
    status: RuleStatus.allowed,
    icon: Icons.location_city,
    legalRef: 'Copyright Act, 1957 — Section 52(1)(s)–(t)',
    dos: [
      'Shoot iconic skylines, monuments, and permanent public sculptures freely.',
    ],
    donts: [
      'Assume temporary indoor gallery exhibitions fall under freedom of panorama.',
    ],
    tags: ['panorama', 'architecture', 'sculpture', 'buildings'],
  ),
  GuideItem(
    id: 'right-theft-remedies',
    section: GuideSection.rights,
    category: 'Enforcement',
    title: 'Legal Remedies for Image Theft',
    summary: 'Take action via platform takedowns, legal notices, injunctions, or damages.',
    details:
        'If someone steals, reposts, or commercially exploits your photo without permission, you can submit a copyright takedown request, send a legal notice seeking removal or licensing fees, or pursue civil/statutory remedies under the Copyright Act.',
    status: RuleStatus.allowed,
    icon: Icons.balance_outlined,
    legalRef: 'Copyright Act, 1957 — Civil & Statutory Remedies',
    dos: [
      'Capture screenshots and URLs of the infringement immediately.',
      'Pair proof with your original RAW file and publication timestamp.',
    ],
    donts: [
      'Wait months without documenting evidence.',
    ],
    tags: ['theft', 'repost', 'dmca', 'takedown', 'legal notice'],
  ),
  GuideItem(
    id: 'right-contracts-releases',
    section: GuideSection.rights,
    category: 'Business',
    title: 'Written Contracts & Releases',
    summary: 'Protect your projects with model releases, property releases, and clear terms.',
    details:
        'Every photographer can establish written agreements before shooting — covering payment schedules, cancellations, licensing limits, model consent, and property permissions — to avoid disputes later.',
    status: RuleStatus.allowed,
    icon: Icons.description_outlined,
    legalRef: 'Indian Contract Act, 1872',
    dos: [
      'Use signed model releases for commercial portraits.',
      'Keep digital copies of signed venue permissions during shoots.',
    ],
    donts: [
      'Rely solely on verbal promises for paid commercial gigs.',
    ],
    tags: ['contract', 'release', 'model release', 'property release'],
  ),
];
