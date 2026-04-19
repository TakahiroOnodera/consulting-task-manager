import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class MarkdownPdfBuilder {
  final pw.Font _font;
  final pw.Font _boldFont;

  MarkdownPdfBuilder({required pw.Font font, required pw.Font boldFont})
      : _font = font,
        _boldFont = boldFont;

  List<pw.Widget> build(String markdown) {
    final blocks = _parseBlocks(markdown);
    return blocks.map(_renderBlock).toList();
  }

  // --- Block parsing ---

  List<_Block> _parseBlocks(String markdown) {
    final lines = markdown.split('\n');
    final blocks = <_Block>[];
    int i = 0;

    while (i < lines.length) {
      final line = lines[i];

      // 空行
      if (line.trim().isEmpty) {
        i++;
        continue;
      }

      // 水平線
      if (RegExp(r'^-{3,}$').hasMatch(line.trim())) {
        blocks.add(_Block.hr());
        i++;
        continue;
      }

      // 見出し
      if (line.startsWith('# ')) {
        blocks.add(_Block.heading(line.substring(2).trim(), 1));
        i++;
        continue;
      }
      if (line.startsWith('## ')) {
        blocks.add(_Block.heading(line.substring(3).trim(), 2));
        i++;
        continue;
      }
      if (line.startsWith('### ')) {
        blocks.add(_Block.heading(line.substring(4).trim(), 3));
        i++;
        continue;
      }

      // テーブル
      if (line.trimLeft().startsWith('|')) {
        final tableLines = <String>[];
        while (i < lines.length && lines[i].trimLeft().startsWith('|')) {
          tableLines.add(lines[i]);
          i++;
        }
        blocks.add(_Block.table(tableLines));
        continue;
      }

      // 引用
      if (line.startsWith('> ')) {
        final quoteLines = <String>[];
        while (i < lines.length && lines[i].startsWith('> ')) {
          quoteLines.add(lines[i].substring(2));
          i++;
        }
        blocks.add(_Block.blockquote(quoteLines.join('\n')));
        continue;
      }

      // リスト
      if (line.startsWith('- ') || line.startsWith('* ')) {
        final items = <String>[];
        while (i < lines.length &&
            (lines[i].startsWith('- ') || lines[i].startsWith('* '))) {
          items.add(lines[i].substring(2));
          i++;
        }
        blocks.add(_Block.list(items));
        continue;
      }

      // 段落
      blocks.add(_Block.paragraph(line.trim()));
      i++;
    }

    return blocks;
  }

  // --- Block rendering ---

  pw.Widget _renderBlock(_Block block) {
    switch (block.type) {
      case _BlockType.heading:
        return _renderHeading(block);
      case _BlockType.paragraph:
        return _renderParagraph(block);
      case _BlockType.list:
        return _renderList(block);
      case _BlockType.table:
        return _renderTable(block);
      case _BlockType.blockquote:
        return _renderBlockquote(block);
      case _BlockType.hr:
        return _renderHr();
    }
  }

  pw.Widget _renderHeading(_Block block) {
    final sizes = {1: 20.0, 2: 16.0, 3: 13.0};
    final topPadding = block.level == 1 ? 0.0 : 10.0;
    return pw.Padding(
      padding: pw.EdgeInsets.only(top: topPadding, bottom: 6),
      child: pw.Text(
        _stripEmoji(block.text),
        style: pw.TextStyle(font: _boldFont, fontSize: sizes[block.level]!),
      ),
    );
  }

  pw.Widget _renderParagraph(_Block block) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 4),
      child: pw.RichText(
        text: pw.TextSpan(
          children: _parseInline(block.text),
        ),
      ),
    );
  }

  pw.Widget _renderList(_Block block) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 4),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: block.items
            .map((item) => pw.Padding(
                  padding: const pw.EdgeInsets.only(left: 12, bottom: 2),
                  child: pw.RichText(
                    text: pw.TextSpan(
                      children: [
                        pw.TextSpan(
                          text: '• ',
                          style:
                              pw.TextStyle(font: _font, fontSize: 11),
                        ),
                        ..._parseInline(item),
                      ],
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }

  pw.Widget _renderTable(_Block block) {
    final rows = block.tableRows;
    if (rows.isEmpty) return pw.SizedBox();

    // セパレータ行（|---|）を除外
    final dataRows = rows
        .where((row) => !RegExp(r'^\|[-|\s:]+\|$').hasMatch(row.trim()))
        .toList();

    if (dataRows.isEmpty) return pw.SizedBox();

    final parsedRows = dataRows.map(_parseTableRow).toList();
    final colCount =
        parsedRows.map((r) => r.length).reduce((a, b) => a > b ? a : b);

    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
        children: parsedRows.asMap().entries.map((entry) {
          final isHeader = entry.key == 0;
          final cells = entry.value;
          return pw.TableRow(
            decoration: isHeader
                ? const pw.BoxDecoration(color: PdfColors.grey200)
                : null,
            children: List.generate(colCount, (ci) {
              final text = ci < cells.length ? cells[ci] : '';
              return pw.Padding(
                padding: const pw.EdgeInsets.all(4),
                child: pw.Text(
                  _stripEmoji(text.trim()),
                  style: pw.TextStyle(
                    font: isHeader ? _boldFont : _font,
                    fontSize: 10,
                  ),
                ),
              );
            }),
          );
        }).toList(),
      ),
    );
  }

  pw.Widget _renderBlockquote(_Block block) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Container(
        decoration: const pw.BoxDecoration(
          border: pw.Border(
            left: pw.BorderSide(color: PdfColors.grey400, width: 3),
          ),
          color: PdfColors.grey100,
        ),
        padding: const pw.EdgeInsets.all(8),
        child: pw.RichText(
          text: pw.TextSpan(
            children: _parseInline(block.text)
                .map((s) => pw.TextSpan(
                      text: s.text,
                      style: (s.style ?? pw.TextStyle(font: _font))
                          .copyWith(fontSize: 10, color: PdfColors.grey700),
                    ))
                .toList(),
          ),
        ),
      ),
    );
  }

  pw.Widget _renderHr() {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 8),
      child: pw.Divider(color: PdfColors.grey400),
    );
  }

  // --- Inline parsing (bold, italic) ---

  List<pw.TextSpan> _parseInline(String text) {
    final spans = <pw.TextSpan>[];
    final cleaned = _stripEmoji(text);
    // 太字(**text**)とイタリック(*text*)を両方マッチ
    final regex = RegExp(r'\*\*(.+?)\*\*|\*(.+?)\*');
    int last = 0;

    for (final match in regex.allMatches(cleaned)) {
      if (match.start > last) {
        spans.add(pw.TextSpan(
          text: cleaned.substring(last, match.start),
          style: pw.TextStyle(font: _font, fontSize: 11),
        ));
      }
      final isBold = match.group(1) != null;
      spans.add(pw.TextSpan(
        text: isBold ? match.group(1) : match.group(2),
        style: pw.TextStyle(
          font: isBold ? _boldFont : _font,
          fontSize: 11,
          fontStyle: isBold ? null : pw.FontStyle.italic,
        ),
      ));
      last = match.end;
    }

    if (last < cleaned.length) {
      spans.add(pw.TextSpan(
        text: cleaned.substring(last),
        style: pw.TextStyle(font: _font, fontSize: 11),
      ));
    }

    return spans.isEmpty
        ? [pw.TextSpan(text: cleaned, style: pw.TextStyle(font: _font, fontSize: 11))]
        : spans;
  }

  List<String> _parseTableRow(String row) {
    final trimmed = row.trim();
    final inner = trimmed.startsWith('|') ? trimmed.substring(1) : trimmed;
    final cells = inner.split('|');
    if (cells.isNotEmpty && cells.last.trim().isEmpty) {
      return cells.sublist(0, cells.length - 1);
    }
    return cells;
  }

  String _stripEmoji(String text) {
    return text
        .replaceAll(
          RegExp(
            r'[\u{1F000}-\u{1FFFF}]|[\u{2600}-\u{27BF}]|[\u{2300}-\u{23FF}]'
            r'|[\u{FE00}-\u{FEFF}]|[\u{200D}]',
            unicode: true,
          ),
          '',
        )
        .replaceAll(RegExp(r'[⚠✓✗→←↑↓★☆■□▶◀©®™°]'), '')
        .trim();
  }
}

// --- Data classes ---

enum _BlockType { heading, paragraph, list, table, blockquote, hr }

class _Block {
  final _BlockType type;
  final String text;
  final int level;
  final List<String> items;
  final List<String> tableRows;

  _Block._({
    required this.type,
    this.text = '',
    this.level = 1,
    this.items = const [],
    this.tableRows = const [],
  });

  factory _Block.heading(String text, int level) =>
      _Block._(type: _BlockType.heading, text: text, level: level);

  factory _Block.paragraph(String text) =>
      _Block._(type: _BlockType.paragraph, text: text);

  factory _Block.list(List<String> items) =>
      _Block._(type: _BlockType.list, items: items);

  factory _Block.table(List<String> rows) =>
      _Block._(type: _BlockType.table, tableRows: rows);

  factory _Block.blockquote(String text) =>
      _Block._(type: _BlockType.blockquote, text: text);

  factory _Block.hr() => _Block._(type: _BlockType.hr);
}
