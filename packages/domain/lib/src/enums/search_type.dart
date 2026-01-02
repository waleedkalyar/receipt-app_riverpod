enum SearchType {
  company("Search by Company"),
  customerId("Search by Customer ID"),
  orderId("Search by Order ID");

  final String label;
  const SearchType(this.label);
}