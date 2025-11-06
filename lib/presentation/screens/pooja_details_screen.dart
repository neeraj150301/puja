import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:practice/presentation/providers/language_provider.dart';
import 'package:practice/utils/enum.dart';
import '../../domain/models/pooja.dart';

class PoojaDetailsScreen extends ConsumerStatefulWidget {
  final Pooja pooja;
  const PoojaDetailsScreen({super.key, required this.pooja});

  @override
  ConsumerState<PoojaDetailsScreen> createState() => _PoojaDetailsScreenState();
}

class _PoojaDetailsScreenState extends ConsumerState<PoojaDetailsScreen> {
  final FlutterTts _tts = FlutterTts();
  bool _playing = false;
  int _activeStep = 0;
  final Set<int> _checkedItems = {};
  bool _samagriExpanded = false;
  bool _stepsExpanded = false;
  bool _mantrasExpanded = false;
  int? _playingMantraIndex;
  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  // Future<void> _togglePlay(String text) async {
  //   if (_playing) {
  //     await _tts.stop();
  //     setState(() => _playing = false);
  //     return;
  //   }
  //     final language = ref.read(languageProvider);
  // final langCode = language == AppLanguage.hi ? 'hi-IN' : 'en-US';
  //   await _tts.setLanguage(langCode);
  //   await _tts.setSpeechRate(0.45);
  //   await _tts.setPitch(1.0);
  //   await _tts.speak(text);
  //   setState(() => _playing = true);
  //   _tts.setCompletionHandler(() => setState(() => _playing = false));
  // }

