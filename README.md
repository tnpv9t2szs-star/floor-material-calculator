# floor-material-calculator

Flutter-sovellus lattiapinnoitteen materiaalimenekin laskemiseen iPhonelle ja Androidille.

## Laskentakaava

Materiaalitarve (kg) = pinta-ala (m²) × paksuus (mm) × ominaispaino (g/cm³)

Esimerkki: 100 m² × 12 mm × 1,2 g/cm³ = 1440 kg.

## Valittavat materiaalit

- Boliscreed 400 — 1,2 g/cm³
- Boliscreed ULW — 0,7 g/cm³
- Bolideck 1500 — 1,2 g/cm³

Valittaessa ominaispaino täytetään automaattisesti. Voit myös muuttaa sitä manuaalisesti.

## Käyttö

1. Valitse materiaali valikosta.
2. Syötä pinta-ala neliömetreinä.
3. Syötä kerroksen paksuus millimetreinä.
4. Paina **Laske**.

Sovellus hyväksyy sekä desimaalipilkun että -pisteen.

## Kehitys

```sh
flutter pub get
flutter test
flutter run
```

## iPhonella

Avaa Macillä tiedosto `ios/Runner.xcworkspace` Xcodella, valitse iPhone ja aja sovellus. App Store -julkaisu vaatii Apple Developer -tilin.

## Verkkoversio

Voit testata sovellusta selaimessa ilman Macia tai Xcodea:

```sh
flutter run -d chrome
```

GitHub Pages -julkaisu tehdään automaattisesti, kun muutokset mergätään `main`-haaraan.
