import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';

class ShelterData {
  ShelterData._();

  static const String importanceIntro =
      'An emergency shelter is a safe, designated structure where individuals and families can take temporary refuge when a disaster makes their home unsafe or unreachable. Beyond a roof overhead, official shelters deliver clean water, first aid, sanitation, reliable official updates, and protection for children, elders, and vulnerable citizens.';

  static const List<Map<String, String>> importancePoints = [
    {
      'title': 'Immediate Life Safety',
      'detail':
          'Shields people from extreme winds, rising floodwaters, smoke, falling debris, and severe weather exposure.',
    },
    {
      'title': 'Essential Survival Supplies',
      'detail':
          'Centralizes safe drinking water, basic hot meals, ORS, blankets, and sanitation so families are not stranded alone.',
    },
    {
      'title': 'Medical & Vulnerable Care',
      'detail':
          'Connects injured residents, infants, pregnant women, elderly citizens, and persons with disabilities to first aid and doctors.',
    },
    {
      'title': 'Verified Official Information',
      'detail':
          'Provides accurate evacuation updates, missing-person coordination, and all-clear notices instead of rumours.',
    },
  ];

  static const List<ShelterTypeInfo> shelterTypes = [
    ShelterTypeInfo(
      title: 'Multipurpose Cyclone & Flood Shelters',
      subtitle: 'Reinforced permanent coastal & river-basin buildings',
      description:
          'Specifically engineered elevated concrete structures designed to withstand violent winds and storm surges. Often serve as schools or community hubs in normal times.',
      idealFor: 'Cyclones, storm surges, and severe regional floods',
      typicalDuration: '1–7 days during peak hazard',
      icon: Icons.domain_rounded,
      color: AppColors.primary,
      keyFeatures: [
        'Elevated stilt design above flood lines',
        'Reinforced wind-resistant walls',
        'Backup water tanks & generator room',
      ],
    ),
    ShelterTypeInfo(
      title: 'Community Halls, Schools & Stadiums',
      subtitle: 'Pre-designated public emergency buildings',
      description:
          'Local government schools, marriage halls, panchayat offices, and indoor stadiums activated rapidly by district authorities when large groups need safe indoor cover.',
      idealFor: 'Urban flooding, fire displacements, local evacuations',
      typicalDuration: '1–14 days',
      icon: Icons.school_rounded,
      color: AppColors.flood,
      keyFeatures: [
        'Large open halls for families',
        'Accessible entrances & restrooms',
        'Easy road access for relief trucks',
      ],
    ),
    ShelterTypeInfo(
      title: 'Temporary Relief Camps & Tents',
      subtitle: 'Rapidly deployed weatherproof tent communities',
      description:
          'Organized by NDMA, SDRF, NDRF, or relief agencies on high open ground when permanent buildings are damaged or unsafe (such as after major earthquakes or landslides).',
      idealFor: 'Earthquakes, landslides, and large-scale displacement',
      typicalDuration: 'Days to several weeks',
      icon: Icons.holiday_village_rounded,
      color: AppColors.earthquake,
      keyFeatures: [
        'Waterproof raised-floor tents',
        'Mobile toilets & water tankers',
        'Community kitchen & registration desk',
      ],
    ),
    ShelterTypeInfo(
      title: 'Medical & First-Aid Shelters',
      subtitle: 'Health-supported triage & recovery centers',
      description:
          'Set up in primary health centres or adjacent tents with doctors, nurses, oxygen support, medicines, and ambulance linkage for injured, chronically ill, or infectious patients.',
      idealFor: 'Injured residents, elders, dialysis/oxygen patients',
      typicalDuration: '24/7 during emergency response',
      icon: Icons.local_hospital_rounded,
      color: AppColors.fire,
      keyFeatures: [
        'Triage & emergency stabilization',
        'Essential medicine storage',
        'Direct ambulance transfer to hospitals',
      ],
    ),
    ShelterTypeInfo(
      title: 'Accessible & Women/Child-Safe Zones',
      subtitle: 'Dedicated protective areas inside relief hubs',
      description:
          'Quiet, well-lit, privacy-screened spaces inside main shelters providing wheelchair ramps, lactating-mother privacy, child-friendly corners, and trained volunteers.',
      idealFor: 'Children, women, senior citizens, persons with disabilities',
      typicalDuration: 'Throughout shelter operation',
      icon: Icons.accessible_forward_rounded,
      color: AppColors.cyclone,
      keyFeatures: [
        'Ramp access & nearby accessible toilets',
        'Women volunteers & lighting at night',
        'Child supervision & comfort corner',
      ],
    ),
    ShelterTypeInfo(
      title: 'Pet & Livestock Safe Areas',
      subtitle: 'Designated outdoor or adjacent holding enclosures',
      description:
          'Separate shaded enclosures near rural or coastal shelters allowing families to bring livestock or pets safely without crowding human sleeping spaces.',
      idealFor: 'Rural families with cattle, goats, or companion pets',
      typicalDuration: '1–14 days',
      icon: Icons.pets_rounded,
      color: AppColors.landslide,
      keyFeatures: [
        'Fenced dry shaded area',
        'Clean drinking troughs & fodder support',
        'Separation for hygiene & safety',
      ],
    ),
  ];

