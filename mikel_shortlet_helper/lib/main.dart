import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MikelShortletApp());
}

// ─────────────────────────── THEME ───────────────────────────
class AppColors {
  static const primary = Color(0xFF0D47A1);
  static const secondary = Color(0xFFFF6F00);
  static const bg = Color(0xFFF4F6FA);
}

class MikelShortletApp extends StatelessWidget {
  const MikelShortletApp({super.key});
  @override
  Widget build(BuildContext ctx) => MaterialApp(
    title: "Mikel Shortlet Helper",
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    home: const HomeScreen(),
  );
}

// ─────────────────────────── HOME ───────────────────────────
class _Feat {
  final String title, sub;
  final IconData icon;
  final Color color;
  final Widget screen;
  const _Feat(this.title, this.sub, this.icon, this.color, this.screen);
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext ctx) {
    final feats = [
      _Feat(
        'Trip Cost\nEstimator',
        'Calculate stay cost',
        Icons.calculate_rounded,
        Colors.blue,
        const TripCostScreen(),
      ),
      _Feat(
        'Stay\nPlanner',
        'Plan check-in & out',
        Icons.calendar_month_rounded,
        Colors.green,
        const StayPlannerScreen(),
      ),
      _Feat(
        'Weather\nGuide',
        'Nigeria seasonal weather',
        Icons.wb_sunny_rounded,
        Colors.orange,
        const WeatherGuideScreen(),
      ),
      _Feat(
        'Packing\nChecklist',
        'Smart travel packing',
        Icons.luggage_rounded,
        Colors.purple,
        const PackingChecklistScreen(),
      ),
      _Feat(
        'Power &\nVoltage',
        'Nigeria electricity guide',
        Icons.electrical_services_rounded,
        Colors.red,
        const PowerVoltageScreen(),
      ),
      _Feat(
        'Bill\nSplitter',
        'Split bills & tips',
        Icons.receipt_long_rounded,
        Colors.teal,
        const BillSplitterScreen(),
      ),
      _Feat(
        'Checkout\nCountdown',
        'Track checkout time',
        Icons.timer_rounded,
        Colors.indigo,
        const CheckoutCountdownScreen(),
      ),
      _Feat(
        'Guest\nFeedback',
        'Rate your stay',
        Icons.star_rounded,
        Colors.amber,
        const FeedbackScreen(),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 210,
            pinned: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0A2E6E), Color(0xFF1565C0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 16),
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.apartment_rounded,
                        size: 44,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Your All-in-One Travel Companion',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(14, 16, 14, 8),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => _FeatCard(feat: feats[i]),
                childCount: feats.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.05,
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 10),
            ),
          // ),
        ],
      ),
    );
  }
}

class _FeatCard extends StatelessWidget {
  final _Feat feat;
  const _FeatCard({required this.feat});
  @override
  Widget build(BuildContext ctx) => GestureDetector(
    onTap: () =>
        Navigator.push(ctx, MaterialPageRoute(builder: (_) => feat.screen)),
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: feat.color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(feat.icon, color: feat.color, size: 30),
            ),
            const SizedBox(height: 11),
            Text(
              feat.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              feat.sub,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[500], fontSize: 11),
            ),
          ],
        ),
      ),
    ),
  );
}

// ═══════════════════════ 1. TRIP COST ESTIMATOR ═══════════════════════
class TripCostScreen extends StatefulWidget {
  const TripCostScreen({super.key});
  @override
  State<TripCostScreen> createState() => _TripCostState();
}

class _TripCostState extends State<TripCostScreen> {
  final _ctrl = TextEditingController();
  String _type = 'Studio';
  double? _total, _tip, _caution;

  final rates = const {
    'Studio': 25000.0,
    '1 Bedroom': 35000.0,
    '2 Bedroom': 55000.0,
    '3 Bedroom': 80000.0,
    'Penthouse': 120000.0,
  };

  void _calc() {
    final n = int.tryParse(_ctrl.text);
    if (n == null || n <= 0) {
      _snack('Enter a valid number of nights');
      return;
    }
    final base = rates[_type]! * n;
    setState(() {
      _tip = base * 0.05;
      _caution = rates[_type]! * 0.5;
      _total = base + _tip! + _caution!;
    });
  }

