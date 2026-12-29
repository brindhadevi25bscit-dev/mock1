import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';

class ReferenceData {
  ReferenceData._();

  static const List<String> regions = [
    'All India (National)',
    'Tamil Nadu',
    'Maharashtra',
    'Delhi NCR',
    'Kerala',
    'West Bengal',
    'Odisha',
    'Gujarat',
    'Assam',
    'Karnataka',
    'Andhra Pradesh',
  ];

  static const List<Map<String, dynamic>> goldenRules = [
    {
      'title': 'Flood',
      'rule': 'Turn Around, Don\'t Drown',
      'detail': '6 inches of moving water can knock you down.',
      'color': AppColors.flood,
      'icon': Icons.water_rounded,
    },
    {
      'title': 'Earthquake',
      'rule': 'Drop, Cover & Hold On',
      'detail': 'Stay away from glass; never use lifts.',
      'color': AppColors.earthquake,
      'icon': Icons.public_rounded,
    },
    {
      'title': 'Cyclone',
      'rule': 'Beware the Calm Eye',
      'detail': 'Evacuate early & wait for official all-clear.',
      'color': AppColors.cyclone,
      'icon': Icons.cyclone_rounded,
    },
    {
      'title': 'Fire',
      'rule': 'Stay Low • Stop, Drop & Roll',
      'detail': 'Crawl under smoke; take stairs only.',
      'color': AppColors.fire,
      'icon': Icons.local_fire_department_rounded,
    },
    {
      'title': 'Landslide',
      'rule': 'Move Sideways Fast',
      'detail': 'Leave at first rumble or wall crack.',
      'color': AppColors.landslide,
      'icon': Icons.terrain_rounded,
    },
    {
      'title': 'SOS',
      'rule': 'Dial 112 (All-in-One)',
      'detail': 'Police, Fire, Ambulance & Disaster Help.',
      'color': AppColors.emergency,
      'icon': Icons.sos_rounded,
    },
  ];

