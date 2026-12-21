import 'dart:convert';


import 'package:screentime/ai/ui/ai_colors.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/services.dart';

export 'package:screentime/ai/ai_followups.dart';

/// Small Markdown renderer for chat answers: headings, lists, tables, code
/// blocks, bold, italic and inline code. Deliberately has no images and no
/// clickable links, because the text comes from a model and may have been
/// steered by content it read (a link could carry data out).
class AiMarkdown extends StatelessWidget {
  const AiMarkdown(this.text, {super.key, this.style});
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    final base = style ?? theme.typography.body ?? const TextStyle(fontSize: 14);
    final blocks = parseBlocks(text);
    return SelectionArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < blocks.length; i++)
            Padding(
              padding: EdgeInsets.only(top: i == 0 ? 0 : 8),
              child: _render(context, theme, base, blocks[i]),
            ),
        ],
      ),
    );
  }

  Widget _render(BuildContext context, FluentThemeData theme, TextStyle base, MdBlock b) {
    switch (b.kind) {
      case MdKind.code:
        return _CodeBlock(code: b.lines.join('\n'), style: base);
      case MdKind.chart:
        final spec = AiChartSpec.tryParse(b.lines.join('\n'));
        return spec == null ? _CodeBlock(code: b.lines.join('\n'), style: base) : AiBarChart(spec: spec, style: base);
      case MdKind.heading:
        return Text.rich(
          inlineSpans(b.lines.first, base.copyWith(fontWeight: FontWeight.w700, fontSize: (base.fontSize ?? 14) + (b.level == 1 ? 4 : b.level == 2 ? 2 : 1)), theme),
        );
      case MdKind.list:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < b.lines.length; i++)
              Padding(
                padding: EdgeInsets.only(top: i == 0 ? 0 : 3, left: 4.0 + b.indents[i] * 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: b.ordered ? 24 : 14,
                      child: Text(b.ordered ? '${b.numbers[i]}.' : '•', style: base),
                    ),
                    Expanded(child: Text.rich(inlineSpans(b.lines[i], base, theme))),
                  ],
                ),
              ),
          ],
        );
      case MdKind.table:
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Table(
            defaultColumnWidth: const IntrinsicColumnWidth(),
            border: TableBorder.all(color: context.aiBorder),
            children: [
              for (var r = 0; r < b.rows.length; r++)
                TableRow(
                  decoration: r == 0
                      ? BoxDecoration(color: context.aiSurface)
                      : null,
                  children: [
                    for (final cell in b.rows[r])
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                        child: Text.rich(inlineSpans(
                            cell, r == 0 ? base.copyWith(fontWeight: FontWeight.w600) : base, theme)),
                      ),
                  ],
                ),
            ],
          ),
        );
      case MdKind.quote:
        return Container(
          padding: const EdgeInsets.only(left: 10),
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: theme.accentColor, width: 3)),
          ),
          child: Text.rich(inlineSpans(b.lines.join(' '), base, theme)),
        );
      case MdKind.rule:
        return Divider(style: DividerThemeData(horizontalMargin: EdgeInsets.zero));
      case MdKind.paragraph:
        return Text.rich(inlineSpans(b.lines.join('\n'), base, theme));
    }
  }

  // ─── Inline ─────────────────────────────────────────────────────────────

  static final RegExp _inline = RegExp(
    r'(`[^`\n]+`)|(\*\*[^*\n]+\*\*)|(__[^_\n]+__)|(\*[^*\s][^*\n]*\*)|(\b_[^_\s][^_\n]*_\b)|(\[[^\]\n]+\]\([^)\n]*\))',
  );

  @visibleForTesting
  static TextSpan inlineSpans(String s, TextStyle base, FluentThemeData theme) {
    final spans = <InlineSpan>[];
    var last = 0;
    for (final m in _inline.allMatches(s)) {
      if (m.start > last) spans.add(TextSpan(text: s.substring(last, m.start)));
      final t = m.group(0)!;
      if (m.group(1) != null) {
        spans.add(TextSpan(
          text: t.substring(1, t.length - 1),
          style: TextStyle(
            fontFamily: 'monospace',
            fontSize: (base.fontSize ?? 14) - 1,
            backgroundColor: theme.resources.controlAltFillColorSecondary,
          ),
        ));
      } else if (m.group(2) != null || m.group(3) != null) {
        spans.add(TextSpan(text: t.substring(2, t.length - 2), style: const TextStyle(fontWeight: FontWeight.w700)));
      } else if (m.group(4) != null || m.group(5) != null) {
        spans.add(TextSpan(text: t.substring(1, t.length - 1), style: const TextStyle(fontStyle: FontStyle.italic)));
      } else {
        // [label](url): show the label only; the address is never made clickable.
        final label = t.substring(1, t.indexOf(']'));
        spans.add(TextSpan(text: label, style: const TextStyle(decoration: TextDecoration.underline)));
      }
      last = m.end;
    }
    if (last < s.length) spans.add(TextSpan(text: s.substring(last)));
    return TextSpan(style: base, children: spans);
  }

  // ─── Blocks ─────────────────────────────────────────────────────────────

  static final RegExp _bullet = RegExp(r'^(\s*)([-*+•])\s+(.*)$');
  static final RegExp _numbered = RegExp(r'^(\s*)(\d{1,3})[.)]\s+(.*)$');
  static final RegExp _headingRe = RegExp(r'^(#{1,6})\s+(.*?)\s*#*\s*$');
  static final RegExp _ruleRe = RegExp(r'^\s*([-*_])(\s*\1){2,}\s*$');

  @visibleForTesting
  static List<MdBlock> parseBlocks(String text) {
    final lines = text.replaceAll('\r\n', '\n').split('\n');
    final out = <MdBlock>[];
    var i = 0;
    List<String> para = [];

    void flushPara() {
      if (para.isNotEmpty) out.add(MdBlock(MdKind.paragraph, lines: List.of(para)));
      para = [];
    }

    while (i < lines.length) {
      final line = lines[i];
      final fence = RegExp(r'^\s*(```|~~~)').firstMatch(line);
      if (fence != null) {
        flushPara();
        final marker = fence.group(1)!;
        final code = <String>[];
        i++;
        while (i < lines.length && !lines[i].trimLeft().startsWith(marker)) {
          code.add(lines[i]);
          i++;
        }
        i++; // closing fence (missing while streaming: fine)
        final lang = line.trim().replaceFirst(RegExp(r'^(```|~~~)\s*'), '').toLowerCase();
        if (lang == 'followups') continue; // shown as buttons under the answer
        out.add(MdBlock(lang == 'chart' ? MdKind.chart : MdKind.code, lines: code, lang: lang));
        continue;
      }
      if (line.trim().isEmpty) {
        flushPara();
        i++;
        continue;
      }
      final h = _headingRe.firstMatch(line);
      if (h != null) {
        flushPara();
        out.add(MdBlock(MdKind.heading, lines: [h.group(2)!], level: h.group(1)!.length));
        i++;
        continue;
      }
      if (_ruleRe.hasMatch(line)) {
        flushPara();
        out.add(MdBlock(MdKind.rule, lines: const []));
        i++;
        continue;
      }
      if (line.trimLeft().startsWith('|') && i + 1 < lines.length && _isTableSep(lines[i + 1])) {
        flushPara();
        final rows = <List<String>>[_cells(line)];
        i += 2;
        while (i < lines.length && lines[i].trimLeft().startsWith('|')) {
          rows.add(_cells(lines[i]));
          i++;
        }
        final width = rows.map((r) => r.length).reduce((a, b) => a > b ? a : b);
        out.add(MdBlock(MdKind.table, lines: const [], rows: [
          for (final r in rows) [...r, for (var k = r.length; k < width; k++) ''],
        ]));
        continue;
      }
      if (line.trimLeft().startsWith('>')) {
        flushPara();
        final q = <String>[];
        while (i < lines.length && lines[i].trimLeft().startsWith('>')) {
          q.add(lines[i].trimLeft().substring(1).trim());
          i++;
        }
        out.add(MdBlock(MdKind.quote, lines: q));
        continue;
      }
      if (_bullet.hasMatch(line) || _numbered.hasMatch(line)) {
        flushPara();
        final ordered = _numbered.hasMatch(line);
        final items = <String>[];
        final indents = <int>[];
        final numbers = <int>[];
        while (i < lines.length) {
          final m = ordered ? _numbered.firstMatch(lines[i]) : _bullet.firstMatch(lines[i]);
          final other = ordered ? _bullet.firstMatch(lines[i]) : _numbered.firstMatch(lines[i]);
          if (m != null) {
            indents.add((m.group(1)!.length ~/ 2).clamp(0, 3));
            numbers.add(ordered ? int.tryParse(m.group(2)!) ?? items.length + 1 : 0);
            items.add(m.group(ordered ? 3 : 3)!);
            i++;
          } else if (other != null && indents.isNotEmpty) {
            break;
          } else if (lines[i].startsWith('  ') && lines[i].trim().isNotEmpty && items.isNotEmpty) {
            items[items.length - 1] = '${items.last} ${lines[i].trim()}'; // wrapped item
            i++;
          } else {
            break;
          }
        }
        out.add(MdBlock(MdKind.list, lines: items, ordered: ordered, indents: indents, numbers: numbers));
        continue;
      }
      para.add(line);
      i++;
    }
    flushPara();
    return out;
  }

  static bool _isTableSep(String l) => RegExp(r'^\s*\|?\s*:?-{2,}:?\s*(\|\s*:?-{2,}:?\s*)*\|?\s*$').hasMatch(l);

  static List<String> _cells(String l) {
    var s = l.trim();
    if (s.startsWith('|')) s = s.substring(1);
    if (s.endsWith('|')) s = s.substring(0, s.length - 1);
    return [for (final c in s.split('|')) c.trim()];
  }
}

