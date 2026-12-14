import '../../data/models/project.dart';

const projects = [
  Project(
    slug: 'agrihope',
    name: "AgriHope",
    category: 'AI',
    description:
        "AgriHope brings crop recommendations, soil analysis and plant disease detection into one desktop app. Farmers can compare model predictions with live sensor readings and weather forecasts.",
    tags: [
      "Flutter Desktop",
      "AI Models",
      "IoT Hardware",
      "Chatbot",
      "Weather API",
    ],
    features: [
      "AI Crop & Soil health diagnosis",
      "Real-time IoT sensors telemetry",
      "Interactive AI farming assistant chatbot",
      "Live weather forecasts & irrigation alerts",
    ],
    repository: 'https://github.com/tanany1/agri_hope',
    cover: (
      caption: 'Combine crop predictions with live soil readings.',
      label: 'AI / DESKTOP',
      order: 2,
    ),
  ),
  Project(
    slug: 'talabat-tap-match',
    name: "Talabat Tap & Match",
    category: 'Interactive',
    description:
        "A timed matching game for a Talabat Egypt campaign. Players flip cards to find pairs while the desktop app tracks scores and rewards.",
    tags: [
      "Flutter Desktop",
      "Interactive Game",
      "Talabat Campaign",
      "Animations",
    ],
    features: [
      "Real-time timer and scoring engine",
      "Animated card flips",
      "Interactive brand marketing touchpoint",
      "High-score leaderboard integration",
    ],
    repository: 'https://github.com/tanany1/talabat_tab_match',
    cover: (
      caption: 'Match pairs against the clock to earn rewards.',
      label: 'GAME / DESKTOP',
      order: 3,
    ),
  ),
  Project(
    slug: 'booth-usher-app',
    name: "Booth Usher App",
    category: 'IoT & Hardware',
    description:
        "Event staff tap attendee cards to check balances, award points and redeem prizes. The app caches updates when connectivity drops.",
    tags: [
      "Flutter Mobile",
      "NFC Tech",
      "Event Operations",
      "Real-time Points",
    ],
    features: [
      "Instant NFC tag read/write protocol",
      "Fast attendee balance management",
      "Offline fallback caching",
      "Cloud synchronization dashboard",
    ],
    repository: 'https://github.com/tanany1/booth_usher',
    cover: (
      caption: 'Scan event passes, track points and redeem prizes.',
      label: 'NFC / MOBILE',
      order: 1,
    ),
  ),
  Project(
    slug: 'neuro-balance',
    name: "Neuro Balance",
    category: 'Healthcare',
    description:
        "A mobile companion for people living with multiple sclerosis. It keeps symptom logs, medication reminders, doctor conversations and physical therapy videos together.",
    tags: [
      "Flutter Mobile",
      "Healthcare",
      "Doctor Chat",
      "Firebase",
      "Clean Arch",
    ],
    features: [
      "Symptom log & health trend visualization",
      "Medication reminder push notifications",
      "Direct doctor consultation chat",
      "Curated physical therapy video library",
    ],
    repository: 'https://github.com/tanany1/neuro_balance',
    cover: (
      caption: 'Log symptoms and follow a treatment schedule.',
      label: 'HEALTHCARE / MOBILE',
      order: 4,
    ),
  ),
  Project(
    slug: 'dr-buzzy',
    name: "Dr. Buzzy",
    category: 'Healthcare',
    description:
        "An educational app for children aged five to ten. Animated stories and short games introduce nutrition, diabetes and everyday health habits.",
    tags: [
      "Flutter Mobile",
      "Pediatric Health",
      "Gamification",
      "Interactive UI",
    ],
    features: [
      "Kid-friendly animated character illustrations",
      "Educational interactive story modules",
      "Healthy nutrition mini-games",
      "Parental progress dashboard",
    ],
    repository: 'https://github.com/tanany1/dr_buzzy',
  ),
  Project(
    slug: 'smart-farming-iot',
    name: "Smart Farming IoT",
    category: 'IoT & Hardware',
    description:
        "A Flutter dashboard displays soil moisture and temperature from ESP32 sensors. Users can check irrigation history and switch pumps remotely.",
    tags: [
      "Flutter Mobile",
      "IoT Sensors",
      "Firebase Realtime",
      "Hardware Control",
    ],
    features: [
      "Realtime Firebase DB sensor streaming",
      "Automated & manual pump relay triggers",
      "Soil moisture threshold alerts",
      "Historical environmental graph charts",
    ],
    repository: 'https://github.com/tanany1/smart_farming',
  ),
  Project(
    slug: 'smart-garden',
    name: "Smart Garden",
    category: 'IoT & Hardware',
    description:
        "A mobile control panel schedules watering and sends valve commands through Firebase Realtime Database.",
    tags: [
      "Flutter Mobile",
      "Hardware Integration",
      "Firebase Console",
      "Automation",
    ],
    features: [
      "One-touch valve control",
      "Scheduled watering automation",
      "Live system status heartbeat",
    ],
    repository: 'https://github.com/tanany1/smart_farming',
  ),
  Project(
    slug: 'nfc-manager-pro',
    name: "NFC Manager Pro",
    category: 'IoT & Hardware',
    description:
        "An NFC utility reads and writes card data, inspects tag capacity and saves payloads for repeated use.",
    tags: ["Flutter Mobile", "NFC Protocols", "NDEF Records", "Hardware"],
    features: [
      "NDEF text, URL, and raw payload writing",
      "Tag lock and memory inspection",
      "Saved tag history repository",
    ],
    repository: 'https://github.com/tanany1/nfc',
  ),
  Project(
    slug: 'pregnancy-companion',
    name: "Pregnancy Companion",
    category: 'Healthcare',
    description:
        "A pregnancy journal organizes milestones, trimester information and tracking tools by week.",
    tags: [
      "Flutter Mobile",
      "Maternal Health",
      "Trimester Guide",
      "Medication Safety",
    ],
    features: [
      "Week-by-week baby growth graphics",
      "Medication directory search",
      "Kick counter and contraction timer",
    ],
    repository: 'https://github.com/tanany1/pregnancy',
  ),
  Project(
    slug: 'vitalogy-supplement-guide',
    name: "Vitalogy Supplement Guide",
    category: 'Healthcare',
    description:
        "A reference app lets users browse vitamins and minerals, explore food sources and build a personal list.",
    tags: [
      "Flutter Mobile",
      "Vitamins & Minerals",
      "Health Advice",
      "REST API",
    ],
    features: [
      "Interactive questionnaire",
      "Searchable supplement directory",
      "Daily planning view",
    ],
    repository: 'https://github.com/tanany1/vitamin',
  ),
  Project(
    slug: 'sugar-pop-diabetes-log',
    name: "Sugar Pop Diabetes Log",
    category: 'Healthcare',
    description:
        "A mobile log keeps glucose readings, meals and insulin entries together. Users can review trends and export a report.",
    tags: [
      "Flutter Mobile",
      "Glucose Tracking",
      "Health Analytics",
      "Local DB",
    ],
    features: [
      "Meal-tagged glucose logging (pre/post)",
      "Visual blood sugar trend graphs",
      "PDF report export for doctors",
    ],
    repository: 'https://github.com/tanany1/Sugar_pop',
  ),
  Project(
    slug: 'talabat-vending-machine',
    name: "Talabat Vending Machine",
    category: 'Interactive',
    description:
        "A touchscreen quiz connects to a physical vending machine. Winning a timed round triggers a prize dispenser.",
    tags: [
      "Flutter Desktop",
      "Vending Hardware",
      "Interactive Quiz",
      "Custom UI",
    ],
    features: [
      "Touchscreen kiosk interface design",
      "Hardware serial port dispenser trigger",
      "Dynamic quiz randomized pool",
    ],
    repository: 'https://github.com/tanany1/talabat',
  ),
  Project(
    slug: 'feastly-app',
    name: "Feastly App",
    category: 'Mobile',
    description:
        "A recipe explorer uses TheMealDB to search by ingredient, show cooking steps and save recipes for later.",
    tags: ["Flutter Mobile", "TheMealDB API", "BLoC State", "Recipe Explorer"],
    features: [
      "Ingredient and category search filters",
      "Step-by-step cooking guide with YouTube embeds",
      "Bookmark favorite recipes locally",
    ],
    repository: 'https://github.com/Galal-20/feastly',
  ),
  Project(
    slug: 'islami-app',
    name: "Islami App",
    category: 'Mobile',
    description:
        "A mobile app combines Quran audio, prayer times, morning and evening readings and a digital counter.",
    tags: ["Flutter Mobile", "Quran Audio", "Prayer Times", "Tasbeeh Counter"],
    features: [
      "Surah audio streaming and local playback",
      "Interactive electronic tasbeeh counter",
      "Daily morning and evening Azkar",
    ],
    repository: 'https://github.com/tanany1/Islami-app',
  ),
  Project(
    slug: 'todo',
    name: "Todo",
    category: 'Mobile',
    description:
        "An offline task planner uses Hive to store tasks, priorities and due dates between sessions.",
    tags: ["Flutter Mobile", "Hive DB", "CRUD Operations", "Dark Theme"],
    features: [
      "Fast persistent Hive storage",
      "Priority tagging and category grouping",
      "Due-date reminder alarms",
    ],
    repository: 'https://github.com/tanany1/ToDo-App',
  ),
  Project(
    slug: 'news-pulse-world',
    name: "News Pulse World",
    category: 'Mobile',
    description:
        "A news reader organizes stories by topic and caches articles for offline reading.",
    tags: ["Flutter Mobile", "News API", "Dio / Retrofit", "Category Filter"],
    features: [
      "Real-time news feeds with pagination",
      "In-app webview article browser",
      "Cached news for offline reading",
    ],
    repository: 'https://github.com/tanany1/news_app',
  ),
  Project(
    slug: 'movie-hub',
    name: "Movie Hub",
    category: 'Mobile',
    description:
        "A movie and television browser uses TMDB to search titles, review casts and watch trailers.",
    tags: ["Flutter Mobile", "TMDB API", "Video Trailers", "Shimmer Loading"],
    features: [
      "Dynamic movie search with debounce",
      "Cast & crew biographies",
      "Shimmer skeleton loading states",
    ],
    repository: 'https://github.com/tanany1/movie_task',
  ),
  Project(
    slug: 'talabat-partner-check-in',
    name: "Talabat Partner Check-in",
    category: 'Events',
    description:
        "Staff scan invitations, review walk-ins and confirm seating against a live table map.",
    tags: ["React", "TypeScript", "Express", "PostgreSQL"],
    features: [
      "Scan a QR invitation or record a walk-in at the gate.",
      "Review arrival status and assign a table before seating.",
      "Check the live table map for open seats and completed registrations.",
    ],
  ),
  Project(
    slug: 'interactive-led-floor',
    name: "Interactive LED Floor",
    category: 'IoT & Hardware',
    description:
        "Footstep coordinates appear on an LED floor as glowing trails against a calibration grid.",
    tags: ["ESP32", "Node.js", "WebSocket", "Canvas"],
    features: [
      "An ESP32 sends normalized coordinates over UDP.",
      "A Node.js bridge forwards each reading to the connected browser.",
      "The canvas draws a glowing marker and lets the trail fade against a calibration grid.",
    ],
  ),
  Project(
    slug: 'cairo-bites-inbox',
    name: "Cairo Bites Inbox",
    category: 'Web',
    description:
        "An event team can read and reply to messages in a shared inbox and sync records to Google Sheets.",
    tags: ["Node.js", "Express", "Socket.IO", "WhatsApp Cloud API"],
    features: [
      "Incoming WhatsApp messages appear in a shared browser inbox.",
      "Socket.IO keeps read status and replies in sync across tabs.",
      "A Google Apps Script integration sends records to a spreadsheet.",
    ],
  ),
  Project(
    slug: 'hover-album',
    name: "Hover Album",
    category: 'IoT & Hardware',
    description:
        "A visitor moves a hand over a sensor podium to turn the pages of a photo album on an LED wall.",
    tags: ["LiDAR", "Web Serial", "JavaScript"],
    features: [
      "The display arranges event photos in two-page spreads.",
      "A LiDAR sensor detects a hand hovering over either side of the podium.",
      "The album turns in the selected direction while preserving each photo’s framing.",
    ],
  ),
  Project(
    slug: 'wordpop',
    name: "WordPop",
    category: 'AI',
    description:
        "A webcam reads a row of magnetic letters and celebrates a word once the spelling stays steady.",
    tags: ["Tesseract.js", "JavaScript", "Webcam"],
    features: [
      "Choose printed notes or magnetic letters, then frame one row in the camera preview.",
      "Tesseract.js reads the letters in the browser. Camera images stay on the device.",
      "When the spelling holds steady for ten seconds, the display celebrates the word.",
    ],

    cover: (
      caption: 'Turn magnetic letters into words with a webcam.',
      label: 'CAMERA / OCR',
      order: 6,
    ),
  ),
  Project(
    slug: 'sirkil-studio',
    name: "Sirkil Studio",
    category: 'AI',
    description:
        "A shared studio generates images, voiceovers and videos with individual histories and usage reporting.",
    tags: ["Node.js", "Gemini", "Mediabunny"],
    features: [
      "Choose an image, voiceover or video workspace.",
      "Revisit previous prompts and generated media in a personal history.",
      "Compare usage by model and review estimated generation costs.",
    ],
  ),
  Project(
    slug: 'aptamil-pavilion',
    name: "Aptamil Pavilion",
    category: 'Events',
    description:
        "Staff register guests and link NFC tags that trigger personalized greetings on a separate welcome display.",
    tags: ["React", "Capacitor", "NFC", "PostgreSQL"],
    features: [
      "Staff record arrivals and register guests as separate records.",
      "Each guest receives a linked NFC tag.",
      "A separate welcome display looks up the scanned tag and greets the guest by name.",
    ],
  ),
  Project(
    slug: 'sirkil-platform',
    name: "Sirkil Platform",
    category: 'Web',
    description:
        "An operations workspace connects project approvals, team tasks and website publishing.",
    tags: ["React", "Firestore", "Google Sheets"],
    features: [
      "Organize project tasks, assignments and review stages.",
      "Keep spreadsheet workflows connected to team records.",
      "Prepare project content and control its visibility on the website.",
    ],
  ),
  Project(
    slug: 'sirkil-nfc',
    name: "Sirkil NFC",
    category: 'IoT & Hardware',
    description:
        "Teams manage client-specific NFC stickers and update the destinations behind their public links.",
    tags: ["Python", "PostgreSQL", "NFC"],
    features: [
      "Assign each sticker a public code under the correct client.",
      "Update the linked destination without rewriting the sticker.",
      "Manage active and disabled links from the administration view.",
    ],
  ),
  Project(
    slug: 'ghaselny',
    name: "Ghaselny",
    category: 'Mobile',
    description:
        "Drivers book car washes and manage subscriptions while workers track their assigned jobs.",
    tags: ["Flutter", "BLoC", "REST", "WebSockets"],
    features: [
      "Save a vehicle and service address.",
      "Select a one-time wash or a plan and schedule a visit.",
      "Follow the order from the customer and worker views.",
    ],
  ),
  Project(
    slug: 'miaad',
    name: "Miaad",
    category: 'Mobile',
    description:
        "Hosts plan events, preview invitation designs and organize guest contacts and catering.",
    tags: ["Flutter", "Firebase Auth", "Firestore", "Provider"],
    features: [
      "Create an event and organize contacts.",
      "Select an invitation design and preview the finished card.",
      "Browse catering options and revisit saved events.",
    ],
  ),
  Project(
    slug: 'blind-assist',
    name: "Blind Assist",
    category: 'Accessibility',
    description:
        "A companion app speaks bus information in Arabic or English when a connected bracelet reads a card.",
    tags: ["Flutter", "Firebase Realtime Database", "RFID", "TTS"],
    features: [
      "Listen for RFID scans from the configured bracelet through Firebase.",
      "Compare the card with stored route information and speak the result.",
      "Switch between Arabic and English or review previous alerts.",
    ],
  ),
  Project(
    slug: 'interactive-bubbles',
    name: "Interactive Bubbles",
    category: 'Interactive',
    description:
        "Visitors drag floating graphics across a fullscreen display and set off ripples.",
    tags: ["Flutter", "CustomPainter", "Window Manager"],
    features: [
      "Load the background and floating artwork into a fullscreen Flutter window.",
      "Drag a bubble to move it and push nearby shapes away.",
      "Release the bubble and watch the custom painter animate the ripples.",
    ],

    cover: (
      caption: 'Drag bubbles to send ripples across the screen.',
      label: 'FLUTTER / INSTALLATION',
      order: 5,
    ),
  ),
  Project(
    slug: 'digital-rain',
    name: "Digital Rain",
    category: 'Interactive',
    description:
        "A live camera mask reveals a visitor’s silhouette inside a field of falling particles.",
    tags: ["Flutter", "Python", "OpenCV", "MediaPipe"],
    features: [
      "A Python service segments the camera feed into a silhouette mask.",
      "The display receives PNG masks over a local WebSocket.",
      "Flutter combines the mask with falling particles and lets the operator switch cameras.",
    ],
  ),
  Project(
    slug: 'qr-studio',
    name: "QR Studio",
    category: 'Web',
    description:
        "A browser workspace creates single or batch QR codes, scans existing ones and checks their contents on the device.",
    tags: ["JavaScript", "QR encoding", "Spreadsheets"],
    features: [
      "Create a code from a single entry or import a spreadsheet for a batch.",
      "Scan codes with bundled browser libraries.",
      "Compare decoded contents with the expected data before distribution.",
    ],
  ),
  Project(
    slug: 'wall-of-commitment',
    name: "Wall of Commitment",
    category: 'Events',
    description:
        "A live wall turns form submissions into a rotating spotlight and a growing display of guest names.",
    tags: ["JavaScript", "Canvas", "Jotform"],
    features: [
      "Poll a form for new submissions and queue each unseen entry.",
      "Spotlight each guest before adding their name to the wall.",
      "Switch between a grid and floating names while preserving the current list.",
    ],
  ),
  Project(
    slug: 'skin-optimizer-ai',
    name: "Skin Optimizer AI",
    category: 'AI',
    description:
        "A camera kiosk creates a stylized portrait from a visitor’s snapshot for an event demonstration.",
    tags: ["JavaScript", "Express", "Gemini"],
    features: [
      "Capture a still from the camera with the visitor’s consent.",
      "Retake the image or submit it for creative processing through Gemini.",
      "Show the generated portrait and reset the kiosk for the next visitor.",
    ],
  ),
  Project(
    slug: 'inventory-rentals',
    name: "Inventory & Rentals",
    category: 'Desktop',
    description:
        "A desktop workspace keeps products, clients, rentals and invoices together with local storage and reporting.",
    tags: ["Flutter", "Hive", "PDF", "Excel"],
    features: [
      "Organize products, categories and customer records.",
      "Prepare invoices and track rental activity.",
      "Review stock and reports using the local Hive database.",
    ],
  ),
  Project(
    slug: 'weather-tennis',
    name: "Weather & Tennis",
    category: 'Mobile',
    description:
        "A weather app pairs current conditions with an experimental tennis recommendation screen. The prediction result is currently simulated.",
    tags: ["Flutter", "Provider", "Firebase Auth", "HTTP"],
    features: [
      "Sign in through Firebase Authentication.",
      "Load weather conditions through an HTTP service and Provider.",
      "Preview the tennis recommendation dialog using a fixed example result.",
    ],
  ),
  Project(
    slug: 'product-explorer',
    name: "Product Explorer",
    category: 'Mobile',
    description:
        "A two-column storefront fetches a product catalog and presents images, prices and ratings on compact cards.",
    tags: ["Flutter", "Dart", "HTTP", "Fake Store API"],
    features: [
      "Fetch the catalog from the Fake Store API.",
      "Parse the rating and price for each product.",
      "Handle loading, empty and error states before showing the two-column grid.",
    ],
  ),
];

final selectedProjects = projects.where((p) => p.cover != null).toList()
  ..sort((a, b) => a.cover!.order.compareTo(b.cover!.order));

final projectCategories = projects.map((p) => p.category).toSet().toList()
  ..sort();
