import 'dart:typed_data' as td;

import 'package:domain/library.dart';
import 'package:flutter/services.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';
import 'package:sunmi_printer_plus/sunmi_printer_plus.dart';

class SumniPrinterService {
  static final SumniPrinterService _instance = SumniPrinterService._internal();

  factory SumniPrinterService() => _instance;

  ReceiptsRepo? _receiptsRepo;

  SumniPrinterService._internal();

  static get instance => _instance;

  Future<void> initPrinter() async {
    _receiptsRepo = FlutterInjections.get<ReceiptsRepo>();
    await SunmiPrinter.bindingPrinter();
  }

  Future<void> printBillTest(ReceiptDetailModel receipt) async {
    printBillFromDetail(getDummyReceipt());
  }

  Future<void> printBillFromDetail(ReceiptDetailModel data) async {
    await SunmiPrinter.startTransactionPrint(true);

    //---------------- HEADER -----------------
    await SunmiPrinter.printText(
      "SERVICE MY CAR",
      style: SunmiTextStyle(
        bold: true,
        fontSize: 30,
        align: SunmiPrintAlign.CENTER,
      ),
    );

    await SunmiPrinter.printText(
      "Official Receipt",
      style: SunmiTextStyle(
        bold: true,
        fontSize: 24,
        align: SunmiPrintAlign.CENTER,
      ),
    );

    await SunmiPrinter.line();
    await SunmiPrinter.lineWrap(1);

    //---------------- RECEIPT INFO -----------------
    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "Receipt No:",
          width: 6,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(text: data.receiptNumber ?? "", width: 6),
      ],
    );
    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "Transaction ID:",
          width: 6,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(text: data.transactionNo ?? "", width: 6),
      ],
    );
    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "Created:",
          width: 6,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(text: data.createDateTime ?? "", width: 6),
      ],
    );

    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "Location:",
          width: 6,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(text: data.location ?? "", width: 6),
      ],
    );

    await SunmiPrinter.line();
    await SunmiPrinter.lineWrap(1);

    //---------------- CUSTOMER INFO -----------------
    await SunmiPrinter.printText(
      "Customer Information",
      style: SunmiTextStyle(bold: true, fontSize: 22),
    );
    await SunmiPrinter.line();

    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(text: "Name:", width: 6, style: SunmiTextStyle(bold: true)),
        SunmiColumn(text: data.customerName ?? "-", width: 6),
      ],
    );

    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(text: "Code:", width: 6, style: SunmiTextStyle(bold: true)),
        SunmiColumn(text: data.customerCode ?? "-", width: 6),
      ],
    );

    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "Phone:",
          width: 6,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(text: data.phone ?? "-", width: 6),
      ],
    );

    await SunmiPrinter.line();
    await SunmiPrinter.lineWrap(1);

    //---------------- PAYMENT INFO -----------------
    await SunmiPrinter.printText(
      "Payment Information",
      style: SunmiTextStyle(bold: true, fontSize: 22),
    );
    await SunmiPrinter.line();

    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "Payment:",
          width: 6,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(text: data.paymentCategoryType ?? "", width: 6),
      ],
    );

    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(text: "Bank:", width: 6, style: SunmiTextStyle(bold: true)),
        SunmiColumn(text: data.bankName ?? "-", width: 6),
      ],
    );

    await SunmiPrinter.line();
    await SunmiPrinter.lineWrap(1);

    //---------------- AMOUNT -----------------
    await SunmiPrinter.printText(
      "Amount Details",
      style: SunmiTextStyle(bold: true, fontSize: 22),
    );

    await SunmiPrinter.line();

    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "Amount:",
          width: 6,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(
          text: "${data.amount ?? '0'} ${data.currency ?? ''}",
          width: 6,
          style: SunmiTextStyle(bold: true, fontSize: 26),
        ),
      ],
    );

    await SunmiPrinter.lineWrap(1);

    //---------------- FOOTER -----------------
    await SunmiPrinter.line();

    await SunmiPrinter.printText(
      "Thank you for your payment!",
      style: SunmiTextStyle(
        align: SunmiPrintAlign.CENTER,
        fontSize: 22,
        bold: true,
      ),
    );

    await SunmiPrinter.printText(
      "Powered by Service My Car",
      style: SunmiTextStyle(align: SunmiPrintAlign.CENTER),
    );

    //---------------- CUT & EXIT -----------------
    await SunmiPrinter.lineWrap(4); // REQUIRED for cutting
    await SunmiPrinter.cutPaper(); // CUT
    await SunmiPrinter.exitTransactionPrint(true); // REQUIRED
  }

  Future<Uint8List> _loadImageFromAssets(String path) async {
    final ByteData data = await rootBundle.load(path);
    return data.buffer.asUint8List();
  }

  Future<Uint8List> _loadImageFromNetwork(String url) async {
    var data = await _receiptsRepo?.loadImageFromUrl(url) ?? Uint8List(0);
    return data.buffer.asUint8List();
  }

  String normalizeMultiline(String text) {
    return text
        .replaceAll(r'\n', '\n')
        .split('\n')
        .map((e) => e.trim())
        .join('\n');
  }

  //TODO ----> here is sumni printer receipt from the provided bhawan voucher
  /// Deprecated.
  ///
  /// Use [printReceiptVoucherStable] instead.
  @Deprecated('Use printReceiptVoucherStable instead.')
  Future<void> printBillFromDetailLatest(ReceiptDetailModel data) async {
    await SunmiPrinter.startTransactionPrint(true);
    final td.Uint8List logoBytes =
        data.logoUrl != null
            ? await _loadImageFromNetwork(data.logoUrl ?? "")
            : await _loadImageFromAssets(Assets.imagesBigLogoI);
    // ================= LOGO =================
    await SunmiPrinter.printImage(logoBytes, align: SunmiPrintAlign.CENTER);

    await SunmiPrinter.lineWrap(1);

    // ================= COMPANY HEADER =================
    await SunmiPrinter.printText(
      "${data.companyNameEng}",
      style: SunmiTextStyle(
        bold: true,
        align: SunmiPrintAlign.CENTER,
        fontSize: 22,
      ),
    );

    await SunmiPrinter.printText(
      normalizeMultiline(data.companyAddressEng ?? ""),
      style: SunmiTextStyle(align: SunmiPrintAlign.CENTER, fontSize: 18),
    );

    await SunmiPrinter.line();
    await SunmiPrinter.lineWrap(1);

    // ================= TITLE =================
    await SunmiPrinter.printText(
      "RECEIPT VOUCHER",
      style: SunmiTextStyle(
        bold: true,
        fontSize: 26,
        align: SunmiPrintAlign.CENTER,
      ),
    );

    await SunmiPrinter.printText(
      "قسيمة الاستلام",
      style: SunmiTextStyle(
        fontSize: 22,
        align: SunmiPrintAlign.CENTER,
        bold: true,
      ),
    );

    await SunmiPrinter.line();
    await SunmiPrinter.lineWrap(1);

    // ================= RECEIPT INFO =================
    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "Receipt No",
          width: 7,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(text: data.receiptNumber ?? "RVC0000368", width: 7),
      ],
    );

    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "Customer Code",
          width: 7,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(text: data.customerCode ?? "ZTBLAK005", width: 7),
      ],
    );

    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(text: "Date", width: 4, style: SunmiTextStyle(bold: true)),
        SunmiColumn(
          text: data.createDateTime?.toPrintableDate() ?? "15-12-2025",
          width: 8,
          style: SunmiTextStyle(fontSize: 18),
        ),
      ],
    );

    await SunmiPrinter.line();
    await SunmiPrinter.lineWrap(1);
    await SunmiPrinter.printText("");

    // ================= RECEIVED FROM =================
    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "Received From",
          width: 5,
          style: SunmiTextStyle(bold: true, fontSize: 18),
        ),
        SunmiColumn(
          text: data.customerName ?? "KHALIFA RENT A CAR LLC",
          width: 7,
          style: SunmiTextStyle(fontSize: 18, bold: true),
        ),
      ],
    );

    await SunmiPrinter.lineWrap(1);

    // ================= AMOUNT =================
    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "The Sum of",
          width: 7,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(
          text: "${data.amount ?? "174403.95"} ${data.currency ?? "AED"}",
          width: 5,
          style: SunmiTextStyle(bold: true, fontSize: 22),
        ),
      ],
    );

    await SunmiPrinter.lineWrap(1);

    await SunmiPrinter.printText(
      "In Words:",
      style: SunmiTextStyle(bold: true),
    );

    await SunmiPrinter.printText(
      (data.amountInEnglish?.isNotEmpty == true)
          ? data.amountInEnglish!
          : "One Hundred and Seventy Four Thousand Four Hundred and Three Dirhams and Ninety Five Fils",
    );

    await SunmiPrinter.printText(
      (data.amountInArabic?.isNotEmpty == true)
          ? data.amountInArabic!
          : "واحد مائة وسبعون ألف وأربعمائة وثلاثة دراهم وخمسة وتسعون فلساً",
    );

    await SunmiPrinter.line();
    await SunmiPrinter.lineWrap(1);

    // ================= PAYMENT DETAILS =================
    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "In Settlement of",
          width: 7,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(text: data.paymentCategoryType ?? "Cheque", width: 3),
      ],
    );

    if (data.paymentCategoryType?.toLowerCase() == "cheque") {
      await SunmiPrinter.printRow(
        cols: [
          SunmiColumn(
            text: "Cheque No",
            width: 5,
            style: SunmiTextStyle(bold: true),
          ),
          SunmiColumn(
            text: data.chequeNo?.isNotEmpty == true ? data.chequeNo! : "028317",
            width: 7,
          ),
        ],
      );

      await SunmiPrinter.printRow(
        cols: [
          SunmiColumn(
            text: "Cheque Date",
            width: 5,
            style: SunmiTextStyle(bold: true),
          ),
          SunmiColumn(
            text: data.chequeDate?.toPrintableDate() ?? "30-11-2025",
            width: 7,
          ),
        ],
      );

      await SunmiPrinter.printRow(
        cols: [
          SunmiColumn(
            text: "Bank",
            width: 5,
            style: SunmiTextStyle(bold: true),
          ),
          SunmiColumn(text: data.bankName ?? "Emirates NBD", width: 7),
        ],
      );
    }
    if (data.paymentCategoryType?.toLowerCase() == "bank transfer") {
      await SunmiPrinter.printRow(
        cols: [
          SunmiColumn(
            text: "Bank",
            width: 5,
            style: SunmiTextStyle(bold: true),
          ),
          SunmiColumn(text: data.bankName ?? "Emirates NBD", width: 7),
        ],
      );
    }

    if (data.paymentCategoryType?.toLowerCase() == "cheque") {
      await SunmiPrinter.lineWrap(1);

      await SunmiPrinter.printText(
        "Cheque Subject to Realisation",
        style: SunmiTextStyle(bold: true),
      );
    }

    await SunmiPrinter.line();
    await SunmiPrinter.lineWrap(1);
    await SunmiPrinter.line(type: "dotted");

    // ================= SYSTEM INFO =================
    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "System Receipt No",
          width: 7,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(text: data.transactionNo ?? "1425002530", width: 5),
      ],
    );

    await SunmiPrinter.printRow(
      cols: [
        SunmiColumn(
          text: "Reg Date",
          width: 4,
          style: SunmiTextStyle(bold: true),
        ),
        SunmiColumn(
          text: data.createDateTime?.toPrintableDate() ?? "15-12-2025",
          width: 8,
          style: SunmiTextStyle(fontSize: 18),
        ),
      ],
    );

    await SunmiPrinter.line();
    await SunmiPrinter.lineWrap(1);

    // ================= FOOTER =================
    await SunmiPrinter.printText(
      "This is a system-generated receipt.\nNo signature is required.",
      style: SunmiTextStyle(align: SunmiPrintAlign.CENTER, fontSize: 18),
    );

    await SunmiPrinter.lineWrap(4);
    await SunmiPrinter.printText("");
    await SunmiPrinter.cutPaper();
    await SunmiPrinter.exitTransactionPrint(true);
  }

  Future<void> printReceiptVoucherStable(ReceiptDetailModel data) async {
    Future<void> safe(
      Future<void> Function() action, {
      int milliseconds = 50,
    }) async {
      await action();
      await Future.delayed(Duration(milliseconds: milliseconds));
    }

    await SunmiPrinter.startTransactionPrint(false);

    // ================= LOGO =================
    final Uint8List logoBytes =
        data.logoUrl != null && data.logoUrl!.isNotEmpty
            ? await _loadImageFromNetwork(data.logoUrl!)
            : await _loadImageFromAssets(Assets.imagesBigLogoI);

    await safe(
      () => SunmiPrinter.printImage(logoBytes, align: SunmiPrintAlign.CENTER),
    );

    await safe(() => SunmiPrinter.lineWrap(1));

    // ================= COMPANY HEADER =================
    await safe(
      () => SunmiPrinter.printText(
        data.companyNameEng ?? "",
        style: SunmiTextStyle(
          bold: true,
          fontSize: 24,
          align: SunmiPrintAlign.CENTER,
        ),
      ),
    );

    if (data.companyAddressEng?.isNotEmpty == true) {
      await safe(
        () => SunmiPrinter.printText(
          normalizeMultiline(data.companyAddressEng!),
          style: SunmiTextStyle(fontSize: 18, align: SunmiPrintAlign.CENTER),
        ),
      );
    }

    await safe(() => SunmiPrinter.line());
    await safe(() => SunmiPrinter.lineWrap(2));

    // ================= TITLE =================
    await safe(
      () => SunmiPrinter.printText(
        "RECEIPT VOUCHER",
        style: SunmiTextStyle(
          bold: true,
          fontSize: 26,
          align: SunmiPrintAlign.CENTER,
        ),
      ),
    );

    await safe(
      () => SunmiPrinter.printText(
        "قسيمة الاستلام",
        style: SunmiTextStyle(
          bold: true,
          fontSize: 22,
          align: SunmiPrintAlign.CENTER,
        ),
      ),
    );

    await safe(() => SunmiPrinter.line());
    await safe(() => SunmiPrinter.lineWrap(2));
    await safe(() => SunmiPrinter.line(type: "dashed"));
    await safe(
      () => SunmiPrinter.printText(
        "-----------------------------",
        style: SunmiTextStyle(align: SunmiPrintAlign.CENTER),
      ),
    );

    // ================= RECEIPT META =================
    await safe(
      () => SunmiPrinter.printRow(
        cols: [
          SunmiColumn(
            text: "Receipt No",
            width: 6,
            style: SunmiTextStyle(bold: true),
          ),
          SunmiColumn(text: data.receiptNumber ?? "", width: 6),
        ],
      ),
    );

    await safe(
      () => SunmiPrinter.printRow(
        cols: [
          SunmiColumn(
            text: "Customer Code",
            width: 6,
            style: SunmiTextStyle(bold: true),
          ),
          SunmiColumn(text: data.customerCode ?? "", width: 6),
        ],
      ),
    );

    await safe(
      () => SunmiPrinter.printRow(
        cols: [
          SunmiColumn(
            text: "Date",
            width: 6,
            style: SunmiTextStyle(bold: true),
          ),
          SunmiColumn(
            text: data.createDateTime?.toPrintableDate() ?? "",
            width: 6,
          ),
        ],
      ),
    );

    await safe(() => SunmiPrinter.printText("    "));
    await safe(() => SunmiPrinter.lineWrap(1), milliseconds: 100);

    // ================= RECEIVED FROM =================

    await safe(
      () => SunmiPrinter.printRow(
        cols: [
          SunmiColumn(text: "Received From", width: 6),
          SunmiColumn(
            text: data.customerName ?? "",
            width: 6,
            style: SunmiTextStyle(bold: true, fontSize: 20),
          ),
        ],
      ),
    );

    // await safe(
    //   () => SunmiPrinter.printText(
    //     "Received From",
    //     style: SunmiTextStyle(bold: false),
    //   ),
    // );
    //
    // await safe(
    //   () => SunmiPrinter.printText(
    //     data.customerName ?? "",
    //     style: SunmiTextStyle(
    //       bold: true,
    //       fontSize: 22,
    //       align: SunmiPrintAlign.RIGHT,
    //     ),
    //   ),
    // );
    await safe(() => SunmiPrinter.line(type: "dashed"));
    await safe(() => SunmiPrinter.lineWrap(1));
    await safe(() => SunmiPrinter.lineWrap(1));
    await safe(() => SunmiPrinter.printText(""));

    // ================= AMOUNT =================

    await safe(
      () => SunmiPrinter.printRow(
        cols: [
          SunmiColumn(text: "The Sum of", width: 6),
          SunmiColumn(
            text:
                "${data.amount?.formatAmount2Decimals() ?? "0.00"} ${data.currency ?? ""}",
            width: 6,
            style: SunmiTextStyle(bold: true, fontSize: 22),
          ),
        ],
      ),
    );

    // await safe(
    //   () => SunmiPrinter.printText(
    //     "The Sum of",
    //     style: SunmiTextStyle(bold: false),
    //   ),
    // );
    //
    // await safe(
    //   () => SunmiPrinter.printText(
    //     "${data.amount ?? ""} ${data.currency ?? ""}",
    //     style: SunmiTextStyle(
    //       bold: true,
    //       fontSize: 26,
    //       align: SunmiPrintAlign.RIGHT,
    //     ),
    //   ),
    // );

    await safe(() => SunmiPrinter.lineWrap(1));

    await safe(
      () => SunmiPrinter.printText(
        "In Words:",
        style: SunmiTextStyle(bold: true),
      ),
    );

    if (data.amountInEnglish?.isNotEmpty == true) {
      await safe(
        () => SunmiPrinter.printText(
          data.amountInEnglish!,
          style: SunmiTextStyle(fontSize: 20),
        ),
      );
    }

    if (data.amountInArabic?.isNotEmpty == true) {
      await safe(
        () => SunmiPrinter.printText(
          data.amountInArabic!,
          style: SunmiTextStyle(
            fontSize: 20,
            bold: false,
            align: SunmiPrintAlign.CENTER,
          ),
        ),
      );
    }

    await safe(() => SunmiPrinter.printText("       "));
    await safe(() => SunmiPrinter.lineWrap(1));

    // ================= PAYMENT DETAILS =================
    await safe(
      () => SunmiPrinter.printRow(
        cols: [
          SunmiColumn(
            text: "Payment Type",
            width: 6,
            style: SunmiTextStyle(bold: true),
          ),
          SunmiColumn(text: data.paymentCategoryType ?? "", width: 6),
        ],
      ),
    );

    if (data.paymentCategoryType?.toLowerCase() == "cheque") {
      await safe(
        () => SunmiPrinter.printRow(
          cols: [
            SunmiColumn(
              text: "Cheque No",
              width: 6,
              style: SunmiTextStyle(bold: true),
            ),
            SunmiColumn(text: data.chequeNo ?? "", width: 6),
          ],
        ),
      );

      await safe(
        () => SunmiPrinter.printRow(
          cols: [
            SunmiColumn(
              text: "Cheque Date",
              width: 6,
              style: SunmiTextStyle(bold: true),
            ),
            SunmiColumn(text: data.chequeDate ?? "", width: 6),
          ],
        ),
      );

      await safe(
        () => SunmiPrinter.printRow(
          cols: [
            SunmiColumn(
              text: "Bank",
              width: 6,
              style: SunmiTextStyle(bold: true),
            ),
            SunmiColumn(text: data.bankName ?? "", width: 6),
          ],
        ),
      );

      await safe(() => SunmiPrinter.lineWrap(1));
      await safe(
        () => SunmiPrinter.printText(
          "-----------------------------",
          style: SunmiTextStyle(align: SunmiPrintAlign.CENTER),
        ),
      );
      await safe(() => SunmiPrinter.lineWrap(1));

      await safe(
        () => SunmiPrinter.printText(
          "Cheque Subject to Realisation",
          style: SunmiTextStyle(bold: true),
        ),
      );
    }

    if (data.paymentCategoryType?.toLowerCase() == "bank transfer") {
      await safe(
        () => SunmiPrinter.printRow(
          cols: [
            SunmiColumn(
              text: "Bank",
              width: 6,
              style: SunmiTextStyle(bold: true),
            ),
            SunmiColumn(text: data.bankName ?? "", width: 6),
          ],
        ),
      );
    }
    await safe(() => SunmiPrinter.lineWrap(1));
    await safe(
      () => SunmiPrinter.printText(
        "-----------------------------",
        style: SunmiTextStyle(align: SunmiPrintAlign.CENTER),
      ),
    );
    await safe(() => SunmiPrinter.lineWrap(1));

    // ================= SYSTEM INFO =================
    // await safe(
    //   () => SunmiPrinter.printRow(
    //     cols: [
    //       SunmiColumn(
    //         text: "System Receipt No",
    //         width: 6,
    //         style: SunmiTextStyle(bold: true),
    //       ),
    //       SunmiColumn(text: data.transactionNo ?? "", width: 4),
    //     ],
    //   ),
    // );

    await safe(() => SunmiPrinter.line());
    await safe(() => SunmiPrinter.lineWrap(1));

    // ================= FOOTER =================
    // await safe(() => SunmiPrinter.printText(
    //   "This is a system-generated receipt.\nNo signature is required.",
    //   style: SunmiTextStyle(
    //     fontSize: 18,
    //     align: SunmiPrintAlign.CENTER,
    //   ),
    // ));

    // await safe(
    //   () => SunmiPrinter.printText(
    //     "-----------------------------",
    //     style: SunmiTextStyle(align: SunmiPrintAlign.CENTER),
    //   ),
    // );
    await safe(
      () => SunmiPrinter.printText(
        "-------------END-------------",
        style: SunmiTextStyle(align: SunmiPrintAlign.CENTER),
      ),
    );
    // await safe(() => SunmiPrinter.line(type: "DOTTED"));
    // await safe(() => SunmiPrinter.line(type: "DOTTED"));
    await safe(() => SunmiPrinter.lineWrap(6));
    await safe(() => SunmiPrinter.cutPaper());
    await SunmiPrinter.exitTransactionPrint(true);
  }

  ReceiptDetailModel getDummyReceipt() {
    return ReceiptDetailModel(
      id: "365",
      receiptNumber: "OMCA0000016",
      docNo: "625000051",
      paymentCategoryType: "Cash",
      chequeNo: "",
      chequeDate: "2025-11-25",
      paymentDate: null,
      bankName: "Sbi",
      customerCode: "ZTBLN00279",
      customerName: "yedukondalu",
      phone: null,
      email: null,
      saleOrderNo: null,
      quotationNo: null,
      amount: "1000",
      amountInEnglish: "",
      amountInArabic: "",
      currency: "AED",
      receiptDate: null,
      createdBy: "1",
      createdByName: "Mr. Sravan kumar",
      createDateTime: "2025-11-27",
      sapStatus: "approved",
      ttNo: "",
      ttDate: null,
      chequeSubmittedStatus: "0",
      chequeSubmittedDate: null,
      chequeReceivedBy: null,
      chequeReceivedDate: null,
      regionId: null,
      companyCode: "SBA",
      location: "Azaiba",
      paymentType: null,
      department: "Parts",
      transactionRefType: "1",
      transactionNo: "2200020517",
      depositType: null,
      accountantName: null,
      status: "1",
      country: "OMAN",
      bySource: "APP",
      logoUrl: "https://www.example.com/logo.png",
      companyNameEng: "BAHWAN MOTORS AUTO ACCESSORIES TRADING LLC",
      companyAddressEng:
          "P.O. Box: 124800, Dubai - U.A.E\n"
          "Al Quoz, Industrial Area 4\n"
          "Plot No: 0369-0322\n"
          "Tel: +971 4 346 7505\n"
          "www.bahwanmotors.com",
      attachments: [],
    );
  }
}
