import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shop_easy/main.dart';

void main() {
  testWidgets('catalog search filters products', (tester) async {
    await tester.pumpWidget(const ShopEasyApp());

    expect(find.text('Everyday Backpack'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('product-search')), 'headphones');
    await tester.pumpAndSettle();

    expect(find.text('Studio Headphones'), findsOneWidget);
    expect(find.text('Everyday Backpack'), findsNothing);
  });

  testWidgets('a product can be saved and added to the cart', (tester) async {
    await tester.pumpWidget(const ShopEasyApp());

    await tester.tap(find.byTooltip('Save item').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add to cart').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved').last);
    await tester.pumpAndSettle();
    expect(find.text('Everyday Backpack'), findsOneWidget);

    await tester.tap(find.text('Cart').last);
    await tester.pumpAndSettle();
    expect(find.text('Everyday Backpack'), findsOneWidget);
    expect(find.byTooltip('Decrease quantity'), findsOneWidget);
  });

  testWidgets('checkout creates a trackable order and clears the cart', (tester) async {
    await tester.pumpWidget(const ShopEasyApp());

    await tester.tap(find.byTooltip('Add to cart').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cart').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue to checkout'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '42 Market Street');
    await tester.tap(find.text('Place order'));
    await tester.pumpAndSettle();

    expect(find.text('Order #1001'), findsOneWidget);
    expect(find.text('Processing'), findsNWidgets(2));
    expect(find.text('Your cart is waiting'), findsNothing);
  });
}
