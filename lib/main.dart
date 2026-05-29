import 'package:flutter/material.dart';

void main() {
  runApp(const ProofShiftAiApp());
}

class ProofShiftAiApp extends StatelessWidget {
  const ProofShiftAiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ProofShift AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF22D3EE),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF020617),
      ),
      home: const ProofShiftHomePage(),
    );
  }
}

class ProofShiftHomePage extends StatefulWidget {
  const ProofShiftHomePage({super.key});

  @override
  State<ProofShiftHomePage> createState() => _ProofShiftHomePageState();
}

class _ProofShiftHomePageState extends State<ProofShiftHomePage> {
  final List<ProofModule> modules = const [
    ProofModule(
      title: 'Vehicle Proof',
      subtitle: 'Damage reports, mileage, checks and 3D vehicle marking later.',
      icon: Icons.directions_car,
      tag: 'Cars / Vans / Fleets',
    ),
    ProofModule(
      title: 'Property Proof',
      subtitle: 'Room condition, damage, cleaning evidence and handovers.',
      icon: Icons.home_work,
      tag: 'Landlords / Airbnb',
    ),
    ProofModule(
      title: 'Cleaning Proof',
      subtitle: 'Before and after photos, checklists and complaint defence.',
      icon: Icons.cleaning_services,
      tag: 'Cleaners / Sites',
    ),
    ProofModule(
      title: 'Delivery Proof',
      subtitle: 'Item condition, delivery photos, signatures and damage proof.',
      icon: Icons.local_shipping,
      tag: 'Courier / Removals',
    ),
    ProofModule(
      title: 'Equipment Proof',
      subtitle: 'Tools, laptops, machines and hire equipment condition reports.',
      icon: Icons.handyman,
      tag: 'Tools / Equipment',
    ),
    ProofModule(
      title: 'Incident Proof',
      subtitle: 'Capture what happened with notes, photos and evidence packs.',
      icon: Icons.report_problem,
      tag: 'Incidents / Damage',
    ),
  ];

  final List<RecentReport> recentReports = const [
    RecentReport(
      title: 'Vehicle damage report',
      type: 'Vehicle Proof',
      status: 'Open Issue',
      time: 'Today 18:20',
      color: Color(0xFFFBBF24),
    ),
    RecentReport(
      title: 'End of job cleaning proof',
      type: 'Cleaning Proof',
      status: 'Completed',
      time: 'Today 16:45',
      color: Color(0xFF34D399),
    ),
    RecentReport(
      title: 'Property handover check',
      type: 'Property Proof',
      status: 'Needs Review',
      time: 'Yesterday 19:10',
      color: Color(0xFFFB7185),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            _topBar(),
            const SizedBox(height: 24),
            _heroCard(),
            const SizedBox(height: 18),
            _summaryCards(),
            const SizedBox(height: 26),
            _sectionTitle(
              title: 'Proof modules',
              subtitle: 'Start with proof reports. Add 3D and GridScan later.',
            ),
            const SizedBox(height: 14),
            ...modules.map((module) => _moduleCard(module)),
            const SizedBox(height: 26),
            _sectionTitle(
              title: 'Recent reports',
              subtitle: 'Example reports for the first demo.',
            ),
            const SizedBox(height: 14),
            ...recentReports.map((report) => _recentReportCard(report)),
            const SizedBox(height: 30),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF22D3EE),
        foregroundColor: const Color(0xFF020617),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CreateProofReportPage(modules: modules),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text(
          'Create Report',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _topBar() {
    return Row(
      children: [
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF22D3EE),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.verified_user,
            color: Color(0xFF020617),
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ProofShift AI',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                'Proof reports for work, damage and handovers',
                style: TextStyle(
                  color: Color(0xFF94A3B8),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none),
        ),
      ],
    );
  }

