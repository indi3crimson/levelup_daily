// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'LevelUp Daily';

  @override
  String get profileJogging => 'Jogging';

  @override
  String get profileCycling => 'Bicycling';

  @override
  String get profileSports => 'Any Sports';

  @override
  String get profileOffice => 'Office';

  @override
  String weeklyTarget(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days a week',
      one: '1 day a week',
    );
    return '$_temp0';
  }

  @override
  String get changeAccent => 'Change colours';

  @override
  String get chooseAccent => 'Choose your colours';

  @override
  String get customColour => 'Mix your own';

  @override
  String get hue => 'Colour';

  @override
  String get richness => 'Richness';

  @override
  String get brightness => 'Brightness';

  @override
  String get save => 'Save';

  @override
  String get loadFailed =>
      'Your profiles could not be opened. Close the app and try again.';

  @override
  String get start => 'Start';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get finish => 'Finish';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get undo => 'Undo';

  @override
  String get keepGoing => 'Keep going';

  @override
  String get finishTitle => 'Finish this session?';

  @override
  String get saveSession => 'Save session';

  @override
  String get discardSession => 'Discard session';

  @override
  String get howDidItGo => 'How did it go?';

  @override
  String get win => 'Win';

  @override
  String get draw => 'Draw';

  @override
  String get loss => 'Loss';

  @override
  String get yourScore => 'Your score';

  @override
  String get theirScore => 'Their score';

  @override
  String get scorePair => 'Enter both scores, or leave both empty.';

  @override
  String alreadyRunning(String name) {
    return 'Finish your $name session first.';
  }

  @override
  String runningNow(String name) {
    return '$name is running';
  }

  @override
  String get open => 'Open';

  @override
  String winRate(int rate) {
    return '$rate% won';
  }

  @override
  String sessionsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
      zero: 'No sessions yet',
    );
    return '$_temp0';
  }

  @override
  String get sportFootball => 'Football';

  @override
  String get sportCricket => 'Cricket';

  @override
  String get sportBadminton => 'Badminton';

  @override
  String get sportTennis => 'Tennis';

  @override
  String get sportBasketball => 'Basketball';

  @override
  String get sportVolleyball => 'Volleyball';

  @override
  String get sportTableTennis => 'Table tennis';

  @override
  String get sportSwimming => 'Swimming';

  @override
  String get sportOther => 'Other';

  @override
  String get addOne => 'Add one';

  @override
  String get removeOne => 'Remove one';

  @override
  String goalOf(int goal) {
    return 'of $goal today';
  }

  @override
  String get today => 'today';

  @override
  String get checkIn => 'Check in';

  @override
  String get checkOut => 'Check out';

  @override
  String get checkedInToday => 'Done for today!';

  @override
  String checkedInAt(String time) {
    return 'Checked in at $time';
  }

  @override
  String forgotCheckOut(String date) {
    return 'You didn\'t check out on $date. When did you leave?';
  }

  @override
  String get setCheckOut => 'Set check-out time';

  @override
  String attendancePercent(int percent) {
    return '$percent% attendance';
  }

  @override
  String attendanceDays(int attended, int expected) {
    return '$attended of $expected days';
  }

  @override
  String hoursWorked(int hours, int minutes) {
    return '${hours}h ${minutes}m worked';
  }

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get dayPresent => 'Present';

  @override
  String get dayLeave => 'Leave';

  @override
  String get dayHoliday => 'Holiday';

  @override
  String get dayWorkFromHome => 'Work from home';

  @override
  String get dayWeeklyOff => 'Weekly off';

  @override
  String get dayClear => 'Clear mark';

  @override
  String get newProfile => 'New profile';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get profileName => 'Name';

  @override
  String get nameRequired => 'Give your profile a name.';

  @override
  String get howToTrack => 'What do you want to track?';

  @override
  String get trackSteps => 'Steps';

  @override
  String get trackTimer => 'Time';

  @override
  String get trackCheckIn => 'Check-in';

  @override
  String get trackCounter => 'Counter';

  @override
  String get trackingFixed =>
      'This can\'t be changed after the profile is created.';

  @override
  String get goalSteps => 'Steps a day (optional)';

  @override
  String get goalTimer => 'Minutes a day (optional)';

  @override
  String get goalCounter => 'Count a day (optional)';

  @override
  String get goalInvalid => 'Enter a whole number from 1 to 100000.';

  @override
  String get daysTarget => 'Weekly target';

  @override
  String get weeklyOffDays => 'Weekly off days';

  @override
  String get deleteProfile => 'Delete profile';

  @override
  String deleteProfileBody(String name) {
    return 'This deletes $name and everything recorded in it. It can\'t be undone.';
  }

  @override
  String get trackingChannel => 'Session tracking';

  @override
  String get kilometres => 'km';

  @override
  String get kmPerHour => 'km/h';

  @override
  String get pacePerKm => 'min per km';

  @override
  String get stepsUnit => 'steps';

  @override
  String get noGpsSteps =>
      'No GPS yet, so distance is estimated from your steps.';

  @override
  String get noGpsTimer => 'No GPS yet, so only time is being recorded.';

  @override
  String get lastSession => 'Last session';

  @override
  String get routeShape => 'Shape of your route';

  @override
  String minutesOf(int done, int goal) {
    return '$done of $goal minutes today';
  }

  @override
  String stepsOf(int done, int goal) {
    return '$done of $goal steps today';
  }

  @override
  String get addCheckIn => 'Add a check-in';

  @override
  String get editCheckIn => 'Edit check-in';

  @override
  String get deleteCheckIn => 'Delete check-in';

  @override
  String get deleteCheckInBody =>
      'This removes the check-in and its hours. It can\'t be undone.';

  @override
  String get checkInTime => 'Checked in';

  @override
  String get checkOutTime => 'Checked out';

  @override
  String get notCheckedOut => 'Not checked out';

  @override
  String get checkInFuture => 'Times can\'t be in the future.';

  @override
  String get checkOutBeforeCheckIn => 'Check-out must be after check-in.';

  @override
  String get checkInOverlap => 'This overlaps another check-in.';

  @override
  String get tapDayHint => 'Tap a day to edit its check-ins or mark it.';

  @override
  String get pickEmoji => 'Pick an emoji';

  @override
  String get ownEmoji => 'Or type your own';

  @override
  String get emojiInvalid => 'Enter a single emoji.';

  @override
  String get changeEmoji => 'Change emoji';

  @override
  String get attendanceTarget => 'Monthly attendance target, % (optional)';

  @override
  String get percentInvalid => 'Enter a whole number from 1 to 100.';

  @override
  String get reminder => 'Daily reminder';

  @override
  String get reminderOff => 'Off';

  @override
  String reminderTime(String time) {
    return 'Remind me at $time';
  }

  @override
  String get reminderDays => 'On these days';

  @override
  String get notificationsOff =>
      'Notifications are off for this app. Turn them on in the phone\'s settings to get reminders.';

  @override
  String get miles => 'mi';

  @override
  String get milesPerHour => 'mph';

  @override
  String get pacePerMile => 'min per mile';

  @override
  String get autoPaused => 'Auto-paused. Standing still isn\'t counted.';

  @override
  String get caloriesUnit => 'kcal (est.)';

  @override
  String partOfRoutine(String title) {
    return '$title is running';
  }

  @override
  String get finishRoutineFirst => 'Finish your routine first.';

  @override
  String splitSpoken(String distance, String pace) {
    return '$distance. Pace $pace.';
  }

  @override
  String splitSpokenSpeed(String distance, String speed) {
    return '$distance. Average speed $speed.';
  }

  @override
  String spokenKm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kilometres',
      one: '1 kilometre',
    );
    return '$_temp0';
  }

  @override
  String spokenMiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miles',
      one: '1 mile',
    );
    return '$_temp0';
  }

  @override
  String spokenPaceKm(int minutes, int seconds) {
    return '$minutes $seconds per kilometre';
  }

  @override
  String spokenPaceMile(int minutes, int seconds) {
    return '$minutes $seconds per mile';
  }

  @override
  String spokenKmh(String speed) {
    return '$speed kilometres per hour';
  }

  @override
  String spokenMph(String speed) {
    return '$speed miles per hour';
  }

  @override
  String get tabToday => 'Today';

  @override
  String get tabPlan => 'Plan';

  @override
  String get tabDashboard => 'Dashboard';

  @override
  String get routines => 'Routines';

  @override
  String get routinesEmpty =>
      'Line up everything you do in one go, like your morning routine. Start it once and it guides you through.';

  @override
  String get newRoutine => 'New routine';

  @override
  String get editRoutine => 'Edit routine';

  @override
  String get blankRoutine => 'Start from scratch';

  @override
  String get startFrom => 'Start from';

  @override
  String routineSummary(int steps, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps steps',
      one: '1 step',
    );
    return '$_temp0 · about $minutes min';
  }

  @override
  String routineSteps(int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps steps',
      one: '1 step',
    );
    return '$_temp0';
  }

  @override
  String get routineName => 'Routine name';

  @override
  String get addStep => 'Add step';

  @override
  String get addLaps => 'Add laps';

  @override
  String get addSteps => 'Add a one-time part';

  @override
  String lapsBlock(int laps) {
    return 'Repeat $laps times';
  }

  @override
  String get onceBlock => 'Do once';

  @override
  String get moreLaps => 'One more lap';

  @override
  String get fewerLaps => 'One lap fewer';

  @override
  String get removeBlock => 'Remove this part';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get stepName => 'Step name';

  @override
  String get stepNameRequired => 'Give this step a name.';

  @override
  String get howYouMove => 'How do you move?';

  @override
  String get moveStill => 'On the spot';

  @override
  String get moveWalk => 'Walk';

  @override
  String get moveJog => 'Jog';

  @override
  String get moveRunWalk => 'Jog and walk';

  @override
  String get moveHint =>
      'Walking and jogging are saved to Jogging, with distance and steps.';

  @override
  String get runWalkHint =>
      'Jog until you\'re out of breath, tap to walk, then tap to jog again. Next ends the step.';

  @override
  String get stepEnds => 'What ends this step?';

  @override
  String get endTap => 'I tap Next';

  @override
  String get endTime => 'Time';

  @override
  String get endDistance => 'Distance';

  @override
  String get endReps => 'Reps';

  @override
  String get amountMinutes => 'Minutes';

  @override
  String get amountMetres => 'Metres';

  @override
  String get amountReps => 'Repetitions';

  @override
  String get amountInvalid => 'Enter a number above 0.';

  @override
  String get countsTowards => 'Counts towards';

  @override
  String get countsNowhere => 'Nothing, just part of the routine';

  @override
  String get removeStep => 'Remove step';

  @override
  String get done => 'Done';

  @override
  String get needSteps => 'Add at least one step first.';

  @override
  String get deleteRoutine => 'Delete routine';

  @override
  String deleteRoutineBody(String name) {
    return 'This deletes the routine $name. Sessions you recorded with it stay.';
  }

  @override
  String get untilTap => 'until you tap Next';

  @override
  String minutesShort(String minutes) {
    return '$minutes min';
  }

  @override
  String metresShort(int metres) {
    return '$metres m';
  }

  @override
  String repsShort(int reps) {
    return '$reps reps';
  }

  @override
  String lapOf(int lap, int laps) {
    return 'Lap $lap of $laps';
  }

  @override
  String stepOf(int step, int steps) {
    return 'Step $step of $steps';
  }

  @override
  String nextUp(String name) {
    return 'Next: $name';
  }

  @override
  String get lastStep => 'Last step. Finish strong!';

  @override
  String get next => 'Next';

  @override
  String get jogNow => 'Jog now';

  @override
  String get walkNow => 'Walk now';

  @override
  String get jogging => 'Jogging';

  @override
  String jogTime(String time) {
    return '$time jogging so far';
  }

  @override
  String get endRoutine => 'End routine';

  @override
  String get endRoutineBody =>
      'Save what you\'ve done so far, or throw it away?';

  @override
  String get routineDone => 'Routine done!';

  @override
  String get discardRoutine => 'Discard';

  @override
  String get discardRoutineBody =>
      'This throws away everything recorded in this run. It can\'t be undone.';

  @override
  String get totalTime => 'Total time';

  @override
  String speakMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String speakSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconds',
      one: '1 second',
    );
    return '$_temp0';
  }

  @override
  String speakMetres(int metres) {
    return '$metres metres';
  }

  @override
  String get templateMorning => 'Morning at the park';

  @override
  String get templateIntervals => 'Quick intervals';

  @override
  String get templateEvening => 'Evening wind-down';

  @override
  String get stepPreWorkout => 'Pre-workout drink';

  @override
  String get stepWalkPark => 'Walk to the park';

  @override
  String get stepWarmUp => 'Warm up';

  @override
  String get stepLap => 'Jog and walk a lap';

  @override
  String get stepPushUps => 'Bench push-ups';

  @override
  String get stepArms => 'Arm rotations';

  @override
  String get stepDips => 'Dips';

  @override
  String get stepStretch => 'Stretch';

  @override
  String get stepMeditate => 'Meditate';

  @override
  String get stepMouthOrgan => 'Mouth organ';

  @override
  String get stepWalkHome => 'Walk home';

  @override
  String get stepJog => 'Jog';

  @override
  String get stepWalk => 'Walk';

  @override
  String get stepFastJog => 'Fast jog';

  @override
  String get stepCoolDown => 'Cool-down walk';

  @override
  String get stepWarmUpWalk => 'Warm-up walk';

  @override
  String get stepTidy => 'Tidy up';

  @override
  String get stepRead => 'Read';

  @override
  String get courses => 'Training courses';

  @override
  String get newCourse => 'Build your own course';

  @override
  String get editCourse => 'Edit course';

  @override
  String get courseStartRunning => 'Start Running';

  @override
  String get courseStartRunningAbout =>
      'From the sofa to 30 minutes of jogging, by swapping walking for jogging a little more each week.';

  @override
  String get course5k => 'First 5K';

  @override
  String get course5kAbout =>
      'For when you can jog about 15 minutes. Easy runs, intervals and a longer run take you to 5 km.';

  @override
  String get course10k => 'Build to 10K';

  @override
  String get course10kAbout =>
      'For when you can jog 5 km. The long run grows slowly until you reach 10 km.';

  @override
  String get courseSafety =>
      'Take a rest day between workouts, and repeat a week whenever it feels hard. Stop if you feel pain, dizziness or tightness in your chest. If you have a health condition or haven\'t exercised for a long time, talk to a doctor first.';

  @override
  String courseLength(int weeks, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks weeks',
      one: '1 week',
    );
    return '$_temp0 · $days workouts';
  }

  @override
  String courseProgress(int week, int day) {
    return 'Week $week, workout $day';
  }

  @override
  String get courseFinished => 'Course finished!';

  @override
  String weekN(int week) {
    return 'Week $week';
  }

  @override
  String workoutN(int day) {
    return 'Workout $day';
  }

  @override
  String get startCourse => 'Start this course';

  @override
  String get startWorkout => 'Start workout';

  @override
  String get jumpHere => 'Go to this week';

  @override
  String get leaveCourse => 'Leave course';

  @override
  String get leaveCourseBody =>
      'Your place in the course is lost. Recorded sessions stay.';

  @override
  String workoutIntervals(int reps, String jog, String walk) {
    return '$reps × $jog min jog, $walk min walk';
  }

  @override
  String workoutSteady(String minutes) {
    return '$minutes min steady jog';
  }

  @override
  String workoutDistance(String km) {
    return '$km km jog';
  }

  @override
  String get courseName => 'Course name';

  @override
  String get courseNeedsRoutines =>
      'Create a routine first. Your course is built from your routines.';

  @override
  String get addWeek => 'Add week';

  @override
  String get copyWeek => 'Copy last week';

  @override
  String get removeWeek => 'Remove week';

  @override
  String get addWorkout => 'Add workout';

  @override
  String get courseNeedsWorkout => 'Add at least one workout first.';

  @override
  String get deleteCourse => 'Delete course';

  @override
  String deleteCourseBody(String name) {
    return 'This deletes the course $name and your place in it. Recorded sessions stay.';
  }

  @override
  String get routineRunning => 'A routine is running. Finish it first.';

  @override
  String levelN(int level) {
    return 'Level $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '$xp XP to level $level';
  }

  @override
  String streakWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks-week streak',
      one: '1-week streak',
      zero: 'No streak yet',
    );
    return '$_temp0';
  }

  @override
  String weekProgress(int done, int target) {
    return '$done of $target days this week';
  }

  @override
  String get weekOff => 'Week off. Rest up!';

  @override
  String get mascotSleeping => 'Zzz… wake me up with a session!';

  @override
  String get mascotIdle => 'Ready when you are!';

  @override
  String get mascotRunning => 'Go, go, go!';

  @override
  String get mascotPaused => 'Taking a breather.';

  @override
  String get mascotHappy => 'Goal smashed! See you next week.';

  @override
  String get mascotDone => 'Nice work today!';

  @override
  String get mascotTap => 'Say hello';

  @override
  String get questToday => 'Today\'s quest';

  @override
  String get questWeek => 'This week\'s quest';

  @override
  String questXp(int xp) {
    return '+$xp XP';
  }

  @override
  String get questTwentyMinutes => 'Be active for 20 minutes';

  @override
  String get questThirtyMinutes => 'Be active for 30 minutes';

  @override
  String get questTwoSessions => 'Record 2 sessions';

  @override
  String get questTwoProfiles => 'Use 2 different profiles';

  @override
  String get questFifteenInOne => 'Go 15 minutes in one session';

  @override
  String get questFourDays => 'Be active on 4 days';

  @override
  String get questTwoHours => 'Be active for 120 minutes';

  @override
  String get questThreeProfiles => 'Use 3 different profiles';

  @override
  String get questFiveDays => 'Be active on 5 days';

  @override
  String progressOf(int done, int target) {
    return '$done of $target';
  }

  @override
  String celebrateLevel(int level) {
    return 'Overall level $level!';
  }

  @override
  String celebrateProfileLevel(String name, int level) {
    return '$name reached level $level!';
  }

  @override
  String celebrateWeek(String name) {
    return '$name: weekly goal hit!';
  }

  @override
  String celebrateQuest(int xp) {
    return 'Quest done! +$xp XP';
  }

  @override
  String celebrateBadge(String emoji, String name) {
    return 'New badge: $emoji $name';
  }

  @override
  String celebrateRecord(String name) {
    return 'New record for $name!';
  }

  @override
  String get badgeFirstStep => 'First step';

  @override
  String get badgeLevel5 => 'Level 5';

  @override
  String get badgeLevel10 => 'Level 10';

  @override
  String get badgeLevel25 => 'Level 25';

  @override
  String get badgeStreak4 => '4-week streak';

  @override
  String get badgeStreak12 => '12-week streak';

  @override
  String get badgeStreak26 => 'Half-year streak';

  @override
  String get badgeRun5k => '5 km jog';

  @override
  String get badgeRun10k => '10 km jog';

  @override
  String get badgeDistance50 => '50 km in total';

  @override
  String get badgeDistance250 => '250 km in total';

  @override
  String get badgeQuests10 => '10 quests';

  @override
  String get badgeQuests50 => '50 quests';

  @override
  String get badgeWins10 => '10 wins';

  @override
  String get badgeEarlyBird => 'Early bird';

  @override
  String get badgeAllRounder => '4 profiles used';

  @override
  String get badgeRoutines10 => '10 routines';

  @override
  String get badgeCourseDone => 'Course finished';

  @override
  String get badgeLocked => 'Not earned yet';

  @override
  String get badges => 'Badges';

  @override
  String get allProfiles => 'All';

  @override
  String get periodWeek => 'Week';

  @override
  String get periodMonth => 'Month';

  @override
  String get periodYear => 'Year';

  @override
  String get previousPeriod => 'Previous';

  @override
  String get nextPeriod => 'Next';

  @override
  String get statActive => 'Active time';

  @override
  String get statOffice => 'Time at work';

  @override
  String get statDistance => 'Distance';

  @override
  String get statDays => 'Active days';

  @override
  String get statCalories => 'Calories';

  @override
  String get statCount => 'Total count';

  @override
  String get statWins => 'Won';

  @override
  String get chartMinutes => 'Active minutes';

  @override
  String get chartOffice => 'Hours at work';

  @override
  String get chartCount => 'Count';

  @override
  String chartBar(String label, String value) {
    return '$label: $value';
  }

  @override
  String get chartEmpty => 'Nothing recorded in this period.';

  @override
  String get activityCalendar => 'Last 16 weeks';

  @override
  String activityCalendarLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days active days',
      one: '1 active day',
    );
    return '$_temp0 in the last 16 weeks';
  }

  @override
  String get less => 'Less';

  @override
  String get more => 'More';

  @override
  String get records => 'Personal records';

  @override
  String get recordsEmpty => 'Finish a session to set your first record.';

  @override
  String get recordDistance => 'Longest distance';

  @override
  String get recordTime => 'Longest time';

  @override
  String get recordKm => 'Fastest 1 km';

  @override
  String get record5k => 'Fastest 5 km';

  @override
  String get recordSteps => 'Most steps';

  @override
  String get recordStreak => 'Best streak';

  @override
  String get levels => 'Levels and streaks';

  @override
  String get history => 'History';

  @override
  String get historyEmpty => 'Your finished sessions will appear here.';

  @override
  String get showAll => 'Show all';

  @override
  String get deleteSession => 'Delete session';

  @override
  String get deleteSessionBody =>
      'This removes the session and the XP it earned. It can\'t be undone.';

  @override
  String get share => 'Share';

  @override
  String get shareFailed => 'The picture could not be shared.';

  @override
  String get shareText => 'Tracked with LevelUp Daily';

  @override
  String get settings => 'Settings';

  @override
  String get settingMiles => 'Use miles';

  @override
  String get settingWeight => 'Body weight';

  @override
  String get settingWeightHint =>
      'Used only to estimate calories. It stays on this phone.';

  @override
  String get weightKg => 'Weight in kg';

  @override
  String weightValue(String kg) {
    return '$kg kg';
  }

  @override
  String get notSet => 'Not set';

  @override
  String get clear => 'Clear';

  @override
  String get settingStride => 'Step length';

  @override
  String get settingStrideHint => 'Used for distance when there is no GPS.';

  @override
  String get strideCm => 'Step length in cm';

  @override
  String strideValue(int cm) {
    return '$cm cm';
  }

  @override
  String strideFromGps(int cm) {
    return 'From your last GPS jogs it\'s about $cm cm.';
  }

  @override
  String numberRange(int min, int max) {
    return 'Enter a number from $min to $max.';
  }

  @override
  String get settingAutoPause => 'Auto-pause';

  @override
  String get settingAutoPauseHint =>
      'Leaves out time you stand still while jogging or cycling with GPS.';

  @override
  String get settingVoice => 'Spoken updates';

  @override
  String get settingVoiceHint =>
      'Says each kilometre or mile, and each step of a routine.';

  @override
  String get settingHealth => 'Health Connect';

  @override
  String get settingHealthHint =>
      'Copies finished exercise sessions there. The app never reads your health data.';

  @override
  String get healthMissing => 'Health Connect isn\'t available on this phone.';

  @override
  String get healthRefused =>
      'Health Connect needs permission to save your sessions.';

  @override
  String get healthFailed =>
      'Health Connect could not be opened. Try again later.';

  @override
  String get backupExport => 'Save a backup file';

  @override
  String get backupExportHint =>
      'Not encrypted. It includes your routes, so keep it somewhere private.';

  @override
  String get backupImport => 'Restore from a file';

  @override
  String get backupSaved => 'Backup saved.';

  @override
  String get backupImportBody =>
      'This replaces everything in the app with the contents of the file. It can\'t be undone.';

  @override
  String get backupReplace => 'Replace everything';

  @override
  String get backupRestored => 'Backup restored.';

  @override
  String get backupInvalid =>
      'This isn\'t a working LevelUp Daily backup. Nothing was changed.';

  @override
  String get backupTooNew =>
      'This backup comes from a newer version of the app. Update the app first. Nothing was changed.';

  @override
  String get backupBusy => 'Finish your running session or routine first.';

  @override
  String get fileFailed => 'The file could not be opened or saved.';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyBody =>
      'Everything you record stays on this phone. The app has no account, no ads and no server. Location is used only while a session is running. A copy leaves the phone only when you share a picture, save a backup, export attendance or switch on Health Connect.';

  @override
  String get licences => 'Open-source licences';

  @override
  String get reminderChannel => 'Reminders';

  @override
  String get reminderBody => 'Time for your next session!';

  @override
  String reminderStreak(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Keep your $weeks-week streak going!',
      one: 'Keep your 1-week streak going!',
    );
    return '$_temp0';
  }

  @override
  String get reminderCheckOut => 'Still at work? Don\'t forget to check out.';

  @override
  String targetMiss(int days, int target) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'You can miss $days more days and still reach $target% this month.',
      one: 'You can miss 1 more day and still reach $target% this month.',
      zero: 'You can\'t miss another day and still reach $target% this month.',
    );
    return '$_temp0';
  }

  @override
  String targetGone(int target, int best) {
    return '$target% is out of reach this month. Best possible: $best%.';
  }

  @override
  String get exportAttendance => 'Export this month';

  @override
  String get exportSaved => 'Attendance saved.';

  @override
  String get csvDate => 'Date';

  @override
  String get csvStatus => 'Status';

  @override
  String get csvIn => 'Check-in';

  @override
  String get csvOut => 'Check-out';

  @override
  String get csvHours => 'Hours';

  @override
  String get csvAbsent => 'Absent';

  @override
  String get discardSessionBody =>
      'This throws away the session you\'re recording. It can\'t be undone.';

  @override
  String get profilePosition => 'Position in the profile strip';

  @override
  String get moveEarlier => 'Move earlier';

  @override
  String get moveLater => 'Move later';

  @override
  String get chartNoSelection => 'No bar selected';
}
