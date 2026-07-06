// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Lanely';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginSubtitle => 'Access your delivery rounds';

  @override
  String get companyCodeLabel => 'Company code';

  @override
  String get companyCodeHint => 'Your company code';

  @override
  String get scanCompanyCodeTooltip => 'Scan company code';

  @override
  String get scanCompanyCodeTitle => 'Scan company code';

  @override
  String get scanCompanyCodeInstruction =>
      'Point the camera at the company QR code';

  @override
  String get scanTorchTooltip => 'Toggle flash';

  @override
  String get usernameLabel => 'Username';

  @override
  String get usernameHint => 'Your username';

  @override
  String get identifierLabel => 'Username or email';

  @override
  String get identifierHint => 'Your username or email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Your password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get signInButton => 'Sign in';

  @override
  String get fieldRequired => 'This field is required.';

  @override
  String get errorNetwork => 'Network error, please check your connection.';

  @override
  String get loginFailed => 'Sign in failed, please try again.';

  @override
  String get orDivider => 'or';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get googleSignInFailed => 'Google sign in failed, please try again.';

  @override
  String get environmentPickerTitle => 'Environment';

  @override
  String get environmentPickerSubtitle => 'Choose the API environment';

  @override
  String environmentSwitched(String env) {
    return 'Environment switched to $env';
  }

  @override
  String get homeTitle => 'Home';

  @override
  String homeWelcome(String name) {
    return 'Signed in as $name';
  }

  @override
  String get logout => 'Log out';

  @override
  String get commonError => 'Something went wrong.';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonApply => 'Apply';

  @override
  String get navHome => 'Home';

  @override
  String get navTours => 'Tours';

  @override
  String get navWaybills => 'Waybills';

  @override
  String get navAccount => 'Account';

  @override
  String get deliveriesTitle => 'Deliveries';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get homeActiveTour => 'Active tour';

  @override
  String get homeNoActiveTour => 'No active tour';

  @override
  String get homeNoActiveTourSubtitle => 'Tap to see your deliveries';

  @override
  String get homeQuickAccess => 'Quick access';

  @override
  String get homeMyTours => 'My tours';

  @override
  String get showCompleted => 'Show completed';

  @override
  String get tourBadge => 'Tour';

  @override
  String get toursTitle => 'My tours';

  @override
  String get toursEmpty => 'No tours assigned.';

  @override
  String get tourStops => 'Stops';

  @override
  String get tourNoStops => 'No stops in this tour.';

  @override
  String get tourDepot => 'Depot';

  @override
  String get tourVehicle => 'Vehicle';

  @override
  String get tourPlannedDate => 'Planned date';

  @override
  String get tourDistance => 'Distance';

  @override
  String get tourDuration => 'Duration';

  @override
  String get tourChangeStatus => 'Change status';

  @override
  String get tourViewHistory => 'Status history';

  @override
  String get waybillsTitle => 'My waybills';

  @override
  String get waybillsEmpty => 'No waybills assigned.';

  @override
  String get ordersEmpty => 'No transport order';

  @override
  String get ordersToPickup => 'To pick up';

  @override
  String get ordersToDeliver => 'To deliver';

  @override
  String get ordersDone => 'Delivered';

  @override
  String get orderPickupTitle => 'Pickup';

  @override
  String get orderDeliveryTitle => 'Delivery';

  @override
  String get orderDetailsSection => 'Details';

  @override
  String get orderScope => 'Scope';

  @override
  String get scopeNational => 'National';

  @override
  String get scopeInternational => 'International';

  @override
  String get callTooltip => 'Call';

  @override
  String get navigateTooltip => 'Navigate';

  @override
  String get orderStartPickup => 'Start pickup';

  @override
  String get orderStartDelivery => 'Start delivery';

  @override
  String get waybillsFilterStatus => 'Status';

  @override
  String get waybillsFilterAllStatuses => 'All';

  @override
  String get dateToday => 'Today';

  @override
  String get waybillsPreviousDay => 'Previous day';

  @override
  String get waybillsNextDay => 'Next day';

  @override
  String get dateFieldPickup => 'Pickup';

  @override
  String get dateFieldDelivery => 'Delivery';

  @override
  String get dateFieldDock => 'At dock';

  @override
  String get waybillPickup => 'Pickup';

  @override
  String get waybillDelivery => 'Delivery';

  @override
  String get waybillShipper => 'Shipper';

  @override
  String get waybillConsignee => 'Consignee';

  @override
  String get waybillGoods => 'Goods';

  @override
  String get waybillNoGoods => 'No goods lines.';

  @override
  String goodsItemTitle(int position) {
    return 'Item $position';
  }

  @override
  String get goodsPackaging => 'Packaging';

  @override
  String get goodsPackages => 'Packages';

  @override
  String get goodsMarks => 'Marks and numbers';

  @override
  String get goodsWeight => 'Weight';

  @override
  String get goodsVolume => 'Volume';

  @override
  String get goodsDimensions => 'Dimensions';

  @override
  String get goodsDangerous => 'Dangerous goods';

  @override
  String get goodsUnNumber => 'UN number';

  @override
  String get waybillSignatures => 'Signatures';

  @override
  String get waybillNoSignatures => 'No signatures yet.';

  @override
  String get waybillProof => 'Proof of delivery';

  @override
  String get waybillFailureReason => 'Failure reason';

  @override
  String get waybillNotes => 'Notes';

  @override
  String get waybillChangeStatus => 'Change status';

  @override
  String get waybillAddSignature => 'Add signature';

  @override
  String get waybillUploadProof => 'Add proof photo';

  @override
  String get waybillViewHistory => 'Status history';

  @override
  String get parcelChangeStatus => 'Change parcel status';

  @override
  String get statusNote => 'Note (optional)';

  @override
  String get statusFailureReason => 'Failure reason';

  @override
  String get statusFailureReasonRequired => 'A failure reason is required.';

  @override
  String get statusUpdated => 'Status updated.';

  @override
  String get reportFailedDelivery => 'Failed delivery';

  @override
  String get reportTitle => 'Report an issue';

  @override
  String get reportWaybillIntro =>
      'Mark this delivery as failed and describe the issue.';

  @override
  String get reportQuickReasons => 'Quick reasons';

  @override
  String get reportReasonRecipientAbsent => 'Recipient absent';

  @override
  String get reportReasonWrongAddress => 'Wrong address';

  @override
  String get reportReasonRefused => 'Parcel refused';

  @override
  String get reportReasonDamaged => 'Parcel damaged';

  @override
  String get reportReasonNoAccess => 'Access impossible';

  @override
  String get reportReasonOther => 'Other';

  @override
  String get reportReasonLabel => 'Reason';

  @override
  String get reportNoteLabel => 'Additional details (optional)';

  @override
  String get reportLocationCapturing => 'Getting your location...';

  @override
  String get reportLocationCaptured => 'Location attached';

  @override
  String get reportLocationUnavailable => 'Location unavailable';

  @override
  String get reportLocationRetry => 'Retry';

  @override
  String get reportAddPhoto => 'Add a photo';

  @override
  String get reportChangePhoto => 'Change photo';

  @override
  String get reportRemovePhoto => 'Remove photo';

  @override
  String get reportSubmit => 'Report failure';

  @override
  String get reportSuccess => 'Issue reported.';

  @override
  String get reportParcelTitle => 'Report a parcel issue';

  @override
  String get reportParcelIntro =>
      'Mark this parcel as failed and describe the issue.';

  @override
  String get reportParcelSubmit => 'Mark as failed';

  @override
  String get reportParcelAction => 'Report an issue';

  @override
  String get signatureTitle => 'Add signature';

  @override
  String get signatureRole => 'Role';

  @override
  String get signatureSignerName => 'Signer name';

  @override
  String get signaturePlace => 'Place (optional)';

  @override
  String get signatureMethod => 'Method';

  @override
  String get signatureSaved => 'Signature saved.';

  @override
  String get signatureClear => 'Clear';

  @override
  String get signatureFullscreen => 'Full screen';

  @override
  String get signatureDone => 'Done';

  @override
  String get roleShipper => 'Shipper';

  @override
  String get roleConsignee => 'Consignee';

  @override
  String get methodDrawn => 'Drawn';

  @override
  String get methodTyped => 'Typed';

  @override
  String get methodClickwrap => 'Clickwrap';

  @override
  String get proofTakePhoto => 'Take photo';

  @override
  String get proofFromGallery => 'Choose from gallery';

  @override
  String get proofUploaded => 'Proof uploaded.';

  @override
  String get deliveryLoadingTitle => 'Loading';

  @override
  String get deliveryDeliveryTitle => 'Delivery';

  @override
  String get deliveryStepParcels => 'Parcels';

  @override
  String get deliveryStepPhoto => 'Photos';

  @override
  String get deliveryStepSignature => 'Signature';

  @override
  String get deliveryStepReview => 'Review';

  @override
  String get deliveryBack => 'Back';

  @override
  String get deliveryNext => 'Next';

  @override
  String get deliveryValidate => 'Validate';

  @override
  String get deliveryProcessDone => 'Process completed.';

  @override
  String get deliveryParcelsLoading => 'Mark each parcel as loaded or not';

  @override
  String get deliveryParcelsDelivery => 'Mark each parcel as delivered or not';

  @override
  String deliveryParcelsProgress(int done, int total) {
    return '$done of $total confirmed';
  }

  @override
  String get deliveryPhotoInstruction => 'Add a photo (optional)';

  @override
  String get deliveryAddPhoto => 'Add a photo';

  @override
  String get deliveryRetakePhoto => 'Change photo';

  @override
  String get deliveryRemovePhoto => 'Remove photo';

  @override
  String get deliverySignatureLoading => 'Ask the shipper to sign';

  @override
  String get deliverySignatureDelivery => 'Ask the recipient to sign';

  @override
  String get deliverySignedAt => 'Date and time';

  @override
  String get deliveryReviewInstruction => 'Check and validate';

  @override
  String deliveryReviewParcels(int ok, int failed) {
    return '$ok OK, $failed failed';
  }

  @override
  String get deliveryReviewPhotoYes => 'Added';

  @override
  String get deliveryReviewPhotoNo => 'None';

  @override
  String get deliveryReviewNewStatus => 'New status';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountCompany => 'Company';

  @override
  String get accountChangePassword => 'Change password';

  @override
  String get accountSessions => 'Devices';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get preferencesTitle => 'Preferences';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSubtitle => 'Choose the app display language';

  @override
  String get languageSystem => 'System default';

  @override
  String get languageSystemHint => 'Follow your device settings';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishNative => 'English';

  @override
  String get languageFrench => 'French';

  @override
  String get languageFrenchNative => 'Français';

  @override
  String get settingsNavApp => 'Navigation app';

  @override
  String get navAppGoogleMaps => 'Google Maps';

  @override
  String get navAppWaze => 'Waze';

  @override
  String get navAppAppleMaps => 'Apple Maps';

  @override
  String get passwordCurrent => 'Current password';

  @override
  String get passwordNew => 'New password';

  @override
  String get passwordConfirm => 'Confirm new password';

  @override
  String get passwordChanged => 'Password changed.';

  @override
  String get passwordMismatch => 'Passwords do not match.';

  @override
  String get passwordTooShort => 'Password must be 8 to 100 characters.';

  @override
  String get passwordSubmit => 'Update password';

  @override
  String get sessionsTitle => 'Devices';

  @override
  String get sessionsEmpty => 'No active sessions.';

  @override
  String get sessionCurrent => 'This device';

  @override
  String get sessionRevoke => 'Revoke';

  @override
  String get sessionsRevokeOthers => 'Log out other devices';

  @override
  String get sessionLastUsed => 'Last used';

  @override
  String get sessionRevoked => 'Device logged out.';

  @override
  String get sessionsOthersRevoked => 'Other devices logged out.';

  @override
  String get historyTitle => 'Status history';

  @override
  String get historyEmpty => 'No history yet.';

  @override
  String get statusPlanned => 'Planned';

  @override
  String get statusAssigned => 'Assigned';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusDraft => 'Draft';

  @override
  String get statusIssued => 'Issued';

  @override
  String get statusCollected => 'Collected';

  @override
  String get statusAtDock => 'At dock';

  @override
  String get statusInTransit => 'In transit';

  @override
  String get statusDelivered => 'Delivered';

  @override
  String get statusFailed => 'Failed';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusLoaded => 'Loaded';
}
