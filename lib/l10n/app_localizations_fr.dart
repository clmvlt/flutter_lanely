// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Lanely';

  @override
  String get loginTitle => 'Connexion';

  @override
  String get loginSubtitle => 'Accédez à vos tournées';

  @override
  String get companyCodeLabel => 'Code société';

  @override
  String get companyCodeHint => 'Votre code société';

  @override
  String get scanCompanyCodeTooltip => 'Scanner le code société';

  @override
  String get scanCompanyCodeTitle => 'Scanner le code société';

  @override
  String get scanCompanyCodeInstruction =>
      'Dirigez la caméra vers le QR code de la société';

  @override
  String get scanTorchTooltip => 'Activer le flash';

  @override
  String get usernameLabel => 'Nom d\'utilisateur';

  @override
  String get usernameHint => 'Votre nom d\'utilisateur';

  @override
  String get identifierLabel => 'Nom d\'utilisateur ou email';

  @override
  String get identifierHint => 'Votre nom d\'utilisateur ou email';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get passwordHint => 'Votre mot de passe';

  @override
  String get showPassword => 'Afficher le mot de passe';

  @override
  String get hidePassword => 'Masquer le mot de passe';

  @override
  String get signInButton => 'Se connecter';

  @override
  String get fieldRequired => 'Ce champ est requis.';

  @override
  String get errorNetwork => 'Erreur réseau, vérifiez votre connexion.';

  @override
  String get loginFailed => 'Échec de la connexion, veuillez réessayer.';

  @override
  String get orDivider => 'ou';

  @override
  String get signInWithGoogle => 'Se connecter avec Google';

  @override
  String get googleSignInFailed =>
      'Échec de la connexion Google, veuillez réessayer.';

  @override
  String get environmentPickerTitle => 'Environnement';

  @override
  String get environmentPickerSubtitle => 'Choisir l\'environnement de l\'API';

  @override
  String environmentSwitched(String env) {
    return 'Environnement basculé sur $env';
  }

  @override
  String get homeTitle => 'Accueil';

  @override
  String homeWelcome(String name) {
    return 'Connecté en tant que $name';
  }

  @override
  String get logout => 'Se déconnecter';

  @override
  String get commonError => 'Une erreur est survenue.';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonApply => 'Appliquer';

  @override
  String get navHome => 'Accueil';

  @override
  String get navTours => 'Tournées';

  @override
  String get navWaybills => 'Bordereaux';

  @override
  String get navAccount => 'Compte';

  @override
  String get deliveriesTitle => 'Livraisons';

  @override
  String get greetingMorning => 'Bonjour';

  @override
  String get greetingAfternoon => 'Bon après-midi';

  @override
  String get greetingEvening => 'Bonsoir';

  @override
  String get homeActiveTour => 'Tournée en cours';

  @override
  String get homeNoActiveTour => 'Aucune tournée en cours';

  @override
  String get homeNoActiveTourSubtitle => 'Touchez pour voir vos livraisons';

  @override
  String get homeQuickAccess => 'Accès rapide';

  @override
  String get homeMyTours => 'Mes tournées';

  @override
  String get showCompleted => 'Voir les terminées';

  @override
  String get tourBadge => 'Tournée';

  @override
  String get toursTitle => 'Mes tournées';

  @override
  String get toursEmpty => 'Aucune tournée assignée.';

  @override
  String get tourStops => 'Arrêts';

  @override
  String get tourNoStops => 'Aucun arrêt dans cette tournée.';

  @override
  String get tourDepot => 'Dépôt';

  @override
  String get tourVehicle => 'Véhicule';

  @override
  String get tourPlannedDate => 'Date prévue';

  @override
  String get tourDistance => 'Distance';

  @override
  String get tourDuration => 'Durée';

  @override
  String get tourChangeStatus => 'Changer le statut';

  @override
  String get tourViewHistory => 'Historique des statuts';

  @override
  String get waybillsTitle => 'Mes bordereaux';

  @override
  String get waybillsEmpty => 'Aucun bordereau assigné.';

  @override
  String get ordersEmpty => 'Aucun ordre de transport';

  @override
  String get ordersToPickup => 'À enlever';

  @override
  String get ordersToDeliver => 'À livrer';

  @override
  String get ordersDone => 'Livrés';

  @override
  String get orderPickupTitle => 'Enlèvement';

  @override
  String get orderDeliveryTitle => 'Livraison';

  @override
  String get orderDetailsSection => 'Détails';

  @override
  String get orderScope => 'Périmètre';

  @override
  String get scopeNational => 'National';

  @override
  String get scopeInternational => 'International';

  @override
  String get callTooltip => 'Appeler';

  @override
  String get navigateTooltip => 'Itinéraire';

  @override
  String get orderStartPickup => 'Commencer l\'enlèvement';

  @override
  String get orderStartDelivery => 'Commencer la livraison';

  @override
  String get waybillsFilterStatus => 'Statut';

  @override
  String get waybillsFilterAllStatuses => 'Tous';

  @override
  String get dateToday => 'Aujourd\'hui';

  @override
  String get waybillsPreviousDay => 'Jour précédent';

  @override
  String get waybillsNextDay => 'Jour suivant';

  @override
  String get dateFieldPickup => 'Enlèvement';

  @override
  String get dateFieldDelivery => 'Livraison';

  @override
  String get dateFieldDock => 'À quai';

  @override
  String get waybillPickup => 'Prise en charge';

  @override
  String get waybillDelivery => 'Livraison';

  @override
  String get waybillShipper => 'Expéditeur';

  @override
  String get waybillConsignee => 'Destinataire';

  @override
  String get waybillGoods => 'Marchandises';

  @override
  String get waybillNoGoods => 'Aucune ligne de marchandise.';

  @override
  String goodsItemTitle(int position) {
    return 'Article $position';
  }

  @override
  String get goodsPackaging => 'Conditionnement';

  @override
  String get goodsPackages => 'Colis';

  @override
  String get goodsMarks => 'Marques et numéros';

  @override
  String get goodsWeight => 'Poids';

  @override
  String get goodsVolume => 'Volume';

  @override
  String get goodsDimensions => 'Dimensions';

  @override
  String get goodsDangerous => 'Marchandises dangereuses';

  @override
  String get goodsUnNumber => 'Numéro ONU';

  @override
  String get waybillSignatures => 'Signatures';

  @override
  String get waybillNoSignatures => 'Aucune signature.';

  @override
  String get waybillProof => 'Preuve de livraison';

  @override
  String get waybillFailureReason => 'Motif d\'échec';

  @override
  String get waybillNotes => 'Notes';

  @override
  String get waybillChangeStatus => 'Changer le statut';

  @override
  String get waybillAddSignature => 'Ajouter une signature';

  @override
  String get waybillUploadProof => 'Ajouter une photo de preuve';

  @override
  String get waybillViewHistory => 'Historique des statuts';

  @override
  String get parcelChangeStatus => 'Changer le statut du colis';

  @override
  String get statusNote => 'Note (facultatif)';

  @override
  String get statusFailureReason => 'Motif d\'échec';

  @override
  String get statusFailureReasonRequired => 'Un motif d\'échec est requis.';

  @override
  String get statusUpdated => 'Statut mis à jour.';

  @override
  String get reportFailedDelivery => 'Livraison échouée';

  @override
  String get reportTitle => 'Signaler une anomalie';

  @override
  String get reportWaybillIntro =>
      'Marquez cette livraison comme échouée et décrivez l\'anomalie.';

  @override
  String get reportQuickReasons => 'Motifs rapides';

  @override
  String get reportReasonRecipientAbsent => 'Destinataire absent';

  @override
  String get reportReasonWrongAddress => 'Adresse erronée';

  @override
  String get reportReasonRefused => 'Colis refusé';

  @override
  String get reportReasonDamaged => 'Colis endommagé';

  @override
  String get reportReasonNoAccess => 'Accès impossible';

  @override
  String get reportReasonOther => 'Autre';

  @override
  String get reportReasonLabel => 'Motif';

  @override
  String get reportNoteLabel => 'Détails additionnels (facultatif)';

  @override
  String get reportLocationCapturing => 'Récupération de votre position...';

  @override
  String get reportLocationCaptured => 'Position jointe';

  @override
  String get reportLocationUnavailable => 'Position indisponible';

  @override
  String get reportLocationRetry => 'Réessayer';

  @override
  String get reportAddPhoto => 'Ajouter une photo';

  @override
  String get reportChangePhoto => 'Changer la photo';

  @override
  String get reportRemovePhoto => 'Retirer la photo';

  @override
  String get reportSubmit => 'Signaler l\'échec';

  @override
  String get reportSuccess => 'Anomalie signalée.';

  @override
  String get reportParcelTitle => 'Signaler un colis';

  @override
  String get reportParcelIntro =>
      'Marquez ce colis comme échoué et décrivez l\'anomalie.';

  @override
  String get reportParcelSubmit => 'Marquer en échec';

  @override
  String get reportParcelAction => 'Signaler une anomalie';

  @override
  String get signatureTitle => 'Ajouter une signature';

  @override
  String get signatureRole => 'Rôle';

  @override
  String get signatureSignerName => 'Nom du signataire';

  @override
  String get signaturePlace => 'Lieu (facultatif)';

  @override
  String get signatureMethod => 'Méthode';

  @override
  String get signatureSaved => 'Signature enregistrée.';

  @override
  String get signatureClear => 'Effacer';

  @override
  String get signatureFullscreen => 'Plein écran';

  @override
  String get signatureDone => 'Terminé';

  @override
  String get roleShipper => 'Expéditeur';

  @override
  String get roleConsignee => 'Destinataire';

  @override
  String get methodDrawn => 'Dessinée';

  @override
  String get methodTyped => 'Saisie';

  @override
  String get methodClickwrap => 'Clickwrap';

  @override
  String get proofTakePhoto => 'Prendre une photo';

  @override
  String get proofFromGallery => 'Depuis la galerie';

  @override
  String get proofUploaded => 'Preuve envoyée.';

  @override
  String get deliveryLoadingTitle => 'Chargement';

  @override
  String get deliveryDeliveryTitle => 'Livraison';

  @override
  String get deliveryStepParcels => 'Colis';

  @override
  String get deliveryStepPhoto => 'Photos';

  @override
  String get deliveryStepSignature => 'Signature';

  @override
  String get deliveryStepReview => 'Récapitulatif';

  @override
  String get deliveryBack => 'Retour';

  @override
  String get deliveryNext => 'Suivant';

  @override
  String get deliveryValidate => 'Valider';

  @override
  String get deliveryProcessDone => 'Process terminé.';

  @override
  String get deliveryParcelsLoading =>
      'Indiquez pour chaque colis s\'il est chargé ou non';

  @override
  String get deliveryParcelsDelivery =>
      'Indiquez pour chaque colis s\'il est livré ou non';

  @override
  String deliveryParcelsProgress(int done, int total) {
    return '$done sur $total confirmés';
  }

  @override
  String get deliveryPhotoInstruction => 'Ajoutez une photo (facultatif)';

  @override
  String get deliveryAddPhoto => 'Ajouter une photo';

  @override
  String get deliveryRetakePhoto => 'Changer la photo';

  @override
  String get deliveryRemovePhoto => 'Retirer la photo';

  @override
  String get deliverySignatureLoading => 'Demandez à l\'expéditeur de signer';

  @override
  String get deliverySignatureDelivery => 'Demandez au destinataire de signer';

  @override
  String get deliverySignedAt => 'Date et heure';

  @override
  String get deliveryReviewInstruction => 'Vérifiez et validez';

  @override
  String deliveryReviewParcels(int ok, int failed) {
    return '$ok OK, $failed en échec';
  }

  @override
  String get deliveryReviewPhotoYes => 'Ajoutée';

  @override
  String get deliveryReviewPhotoNo => 'Aucune';

  @override
  String get deliveryReviewNewStatus => 'Nouveau statut';

  @override
  String get accountTitle => 'Compte';

  @override
  String get accountCompany => 'Société';

  @override
  String get accountChangePassword => 'Changer le mot de passe';

  @override
  String get accountSessions => 'Appareils';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get preferencesTitle => 'Préférences';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageSubtitle =>
      'Choisir la langue d\'affichage de l\'application';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get languageSystemHint => 'Suivre les réglages de l\'appareil';

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get languageEnglishNative => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageFrenchNative => 'Français';

  @override
  String get settingsNavApp => 'Application de navigation';

  @override
  String get navAppGoogleMaps => 'Google Maps';

  @override
  String get navAppWaze => 'Waze';

  @override
  String get navAppAppleMaps => 'Plans';

  @override
  String get passwordCurrent => 'Mot de passe actuel';

  @override
  String get passwordNew => 'Nouveau mot de passe';

  @override
  String get passwordConfirm => 'Confirmer le nouveau mot de passe';

  @override
  String get passwordChanged => 'Mot de passe modifié.';

  @override
  String get passwordMismatch => 'Les mots de passe ne correspondent pas.';

  @override
  String get passwordTooShort =>
      'Le mot de passe doit faire 8 à 100 caractères.';

  @override
  String get passwordSubmit => 'Mettre à jour le mot de passe';

  @override
  String get sessionsTitle => 'Appareils';

  @override
  String get sessionsEmpty => 'Aucune session active.';

  @override
  String get sessionCurrent => 'Cet appareil';

  @override
  String get sessionRevoke => 'Déconnecter';

  @override
  String get sessionsRevokeOthers => 'Déconnecter les autres appareils';

  @override
  String get sessionLastUsed => 'Dernière activité';

  @override
  String get sessionRevoked => 'Appareil déconnecté.';

  @override
  String get sessionsOthersRevoked => 'Autres appareils déconnectés.';

  @override
  String get historyTitle => 'Historique des statuts';

  @override
  String get historyEmpty => 'Aucun historique.';

  @override
  String get statusPlanned => 'Planifiée';

  @override
  String get statusAssigned => 'Assignée';

  @override
  String get statusInProgress => 'En cours';

  @override
  String get statusCompleted => 'Terminée';

  @override
  String get statusCancelled => 'Annulée';

  @override
  String get statusDraft => 'Brouillon';

  @override
  String get statusIssued => 'Émis';

  @override
  String get statusCollected => 'Pris en charge';

  @override
  String get statusAtDock => 'À quai';

  @override
  String get statusInTransit => 'En transit';

  @override
  String get statusDelivered => 'Livré';

  @override
  String get statusFailed => 'Échec';

  @override
  String get statusPending => 'En attente';

  @override
  String get statusLoaded => 'Chargé';
}
