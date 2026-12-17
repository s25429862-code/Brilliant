lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const BrilliantApp());
}

class BrilliantApp extends StatelessWidget {
  const BrilliantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Brilliant',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B1018),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF35C6B0),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const BrilliantHome(),
    );
  }
}

class BrilliantHome extends StatefulWidget {
  const BrilliantHome({super.key});

  @override
  State<BrilliantHome> createState() => _BrilliantHomeState();
}

class _BrilliantHomeState extends State<BrilliantHome> {
  bool panelVisible = true;
  bool showArrows = true;
  bool showMoveLabels = true;
  bool showNotifications = true;
  bool analysisEnabled = true;

  final List<String> pieces = [
    '♜', '♞', '♝', '♛', '♚', '♝', '♞', '♜',
    '♟', '♟', '♟', '♟', '♟', '♟', '♟', '♟',
    '', '', '', '', '', '', '', '',
    '', '', '', '', '', '', '', '',
    '', '', '', '', '', '', '', '',
    '', '', '', '', '', '', '', '',
    '♙', '♙', '♙', '♙', '♙', '♙', '♙', '♙',
    '♖', '♘', '♗', '♕', '♔', '♗', '♘', '♖',
  ];

  int? selectedSquare;
  int moveCount = 0;

  void tapSquare(int index) {
    setState(() {
      if (selectedSquare == null) {
        if (pieces[index].isNotEmpty) {
          selectedSquare = index;
        }
      } else {
        if (selectedSquare == index) {
          selectedSquare = null;
        } else {
          pieces[index] = pieces[selectedSquare!];
          pieces[selectedSquare!] = '';
          selectedSquare = null;
          moveCount++;
        }
      }
    });
  }

  Widget settingSwitch(String title, bool value,
      ValueChanged<bool> onChanged) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontSize: 14)),
      value: value,
      activeThumbColor: const Color(0xFF35C6B0),
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF101824),
        title: const Row(
          children: [
            Icon(Icons.auto_awesome, color: Color(0xFF35C6B0)),
            SizedBox(width: 9),
            Text('Brilliant',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Show or hide assistant',
            onPressed: () => setState(() {
              panelVisible = !panelVisible;
            }),
            icon: Icon(panelVisible
                ? Icons.visibility
                : Icons.visibility_off),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => showSettings(),
            icon: const Icon(Icons.tune),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'YOUR CHESS ASSISTANT',
              style: TextStyle(
                color: Color(0xFF35C6B0),
                letterSpacing: 2,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Play smarter.',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 18),
            AspectRatio(
              aspectRatio: 1,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 64,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 8,
                ),
                itemBuilder: (context, index) {
                  final row = index ~/ 8;
                  final col = index % 8;
                  final light = (row + col).isEven;
                  final selected = selectedSquare == index;

                  return GestureDetector(
                    onTap: () => tapSquare(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFF35C6B0)
                            : light
                                ? const Color(0xFFE0DCCF)
                                : const Color(0xFF607D72),
                        border: Border.all(
                          color: Colors.black.withValues(alpha: 0.08),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        pieces[index],
                        style: TextStyle(
                          fontSize: 30,
                          color: index < 16
                              ? const Color(0xFF18212A)
                              : const Color(0xFFF7F7F2),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Moves: $moveCount',
                    style: const TextStyle(color: Colors.white70)),
                TextButton.icon(
                  onPressed: () => setState(() {
                    selectedSquare = null;
                    moveCount = 0;
                    for (int i = 0; i < 64; i++) {
                      pieces[i] = '';
                    }
                    pieces.setAll(0, [
                      '♜', '♞', '♝', '♛', '♚', '♝', '♞', '♜',
                      '♟', '♟', '♟', '♟', '♟', '♟', '♟', '♟',
                      '', '', '', '', '', '', '', '',
                      '', '', '', '', '', '', '', '',
                      '', '', '', '', '', '', '', '',
                      '', '', '', '', '', '', '', '',
                      '♙', '♙', '♙', '♙', '♙', '♙', '♙', '♙',
                      '♖', '♘', '♗', '♕', '♔', '♗', '♘', '♖',
                    ]);
                  }),
                  icon: const Icon(Icons.refresh, size: 17),
                  label: const Text('Reset board'),
                ),
              ],
            ),
            if (panelVisible) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF141F2D),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFF263748)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.psychology,
                            color: Color(0xFF35C6B0)),
                        SizedBox(width: 8),
                        Text('Brilliant Assistant',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text('Waiting for a position...',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 12),
                    const Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber),
                        SizedBox(width: 7),
                        Text('Move quality: —'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Best move: —',
                      style: TextStyle(color: Color(0xFF35C6B0)),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Stockfish analysis will be added in a later step.',
                      style: TextStyle(
                          color: Colors.white54, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            Card(
              color: const Color(0xFF141F2D),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Quick controls',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    settingSwitch('Show move arrows', showArrows,
                        (v) => setState(() => showArrows = v)),
                    settingSwitch('Show move labels', showMoveLabels,
                        (v) => setState(() => showMoveLabels = v)),
                    settingSwitch('Notifications', showNotifications,
                        (v) => setState(() => showNotifications = v)),
                    settingSwitch('Analysis enabled', analysisEnabled,
                        (v) => setState(() => analysisEnabled = v)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF141F2D),
      builder: (context) => const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Brilliant Settings',
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Text('More customisation options will be added soon.'),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