  static const List<ChecklistCategory> checklists = [
    ChecklistCategory(
      id: 'gobag',
      title: '72-Hour Go-Bag Kit',
      subtitle: 'Grab-and-go survival backpack for 3 days',
      icon: Icons.backpack_rounded,
      color: AppColors.primary,
      defaultItems: [
        ChecklistItem(
          id: 'gb_1',
          categoryId: 'gobag',
          title: 'Drinking water (4 L per person per day)',
          note: 'Sealed bottles or food-grade cans',
        ),
        ChecklistItem(
          id: 'gb_2',
          categoryId: 'gobag',
          title: 'Dry ready-to-eat food (biscuits, chana, energy bars)',
          note: 'Check expiry every 6 months',
        ),
        ChecklistItem(
          id: 'gb_3',
          categoryId: 'gobag',
          title: 'LED torch / headlamp with spare batteries',
        ),
        ChecklistItem(
          id: 'gb_4',
          categoryId: 'gobag',
          title: 'Charged power bank & charging cables',
        ),
        ChecklistItem(
          id: 'gb_5',
          categoryId: 'gobag',
          title: 'Emergency whistle (to signal rescuers)',
        ),
        ChecklistItem(
          id: 'gb_6',
          categoryId: 'gobag',
          title: 'Battery-powered or hand-crank radio',
        ),
        ChecklistItem(
          id: 'gb_7',
          categoryId: 'gobag',
          title: 'Small-denomination cash',
          note: 'ATMs and UPI may fail offline',
        ),
        ChecklistItem(
          id: 'gb_8',
          categoryId: 'gobag',
          title: 'Spare clothes, poncho & sturdy closed shoes',
        ),
        ChecklistItem(
          id: 'gb_9',
          categoryId: 'gobag',
          title: 'Sanitizer, masks, wet wipes & sanitary supplies',
        ),
      ],
    ),
    ChecklistCategory(
      id: 'firstaid',
      title: 'First Aid & Medical Kit',
      subtitle: 'Essential care supplies & personal prescriptions',
      icon: Icons.medical_services_rounded,
      color: AppColors.fire,
      defaultItems: [
        ChecklistItem(
          id: 'fa_1',
          categoryId: 'firstaid',
          title: 'Adhesive bandages, sterile gauze & medical tape',
        ),
        ChecklistItem(
          id: 'fa_2',
          categoryId: 'firstaid',
          title: 'Antiseptic solution / wipes & cotton roll',
        ),
        ChecklistItem(
          id: 'fa_3',
          categoryId: 'firstaid',
          title: 'ORS sachets (oral rehydration salts)',
        ),
        ChecklistItem(
          id: 'fa_4',
          categoryId: 'firstaid',
          title: 'Basic medicines: paracetamol & antacids',
          note: 'Label dosage clearly',
        ),
        ChecklistItem(
          id: 'fa_5',
          categoryId: 'firstaid',
          title: 'Personal prescription medicines (7–30 day stock)',
          note: 'Include inhalers, BP, diabetes meds',
        ),
        ChecklistItem(
          id: 'fa_6',
          categoryId: 'firstaid',
          title: 'Scissors, tweezers, thermometer & disposable gloves',
        ),
        ChecklistItem(
          id: 'fa_7',
          categoryId: 'firstaid',
          title: 'Water purification tablets',
        ),
      ],
    ),
    ChecklistCategory(
      id: 'documents',
      title: 'Important Documents Pouch',
      subtitle: 'Waterproof folder copies & digital backup',
      icon: Icons.folder_shared_rounded,
      color: AppColors.flood,
      defaultItems: [
        ChecklistItem(
          id: 'doc_1',
          categoryId: 'documents',
          title: 'Aadhaar / Voter ID / Passport photocopies',
        ),
        ChecklistItem(
          id: 'doc_2',
          categoryId: 'documents',
          title: 'PAN card & bank account passbook details',
        ),
        ChecklistItem(
          id: 'doc_3',
          categoryId: 'documents',
          title: 'Health, life & property insurance policies',
        ),
        ChecklistItem(
          id: 'doc_4',
          categoryId: 'documents',
          title: 'Medical prescriptions & blood group cards',
        ),
        ChecklistItem(
          id: 'doc_5',
          categoryId: 'documents',
          title: 'Printed emergency contact card (family + helplines)',
        ),
        ChecklistItem(
          id: 'doc_6',
          categoryId: 'documents',
          title: 'Encrypted cloud backup of all critical documents',
        ),
      ],
    ),
    ChecklistCategory(
      id: 'home',
      title: 'Home Preparedness Check',
      subtitle: 'Prevent avoidable injuries before a disaster hits',
      icon: Icons.home_repair_service_rounded,
      color: AppColors.earthquake,
      defaultItems: [
        ChecklistItem(
          id: 'hm_1',
          categoryId: 'home',
          title: 'Know location of main electric breaker & gas valve',
        ),
        ChecklistItem(
          id: 'hm_2',
          categoryId: 'home',
          title: 'Anchor tall bookshelves, wardrobes & TV units',
        ),
        ChecklistItem(
          id: 'hm_3',
          categoryId: 'home',
          title: 'Keep stairwells and exit doors free of clutter',
        ),
        ChecklistItem(
          id: 'hm_4',
          categoryId: 'home',
          title: 'Check wiring for frayed cords or overloaded strips',
        ),
        ChecklistItem(
          id: 'hm_5',
          categoryId: 'home',
          title: 'Clear rooftop & yard drains before monsoon',
        ),
        ChecklistItem(
          id: 'hm_6',
          categoryId: 'home',
          title: 'Place sturdy footwear & torch near bedside',
        ),
      ],
    ),
    ChecklistCategory(
      id: 'evacuation',
      title: 'Evacuation & Family Plan',
      subtitle: 'Quick steps to move calmly to a shelter',
      icon: Icons.directions_run_rounded,
      color: AppColors.warning,
      defaultItems: [
        ChecklistItem(
          id: 'ev_1',
          categoryId: 'evacuation',
          title: 'Confirm nearest official shelter & 2 safe routes',
        ),
        ChecklistItem(
          id: 'ev_2',
          categoryId: 'evacuation',
          title: 'Assign an out-of-town relative as check-in contact',
        ),
        ChecklistItem(
          id: 'ev_3',
          categoryId: 'evacuation',
          title: 'Turn off mains electricity, gas & lock doors before leaving',
        ),
        ChecklistItem(
          id: 'ev_4',
          categoryId: 'evacuation',
          title: 'Untie pets/livestock or move them to safe enclosures',
        ),
        ChecklistItem(
          id: 'ev_5',
          categoryId: 'evacuation',
          title: 'Assist children, elders & disabled neighbours',
        ),
        ChecklistItem(
          id: 'ev_6',
          categoryId: 'evacuation',
          title: 'Register family at the shelter entry desk on arrival',
        ),
      ],
    ),
  ];

