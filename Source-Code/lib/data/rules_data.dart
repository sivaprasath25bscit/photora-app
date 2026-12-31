import 'package:material_ui/material_ui.dart';

import '../models/guide_item.dart';

const List<GuideItem> indianPhotographyRules = [
  GuideItem(
    id: 'rule-public-places',
    section: GuideSection.rules,
    category: 'Public Spaces',
    title: 'Open Public Places',
    summary: 'Casual photography in open streets, parks, beaches, and markets is generally permitted.',
    details:
        'You may photograph scenes, architecture, and daily life in publicly accessible spaces as long as you do not trespass, obstruct pedestrians or traffic, harass bystanders, or violate privacy and decency laws.',
    status: RuleStatus.allowed,
    icon: Icons.location_city_outlined,
    legalRef: 'Constitution of India — Art. 19(1)(a)',
    dos: [
      'Keep walkways and traffic lanes clear.',
      'Respect posted local municipal or event signs.',
      'Carry ID when shooting with larger gear.',
    ],
    donts: [
      'Block entrances, checkpoints, or emergency vehicles.',
      'Step onto private property without permission.',
    ],
    tags: ['street', 'park', 'beach', 'market', 'public'],
  ),
  GuideItem(
    id: 'rule-defence-sites',
    section: GuideSection.rules,
    category: 'Restricted',
    title: 'Military, Defence & Sensitive Sites',
    summary: 'Strictly prohibited under national security laws — never shoot bases, borders, or nuclear sites.',
    details:
        'Photographing, sketching, or filming military bases, cantonments, border installations, naval dockyards, atomic energy plants, and defence research facilities can lead to severe criminal prosecution.',
    status: RuleStatus.restricted,
    icon: Icons.shield_outlined,
    legalRef: 'Official Secrets Act, 1923',
    dos: [
      'Watch closely for "No Photography" or prohibited-zone boards.',
      'Put cameras away near border checkpoints and military convoys.',
    ],
    donts: [
      'Take photos or drone footage near defence establishments.',
      'Ignore security personnel warnings in sensitive zones.',
    ],
    tags: ['military', 'army', 'border', 'nuclear', 'official secrets'],
  ),
  GuideItem(
    id: 'rule-courts-govt',
    section: GuideSection.rules,
    category: 'Restricted',
    title: 'Courts, Police Stations & Prisons',
    summary: 'Photography inside judicial, policing, and correctional premises requires official permission.',
    details:
        'Courts, police stations, prisons, and sensitive government offices generally restrict photography to preserve security, ongoing investigations, and witness privacy.',
    status: RuleStatus.restricted,
    icon: Icons.gavel_outlined,
    legalRef: 'Court rules & administrative orders',
    dos: [
      'Request written permission from the registrar or PRO before shooting.',
      'Confirm whether exterior facade shots are allowed locally.',
    ],
    donts: [
      'Record inside courtrooms or lockups without authorization.',
      'Film ongoing police security procedures in restricted zones.',
    ],
    tags: ['court', 'police', 'prison', 'government'],
  ),
  GuideItem(
    id: 'rule-transit',
    section: GuideSection.rules,
    category: 'Transit',
    title: 'Airports, Railways & Metro',
    summary: 'Security zones are strictly off-limits; tripods and commercial shoots require written permits.',
    details:
        'Casual handheld photos may be allowed in some open concourses, but immigration, customs, security screening, and operational tracks are restricted. Indian Railways, AAI, and metro authorities mandate prior approval for professional or commercial shoots.',
    status: RuleStatus.caution,
    icon: Icons.train_outlined,
    legalRef: 'AAI, Indian Railways & Metro policies',
    dos: [
      'Check station signage before lifting your camera.',
      'Apply in advance for commercial, tripod, or film permits.',
    ],
    donts: [
      'Photograph X-ray scanners, boarding security, or control rooms.',
      'Use flash near moving trains or drivers.',
    ],
    tags: ['airport', 'railway', 'train', 'metro', 'station'],
  ),
  GuideItem(
    id: 'rule-asi-monuments',
    section: GuideSection.rules,
    category: 'Heritage',
    title: 'ASI Monuments & Heritage Sites',
    summary: 'Personal handheld still photography is generally allowed; tripods & commercial shoots need permits.',
    details:
        'Most Archaeological Survey of India (ASI) monuments permit handheld still photography for personal use. Fragile interiors — such as certain cave paintings or inside the main mausoleum of the Taj Mahal — restrict cameras. Tripods, extra lights, and commercial shoots require prior ASI permission and fees.',
    status: RuleStatus.caution,
    icon: Icons.account_balance_outlined,
    legalRef: 'ASI Monument Photography Rules',
    dos: [
      'Keep shoots handheld for personal visits.',
      'Book official ASI filming/tripod permits for professional shoots.',
    ],
    donts: [
      'Use flash inside historic caves or painted interiors.',
      'Set up light stands or drones over monuments without clearance.',
    ],
    tags: ['asi', 'monument', 'taj mahal', 'heritage', 'tripod'],
  ),
  GuideItem(
    id: 'rule-drones',
    section: GuideSection.rules,
    category: 'Drones',
    title: 'Drones & Aerial Photography',
    summary: 'Follow DGCA airspace zones (Green, Yellow, Red) via the Digital Sky platform.',
    details:
        'Aerial photography in India is governed by the Drone Rules, 2021. Green zones allow flights generally up to 400 ft (120 m) subject to regulations; Yellow zones require ATC/authority clearance; Red zones are strictly no-fly without Central Government approval. Registration (UIN), insurance, and pilot certification depend on drone weight and use.',
    status: RuleStatus.caution,
    icon: Icons.flight_outlined,
    legalRef: 'Drone Rules, 2021 (DGCA / Digital Sky)',
    dos: [
      'Check the Digital Sky airspace map before every flight.',
      'Register eligible drones and carry your pilot certificate.',
      'Maintain visual line of sight and respect crowd safety.',
    ],
    donts: [
      'Fly in Red zones, near airports, or over defence installations.',
      'Operate without checking temporary flight restrictions.',
    ],
    tags: ['drone', 'aerial', 'dgca', 'digital sky', 'uav'],
  ),
  GuideItem(
    id: 'rule-wildlife',
    section: GuideSection.rules,
    category: 'Nature',
    title: 'Wildlife & Protected Areas',
    summary: 'Permits required in national parks; no flash, baiting, drones, or disturbing animals.',
    details:
        'National parks and wildlife sanctuaries regulate photography to protect habitats and animals. Visitors must hold valid entry permits, and some reserves charge extra camera or telephoto lens fees.',
    status: RuleStatus.caution,
    icon: Icons.forest_outlined,
    legalRef: 'Wildlife (Protection) Act, 1972',
    dos: [
      'Secure park entry permits and pay applicable camera fees.',
      'Stay inside designated vehicles and trails.',
    ],
    donts: [
      'Use flash, play animal calls, or bait wildlife for shots.',
      'Fly drones or approach nesting areas.',
    ],
    tags: ['wildlife', 'safari', 'forest', 'sanctuary', 'nature'],
  ),
  GuideItem(
    id: 'rule-religious-private',
    section: GuideSection.rules,
    category: 'Private Venues',
    title: 'Religious Places & Private Property',
    summary: 'Temples, malls, museums, and hotels set their own rules — always ask before shooting.',
    details:
        'Religious trusts and private property owners have the authority to ban cameras or phones inside premises, especially inner sanctums and ticketed exhibits. Always follow posted signage and staff instructions.',
    status: RuleStatus.caution,
    icon: Icons.temple_hindu_outlined,
    legalRef: 'Private property & venue trust rules',
    dos: [
      'Ask venue staff or priests before taking photos of rituals.',
      'Check whether photography is allowed inside main sanctums.',
    ],
    donts: [
      'Sneak photos where cameras or phones are banned.',
      'Argue when asked to stop shooting on private property.',
    ],
    tags: ['temple', 'mosque', 'church', 'mall', 'museum', 'hotel'],
  ),
  GuideItem(
    id: 'rule-copyright-overview',
    section: GuideSection.rules,
    category: 'Copyright',
    title: 'Copyright Duration & Ownership',
    summary: 'Photographers generally own copyright automatically for 60 years after publication.',
    details:
        'Under Indian law, copyright vests automatically in the photographer when an original photo is created, unless shot in the course of employment or under a contract assigning ownership elsewhere. Protection runs for 60 years from the calendar year following publication.',
    status: RuleStatus.allowed,
    icon: Icons.copyright_outlined,
    legalRef: 'Copyright Act, 1957',
    dos: [
      'Keep original RAW files as proof of authorship.',
      'Clarify copyright ownership in client agreements.',
    ],
    donts: [
      'Assume you can repost or print someone else\'s photo without license.',
      'Ignore work-for-hire clauses in contracts.',
    ],
    tags: ['copyright', 'ownership', 'raw', '60 years'],
  ),
];
