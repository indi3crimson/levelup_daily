# Google Play release

## Signing key

Make the key once and keep a copy somewhere safe outside this project.

```sh
keytool -genkey -v -keystore ~/levelup-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Then create `android/key.properties`, which git ignores:

```properties
storeFile=/full/path/to/levelup-upload.jks
storePassword=...
keyAlias=upload
keyPassword=...
```

`fvm flutter build appbundle --release` then signs with it. Without that file, release builds
use the debug key and Google Play refuses them.

## Listing

**Name:** LevelUp Daily

**Short description** (80 characters at most)

> Jog, ride, play, show up. Level up your days with streaks, quests and routines.

**Full description**

> Turn your day into a game. LevelUp Daily tracks what you do and rewards you for showing up.
>
> - Profiles with their own colours and emoji: Jogging, Bicycling, Any Sports, Office, and your own
> - GPS distance, pace, steps and route art, with the screen off
> - Routines: line up a drink, a walk, laps, push-ups, stretching and meditation, then press Start once
> - Training courses: Start Running, First 5K and Build to 10K, or build your own
> - XP, levels, weekly streaks, quests and badges
> - Dashboard with charts, an activity calendar and personal records
> - Office attendance with leave, holidays, a monthly target and export
> - Reminders, a home screen widget, share cards and backup files
>
> No account, no ads, no server. Your data stays on your phone.

## Declarations

**Foreground service, location:** The user starts a jogging, cycling or routine session. The app
measures distance with GPS until they stop, also with the screen off. A notification is shown all
the time. Stopping it early would lose part of the workout.

**Foreground service, health:** Same sessions, for counting steps with the step sensor.

**Location:** Precise, only while in use. Used for distance and route shape. Not shared. No
background location permission.

**Health Connect:** Write only: exercise, distance, steps, total calories burned. Lets people keep
their workouts together with their other health apps. Off by default.

**Data safety:** No data collected and no data shared. Everything stays on the device.

**Health apps form:** Activity and fitness. Not a medical device.

## Before submitting

- Host `docs/privacy-policy.md` at a public address and enter it in Play Console.
- Record a short video of a session continuing with the screen off, for the foreground-service form.
- Replace the Flutter launcher icon, then make the 512 px icon, 1024 x 500 feature graphic and phone screenshots.
- Run the closed test. Play Console shows how many testers and days a new account needs.