  Widget _heroCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF0F172A),
            Color(0xFF111827),
          ],
        ),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: const Color(0xFF22D3EE).withOpacity(0.12),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: const Color(0xFF22D3EE).withOpacity(0.35),
              ),
            ),
            child: const Text(
              'Visual proof system',
              style: TextStyle(
                color: Color(0xFF67E8F9),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Prove what happened with photos, checklists, timestamps and damage markers.',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w900,
              height: 1.08,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Create evidence reports for vehicles, property, cleaning, deliveries, equipment and incidents. Later we add 3D vehicle marking and GridScan camera proof.',
            style: TextStyle(
              color: Color(0xFFCBD5E1),
              fontSize: 15,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF020617),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CreateProofReportPage(modules: modules),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add_a_photo),
                  label: const Text(
                    'Start Report',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryCards() {
    return Row(
      children: [
        Expanded(
          child: _statCard(
            title: 'Reports',
            value: '12',
            icon: Icons.description,
            color: const Color(0xFF22D3EE),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard(
            title: 'Issues',
            value: '3',
            icon: Icons.warning_amber,
            color: const Color(0xFFFBBF24),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard(
            title: 'Flags',
            value: '1',
            icon: Icons.flag,
            color: const Color(0xFFFB7185),
          ),
        ),
      ],
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle({
    required String title,
    required String subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(color: Color(0xFF94A3B8)),
        ),
      ],
    );
  }

  Widget _moduleCard(ProofModule module) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF22D3EE).withOpacity(0.12),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(module.icon, color: const Color(0xFF67E8F9)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  module.tag,
                  style: const TextStyle(
                    color: Color(0xFF67E8F9),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  module.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  module.subtitle,
                  style: const TextStyle(
                    color: Color(0xFFCBD5E1),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
        ],
      ),
    );
  }

  Widget _recentReportCard(RecentReport report) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Container(
            height: 14,
            width: 14,
            decoration: BoxDecoration(
              color: report.color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  report.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${report.type} • ${report.time}',
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            report.status,
            style: TextStyle(
              color: report.color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class CreateProofReportPage extends StatefulWidget {
  final List<ProofModule> modules;

  const CreateProofReportPage({
    super.key,
    required this.modules,
  });

  @override
  State<CreateProofReportPage> createState() => _CreateProofReportPageState();
}

class _CreateProofReportPageState extends State<CreateProofReportPage> {
  String selectedType = 'Vehicle Proof';

  final TextEditingController jobNameController = TextEditingController();
  final TextEditingController staffNameController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  bool beforePhoto = false;
  bool afterPhoto = false;
  bool checklistDone = false;
  bool signatureAdded = false;
  bool damageMarked = false;

  @override
  void dispose() {
    jobNameController.dispose();
    staffNameController.dispose();
    locationController.dispose();
    notesController.dispose();
    super.dispose();
  }

  void _showDemoSavedMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Demo report saved. Database will be added later.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      appBar: AppBar(
        backgroundColor: const Color(0xFF020617),
        title: const Text('Create Proof Report'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _label('Report Type'),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: selectedType,
            dropdownColor: const Color(0xFF0F172A),
            decoration: _inputDecoration(),
            items: widget.modules
                .map(
                  (module) => DropdownMenuItem(
                    value: module.title,
                    child: Text(module.title),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => selectedType = value);
              }
            },
          ),
          const SizedBox(height: 18),
          _inputField(
            label: 'Job / Vehicle / Item Name',
            hint: 'Example: Van 12, Flat 4, Sofa delivery',
            controller: jobNameController,
          ),
          const SizedBox(height: 14),
          _inputField(
            label: 'Staff Name',
            hint: 'Who is completing this report?',
            controller: staffNameController,
          ),
          const SizedBox(height: 14),
          _inputField(
            label: 'Location',
            hint: 'Site, address or area',
            controller: locationController,
          ),
          const SizedBox(height: 20),
          _label('Proof Checklist'),
          const SizedBox(height: 10),
          _checkTile(
            title: 'Before photo added',
            value: beforePhoto,
            onChanged: (value) => setState(() => beforePhoto = value),
          ),
          _checkTile(
            title: 'After photo added',
            value: afterPhoto,
            onChanged: (value) => setState(() => afterPhoto = value),
          ),
          _checkTile(
            title: 'Checklist completed',
            value: checklistDone,
            onChanged: (value) => setState(() => checklistDone = value),
          ),
          _checkTile(
            title: 'Damage marked on photo/grid',
            value: damageMarked,
            onChanged: (value) => setState(() => damageMarked = value),
          ),
          _checkTile(
            title: 'Signature added',
            value: signatureAdded,
            onChanged: (value) => setState(() => signatureAdded = value),
          ),
          const SizedBox(height: 20),
          _gridScanDemo(),
          const SizedBox(height: 20),
          _inputField(
            label: 'Notes',
            hint: 'Write what happened, damage details, or job proof notes',
            controller: notesController,
            maxLines: 5,
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF22D3EE),
              foregroundColor: const Color(0xFF020617),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            onPressed: _showDemoSavedMessage,
            icon: const Icon(Icons.save),
            label: const Text(
              'Save Demo Report',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white24),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DemoReportPreviewPage(
                    reportType: selectedType,
                    jobName: jobNameController.text,
                    staffName: staffNameController.text,
                    location: locationController.text,
                    notes: notesController.text,
                    beforePhoto: beforePhoto,
                    afterPhoto: afterPhoto,
                    checklistDone: checklistDone,
                    damageMarked: damageMarked,
                    signatureAdded: signatureAdded,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.visibility),
            label: const Text('Preview Report'),
          ),
        ],
      ),
    );
  }

  Widget _gridScanDemo() {
    return Container(
      height: 230,
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: GridScanPainter(),
            ),
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                setState(() => damageMarked = true);
              },
              child: Container(
                height: 72,
                width: 72,
                decoration: BoxDecoration(
                  color: const Color(0xFFFB7185).withOpacity(0.18),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFFB7185),
                    width: 2,
                  ),
                ),
                child: const Icon(
                  Icons.add_location_alt,
                  color: Color(0xFFFB7185),
                  size: 34,
                ),
              ),
            ),
          ),
          const Positioned(
            left: 16,
            top: 16,
            child: Text(
              'GridScan demo',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: Color(0xFF67E8F9),
              ),
            ),
          ),
          const Positioned(
            left: 16,
            bottom: 16,
            right: 16,
            child: Text(
              'Later this opens the camera. For now it shows a grid where damage can be marked.',
              style: TextStyle(
                color: Color(0xFFCBD5E1),
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(label),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: _inputDecoration(hint: hint),
        ),
      ],
    );
  }

  Widget _checkTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
      ),
      child: CheckboxListTile(
        value: value,
        onChanged: (value) => onChanged(value ?? false),
        title: Text(title),
        activeColor: const Color(0xFF22D3EE),
        checkColor: const Color(0xFF020617),
        controlAffinity: ListTileControlAffinity.leading,
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.w900,
        color: Color(0xFFE2E8F0),
      ),
    );
  }

  InputDecoration _inputDecoration({String? hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF64748B)),
      filled: true,
      fillColor: Colors.white.withOpacity(0.05),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Colors.white10),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFF22D3EE)),
      ),
    );
  }
}

