# LevelUp Daily

A gamified activity tracker for Android: themed profiles for jogging, cycling, sports,
office attendance and anything you make up. Everything stays on the phone.

**[Run it in your browser](https://indi3crimson.github.io/#try)** with sample data.

| Today | Plan | Dashboard |
| :---: | :---: | :---: |
| ![Today screen with level, streak and quest](docs/levelup-home.webp) | ![Plan screen with routines and courses](docs/levelup-plan.webp) | ![Dashboard with weekly charts](docs/levelup-dashboard.webp) |

## What it does

- **Game:** XP, levels, weekly streaks, daily and weekly quests, and badges.
- **Tracking:** steps and GPS for jogging and cycling, plus timers, counters and office check-ins.
- **Plans:** routines you build yourself, and running courses from a first jog to 10K.
- **Phone features:** reminders, a home screen widget, spoken coaching and optional Health Connect sync.

## How it is built

- XP is never stored. `lib/game/rules.dart` works it out from the records, so editing or deleting one corrects everything.
- Data lives in SQLite through [Drift](https://drift.simonbinder.eu), in `lib/data/`.
- Only `lib/device/device.dart` and `lib/tracking/motion_tracker.dart` talk to Android. The Kotlin side is in `android/app/src/main/kotlin/`.

## Run it

The Flutter version is pinned with [fvm](https://fvm.app).

```sh
fvm install
fvm flutter pub get
fvm flutter run
```

After changing the database tables or `lib/l10n/app_en.arb`:

```sh
fvm dart run build_runner build
fvm flutter gen-l10n
```

Check a change with `fvm flutter analyze` and `fvm flutter test`.

## Licence

The code is under the [MIT licence](LICENSE). The Nunito font has its own licence, in `assets/fonts/OFL.txt`.
