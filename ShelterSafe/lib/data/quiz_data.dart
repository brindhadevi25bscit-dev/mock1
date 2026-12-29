import '../models/app_models.dart';

class QuizData {
  QuizData._();

  static const List<String> categories = [
    'All Topics',
    'Shelters',
    'Flood',
    'Earthquake',
    'Cyclone',
    'Fire',
    'Landslide',
  ];

  static const List<QuizQuestion> questions = [
    // SHELTERS & PREPAREDNESS (6)
    QuizQuestion(
      id: 'q_sh_1',
      category: 'Shelters',
      question:
          'What is the recommended minimum drinking water supply per person per day in an emergency kit?',
      options: ['1 litre', '2 litres', '4 litres', '10 litres'],
      correctIndex: 2,
      explanation:
          'NDMA guidelines recommend at least 4 litres of safe drinking water per person per day to sustain a household for 72 hours.',
    ),
    QuizQuestion(
      id: 'q_sh_2',
      category: 'Shelters',
      question:
          'What is the very first thing you should do upon arriving at an official emergency shelter?',
      options: [
        'Plug all chargers into one socket',
        'Register your family members at the entry help desk',
        'Light a candle near your bedding',
        'Leave your bag unattended near the gate',
      ],
      correctIndex: 1,
      explanation:
          'Registration helps authorities track capacity, prioritize medical aid, and coordinate family reunification if anyone is separated.',
    ),
    QuizQuestion(
      id: 'q_sh_3',
      category: 'Shelters',
      question:
          'Why should emergency kits always include small-denomination cash?',
      options: [
        'Cash expires slower than coins',
        'ATMs and UPI digital networks may fail during power or network outages',
        'Shelters charge entry fees',
        'Cards cannot be kept inside waterproof pouches',
      ],
      correctIndex: 1,
      explanation:
          'Disasters frequently disrupt electricity and cellular towers, temporarily disabling ATMs and online payments.',
    ),
    QuizQuestion(
      id: 'q_sh_4',
      category: 'Shelters',
      question:
          'Which emergency number in India integrates Police, Fire, Ambulance, and Disaster response nationwide?',
      options: ['191', '112', '144', '123'],
      correctIndex: 1,
      explanation:
          '112 is India\'s unified Emergency Response Support System (ERSS) helpline operational across the country.',
    ),
    QuizQuestion(
      id: 'q_sh_5',
      category: 'Shelters',
      question:
          'Which of the following is NOT allowed inside shared indoor emergency shelter rooms?',
      options: [
        'Carrying a sealed water bottle',
        'Keeping prescription medicines close',
        'Lighting open flames, stoves, or candles',
        'Reporting fever to the medical desk',
      ],
      correctIndex: 2,
      explanation:
          'Open flames inside crowded shelter rooms create severe fire and smoke inhalation risks. Use battery torches instead.',
    ),
    QuizQuestion(
      id: 'q_sh_6',
      category: 'Shelters',
      question:
          'How often should you review and refresh the supplies inside your family Go-Bag?',
      options: ['Every 5 years', 'Every 6 months', 'Only after a disaster', 'Never'],
      correctIndex: 1,
      explanation:
          'Checking every 6 months keeps medicines, dry foods, batteries, clothing sizes, and contact numbers fresh and accurate.',
    ),

    // FLOOD (6)
    QuizQuestion(
      id: 'q_fl_1',
      category: 'Flood',
      question:
          'How little fast-moving floodwater can knock an adult off their feet?',
      options: ['15 cm (6 inches)', '90 cm (3 feet)', '150 cm (5 feet)', '2 metres'],
      correctIndex: 0,
      explanation:
          'Just 15 cm (6 inches) of swiftly moving water exerts enough force to sweep an adult off their feet.',
    ),
    QuizQuestion(
      id: 'q_fl_2',
      category: 'Flood',
      question:
          'What should you do if floodwater is about to enter your ground-floor living room?',
      options: [
        'Switch on all fans to dry the floor',
        'Turn off the main electricity breaker and LPG valve before moving higher',
        'Wait inside the basement until rain stops',
        'Walk through the drain to clear it',
      ],
      correctIndex: 1,
      explanation:
          'Cutting power and gas before water reaches switches prevents fatal electrocution and gas leaks.',
    ),
    QuizQuestion(
      id: 'q_fl_3',
      category: 'Flood',
      question:
          'Why is walking through murky street floodwater extremely dangerous even if it looks shallow?',
      options: [
        'It only ruins shoes',
        'It may hide open manholes, sharp debris, snakes, sewage, and live cables',
        'Water slows down cellphones',
        'Shoes dissolve in rain',
      ],
      correctIndex: 1,
      explanation:
          'Invisible hazards beneath turbid floodwater cause injuries, drowning, electrocution, and severe infections.',
    ),
    QuizQuestion(
      id: 'q_fl_4',
      category: 'Flood',
      question:
          'How should you make drinking water safe immediately after a flood?',
      options: [
        'Let it sit in a bucket for 5 minutes',
        'Add sugar and salt',
        'Boil it for at least 1 minute or use water purification tablets',
        'Strain it only through a cloth',
      ],
      correctIndex: 2,
      explanation:
          'Floodwater commonly carries harmful bacteria and sewage. Boiling or chemical purification kills pathogens.',
    ),
    QuizQuestion(
      id: 'q_fl_5',
      category: 'Flood',
      question:
          'What does the safety slogan "Turn Around, Don\'t Drown" mean?',
      options: [
        'Turn off the tap when brushing',
        'Never walk or drive through flooded roads—choose higher alternate routes',
        'Swim back against the river current',
        'Park vehicles inside underpasses',
      ],
      correctIndex: 1,
      explanation:
          'Most flood fatalities occur when people underestimate water depth and attempt to cross submerged roads.',
    ),
    QuizQuestion(
      id: 'q_fl_6',
      category: 'Flood',
      question:
          'Before returning home after floodwaters recede, what should you check before restoring electricity?',
      options: [
        'Whether the TV turns on right away',
        'Have a qualified electrician inspect all wet wiring and outlets',
        'Pour warm water on switches',
        'Use a wet extension board first',
      ],
      correctIndex: 1,
      explanation:
          'Moisture inside switches and appliances can cause lethal shock or short-circuit fires.',
    ),

    // EARTHQUAKE (6)
    QuizQuestion(
      id: 'q_eq_1',
      category: 'Earthquake',
      question:
          'What is the safest immediate action when you are indoors during an earthquake?',
      options: [
        'Run quickly to the elevator',
        'Stand on the balcony to see outside',
        'Drop, Cover, and Hold On under a sturdy table or desk',
        'Jump near large glass windows',
      ],
      correctIndex: 2,
      explanation:
          'Most earthquake injuries are caused by falling objects and glass. Taking cover beneath sturdy furniture shields your head and neck.',
    ),
    QuizQuestion(
      id: 'q_eq_2',
      category: 'Earthquake',
      question:
          'If you are outdoors when strong shaking starts, where should you move?',
      options: [
        'Directly under a tall tree',
        'Beside a building glass facade',
        'Into a clear open space away from buildings, poles, and flyovers',
        'Beneath an overhead power cable',
      ],
      correctIndex: 2,
      explanation:
          'Falling facades, bricks, trees, and snapped wires pose major dangers near built-up edges.',
    ),
    QuizQuestion(
      id: 'q_eq_3',
      category: 'Earthquake',
      question:
          'Why should you send SMS texts instead of making voice calls right after a major quake?',
      options: [
        'Texts travel faster than radio waves',
        'To keep voice networks free for urgent rescue and emergency calls',
        'Calling drains the phone speaker',
        'SMS automatically alerts fire trucks',
      ],
      correctIndex: 1,
      explanation:
          'SMS uses minimal network bandwidth and goes through even when voice circuits are congested with panic calls.',
    ),
    QuizQuestion(
      id: 'q_eq_4',
      category: 'Earthquake',
      question:
          'If you smell cooking gas right after an earthquake, which action is SAFE?',
      options: [
        'Strike a match to locate the leak',
        'Switch on the exhaust fan immediately',
        'Do NOT light flames or switches; open windows, shut valve, and exit',
        'Use a lighter near the pipe joint',
      ],
      correctIndex: 2,
      explanation:
          'Even a tiny spark from a wall switch can ignite leaked LPG gas.',
    ),
    QuizQuestion(
      id: 'q_eq_5',
      category: 'Earthquake',
      question:
          'After the main shaking ends, why must you stay alert for aftershocks?',
      options: [
        'Aftershocks only happen in deserts',
        'Secondary tremors can collapse already weakened walls and roofs',
        'Aftershocks stop electricity permanently',
        'They never occur more than once',
      ],
      correctIndex: 1,
      explanation:
          'Damaged structures can lose stability during follow-up tremors minutes, hours, or days later.',
    ),
    QuizQuestion(
      id: 'q_eq_6',
      category: 'Earthquake',
      question:
          'If you are in a coastal area and feel a strong, long-lasting earthquake, what extra hazard should you prepare for?',
      options: ['Forest fire', 'Tsunami—move promptly to higher ground', 'Hailstorm', 'Drought'],
      correctIndex: 1,
      explanation:
          'Strong undersea earthquakes can trigger tsunamis; moving inland and uphill right away is essential.',
    ),

    // CYCLONE (6)
    QuizQuestion(
      id: 'q_cy_1',
      category: 'Cyclone',
      question:
          'What does a sudden calm period with lighter winds during an active cyclone usually mean?',
      options: [
        'The cyclone is completely gone—go sightseeing',
        'You may be inside the eye of the cyclone; violent winds will resume shortly',
        'It is safe to sail fishing boats',
        'Trees are safe to climb',
      ],
      correctIndex: 1,
      explanation:
          'The eye of a cyclone is temporarily calm, but the opposite eyewall soon strikes with intense winds from the reverse direction.',
    ),
    QuizQuestion(
      id: 'q_cy_2',
      category: 'Cyclone',
      question:
          'Which type of room inside your home offers the safest refuge during strong cyclone winds?',
      options: [
        'Room with wide glass balcony doors',
        'Interior windowless room on a sturdy lower floor',
        'Outdoor terrace shed',
        'Wooden attic under tin sheets',
      ],
      correctIndex: 1,
      explanation:
          'Interior rooms away from windows protect occupants from shattered glass and flying windborne debris.',
    ),
    QuizQuestion(
      id: 'q_cy_3',
      category: 'Cyclone',
      question:
          'What should families with pets or livestock do before a severe cyclone hits?',
      options: [
        'Tie them tightly beside metal sheds',
        'Keep them untied/secured in safe elevated enclosures so they are not trapped by floods',
        'Leave them near the beach',
        'Lock them in flooded basements',
      ],
      correctIndex: 1,
      explanation:
          'Tied animals drown quickly during sudden storm surges or get crushed under collapsing sheds.',
    ),
    QuizQuestion(
      id: 'q_cy_4',
      category: 'Cyclone',
      question:
          'Which device keeps working for official disaster updates when mobile towers lose power during a cyclone?',
      options: [
        'Wi-Fi smart TV',
        'Battery-powered or hand-crank radio',
        'Desktop computer',
        'Bluetooth speaker without phone',
      ],
      correctIndex: 1,
      explanation:
          'AM/FM radio broadcasts from official emergency stations reach wide areas even during cellular and power outages.',
    ),
    QuizQuestion(
      id: 'q_cy_5',
      category: 'Cyclone',
      question:
          'How should you treat downed electrical cables on the road after a cyclone passes?',
      options: [
        'Move them aside with a wet stick',
        'Assume every fallen wire is live and keep a safe distance',
        'Walk quickly over them in rubber flip-flops',
        'Park scooters over them',
      ],
      correctIndex: 1,
      explanation:
          'Fallen lines can remain energized or back-feed from generators; report them immediately to 112 or the electricity board.',
    ),
    QuizQuestion(
      id: 'q_cy_6',
      category: 'Cyclone',
      question:
          'What is a coastal storm surge?',
      options: [
        'Gentle morning sea breeze',
        'Abnormal rise in seawater pushed violently inland by cyclone winds',
        'Low tide during summer',
        'Indoor water pipe leak',
      ],
      correctIndex: 1,
      explanation:
          'Storm surges are one of the deadliest parts of a cyclone, rapidly flooding low-lying coastal settlements.',
    ),

    // FIRE (6)
    QuizQuestion(
      id: 'q_fi_1',
      category: 'Fire',
      question:
          'If your clothing catches fire, what is the correct immediate response?',
      options: [
        'Run rapidly toward the nearest fan',
        'Stop, Drop to the ground, cover face, and Roll to smother flames',
        'Jump onto a sofa cushion',
        'Wave your arms overhead',
      ],
      correctIndex: 1,
      explanation:
          'Running fans the flames with oxygen; Stop, Drop, and Roll cuts off oxygen and extinguishes burning fabric.',
    ),
    QuizQuestion(
      id: 'q_fi_2',
      category: 'Fire',
      question:
          'Why should you crawl low on hands and knees in a smoke-filled corridor?',
      options: [
        'Floors feel warmer',
        'Smoke and toxic gases rise, leaving cleaner and cooler air closer to the floor',
        'It makes doors easier to unlock',
        'Elevators stop lower',
      ],
      correctIndex: 1,
      explanation:
          'Toxic fumes and intense heat rise first toward the ceiling; staying low helps protect your lungs and vision.',
    ),
    QuizQuestion(
      id: 'q_fi_3',
      category: 'Fire',
      question:
          'How should you handle a cooking-oil pan fire on a kitchen stove?',
      options: [
        'Pour a bucket of cold water onto the pan',
        'Turn off the gas if safe and slide a tight metal lid over the pan',
        'Blow air on the flames',
        'Carry the flaming pan across the room',
      ],
      correctIndex: 1,
      explanation:
          'Water turns instantly to steam inside hot oil, causing a fireball. A metal lid safely cuts off oxygen.',
    ),
    QuizQuestion(
      id: 'q_fi_4',
      category: 'Fire',
      question:
          'What does the "PASS" acronym stand for when using a fire extinguisher?',
      options: [
        'Push, Aim, Spray, Stop',
        'Pull pin, Aim at base, Squeeze lever, Sweep side to side',
        'Press, Alert, Shake, Stand',
        'Point, Activate, Soak, Step back',
      ],
      correctIndex: 1,
      explanation:
          'Aiming at the base of the fire cuts off the fuel source effectively while sweeping covers the burning surface.',
    ),
    QuizQuestion(
      id: 'q_fi_5',
      category: 'Fire',
      question:
          'Which India emergency shortcode connects directly to Fire & Rescue Services?',
      options: ['101', '104', '139', '181'],
      correctIndex: 0,
      explanation:
          '101 is the dedicated Fire & Rescue helpline in India (also reachable via unified emergency number 112).',
    ),
    QuizQuestion(
      id: 'q_fi_6',
      category: 'Fire',
      question:
          'What is the proper immediate first aid for a minor skin burn?',
      options: [
        'Apply butter or toothpaste',
        'Hold under cool running tap water for 10–15 minutes',
        'Burst any blisters immediately',
        'Press raw ice directly onto the skin',
      ],
      correctIndex: 1,
      explanation:
          'Cool running water removes retained heat cleanly. Greasy pastes trap heat and raise infection risk.',
    ),

    // LANDSLIDE (6)
    QuizQuestion(
      id: 'q_la_1',
      category: 'Landslide',
      question:
          'Which of these is a classic early warning sign of an impending landslide?',
      options: [
        'New cracks in retaining walls, tilting trees, and sudden muddy slope springs',
        'Cool evening breeze',
        'Clear sunny skies after a dry month',
        'Birds singing near parks',
      ],
      correctIndex: 0,
      explanation:
          'Structural cracks, leaning poles/trees, and unexpected water seepage indicate shifting, waterlogged soil.',
    ),
    QuizQuestion(
      id: 'q_la_2',
      category: 'Landslide',
      question:
          'If a landslide or debris flow suddenly begins moving toward you, which direction should you move?',
      options: [
        'Straight downhill ahead of the mud',
        'Quickly sideways (perpendicular) out of the path toward stable higher ground',
        'Walk into the stream channel',
        'Stop to record a video',
      ],
      correctIndex: 1,
      explanation:
          'Debris flows move rapidly downhill along gullies; moving sideways reaches higher stable ground fastest.',
    ),
    QuizQuestion(
      id: 'q_la_3',
      category: 'Landslide',
      question:
          'Why should you stay away from a landslide site immediately after the first slide stops?',
      options: [
        'Secondary slides frequently follow loosened soil and blocked streams',
        'Rescue drones block the sky',
        'Rain always turns into snow',
        'It harms nearby crops only',
      ],
      correctIndex: 0,
      explanation:
          'The remaining slope is often unstable and can collapse again with little warning.',
    ),
    QuizQuestion(
      id: 'q_la_4',
      category: 'Landslide',
      question:
          'How do blocked hillside drains increase landslide risk during monsoons?',
      options: [
        'They reflect sunlight',
        'Trapped rainwater saturates the soil, adding weight and lowering slope strength',
        'They cool down asphalt',
        'They stop wind gusts',
      ],
      correctIndex: 1,
      explanation:
          'Proper drainage keeps rainwater flowing safely away rather than pooling behind retaining walls.',
    ),
    QuizQuestion(
      id: 'q_la_5',
      category: 'Landslide',
      question:
          'If escape is impossible during a sudden landslide, what should you do?',
      options: [
        'Stand beside tall glass windows',
        'Curl into a tight ball protecting your head and neck under sturdy shelter',
        'Lie flat in the middle of the road',
        'Run directly toward falling rocks',
      ],
      correctIndex: 1,
      explanation:
          'Protecting your head and torso reduces trauma from rolling rocks and debris.',
    ),
    QuizQuestion(
      id: 'q_la_6',
      category: 'Landslide',
      question:
          'Which helpline connects to District Disaster Management Authority (DDMA) control rooms across many Indian states?',
      options: ['1077', '1090', '1930', '14567'],
      correctIndex: 0,
      explanation:
          '1077 is widely used as the District Emergency Operations Centre / DDMA disaster reporting helpline.',
    ),
  ];

  static List<QuizQuestion> getQuestionsForCategory(String category) {
    if (category == 'All Topics') {
      return List<QuizQuestion>.from(questions);
    }
    return questions.where((q) => q.category == category).toList();
  }
}
