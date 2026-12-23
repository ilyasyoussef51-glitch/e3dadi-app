import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/models.dart';

class PdfService {
  static final PdfService instance = PdfService._();
  PdfService._();

  pw.Font? _cairoFont;

  Future<pw.Font> _getArabicFont() async {
    if (_cairoFont != null) return _cairoFont!;
    final data = await rootBundle.load('assets/fonts/Cairo.ttf');
    _cairoFont = pw.Font.ttf(data);
    return _cairoFont!;
  }

  Future<File> generateLessonPdf(Lesson lesson, String subjectName, String levelName) async {
    final font = await _getArabicFont();
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        textDirection: pw.TextDirection.rtl,
        theme: pw.ThemeData.withFont(base: font, bold: font),
        build: (context) => [
          pw.Container(
            padding: const pw.EdgeInsets.all(14),
            decoration: pw.BoxDecoration(
              color: PdfColor.fromHex('#0D7377'),
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'إعدادي | E3DADI - $levelName | $subjectName',
                  style: const pw.TextStyle(color: PdfColors.white, fontSize: 12),
                ),
                pw.SizedBox(height: 6),
                pw.Text(
                  lesson.title,
                  style: pw.TextStyle(
                    color: PdfColors.white,
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  '${lesson.unitTitle} • الدورة ${lesson.term}',
                  style: const pw.TextStyle(color: PdfColors.white, fontSize: 11),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 14),
          pw.Text('ملخص الدرس:', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 4),
          pw.Text(lesson.summary, style: const pw.TextStyle(fontSize: 12)),
          pw.SizedBox(height: 12),
          pw.Text('الشرح المفصل:', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 4),
          pw.Text(lesson.explanation, style: const pw.TextStyle(fontSize: 12)),
          if (lesson.rules.isNotEmpty) ...[
            pw.SizedBox(height: 12),
            pw.Text('القواعد والمفاهيم الأساسية:', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 4),
            ...lesson.rules.map((r) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 3),
                  child: pw.Text('• $r', style: const pw.TextStyle(fontSize: 12)),
                )),
          ],
          if (lesson.examples.isNotEmpty) ...[
            pw.SizedBox(height: 12),
            pw.Text('أمثلة تطبيقية:', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 4),
            ...lesson.examples.map((e) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 3),
                  child: pw.Text('- $e', style: const pw.TextStyle(fontSize: 12)),
                )),
          ],
          if (lesson.comprehensionQuestions.isNotEmpty) ...[
            pw.SizedBox(height: 12),
            pw.Text('أسئلة الفهم:', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 4),
            ...lesson.comprehensionQuestions.map((q) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 6),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('س: ${q.question}', style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold)),
                      pw.Text('ج: ${q.answer}', style: const pw.TextStyle(fontSize: 11)),
                    ],
                  ),
                )),
          ],
        ],
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final pdfDir = Directory('${dir.path}/e3dadi_pdfs');
    if (!await pdfDir.exists()) await pdfDir.create(recursive: true);
    final file = File('${pdfDir.path}/lesson_${lesson.id}.pdf');
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  Future<File> generateExamPdf(Exam exam, String subjectName, String levelName) async {
    final font = await _getArabicFont();
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        textDirection: pw.TextDirection.rtl,
        theme: pw.ThemeData.withFont(base: font, bold: font),
        build: (context) => [
          pw.Container(
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColor.fromHex('#0D7377'), width: 1.5),
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text('إعدادي | $levelName - $subjectName', style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold)),
                pw.Text(exam.title, style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
                pw.Text('الموسم الدراسي: ${exam.academicYear} | المدة: ${exam.durationMinutes} دقيقة | ${exam.categoryAr}',
                    style: const pw.TextStyle(fontSize: 11)),
              ],
            ),
          ),
          pw.SizedBox(height: 14),
          pw.Text('الأسئلة:', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          ...exam.questions.asMap().entries.map((entry) {
            final idx = entry.key + 1;
            final q = entry.value;
            return pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 10),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('$idx) ${q.prompt} (${q.points} نقط)',
                      style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold)),
                  if (q.options.isNotEmpty)
                    pw.Text('الاختيارات: ${q.options.join('  |  ')}', style: const pw.TextStyle(fontSize: 11)),
                ],
              ),
            );
          }),
          pw.SizedBox(height: 12),
          pw.Text('سلم التنقيط:', style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
          pw.Text(exam.gradingScale, style: const pw.TextStyle(fontSize: 11)),
          pw.SizedBox(height: 12),
          pw.Text('التصحيح النموذجي:', style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
          pw.Text(exam.modelCorrection, style: const pw.TextStyle(fontSize: 11)),
        ],
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final pdfDir = Directory('${dir.path}/e3dadi_pdfs');
    if (!await pdfDir.exists()) await pdfDir.create(recursive: true);
    final file = File('${pdfDir.path}/exam_${exam.id}.pdf');
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  Future<void> previewAndSharePdf(File file, String title) async {
    final bytes = await file.readAsBytes();
    await Printing.layoutPdf(
      name: '$title.pdf',
      onLayout: (_) async => bytes,
    );
  }
}
