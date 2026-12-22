# floor-material-calculator

Flutter-sovellus lattiapinnoitteen materiaalimenekin laskemiseen iPhonelle ja Androidille.

## Laskentakaava

Materiaalitarve (kg) = pinta-ala (m²) × paksuus (mm) ÷ 1000 × ominaispaino (kg/m³)

Esimerkki: 20 m² × 5 mm × 1200 kg/m³ = 120 kg.

## Käyttö

1. Syötä pinta-ala neliömetreinä.
2. Syötä kerroksen paksuus millimetreinä.
3. Syötä materiaalin ominaispaino kg/m³.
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
