import 'package:flutter/material.dart';

class PrintPage extends StatefulWidget {
  const PrintPage({super.key});

  @override
  State<PrintPage> createState() => _PrintPageState();
}

class _PrintPageState extends State<PrintPage> {
  bool _initialized = false;
  String _site = '';
  String _user = '';
  String _position = '';
  String? _template;

  final _templates = const [
    'Visitor Pass - Small',
    'Visitor Pass - Large',
    'Contractor Pass',
    'Staff Badge',
  ];

  @override
  void initState() {
    super.initState();
    _autoInitialize();
  }

  Future<void> _autoInitialize() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() => _initialized = true);
  }

  Widget _card(Widget child, {EdgeInsets padding = const EdgeInsets.all(16)}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasAnyText =
        _site.trim().isNotEmpty || _user.trim().isNotEmpty || _position.trim().isNotEmpty;

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: _autoInitialize, // 下拉可重新初始化
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // === Initialization Card ===
                  _card(
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _initialized ? Icons.check_circle : Icons.print,
                          size: 28,
                          color: _initialized ? Colors.green : Colors.grey.shade700,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _initialized
                              ? 'Initialization: the designated printer is connected'
                              : 'Initializing printer...',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),

                  // === 2×2 Form Grid ===
                  _card(
                    LayoutBuilder(
                      builder: (context, c) {
                        final isNarrow = c.maxWidth < 520;
                        final cross = isNarrow ? 1 : 2;

                        return GridView.count(
                          crossAxisCount: cross,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          childAspectRatio: isNarrow ? 3.0 : 2.6,
                          children: [
                            _Labeled(
                              'Input Site Name',
                              TextField(
                                onChanged: (v) => setState(() => _site = v),
                                decoration: const InputDecoration(
                                  hintText: 'e.g. Rivergum Homes Adelaide',
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                            ),
                            _Labeled(
                              'Input User Name',
                              TextField(
                                onChanged: (v) => setState(() => _user = v),
                                decoration: const InputDecoration(
                                  hintText: 'e.g. Barry Wang',
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                            ),
                            _Labeled(
                              'Input Position Name',
                              TextField(
                                onChanged: (v) => setState(() => _position = v),
                                decoration: const InputDecoration(
                                  hintText: 'e.g. Site Visitor / Electrician',
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                            ),
                            _Labeled(
                              'Drop template Selection',
                              DropdownButtonFormField<String>(
                                value: _template,
                                items: _templates
                                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                                    .toList(),
                                onChanged: (v) => setState(() => _template = v),
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                  hintText: 'Select a template',
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  // === Preview ===
                  _card(
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('preview with an image', style: TextStyle(fontSize: 16)),
                        const SizedBox(height: 12),
                        AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            alignment: Alignment.center,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.image, size: 48),
                                const SizedBox(height: 8),
                                Text(_template ?? 'No template selected'),
                                if (hasAnyText) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    '${_site.isEmpty ? '-' : _site} | '
                                    '${_user.isEmpty ? '-' : _user} | '
                                    '${_position.isEmpty ? '-' : _position}',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          children: [
                            OutlinedButton(
                              onPressed: () => setState(() {
                                _site = _user = _position = '';
                                _template = null;
                              }),
                              child: const Text('Clear'),
                            ),
                            FilledButton(
                              onPressed: (_template != null &&
                                      _site.isNotEmpty &&
                                      _user.isNotEmpty)
                                  ? () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Preview generated (mock)')),
                                      );
                                    }
                                  : null,
                              child: const Text('Generate Preview'),
                            ),
                            OutlinedButton(
                              onPressed: () => setState(() {
                                _site = _user = _position = '';
                                _template = null;
                              }),
                              child: const Text('Print'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32), // 底部留白
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Labeled extends StatelessWidget {
  const _Labeled(this.label, this.child, {super.key});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
