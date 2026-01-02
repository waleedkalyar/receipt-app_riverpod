//Servers
const String voucherReceiptIPServer = "172.16.0.20:8085";

const String voucherReceiptTestServer = "tblaqas.bmaa-tbla.com";


//App Base URL
const String baseUrl = voucherReceiptTestServer; //";
const String baseUrlWithProtocol = "https://$voucherReceiptTestServer";



//-------------->>>>>>>>>EndPoints<<<<<<<<<------------------------
//auth
const String loginEndpoint = "/web_api/login";
const String forgotPasswordEndpoint = "/web_api/forgot_password";
const String verifyOtpEndpoint = "/web_api/verify";
const String resetPasswordEndpoint = "/web_api/reset_password";

//voucher receipts
const String getVoucherReceiptEndpoint = "/web_api/receiptVouchersList";
const String getVoucherReceiptWithFilterEndpoint = "/web_api/receiptVouchersReport";
const String getVoucherDetailEndpoint = "/web_api/printReceiptVoucher";
const String getMasterDataEndpoint = "/web_api/masterData";
const String generateReceiptEndpoint = "/web_api/generateReceipt";
const String dashboardCountEndpoint = "/web_api/dashboardCount";
const String updateStatusEndPoint = "/web_api/statusUpdate";

//dashboard
const String dashboardSalesOverviewEndPoint = "/web_api/dashboardCount";
const String dashboardReceiptsCountEndPoint = "/web_api/receiptVoucherCount";

//invoices
const String duesForCollectionInvoicesEndPoint = "/web_api/dueforCollectionsList";
const String invoiceDetailByCustomerEndPoint = "/web_api/dueCollectionsForCustomer";

//general
const String currencyTranslationEndPoint = "/web_api/amountTowordsConvert";