  static const List<EmergencyContact> emergencyContacts = [
    // Primary National Verified Contacts (All India)
    EmergencyContact(
      name: 'National Emergency Response (ERSS)',
      number: '112',
      role: 'Single unified helpline for Police, Fire, Medical & Disaster Rescue.',
      availability: '24×7 Toll-Free',
      region: 'All India (National)',
      category: 'Core Emergency',
      isPrimary: true,
      icon: Icons.sos_rounded,
      color: AppColors.emergency,
    ),
    EmergencyContact(
      name: 'NDMA Disaster Helpline',
      number: '1078',
      role: 'National Disaster Management Authority helpline for calamities & alerts.',
      availability: '24×7 Toll-Free',
      region: 'All India (National)',
      category: 'Disaster Management',
      isPrimary: true,
      icon: Icons.shield_rounded,
      color: AppColors.primary,
    ),
    EmergencyContact(
      name: 'State Disaster Control Room',
      number: '1070',
      role: 'Relief Commissioner & State Emergency Operations Centre (SEOC).',
      availability: '24×7 Toll-Free',
      region: 'All India (National)',
      category: 'Disaster Management',
      icon: Icons.account_balance_rounded,
      color: AppColors.primary,
    ),
    EmergencyContact(
      name: 'District Disaster Control (DDMA)',
      number: '1077',
      role: 'District Emergency Operations Centre for local flood/landslide reports.',
      availability: '24×7 Toll-Free',
      region: 'All India (National)',
      category: 'Disaster Management',
      icon: Icons.location_city_rounded,
      color: AppColors.cyclone,
    ),
    EmergencyContact(
      name: 'Fire & Rescue Services',
      number: '101',
      role: 'Direct helpline for fire outbreaks, gas fires, and rescue operations.',
      availability: '24×7 Toll-Free',
      region: 'All India (National)',
      category: 'Core Emergency',
      icon: Icons.local_fire_department_rounded,
      color: AppColors.fire,
    ),
    EmergencyContact(
      name: 'Ambulance & Emergency Medical',
      number: '108',
      role: 'Emergency medical response, ambulance dispatch & trauma care.',
      availability: '24×7 Toll-Free',
      region: 'All India (National)',
      category: 'Core Emergency',
      icon: Icons.local_hospital_rounded,
      color: AppColors.success,
    ),
    EmergencyContact(
      name: 'Police Control Room',
      number: '100',
      role: 'Law enforcement, immediate danger, and public safety assistance.',
      availability: '24×7 Toll-Free',
      region: 'All India (National)',
      category: 'Core Emergency',
      icon: Icons.local_police_rounded,
      color: AppColors.flood,
    ),
    EmergencyContact(
      name: 'NDRF Control Room (HQ)',
      number: '011-24363260',
      role: 'National Disaster Response Force Headquarters control room (New Delhi).',
      availability: '24×7 Landline',
      region: 'All India (National)',
      category: 'Disaster Management',
      icon: Icons.support_agent_rounded,
      color: AppColors.primaryDark,
    ),
    EmergencyContact(
      name: 'NDRF Control Room (Mobile)',
      number: '+91-9711077372',
      role: 'Direct NDRF HQ mobile contact for urgent disaster coordination.',
      availability: '24×7 Mobile',
      region: 'All India (National)',
      category: 'Disaster Management',
      icon: Icons.phone_android_rounded,
      color: AppColors.primaryDark,
    ),
    EmergencyContact(
      name: 'NDMA Control Room (Landline)',
      number: '011-26701728',
      role: 'Direct National Disaster Management Authority control room line.',
      availability: '24×7 Landline',
      region: 'All India (National)',
      category: 'Disaster Management',
      icon: Icons.call_rounded,
      color: AppColors.primary,
    ),
    EmergencyContact(
      name: 'Childline India',
      number: '1098',
      role: 'Dedicated helpline for children in distress, lost, or needing protection.',
      availability: '24×7 Toll-Free',
      region: 'All India (National)',
      category: 'Support Services',
      icon: Icons.child_care_rounded,
      color: AppColors.warning,
    ),
    EmergencyContact(
      name: 'Women Helpline',
      number: '181',
      role: 'Safety, rescue, and emergency support helpline for women in distress.',
      availability: '24×7 Toll-Free',
      region: 'All India (National)',
      category: 'Support Services',
      icon: Icons.favorite_rounded,
      color: AppColors.cyclone,
    ),
    EmergencyContact(
      name: 'National Highway Helpline',
      number: '1033',
      role: 'Road accidents, blocked highways, and landslide clearance requests.',
      availability: '24×7 Toll-Free',
      region: 'All India (National)',
      category: 'Transport & Safety',
      icon: Icons.add_road_rounded,
      color: AppColors.earthquake,
    ),
    EmergencyContact(
      name: 'Indian Railways Helpline',
      number: '139',
      role: 'Rail accident alerts, security, and emergency travel assistance.',
      availability: '24×7',
      region: 'All India (National)',
      category: 'Transport & Safety',
      icon: Icons.train_rounded,
      color: AppColors.flood,
    ),
  ];

