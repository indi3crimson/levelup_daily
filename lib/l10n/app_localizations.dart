import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'LevelUp Daily'**
  String get appTitle;

  /// No description provided for @profileJogging.
  ///
  /// In en, this message translates to:
  /// **'Jogging'**
  String get profileJogging;

  /// No description provided for @profileCycling.
  ///
  /// In en, this message translates to:
  /// **'Bicycling'**
  String get profileCycling;

  /// No description provided for @profileSports.
  ///
  /// In en, this message translates to:
  /// **'Any Sports'**
  String get profileSports;

  /// No description provided for @profileOffice.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get profileOffice;

  /// No description provided for @weeklyTarget.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day a week} other{{days} days a week}}'**
  String weeklyTarget(int days);

  /// No description provided for @changeAccent.
  ///
  /// In en, this message translates to:
  /// **'Change colours'**
  String get changeAccent;

  /// No description provided for @chooseAccent.
  ///
  /// In en, this message translates to:
  /// **'Choose your colours'**
  String get chooseAccent;

  /// No description provided for @customColour.
  ///
  /// In en, this message translates to:
  /// **'Mix your own'**
  String get customColour;

  /// No description provided for @hue.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get hue;

  /// No description provided for @richness.
  ///
  /// In en, this message translates to:
  /// **'Richness'**
  String get richness;

  /// No description provided for @brightness.
  ///
  /// In en, this message translates to:
  /// **'Brightness'**
  String get brightness;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Your profiles could not be opened. Close the app and try again.'**
  String get loadFailed;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @keepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get keepGoing;

  /// No description provided for @finishTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish this session?'**
  String get finishTitle;

  /// No description provided for @saveSession.
  ///
  /// In en, this message translates to:
  /// **'Save session'**
  String get saveSession;

  /// No description provided for @discardSession.
  ///
  /// In en, this message translates to:
  /// **'Discard session'**
  String get discardSession;

  /// No description provided for @howDidItGo.
  ///
  /// In en, this message translates to:
  /// **'How did it go?'**
  String get howDidItGo;

  /// No description provided for @win.
  ///
  /// In en, this message translates to:
  /// **'Win'**
  String get win;

  /// No description provided for @draw.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get draw;

  /// No description provided for @loss.
  ///
  /// In en, this message translates to:
  /// **'Loss'**
  String get loss;

  /// No description provided for @yourScore.
  ///
  /// In en, this message translates to:
  /// **'Your score'**
  String get yourScore;

  /// No description provided for @theirScore.
  ///
  /// In en, this message translates to:
  /// **'Their score'**
  String get theirScore;

  /// No description provided for @scorePair.
  ///
  /// In en, this message translates to:
  /// **'Enter both scores, or leave both empty.'**
  String get scorePair;

  /// No description provided for @alreadyRunning.
  ///
  /// In en, this message translates to:
  /// **'Finish your {name} session first.'**
  String alreadyRunning(String name);

  /// No description provided for @runningNow.
  ///
  /// In en, this message translates to:
  /// **'{name} is running'**
  String runningNow(String name);

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @winRate.
  ///
  /// In en, this message translates to:
  /// **'{rate}% won'**
  String winRate(int rate);

  /// No description provided for @sessionsLogged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No sessions yet} =1{1 session} other{{count} sessions}}'**
  String sessionsLogged(int count);

  /// No description provided for @sportFootball.
  ///
  /// In en, this message translates to:
  /// **'Football'**
  String get sportFootball;

  /// No description provided for @sportCricket.
  ///
  /// In en, this message translates to:
  /// **'Cricket'**
  String get sportCricket;

  /// No description provided for @sportBadminton.
  ///
  /// In en, this message translates to:
  /// **'Badminton'**
  String get sportBadminton;

  /// No description provided for @sportTennis.
  ///
  /// In en, this message translates to:
  /// **'Tennis'**
  String get sportTennis;

  /// No description provided for @sportBasketball.
  ///
  /// In en, this message translates to:
  /// **'Basketball'**
  String get sportBasketball;

  /// No description provided for @sportVolleyball.
  ///
  /// In en, this message translates to:
  /// **'Volleyball'**
  String get sportVolleyball;

  /// No description provided for @sportTableTennis.
  ///
  /// In en, this message translates to:
  /// **'Table tennis'**
  String get sportTableTennis;

  /// No description provided for @sportSwimming.
  ///
  /// In en, this message translates to:
  /// **'Swimming'**
  String get sportSwimming;

  /// No description provided for @sportOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get sportOther;

  /// No description provided for @addOne.
  ///
  /// In en, this message translates to:
  /// **'Add one'**
  String get addOne;

  /// No description provided for @removeOne.
  ///
  /// In en, this message translates to:
  /// **'Remove one'**
  String get removeOne;

  /// No description provided for @goalOf.
  ///
  /// In en, this message translates to:
  /// **'of {goal} today'**
  String goalOf(int goal);

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get today;

  /// No description provided for @checkIn.
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get checkIn;

  /// No description provided for @checkOut.
  ///
  /// In en, this message translates to:
  /// **'Check out'**
  String get checkOut;

  /// No description provided for @checkedInToday.
  ///
  /// In en, this message translates to:
  /// **'Done for today!'**
  String get checkedInToday;

  /// No description provided for @checkedInAt.
  ///
  /// In en, this message translates to:
  /// **'Checked in at {time}'**
  String checkedInAt(String time);

  /// No description provided for @forgotCheckOut.
  ///
  /// In en, this message translates to:
  /// **'You didn\'t check out on {date}. When did you leave?'**
  String forgotCheckOut(String date);

  /// No description provided for @setCheckOut.
  ///
  /// In en, this message translates to:
  /// **'Set check-out time'**
  String get setCheckOut;

  /// No description provided for @attendancePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% attendance'**
  String attendancePercent(int percent);

  /// No description provided for @attendanceDays.
  ///
  /// In en, this message translates to:
  /// **'{attended} of {expected} days'**
  String attendanceDays(int attended, int expected);

  /// No description provided for @hoursWorked.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m worked'**
  String hoursWorked(int hours, int minutes);

  /// No description provided for @previousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get previousMonth;

  /// No description provided for @nextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get nextMonth;

  /// No description provided for @dayPresent.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get dayPresent;

  /// No description provided for @dayLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get dayLeave;

  /// No description provided for @dayHoliday.
  ///
  /// In en, this message translates to:
  /// **'Holiday'**
  String get dayHoliday;

  /// No description provided for @dayWorkFromHome.
  ///
  /// In en, this message translates to:
  /// **'Work from home'**
  String get dayWorkFromHome;

  /// No description provided for @dayWeeklyOff.
  ///
  /// In en, this message translates to:
  /// **'Weekly off'**
  String get dayWeeklyOff;

  /// No description provided for @dayClear.
  ///
  /// In en, this message translates to:
  /// **'Clear mark'**
  String get dayClear;

  /// No description provided for @newProfile.
  ///
  /// In en, this message translates to:
  /// **'New profile'**
  String get newProfile;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileName;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Give your profile a name.'**
  String get nameRequired;

  /// No description provided for @howToTrack.
  ///
  /// In en, this message translates to:
  /// **'What do you want to track?'**
  String get howToTrack;

  /// No description provided for @trackSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get trackSteps;

  /// No description provided for @trackTimer.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get trackTimer;

  /// No description provided for @trackCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get trackCheckIn;

  /// No description provided for @trackCounter.
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get trackCounter;

  /// No description provided for @trackingFixed.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be changed after the profile is created.'**
  String get trackingFixed;

  /// No description provided for @goalSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps a day (optional)'**
  String get goalSteps;

  /// No description provided for @goalTimer.
  ///
  /// In en, this message translates to:
  /// **'Minutes a day (optional)'**
  String get goalTimer;

  /// No description provided for @goalCounter.
  ///
  /// In en, this message translates to:
  /// **'Count a day (optional)'**
  String get goalCounter;

  /// No description provided for @goalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 1 to 100000.'**
  String get goalInvalid;

  /// No description provided for @daysTarget.
  ///
  /// In en, this message translates to:
  /// **'Weekly target'**
  String get daysTarget;

  /// No description provided for @weeklyOffDays.
  ///
  /// In en, this message translates to:
  /// **'Weekly off days'**
  String get weeklyOffDays;

  /// No description provided for @deleteProfile.
  ///
  /// In en, this message translates to:
  /// **'Delete profile'**
  String get deleteProfile;

  /// No description provided for @deleteProfileBody.
  ///
  /// In en, this message translates to:
  /// **'This deletes {name} and everything recorded in it. It can\'t be undone.'**
  String deleteProfileBody(String name);

  /// No description provided for @trackingChannel.
  ///
  /// In en, this message translates to:
  /// **'Session tracking'**
  String get trackingChannel;

  /// No description provided for @kilometres.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get kilometres;

  /// No description provided for @kmPerHour.
  ///
  /// In en, this message translates to:
  /// **'km/h'**
  String get kmPerHour;

  /// No description provided for @pacePerKm.
  ///
  /// In en, this message translates to:
  /// **'min per km'**
  String get pacePerKm;

  /// No description provided for @stepsUnit.
  ///
  /// In en, this message translates to:
  /// **'steps'**
  String get stepsUnit;

  /// No description provided for @noGpsSteps.
  ///
  /// In en, this message translates to:
  /// **'No GPS yet, so distance is estimated from your steps.'**
  String get noGpsSteps;

  /// No description provided for @noGpsTimer.
  ///
  /// In en, this message translates to:
  /// **'No GPS yet, so only time is being recorded.'**
  String get noGpsTimer;

  /// No description provided for @lastSession.
  ///
  /// In en, this message translates to:
  /// **'Last session'**
  String get lastSession;

  /// No description provided for @routeShape.
  ///
  /// In en, this message translates to:
  /// **'Shape of your route'**
  String get routeShape;

  /// No description provided for @minutesOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} minutes today'**
  String minutesOf(int done, int goal);

  /// No description provided for @stepsOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} steps today'**
  String stepsOf(int done, int goal);

  /// No description provided for @addCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Add a check-in'**
  String get addCheckIn;

  /// No description provided for @editCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Edit check-in'**
  String get editCheckIn;

  /// No description provided for @deleteCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Delete check-in'**
  String get deleteCheckIn;

  /// No description provided for @deleteCheckInBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the check-in and its hours. It can\'t be undone.'**
  String get deleteCheckInBody;

  /// No description provided for @checkInTime.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get checkInTime;

  /// No description provided for @checkOutTime.
  ///
  /// In en, this message translates to:
  /// **'Checked out'**
  String get checkOutTime;

  /// No description provided for @notCheckedOut.
  ///
  /// In en, this message translates to:
  /// **'Not checked out'**
  String get notCheckedOut;

  /// No description provided for @checkInFuture.
  ///
  /// In en, this message translates to:
  /// **'Times can\'t be in the future.'**
  String get checkInFuture;

  /// No description provided for @checkOutBeforeCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check-out must be after check-in.'**
  String get checkOutBeforeCheckIn;

  /// No description provided for @checkInOverlap.
  ///
  /// In en, this message translates to:
  /// **'This overlaps another check-in.'**
  String get checkInOverlap;

  /// No description provided for @tapDayHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to edit its check-ins or mark it.'**
  String get tapDayHint;

  /// No description provided for @pickEmoji.
  ///
  /// In en, this message translates to:
  /// **'Pick an emoji'**
  String get pickEmoji;

  /// No description provided for @ownEmoji.
  ///
  /// In en, this message translates to:
  /// **'Or type your own'**
  String get ownEmoji;

  /// No description provided for @emojiInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a single emoji.'**
  String get emojiInvalid;

  /// No description provided for @changeEmoji.
  ///
  /// In en, this message translates to:
  /// **'Change emoji'**
  String get changeEmoji;

  /// No description provided for @attendanceTarget.
  ///
  /// In en, this message translates to:
  /// **'Monthly attendance target, % (optional)'**
  String get attendanceTarget;

  /// No description provided for @percentInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 1 to 100.'**
  String get percentInvalid;

  /// No description provided for @reminder.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get reminder;

  /// No description provided for @reminderOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get reminderOff;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Remind me at {time}'**
  String reminderTime(String time);

  /// No description provided for @reminderDays.
  ///
  /// In en, this message translates to:
  /// **'On these days'**
  String get reminderDays;

  /// No description provided for @notificationsOff.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for this app. Turn them on in the phone\'s settings to get reminders.'**
  String get notificationsOff;

  /// No description provided for @miles.
  ///
  /// In en, this message translates to:
  /// **'mi'**
  String get miles;

  /// No description provided for @milesPerHour.
  ///
  /// In en, this message translates to:
  /// **'mph'**
  String get milesPerHour;

  /// No description provided for @pacePerMile.
  ///
  /// In en, this message translates to:
  /// **'min per mile'**
  String get pacePerMile;

  /// No description provided for @autoPaused.
  ///
  /// In en, this message translates to:
  /// **'Auto-paused. Standing still isn\'t counted.'**
  String get autoPaused;

  /// No description provided for @caloriesUnit.
  ///
  /// In en, this message translates to:
  /// **'kcal (est.)'**
  String get caloriesUnit;

  /// No description provided for @partOfRoutine.
  ///
  /// In en, this message translates to:
  /// **'{title} is running'**
  String partOfRoutine(String title);

  /// No description provided for @finishRoutineFirst.
  ///
  /// In en, this message translates to:
  /// **'Finish your routine first.'**
  String get finishRoutineFirst;

  /// No description provided for @splitSpoken.
  ///
  /// In en, this message translates to:
  /// **'{distance}. Pace {pace}.'**
  String splitSpoken(String distance, String pace);

  /// No description provided for @splitSpokenSpeed.
  ///
  /// In en, this message translates to:
  /// **'{distance}. Average speed {speed}.'**
  String splitSpokenSpeed(String distance, String speed);

  /// No description provided for @spokenKm.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 kilometre} other{{count} kilometres}}'**
  String spokenKm(int count);

  /// No description provided for @spokenMiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 mile} other{{count} miles}}'**
  String spokenMiles(int count);

  /// No description provided for @spokenPaceKm.
  ///
  /// In en, this message translates to:
  /// **'{minutes} {seconds} per kilometre'**
  String spokenPaceKm(int minutes, int seconds);

  /// No description provided for @spokenPaceMile.
  ///
  /// In en, this message translates to:
  /// **'{minutes} {seconds} per mile'**
  String spokenPaceMile(int minutes, int seconds);

  /// No description provided for @spokenKmh.
  ///
  /// In en, this message translates to:
  /// **'{speed} kilometres per hour'**
  String spokenKmh(String speed);

  /// No description provided for @spokenMph.
  ///
  /// In en, this message translates to:
  /// **'{speed} miles per hour'**
  String spokenMph(String speed);

  /// No description provided for @tabToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tabToday;

  /// No description provided for @tabPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get tabPlan;

  /// No description provided for @tabDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get tabDashboard;

  /// No description provided for @routines.
  ///
  /// In en, this message translates to:
  /// **'Routines'**
  String get routines;

  /// No description provided for @routinesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Line up everything you do in one go, like your morning routine. Start it once and it guides you through.'**
  String get routinesEmpty;

  /// No description provided for @newRoutine.
  ///
  /// In en, this message translates to:
  /// **'New routine'**
  String get newRoutine;

  /// No description provided for @editRoutine.
  ///
  /// In en, this message translates to:
  /// **'Edit routine'**
  String get editRoutine;

  /// No description provided for @blankRoutine.
  ///
  /// In en, this message translates to:
  /// **'Start from scratch'**
  String get blankRoutine;

  /// No description provided for @startFrom.
  ///
  /// In en, this message translates to:
  /// **'Start from'**
  String get startFrom;

  /// No description provided for @routineSummary.
  ///
  /// In en, this message translates to:
  /// **'{steps, plural, =1{1 step} other{{steps} steps}} · about {minutes} min'**
  String routineSummary(int steps, int minutes);

  /// No description provided for @routineSteps.
  ///
  /// In en, this message translates to:
  /// **'{steps, plural, =1{1 step} other{{steps} steps}}'**
  String routineSteps(int steps);

  /// No description provided for @routineName.
  ///
  /// In en, this message translates to:
  /// **'Routine name'**
  String get routineName;

  /// No description provided for @addStep.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get addStep;

  /// No description provided for @addLaps.
  ///
  /// In en, this message translates to:
  /// **'Add laps'**
  String get addLaps;

  /// No description provided for @addSteps.
  ///
  /// In en, this message translates to:
  /// **'Add a one-time part'**
  String get addSteps;

  /// No description provided for @lapsBlock.
  ///
  /// In en, this message translates to:
  /// **'Repeat {laps} times'**
  String lapsBlock(int laps);

  /// No description provided for @onceBlock.
  ///
  /// In en, this message translates to:
  /// **'Do once'**
  String get onceBlock;

  /// No description provided for @moreLaps.
  ///
  /// In en, this message translates to:
  /// **'One more lap'**
  String get moreLaps;

  /// No description provided for @fewerLaps.
  ///
  /// In en, this message translates to:
  /// **'One lap fewer'**
  String get fewerLaps;

  /// No description provided for @removeBlock.
  ///
  /// In en, this message translates to:
  /// **'Remove this part'**
  String get removeBlock;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDown;

  /// No description provided for @stepName.
  ///
  /// In en, this message translates to:
  /// **'Step name'**
  String get stepName;

  /// No description provided for @stepNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Give this step a name.'**
  String get stepNameRequired;

  /// No description provided for @howYouMove.
  ///
  /// In en, this message translates to:
  /// **'How do you move?'**
  String get howYouMove;

  /// No description provided for @moveStill.
  ///
  /// In en, this message translates to:
  /// **'On the spot'**
  String get moveStill;

  /// No description provided for @moveWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get moveWalk;

  /// No description provided for @moveJog.
  ///
  /// In en, this message translates to:
  /// **'Jog'**
  String get moveJog;

  /// No description provided for @moveRunWalk.
  ///
  /// In en, this message translates to:
  /// **'Jog and walk'**
  String get moveRunWalk;

  /// No description provided for @moveHint.
  ///
  /// In en, this message translates to:
  /// **'Walking and jogging are saved to Jogging, with distance and steps.'**
  String get moveHint;

  /// No description provided for @runWalkHint.
  ///
  /// In en, this message translates to:
  /// **'Jog until you\'re out of breath, tap to walk, then tap to jog again. Next ends the step.'**
  String get runWalkHint;

  /// No description provided for @stepEnds.
  ///
  /// In en, this message translates to:
  /// **'What ends this step?'**
  String get stepEnds;

  /// No description provided for @endTap.
  ///
  /// In en, this message translates to:
  /// **'I tap Next'**
  String get endTap;

  /// No description provided for @endTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get endTime;

  /// No description provided for @endDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get endDistance;

  /// No description provided for @endReps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get endReps;

  /// No description provided for @amountMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get amountMinutes;

  /// No description provided for @amountMetres.
  ///
  /// In en, this message translates to:
  /// **'Metres'**
  String get amountMetres;

  /// No description provided for @amountReps.
  ///
  /// In en, this message translates to:
  /// **'Repetitions'**
  String get amountReps;

  /// No description provided for @amountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a number above 0.'**
  String get amountInvalid;

  /// No description provided for @countsTowards.
  ///
  /// In en, this message translates to:
  /// **'Counts towards'**
  String get countsTowards;

  /// No description provided for @countsNowhere.
  ///
  /// In en, this message translates to:
  /// **'Nothing, just part of the routine'**
  String get countsNowhere;

  /// No description provided for @removeStep.
  ///
  /// In en, this message translates to:
  /// **'Remove step'**
  String get removeStep;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @needSteps.
  ///
  /// In en, this message translates to:
  /// **'Add at least one step first.'**
  String get needSteps;

  /// No description provided for @deleteRoutine.
  ///
  /// In en, this message translates to:
  /// **'Delete routine'**
  String get deleteRoutine;

  /// No description provided for @deleteRoutineBody.
  ///
  /// In en, this message translates to:
  /// **'This deletes the routine {name}. Sessions you recorded with it stay.'**
  String deleteRoutineBody(String name);

  /// No description provided for @untilTap.
  ///
  /// In en, this message translates to:
  /// **'until you tap Next'**
  String get untilTap;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(String minutes);

  /// No description provided for @metresShort.
  ///
  /// In en, this message translates to:
  /// **'{metres} m'**
  String metresShort(int metres);

  /// No description provided for @repsShort.
  ///
  /// In en, this message translates to:
  /// **'{reps} reps'**
  String repsShort(int reps);

  /// No description provided for @lapOf.
  ///
  /// In en, this message translates to:
  /// **'Lap {lap} of {laps}'**
  String lapOf(int lap, int laps);

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {steps}'**
  String stepOf(int step, int steps);

  /// No description provided for @nextUp.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}'**
  String nextUp(String name);

  /// No description provided for @lastStep.
  ///
  /// In en, this message translates to:
  /// **'Last step. Finish strong!'**
  String get lastStep;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @jogNow.
  ///
  /// In en, this message translates to:
  /// **'Jog now'**
  String get jogNow;

  /// No description provided for @walkNow.
  ///
  /// In en, this message translates to:
  /// **'Walk now'**
  String get walkNow;

  /// No description provided for @jogging.
  ///
  /// In en, this message translates to:
  /// **'Jogging'**
  String get jogging;

  /// No description provided for @jogTime.
  ///
  /// In en, this message translates to:
  /// **'{time} jogging so far'**
  String jogTime(String time);

  /// No description provided for @endRoutine.
  ///
  /// In en, this message translates to:
  /// **'End routine'**
  String get endRoutine;

  /// No description provided for @endRoutineBody.
  ///
  /// In en, this message translates to:
  /// **'Save what you\'ve done so far, or throw it away?'**
  String get endRoutineBody;

  /// No description provided for @routineDone.
  ///
  /// In en, this message translates to:
  /// **'Routine done!'**
  String get routineDone;

  /// No description provided for @discardRoutine.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardRoutine;

  /// No description provided for @discardRoutineBody.
  ///
  /// In en, this message translates to:
  /// **'This throws away everything recorded in this run. It can\'t be undone.'**
  String get discardRoutineBody;

  /// No description provided for @totalTime.
  ///
  /// In en, this message translates to:
  /// **'Total time'**
  String get totalTime;

  /// No description provided for @speakMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute} other{{minutes} minutes}}'**
  String speakMinutes(int minutes);

  /// No description provided for @speakSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds, plural, =1{1 second} other{{seconds} seconds}}'**
  String speakSeconds(int seconds);

  /// No description provided for @speakMetres.
  ///
  /// In en, this message translates to:
  /// **'{metres} metres'**
  String speakMetres(int metres);

  /// No description provided for @templateMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning at the park'**
  String get templateMorning;

  /// No description provided for @templateIntervals.
  ///
  /// In en, this message translates to:
  /// **'Quick intervals'**
  String get templateIntervals;

  /// No description provided for @templateEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening wind-down'**
  String get templateEvening;

  /// No description provided for @stepPreWorkout.
  ///
  /// In en, this message translates to:
  /// **'Pre-workout drink'**
  String get stepPreWorkout;

  /// No description provided for @stepWalkPark.
  ///
  /// In en, this message translates to:
  /// **'Walk to the park'**
  String get stepWalkPark;

  /// No description provided for @stepWarmUp.
  ///
  /// In en, this message translates to:
  /// **'Warm up'**
  String get stepWarmUp;

  /// No description provided for @stepLap.
  ///
  /// In en, this message translates to:
  /// **'Jog and walk a lap'**
  String get stepLap;

  /// No description provided for @stepPushUps.
  ///
  /// In en, this message translates to:
  /// **'Bench push-ups'**
  String get stepPushUps;

  /// No description provided for @stepArms.
  ///
  /// In en, this message translates to:
  /// **'Arm rotations'**
  String get stepArms;

  /// No description provided for @stepDips.
  ///
  /// In en, this message translates to:
  /// **'Dips'**
  String get stepDips;

  /// No description provided for @stepStretch.
  ///
  /// In en, this message translates to:
  /// **'Stretch'**
  String get stepStretch;

  /// No description provided for @stepMeditate.
  ///
  /// In en, this message translates to:
  /// **'Meditate'**
  String get stepMeditate;

  /// No description provided for @stepMouthOrgan.
  ///
  /// In en, this message translates to:
  /// **'Mouth organ'**
  String get stepMouthOrgan;

  /// No description provided for @stepWalkHome.
  ///
  /// In en, this message translates to:
  /// **'Walk home'**
  String get stepWalkHome;

  /// No description provided for @stepJog.
  ///
  /// In en, this message translates to:
  /// **'Jog'**
  String get stepJog;

  /// No description provided for @stepWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get stepWalk;

  /// No description provided for @stepFastJog.
  ///
  /// In en, this message translates to:
  /// **'Fast jog'**
  String get stepFastJog;

  /// No description provided for @stepCoolDown.
  ///
  /// In en, this message translates to:
  /// **'Cool-down walk'**
  String get stepCoolDown;

  /// No description provided for @stepWarmUpWalk.
  ///
  /// In en, this message translates to:
  /// **'Warm-up walk'**
  String get stepWarmUpWalk;

  /// No description provided for @stepTidy.
  ///
  /// In en, this message translates to:
  /// **'Tidy up'**
  String get stepTidy;

  /// No description provided for @stepRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get stepRead;

  /// No description provided for @courses.
  ///
  /// In en, this message translates to:
  /// **'Training courses'**
  String get courses;

  /// No description provided for @newCourse.
  ///
  /// In en, this message translates to:
  /// **'Build your own course'**
  String get newCourse;

  /// No description provided for @editCourse.
  ///
  /// In en, this message translates to:
  /// **'Edit course'**
  String get editCourse;

  /// No description provided for @courseStartRunning.
  ///
  /// In en, this message translates to:
  /// **'Start Running'**
  String get courseStartRunning;

  /// No description provided for @courseStartRunningAbout.
  ///
  /// In en, this message translates to:
  /// **'From the sofa to 30 minutes of jogging, by swapping walking for jogging a little more each week.'**
  String get courseStartRunningAbout;

  /// No description provided for @course5k.
  ///
  /// In en, this message translates to:
  /// **'First 5K'**
  String get course5k;

  /// No description provided for @course5kAbout.
  ///
  /// In en, this message translates to:
  /// **'For when you can jog about 15 minutes. Easy runs, intervals and a longer run take you to 5 km.'**
  String get course5kAbout;

  /// No description provided for @course10k.
  ///
  /// In en, this message translates to:
  /// **'Build to 10K'**
  String get course10k;

  /// No description provided for @course10kAbout.
  ///
  /// In en, this message translates to:
  /// **'For when you can jog 5 km. The long run grows slowly until you reach 10 km.'**
  String get course10kAbout;

  /// No description provided for @courseSafety.
  ///
  /// In en, this message translates to:
  /// **'Take a rest day between workouts, and repeat a week whenever it feels hard. Stop if you feel pain, dizziness or tightness in your chest. If you have a health condition or haven\'t exercised for a long time, talk to a doctor first.'**
  String get courseSafety;

  /// No description provided for @courseLength.
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, =1{1 week} other{{weeks} weeks}} · {days} workouts'**
  String courseLength(int weeks, int days);

  /// No description provided for @courseProgress.
  ///
  /// In en, this message translates to:
  /// **'Week {week}, workout {day}'**
  String courseProgress(int week, int day);

  /// No description provided for @courseFinished.
  ///
  /// In en, this message translates to:
  /// **'Course finished!'**
  String get courseFinished;

  /// No description provided for @weekN.
  ///
  /// In en, this message translates to:
  /// **'Week {week}'**
  String weekN(int week);

  /// No description provided for @workoutN.
  ///
  /// In en, this message translates to:
  /// **'Workout {day}'**
  String workoutN(int day);

  /// No description provided for @startCourse.
  ///
  /// In en, this message translates to:
  /// **'Start this course'**
  String get startCourse;

  /// No description provided for @startWorkout.
  ///
  /// In en, this message translates to:
  /// **'Start workout'**
  String get startWorkout;

  /// No description provided for @jumpHere.
  ///
  /// In en, this message translates to:
  /// **'Go to this week'**
  String get jumpHere;

  /// No description provided for @leaveCourse.
  ///
  /// In en, this message translates to:
  /// **'Leave course'**
  String get leaveCourse;

  /// No description provided for @leaveCourseBody.
  ///
  /// In en, this message translates to:
  /// **'Your place in the course is lost. Recorded sessions stay.'**
  String get leaveCourseBody;

  /// No description provided for @workoutIntervals.
  ///
  /// In en, this message translates to:
  /// **'{reps} × {jog} min jog, {walk} min walk'**
  String workoutIntervals(int reps, String jog, String walk);

  /// No description provided for @workoutSteady.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min steady jog'**
  String workoutSteady(String minutes);

  /// No description provided for @workoutDistance.
  ///
  /// In en, this message translates to:
  /// **'{km} km jog'**
  String workoutDistance(String km);

  /// No description provided for @courseName.
  ///
  /// In en, this message translates to:
  /// **'Course name'**
  String get courseName;

  /// No description provided for @courseNeedsRoutines.
  ///
  /// In en, this message translates to:
  /// **'Create a routine first. Your course is built from your routines.'**
  String get courseNeedsRoutines;

  /// No description provided for @addWeek.
  ///
  /// In en, this message translates to:
  /// **'Add week'**
  String get addWeek;

  /// No description provided for @copyWeek.
  ///
  /// In en, this message translates to:
  /// **'Copy last week'**
  String get copyWeek;

  /// No description provided for @removeWeek.
  ///
  /// In en, this message translates to:
  /// **'Remove week'**
  String get removeWeek;

  /// No description provided for @addWorkout.
  ///
  /// In en, this message translates to:
  /// **'Add workout'**
  String get addWorkout;

  /// No description provided for @courseNeedsWorkout.
  ///
  /// In en, this message translates to:
  /// **'Add at least one workout first.'**
  String get courseNeedsWorkout;

  /// No description provided for @deleteCourse.
  ///
  /// In en, this message translates to:
  /// **'Delete course'**
  String get deleteCourse;

  /// No description provided for @deleteCourseBody.
  ///
  /// In en, this message translates to:
  /// **'This deletes the course {name} and your place in it. Recorded sessions stay.'**
  String deleteCourseBody(String name);

  /// No description provided for @routineRunning.
  ///
  /// In en, this message translates to:
  /// **'A routine is running. Finish it first.'**
  String get routineRunning;

  /// No description provided for @levelN.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String levelN(int level);

  /// No description provided for @xpToNext.
  ///
  /// In en, this message translates to:
  /// **'{xp} XP to level {level}'**
  String xpToNext(int xp, int level);

  /// No description provided for @streakWeeks.
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, =0{No streak yet} =1{1-week streak} other{{weeks}-week streak}}'**
  String streakWeeks(int weeks);

  /// No description provided for @weekProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {target} days this week'**
  String weekProgress(int done, int target);

  /// No description provided for @weekOff.
  ///
  /// In en, this message translates to:
  /// **'Week off. Rest up!'**
  String get weekOff;

  /// No description provided for @mascotSleeping.
  ///
  /// In en, this message translates to:
  /// **'Zzz… wake me up with a session!'**
  String get mascotSleeping;

  /// No description provided for @mascotIdle.
  ///
  /// In en, this message translates to:
  /// **'Ready when you are!'**
  String get mascotIdle;

  /// No description provided for @mascotRunning.
  ///
  /// In en, this message translates to:
  /// **'Go, go, go!'**
  String get mascotRunning;

  /// No description provided for @mascotPaused.
  ///
  /// In en, this message translates to:
  /// **'Taking a breather.'**
  String get mascotPaused;

  /// No description provided for @mascotHappy.
  ///
  /// In en, this message translates to:
  /// **'Goal smashed! See you next week.'**
  String get mascotHappy;

  /// No description provided for @mascotDone.
  ///
  /// In en, this message translates to:
  /// **'Nice work today!'**
  String get mascotDone;

  /// No description provided for @mascotTap.
  ///
  /// In en, this message translates to:
  /// **'Say hello'**
  String get mascotTap;

  /// No description provided for @questToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s quest'**
  String get questToday;

  /// No description provided for @questWeek.
  ///
  /// In en, this message translates to:
  /// **'This week\'s quest'**
  String get questWeek;

  /// No description provided for @questXp.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP'**
  String questXp(int xp);

  /// No description provided for @questTwentyMinutes.
  ///
  /// In en, this message translates to:
  /// **'Be active for 20 minutes'**
  String get questTwentyMinutes;

  /// No description provided for @questThirtyMinutes.
  ///
  /// In en, this message translates to:
  /// **'Be active for 30 minutes'**
  String get questThirtyMinutes;

  /// No description provided for @questTwoSessions.
  ///
  /// In en, this message translates to:
  /// **'Record 2 sessions'**
  String get questTwoSessions;

  /// No description provided for @questTwoProfiles.
  ///
  /// In en, this message translates to:
  /// **'Use 2 different profiles'**
  String get questTwoProfiles;

  /// No description provided for @questFifteenInOne.
  ///
  /// In en, this message translates to:
  /// **'Go 15 minutes in one session'**
  String get questFifteenInOne;

  /// No description provided for @questFourDays.
  ///
  /// In en, this message translates to:
  /// **'Be active on 4 days'**
  String get questFourDays;

  /// No description provided for @questTwoHours.
  ///
  /// In en, this message translates to:
  /// **'Be active for 120 minutes'**
  String get questTwoHours;

  /// No description provided for @questThreeProfiles.
  ///
  /// In en, this message translates to:
  /// **'Use 3 different profiles'**
  String get questThreeProfiles;

  /// No description provided for @questFiveDays.
  ///
  /// In en, this message translates to:
  /// **'Be active on 5 days'**
  String get questFiveDays;

  /// No description provided for @progressOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {target}'**
  String progressOf(int done, int target);

  /// No description provided for @celebrateLevel.
  ///
  /// In en, this message translates to:
  /// **'Overall level {level}!'**
  String celebrateLevel(int level);

  /// No description provided for @celebrateProfileLevel.
  ///
  /// In en, this message translates to:
  /// **'{name} reached level {level}!'**
  String celebrateProfileLevel(String name, int level);

  /// No description provided for @celebrateWeek.
  ///
  /// In en, this message translates to:
  /// **'{name}: weekly goal hit!'**
  String celebrateWeek(String name);

  /// No description provided for @celebrateQuest.
  ///
  /// In en, this message translates to:
  /// **'Quest done! +{xp} XP'**
  String celebrateQuest(int xp);

  /// No description provided for @celebrateBadge.
  ///
  /// In en, this message translates to:
  /// **'New badge: {emoji} {name}'**
  String celebrateBadge(String emoji, String name);

  /// No description provided for @celebrateRecord.
  ///
  /// In en, this message translates to:
  /// **'New record for {name}!'**
  String celebrateRecord(String name);

  /// No description provided for @badgeFirstStep.
  ///
  /// In en, this message translates to:
  /// **'First step'**
  String get badgeFirstStep;

  /// No description provided for @badgeLevel5.
  ///
  /// In en, this message translates to:
  /// **'Level 5'**
  String get badgeLevel5;

  /// No description provided for @badgeLevel10.
  ///
  /// In en, this message translates to:
  /// **'Level 10'**
  String get badgeLevel10;

  /// No description provided for @badgeLevel25.
  ///
  /// In en, this message translates to:
  /// **'Level 25'**
  String get badgeLevel25;

  /// No description provided for @badgeStreak4.
  ///
  /// In en, this message translates to:
  /// **'4-week streak'**
  String get badgeStreak4;

  /// No description provided for @badgeStreak12.
  ///
  /// In en, this message translates to:
  /// **'12-week streak'**
  String get badgeStreak12;

  /// No description provided for @badgeStreak26.
  ///
  /// In en, this message translates to:
  /// **'Half-year streak'**
  String get badgeStreak26;

  /// No description provided for @badgeRun5k.
  ///
  /// In en, this message translates to:
  /// **'5 km jog'**
  String get badgeRun5k;

  /// No description provided for @badgeRun10k.
  ///
  /// In en, this message translates to:
  /// **'10 km jog'**
  String get badgeRun10k;

  /// No description provided for @badgeDistance50.
  ///
  /// In en, this message translates to:
  /// **'50 km in total'**
  String get badgeDistance50;

  /// No description provided for @badgeDistance250.
  ///
  /// In en, this message translates to:
  /// **'250 km in total'**
  String get badgeDistance250;

  /// No description provided for @badgeQuests10.
  ///
  /// In en, this message translates to:
  /// **'10 quests'**
  String get badgeQuests10;

  /// No description provided for @badgeQuests50.
  ///
  /// In en, this message translates to:
  /// **'50 quests'**
  String get badgeQuests50;

  /// No description provided for @badgeWins10.
  ///
  /// In en, this message translates to:
  /// **'10 wins'**
  String get badgeWins10;

  /// No description provided for @badgeEarlyBird.
  ///
  /// In en, this message translates to:
  /// **'Early bird'**
  String get badgeEarlyBird;

  /// No description provided for @badgeAllRounder.
  ///
  /// In en, this message translates to:
  /// **'4 profiles used'**
  String get badgeAllRounder;

  /// No description provided for @badgeRoutines10.
  ///
  /// In en, this message translates to:
  /// **'10 routines'**
  String get badgeRoutines10;

  /// No description provided for @badgeCourseDone.
  ///
  /// In en, this message translates to:
  /// **'Course finished'**
  String get badgeCourseDone;

  /// No description provided for @badgeLocked.
  ///
  /// In en, this message translates to:
  /// **'Not earned yet'**
  String get badgeLocked;

  /// No description provided for @badges.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get badges;

  /// No description provided for @allProfiles.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allProfiles;

  /// No description provided for @periodWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get periodWeek;

  /// No description provided for @periodMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get periodMonth;

  /// No description provided for @periodYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get periodYear;

  /// No description provided for @previousPeriod.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previousPeriod;

  /// No description provided for @nextPeriod.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextPeriod;

  /// No description provided for @statActive.
  ///
  /// In en, this message translates to:
  /// **'Active time'**
  String get statActive;

  /// No description provided for @statOffice.
  ///
  /// In en, this message translates to:
  /// **'Time at work'**
  String get statOffice;

  /// No description provided for @statDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get statDistance;

  /// No description provided for @statDays.
  ///
  /// In en, this message translates to:
  /// **'Active days'**
  String get statDays;

  /// No description provided for @statCalories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get statCalories;

  /// No description provided for @statCount.
  ///
  /// In en, this message translates to:
  /// **'Total count'**
  String get statCount;

  /// No description provided for @statWins.
  ///
  /// In en, this message translates to:
  /// **'Won'**
  String get statWins;

  /// No description provided for @chartMinutes.
  ///
  /// In en, this message translates to:
  /// **'Active minutes'**
  String get chartMinutes;

  /// No description provided for @chartOffice.
  ///
  /// In en, this message translates to:
  /// **'Hours at work'**
  String get chartOffice;

  /// No description provided for @chartCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get chartCount;

  /// No description provided for @chartBar.
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String chartBar(String label, String value);

  /// No description provided for @chartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded in this period.'**
  String get chartEmpty;

  /// No description provided for @activityCalendar.
  ///
  /// In en, this message translates to:
  /// **'Last 16 weeks'**
  String get activityCalendar;

  /// No description provided for @activityCalendarLabel.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 active day} other{{days} active days}} in the last 16 weeks'**
  String activityCalendarLabel(int days);

  /// No description provided for @less.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get less;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @records.
  ///
  /// In en, this message translates to:
  /// **'Personal records'**
  String get records;

  /// No description provided for @recordsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Finish a session to set your first record.'**
  String get recordsEmpty;

  /// No description provided for @recordDistance.
  ///
  /// In en, this message translates to:
  /// **'Longest distance'**
  String get recordDistance;

  /// No description provided for @recordTime.
  ///
  /// In en, this message translates to:
  /// **'Longest time'**
  String get recordTime;

  /// No description provided for @recordKm.
  ///
  /// In en, this message translates to:
  /// **'Fastest 1 km'**
  String get recordKm;

  /// No description provided for @record5k.
  ///
  /// In en, this message translates to:
  /// **'Fastest 5 km'**
  String get record5k;

  /// No description provided for @recordSteps.
  ///
  /// In en, this message translates to:
  /// **'Most steps'**
  String get recordSteps;

  /// No description provided for @recordStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get recordStreak;

  /// No description provided for @levels.
  ///
  /// In en, this message translates to:
  /// **'Levels and streaks'**
  String get levels;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your finished sessions will appear here.'**
  String get historyEmpty;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get showAll;

  /// No description provided for @deleteSession.
  ///
  /// In en, this message translates to:
  /// **'Delete session'**
  String get deleteSession;

  /// No description provided for @deleteSessionBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the session and the XP it earned. It can\'t be undone.'**
  String get deleteSessionBody;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'The picture could not be shared.'**
  String get shareFailed;

  /// No description provided for @shareText.
  ///
  /// In en, this message translates to:
  /// **'Tracked with LevelUp Daily'**
  String get shareText;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settingMiles.
  ///
  /// In en, this message translates to:
  /// **'Use miles'**
  String get settingMiles;

  /// No description provided for @settingWeight.
  ///
  /// In en, this message translates to:
  /// **'Body weight'**
  String get settingWeight;

  /// No description provided for @settingWeightHint.
  ///
  /// In en, this message translates to:
  /// **'Used only to estimate calories. It stays on this phone.'**
  String get settingWeightHint;

  /// No description provided for @weightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight in kg'**
  String get weightKg;

  /// No description provided for @weightValue.
  ///
  /// In en, this message translates to:
  /// **'{kg} kg'**
  String weightValue(String kg);

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @settingStride.
  ///
  /// In en, this message translates to:
  /// **'Step length'**
  String get settingStride;

  /// No description provided for @settingStrideHint.
  ///
  /// In en, this message translates to:
  /// **'Used for distance when there is no GPS.'**
  String get settingStrideHint;

  /// No description provided for @strideCm.
  ///
  /// In en, this message translates to:
  /// **'Step length in cm'**
  String get strideCm;

  /// No description provided for @strideValue.
  ///
  /// In en, this message translates to:
  /// **'{cm} cm'**
  String strideValue(int cm);

  /// No description provided for @strideFromGps.
  ///
  /// In en, this message translates to:
  /// **'From your last GPS jogs it\'s about {cm} cm.'**
  String strideFromGps(int cm);

  /// No description provided for @numberRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from {min} to {max}.'**
  String numberRange(int min, int max);

  /// No description provided for @settingAutoPause.
  ///
  /// In en, this message translates to:
  /// **'Auto-pause'**
  String get settingAutoPause;

  /// No description provided for @settingAutoPauseHint.
  ///
  /// In en, this message translates to:
  /// **'Leaves out time you stand still while jogging or cycling with GPS.'**
  String get settingAutoPauseHint;

  /// No description provided for @settingVoice.
  ///
  /// In en, this message translates to:
  /// **'Spoken updates'**
  String get settingVoice;

  /// No description provided for @settingVoiceHint.
  ///
  /// In en, this message translates to:
  /// **'Says each kilometre or mile, and each step of a routine.'**
  String get settingVoiceHint;

  /// No description provided for @settingHealth.
  ///
  /// In en, this message translates to:
  /// **'Health Connect'**
  String get settingHealth;

  /// No description provided for @settingHealthHint.
  ///
  /// In en, this message translates to:
  /// **'Copies finished exercise sessions there. The app never reads your health data.'**
  String get settingHealthHint;

  /// No description provided for @healthMissing.
  ///
  /// In en, this message translates to:
  /// **'Health Connect isn\'t available on this phone.'**
  String get healthMissing;

  /// No description provided for @healthRefused.
  ///
  /// In en, this message translates to:
  /// **'Health Connect needs permission to save your sessions.'**
  String get healthRefused;

  /// No description provided for @healthFailed.
  ///
  /// In en, this message translates to:
  /// **'Health Connect could not be opened. Try again later.'**
  String get healthFailed;

  /// No description provided for @backupExport.
  ///
  /// In en, this message translates to:
  /// **'Save a backup file'**
  String get backupExport;

  /// No description provided for @backupExportHint.
  ///
  /// In en, this message translates to:
  /// **'Not encrypted. It includes your routes, so keep it somewhere private.'**
  String get backupExportHint;

  /// No description provided for @backupImport.
  ///
  /// In en, this message translates to:
  /// **'Restore from a file'**
  String get backupImport;

  /// No description provided for @backupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved.'**
  String get backupSaved;

  /// No description provided for @backupImportBody.
  ///
  /// In en, this message translates to:
  /// **'This replaces everything in the app with the contents of the file. It can\'t be undone.'**
  String get backupImportBody;

  /// No description provided for @backupReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace everything'**
  String get backupReplace;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Backup restored.'**
  String get backupRestored;

  /// No description provided for @backupInvalid.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t a working LevelUp Daily backup. Nothing was changed.'**
  String get backupInvalid;

  /// No description provided for @backupTooNew.
  ///
  /// In en, this message translates to:
  /// **'This backup comes from a newer version of the app. Update the app first. Nothing was changed.'**
  String get backupTooNew;

  /// No description provided for @backupBusy.
  ///
  /// In en, this message translates to:
  /// **'Finish your running session or routine first.'**
  String get backupBusy;

  /// No description provided for @fileFailed.
  ///
  /// In en, this message translates to:
  /// **'The file could not be opened or saved.'**
  String get fileFailed;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'Everything you record stays on this phone. The app has no account, no ads and no server. Location is used only while a session is running. A copy leaves the phone only when you share a picture, save a backup, export attendance or switch on Health Connect.'**
  String get privacyBody;

  /// No description provided for @licences.
  ///
  /// In en, this message translates to:
  /// **'Open-source licences'**
  String get licences;

  /// No description provided for @reminderChannel.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminderChannel;

  /// No description provided for @reminderBody.
  ///
  /// In en, this message translates to:
  /// **'Time for your next session!'**
  String get reminderBody;

  /// No description provided for @reminderStreak.
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, =1{Keep your 1-week streak going!} other{Keep your {weeks}-week streak going!}}'**
  String reminderStreak(int weeks);

  /// No description provided for @reminderCheckOut.
  ///
  /// In en, this message translates to:
  /// **'Still at work? Don\'t forget to check out.'**
  String get reminderCheckOut;

  /// No description provided for @targetMiss.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{You can\'t miss another day and still reach {target}% this month.} =1{You can miss 1 more day and still reach {target}% this month.} other{You can miss {days} more days and still reach {target}% this month.}}'**
  String targetMiss(int days, int target);

  /// No description provided for @targetGone.
  ///
  /// In en, this message translates to:
  /// **'{target}% is out of reach this month. Best possible: {best}%.'**
  String targetGone(int target, int best);

  /// No description provided for @exportAttendance.
  ///
  /// In en, this message translates to:
  /// **'Export this month'**
  String get exportAttendance;

  /// No description provided for @exportSaved.
  ///
  /// In en, this message translates to:
  /// **'Attendance saved.'**
  String get exportSaved;

  /// No description provided for @csvDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get csvDate;

  /// No description provided for @csvStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get csvStatus;

  /// No description provided for @csvIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get csvIn;

  /// No description provided for @csvOut.
  ///
  /// In en, this message translates to:
  /// **'Check-out'**
  String get csvOut;

  /// No description provided for @csvHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get csvHours;

  /// No description provided for @csvAbsent.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get csvAbsent;

  /// No description provided for @discardSessionBody.
  ///
  /// In en, this message translates to:
  /// **'This throws away the session you\'re recording. It can\'t be undone.'**
  String get discardSessionBody;

  /// No description provided for @profilePosition.
  ///
  /// In en, this message translates to:
  /// **'Position in the profile strip'**
  String get profilePosition;

  /// No description provided for @moveEarlier.
  ///
  /// In en, this message translates to:
  /// **'Move earlier'**
  String get moveEarlier;

  /// No description provided for @moveLater.
  ///
  /// In en, this message translates to:
  /// **'Move later'**
  String get moveLater;

  /// No description provided for @chartNoSelection.
  ///
  /// In en, this message translates to:
  /// **'No bar selected'**
  String get chartNoSelection;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
