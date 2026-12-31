import 'package:material_ui/material_ui.dart';

import '../models/guide_item.dart';

const List<GuideItem> streetPhotographyRules = [
  GuideItem(
    id: 'street-standing',
    section: GuideSection.street,
    category: 'Location',
    title: 'Know Where You Are Standing',
    summary: 'Public footpaths and plazas are open; malls, cafés, and gated areas are private property.',
    details:
        'Always verify whether you are standing on public ground or privately managed property. Inside malls, cafés, offices, residential societies, or hotel forecourts, the owner sets the photography rules and can ask you to stop or leave.',
    status: RuleStatus.caution,
    icon: Icons.place_outlined,
    dos: [
      'Shoot freely from public footpaths and open plazas where no ban exists.',
      'Ask security or management before photographing inside private venues.',
    ],
    donts: [
      'Assume an open-looking courtyard or mall atrium is public property.',
    ],
    tags: ['footpath', 'mall', 'private property', 'cafe', 'plaza'],
  ),
  GuideItem(
    id: 'street-candid-distance',
    section: GuideSection.street,
    category: 'Ethics',
    title: 'Keep It Candid, Not Intrusive',
    summary: 'Avoid thrusting lenses or flash into faces; tell stories through light and framing.',
    details:
        'Great street photography captures atmosphere, geometry, and authentic human moments without startling or cornering strangers. Stay visible, keep comfortable distance, and respect a clear "no" immediately.',
    status: RuleStatus.allowed,
    icon: Icons.camera_outlined,
    dos: [
      'Use comfortable framing that includes context and environment.',
      'Smile, nod, or lower your camera if someone looks uncomfortable.',
    ],
    donts: [
      'Fire bright direct flash inches from a stranger\'s face.',
      'Hide your lens furtively in sensitive spaces.',
    ],
    tags: ['candid', 'flash', 'distance', 'ethics', 'street'],
  ),
  GuideItem(
    id: 'street-dignity',
    section: GuideSection.street,
    category: 'Dignity',
    title: 'Protect Vulnerable Moments',
    summary: 'Avoid shooting accidents, grief, emergencies, or distress for likes or shock value.',
    details:
        'Think twice before lifting your camera during accidents, medical emergencies, funerals, or when photographing people experiencing homelessness. Dignity always matters more than getting a dramatic frame.',
    status: RuleStatus.restricted,
    icon: Icons.volunteer_activism_outlined,
    dos: [
      'Focus on everyday culture, architecture, shadows, and craftspeople with consent.',
      'Ask parents/guardians before close-ups of children.',
    ],
    donts: [
      'Exploit tragedy, poverty, or vulnerability for social media engagement.',
    ],
    tags: ['dignity', 'vulnerability', 'emergency', 'children', 'ethics'],
  ),
  GuideItem(
    id: 'street-confrontations',
    section: GuideSection.street,
    category: 'De-escalation',
    title: 'Handle Confrontations Calmly',
    summary: 'Stay polite, lower your gear, and explain briefly — safety beats winning an argument.',
    details:
        'Although private citizens and security guards cannot legally confiscate your camera or force deletion, staying calm prevents unnecessary escalation. Explain simply what you are doing, and consider deleting a candid photo if it genuinely upsets someone.',
    status: RuleStatus.caution,
    icon: Icons.handshake_outlined,
    dos: [
      'Lower your camera, smile, and speak in a calm voice.',
      'Offer to show the frame or share a portrait link when appropriate.',
      'Walk away safely if a situation grows tense.',
    ],
    donts: [
      'Quote laws aggressively or raise your voice in a crowd.',
    ],
    tags: ['confrontation', 'calm', 'guard', 'de-escalation'],
  ),
  GuideItem(
    id: 'street-security-zones',
    section: GuideSection.street,
    category: 'Safety',
    title: 'Avoid Checkpoints & Obstructions',
    summary: 'Skip police checkpoints, screening zones, and tripod setups that block busy roads.',
    details:
        'Even on city streets, sensitive locations such as security checkpoints, defence walls, courthouses, and "No Photography" areas remain off-limits. Keep tripods off crowded lanes unless you hold a permit.',
    status: RuleStatus.restricted,
    icon: Icons.report_problem_outlined,
    dos: [
      'Stick to handheld gear in busy street markets and intersections.',
      'Scan walls and gates for restriction signage before shooting.',
    ],
    donts: [
      'Block traffic, metro exits, or emergency corridors with a tripod.',
      'Aim telephoto lenses directly into security checkpoints.',
    ],
    tags: ['tripod', 'checkpoint', 'traffic', 'safety'],
  ),
  GuideItem(
    id: 'street-publishing',
    section: GuideSection.street,
    category: 'Publishing',
    title: 'Publish & Credit Responsibly',
    summary: 'Separate editorial storytelling from ads, and never add mocking captions.',
    details:
        'Personal, art, and editorial street work is treated differently from commercial advertising. Get a signed model release before using an identifiable stranger for brand promos or paid ads, and keep captions respectful and truthful.',
    status: RuleStatus.caution,
    icon: Icons.ios_share_outlined,
    dos: [
      'Offer to email or DM the photo when a subject poses warmly.',
      'Use thoughtful captions that respect the people and location.',
    ],
    donts: [
      'Use recognizable strangers in commercial ads without a model release.',
      'Add insulting or fabricated stories in social media captions.',
    ],
    tags: ['publish', 'caption', 'model release', 'editorial'],
  ),
];
