import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'Lanely'**
  String get appName;

  /// Title of the login screen
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginTitle;

  /// Subtitle under the login title
  ///
  /// In en, this message translates to:
  /// **'Access your delivery rounds'**
  String get loginSubtitle;

  /// No description provided for @companyCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Company code'**
  String get companyCodeLabel;

  /// No description provided for @companyCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Your company code'**
  String get companyCodeHint;

  /// No description provided for @scanCompanyCodeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Scan company code'**
  String get scanCompanyCodeTooltip;

  /// No description provided for @scanCompanyCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan company code'**
  String get scanCompanyCodeTitle;

  /// No description provided for @scanCompanyCodeInstruction.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the company QR code'**
  String get scanCompanyCodeInstruction;

  /// No description provided for @scanTorchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Toggle flash'**
  String get scanTorchTooltip;

  /// No description provided for @usernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameLabel;

  /// No description provided for @usernameHint.
  ///
  /// In en, this message translates to:
  /// **'Your username'**
  String get usernameHint;

  /// No description provided for @identifierLabel.
  ///
  /// In en, this message translates to:
  /// **'Username or email'**
  String get identifierLabel;

  /// No description provided for @identifierHint.
  ///
  /// In en, this message translates to:
  /// **'Your username or email'**
  String get identifierHint;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get passwordHint;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @signInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInButton;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get fieldRequired;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error, please check your connection.'**
  String get errorNetwork;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign in failed, please try again.'**
  String get loginFailed;

  /// No description provided for @orDivider.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get orDivider;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// No description provided for @googleSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign in failed, please try again.'**
  String get googleSignInFailed;

  /// No description provided for @environmentPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get environmentPickerTitle;

  /// No description provided for @environmentPickerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the API environment'**
  String get environmentPickerSubtitle;

  /// No description provided for @environmentSwitched.
  ///
  /// In en, this message translates to:
  /// **'Environment switched to {env}'**
  String environmentSwitched(String env);

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {name}'**
  String homeWelcome(String name);

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get commonError;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get commonApply;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navTours.
  ///
  /// In en, this message translates to:
  /// **'Tours'**
  String get navTours;

  /// No description provided for @navWaybills.
  ///
  /// In en, this message translates to:
  /// **'Waybills'**
  String get navWaybills;

  /// No description provided for @navAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get navAccount;

  /// No description provided for @deliveriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Deliveries'**
  String get deliveriesTitle;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @homeActiveTour.
  ///
  /// In en, this message translates to:
  /// **'Active tour'**
  String get homeActiveTour;

  /// No description provided for @homeNoActiveTour.
  ///
  /// In en, this message translates to:
  /// **'No active tour'**
  String get homeNoActiveTour;

  /// No description provided for @homeNoActiveTourSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to see your deliveries'**
  String get homeNoActiveTourSubtitle;

  /// No description provided for @homeQuickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick access'**
  String get homeQuickAccess;

  /// No description provided for @homeMyTours.
  ///
  /// In en, this message translates to:
  /// **'My tours'**
  String get homeMyTours;

  /// No description provided for @showCompleted.
  ///
  /// In en, this message translates to:
  /// **'Show completed'**
  String get showCompleted;

  /// No description provided for @tourBadge.
  ///
  /// In en, this message translates to:
  /// **'Tour'**
  String get tourBadge;

  /// No description provided for @toursTitle.
  ///
  /// In en, this message translates to:
  /// **'My tours'**
  String get toursTitle;

  /// No description provided for @toursEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tours assigned.'**
  String get toursEmpty;

  /// No description provided for @tourStops.
  ///
  /// In en, this message translates to:
  /// **'Stops'**
  String get tourStops;

  /// No description provided for @tourNoStops.
  ///
  /// In en, this message translates to:
  /// **'No stops in this tour.'**
  String get tourNoStops;

  /// No description provided for @tourDepot.
  ///
  /// In en, this message translates to:
  /// **'Depot'**
  String get tourDepot;

  /// No description provided for @tourVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get tourVehicle;

  /// No description provided for @tourPlannedDate.
  ///
  /// In en, this message translates to:
  /// **'Planned date'**
  String get tourPlannedDate;

  /// No description provided for @tourDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get tourDistance;

  /// No description provided for @tourDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get tourDuration;

  /// No description provided for @tourChangeStatus.
  ///
  /// In en, this message translates to:
  /// **'Change status'**
  String get tourChangeStatus;

  /// No description provided for @tourViewHistory.
  ///
  /// In en, this message translates to:
  /// **'Status history'**
  String get tourViewHistory;

  /// No description provided for @waybillsTitle.
  ///
  /// In en, this message translates to:
  /// **'My waybills'**
  String get waybillsTitle;

  /// No description provided for @waybillsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No waybills assigned.'**
  String get waybillsEmpty;

  /// No description provided for @ordersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No transport order'**
  String get ordersEmpty;

  /// No description provided for @ordersToPickup.
  ///
  /// In en, this message translates to:
  /// **'To pick up'**
  String get ordersToPickup;

  /// No description provided for @ordersToDeliver.
  ///
  /// In en, this message translates to:
  /// **'To deliver'**
  String get ordersToDeliver;

  /// No description provided for @ordersDone.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get ordersDone;

  /// No description provided for @orderPickupTitle.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get orderPickupTitle;

  /// No description provided for @orderDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get orderDeliveryTitle;

  /// No description provided for @orderDetailsSection.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get orderDetailsSection;

  /// No description provided for @orderScope.
  ///
  /// In en, this message translates to:
  /// **'Scope'**
  String get orderScope;

  /// No description provided for @scopeNational.
  ///
  /// In en, this message translates to:
  /// **'National'**
  String get scopeNational;

  /// No description provided for @scopeInternational.
  ///
  /// In en, this message translates to:
  /// **'International'**
  String get scopeInternational;

  /// No description provided for @callTooltip.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get callTooltip;

  /// No description provided for @navigateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Navigate'**
  String get navigateTooltip;

  /// No description provided for @orderStartPickup.
  ///
  /// In en, this message translates to:
  /// **'Start pickup'**
  String get orderStartPickup;

  /// No description provided for @orderStartDelivery.
  ///
  /// In en, this message translates to:
  /// **'Start delivery'**
  String get orderStartDelivery;

  /// No description provided for @waybillsFilterStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get waybillsFilterStatus;

  /// No description provided for @waybillsFilterAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get waybillsFilterAllStatuses;

  /// No description provided for @dateToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dateToday;

  /// No description provided for @waybillsPreviousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get waybillsPreviousDay;

  /// No description provided for @waybillsNextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get waybillsNextDay;

  /// No description provided for @dateFieldPickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get dateFieldPickup;

  /// No description provided for @dateFieldDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get dateFieldDelivery;

  /// No description provided for @dateFieldDock.
  ///
  /// In en, this message translates to:
  /// **'At dock'**
  String get dateFieldDock;

  /// No description provided for @waybillPickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get waybillPickup;

  /// No description provided for @waybillDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get waybillDelivery;

  /// No description provided for @waybillShipper.
  ///
  /// In en, this message translates to:
  /// **'Shipper'**
  String get waybillShipper;

  /// No description provided for @waybillConsignee.
  ///
  /// In en, this message translates to:
  /// **'Consignee'**
  String get waybillConsignee;

  /// No description provided for @waybillGoods.
  ///
  /// In en, this message translates to:
  /// **'Goods'**
  String get waybillGoods;

  /// No description provided for @waybillNoGoods.
  ///
  /// In en, this message translates to:
  /// **'No goods lines.'**
  String get waybillNoGoods;

  /// No description provided for @goodsItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Item {position}'**
  String goodsItemTitle(int position);

  /// No description provided for @goodsPackaging.
  ///
  /// In en, this message translates to:
  /// **'Packaging'**
  String get goodsPackaging;

  /// No description provided for @goodsPackages.
  ///
  /// In en, this message translates to:
  /// **'Packages'**
  String get goodsPackages;

  /// No description provided for @goodsMarks.
  ///
  /// In en, this message translates to:
  /// **'Marks and numbers'**
  String get goodsMarks;

  /// No description provided for @goodsWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get goodsWeight;

  /// No description provided for @goodsVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get goodsVolume;

  /// No description provided for @goodsDimensions.
  ///
  /// In en, this message translates to:
  /// **'Dimensions'**
  String get goodsDimensions;

  /// No description provided for @goodsDangerous.
  ///
  /// In en, this message translates to:
  /// **'Dangerous goods'**
  String get goodsDangerous;

  /// No description provided for @goodsUnNumber.
  ///
  /// In en, this message translates to:
  /// **'UN number'**
  String get goodsUnNumber;

  /// No description provided for @waybillSignatures.
  ///
  /// In en, this message translates to:
  /// **'Signatures'**
  String get waybillSignatures;

  /// No description provided for @waybillNoSignatures.
  ///
  /// In en, this message translates to:
  /// **'No signatures yet.'**
  String get waybillNoSignatures;

  /// No description provided for @waybillProof.
  ///
  /// In en, this message translates to:
  /// **'Proof of delivery'**
  String get waybillProof;

  /// No description provided for @waybillFailureReason.
  ///
  /// In en, this message translates to:
  /// **'Failure reason'**
  String get waybillFailureReason;

  /// No description provided for @waybillNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get waybillNotes;

  /// No description provided for @waybillChangeStatus.
  ///
  /// In en, this message translates to:
  /// **'Change status'**
  String get waybillChangeStatus;

  /// No description provided for @waybillAddSignature.
  ///
  /// In en, this message translates to:
  /// **'Add signature'**
  String get waybillAddSignature;

  /// No description provided for @waybillUploadProof.
  ///
  /// In en, this message translates to:
  /// **'Add proof photo'**
  String get waybillUploadProof;

  /// No description provided for @waybillViewHistory.
  ///
  /// In en, this message translates to:
  /// **'Status history'**
  String get waybillViewHistory;

  /// No description provided for @parcelChangeStatus.
  ///
  /// In en, this message translates to:
  /// **'Change parcel status'**
  String get parcelChangeStatus;

  /// No description provided for @statusNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get statusNote;

  /// No description provided for @statusFailureReason.
  ///
  /// In en, this message translates to:
  /// **'Failure reason'**
  String get statusFailureReason;

  /// No description provided for @statusFailureReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'A failure reason is required.'**
  String get statusFailureReasonRequired;

  /// No description provided for @statusUpdated.
  ///
  /// In en, this message translates to:
  /// **'Status updated.'**
  String get statusUpdated;

  /// No description provided for @reportFailedDelivery.
  ///
  /// In en, this message translates to:
  /// **'Failed delivery'**
  String get reportFailedDelivery;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get reportTitle;

  /// No description provided for @reportWaybillIntro.
  ///
  /// In en, this message translates to:
  /// **'Mark this delivery as failed and describe the issue.'**
  String get reportWaybillIntro;

  /// No description provided for @reportQuickReasons.
  ///
  /// In en, this message translates to:
  /// **'Quick reasons'**
  String get reportQuickReasons;

  /// No description provided for @reportReasonRecipientAbsent.
  ///
  /// In en, this message translates to:
  /// **'Recipient absent'**
  String get reportReasonRecipientAbsent;

  /// No description provided for @reportReasonWrongAddress.
  ///
  /// In en, this message translates to:
  /// **'Wrong address'**
  String get reportReasonWrongAddress;

  /// No description provided for @reportReasonRefused.
  ///
  /// In en, this message translates to:
  /// **'Parcel refused'**
  String get reportReasonRefused;

  /// No description provided for @reportReasonDamaged.
  ///
  /// In en, this message translates to:
  /// **'Parcel damaged'**
  String get reportReasonDamaged;

  /// No description provided for @reportReasonNoAccess.
  ///
  /// In en, this message translates to:
  /// **'Access impossible'**
  String get reportReasonNoAccess;

  /// No description provided for @reportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reportReasonOther;

  /// No description provided for @reportReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reportReasonLabel;

  /// No description provided for @reportNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Additional details (optional)'**
  String get reportNoteLabel;

  /// No description provided for @reportLocationCapturing.
  ///
  /// In en, this message translates to:
  /// **'Getting your location...'**
  String get reportLocationCapturing;

  /// No description provided for @reportLocationCaptured.
  ///
  /// In en, this message translates to:
  /// **'Location attached'**
  String get reportLocationCaptured;

  /// No description provided for @reportLocationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Location unavailable'**
  String get reportLocationUnavailable;

  /// No description provided for @reportLocationRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get reportLocationRetry;

  /// No description provided for @reportAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get reportAddPhoto;

  /// No description provided for @reportChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get reportChangePhoto;

  /// No description provided for @reportRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get reportRemovePhoto;

  /// No description provided for @reportSubmit.
  ///
  /// In en, this message translates to:
  /// **'Report failure'**
  String get reportSubmit;

  /// No description provided for @reportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Issue reported.'**
  String get reportSuccess;

  /// No description provided for @reportParcelTitle.
  ///
  /// In en, this message translates to:
  /// **'Report a parcel issue'**
  String get reportParcelTitle;

  /// No description provided for @reportParcelIntro.
  ///
  /// In en, this message translates to:
  /// **'Mark this parcel as failed and describe the issue.'**
  String get reportParcelIntro;

  /// No description provided for @reportParcelSubmit.
  ///
  /// In en, this message translates to:
  /// **'Mark as failed'**
  String get reportParcelSubmit;

  /// No description provided for @reportParcelAction.
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get reportParcelAction;

  /// No description provided for @signatureTitle.
  ///
  /// In en, this message translates to:
  /// **'Add signature'**
  String get signatureTitle;

  /// No description provided for @signatureRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get signatureRole;

  /// No description provided for @signatureSignerName.
  ///
  /// In en, this message translates to:
  /// **'Signer name'**
  String get signatureSignerName;

  /// No description provided for @signaturePlace.
  ///
  /// In en, this message translates to:
  /// **'Place (optional)'**
  String get signaturePlace;

  /// No description provided for @signatureMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get signatureMethod;

  /// No description provided for @signatureSaved.
  ///
  /// In en, this message translates to:
  /// **'Signature saved.'**
  String get signatureSaved;

  /// No description provided for @signatureClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get signatureClear;

  /// No description provided for @signatureFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Full screen'**
  String get signatureFullscreen;

  /// No description provided for @signatureDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get signatureDone;

  /// No description provided for @roleShipper.
  ///
  /// In en, this message translates to:
  /// **'Shipper'**
  String get roleShipper;

  /// No description provided for @roleConsignee.
  ///
  /// In en, this message translates to:
  /// **'Consignee'**
  String get roleConsignee;

  /// No description provided for @methodDrawn.
  ///
  /// In en, this message translates to:
  /// **'Drawn'**
  String get methodDrawn;

  /// No description provided for @methodTyped.
  ///
  /// In en, this message translates to:
  /// **'Typed'**
  String get methodTyped;

  /// No description provided for @methodClickwrap.
  ///
  /// In en, this message translates to:
  /// **'Clickwrap'**
  String get methodClickwrap;

  /// No description provided for @proofTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get proofTakePhoto;

  /// No description provided for @proofFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get proofFromGallery;

  /// No description provided for @proofUploaded.
  ///
  /// In en, this message translates to:
  /// **'Proof uploaded.'**
  String get proofUploaded;

  /// No description provided for @deliveryLoadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get deliveryLoadingTitle;

  /// No description provided for @deliveryDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get deliveryDeliveryTitle;

  /// No description provided for @deliveryStepParcels.
  ///
  /// In en, this message translates to:
  /// **'Parcels'**
  String get deliveryStepParcels;

  /// No description provided for @deliveryStepPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get deliveryStepPhoto;

  /// No description provided for @deliveryStepSignature.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get deliveryStepSignature;

  /// No description provided for @deliveryStepReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get deliveryStepReview;

  /// No description provided for @deliveryBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get deliveryBack;

  /// No description provided for @deliveryNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get deliveryNext;

  /// No description provided for @deliveryValidate.
  ///
  /// In en, this message translates to:
  /// **'Validate'**
  String get deliveryValidate;

  /// No description provided for @deliveryProcessDone.
  ///
  /// In en, this message translates to:
  /// **'Process completed.'**
  String get deliveryProcessDone;

  /// No description provided for @deliveryParcelsLoading.
  ///
  /// In en, this message translates to:
  /// **'Mark each parcel as loaded or not'**
  String get deliveryParcelsLoading;

  /// No description provided for @deliveryParcelsDelivery.
  ///
  /// In en, this message translates to:
  /// **'Mark each parcel as delivered or not'**
  String get deliveryParcelsDelivery;

  /// No description provided for @deliveryParcelsProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} confirmed'**
  String deliveryParcelsProgress(int done, int total);

  /// No description provided for @deliveryPhotoInstruction.
  ///
  /// In en, this message translates to:
  /// **'Add a photo (optional)'**
  String get deliveryPhotoInstruction;

  /// No description provided for @deliveryAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get deliveryAddPhoto;

  /// No description provided for @deliveryRetakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get deliveryRetakePhoto;

  /// No description provided for @deliveryRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get deliveryRemovePhoto;

  /// No description provided for @deliverySignatureLoading.
  ///
  /// In en, this message translates to:
  /// **'Ask the shipper to sign'**
  String get deliverySignatureLoading;

  /// No description provided for @deliverySignatureDelivery.
  ///
  /// In en, this message translates to:
  /// **'Ask the recipient to sign'**
  String get deliverySignatureDelivery;

  /// No description provided for @deliverySignedAt.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get deliverySignedAt;

  /// No description provided for @deliveryReviewInstruction.
  ///
  /// In en, this message translates to:
  /// **'Check and validate'**
  String get deliveryReviewInstruction;

  /// No description provided for @deliveryReviewParcels.
  ///
  /// In en, this message translates to:
  /// **'{ok} OK, {failed} failed'**
  String deliveryReviewParcels(int ok, int failed);

  /// No description provided for @deliveryReviewPhotoYes.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get deliveryReviewPhotoYes;

  /// No description provided for @deliveryReviewPhotoNo.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get deliveryReviewPhotoNo;

  /// No description provided for @deliveryReviewNewStatus.
  ///
  /// In en, this message translates to:
  /// **'New status'**
  String get deliveryReviewNewStatus;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTitle;

  /// No description provided for @accountCompany.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get accountCompany;

  /// No description provided for @accountChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get accountChangePassword;

  /// No description provided for @accountSessions.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get accountSessions;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @preferencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferencesTitle;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the app display language'**
  String get languageSubtitle;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// No description provided for @languageSystemHint.
  ///
  /// In en, this message translates to:
  /// **'Follow your device settings'**
  String get languageSystemHint;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageEnglishNative.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglishNative;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get languageFrench;

  /// No description provided for @languageFrenchNative.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrenchNative;

  /// No description provided for @settingsNavApp.
  ///
  /// In en, this message translates to:
  /// **'Navigation app'**
  String get settingsNavApp;

  /// No description provided for @navAppGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'Google Maps'**
  String get navAppGoogleMaps;

  /// No description provided for @navAppWaze.
  ///
  /// In en, this message translates to:
  /// **'Waze'**
  String get navAppWaze;

  /// No description provided for @navAppAppleMaps.
  ///
  /// In en, this message translates to:
  /// **'Apple Maps'**
  String get navAppAppleMaps;

  /// No description provided for @passwordCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get passwordCurrent;

  /// No description provided for @passwordNew.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get passwordNew;

  /// No description provided for @passwordConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get passwordConfirm;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed.'**
  String get passwordChanged;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordMismatch;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be 8 to 100 characters.'**
  String get passwordTooShort;

  /// No description provided for @passwordSubmit.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get passwordSubmit;

  /// No description provided for @sessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get sessionsTitle;

  /// No description provided for @sessionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No active sessions.'**
  String get sessionsEmpty;

  /// No description provided for @sessionCurrent.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get sessionCurrent;

  /// No description provided for @sessionRevoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get sessionRevoke;

  /// No description provided for @sessionsRevokeOthers.
  ///
  /// In en, this message translates to:
  /// **'Log out other devices'**
  String get sessionsRevokeOthers;

  /// No description provided for @sessionLastUsed.
  ///
  /// In en, this message translates to:
  /// **'Last used'**
  String get sessionLastUsed;

  /// No description provided for @sessionRevoked.
  ///
  /// In en, this message translates to:
  /// **'Device logged out.'**
  String get sessionRevoked;

  /// No description provided for @sessionsOthersRevoked.
  ///
  /// In en, this message translates to:
  /// **'Other devices logged out.'**
  String get sessionsOthersRevoked;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Status history'**
  String get historyTitle;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No history yet.'**
  String get historyEmpty;

  /// No description provided for @statusPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get statusPlanned;

  /// No description provided for @statusAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get statusAssigned;

  /// No description provided for @statusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get statusInProgress;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get statusDraft;

  /// No description provided for @statusIssued.
  ///
  /// In en, this message translates to:
  /// **'Issued'**
  String get statusIssued;

  /// No description provided for @statusCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get statusCollected;

  /// No description provided for @statusAtDock.
  ///
  /// In en, this message translates to:
  /// **'At dock'**
  String get statusAtDock;

  /// No description provided for @statusInTransit.
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get statusInTransit;

  /// No description provided for @statusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get statusDelivered;

  /// No description provided for @statusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statusFailed;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusLoaded.
  ///
  /// In en, this message translates to:
  /// **'Loaded'**
  String get statusLoaded;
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
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
