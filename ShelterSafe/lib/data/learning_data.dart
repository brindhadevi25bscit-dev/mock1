import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';

class LearningData {
  LearningData._();

  static const List<LearningTopic> topics = [
    LearningTopic(
      id: 'topic_shelters',
      title: 'Emergency Shelters Fundamentals',
      category: 'Shelters',
      summary:
          'Understand how emergency shelters work, different shelter types, check-in protocols, and community etiquette.',
      readMinutes: 4,
      icon: Icons.home_work_rounded,
      color: AppColors.primary,
      linkedQuizCategory: 'Shelters',
      lessons: [
        LearningLesson(
          heading: 'Why Organized Shelters Save Lives',
          body:
              'When disasters damage homes or cut off streets, organized shelters provide structural safety, potable water, first aid, sanitation, and reliable information. Acting early ensures space and calmer movement before peak danger hits.',
          example:
              'During coastal cyclones, families who relocate to reinforced multipurpose shelters before landfall avoid flying debris and storm surge.',
        ),
        LearningLesson(
          heading: 'Checking In & Staying Safe Inside',
          body:
              'Always register everyone in your group at the welcome desk. Note where exits, toilets, drinking water stations, and the medical desk are located. Keep valuables in a compact bag you carry personally.',
        ),
      ],
      importantPoints: [
        'Shelters prioritize vulnerable groups: children, elders, pregnant women, and persons with disabilities.',
        'Keep your own prescription medicines and ID proofs in a waterproof pouch.',
        'Never light candles, incense, or cooking flames inside shared indoor spaces.',
      ],
      keyTakeaways: [
        'Move to designated shelters early when official evacuation orders are issued.',
        'Registration supports both relief distribution and missing-person tracing.',
        'Hygiene, calm cooperation, and official info prevent secondary emergencies.',
      ],
    ),
    LearningTopic(
      id: 'topic_flood',
      title: 'Flood Preparedness & Response',
      category: 'Flood',
      summary:
          'Learn floodwater physics, household protection steps, safe evacuation rules, and post-flood health safety.',
      readMinutes: 5,
      icon: Icons.water_rounded,
      color: AppColors.flood,
      linkedGuideId: 'flood',
      linkedQuizCategory: 'Flood',
      lessons: [
        LearningLesson(
          heading: 'The Hidden Power of Moving Water',
          body:
              'Floodwater is deceptively heavy and fast. Just 15 cm (6 inches) of swiftly moving water can topple an adult, and 60 cm (2 feet) can lift and float cars. Murky water also conceals open manholes, sharp glass, snakes, and live cables.',
          example:
              'Instead of driving through a submerged railway underpass, wait on higher ground or take a dry alternate road.',
        ),
        LearningLesson(
          heading: 'Protecting Health After Water Recedes',
          body:
              'Flooding mixes sewage with surface water, spreading cholera, leptospirosis, and dengue. Boil drinking water for at least 1 minute or disinfect with chlorine tablets, and wear closed boots while cleaning.',
        ),
      ],
      importantPoints: [
        'Switch off electricity mains and LPG valves before water enters living areas.',
        'Shift important documents and medicines above expected flood level.',
        'Discard any perishable food or unsealed medicine that touched floodwater.',
      ],
      keyTakeaways: [
        'Turn Around, Don\'t Drown—never cross flowing floodwater on foot or by vehicle.',
        'Purify all drinking water after a flood.',
        'Have an electrician verify damp wiring before turning mains back on.',
      ],
    ),
    LearningTopic(
      id: 'topic_earthquake',
      title: 'Earthquake Survival Principles',
      category: 'Earthquake',
      summary:
          'Master Drop, Cover, and Hold On, home hazard checks, safe outdoor spots, and post-quake actions.',
      readMinutes: 4,
      icon: Icons.public_rounded,
      color: AppColors.earthquake,
      linkedGuideId: 'earthquake',
      linkedQuizCategory: 'Earthquake',
      lessons: [
        LearningLesson(
          heading: 'Why We Drop, Cover & Hold On',
          body:
              'Because earthquakes strike with zero warning, instinct matters. Most injuries come from flying glass, hanging fans, and heavy cupboards rather than total collapse. Dropping beneath a sturdy desk protects your head and vital organs instantly.',
          example:
              'If you are in bed at night, stay in bed, curl low, and shield your head with a pillow until shaking stops.',
        ),
        LearningLesson(
          heading: 'Aftershocks & Utility Hazards',
          body:
              'Secondary shakes can weaken already cracked walls. Never use elevators after a quake, check calmly for gas leaks without flames, and keep voice phone lines free by using SMS.',
        ),
      ],
      importantPoints: [
        'Anchor tall wardrobes, water heaters, and wall shelves securely.',
        'Keep closed footwear and a torch beside your bed for night quakes.',
        'Near the coast, strong ground shaking means move immediately to high ground (tsunami risk).',
      ],
      keyTakeaways: [
        'Do not run for doorways or stairs while the ground is actively shaking.',
        'Stay clear of glass facades, flyovers, and electrical lines outdoors.',
        'Never flick light switches or strike matches if you smell gas.',
      ],
    ),
    LearningTopic(
      id: 'topic_cyclone',
      title: 'Cyclone Readiness & Storm Safety',
      category: 'Cyclone',
      summary:
          'Decode alert phases, secure coastal homes, survive storm surges, and respect the deceptive calm eye.',
      readMinutes: 4,
      icon: Icons.cyclone_rounded,
      color: AppColors.cyclone,
      linkedGuideId: 'cyclone',
      linkedQuizCategory: 'Cyclone',
      lessons: [
        LearningLesson(
          heading: 'Using Warning Lead Time Wisely',
          body:
              'Meteorological agencies track cyclones days before landfall. Use Watch (48 hr) and Warning (24 hr) windows to reinforce roofs, trim weak tree branches, store clean water, charge power banks, and plan shelter arrival.',
        ),
        LearningLesson(
          heading: 'The Danger of the Calm Eye',
          body:
              'When the eye of the cyclone passes overhead, winds drop abruptly and skies may briefly clear. However, the opposite side of the eyewall arrives soon with fierce winds reversing direction.',
          example:
              'Stay indoors even if rain pauses suddenly—wait for an official radio or district all-clear notice.',
        ),
      ],
      importantPoints: [
        'Coastal storm surges can push sea walls of water several kilometers inland.',
        'Keep livestock and pets untied so they are not trapped during flooding.',
        'Stay away from snapped wires and loose corrugated sheets after the storm.',
      ],
      keyTakeaways: [
        'Early preparation beats last-minute panic.',
        'The calm eye does NOT mean the cyclone has passed.',
        'Battery-powered radios keep you informed when towers lose power.',
      ],
    ),
    LearningTopic(
      id: 'topic_fire',
      title: 'Fire Safety & Emergency Evacuation',
      category: 'Fire',
      summary:
          'Learn fire triangle basics, extinguisher classes (PASS method), smoke safety, and burn first aid.',
      readMinutes: 5,
      icon: Icons.local_fire_department_rounded,
      color: AppColors.fire,
      linkedGuideId: 'fire',
      linkedQuizCategory: 'Fire',
      lessons: [
        LearningLesson(
          heading: 'Understanding Fire & Smoke Behaviour',
          body:
              'Fire needs three things: fuel, heat, and oxygen. Removing any one stops the fire. Smoke carries carbon monoxide and rises toward the ceiling, making crawling low along the floor essential during evacuation.',
        ),
        LearningLesson(
          heading: 'Using an Extinguisher — PASS Method',
          body:
              'Only fight a small, contained fire if your exit path is behind you. Pull the safety pin, Aim low at the base of the flames, Squeeze the lever smoothly, and Sweep side to side.',
          example:
              'For a pan of burning cooking oil, turn off the gas and slide a metal lid over the pan—never throw water on it.',
        ),
      ],
      importantPoints: [
        'Never use elevators during a fire emergency—always take stairs.',
        'Check closed doors with the back of your hand before opening.',
        'Cool minor burns under clean running water for 10–15 minutes.',
      ],
      keyTakeaways: [
        'Get out, stay out, and call 101 or 112.',
        'Crawl low under smoke to breathe cooler, cleaner air.',
        'Stop, Drop, and Roll if clothing catches fire.',
      ],
    ),
    LearningTopic(
      id: 'topic_landslide',
      title: 'Landslide Awareness in Hill Zones',
      category: 'Landslide',
      summary:
          'Spot subtle slope failure clues, travel safely on monsoon ghat roads, and respond to sudden debris flows.',
      readMinutes: 4,
      icon: Icons.terrain_rounded,
      color: AppColors.landslide,
      linkedGuideId: 'landslide',
      linkedQuizCategory: 'Landslide',
      lessons: [
        LearningLesson(
          heading: 'Reading Early Landscape Signals',
          body:
              'Hills rarely collapse silently without warning signs. Look for fresh cracks across retaining walls, doors that suddenly stick, leaning trees or utility poles, and muddy water seeping from slopes that are normally dry.',
        ),
        LearningLesson(
          heading: 'Reacting to Active Slides',
          body:
              'If a debris flow starts, move swiftly sideways (perpendicular) out of its downhill channel toward solid higher ground. Never stand on loose debris afterward, as secondary slides are common.',
        ),
      ],
      importantPoints: [
        'Keep hilltop and roadside stormwater drains clear of waste.',
        'Avoid parking or camping beneath cut vertical cliff faces during rain.',
        'Report leaning poles, boulders, or road cracks immediately to 1077.',
      ],
      keyTakeaways: [
        'Days of continuous rain keep slopes unstable even after rain stops.',
        'Move perpendicular to the slide path, not straight downhill.',
        'Secondary slides frequently follow the initial collapse.',
      ],
    ),
    LearningTopic(
      id: 'topic_kit',
      title: 'First Aid & 72-Hour Emergency Kit',
      category: 'Preparedness',
      summary:
          'Build a practical Indian household Go-Bag and learn essential disaster first-aid fundamentals.',
      readMinutes: 4,
      icon: Icons.medical_services_rounded,
      color: AppColors.success,
      linkedQuizCategory: 'Shelters',
      lessons: [
        LearningLesson(
          heading: 'The 72-Hour Rule',
          body:
              'After major disasters, rescue teams may take up to 3 days to reach every street. Planning 4 litres of water per person per day, dry foods, essential medicines, lighting, cash, and waterproofed IDs keeps your family self-reliant.',
        ),
        LearningLesson(
          heading: 'Refresh Your Kit Every 6 Months',
          body:
              'Set a recurring calendar reminder (e.g., before monsoon and winter) to check expiry dates on food, ORS packets, prescription medicines, torch batteries, and updated phone numbers.',
        ),
      ],
      importantPoints: [
        'Store your Go-Bag near the main exit in an easy-to-carry backpack.',
        'Keep digital scans of IDs safely backed up AND photocopies in a waterproof pouch.',
        'Remember infants, elders, spectacles, inhalers, and pets in your checklist.',
      ],
      keyTakeaways: [
        '4 litres of safe water per person per day is the minimum emergency benchmark.',
        'Keep small cash because digital payments may fail during outages.',
        'A simple whistle can save your voice and help rescuers locate you quickly.',
      ],
    ),
  ];
}