  static const List<ShelterFacility> basicFacilities = [
    ShelterFacility(
      name: 'Safe Drinking Water',
      description: 'Treated water tankers, sealed drums, or RO stations (4L/person/day target).',
      icon: Icons.water_drop_rounded,
      color: AppColors.flood,
    ),
    ShelterFacility(
      name: 'Food & Community Kitchen',
      description: 'Hot nutritious meals, dry snacks, infant milk/food, and ORS packets.',
      icon: Icons.restaurant_rounded,
      color: AppColors.warning,
    ),
    ShelterFacility(
      name: 'Sanitation & Hygiene',
      description: 'Separate clean toilets, handwashing stations, soap, and sanitary kits.',
      icon: Icons.wash_rounded,
      color: AppColors.primary,
    ),
    ShelterFacility(
      name: 'First Aid & Medical Desk',
      description: 'Basic bandages, antiseptic, fever/diarrhoea medicines, and referral care.',
      icon: Icons.medical_services_rounded,
      color: AppColors.fire,
    ),
    ShelterFacility(
      name: 'Bedding & Safe Rest Space',
      description: 'Dry mats, clean blankets, separate family areas, and ventilated sleeping bays.',
      icon: Icons.bed_rounded,
      color: AppColors.cyclone,
    ),
    ShelterFacility(
      name: 'Backup Power & Lighting',
      description: 'Solar lamps, generators, bright corridor lights, and mobile charging strips.',
      icon: Icons.bolt_rounded,
      color: AppColors.warning,
    ),
    ShelterFacility(
      name: 'Registration & Help Desk',
      description: 'Entry log for family reunification, missing-person alerts, and official news.',
      icon: Icons.badge_rounded,
      color: AppColors.shelter,
    ),
    ShelterFacility(
      name: 'Security & Volunteer Patrol',
      description: 'Police/civil defence presence, clear exit signs, and night illumination.',
      icon: Icons.shield_rounded,
      color: AppColors.success,
    ),
  ];

  static const List<Map<String, dynamic>> emergencyKitGroups = [
    {
      'title': 'Water & Food (3 Days)',
      'icon': Icons.lunch_dining_rounded,
      'color': AppColors.flood,
      'items': [
        'Drinking water: 4 litres per person per day (12 L for 72 hrs)',
        'Dry ready-to-eat items: biscuits, roasted chana, dry fruits, energy bars',
        'Water purification tablets or portable filter bottle',
        'Special baby formula, elderly soft foods, and pet supplies if needed',
      ],
    },
    {
      'title': 'First Aid & Medicines',
      'icon': Icons.healing_rounded,
      'color': AppColors.fire,
      'items': [
        'Bandages, sterile gauze, antiseptic liquid/wipes, scissors, tape',
        'Paracetamol, ORS sachets, antacids, thermometer, disposable gloves',
        'Prescription medicines (minimum 7–30 day backup) & inhalers',
        'Mosquito repellent cream and basic burn/wound ointment',
      ],
    },
    {
      'title': 'Light, Power & Alerts',
      'icon': Icons.flashlight_on_rounded,
      'color': AppColors.warning,
      'items': [
        'LED torchlight or headlamp with extra spare batteries',
        'Fully charged power bank with multi-device charging cable',
        'Battery-powered or hand-crank radio for official bulletins',
        'Loud emergency whistle to signal rescuers if trapped',
      ],
    },
    {
      'title': 'Documents & Cash',
      'icon': Icons.folder_shared_rounded,
      'color': AppColors.primary,
      'items': [
        'Waterproof pouch with Aadhaar, PAN, passport, voter ID copies',
        'Insurance policies, bank details, and property records',
        'Small-denomination cash (ATMs & UPI may go offline)',
        'Printed emergency contact card with family & local numbers',
      ],
    },
    {
      'title': 'Clothing & Hygiene',
      'icon': Icons.checkroom_rounded,
      'color': AppColors.landslide,
      'items': [
        'Change of durable clothes, raincoat/poncho & closed sturdy shoes',
        'Light blanket/bedsheet and spare face masks',
        'Hand sanitizer, wet wipes, toothbrush, soap, and sanitary pads',
        'Trash bags, zip-lock pouches, duct tape, and multi-tool knife',
      ],
    },
  ];

  static const List<String> shelterDos = [
    'Register your family members at the entry desk upon arrival.',
    'Keep emergency documents, cash, and medicines with you at all times.',
    'Conserve shared water, food, and phone charging sockets fairly.',
    'Wash hands regularly with soap and dispose of waste in covered bins.',
    'Follow instructions from shelter wardens, NDRF, and local volunteers.',
    'Immediately report illness (fever, vomiting, rash) to the medical desk.',
    'Keep emergency exit doors and walking aisles completely clear.',
  ];

  static const List<String> shelterDonts = [
    'Do not light open flames, stoves, candles, or smoke inside shelter rooms.',
    'Do not leave children unattended—agree on a family meeting spot.',
    'Do not plug multiple high-power devices into shelter charging strips.',
    'Do not waste drinking water or tamper with safety equipment.',
    'Do not spread unverified rumours that could trigger panic.',
    'Do not depart permanently without informing the registration desk.',
  ];

  static const List<PracticalExample> shelterExamples = [
    PracticalExample(
      scenario: 'You arrive at a crowded community hall shelter with your elderly grandmother and a 5-year-old child.',
      safeAction: 'Register immediately at the help desk, request ground-floor/accessible bedding near restrooms, show prescription needs to the medical desk, and keep your ID pouch strapped safely.',
      whyItWorks:
          'Early registration ensures medical priority, helps family reunification, and prevents vulnerable members from navigating crowded stairs in the dark.',
    ),
    PracticalExample(
      scenario: 'A fellow evacuee shows you a viral forwarded video claiming the shelter area will flood in 20 minutes.',
      safeAction: 'Verify immediately with the official shelter warden or local radio/SACHET update before taking any action.',
      whyItWorks:
          'False rumours cause dangerous stampedes and traffic jams during active response operations.',
    ),
  ];
}