class DemoReportPreviewPage extends StatelessWidget {
  final String reportType;
  final String jobName;
  final String staffName;
  final String location;
  final String notes;
  final bool beforePhoto;
  final bool afterPhoto;
  final bool checklistDone;
  final bool damageMarked;
  final bool signatureAdded;

  const DemoReportPreviewPage({
    super.key,
    required this.reportType,
    required this.jobName,
    required this.staffName,
    required this.location,
    required this.notes,
    required this.beforePhoto,
    required this.afterPhoto,
    required this.checklistDone,
    required this.damageMarked,
    required this.signatureAdded,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      appBar: AppBar(
        backgroundColor: const Color(0xFF020617),
        title: const Text('Proof Report Preview'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ProofShift AI Evidence Report',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Demo report — PDF export and database will be added later.',
                  style: TextStyle(color: Color(0xFF94A3B8)),
                ),
                const SizedBox(height: 24),
                _reportLine('Report Type', reportType),
                _reportLine('Job / Vehicle / Item', jobName.isEmpty ? 'Not entered' : jobName),
                _reportLine('Staff Name', staffName.isEmpty ? 'Not entered' : staffName),
                _reportLine('Location', location.isEmpty ? 'Not entered' : location),
                _reportLine('Date / Time', DateTime.now().toString()),
                const SizedBox(height: 20),
                const Text(
                  'Proof Status',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                _proofStatus('Before photo', beforePhoto),
                _proofStatus('After photo', afterPhoto),
                _proofStatus('Checklist completed', checklistDone),
                _proofStatus('Damage/grid marker', damageMarked),
                _proofStatus('Signature', signatureAdded),
                const SizedBox(height: 20),
                const Text(
                  'Notes',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  notes.isEmpty ? 'No notes entered.' : notes,
                  style: const TextStyle(
                    color: Color(0xFFCBD5E1),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _reportLine(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 145,
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF94A3B8)),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _proofStatus(String label, bool done) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: done
            ? const Color(0xFF34D399).withOpacity(0.12)
            : const Color(0xFFFB7185).withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: done
              ? const Color(0xFF34D399).withOpacity(0.4)
              : const Color(0xFFFB7185).withOpacity(0.4),
        ),
      ),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle : Icons.cancel,
            color: done ? const Color(0xFF34D399) : const Color(0xFFFB7185),
          ),
          const SizedBox(width: 10),
          Text(label),
        ],
      ),
    );
  }
}

class GridScanPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(0.12)
      ..strokeWidth = 1;

    const gap = 28.0;

    for (double x = 0; x <= size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }

    for (double y = 0; y <= size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final centerPaint = Paint()
      ..color = const Color(0xFF22D3EE).withOpacity(0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      58,
      centerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ProofModule {
  final String title;
  final String subtitle;
  final IconData icon;
  final String tag;

  const ProofModule({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tag,
  });
}

class RecentReport {
  final String title;
  final String type;
  final String status;
  final String time;
  final Color color;

  const RecentReport({
    required this.title,
    required this.type,
    required this.status,
    required this.time,
    required this.color,
  });
}