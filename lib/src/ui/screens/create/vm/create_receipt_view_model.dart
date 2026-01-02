import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class CreateReceiptViewModel extends ChangeNotifier {
  final ReceiptsRepo _receiptsRepo;
  final PreferenceManager _prefManager;

  GeneralModel? customerData;

  String? companyNameError;
  String? locationError;
  String? paymentModeError;
  String? paymentTypeError;
  String? referenceTypeError;
  String? departmentError;
  String? referenceNoError;
  String? customerCodeError;
  String? chequeNoError;

  //page 2
  String? ttNoError;
  String? bankTransferDateError;
  String? bankNameError;
  String? bankCodeError;
  String? amountError;
  String? currencyError;
  String? amountInEnglishError;
  String? amountInArabicError;

  GeneralModel? company;
  GeneralModel? location;
  GeneralModel? paymentMode;
  GeneralModel? paymentType;
  GeneralModel? referenceType;
  GeneralModel? department;

  //page 2
  GeneralModel? currencyKey;

  List<GeneralModel> companies = [];
  List<GeneralModel> locations = [];
  List<GeneralModel> paymentModes = [];
  List<GeneralModel> paymentTypes = [];
  List<GeneralModel> referenceTypes = [];
  List<GeneralModel> departments = [];
  List<GeneralModel> currencies = [];

  // dropdowns remaining (just inputs)
  TextEditingController transRefNumber;
  TextEditingController customerCode;
  TextEditingController chequeNo;
  TextEditingController ttNo;
  TextEditingController bankTransferDate;
  TextEditingController bankName;
  TextEditingController bankCode;
  TextEditingController amount;
  TextEditingController amountInEnglish;
  TextEditingController amountInArabic;

  UIResult<String>? createReceiptResult;

  bool chequeNoVisibility = true;
  bool ttNoVisibility = true;
  bool bankTransferDateVisibility = true;
  bool bankNameVisibility = true;
  bool bankCodeVisibility = true;

  CreateReceiptViewModel(this._receiptsRepo, this._prefManager)
    : transRefNumber = TextEditingController(),
      customerCode = TextEditingController(),
      chequeNo = TextEditingController(),
      ttNo = TextEditingController(),
      bankTransferDate = TextEditingController(
        text: DateTime.now().toReadableDate(),
      ),
      bankName = TextEditingController(),
      bankCode = TextEditingController(),
      amount = TextEditingController(),
      amountInEnglish = TextEditingController(),
      amountInArabic = TextEditingController();

  /// 🔥 Call this after provider creates the instance
  Future<void> init() async {
    await Future.wait([
      loadMasterData(MasterDataType.companies),
      loadMasterData(MasterDataType.locations),
      loadMasterData(MasterDataType.paymentModes),
      loadMasterData(MasterDataType.paymentTypes),
      loadMasterData(MasterDataType.referenceTypes),
      loadMasterData(MasterDataType.departments),
      loadMasterData(MasterDataType.currencies),
    ]);

    amount.addListener(() {
      String amountText = amount.text;
      if (currencyKey != null) {
        _fetchTranslatedCurrency(amountText, currencyKey?.code.toString());
      }
    });

    notifyListeners(); // all dropdowns are ready
  }

  void setCurrency(GeneralModel? currencyKey) {
    this.currencyKey = currencyKey;
    if (amount.text.isNotEmpty) {
      _fetchTranslatedCurrency(amount.text, currencyKey?.code.toString());
    }
  }

  @override
  void dispose() {
    transRefNumber.dispose();
    customerCode.dispose();
    chequeNo.dispose();
    ttNo.dispose();
    bankName.dispose();
    bankCode.dispose();
    amount.dispose();
    amountInEnglish.dispose();
    amountInArabic.dispose();
    super.dispose();
  }

  void setPaymentType(GeneralModel? paymentType) {
    this.paymentType = paymentType;
    //tod: hide and show fields logic// validation will also be perform on the basis of these boolean checks
    if (paymentType?.name == "Cheque") {
      chequeNoVisibility = true;
      ttNoVisibility = false;
      bankTransferDateVisibility = true;
      bankNameVisibility = true;
      bankCodeVisibility = true;
    } else if (paymentType?.name == "Bank Transfer") {
      chequeNoVisibility = false;
      ttNoVisibility = true;
      bankTransferDateVisibility = true;
      bankNameVisibility = true;
      bankCodeVisibility = true;
    } else {
      chequeNoVisibility = false;
      ttNoVisibility = false;
      bankTransferDateVisibility = false;
      bankNameVisibility = false;
      bankCodeVisibility = false;
    }
    notifyListeners();
  }

  Future<void> loadMasterData(MasterDataType type) async {
    final result = await _receiptsRepo.fetchMasterDataByType(
      type,
      customerCode: customerCode.text,
    );

    result.when(
      loading: () {},

      success: (data) {
        switch (type) {
          case MasterDataType.companies:
            companies = data;
            break;

          case MasterDataType.locations:
            locations = data;
            break;

          case MasterDataType.paymentModes:
            paymentModes = data;
            break;

          case MasterDataType.referenceTypes:
            referenceTypes = data;
            break;

          case MasterDataType.departments:
            departments = data;
            break;

          case MasterDataType.currencies:
            currencies = data;
            break;

          case MasterDataType.paymentTypes:
            paymentTypes = data;
            break;

          case MasterDataType.customerTypes:
            customerData = data.first;
            customerCode.text = customerData?.name ?? "";
            break;

          default:
            break;
        }

        notifyListeners();
      },

      failure: (err) {
        debugPrint("MasterData load failed: $err");
        // no error UI - as requested
      },
    );
  }

  void fetchCustomerData() {
    loadMasterData(MasterDataType.customerTypes);
  }

  void _fetchTranslatedCurrency(String amountText, String? currencyCode) async {
    var result = await _receiptsRepo.translateCurrency(
      amountText,
      currencyCode ?? "OMR",
    );
    result.when(
      success: (data) {
        amountInEnglish.text = data.english;
        amountInArabic.text = data.arabic;
      },
      failure: (e) {},
      loading: () {},
    );
  }

  bool _validatePageOne() {
    String transRefNo = transRefNumber.text;
    String customerC = customerCode.text;
    String chequeNumber = chequeNo.text;
    //----
    String? ttNumber = ttNo.text;
    String transferDate = bankTransferDate.text;
    String? bankNameTxt = bankName.text;
    String? bankCodeTxt = bankCode.text;
    String? amountTxt = amount.text;

    bool isValid = true;
    if (company == null || company?.name.isNullOrEmpty()) {
      companyNameError = "Company name is required";
      isValid = false;
    } else {
      companyNameError = null;
    }
    if (location == null || location?.name.isNullOrEmpty()) {
      locationError = "Location is required";
      isValid = false;
    } else {
      locationError = null;
    }
    if (paymentMode == null || paymentMode?.name.isNullOrEmpty()) {
      paymentModeError = "Payment mode is required";
      isValid = false;
    } else {
      paymentModeError = null;
    }
    if (paymentType == null || paymentType?.name.isNullOrEmpty()) {
      paymentTypeError = "Payment type is required";
      isValid = false;
    } else {
      paymentTypeError = null;
    }

    if (paymentMode == null || paymentMode?.name.isNullOrEmpty()) {
      paymentModeError = "Payment mode is required";
      isValid = false;
    } else {
      paymentModeError = null;
    }

    if (department == null || department?.name.isNullOrEmpty()) {
      departmentError = "Department is required";
      isValid = false;
    } else {
      departmentError = null;
    }

    if (referenceType == null || referenceType?.name.isNullOrEmpty()) {
      referenceTypeError = "Reference type is required";
      isValid = false;
    } else {
      referenceTypeError = null;
    }

    if (transRefNo.isNullOrEmpty()) {
      referenceNoError = "Please enter a valid reference number";
      isValid = false;
    } else {
      referenceNoError = null;
    }

    if (customerC.isNullOrEmpty()) {
      customerCodeError = "Please enter customer code";
      isValid = false;
    } else {
      customerCodeError = null;
    }

    if (chequeNoVisibility && chequeNumber.isNullOrEmpty()) {
      chequeNoError = "Please enter a valid cheque number";
      isValid = false;
    } else {
      chequeNoError = null;
    }

    if (ttNoVisibility && ttNumber.isNullOrEmpty()) {
      ttNoError = "Please enter a valid TT number";
      isValid = false;
    } else {
      ttNoError = null;
    }

    if (bankTransferDateVisibility && transferDate.isNullOrEmpty()) {
      bankTransferDateError = "Please enter a valid date";
      isValid = false;
    } else {
      bankTransferDateError = null;
    }

    if (bankNameVisibility && bankNameTxt.isNullOrEmpty()) {
      bankNameError = "Please enter a valid bank name";
      isValid = false;
    } else {
      bankNameError = null;
    }

    if (bankCodeVisibility && bankCodeTxt.isNullOrEmpty()) {
      bankCodeError = "Please enter a valid account number";
      isValid = false;
    } else {
      bankCodeError = null;
    }

    if (amountTxt.isNullOrEmpty()) {
      amountError = "Please enter a valid amount";
      isValid = false;
    } else {
      amountError = null;
    }

    if (currencyKey == null || currencyKey?.name.isNullOrEmpty()) {
      currencyError = "Please select a currency";
      isValid = false;
    } else {
      currencyError = null;
    }

    notifyListeners();
    return isValid;
  }

  bool _validatePageTwo() {
    bool isValid = true;
    String? ttNumber = ttNo.text;
    String transferDate = bankTransferDate.text;
    String? bankNameTxt = bankName.text;
    String? bankCodeTxt = bankCode.text;
    String? amountTxt = amount.text;
    String? amountInEnglishTxt = amountInEnglish.text;
    String? amountInArabicTxt = amountInArabic.text;

    if (ttNumber.isNullOrEmpty()) {
      ttNoError = "Please enter a valid TT number";
      isValid = false;
    } else {
      ttNoError = null;
    }

    if (transferDate.isNullOrEmpty()) {
      bankTransferDateError = "Please enter a valid date";
      isValid = false;
    } else {
      bankTransferDateError = null;
    }

    if (bankNameTxt.isNullOrEmpty()) {
      bankNameError = "Please enter a valid bank name";
      isValid = false;
    } else {
      bankNameError = null;
    }

    if (bankCodeTxt.isNullOrEmpty()) {
      bankCodeError = "Please enter a valid account number";
      isValid = false;
    } else {
      bankCodeError = null;
    }

    if (amountTxt.isNullOrEmpty()) {
      amountError = "Please enter a valid amount";
      isValid = false;
    } else {
      amountError = null;
    }

    if (currencyKey == null || currencyKey?.name.isNullOrEmpty()) {
      currencyError = "Please select a currency";
      isValid = false;
    } else {
      currencyError = null;
    }

    if (amountInEnglishTxt.isNullOrEmpty()) {
      amountInEnglishError = "Please enter a valid amount in English";
      isValid = false;
    } else {
      amountInEnglishError = null;
    }
    if (amountInArabicTxt.isNullOrEmpty()) {
      amountInArabicError = "Please enter a valid amount in Arabic";
      isValid = false;
    } else {
      amountInArabicError = null;
    }

    notifyListeners();
    return isValid;
  }

  bool isValidToNavigate(int page) {
    if (page == 1) {
      return _validatePageOne();
    } else {
      return _validatePageTwo();
    }
  }

  void submitForm() async {
    if (_validatePageOne()) {
      //&& _validatePageTwo()
      createReceiptResult = Loading();
      notifyListeners();
      var user = _prefManager.getUser();
      var receipt = NewReceiptEntity(
        country: _prefManager.getUser()?.regionId ?? "",
        // "OMAN",//todo: replace with dynamic value
        companyCode: company?.code ?? "",
        location: location?.code ?? "",
        paymentType: paymentType?.name ?? "",
        department: department?.name ?? "",
        transactionRefType: referenceType?.id ?? "",
        transactionRefNo: transRefNumber.text,
        customerCode: customerData?.code ?? customerCode.text,
        customerName: user?.username ?? "",
        chequeNo: chequeNo.text,
        ttNo: ttNo.text,
        chequeBankTransDate: bankTransferDate.text.toServerDateFromReadable(),
        bankName: bankName.text,
        amount: amount.text,
        currencyKey: currencyKey?.code ?? "",
        amountInEnglish: amountInEnglish.text,
        amountInArabic: amountInArabic.text,
        createdUserId: user?.userId ?? "",
        createdUsername: user?.username ?? "",
      );
      var result = await _receiptsRepo.generateNewReceipt(receipt);
      createReceiptResult = result;
      notifyListeners();
    }
  }

  /// Riverpod provider----------------------------------------------------
  /// Using autoDispose to avoid memory leaks when screen is popped
  static final provider =
      ChangeNotifierProvider.autoDispose<CreateReceiptViewModel>((ref) {
        final repo = FlutterInjections.get<ReceiptsRepo>();
        final prefs = FlutterInjections.get<PreferenceManager>();
        var vm = CreateReceiptViewModel(repo, prefs);
        return vm..init();
      });

  void clearCustomerData() {
    customerData = null;
    customerCode.text = "";
    notifyListeners();
  }
}
