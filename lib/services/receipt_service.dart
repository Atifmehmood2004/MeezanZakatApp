import 'dart:typed_data';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/donation.dart';

class ReceiptService {
  static String amountInWords(double value) {
    const ones = ['', 'ONE', 'TWO', 'THREE', 'FOUR', 'FIVE', 'SIX', 'SEVEN', 'EIGHT', 'NINE',
      'TEN', 'ELEVEN', 'TWELVE', 'THIRTEEN', 'FOURTEEN', 'FIFTEEN', 'SIXTEEN',
      'SEVENTEEN', 'EIGHTEEN', 'NINETEEN'];
    const tens = ['', '', 'TWENTY', 'THIRTY', 'FORTY', 'FIFTY', 'SIXTY', 'SEVENTY', 'EIGHTY', 'NINETY'];
    String underThousand(int n) {
      final parts = <String>[];
      if (n >= 100) { parts.add('${ones[n ~/ 100]} HUNDRED'); n %= 100; }
      if (n >= 20) { parts.add(tens[n ~/ 10]); if (n % 10 > 0) parts.add(ones[n % 10]); }
      else if (n > 0) { parts.add(ones[n]); }
      return parts.join(' ');
    }
    int n = value.floor();
    if (n == 0) return 'ZERO RUPEES ONLY';
    final parts = <String>[];
    final crore = n ~/ 10000000; n %= 10000000;
    final lakh = n ~/ 100000; n %= 100000;
    final thousand = n ~/ 1000; n %= 1000;
    if (crore > 0) parts.add('${underThousand(crore)} CRORE');
    if (lakh > 0) parts.add('${underThousand(lakh)} LAKH');
    if (thousand > 0) parts.add('${underThousand(thousand)} THOUSAND');
    if (n > 0) parts.add(underThousand(n));
    return '${parts.join(' ')} RUPEES ONLY';
  }

  static Future<Uint8List> build(Donation d) async {
    final doc = pw.Document();
    final purple = PdfColor.fromHex('#51246B');
    final green = PdfColor.fromHex('#16845B');
    final gold = PdfColor.fromHex('#D9A900');
    final date = DateFormat('dd/MM/yyyy HH:mm:ss').format(d.date);
    doc.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.symmetric(horizontal: 42, vertical: 38),
      build: (_) => pw.Column(children: [
        pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
          pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text('Meezan Bank', style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold, color: purple)),
            pw.Text('The Premier Islamic Bank', style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
          ]),
          pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
            pw.Text('E-Receipt', style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold, color: PdfColors.black)),
            pw.Text('Date $date', style: pw.TextStyle(fontSize: 9, color: purple)),
            pw.Text('Reference # ${d.id}', style: pw.TextStyle(fontSize: 9, color: purple)),
          ]),
        ]),
        pw.SizedBox(height: 36),
        pw.Text(d.donorName.toUpperCase(), style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: purple)),
        pw.SizedBox(height: 6),
        pw.Text('You have successfully transferred', style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
        pw.SizedBox(height: 12),
        pw.Text('Rs. ${NumberFormat('#,##0.00').format(d.amount)}',
          style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold, color: PdfColors.black)),
        pw.SizedBox(height: 6),
        pw.Text('(${amountInWords(d.amount)})', textAlign: pw.TextAlign.center,
          style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: purple)),
        pw.SizedBox(height: 26),
        pw.Text('From', style: pw.TextStyle(color: green, fontWeight: pw.FontWeight.bold, fontSize: 10)),
        pw.SizedBox(height: 4),
        pw.Text('Account Number', style: pw.TextStyle(color: purple, fontSize: 9)),
        pw.SizedBox(height: 4),
        pw.Text(d.donorAccount, style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 16),
        pw.Text('↓', style: pw.TextStyle(fontSize: 36, color: gold, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 12),
        pw.Text('To', style: pw.TextStyle(color: green, fontWeight: pw.FontWeight.bold, fontSize: 10)),
        pw.SizedBox(height: 6),
        pw.Text(d.ngoName.toUpperCase(), style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold, color: purple), textAlign: pw.TextAlign.center),
        pw.SizedBox(height: 4),
        pw.Text('Account Number', style: pw.TextStyle(color: purple, fontSize: 9)),
        pw.SizedBox(height: 4),
        pw.Text(d.ngoAccount, style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 14),
        pw.Text('Purpose for Payment : ${d.purpose}', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
        pw.Spacer(),
        pw.Divider(color: PdfColors.grey300),
        pw.SizedBox(height: 8),
        pw.Text('Thank you for using Meezan Internet Banking', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 5),
        pw.Text('This is auto generated receipt therefore no signature is required.',
          textAlign: pw.TextAlign.center, style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700)),
        pw.SizedBox(height: 5),
        pw.Text('www.meezanbank.com | 24/7 call center 111-331-331 & 331-332', style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
      ]),
    ));
    return doc.save();
  }

  static Future<void> preview(Donation donation) async {
    final bytes = await build(donation);
    await Printing.layoutPdf(onLayout: (_) async => bytes);
  }

  static Future<void> share(Donation donation) async {
    final bytes = await build(donation);
    await Printing.sharePdf(bytes: bytes, filename: 'Meezan_EReceipt_${donation.id}.pdf');
  }
}
