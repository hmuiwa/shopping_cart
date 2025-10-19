void main() {
  // Sample items: List of maps with name and price
  List<Map<String, dynamic>> items = [
    {'name': 'Book', 'price': 15.0},
    {'name': 'Pen', 'price': 5.0},
    {'name': 'Notebook', 'price': 12.0},
    {'name': 'Eraser', 'price': 3.0},
    {'name': 'Pencil', 'price': 8.0},
  ];

  // Step 1: Filter items below $10 using an anonymous function
  List<Map<String, dynamic>> filteredItems =
      items.where((item) => item['price'] >= 10).toList();

  // Step 2: Apply discount using a higher-order function
  List<Map<String, dynamic>> discountedItems =
      applyDiscount(filteredItems, 0.1); // 10% discount

  // Step 3: Calculate total with optional tax
  double subtotal = calculateTotal(discountedItems);
  double tax = 0.08; // 8% tax
  double totalWithTax = subtotal * (1 + tax);

  // Step 4: Factorial discount based on item count
  int itemCount = discountedItems.length;
  int factorialValue = factorial(itemCount);
  double factorialDiscount = factorialValue.toDouble();
  double finalPrice = totalWithTax - factorialDiscount;

  // Ensure final price doesn't go negative
  if (finalPrice < 0) finalPrice = 0;

  // Step 5: Display final price
  print(
      'Filtered Items: ${filteredItems.map((item) => '${item['name']}: \$${item['price']}').toList()}');
  print(
      'After 10% Discount: ${discountedItems.map((item) => '${item['name']}: \$${item['price']}').toList()}');
  print('Subtotal: \$${subtotal.toStringAsFixed(2)}');
  print('Total with Tax (8%): \$${totalWithTax.toStringAsFixed(2)}');
  print('Item Count: $itemCount');
  print('Factorial of Item Count: $factorialValue');
  print('Factorial Discount: \$${factorialDiscount.toStringAsFixed(2)}');
  print('Final Price: \$${finalPrice.toStringAsFixed(2)}');
}

// Higher-order function to apply discount
List<Map<String, dynamic>> applyDiscount(
    List<Map<String, dynamic>> items, double discountRate) {
  return items.map((item) {
    double newPrice = item['price'] * (1 - discountRate);
    return {'name': item['name'], 'price': newPrice};
  }).toList();
}

// Function to calculate total price
double calculateTotal(List<Map<String, dynamic>> items) {
  return items.fold(0.0, (sum, item) => sum + item['price']);
}

// Recursive function to calculate factorial
int factorial(int n) {
  if (n <= 1) return 1;
  return n * factorial(n - 1);
}
