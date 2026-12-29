import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';

class DisastersData {
  DisastersData._();

  static const List<DisasterGuide> guides = [
    // 1. FLOOD
    DisasterGuide(
      type: DisasterType.flood,
      id: 'flood',
      title: 'Flood Safety Guide',
      shortTitle: 'Flood',
      tagline: 'Stay above water, protect your home, and move early.',
      overview:
          'Floods occur when heavy rainfall, overflowing rivers, dam releases, or blocked urban drains submerge normally dry land. Fast-moving water is far stronger than it looks—just 15 cm (6 inches) can knock an adult down, and 60 cm (2 feet) can sweep away most cars.',
      goldenRule: 'Turn Around, Don\'t Drown — never walk or drive through floodwater.',
      alertLevel: 'High Monsoon Risk',
      color: AppColors.flood,
      icon: Icons.water_rounded,
      warningSigns: [
        'Continuous heavy rain for several hours or IMD Red/Orange alerts',
        'Rapidly rising water levels in nearby rivers, lakes, or street drains',
        'Muddy water rushing downhill or sudden waterlogging in basements',
        'Official alerts via SACHET portal, sirens, or district announcements',
      ],
      beforeSteps: [
        SafetyStep(
          title: 'Monitor Official Alerts',
          detail:
              'Track weather warnings on IMD, the SACHET app/portal, and local radio so you have time to relocate calmly.',
          icon: Icons.cell_tower_rounded,
        ),
        SafetyStep(
          title: 'Move Valuables & Documents Up',
          detail:
              'Shift electronics, medicines, food grains, and waterproof-sealed ID cards to upper shelves or higher floors.',
          icon: Icons.inventory_2_rounded,
        ),
        SafetyStep(
          title: 'Prepare Your 72-Hour Go-Bag',
          detail:
              'Pack drinking water (4 L/person/day), torch, power bank, dry rations, whistle, ORS, and cash in a waterproof bag.',
          icon: Icons.backpack_rounded,
        ),
        SafetyStep(
          title: 'Identify High-Ground Route',
          detail:
              'Know at least two safe routes to the nearest community hall, school, or flood shelter away from low culverts.',
          icon: Icons.alt_route_rounded,
        ),
      ],
      duringSteps: [
        SafetyStep(
          title: 'Shut Off Electricity & Gas',
          detail:
              'Turn off the main electrical breaker and LPG cylinder valve before water enters your home to prevent shocks or fires.',
          icon: Icons.power_off_rounded,
        ),
        SafetyStep(
          title: 'Move to Higher Ground Early',
          detail:
              'Evacuate immediately when ordered. Lock your home and walk along elevated paths—avoid shortcuts through alleys.',
          icon: Icons.landscape_rounded,
        ),
        SafetyStep(
          title: 'Avoid All Floodwater Contact',
          detail:
              'Hidden open manholes, sharp debris, snakes, sewage, and live fallen wires can sit silently beneath muddy water.',
          icon: Icons.do_not_step_rounded,
        ),
        SafetyStep(
          title: 'Do Not Drive Into Waterlogged Roads',
          detail:
              'Stalled engines trap passengers. If trapped in a rising car, abandon it calmly and move to elevated ground.',
          icon: Icons.no_crash_rounded,
        ),
      ],
      afterSteps: [
        SafetyStep(
          title: 'Wait for Official All-Clear',
          detail:
              'Return home only after authorities confirm water has receded and roads, bridges, and buildings are structurally safe.',
          icon: Icons.verified_user_rounded,
        ),
        SafetyStep(
          title: 'Boil or Purify Drinking Water',
          detail:
              'Assume tap and well water may be contaminated. Boil water for at least 1 minute or use chlorine purification tablets.',
          icon: Icons.local_drink_rounded,
        ),
        SafetyStep(
          title: 'Inspect Wiring & Structure',
          detail:
              'Never touch wet switches or appliances. Have a qualified electrician check the wiring before restoring power.',
          icon: Icons.electrical_services_rounded,
        ),
        SafetyStep(
          title: 'Clean, Disinfect & Watch for Health Signs',
          detail:
              'Scrub muddy floors with disinfectant, discard soaked food, wear boots/gloves, and seek care for fever or diarrhoea.',
          icon: Icons.cleaning_services_rounded,
        ),
      ],
      dos: [
        'Keep a fully charged power bank and battery torch ready.',
        'Store clean drinking water in sealed food-grade containers.',
        'Keep emergency numbers (112, 1070, 1077, 108) written on paper.',
        'Help children, senior citizens, and people with disabilities first.',
      ],
      donts: [
        'Do not walk, swim, or wade through moving floodwater.',
        'Do not touch electrical poles, switches, or submerged wires.',
        'Do not consume food or medicine that touched floodwater.',
        'Do not spread unverified rumours about dam breaks on social media.',
      ],
      examples: [
        PracticalExample(
          scenario: 'Ankle-deep muddy water is rushing across the road you normally take home.',
          safeAction: 'Stop, turn around, and wait on high ground or take an elevated bypass route.',
          whyItWorks:
              'Underpasses and open stormwater drains can be hidden under even 15–20 cm of murky water.',
        ),
        PracticalExample(
          scenario: 'Water starts entering the ground floor of your house during heavy midnight rain.',
          safeAction: 'Switch off the main breaker immediately (only if dry), grab your waterproof Go-Bag, and move to the roof or nearest shelter.',
          whyItWorks:
              'Cutting power early prevents fatal electrocution and moving before darkness deepens keeps everyone visible to rescuers.',
        ),
      ],
      keyTakeaways: [
        'Just 15 cm of moving water can knock an adult off their feet.',
        'Always cut electricity and gas before water reaches indoor outlets.',
        'Waterborne diseases peak after floods—boil or purify all drinking water.',
        'Early evacuation to an official shelter is safer than waiting on a flooded street.',
      ],
    ),

    // 2. EARTHQUAKE
    DisasterGuide(
      type: DisasterType.earthquake,
      id: 'earthquake',
      title: 'Earthquake Safety Guide',
      shortTitle: 'Earthquake',
      tagline: 'Protect your head, stay away from glass, and prepare for aftershocks.',
      overview:
          'Earthquakes strike without warning when tectonic plates suddenly slip along faults. Most injuries happen not from buildings collapsing, but from falling ceiling fans, shattered glass, toppling wardrobes, and running wildly during shaking.',
      goldenRule: 'Drop, Cover, and Hold On until all shaking completely stops.',
      alertLevel: 'No Advance Warning',
      color: AppColors.earthquake,
      icon: Icons.public_rounded,
      warningSigns: [
        'Sudden ground jolts, rolling sensation, or swaying hanging fixtures',
        'Low rumbling sound immediately followed by shaking walls and windows',
        'Note: Earthquakes give zero reliable long-term warning—readiness is key',
      ],
      beforeSteps: [
        SafetyStep(
          title: 'Secure Heavy Furniture',
          detail:
              'Anchor tall bookshelves, wardrobes, TVs, and geysers to wall studs. Move heavy items to bottom shelves.',
          icon: Icons.chair_rounded,
        ),
        SafetyStep(
          title: 'Identify Safe Spots in Every Room',
          detail:
              'Pick sturdy tables, desks, or interior load-bearing corners away from glass windows, mirrors, and hanging fans.',
          icon: Icons.safety_check_rounded,
        ),
        SafetyStep(
          title: 'Keep Sturdy Footwear Beside Your Bed',
          detail:
              'Store closed shoes and a torch within arm\'s reach so you do not step on broken glass during a night quake.',
          icon: Icons.flashlight_on_rounded,
        ),
        SafetyStep(
          title: 'Practice Family Drill',
          detail:
              'Rehearse Drop, Cover, and Hold On twice a year and agree on an open outdoor meeting point.',
          icon: Icons.groups_rounded,
        ),
      ],
      duringSteps: [
        SafetyStep(
          title: 'Indoor: Drop, Cover, and Hold On',
          detail:
              'Drop onto hands and knees, take cover under a sturdy desk or table, cover your head/neck, and hold on firmly.',
          icon: Icons.table_restaurant_rounded,
        ),
        SafetyStep(
          title: 'Outdoor: Move to Clear Open Space',
          detail:
              'Step away from buildings, flyovers, boundary walls, trees, and overhead electrical lines. Drop low.',
          icon: Icons.park_rounded,
        ),
        SafetyStep(
          title: 'If Driving: Pull Over Safely',
          detail:
              'Stop in an open stretch away from bridges, tunnels, and poles. Keep your seatbelt fastened inside the car.',
          icon: Icons.directions_car_rounded,
        ),
        SafetyStep(
          title: 'Never Run to Stairwells or Elevators',
          detail:
              'Doorways are not safer than sturdy tables, and staircases or lifts can jam or suffer sudden structural stress.',
          icon: Icons.elevator_rounded,
        ),
      ],
      afterSteps: [
        SafetyStep(
          title: 'Prepare for Aftershocks',
          detail:
              'Secondary tremors can follow minutes, hours, or days later—be ready to Drop, Cover, and Hold On again.',
          icon: Icons.waves_rounded,
        ),
        SafetyStep(
          title: 'Check for Injuries & Gas Leaks',
          detail:
              'Render basic first aid. If you smell gas or hear hissing, open windows, do NOT light matches, shut the valve, and exit.',
          icon: Icons.gas_meter_rounded,
        ),
        SafetyStep(
          title: 'Evacuate Damaged Buildings via Stairs',
          detail:
              'Leave immediately if walls show wide diagonal cracks, leaning pillars, or exposed rebar. Do not re-enter until cleared.',
          icon: Icons.stairs_rounded,
        ),
        SafetyStep(
          title: 'Text Instead of Calling',
          detail:
              'Keep voice networks free for emergency rescuers—send brief SMS messages to confirm you are safe.',
          icon: Icons.sms_rounded,
        ),
      ],
      dos: [
        'Stay calm and stay put indoors until shaking stops.',
        'Keep a whistle in your emergency kit to signal if trapped.',
        'Move away from beaches immediately after strong coastal quakes (tsunami risk).',
        'Wear sturdy closed shoes when walking near debris.',
      ],
      donts: [
        'Do not use elevators immediately after an earthquake.',
        'Do not light matches, candles, or flick electrical switches if gas smell exists.',
        'Do not stand under balconies, glass facades, or damaged parapets.',
        'Do not crowd hospital emergency bays for minor non-urgent bumps.',
      ],
      examples: [
        PracticalExample(
          scenario: 'You are on the 4th floor of a college classroom when strong shaking begins.',
          safeAction: 'Stay inside, drop immediately under your sturdy desk, shield your neck with one arm, and hold the desk leg.',
          whyItWorks:
              'Running down crowded stairs during active shaking causes far more injuries than staying protected under a solid desk.',
        ),
        PracticalExample(
          scenario: 'Shaking ends at night and you smell faint cooking gas in the kitchen.',
          safeAction: 'Do NOT switch on the tube light. Use your phone screen or LED torch, open windows, turn off the regulator, and step outside.',
          whyItWorks:
              'A tiny spark from a wall switch or lighter can ignite trapped LPG gas instantly.',
        ),
      ],
      keyTakeaways: [
        'Drop, Cover, and Hold On is the safest universal response indoors.',
        'Never use lifts during or after an earthquake.',
        'Aftershocks are common—stay clear of cracked walls and balconies.',
        'Always check for gas leaks without using open flames or light switches.',
      ],
    ),

    // 3. CYCLONE
    DisasterGuide(
      type: DisasterType.cyclone,
      id: 'cyclone',
      title: 'Cyclone Safety Guide',
      shortTitle: 'Cyclone',
      tagline: 'Prepare early, shelter securely, and beware the calm eye of the storm.',
      overview:
          'Cyclones bring violent winds, torrential rain, storm surges along coastlines, and widespread power loss. Unlike earthquakes, cyclones are usually tracked days in advance—giving families valuable time to reinforce homes and evacuate to multipurpose cyclone shelters.',
      goldenRule: 'When authorities issue a cyclone evacuation order, move to a designated shelter before winds arrive.',
      alertLevel: 'Coastal Seasonal Threat',
      color: AppColors.cyclone,
      icon: Icons.cyclone_rounded,
      warningSigns: [
        'IMD Cyclone Watch (48 hrs) or Cyclone Warning (24 hrs) bulletins',
        'Rapidly falling barometric pressure and sudden darkening skies',
        'High roaring waves, rising sea tide, and gusty coastal winds',
        'Frequent whistling winds and flying loose debris outdoors',
      ],
      beforeSteps: [
        SafetyStep(
          title: 'Secure Roofs, Doors & Loose Items',
          detail:
              'Tighten tin/asbestos sheets, latch wooden shutters, tape glass windows, and bring flowerpots or loose metal indoors.',
          icon: Icons.home_repair_service_rounded,
        ),
        SafetyStep(
          title: 'Trim Weak Tree Branches',
          detail:
              'Clear overhanging branches near power cables or roof tiles well before storm winds build up.',
          icon: Icons.forest_rounded,
        ),
        SafetyStep(
          title: 'Charge Devices & Store Supplies',
          detail:
              'Fully charge phones/power banks, fill clean water drums, and pack dry ready-to-eat food and prescription medicines.',
          icon: Icons.battery_charging_full_rounded,
        ),
        SafetyStep(
          title: 'Protect Pets & Livestock',
          detail:
              'Never leave animals tied up where rising floodwater or collapsing sheds can trap them.',
          icon: Icons.pets_rounded,
        ),
      ],
      duringSteps: [
        SafetyStep(
          title: 'Shelter in an Interior Windowless Room',
          detail:
              'Stay away from glass windows and doors. Keep a sturdy mattress or table nearby for extra overhead protection.',
          icon: Icons.meeting_room_rounded,
        ),
        SafetyStep(
          title: 'Unplug Appliances & Close Valves',
          detail:
              'Switch off mains and unplug electronics to prevent surge damage. Turn off the gas cylinder.',
          icon: Icons.electrical_services_rounded,
        ),
        SafetyStep(
          title: 'Respect the Calm "Eye" of the Cyclone',
          detail:
              'A sudden lull in wind does NOT mean the storm is over—severe winds reverse direction minutes later.',
          icon: Icons.visibility_rounded,
        ),
        SafetyStep(
          title: 'Listen to Battery Radio Updates',
          detail:
              'Stay informed through official All India Radio, NDMA, and IMD broadcasts when mobile towers lose power.',
          icon: Icons.radio_rounded,
        ),
      ],
      afterSteps: [
        SafetyStep(
          title: 'Stay Inside Until Official All-Clear',
          detail:
              'Weakened trees, hanging sheet metal, and snapped high-voltage lines remain deadly immediately after landfall.',
          icon: Icons.warning_amber_rounded,
        ),
        SafetyStep(
          title: 'Avoid Fallen Power Lines & Pools',
          detail:
              'Assume every downed cable is live. Report snapped wires to local electricity control rooms or 112.',
          icon: Icons.bolt_rounded,
        ),
        SafetyStep(
          title: 'Watch for Water Contamination',
          detail:
              'Boil water before drinking and avoid eating spoiled refrigerated food if power has been out over 4 hours.',
          icon: Icons.sanitizer_rounded,
        ),
        SafetyStep(
          title: 'Document Damage Safely',
          detail:
              'Take clear daytime photos of property damage for relief or insurance claims before starting major cleanup.',
          icon: Icons.photo_camera_rounded,
        ),
      ],
      dos: [
        'Evacuate low-lying coastal areas early to multipurpose cyclone shelters.',
        'Keep important documents in sealed waterproof zip pouches.',
        'Keep extra warm clothing and dry towels inside your Go-Bag.',
        'Check on elderly neighbours and offer help before the storm hits.',
      ],
      donts: [
        'Do not go outside during the brief calm eye of the cyclone.',
        'Do not venture into the sea for fishing or wave-watching.',
        'Do not park cars under tall trees, billboards, or weak walls.',
        'Do not touch wet electrical appliances or fallen metal roofs.',
      ],
      examples: [
        PracticalExample(
          scenario: 'After 3 hours of roaring wind, everything suddenly becomes eerily quiet outside.',
          safeAction: 'Stay strictly indoors and keep tuning into radio/official alerts.',
          whyItWorks:
              'You may be inside the eye of the cyclone; violent eyewall winds from the opposite direction can resume within 15–45 minutes.',
        ),
        PracticalExample(
          scenario: 'You live in a coastal house with a tin roof and a Red Cyclone alert is issued.',
          safeAction: 'Pack your Go-Bag and move with your family to the nearest concrete multipurpose cyclone shelter before evening.',
          whyItWorks:
              'Lightweight roofs tear away easily in high gusts; reinforced elevated cyclone shelters are engineered for storm surges and winds.',
        ),
      ],
      keyTakeaways: [
        'Cyclones give warning time—prepare roofs, documents, and power banks early.',
        'A sudden calm during a cyclone is often the eye, not the end.',
        'Coastal storm surges can flood kilometers inland—evacuate when told.',
        'Downed power lines and weak branches cause many post-storm injuries.',
      ],
    ),

    // 4. FIRE
    DisasterGuide(
      type: DisasterType.fire,
      id: 'fire',
      title: 'Fire Safety Guide',
      shortTitle: 'Fire',
      tagline: 'Act fast, stay low beneath smoke, and always keep exits clear.',
      overview:
          'Home and building fires spread rapidly—within two minutes, smoke can fill an entire room. Toxic smoke inhalation is often more dangerous than flames themselves. Knowing your exits, keeping sockets safe, and acting decisively saves lives.',
      goldenRule: 'Get out, stay out, and call 101 (Fire) or 112 immediately.',
      alertLevel: 'Year-Round Hazard',
      color: AppColors.fire,
      icon: Icons.local_fire_department_rounded,
      warningSigns: [
        'Burning plastic/rubber smell, warm wall outlets, or flickering lights',
        'Visible smoke pooling near ceilings or fire alarm sounding',
        'Overloaded extension boards, frayed cords, or leaking LPG smell',
        'Unattended stove oil smoking heavily in the kitchen',
      ],
      beforeSteps: [
        SafetyStep(
          title: 'Prevent Electrical Overloads',
          detail:
              'Avoid plugging heaters, microwaves, and multiple chargers into one cheap strip. Replace cracked cables promptly.',
          icon: Icons.power_rounded,
        ),
        SafetyStep(
          title: 'Keep Fire Exits Unblocked',
          detail:
              'Never store shoe racks, gas cylinders, or cardboard boxes in staircases or corridor exit paths.',
          icon: Icons.exit_to_app_rounded,
        ),
        SafetyStep(
          title: 'Install Alarms & Learn Extinguisher Use',
          detail:
              'Place smoke detectors near kitchens/bedrooms and learn PASS: Pull pin, Aim base, Squeeze lever, Sweep side to side.',
          icon: Icons.fire_extinguisher_rounded,
        ),
        SafetyStep(
          title: 'Plan Two Escape Routes',
          detail:
              'Know both the primary staircase and an alternate safe exit from your home, hostel, or office.',
          icon: Icons.map_rounded,
        ),
      ],
      duringSteps: [
        SafetyStep(
          title: 'Raise Alarm & Alert Others',
          detail:
              'Shout "Fire!", pull the nearest manual alarm, and evacuate immediately—do not pause to collect valuables.',
          icon: Icons.campaign_rounded,
        ),
        SafetyStep(
          title: 'Stay Low Under Smoke',
          detail:
              'Heat and toxic fumes rise. Crawl on hands and knees close to the floor where air is cooler and cleaner.',
          icon: Icons.air_rounded,
        ),
        SafetyStep(
          title: 'Check Closed Doors With Back of Hand',
          detail:
              'Feel doors lightly before opening. If hot, do not open—seal gaps with wet towels and signal from a window.',
          icon: Icons.door_front_door_rounded,
        ),
        SafetyStep(
          title: 'Clothes on Fire? Stop, Drop & Roll',
          detail:
              'Never run! Stop moving, drop flat to the ground, cover your face, and roll slowly to smother the flames.',
          icon: Icons.accessibility_new_rounded,
        ),
      ],
      afterSteps: [
        SafetyStep(
          title: 'Do Not Re-Enter Until Cleared',
          detail:
              'Wait at the safe outdoor assembly point until fire brigade officers officially declare the building safe.',
          icon: Icons.block_rounded,
        ),
        SafetyStep(
          title: 'Cool Minor Burns Properly',
          detail:
              'Hold minor burns under cool running water for 10–15 minutes. Never apply ice, butter, or toothpaste.',
          icon: Icons.medical_services_rounded,
        ),
        SafetyStep(
          title: 'Watch for Smoke Inhalation',
          detail:
              'Anyone coughing heavily, dizzy, or short of breath after smoke exposure must be examined by a doctor immediately.',
          icon: Icons.local_hospital_rounded,
        ),
        SafetyStep(
          title: 'Inspect Damage & Insurance',
          detail:
              'Let trained officials verify electrical panels, LPG lines, and ceiling integrity before using the space again.',
          icon: Icons.fact_check_rounded,
        ),
      ],
      dos: [
        'Always use the staircase—never use an elevator during a fire.',
        'Keep a damp cloth handy to cover your nose/mouth in light smoke.',
        'Close doors behind you as you exit to slow the spread of flames.',
        'Keep matches, lighters, and candles well out of children\'s reach.',
      ],
      donts: [
        'Never pour water on grease/oil fires or live electrical fires.',
        'Never go back inside a burning building for phones, bags, or laptops.',
        'Never break glass unnecessarily if it feeds fresh oxygen to flames.',
        'Never apply oil, ink, ghee, or toothpaste to burn injuries.',
      ],
      examples: [
        PracticalExample(
          scenario: 'Cooking oil in a frying pan suddenly bursts into flames on your gas stove.',
          safeAction: 'Turn off the stove knob if safe, slide a tight metal lid over the pan to cut off oxygen, and keep a Class K/dry chemical extinguisher or baking soda handy.',
          whyItWorks:
              'Throwing water onto burning oil causes a violent steam explosion that splatters flaming oil across the kitchen.',
        ),
        PracticalExample(
          scenario: 'A corridor fills with dark smoke on the 3rd floor of an apartment block.',
          safeAction: 'Drop low, crawl toward the marked emergency stairwell, keep doors shut behind you, and call 101/112 once outside.',
          whyItWorks:
              'Elevators can stall between floors or open directly onto the fire floor, while breathable air stays lowest near the ground.',
        ),
      ],
      keyTakeaways: [
        'Smoke rises—crawl low under smoke for cleaner, cooler air.',
        'Never throw water on electrical or cooking oil fires.',
        'Stop, Drop, and Roll if clothing ever catches fire.',
        'Use stairs only—never elevators—and dial 101 or 112 immediately.',
      ],
    ),

    // 5. LANDSLIDE
    DisasterGuide(
      type: DisasterType.landslide,
      id: 'landslide',
      title: 'Landslide Safety Guide',
      shortTitle: 'Landslide',
      tagline: 'Read hillside warning signs early and steer clear of unstable slopes.',
      overview:
          'Landslides occur when heavy rains, earthquakes, slope cutting, or poor drainage cause rocks, soil, and debris to rush down hills and mountains. They can strike suddenly and bury roads or homes along steep valleys and ghat sections.',
      goldenRule: 'If you hear rumbling or see cracking slopes during heavy rain, leave the area immediately—do not wait.',
      alertLevel: 'Hill & Ghat Zone Risk',
      color: AppColors.landslide,
      icon: Icons.terrain_rounded,
      warningSigns: [
        'New cracks in plaster, foundations, retaining walls, or hillside roads',
        'Tilting electric poles, leaning trees, or fences shifting downhill',
        'Sudden trickling or muddy water bursting out of dry slopes',
        'Faint rumbling, snapping tree roots, or small pebbles rolling down',
      ],
      beforeSteps: [
        SafetyStep(
          title: 'Observe Slope & Drainage Health',
          detail:
              'Keep hillside drains clear of plastic/debris so rainwater flows safely away instead of soaking soil behind walls.',
          icon: Icons.water_damage_rounded,
        ),
        SafetyStep(
          title: 'Avoid High-Risk Construction',
          detail:
              'Never build or camp directly beneath steep vertical cut slopes, loose boulders, or natural stream channels.',
          icon: Icons.wrong_location_rounded,
        ),
        SafetyStep(
          title: 'Prepare an Emergency Evacuation Route',
          detail:
              'Identify elevated stable ground perpendicular to the slope path and keep a stocked Go-Bag near the exit.',
          icon: Icons.route_rounded,
        ),
        SafetyStep(
          title: 'Watch Cumulative Rainfall Alerts',
          detail:
              'Days of steady rain saturate hill soil even after skies clear—stay alert to IMD & district landslide advisories.',
          icon: Icons.cloud_queue_rounded,
        ),
      ],
      duringSteps: [
        SafetyStep(
          title: 'Move Quickly Away From Path',
          detail:
              'Run perpendicular (sideways) away from the slide path toward higher, stable ground rather than downhill ahead of debris.',
          icon: Icons.directions_run_rounded,
        ),
        SafetyStep(
          title: 'While Driving on Ghat Roads',
          detail:
              'Watch for collapsed pavements, falling gravel, or muddy water across roads. Stay alert and avoid parking beside cliff walls.',
          icon: Icons.car_crash_rounded,
        ),
        SafetyStep(
          title: 'If Escape Is Impossible',
          detail:
              'Curl into a tight ball, protect your head and neck with your arms, and shelter beneath the sturdiest structure nearby.',
          icon: Icons.shield_rounded,
        ),
        SafetyStep(
          title: 'Alert Neighbours & Authorities',
          detail:
              'If safe, warn nearby households downslope and notify district control room (1077) or emergency number (112).',
          icon: Icons.notifications_active_rounded,
        ),
      ],
      afterSteps: [
        SafetyStep(
          title: 'Stay Away From the Slide Zone',
          detail:
              'Additional landslides often follow the first slide due to loosened soil and blocked streams.',
          icon: Icons.do_not_disturb_on_rounded,
        ),
        SafetyStep(
          title: 'Report Injured or Trapped People',
          detail:
              'Guide trained NDRF/fire rescuers toward last-seen locations without climbing onto unstable debris yourself.',
          icon: Icons.support_agent_rounded,
        ),
        SafetyStep(
          title: 'Check Broken Utilities & Water Lines',
          detail:
              'Report ruptured gas lines, snapped cables, and blocked river channels that could cause sudden flash floods.',
          icon: Icons.build_rounded,
        ),
        SafetyStep(
          title: 'Replant & Stabilize After Clearance',
          detail:
              'Work with local authorities to restore retaining walls, proper drainage channels, and deep-rooted native vegetation.',
          icon: Icons.eco_rounded,
        ),
      ],
      dos: [
        'Act immediately on unusual rumbling or cracking hillside sounds.',
        'Carry a torch and rain gear when travelling in hilly zones during monsoon.',
        'Report leaning retaining walls or road cracks to local authorities.',
        'Keep windows open slightly if staying near hills during heavy rain to hear alerts.',
      ],
      donts: [
        'Do not sleep on the downhill side of a cracked retaining wall.',
        'Do not stop on mountain curves to click photos of falling rocks.',
        'Do not try to cross fresh mudslides or blocked streams on foot.',
        'Do not assume clear weather removes risk immediately after heavy rains.',
      ],
      examples: [
        PracticalExample(
          scenario: 'While staying near a hillside during monsoon, doors suddenly jam shut and a new crack appears along the wall.',
          safeAction: 'Evacuate immediately with your Go-Bag to a sturdy shelter on flat, stable ground and report the sign to 1077.',
          whyItWorks:
              'Jamming doors and sudden cracks indicate the foundation soil beneath the building is already shifting.',
        ),
        PracticalExample(
          scenario: 'You are driving along a hill road and notice small stones bouncing onto the asphalt alongside muddy runoff.',
          safeAction: 'Do not drive underneath the slope. Safely reverse or pull far away from the rock face and notify traffic/emergency officials.',
          whyItWorks:
              'Small falling rocks and sudden muddy seepage often precede a major boulder or debris slide by seconds to minutes.',
        ),
      ],
      keyTakeaways: [
        'New cracks, tilting poles, and muddy springs are classic warning signs.',
        'Escape sideways out of a landslide\'s path—never try to outrun it straight downhill.',
        'Secondary slides frequently follow the first—stay away from debris.',
        'Blocked drains dramatically increase slope failure risk during monsoons.',
      ],
    ),
  ];

  static DisasterGuide getById(String id) {
    return guides.firstWhere(
      (g) => g.id == id,
      orElse: () => guides.first,
    );
  }
}
