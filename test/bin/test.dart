/*import 'dart:io';

void main(){

  while(true){
    print("Enter product name:");
    String name = stdin.readLineSync()?? "Alaa".trim();
    name = name[0].toUpperCase() + name.substring(1).toLowerCase();
    print("Enter product price:");
    double price = double.tryParse(stdin.readLineSync()?? "0.0")!;
    print("Enter quantity:");
    int quantity = int.tryParse(stdin.readLineSync()?? "1")!;
    print("Product added successfully.\n");
    print("The product name is :$name to price is :$price and quantity is :$quantity \n ---------------------------\n");
    print("Do you want to add another product? (yes/no)");
    String answer = stdin.readLineSync()!;

    double total = price * quantity;
    double discountRate = 0;


    if (quantity == 2) {
      discountRate = 0.20;
    } else if (quantity == 3) {
      discountRate = 0.30;
    } else if (quantity == 4) {
      discountRate = 0.40;
    } else if (quantity >= 5) {
      discountRate = 0.50;
    }
    double finalPrice = total - (total * discountRate);





   if(answer.toLowerCase() != "yes"){
   break;
   }
  }
  double tax = total * 0.15;
  double finalTotal = total + tax;
  print(finalTotal);
}
*/

import 'dart:io';

void main() {
  double subTotal = 0;
  double totalDiscount = 0;
  String invoice = '';

  while (true) {
    print('Enter product name:');
    String name = stdin.readLineSync()?.trim() ?? '';

    while (name.isEmpty) {
      print('Product name cannot be empty. Enter product name again:');
      name = stdin.readLineSync()?.trim() ?? '';
    }

    name = name[0].toUpperCase() + name.substring(1).toLowerCase();

    print('Enter product price:');
    double? price = double.tryParse(stdin.readLineSync() ?? '');

    while (price == null || price <= 0) {
      print('Invalid price. Enter a valid positive number:');
      price = double.tryParse(stdin.readLineSync() ?? '');
    }

    print('Enter quantity:');
    int? quantity = int.tryParse(stdin.readLineSync() ?? '');

    while (quantity == null || quantity <= 0) {
      print('Invalid quantity. Enter a valid positive integer:');
      quantity = int.tryParse(stdin.readLineSync() ?? '');
    }

    double total = price * quantity;
    double discountRate = 0;

    if (quantity == 2) {
      discountRate = 0.20;
    } else if (quantity == 3) {
      discountRate = 0.30;
    } else if (quantity == 4) {
      discountRate = 0.40;
    } else if (quantity >= 5) {
      discountRate = 0.50;
    }

    double discount = total * discountRate;
    double finalPrice = total - discount;

    subTotal += finalPrice;
    totalDiscount += discount;

    invoice +=
    'Product: $name | Price: ${price.toStringAsFixed(2)} | Quantity: $quantity | '
        'Discount: ${(discountRate * 100).toStringAsFixed(0)}% | '
        'Final: ${finalPrice.toStringAsFixed(2)}\n';

    print('\nProduct added successfully.');
    print('---------------------------');
    print('Product name : $name');
    print('Product price: ${price.toStringAsFixed(2)}');
    print('Quantity     : $quantity');
    print('Total        : ${total.toStringAsFixed(2)}');
    print('Discount     : ${discount.toStringAsFixed(2)}');
    print('Final price  : ${finalPrice.toStringAsFixed(2)}');
    print('---------------------------');

    print('Do you want to add another product? (yes/no)');
    String answer = stdin.readLineSync()?.trim().toLowerCase() ?? '';

    while (answer != 'yes' && answer != 'no') {
      print('Please enter only yes or no:');
      answer = stdin.readLineSync()?.trim().toLowerCase() ?? '';
    }

    if (answer == 'no') {
      break;
    }
  }

  double tax = subTotal * 0.15;
  double finalTotal = subTotal + tax;

  print('\n========== INVOICE ==========');
  print(invoice);
  print('-----------------------------');
  print('Total Discount : ${totalDiscount.toStringAsFixed(2)}');
  print('Subtotal       : ${subTotal.toStringAsFixed(2)}');
  print('Tax (15%)      : ${tax.toStringAsFixed(2)}');
  print('Final Total    : ${finalTotal.toStringAsFixed(2)}');
  print('=============================');
}