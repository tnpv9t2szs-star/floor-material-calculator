# floor-material-calculator

Flutter-sovellus lattiapinnoitteen materiaalimenekin laskemiseen iPhonelle ja Androidille.

## Laskentakaava

Materiaalitarve (kg) = pinta-ala (m²) × paksuus (mm) × ominaispaino (g/cm³)

Esimerkki: 100 m² × 12 mm × 1,2 g/cm³ = 1440 kg.

## Käyttö

1. Syötä pinta-ala neliömetreinä.
2. Syötä kerroksen paksuus millimetreinä.
3. Syötä materiaalin ominaispaino g/cm³, esimerkiksi 1,2.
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
