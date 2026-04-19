import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../../core/utils/markdown_pdf_builder.dart';
import '../../providers/report/report_providers.dart';

class ReportPage extends ConsumerWidget {
  const ReportPage({super.key});

  Future<void> _downloadPdf(String content) async {
    final pdf = pw.Document();
    final font = await PdfGoogleFonts.notoSansJPRegular();
    final boldFont = await PdfGoogleFonts.notoSansJPBold();

    final builder = MarkdownPdfBuilder(font: font, boldFont: boldFont);

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (context) => builder.build(content),
      ),
    );

    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: '週次レポート_${DateTime.now().year}'
          '${DateTime.now().month.toString().padLeft(2, '0')}'
          '${DateTime.now().day.toString().padLeft(2, '0')}.pdf',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(weeklyReportProvider);

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '週次レポート',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(
                        '公開タスクをもとにClaudeが自動生成します',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                if (state.content.isNotEmpty) ...[
                  IconButton(
                    icon: const Icon(Icons.picture_as_pdf),
                    onPressed: () => _downloadPdf(state.content),
                    tooltip: 'PDFダウンロード',
                  ),
                  IconButton(
                    icon: const Icon(Icons.refresh),
                    onPressed: state.isGenerating
                        ? null
                        : () => ref
                            .read(weeklyReportProvider.notifier)
                            .generate(),
                    tooltip: '再生成',
                  ),
                ],
              ],
            ),
          ),
          if (state.error != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                color: Theme.of(context).colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    state.error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ),
            ),
          Expanded(
            child: state.isGenerating
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text('Claudeがレポートを生成中...'),
                      ],
                    ),
                  )
                : state.content.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.summarize_outlined,
                                size: 64, color: Colors.grey),
                            const SizedBox(height: 16),
                            const Text('週次レポートを生成しましょう'),
                            const SizedBox(height: 8),
                            FilledButton.icon(
                              onPressed: () => ref
                                  .read(weeklyReportProvider.notifier)
                                  .generate(),
                              icon: const Icon(Icons.auto_awesome),
                              label: const Text('レポートを生成'),
                            ),
                          ],
                        ),
                      )
                    : Markdown(
                        data: state.content,
                        padding: const EdgeInsets.all(16),
                      ),
          ),
        ],
      ),
    );
  }
}