enum MdKind { paragraph, heading, list, code, table, quote, rule, chart }

class MdBlock {
  MdBlock(
    this.kind, {
    required this.lines,
    this.level = 0,
    this.ordered = false,
    this.indents = const [],
    this.numbers = const [],
    this.rows = const [],
    this.lang = '',
  });
  final MdKind kind;
  final String lang;
  final List<String> lines;
  final int level;
  final bool ordered;
  final List<int> indents;
  final List<int> numbers;
  final List<List<String>> rows;
}


class _CodeBlock extends StatefulWidget {
  const _CodeBlock({required this.code, required this.style});
  final String code;
  final TextStyle style;

  @override
  State<_CodeBlock> createState() => _CodeBlockState();
}

class _CodeBlockState extends State<_CodeBlock> {
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.code));
    if (!mounted) return;
    setState(() => _copied = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.aiSurface,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: context.aiBorder),
      ),
      child: Stack(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(10, 10, 40, 10),
            child: Text(widget.code,
                style: widget.style.copyWith(fontFamily: 'monospace', fontSize: (widget.style.fontSize ?? 14) - 1)),
          ),
          PositionedDirectional(
            top: 2,
            end: 2,
            child: IconButton(
              icon: Icon(_copied ? FluentIcons.check_mark : FluentIcons.copy, size: 12, color: theme.inactiveColor),
              onPressed: _copy,
            ),
          ),
        ],
      ),
    );
  }
}