  void _snack(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext ctx) => Scaffold(
    appBar: AppBar(title: const Text('Trip Cost Estimator')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label('Apartment Type'),
          const SizedBox(height: 8),
          _dropdown(),
          const SizedBox(height: 20),
          _label('Number of Nights'),
          const SizedBox(height: 8),
          TextField(
            controller: _ctrl,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              hintText: 'e.g. 3',
              prefixIcon: const Icon(Icons.nights_stay_rounded),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _bigBtn(
            'Calculate Cost',
            Icons.calculate_rounded,
            Colors.blue,
            _calc,
          ),
          if (_total != null) ...[const SizedBox(height: 24), _resultCard()],
        ],
      ),
    ),
  );

  Widget _dropdown() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey[300]!),
      borderRadius: BorderRadius.circular(12),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: _type,
        isExpanded: true,
        items: rates.keys
            .map(
              (t) => DropdownMenuItem(
                value: t,
                child: Text('$t  —  ₦${rates[t]!.toStringAsFixed(0)}/night'),
              ),
            )
            .toList(),
        onChanged: (v) => setState(() {
          _type = v!;
          _total = null;
        }),
      ),
    ),
  );

  Widget _resultCard() {
    final n = int.parse(_ctrl.text);
    final base = rates[_type]! * n;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const Text(
            'Cost Breakdown',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 14),
          _row('Room Rate ($n night${n > 1 ? 's' : ''})', base),
          _row('Service Charge (5%)', _tip!),
          _row('Caution Fee (refundable)', _caution!),
          const Divider(color: Colors.white30, height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'TOTAL',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                '₦${_total!.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            '* Caution fee is fully refunded at checkout',
            style: TextStyle(color: Colors.white60, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _row(String l, double v) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(l, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        Text(
          '₦${v.toStringAsFixed(0)}',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ],
    ),
  );

  Widget _label(String t) => Text(
    t,
    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
  );
}

// ═══════════════════════ 2. STAY PLANNER ═══════════════════════
class StayPlannerScreen extends StatefulWidget {
  const StayPlannerScreen({super.key});
  @override
  State<StayPlannerScreen> createState() => _StayPlannerState();
}

class _StayPlannerState extends State<StayPlannerScreen> {
  DateTime? _in;
  int _nights = 1;
  DateTime? get _out => _in?.add(Duration(days: _nights));

  static const _holidays = [
    {'d': '2025-01-01', 'n': "New Year's Day"},
    {'d': '2025-03-31', 'n': 'Eid-el-Fitr'},
    {'d': '2025-04-18', 'n': 'Good Friday'},
    {'d': '2025-04-21', 'n': 'Easter Monday'},
    {'d': '2025-05-01', 'n': "Workers' Day"},
    {'d': '2025-06-06', 'n': 'Eid-el-Kabir'},
    {'d': '2025-06-12', 'n': 'Democracy Day'},
    {'d': '2025-09-04', 'n': "Maulid-un-Nabi"},
    {'d': '2025-10-01', 'n': 'National Day'},
    {'d': '2025-12-25', 'n': 'Christmas Day'},
    {'d': '2025-12-26', 'n': 'Boxing Day'},
    {'d': '2026-01-01', 'n': "New Year's Day"},
    {'d': '2026-03-20', 'n': 'Eid-el-Fitr'},
    {'d': '2026-04-03', 'n': 'Good Friday'},
    {'d': '2026-04-06', 'n': 'Easter Monday'},
    {'d': '2026-05-01', 'n': "Workers' Day"},
    {'d': '2026-05-27', 'n': 'Eid-el-Kabir'},
    {'d': '2026-06-12', 'n': 'Democracy Day'},
    {'d': '2026-10-01', 'n': 'National Day'},
    {'d': '2026-12-25', 'n': 'Christmas Day'},
    {'d': '2026-12-26', 'n': 'Boxing Day'},
  ];

  List<Map<String, String>> get _inStay {
    if (_in == null || _out == null) return [];
    return _holidays
        .where((h) {
          final d = DateTime.parse(h['d']!);
          return !d.isBefore(_in!) && !d.isAfter(_out!);
        })
        .cast<Map<String, String>>()
        .toList();
  }

  Future<void> _pickDate() async {
    final p = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 730)),
    );
    if (p != null) setState(() => _in = p);
  }

  String _fmt(DateTime d) {
    const mo = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    const wd = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${wd[d.weekday - 1]}, ${d.day} ${mo[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext ctx) => Scaffold(
    appBar: AppBar(title: const Text('Stay Planner')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _infoBanner(
            Colors.green,
            'Check-in from 2:00 PM  |  Check-out by 12:00 PM',
          ),
          const SizedBox(height: 20),
          const Text(
            'Check-in Date',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: _pickDate,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today_rounded,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    _in == null ? 'Tap to select date' : _fmt(_in!),
                    style: TextStyle(
                      color: _in == null ? Colors.grey : Colors.black,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Number of Nights',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _circleBtn(Icons.remove, () {
                if (_nights > 1) setState(() => _nights--);
              }),
              Expanded(
                child: Center(
                  child: Text(
                    '$_nights night${_nights > 1 ? 's' : ''}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              _circleBtn(Icons.add, () => setState(() => _nights++)),
            ],
          ),
          if (_in != null) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  const Text(
                    'Your Stay',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _stayTile('Check-in', _fmt(_in!), Icons.login_rounded),
                      Container(width: 1, height: 50, color: Colors.white30),
                      _stayTile('Check-out', _fmt(_out!), Icons.logout_rounded),
                    ],
                  ),
                  const Divider(color: Colors.white30, height: 24),
                  Text(
                    '$_nights night${_nights > 1 ? 's' : ''}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            if (_inStay.isNotEmpty) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.celebration_rounded,
                          color: Colors.orange[700],
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Public Holidays During Your Stay',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.orange[800],
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ..._inStay.map(
                      (h) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          children: [
                            Icon(
                              Icons.circle,
                              size: 8,
                              color: Colors.orange[400],
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${h['n']}  (${h['d']!.substring(5).replaceAll('-', '/')})',
                              style: const TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ],
      ),
    ),
  );

  Widget _stayTile(String label, String val, IconData icon) => Column(
    children: [
      Icon(icon, color: Colors.white70, size: 18),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
      const SizedBox(height: 2),
      Text(
        val,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    ],
  );

  Widget _circleBtn(IconData icon, VoidCallback fn) => GestureDetector(
    onTap: fn,
    child: Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: Colors.white),
    ),
  );
}

// ═══════════════════════ 3. WEATHER GUIDE ═══════════════════════
class WeatherGuideScreen extends StatefulWidget {
  const WeatherGuideScreen({super.key});
  @override
  State<WeatherGuideScreen> createState() => _WeatherState();
}

class _WeatherState extends State<WeatherGuideScreen> {
  int _sel = DateTime.now().month - 1;

  static final _data = [
    {
      'm': 'January',
      's': 'Harmattan (Dry)',
      't': '20–33°C',
      'h': 'Very Low',
      'r': 'None',
      'ic': Icons.air_rounded,
      'c': Colors.brown,
      'desc':
          'Cool, dusty winds from the Sahara. Expect hazy skies and very dry air. Nights can feel cold. Great for outdoor activities but pack a light jacket.',
      'tips': [
        'Pack a light jacket for cool nights',
        'Use moisturizer — air is very dry',
        'Expect dust; clean gadgets regularly',
      ],
    },
    {
      'm': 'February',
      's': 'Late Harmattan',
      't': '23–36°C',
      'h': 'Low',
      'r': 'Minimal',
      'ic': Icons.wb_sunny_rounded,
      'c': Colors.orange,
      'desc':
          'Hot and dry. Harmattan weakens. Clear skies and good visibility. One of the best months for travel and sightseeing across Nigeria.',
      'tips': [
        'Apply sunscreen daily',
        'Stay well hydrated',
        'Great for outdoor excursions',
      ],
    },
    {
      'm': 'March',
      's': 'Pre-Rainy Season',
      't': '25–38°C',
      'h': 'Moderate',
      'r': 'Occasional',
      'ic': Icons.thermostat_rounded,
      'c': Colors.deepOrange,
      'desc':
          'The hottest month of the year. Thunderstorms begin appearing in southern Nigeria. Humidity starts rising. Travel early in the day to avoid afternoon heat.',
      'tips': [
        'Light, breathable clothing only',
        'Afternoon showers possible — carry umbrella',
        'Stay indoors during peak afternoon heat',
      ],
    },
    {
      'm': 'April',
      's': 'Early Rainy Season',
      't': '24–35°C',
      'h': 'High',
      'r': 'Frequent',
      'ic': Icons.umbrella_rounded,
      'c': Colors.blue,
      'desc':
          'Rains begin in earnest in the south. Beautiful green scenery emerges. Occasional flooding in low-lying areas. Rivers fill up.',
      'tips': [
        'Pack a good raincoat',
        'Wear waterproof shoes',
        'Expect traffic delays after heavy rain',
      ],
    },
    {
      'm': 'May',
      's': 'Rainy Season',
      't': '23–33°C',
      'h': 'High',
      'r': 'Heavy',
      'ic': Icons.water_rounded,
      'c': Colors.indigo,
      'desc':
          'Heavy, frequent rainfall across most of Nigeria. Greenery is at its lush peak. Flooding can occur near rivers and low areas. Humidity is high.',
      'tips': [
        'Waterproof case for gadgets',
        'Book accommodation early',
        'Avoid flood-prone areas when it rains',
      ],
    },
    {
      'm': 'June',
      's': 'Peak Rainy Season',
      't': '22–31°C',
      'h': 'Very High',
      'r': 'Very Heavy',
      'ic': Icons.storm_rounded,
      'c': const Color(0xFF1565C0),
      'desc':
          'Peak rainfall in the south. Cooler and more humid than usual. Stunning green landscapes all around. Perfect for relaxing indoor stays.',
      'tips': [
        'Always carry an umbrella',
        'Keep travel plans flexible',
        'Great month for cozy apartment stays',
      ],
    },
    {
      'm': 'July',
      's': 'Rainy Season',
      't': '21–30°C',
      'h': 'Very High',
      'r': 'Heavy',
      'ic': Icons.cloud_rounded,
      'c': Colors.blueGrey,
      'desc':
          'August break may start late July. Rains can be intense but shorter. Cooler temperatures throughout. Some sunshine begins to return.',
      'tips': [
        'Watch local weather forecasts',
        'Road conditions may be poor after rain',
        'Perfect weather to stay in and explore locally',
      ],
    },
    {
      'm': 'August',
      's': 'August Break 🎉',
      't': '22–32°C',
      'h': 'Moderate',
      'r': 'Reduced',
      'ic': Icons.wb_cloudy_rounded,
      'c': Colors.teal,
      'desc':
          'A welcome dry spell within the rainy season. Some sunshine returns. Temperatures are mild and comfortable. Very popular travel period.',
      'tips': [
        'Great time for outdoor activities',
        'Book accommodation well in advance',
        'Mild, very comfortable temperatures',
      ],
    },
    {
      'm': 'September',
      's': 'Late Rainy Season',
      't': '22–32°C',
      'h': 'High',
      'r': 'Heavy',
      'ic': Icons.water_drop_rounded,
      'c': Colors.blue,
      'desc':
          'Second peak of rain, especially in eastern Nigeria. River basins can flood. Still lush and beautiful. Comfortable temperatures continue.',
      'tips': [
        'Stay updated on flood warnings',
        'Pack rain gear for day trips',
        'Cozy indoor weather for relaxation',
      ],
    },
    {
      'm': 'October',
      's': 'End of Rains',
      't': '23–33°C',
      'h': 'Moderate',
      'r': 'Reducing',
      'ic': Icons.wb_cloudy_rounded,
      'c': Colors.green,
      'desc':
          'Rains gradually reduce. The landscape is brilliantly green from months of rain. Temperatures begin to rise. Excellent travel weather returning.',
      'tips': [
        'Good travel weather is returning',
        'Pack for both rain and sunshine',
        'Great month to explore Nigeria',
      ],
    },
    {
      'm': 'November',
      's': 'Early Dry Season',
      't': '24–35°C',
      'h': 'Low',
      'r': 'Minimal',
      'ic': Icons.sunny_snowing,
      'c': Colors.amber,
      'desc':
          'Dry season begins. Harmattan winds start arriving from the north. Beautiful clear blue skies. Comfortable daytime temperatures with cooler evenings.',
      'tips': [
        'Excellent sightseeing weather',
        'Moisturize skin — air gets dry',
        'Light jacket useful for evenings',
      ],
    },
    {
      'm': 'December',
      's': 'Harmattan (Festive)',
      't': '20–33°C',
      'h': 'Very Low',
      'r': 'None',
      'ic': Icons.celebration_rounded,
      'c': Colors.red,
      'desc':
          'Peak festive season! Harmattan in full swing. Dry, dusty but cool. Nights can be cold. The busiest and most exciting time to visit Nigeria.',
      'tips': [
        'Book accommodation very early',
        'Pack warm clothes for cool nights',
        'Festive season — expect high demand & prices',
      ],
    },
  ];

  @override
  Widget build(BuildContext ctx) {
    final w = _data[_sel];
    final col = w['c'] as Color;
    return Scaffold(
      appBar: AppBar(title: const Text('Nigeria Weather Guide')),
      body: Column(
        children: [
          // Month tabs
          Container(
            color: AppColors.primary,
            height: 54,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              itemCount: 12,
              itemBuilder: (_, i) {
                final sel = i == _sel;
                return GestureDetector(
                  onTap: () => setState(() => _sel = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: sel ? Colors.white : Colors.white24,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      (_data[i]['m'] as String).substring(0, 3),
                      style: TextStyle(
                        color: sel ? AppColors.primary : Colors.white,
                        fontWeight: sel ? FontWeight.bold : FontWeight.normal,
                        fontSize: 13,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Header card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [col.withOpacity(0.75), col],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          w['ic'] as IconData,
                          color: Colors.white,
                          size: 56,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          w['m'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          w['s'] as String,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _wStat('🌡️ Temp', w['t'] as String),
                            _wStat('💧 Humidity', w['h'] as String),
                            _wStat('🌧️ Rain', w['r'] as String),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _card('About This Month', (w['desc'] as String), col),
                  const SizedBox(height: 12),
                  _tipsCard(w['tips'] as List, col),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _wStat(String l, String v) => Column(
    children: [
      Text(l, style: const TextStyle(color: Colors.white70, fontSize: 11)),
      const SizedBox(height: 2),
      Text(
        v,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    ],
  );

  Widget _card(String title, String body, Color col) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 8),
        Text(
          body,
          style: const TextStyle(
            height: 1.55,
            fontSize: 13,
            color: Colors.black87,
          ),
        ),
      ],
    ),
  );

  Widget _tipsCard(List tips, Color col) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Travel Tips',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 8),
        ...tips.map(
          (t) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.check_circle_rounded, color: col, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    t as String,
                    style: const TextStyle(fontSize: 13, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

// ═══════════════════════ 4. PACKING CHECKLIST ═══════════════════════
class PackingChecklistScreen extends StatefulWidget {
  const PackingChecklistScreen({super.key});
  @override
  State<PackingChecklistScreen> createState() => _PackingState();
}

class _PackingState extends State<PackingChecklistScreen> {
  String _type = 'City Break';
  bool _generated = false;
  Map<String, List<Map<String, dynamic>>> _list = {};

  static final _templates = {
    'City Break': {
      '👕 Clothing': [
        'T-shirts / tops (3–5)',
        'Trousers / jeans',
        'Underwear (extra pairs)',
        'Socks',
        'Comfortable walking shoes',
        'Light jacket or cardigan',
        'Sleepwear',
      ],
      '🧴 Toiletries': [
        'Toothbrush & toothpaste',
        'Soap / body wash',
        'Deodorant',
        'Shampoo & conditioner',
        'Moisturizer / lotion',
        'Sunscreen SPF 30+',
        'Razor & shaving kit',
      ],
      '📱 Electronics': [
        'Phone & charger',
        'Power bank (essential in Nigeria)',
        'Earphones / headphones',
        'Universal adapter',
      ],
      '📋 Documents': [
        'Valid ID (NIN / International Passport)',
        'Booking confirmation (screenshot)',
        'Cash & ATM card',
        'Emergency contacts written down',
      ],
      '💊 Health': [
        'Personal prescription medications',
        'Paracetamol / ibuprofen',
        'Hand sanitizer',
        'Insect repellent',
        'Malaria prophylaxis if needed',
      ],
    },
    'Beach Getaway': {
      '👙 Beachwear': [
        'Swimwear (at least 2 sets)',
        'Cover-up / sarong',
        'Light summer shorts & tops',
        'Flip flops',
        'Comfortable sandals',
        'Sunglasses',
        'Wide-brim sun hat',
      ],
      '🧴 Toiletries': [
        'High-SPF sunscreen (50+)',
        'After-sun lotion / aloe vera',
        'Waterproof lip balm',
        'Shampoo & conditioner',
        'Body wash & deodorant',
      ],
      '🏖️ Beach Gear': [
        'Large beach towel',
        'Waterproof dry bag',
        'Waterproof phone case',
        'Snorkeling gear (optional)',
        'Beach mat or blanket',
      ],
      '📱 Electronics': [
        'Waterproof phone case',
        'Power bank',
        'Camera or GoPro',
        'Waterproof earphones',
      ],
      '💊 Health': [
        'Sea-sickness tablets',
        'Insect repellent',
        'Antihistamine',
        'Basic first-aid kit',
      ],
    },
    'Business Trip': {
      '👔 Formal Wear': [
        'Business shirts / blouses (3+)',
        'Suit or blazer',
        'Formal trousers / skirts',
        'Dress shoes / heels',
        'Casual outfit for evenings',
        'Ties / accessories',
        'Suit travel bag',
      ],
      '💼 Work Essentials': [
        'Laptop & charger',
        'Portable mouse & keyboard',
        'Notebook & pens',
        'Business cards',
        'USB drive with presentations',
        'Meeting schedule (printed)',
      ],
      '🧴 Grooming': [
        'Full grooming kit',
        'Travel-size cologne / perfume',
        'Travel ironing spray',
        'Dental kit',
      ],
      '📋 Documents': [
        'ID / international passport',
        'Travel approval letters',
        'Hotel & flight bookings',
        'Expense forms / cards',
      ],
      '💊 Health': [
        'Vitamins & supplements',
        'Eye drops (for long travel)',
        'Headache / pain relief',
        'Stomach tablets',
      ],
    },
    'Family Trip': {
      '👨‍👩‍👧 Family Clothing': [
        'Clothes for ALL family members',
        'Extra changes for kids (double it!)',
        'Comfortable shoes for everyone',
        'Light jackets',
        'Matching outfits (optional, fun!)',
      ],
      '🧒 Kids Essentials': [
        'Diapers & wipes (pack extra)',
        'Baby food & snacks',
        'Favourite toys & books',
        'Child car seat (check rental)',
        'Baby monitor',
      ],
      '🧴 Toiletries': [
        'Baby-safe sunscreen',
        'Child-safe insect repellent',
        'Baby body wash & shampoo',
        'Adult toiletry kits',
        'Wet wipes (lots!)',
      ],
      '🎒 Bags & Gear': [
        'Kids\' backpacks',
        'Main family luggage',
        'Day bag / tote',
        'Plastic bags for dirty clothes',
        'Stroller or carrier',
      ],
      '📋 Documents': [
        'ALL family IDs',
        'Kids\' school IDs (if needed)',
        'Booking confirmations',
        'Health insurance cards',
        'Emergency contacts list',
      ],
    },
  };

  void _generate() {
    final t = _templates[_type]!;
    setState(() {
      _list = {
        for (var e in t.entries)
          e.key: e.value.map((x) => {'name': x, 'done': false}).toList(),
      };
      _generated = true;
    });
  }

  int get _total => _list.values.fold(0, (s, l) => s + l.length);
  int get _done => _list.values.fold(
    0,
    (s, l) => s + l.where((i) => i['done'] as bool).length,
  );

  @override
  Widget build(BuildContext ctx) => Scaffold(
    appBar: AppBar(title: const Text('Smart Packing Checklist')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Trip Type',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _templates.keys.map((tp) {
              final sel = _type == tp;
              return ChoiceChip(
                label: Text(tp),
                selected: sel,
                onSelected: (_) => setState(() {
                  _type = tp;
                  _generated = false;
                  _list = {};
                }),
                selectedColor: Colors.purple,
                labelStyle: TextStyle(
                  color: sel ? Colors.white : Colors.black87,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          _bigBtn(
            'Generate $_type List',
            Icons.luggage_rounded,
            Colors.purple,
            _generate,
          ),
          if (_generated) ...[
            const SizedBox(height: 18),
            _progressBar(),
            const SizedBox(height: 14),
            ..._list.entries.map((e) => _catCard(e.key, e.value)),
          ],
        ],
      ),
    ),
  );

  Widget _progressBar() => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.purple[50],
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$_done / $_total items packed',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              '${(_total > 0 ? _done / _total * 100 : 0).toStringAsFixed(0)}%',
              style: const TextStyle(
                color: Colors.purple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: _total > 0 ? _done / _total : 0,
            minHeight: 8,
            backgroundColor: Colors.purple[100],
            valueColor: const AlwaysStoppedAnimation(Colors.purple),
          ),
        ),
      ],
    ),
  );

  Widget _catCard(String cat, List<Map<String, dynamic>> items) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
          child: Text(
            cat,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ),
        ...items.asMap().entries.map(
          (e) => CheckboxListTile(
            title: Text(
              e.value['name'] as String,
              style: TextStyle(
                decoration: e.value['done'] as bool
                    ? TextDecoration.lineThrough
                    : null,
                color: e.value['done'] as bool ? Colors.grey : Colors.black87,
                fontSize: 13,
              ),
            ),
            value: e.value['done'] as bool,
            onChanged: (v) => setState(() => _list[cat]![e.key]['done'] = v!),
            controlAffinity: ListTileControlAffinity.leading,
            activeColor: Colors.purple,
            dense: true,
          ),
        ),
        const SizedBox(height: 6),
      ],
    ),
  );
}

// ═══════════════════════ 5. POWER & VOLTAGE ═══════════════════════
class PowerVoltageScreen extends StatelessWidget {
  const PowerVoltageScreen({super.key});

  @override
  Widget build(BuildContext ctx) => Scaffold(
    appBar: AppBar(title: const Text('Nigeria Power Guide')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFBF360C), Color(0xFFE64A19)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.electrical_services_rounded,
                  color: Colors.white,
                  size: 48,
                ),
                SizedBox(height: 8),
                Text(
                  'Nigeria Electricity Guide',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Sockets, voltage & practical tips for every traveler',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _sec('🔌 Socket Types', [
            _tile(
              'Type D',
              'Round 3-pin (most common in older Nigerian buildings)',
              Colors.orange,
            ),
            _tile(
              'Type G',
              'Square UK-style 3-pin (newer buildings, hotels)',
              Colors.blue,
            ),
            _tile(
              'Universal Adapter',
              'Strongly recommended — covers all scenarios',
              Colors.green,
            ),
          ]),
          const SizedBox(height: 12),
          _sec('⚡ Voltage & Frequency', [
            _tile('Voltage', '220–240V (same as UK and Europe)', Colors.purple),
            _tile(
              'Frequency',
              '50Hz (standard for West Africa)',
              Colors.indigo,
            ),
            _tile(
              'US / Canada Devices',
              'Require a 110V → 220V voltage converter',
              Colors.red,
            ),
            _tile(
              'EU / UK Devices',
              'Voltage compatible — only a socket adapter needed',
              Colors.green,
            ),
          ]),
          const SizedBox(height: 12),
          _sec('🔋 Power Supply Situation', [
            _tile(
              'Grid Power (PHCN/EKEDC)',
              'Available but intermittent — plan around outages',
              Colors.orange,
            ),
            _tile(
              'Generator Backup',
              'Most buildings run generators during outages',
              Colors.blue,
            ),
            _tile(
              'Inverter / UPS',
              'Our apartments have inverter backup for seamless power',
              Colors.green,
            ),
            _tile(
              'Solar Energy',
              'Increasingly common in newer Nigerian properties',
              Colors.amber,
            ),
          ]),
          const SizedBox(height: 12),
          _sec('💡 Essential Traveler Tips', [
            _tile(
              'Power Bank',
              'Always carry a charged power bank — non-negotiable in Nigeria',
              Colors.teal,
            ),
            _tile(
              'Surge Protector',
              'Voltage surges can damage devices; use a good surge protector',
              Colors.red,
            ),
            _tile(
              'Charge When Available',
              'Top up all devices whenever grid or generator power is on',
              Colors.green,
            ),
            _tile(
              'Check Adapter',
              'Confirm your adapter fits before you need it urgently',
              Colors.blue,
            ),
          ]),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );

  static Widget _sec(String title, List<Widget> children) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ),
        ...children,
        const SizedBox(height: 10),
      ],
    ),
  );

  static Widget _tile(String l, String v, Color col) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 10,
          height: 10,
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(color: col, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 13,
                height: 1.4,
              ),
              children: [
                TextSpan(
                  text: '$l: ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: v),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

// ═══════════════════════ 6. BILL SPLITTER ═══════════════════════
class BillSplitterScreen extends StatefulWidget {
  const BillSplitterScreen({super.key});
  @override
  State<BillSplitterScreen> createState() => _BillState();
}

class _BillState extends State<BillSplitterScreen> {
  final _ctrl = TextEditingController();
  int _ppl = 2, _tip = 10;
  double? _total, _tipAmt, _each;

  void _calc() {
    final bill = double.tryParse(_ctrl.text);
    if (bill == null || bill <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid bill amount')),
      );
      return;
    }
    setState(() {
      _tipAmt = bill * _tip / 100;
      _total = bill + _tipAmt!;
      _each = _total! / _ppl;
    });
  }

  @override
  Widget build(BuildContext ctx) => Scaffold(
    appBar: AppBar(title: const Text('Bill Splitter & Tip Calculator')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total Bill Amount (₦)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _ctrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
            ],
            decoration: InputDecoration(
              hintText: 'e.g. 15000',
              prefixIcon: const Icon(Icons.payments_rounded),
              prefixText: '₦ ',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Number of People',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _btn(Icons.remove, () {
                if (_ppl > 1)
                  setState(() {
                    _ppl--;
                    _total = null;
                  });
              }),
              Expanded(
                child: Center(
                  child: Text(
                    '$_ppl ${_ppl == 1 ? "person" : "people"}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              _btn(
                Icons.add,
                () => setState(() {
                  _ppl++;
                  _total = null;
                }),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text(
            'Tip Percentage',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [0, 5, 10, 15, 20, 25].map((t) {
              final sel = _tip == t;
              return GestureDetector(
                onTap: () => setState(() {
                  _tip = t;
                  _total = null;
                }),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: sel ? Colors.teal : Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: sel ? Colors.teal : Colors.grey[300]!,
                    ),
                  ),
                  child: Text(
                    '$t%',
                    style: TextStyle(
                      color: sel ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          _bigBtn(
            'Calculate Split',
            Icons.calculate_rounded,
            Colors.teal,
            _calc,
          ),
          if (_total != null) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF00695C), Color(0xFF00897B)],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _rStat(
                        'Bill',
                        '₦${double.parse(_ctrl.text).toStringAsFixed(0)}',
                      ),
                      _rStat('Tip ($_tip%)', '₦${_tipAmt!.toStringAsFixed(0)}'),
                      _rStat('Total', '₦${_total!.toStringAsFixed(0)}'),
                    ],
                  ),
                  const Divider(color: Colors.white30, height: 24),
                  const Text(
                    'Each Person Pays',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₦${_each!.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'split among $_ppl ${_ppl == 1 ? "person" : "people"}',
                    style: const TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    ),
  );

  Widget _btn(IconData ic, VoidCallback fn) => GestureDetector(
    onTap: fn,
    child: Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.teal,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(ic, color: Colors.white),
    ),
  );

  Widget _rStat(String l, String v) => Column(
    children: [
      Text(l, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      const SizedBox(height: 4),
      Text(
        v,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    ],
  );
}

// ═══════════════════════ 7. CHECKOUT COUNTDOWN ═══════════════════════
class CheckoutCountdownScreen extends StatefulWidget {
  const CheckoutCountdownScreen({super.key});
  @override
  State<CheckoutCountdownScreen> createState() => _CountdownState();
}

class _CountdownState extends State<CheckoutCountdownScreen> {
  TimeOfDay _time = const TimeOfDay(hour: 12, minute: 0);
  Timer? _timer;
  Duration? _remaining;
  bool _running = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _start() {
    _timer?.cancel();
    final now = DateTime.now();
    var target = DateTime(
      now.year,
      now.month,
      now.day,
      _time.hour,
      _time.minute,
    );
    if (target.isBefore(now)) target = target.add(const Duration(days: 1));
    setState(() {
      _remaining = target.difference(now);
      _running = true;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final n = DateTime.now();
      var t = DateTime(n.year, n.month, n.day, _time.hour, _time.minute);
      if (t.isBefore(n)) t = t.add(const Duration(days: 1));
      final diff = t.difference(n);
      setState(() {
        _remaining = diff.isNegative ? Duration.zero : diff;
      });
      if (diff.isNegative) {
        _timer?.cancel();
        setState(() => _running = false);
      }
    });
  }

  Future<void> _pick() async {
    final p = await showTimePicker(context: context, initialTime: _time);
    if (p != null)
      setState(() {
        _time = p;
        _running = false;
        _remaining = null;
        _timer?.cancel();
      });
  }

  Color get _col {
    if (_remaining == null) return Colors.indigo;
    if (_remaining!.inHours >= 3) return Colors.green;
    if (_remaining!.inHours >= 1) return Colors.orange;
    return Colors.red;
  }

  String get _msg {
    if (_remaining == null) return '';
    final h = _remaining!.inHours, m = _remaining!.inMinutes % 60;
    if (h >= 3) return '✅ Plenty of time — enjoy your stay!';
    if (h >= 1) return '⚠️ Start preparing to check out soon!';
    if (m >= 10) return '🔴 Time is running out — pack up now!';
    return '🚨 Almost time! Please head to the lobby!';
  }

  String _p(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext ctx) {
    final h = _remaining?.inHours ?? 0;
    final m = _remaining != null ? (_remaining!.inMinutes % 60) : 0;
    final s = _remaining != null ? (_remaining!.inSeconds % 60) : 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout Countdown')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _infoBanner(
              Colors.indigo,
              'Standard checkout: 12:00 PM noon\nLate checkout subject to availability & charges',
            ),
            const SizedBox(height: 30),
            const Text(
              'Set Checkout Time',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: _pick,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 40,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.indigo, width: 2),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  _time.format(ctx),
                  style: const TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            _bigBtn(
              _running ? 'Restart Countdown' : 'Start Countdown',
              _running ? Icons.refresh_rounded : Icons.play_arrow_rounded,
              Colors.indigo,
              _start,
            ),
            if (_remaining != null) ...[
              const SizedBox(height: 30),
              const Text(
                'Time Remaining',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _unit(_p(h), 'HRS'),
                  _colon(),
                  _unit(_p(m), 'MIN'),
                  _colon(),
                  _unit(_p(s), 'SEC'),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _col.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _msg,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: _col,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _unit(String v, String l) => Column(
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: _col,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          v,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 34,
            fontWeight: FontWeight.bold,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
      ),
      const SizedBox(height: 4),
      Text(l, style: const TextStyle(fontSize: 11, color: Colors.grey)),
    ],
  );

  Widget _colon() => Padding(
    padding: const EdgeInsets.only(bottom: 16, left: 6, right: 6),
    child: Text(
      ':',
      style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: _col),
    ),
  );
}

// ═══════════════════════ 8. GUEST FEEDBACK ═══════════════════════
class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});
  @override
  State<FeedbackScreen> createState() => _FeedbackState();
}

class _FeedbackState extends State<FeedbackScreen> {
  int _overall = 0;
  bool _submitted = false;
  final _ctrl = TextEditingController();

  final _cats = <String, int>{
    'Cleanliness': 0,
    'Comfort': 0,
    'Location': 0,
    'Value for Money': 0,
    'Staff Friendliness': 0,
    'Amenities & Facilities': 0,
  };

  final _labels = ['', 'Poor', 'Fair', 'Good', 'Very Good', 'Excellent'];

  void _submit() {
    if (_overall == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please give an overall star rating first'),
        ),
      );
      return;
    }
    setState(() => _submitted = true);
  }

  double get _avg {
    final vals = _cats.values.where((v) => v > 0);
    if (vals.isEmpty) return 0;
    return vals.reduce((a, b) => a + b) / vals.length;
  }

  @override
  Widget build(BuildContext ctx) {
    if (_submitted) return _thankYou();
    return Scaffold(
      appBar: AppBar(title: const Text('Guest Feedback')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall stars
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFF57F17), Color(0xFFFFA000)],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  const Text(
                    'How was your overall experience?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (i) => GestureDetector(
                        onTap: () => setState(() => _overall = i + 1),
                        child: Icon(
                          i < _overall
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          color: Colors.white,
                          size: 46,
                        ),
                      ),
                    ),
                  ),
                  if (_overall > 0) ...[
                    const SizedBox(height: 8),
                    Text(
                      _labels[_overall],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Rate Each Category',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Column(
                children: _cats.keys
                    .map(
                      (cat) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 150,
                              child: Text(
                                cat,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            ...List.generate(
                              5,
                              (i) => GestureDetector(
                                onTap: () => setState(() => _cats[cat] = i + 1),
                                child: Icon(
                                  i < _cats[cat]!
                                      ? Icons.star_rounded
                                      : Icons.star_outline_rounded,
                                  color: Colors.amber,
                                  size: 28,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Additional Comments (Optional)',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _ctrl,
              maxLines: 4,
              decoration: InputDecoration(
                hintText:
                    'Tell us about your experience — what did you love? What can we improve?',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _bigBtn(
              'Submit Feedback',
              Icons.send_rounded,
              Colors.amber[700]!,
              _submit,
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Your feedback is stored on this device only.',
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _thankYou() => Scaffold(
    appBar: AppBar(title: const Text('Thank You!')),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.amber[50],
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                color: Colors.amber,
                size: 64,
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Thank You for Your Feedback!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              'Overall Rating: $_overall / 5  ${["", "⭐", "⭐⭐", "⭐⭐⭐", "⭐⭐⭐⭐", "⭐⭐⭐⭐⭐"][_overall]}',
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            if (_avg > 0) ...[
              const SizedBox(height: 4),
              Text(
                'Average Category Score: ${_avg.toStringAsFixed(1)} / 5',
                style: const TextStyle(color: Colors.grey),
              ),
            ],
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.amber[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.amber[200]!),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.apartment_rounded,
                    color: Colors.amber,
                    size: 32,
                  ),
                  const SizedBox(height: 8),
                  const SizedBox(height: 4),
                  const Text(
                    "Mikelshortlet Apartments",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                ],
              ),
            ),
            const SizedBox(height: 22),
            OutlinedButton.icon(
              onPressed: () => setState(() {
                _submitted = false;
                _overall = 0;
                _ctrl.clear();
                for (var k in _cats.keys) _cats[k] = 0;
              }),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Submit Another Response'),
            ),
          ],
        ),
      ),
    ),
  );
}

// ═══════════════════════ SHARED HELPERS ═══════════════════════
Widget _bigBtn(String label, IconData icon, Color color, VoidCallback fn) =>
    SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: fn,
        icon: Icon(icon),
        label: Text(
          label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
      ),
    );

Widget _infoBanner(Color color, String msg) => Container(
  padding: const EdgeInsets.all(14),
  decoration: BoxDecoration(
    color: color.withOpacity(0.08),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: color.withOpacity(0.25)),
  ),
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(Icons.info_outline_rounded, color: color, size: 20),
      const SizedBox(width: 10),
      Expanded(
        child: Text(
          msg,
          style: TextStyle(color: color, fontSize: 13, height: 1.4),
        ),
      ),
    ],
  ),
);