  void _toggleItem(int index) {
    setState(() {
      if (_checkedItems.contains(index)) {
        _checkedItems.remove(index);
      } else {
        _checkedItems.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pooja;
    final language = ref.watch(languageProvider);

    String getText(String en, String hi) {
      return language == AppLanguage.en
          ? (en.isNotEmpty ? en : hi)
          : (hi.isNotEmpty ? hi : en);
    }

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      extendBodyBehindAppBar: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 🔶 Curved Header with gradient
          Hero(
            tag: 'pooja_card_${p.id}',
            child: Container(
              height: MediaQuery.of(context).size.height * 0.25,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xffFF6B00), Color(0xffFFB74D)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                // borderRadius: BorderRadius.only(
                //   bottomLeft: Radius.circular(32),
                //   bottomRight: Radius.circular(32),
                // ),
              ),
              child: Stack(
                // fit: StackFit.passthrough,
                children: [
                  // Positioned.fill(
                  //   top: -100,
                  //   child: Padding(
                  //     padding: const EdgeInsets.all(118.0),
                  //     child: Opacity(
                  //       opacity: 0.15, // 👈 soft faded
                  //       child: Image.asset(
                  //         height: 10,
                  //         width: 10,
                  //         'assets/puja_images/ganesh_puja.png',
                  //         fit: BoxFit.cover,
                  //         alignment: Alignment.center,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 40,
                      left: 60,
                      right: 20,
                    ),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        getText(p.title.en, p.title.hi),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                          shadows: [
                            Shadow(
                              color: Colors.black38,
                              offset: Offset(1, 1),
                              blurRadius: 2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (_samagriExpanded)
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 80,
                        left: 20,
                        right: 20,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Preparation Progress',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(color: Colors.white),
                            ),
                            const SizedBox(height: 8),
                            LinearProgressIndicator(
                              value: _checkedItems.length / p.samagri.length,
                              backgroundColor: Colors.white24,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${_checkedItems.length}/${p.samagri.length} items ready',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 25,
            right: 0,
            child: SafeArea(
              child: Opacity(
                opacity: 0.25,
                child: Image.asset(
                  height: 160,
                  width: 160,
                  p.image,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
              ),
            ),
          ),

          // 🔽 White "sheet" for main content
          Padding(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).size.height * 0.25 - 32,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 12,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 50),
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 30),
                    // Container(
                    //   width: 50,
                    //   height: 5,
                    //   decoration: BoxDecoration(
                    //     color: Colors.grey[300],
                    //     borderRadius: BorderRadius.circular(12),
                    //   ),
                    // ),
                    // const SizedBox(height: 20),

                    // 🔸 Expansion Panels
                    ExpansionPanelList(
                      key: UniqueKey(),
                      elevation: 0,
                      expansionCallback: (index, isExpanded) {
                        setState(() {
                          _samagriExpanded = index == 0
                              ? !_samagriExpanded
                              : false;
                          _stepsExpanded = index == 1 ? !_stepsExpanded : false;
                          _mantrasExpanded = index == 2
                              ? !_mantrasExpanded
                              : false;
                        });
                      },
                      children: [
                        _buildSamagriPanel(context, p, getText),
                        _buildStepsPanel(context, p, getText),
                        _buildMantrasPanel(context, p, getText),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 🔙 Back Button
          Positioned(
            top: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.8),
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.deepOrange,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ),
          ),
          if (!_mantrasExpanded && !_stepsExpanded && !_samagriExpanded)
            // 🕉️ Faded Mantra Overlay at Bottom
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: IgnorePointer(
                ignoring: true, // so it doesn’t block touches
                child: Opacity(
                  opacity: 0.06, // 👈 adjust between 0.05–0.12 for balance
                  child: Center(
                    child: Text(
                      p.mantras.isNotEmpty ? p.mantras.first.text : '',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w600,
                        height: 1.6,
                        fontFamily: 'NotoSerifDevanagari',
                        color: const Color(0xffC77D00),
                        shadows: [
                          Shadow(
                            color: Colors.orangeAccent.withOpacity(0.4),
                            blurRadius: 6,
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),

      // ✅ Floating button for selected samagri
      floatingActionButton: (_checkedItems.isNotEmpty && _samagriExpanded)
          ? FloatingActionButton.extended(
              backgroundColor: const Color.fromARGB(255, 243, 204, 157),
              onPressed: () => _showSelectedSamagri(context, p, getText),
              label: Text('Selected (${_checkedItems.length})'),
              icon: const Icon(Icons.checklist_rounded),
            )
          : null,

      // ✅ Bottom Nav Buttons (consistent with theme)
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: const Icon(Icons.chevron_left_rounded),
                  onPressed: _activeStep > 0
                      ? () => setState(() => _activeStep -= 1)
                      : null,
                  label: const Text('Previous'),
                ),
              ),
              const SizedBox(width: 12),
              IconButton.filled(
                style: IconButton.styleFrom(
                  backgroundColor: _playing
                      ? Colors.redAccent.shade400
                      : const Color(0xffFF6B00),
                  padding: const EdgeInsets.all(18),
                ),
                onPressed: () async {
                  // setState(() => _playingMantraIndex = null);
                  final language = ref.read(languageProvider);
                  final langCode = language == AppLanguage.hi
                      ? 'hi-IN'
                      : 'en-US';

                  final desc = p.steps.isNotEmpty
                      ? (language == AppLanguage.hi
                            ? p.steps[_activeStep].desc.hi
                            : p.steps[_activeStep].desc.en)
                      : '';
                  if (desc.isEmpty) return;
                  if (_playing) {
                    await _tts.stop();
                    setState(() => _playing = false);
                  } else {
                    setState(() {
                      _playingMantraIndex = null;
                    });
                    await _tts.stop(); // stop previous if any
                    await _tts.setLanguage(langCode);
                    await _tts.setSpeechRate(0.45);
                    await _tts.setPitch(1.0);
                    await _tts.speak(desc);

                    setState(() => _playing = true);

                    _tts.setCompletionHandler(() {
                      setState(() => _playing = false);
                    });
                  }
                },
                icon: Icon(
                  _playing ? Icons.stop_rounded : Icons.play_arrow_rounded,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xffFF6B00),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  icon: const Icon(Icons.chevron_right_rounded),
                  onPressed: _activeStep < (p.steps.length - 1)
                      ? () => setState(() => _activeStep += 1)
                      : null,
                  label: const Text('Next'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Modularized UI Builders
  ExpansionPanel _buildSamagriPanel(
    BuildContext context,
    Pooja p,
    String Function(String, String) getText,
  ) {
    final visibleSamagri = p.samagri
        .asMap()
        .entries
        .where((entry) => !_checkedItems.contains(entry.key))
        .toList();
    return ExpansionPanel(
      canTapOnHeader: true,
      isExpanded: _samagriExpanded,
      headerBuilder: (_, __) => ListTile(
        leading: const Icon(Icons.shopping_basket, color: Colors.deepOrange),
        title: Text(
          getText('Samagri (Required Items)', 'सामग्री'),
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      body: visibleSamagri.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'All items selected 🎉',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            )
          : Column(
              children: visibleSamagri.map((entry) {
                final index = entry.key;
                final item = entry.value;
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  elevation: 1,
                  child: Stack(
                    children: [
                      ListTile(
                        onTap: () => _toggleItem(index),
                        leading: Checkbox(
                          value: _checkedItems.contains(index),
                          onChanged: (_) => _toggleItem(index),
                          shape: const CircleBorder(),
                        ),
                        title: Text(getText(item.name.en, item.name.hi)),
                        subtitle: Text(item.qty),
                        trailing: item.image.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  item.image,
                                  width: 44,
                                  height: 44,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : const Icon(Icons.inventory_2_rounded),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
    );
  }

  ExpansionPanel _buildStepsPanel(
    BuildContext context,
    Pooja p,
    String Function(String, String) getText,
  ) {
    return ExpansionPanel(
      canTapOnHeader: true,
      isExpanded: _stepsExpanded,
      headerBuilder: (_, __) => ListTile(
        leading: const Icon(
          Icons.format_list_numbered,
          color: Colors.deepOrange,
        ),
        title: Text(
          getText('Steps to Follow', 'कदम'),
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      body: Stepper(
        physics: const NeverScrollableScrollPhysics(),
        currentStep: _activeStep,
        onStepTapped: (step) => setState(() => _activeStep = step),
        controlsBuilder: (_, __) => const SizedBox.shrink(),
        steps: p.steps.asMap().entries.map((e) {
          return Step(
            isActive: e.key == _activeStep,
            title: Text(getText(e.value.title.en, e.value.title.hi)),
            content: Text(getText(e.value.desc.en, e.value.desc.hi)),
          );
        }).toList(),
      ),
    );
  }

  ExpansionPanel _buildMantrasPanel(
    BuildContext context,
    Pooja p,
    String Function(String, String) getText,
  ) {
    return ExpansionPanel(
      canTapOnHeader: true,
      isExpanded: _mantrasExpanded,
      headerBuilder: (_, __) => ListTile(
        leading: const Icon(Icons.music_note, color: Colors.deepOrange),
        title: Text(
          getText('Mantras', 'मंत्र'),
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      body: Column(
        children: p.mantras.asMap().entries.map((entry) {
          final index = entry.key;
          final m = entry.value;
          final isPlaying = _playingMantraIndex == index;
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              title: Text(getText(m.title.en, m.title.hi)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  m.text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(height: 1.4),
                ),
              ),
              trailing: IconButton(
                icon: Icon(
                  isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
                  color: isPlaying ? Colors.redAccent : Colors.deepOrange,
                ),
                onPressed: () async {
                  if (isPlaying) {
                    await _tts.stop();
                    setState(() => _playingMantraIndex = null);
                  } else {
                    await _tts.stop(); // stop any other playing mantra
                    setState(() {
                      _playingMantraIndex = index;
                      _playing = false;
                    });

                    await _tts.setLanguage('hi-IN');
                    await _tts.setSpeechRate(0.45);
                    await _tts.setPitch(1.0);

                    await _tts.speak(m.text);
                    _tts.setCompletionHandler(() {
                      if (mounted) {
                        setState(() => _playingMantraIndex = null);
                      }
                    });
                  }
                },
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _showSelectedSamagri(
    BuildContext context,
    Pooja p,
    String Function(String, String) getText,
  ) {
    final selected = p.samagri
        .asMap()
        .entries
        .where((e) => _checkedItems.contains(e.key))
        .toList();
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Selected Samagri (${selected.length})',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              ...selected.map(
                (e) => Card(
                  elevation: 1,
                  child: ListTile(
                    leading: e.value.image.isNotEmpty
                        ? Image.asset(e.value.image, width: 40, height: 40)
                        : const Icon(Icons.inventory_rounded),
                    title: Text(getText(e.value.name.en, e.value.name.hi)),
                    subtitle: Text(e.value.qty),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.remove_circle,
                        color: Colors.redAccent,
                      ),
                      onPressed: () {
                        Navigator.pop(ctx);
                        _removeFromSelected(e.key);
                      },
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    setState(() => _checkedItems.clear());
                    Navigator.pop(ctx);
                  },
                  child: const Text('Clear All'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _removeFromSelected(int index) {
    setState(() {
      _checkedItems.remove(index);
    });
  }
}