class AiChartItem {
  const AiChartItem(this.label, this.value);
  final String label;
  final double value;
}

/// A simple bar chart a model can ask for with a fenced `chart` block:
/// `{"title":"Top apps","unit":"min","items":[{"label":"Safari","value":95}]}`.
class AiChartSpec {
  const AiChartSpec(this.title, this.unit, this.items);
  final String title;
  final String unit;
  final List<AiChartItem> items;

  static AiChartSpec? tryParse(String raw) {
    try {
      final j = jsonDecode(raw);
      if (j is! Map) return null;
      final list = j['items'];
      if (list is! List) return null;
      final items = <AiChartItem>[];
      for (final e in list) {
        if (e is! Map) continue;
        final label = e['label']?.toString().trim() ?? '';
        final v = e['value'];
        if (label.isEmpty || v is! num || !v.isFinite || v < 0) continue;
        items.add(AiChartItem(label.length > 40 ? '${label.substring(0, 40)}…' : label, v.toDouble()));
        if (items.length >= 12) break;
      }
      if (items.isEmpty) return null;
      final title = j['title']?.toString() ?? '';
      final unit = j['unit']?.toString() ?? '';
      return AiChartSpec(title.length > 80 ? title.substring(0, 80) : title, unit.length > 12 ? '' : unit, items);
    } catch (_) {
      return null;
    }
  }
}

class AiBarChart extends StatelessWidget {
  const AiBarChart({super.key, required this.spec, required this.style});
  final AiChartSpec spec;
  final TextStyle style;

  static String _num(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(v < 10 ? 1 : 0);

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    final maxV = spec.items.map((e) => e.value).fold<double>(0, (a, b) => a > b ? a : b);
    final small = style.copyWith(fontSize: (style.fontSize ?? 14) - 1);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.aiSurface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: context.aiBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (spec.title.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(spec.title, style: style.copyWith(fontWeight: FontWeight.w600)),
            ),
          for (final it in spec.items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  SizedBox(
                    width: 120,
                    child: Text(it.label, style: small, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: LayoutBuilder(builder: (context, c) {
                      final w = maxV <= 0 ? 0.0 : c.maxWidth * (it.value / maxV);
                      return Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Container(
                          width: w < 2 && it.value > 0 ? 2 : w,
                          height: 10,
                          decoration: BoxDecoration(
                            color: theme.accentColor.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(width: 8),
                  Text('${_num(it.value)}${spec.unit.isEmpty ? '' : ' ${spec.unit}'}', style: small),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
