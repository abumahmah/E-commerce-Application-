# ShopEasy

ShopEasy is a Flutter shopping-app prototype with product discovery, category
filtering and search, wishlists, cart management, a simulated checkout, order
tracking, a guest account screen, and a local admin preview for inventory and
order status management.

## Run

Install the Flutter SDK, then run:

```sh
flutter pub get
flutter run
```

Run the widget tests with:

```sh
flutter test
```

## Prototype limitations

Product, cart, wishlist, and order data are held in memory and reset when the
app restarts. The account is a guest profile, and the admin preview is not
protected by authentication or authorization. Checkout is a local simulation:
it does not process payments, collect card details, or make charges. A
production deployment needs a trusted backend, secure customer/admin
authentication, durable storage, inventory and shipping integrations, and a
payment provider integration before accepting real payments.
