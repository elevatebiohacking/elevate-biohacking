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
  int _currentIndex = 3; // Start on Tools

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ELEVATE Biohacking')),
      body: _buildPage(),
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

  Widget _buildPage() {
    switch (_currentIndex) {
      case 0:
        return const HomePage();
      case 1:
        return const ForumsPage();
      case 2:
        return const ChatPage();
      case 3:
        return const ToolsScreen();
      case 4:
        return const ProfilePage();
      default:
        return const SizedBox();
    }
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('Home Feed\n\nTrending Protocols', style: TextStyle(fontSize: 24, color: Colors.white)));
}

class ForumsPage extends StatelessWidget {
  const ForumsPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('Forums\n\nCommunities', style: TextStyle(fontSize: 24, color: Colors.white)));
}

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('Live Chat\n\nReal-time Discussions', style: TextStyle(fontSize: 24, color: Colors.white)));
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('Profile\n\nYour Biohacking Hub', style: TextStyle(fontSize: 24, color: Colors.white)));
}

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

class PeptideReconstitutionCalculator extends StatefulWidget {
  const PeptideReconstitutionCalculator({super.key});
  @override
  State<PeptideReconstitutionCalculator> createState() => _PeptideState();
}

class _PeptideState extends State<PeptideReconstitutionCalculator> {
  final vial = TextEditingController(text: '5');
  final water = TextEditingController(text: '2');
  final dose = TextEditingController(text: '250');

  double get conc => (double.tryParse(vial.text) ?? 0) * 1000 / (double.tryParse(water.text) ?? 1);
  double get units => (double.tryParse(dose.text) ?? 0) / (conc > 0 ? conc : 1) * 100;

  @override
  void dispose() {
    vial.dispose();
    water.dispose();
    dose.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Peptide Reconstitution', style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
          const Text('For educational purposes only. Not medical advice.', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 24),
          TextField(
            controller: vial,
            decoration: const InputDecoration(labelText: 'Vial Strength (mg)'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: water,
            decoration: const InputDecoration(labelText: 'Bacteriostatic Water (mL)'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: dose,
            decoration: const InputDecoration(labelText: 'Desired Dose (mcg)'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white, width: 1),
            ),
            child: Column(
              children: [
                Text('Concentration: ${conc.toStringAsFixed(0)} mcg/mL', style: const TextStyle(fontSize: 18, color: Colors.white)),
                const SizedBox(height: 16),
                Text('${units.toStringAsFixed(1)} units', style: const TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.white)),
                const Text('on U-100 Insulin Syringe', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HGHReconstitutionCalculator extends StatefulWidget {
  const HGHReconstitutionCalculator({super.key});
  @override
  State<HGHReconstitutionCalculator> createState() => _HGHState();
}

class _HGHState extends State<HGHReconstitutionCalculator> {
  final vial = TextEditingController(text: '10');
  final water = TextEditingController(text: '1');
  final dose = TextEditingController(text: '2');

  double get conc => (double.tryParse(vial.text) ?? 0) / (double.tryParse(water.text) ?? 1);
  double get units => (double.tryParse(dose.text) ?? 0) / (conc > 0 ? conc : 1) * 100;

  @override
  void dispose() {
    vial.dispose();
    water.dispose();
    dose.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('HGH Reconstitution', style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
          const Text('For educational purposes only. Not medical advice.', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 24),
          TextField(
            controller: vial,
            decoration: const InputDecoration(labelText: 'Vial (IU)'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: water,
            decoration: const InputDecoration(labelText: 'Bacteriostatic Water (mL)'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: dose,
            decoration: const InputDecoration(labelText: 'Desired Dose (IU)'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white, width: 1),
            ),
            child: Column(
              children: [
                Text('Concentration: ${conc.toStringAsFixed(2)} IU/mL', style: const TextStyle(fontSize: 18, color: Colors.white)),
                const SizedBox(height: 16),
                Text('${units.toStringAsFixed(1)} units', style: const TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.white)),
                const Text('on U-100 Insulin Syringe', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TRTInjectionCalculator extends StatefulWidget {
  const TRTInjectionCalculator({super.key});
  @override
  State<TRTInjectionCalculator> createState() => _TRTState();
}

class _TRTState extends State<TRTInjectionCalculator> {
  final weekly = TextEditingController(text: '120');
  final vialConc = TextEditingController(text: '200');
  final freq = TextEditingController(text: '2');

  double get volume => (double.tryParse(weekly.text) ?? 0) / (double.tryParse(freq.text) ?? 1) / (double.tryParse(vialConc.text) ?? 1);
  double get units => volume * 100;

  @override
  void dispose() {
    weekly.dispose();
    vialConc.dispose();
    freq.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('TRT Injection Volume', style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
          const Text('For educational purposes only. Not medical advice.', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 24),
          TextField(
            controller: weekly,
            decoration: const InputDecoration(labelText: 'Weekly Dose (mg)'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: vialConc,
            decoration: const InputDecoration(labelText: 'Vial Concentration (mg/mL)'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: freq,
            decoration: const InputDecoration(labelText: 'Injections per Week'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white, width: 1),
            ),
            child: Column(
              children: [
                Text('Volume per Injection: ${volume.toStringAsFixed(2)} mL', style: const TextStyle(fontSize: 18, color: Colors.white)),
                const SizedBox(height: 16),
                Text('${units.toStringAsFixed(1)} units', style: const TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.white)),
                const Text('on U-100 Insulin Syringe', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}