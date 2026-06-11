# Smarty365 Mobile App

Flutter client for the Smarty365 customer mobile app.

## Run

From the repository root:

```bash
cd /Users/lingbo/Desktop/Smarty365App/app
../scripts/flutterw pub get
../scripts/flutterw run
```

If you want to run checks:

```bash
../scripts/dartw analyze lib test
../scripts/flutterw test --no-pub
```

## Current Scope

- Login mock with QR login and biometric entry points.
- Mobile workbench with customer-facing modules.
- Shipment search, create shipment flow, label reprint entry.
- Store orders, Print Pilot, Ship Pilot mock workflows.
- Invoice query/share/print mock screens.
- Return package and locker pickup mock screen.
- Camera recognition mock flow for reference, address, and invoice number.