  static const Map<String, Map<String, String>> regionDisasterNotes = {
    'All India (National)': {
      'agency': 'NDMA & NDRF (Ministry of Home Affairs)',
      'portal': 'sachet.ndma.gov.in',
      'note':
          'Dial 112 for integrated emergency help anywhere in India, 1070 for State Control Rooms, and 1077 for District Disaster Control Rooms.',
    },
    'Tamil Nadu': {
      'agency': 'TNSDMA — Tamil Nadu State Disaster Management Authority',
      'portal': 'tnsdma.tn.gov.in',
      'note':
          'Coastal cyclones and Northeast Monsoon floods are primary risks. Use 1070 (State) & 1077 (District) alongside 112.',
    },
    'Maharashtra': {
      'agency': 'SDMA Maharashtra — Relief & Rehabilitation',
      'portal': 'dm.maharashtra.gov.in',
      'note':
          'Watch for urban monsoon flooding, coastal cyclones, and Western Ghats landslides. Dial 1070 / 1077 or 112.',
    },
    'Delhi NCR': {
      'agency': 'DDMA — Delhi Disaster Management Authority',
      'portal': 'ddma.delhi.gov.in',
      'note':
          'Seismic Zone IV awareness, heatwaves, and Yamuna floodplain alerts apply. Dial 1077 (DDMA) or 112.',
    },
    'Kerala': {
      'agency': 'KSDMA — Kerala State Disaster Management Authority',
      'portal': 'sdma.kerala.gov.in',
      'note':
          'Heavy monsoon floods and hill-district landslides require early evacuation to local relief camps. Dial 1070 / 1077.',
    },
    'West Bengal': {
      'agency': 'WBDMA — West Bengal Disaster Management',
      'portal': 'wbdmd.gov.in',
      'note':
          'Bay of Bengal cyclones and riverine flooding are seasonal hazards. Use multipurpose cyclone shelters and dial 1070 / 1077.',
    },
    'Odisha': {
      'agency': 'OSDMA — Odisha State Disaster Management Authority',
      'portal': 'osdma.org',
      'note':
          'Extensive network of multipurpose cyclone & flood shelters across coastal districts. Dial 1070 / 1077 or 112.',
    },
    'Gujarat': {
      'agency': 'GSDMA — Gujarat State Disaster Management Authority',
      'portal': 'gsdma.org',
      'note':
          'High seismic zones (Kutch) and Arabian Sea cyclone readiness are vital. Dial 1070 / 1077 or 112.',
    },
    'Assam': {
      'agency': 'ASDMA — Assam State Disaster Management Authority',
      'portal': 'asdma.gov.in',
      'note':
          'Brahmaputra annual floods, river erosion, and seismic Zone V preparedness apply. Dial 1070 / 1077 or 112.',
    },
    'Karnataka': {
      'agency': 'KSDMA — Karnataka State Disaster Management Authority',
      'portal': 'ksndmc.org',
      'note':
          'Coastal/Malnad heavy rains, landslides, and urban waterlogging alerts. Dial 1070 / 1077 or 112.',
    },
    'Andhra Pradesh': {
      'agency': 'APSDMA — Andhra Pradesh State Disaster Management',
      'portal': 'apsdma.ap.gov.in',
      'note':
          'Coastal cyclone evacuation alerts and flood shelters across river deltas. Dial 1070 / 1077 or 112.',
    },
  };

  static const List<Map<String, String>> verifiedSources = [
    {
      'name': 'NDMA India',
      'detail': 'National Disaster Management Authority — Guidelines & 1078 helpline',
      'url': 'https://ndma.gov.in',
    },
    {
      'name': 'SACHET Alert Portal',
      'detail': 'NDMA Integrated Geo-targeted Early Warning Portal',
      'url': 'https://sachet.ndma.gov.in',
    },
    {
      'name': 'ERSS 112 India',
      'detail': 'National Single Emergency Response Support System',
      'url': 'https://112.gov.in',
    },
    {
      'name': 'NIDM India',
      'detail': 'National Institute of Disaster Management — Preparedness resources',
      'url': 'https://nidm.gov.in',
    },
  ];
}
