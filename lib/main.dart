import 'package:flutter/material.dart';

void main() {
  runApp(const ElevateBiohackingApp());
}

class ElevateBiohackingApp extends StatelessWidget {
  const ElevateBiohackingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ELEVATE Biohacking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.white,
        colorScheme: const ColorScheme.dark(
          primary: Colors.white,
          secondary: Colors.white,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ELEVATE Biohacking')),
      body: _buildCurrentPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.forum), label: 'Forums'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Tools'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildCurrentPage() {
    switch (_currentIndex) {
      case 0: return const HomePage();
      case 1: return const ForumsPage();
      case 2: return const ChatPage();
      case 3: return const ToolsScreen();
      case 4: return const ProfilePage();
      default: return const SizedBox();
    }
  }
}

// ==================== HOME ====================
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Good morning, Biohacker', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Here is what is trending today', style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 24),
        _postCard('New BPC-157 + TB-500 Protocol Results', '12h ago'),
        _postCard('My 8 Week TRT Bloodwork Update', '1d ago'),
        _postCard('NAD+ IV vs SubQ Discussion', '3h ago'),
      ],
    );
  }

  Widget _postCard(String title, String time) {
    return Card(
      color: Colors.grey[900],
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(title: Text(title), subtitle: Text(time)),
    );
  }
}

// ==================== FORUMS ====================
class ForumsPage extends StatelessWidget {
  const ForumsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final forums = [
      'Longevity & Anti-Aging',
      'Peptides & SARMs',
      'Anabolic Forum',
      'Men\'s Bodybuilding',
      'Women\'s Bodybuilding',
      'Nootropics & Cognitive',
      'Sleep Optimization',
      'Exercise & Recovery',
      'Nutrition & Supplements',
      'Bloodwork & Testing',
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.1,
      ),
      itemCount: forums.length,
      itemBuilder: (context, index) {
        return Card(
          color: Colors.grey[900],
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.forum, size: 48, color: Colors.white),
                const SizedBox(height: 12),
                Text(forums[index], textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ==================== CHAT ====================
class ChatPage extends StatelessWidget {
  const ChatPage({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        ListTile(leading: Icon(Icons.chat_bubble), title: Text('Peptide Protocol Sharing'), subtitle: Text('124 online')),
        ListTile(leading: Icon(Icons.chat_bubble), title: Text('Anabolic & TRT Discussion'), subtitle: Text('89 online')),
        ListTile(leading: Icon(Icons.chat_bubble), title: Text('Daily Check-in Room'), subtitle: Text('Live • 203 members')),
      ],
    );
  }
}

// ==================== TOOLS SCREEN ====================
class ToolsScreen extends StatefulWidget {
  const ToolsScreen({super.key});
  @override
  State<ToolsScreen> createState() => _ToolsScreenState();
}

class _ToolsScreenState extends State<ToolsScreen> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Biohacking Tools')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Peptide')),
                ButtonSegment(value: 1, label: Text('HGH')),
                ButtonSegment(value: 2, label: Text('TRT')),
              ],
              selected: {_selected},
              onSelectionChanged: (s) => setState(() => _selected = s.first),
            ),
          ),
          Expanded(child: _buildCalculator()),
        ],
      ),
    );
  }

  Widget _buildCalculator() {
    if (_selected == 0) return const PeptideReconstitutionCalculator();
    if (_selected == 1) return const HGHReconstitutionCalculator();
    return const TRTInjectionCalculator();
  }
}

// Calculators
class PeptideReconstitutionCalculator extends StatefulWidget {
  const PeptideReconstitutionCalculator({super.key});
  @override State createState() => _PeptideState();
}
class _PeptideState extends State<PeptideReconstitutionCalculator> {
  final vial = TextEditingController(text: '5');
  final water = TextEditingController(text: '2');
  final dose = TextEditingController(text: '250');

  double get conc => (double.tryParse(vial.text) ?? 0) * 1000 / (double.tryParse(water.text) ?? 1);
  double get units => (double.tryParse(dose.text) ?? 0) / (conc > 0 ? conc : 1) * 100;

  @override Widget build(BuildContext context) => _buildUI('Peptide Reconstitution', conc, units, 'mcg/mL', [vial, water, dose]);
}

class HGHReconstitutionCalculator extends StatefulWidget {
  const HGHReconstitutionCalculator({super.key});
  @override State createState() => _HGHState();
}
class _HGHState extends State<HGHReconstitutionCalculator> {
  final vial = TextEditingController(text: '10');
  final water = TextEditingController(text: '1');
  final dose = TextEditingController(text: '2');

  double get conc => (double.tryParse(vial.text) ?? 0) / (double.tryParse(water.text) ?? 1);
  double get units => (double.tryParse(dose.text) ?? 0) / (conc > 0 ? conc : 1) * 100;

  @override Widget build(BuildContext context) => _buildUI('HGH Reconstitution', conc, units, 'IU/mL', [vial, water, dose]);
}

class TRTInjectionCalculator extends StatefulWidget {
  const TRTInjectionCalculator({super.key});
  @override State createState() => _TRTState();
}
class _TRTState extends State<TRTInjectionCalculator> {
  final weekly = TextEditingController(text: '120');
  final vialConc = TextEditingController(text: '200');
  final freq = TextEditingController(text: '2');

  double get volume => (double.tryParse(weekly.text) ?? 0) / (double.tryParse(freq.text) ?? 1) / (double.tryParse(vialConc.text) ?? 1);
  double get units => volume * 100;

  @override Widget build(BuildContext context) => _buildUI('TRT Injection Volume', volume, units, 'mg/mL', [weekly, vialConc, freq]);
}

Widget _buildUI(String title, double value1, double value2, String unit, List<TextEditingController> controllers) {
  return SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
        const Text('For educational purposes only. Not medical advice.', style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 32),
        ...controllers.map((controller) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              fillColor: Colors.grey[900],
              filled: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            style: const TextStyle(color: Colors.white),
          ),
        )),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white, width: 1),
          ),
          child: Column(
            children: [
              Text('Concentration: ${value1.toStringAsFixed(2)} $unit', style: const TextStyle(fontSize: 18, color: Colors.white)),
              const SizedBox(height: 16),
              Text('${value2.toStringAsFixed(1)} units', style: const TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.white)),
              const Text('on U-100 Insulin Syringe', style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ],
    ),
  );
}

// ==================== PROFILE ====================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(radius: 40, backgroundColor: Colors.grey),
          const SizedBox(height: 16),
          const Text('Username', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Text('member@elevate.bio', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 32),
          ListTile(title: const Text('Settings'), trailing: const Icon(Icons.arrow_forward)),
          ListTile(title: const Text('Privacy'), trailing: const Icon(Icons.arrow_forward)),
          ListTile(title: const Text('About'), trailing: const Icon(Icons.arrow_forward)),
          ListTile(title: const Text('Logout'), trailing: const Icon(Icons.arrow_forward)),
        ],
      ),
    );
  }
}