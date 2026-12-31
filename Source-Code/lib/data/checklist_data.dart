import '../models/guide_item.dart';

const List<ChecklistItem> preShootChecklist = [
  ChecklistItem(
    id: 'chk-signage',
    title: 'Check "No Photography" & restricted signage',
    subtitle: 'Confirm the site is not defence, court, security, or private without approval.',
    category: 'Location',
  ),
  ChecklistItem(
    id: 'chk-permits',
    title: 'Confirm permits for tripods, lights, or commercial shoots',
    subtitle: 'Required at ASI monuments, railways, metro stations, airports, and parks.',
    category: 'Permits',
  ),
  ChecklistItem(
    id: 'chk-drone',
    title: 'Verify Digital Sky airspace zone (if flying a drone)',
    subtitle: 'Ensure Green zone compliance or valid ATC/authority clearance.',
    category: 'Drones',
  ),
  ChecklistItem(
    id: 'chk-privacy',
    title: 'Respect expectation of privacy zones',
    subtitle: 'Avoid restrooms, clinics, changing rooms, homes, and private interiors.',
    category: 'Privacy',
  ),
  ChecklistItem(
    id: 'chk-minors',
    title: 'Obtain parent/guardian consent for close-ups of minors',
    subtitle: 'Never post identifiable photos of strangers\' children without permission.',
    category: 'Privacy',
  ),
  ChecklistItem(
    id: 'chk-releases',
    title: 'Prepare model / property releases for commercial work',
    subtitle: 'Essential before selling ads, brand promos, or commercial stock images.',
    category: 'Consent',
  ),
  ChecklistItem(
    id: 'chk-street-ethics',
    title: 'Stay candid, polite, and respectful in crowds',
    subtitle: 'Do not block walkways, blast direct flash, or shoot vulnerable distress.',
    category: 'Street',
  ),
  ChecklistItem(
    id: 'chk-metadata',
    title: 'Verify EXIF copyright metadata & backup plan',
    subtitle: 'Keep original RAW files as proof of authorship under Copyright Act, 1957.',
    category: 'Rights',
  ),
];
