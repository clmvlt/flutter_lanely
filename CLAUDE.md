# CLAUDE.md - Application mobile Lanely (livreurs)

Ce fichier est la reference permanente du projet. Toute personne (humaine ou IA) qui
intervient sur ce depot doit le lire avant de coder, et le respecter sans exception.

> Regle de redaction de ce document et de tout le projet : ponctuation standard
> uniquement (virgule, deux-points, point, parentheses, simple trait d'union). Jamais
> de tiret cadratin ni demi-cadratin, jamais de ponctuation decorative. Vaut pour les
> textes EN et FR, le code, les commits et la doc.

## Sommaire

1. Presentation
2. Regles absolues (recapitulatif)
3. Stack et commandes
4. Environnements et flavors
5. Architecture (Clean Architecture + feature-first)
6. Conventions de code
7. i18n
8. Dates et heures
9. Auth et securite
10. Capacites terrain
11. Decisions techniques ouvertes

---

## 1. Presentation

Lanely est un TMS (Transport Management System) vendu en SaaS. Trois clients consomment
le meme ecosysteme :

- un **front web** React / Vite pour les `User` (managers, dispatch, gestion societe) ;
- un **backend Spring Boot** partage (API REST stateless, JWT) ;
- **cette application mobile Flutter**, troisieme client, destinee aux **livreurs terrain**.

---

## 2. Regles absolues (recapitulatif)

Ces regles sont non negociables. Chacune est detaillee dans sa section ; ce recapitulatif
sert de repere rapide.

- **Ne jamais commenter le code** sauf demande explicite (section 6).
- **i18n** : aucun texte visible en dur, `en` + `fr` toujours synchronises (section 7).
- **Dates et heures** : tout en UTC ISO-8601 avec `Z`, conversion locale seulement a
  l'affichage (section 8).
- **Stockage des jetons** : uniquement dans `flutter_secure_storage`, jamais ailleurs
  (section 9).
- **Mode hors-ligne** : file d'actions persistee, rejouee a la reconnexion (section 10).

---

## 3. Stack et commandes

### Versions

- **Flutter** stable (actuellement 3.35.x), **Dart** SDK `^3.9.0`, null-safety active.
- Nom de package Dart : `lanely`.
- Plateformes cibles prioritaires : **Android** et **iOS**. Les dossiers desktop / web
  generes par le scaffold ne sont pas maintenus.

### Commandes de base

```bash
flutter pub get                 # installer les dependances
dart run build_runner build --delete-conflicting-outputs   # generer Riverpod / Freezed / JSON / Drift
dart run build_runner watch --delete-conflicting-outputs   # generation continue pendant le dev
flutter gen-l10n                # generer les classes d'i18n a partir des ARB
flutter analyze                 # analyse statique (doit etre vert avant tout commit)
dart format .                   # formatage (obligatoire)
flutter test                    # tests unitaires et widgets
```

### Commandes par environnement

Voir la section 4 pour le detail des flavors et de la config injectee.

```bash
flutter run   --flavor dev  --dart-define-from-file=config/dev.json
flutter run   --flavor beta --dart-define-from-file=config/beta.json
flutter build apk    --flavor prod --dart-define-from-file=config/prod.json
flutter build ipa    --flavor prod --dart-define-from-file=config/prod.json
```

---

## 4. Environnements et flavors

Quatre environnements : **dev, beta, demo, prod**, chacun avec sa propre URL d'API.

- Mappes sur des **flavors** Flutter : Android `productFlavors`, iOS schemes.
- Config injectee au build via `--dart-define-from-file=config/<env>.json`.
- Cles attendues par fichier de config : `ENV_NAME`, `API_BASE_URL`, `ORS_BASE_URL`,
  `MAPBOX_PUBLIC_TOKEN`.
- `core/config/app_config.dart` lit ces valeurs via `String.fromEnvironment`.
  `core/config/flavor.dart` expose `enum Flavor { dev, beta, demo, prod }`.
- Les valeurs sensibles ne sont pas commitees : versionner des `config/*.example.json` et
  garder les vrais fichiers hors du depot (`.gitignore`).

---

## 5. Architecture (Clean Architecture + feature-first)

L'organisation est **par domaine metier** (feature-first), pas par couche technique globale.
Chaque feature contient ses trois couches `data` / `domain` / `presentation`. On ne cree
jamais un dossier `models/` ou `services/` global qui melange les domaines.

Sens des dependances : `presentation` -> `domain` <- `data`. Le `domain` ne depend de rien
d'externe (ni Flutter, ni Dio, ni JSON).

### Ou va quoi (regle de placement)

- **dto** : representation fidele du JSON API. Suffixe `Dto`. Genere avec
  `json_serializable`. Ne contient jamais de logique metier.
- **datasource** : appelle le client Dio central, renvoie des DTO. Ne connait pas l'UI.
- **repository** (impl dans `data/`, contrat dans `domain/`) : transforme les DTO en
  entites du domaine, gere le cache, choisit source distante ou locale.
- **usecase** : une action metier unitaire, sans dependance Flutter. Appelle un repository.
- **provider** (Riverpod) : expose l'etat aux ecrans, orchestre les use cases.
- **screen / widget** : UI uniquement. Aucun appel reseau direct, aucune logique metier.

### Arborescence cible

```
lib/
  main.dart                     # bootstrap minimal : runApp(ProviderScope(child: LanelyApp()))
  app/
    app.dart                    # MaterialApp.router, theme, localizationsDelegates
    bootstrap.dart              # init (Firebase, secure storage, providers globaux)
  core/                         # transverse, sans logique metier de feature
    config/
      app_config.dart           # lecture des --dart-define (env, base URLs, token Mapbox)
      flavor.dart               # enum Flavor { dev, beta, demo, prod }
    network/
      dio_client.dart           # client Dio central unique (l'equivalent du http.ts web)
      auth_interceptor.dart     # Bearer auto + Accept-Language auto
      refresh_interceptor.dart  # refresh 401 single-flight + rejeu de la requete
      api_error.dart            # ApiError typee (status, message localise, fieldErrors)
      error_mapper.dart         # mapping ErrorResponse backend -> exceptions Dart typees
      page_response.dart        # PageResponse<T> generique (format Spring Page<T>)
    storage/
      secure_storage.dart       # wrapper flutter_secure_storage (tokens)
      app_database.dart         # Drift : cache offline + file d'actions
    i18n/                       # genere par flutter gen-l10n (ne pas editer a la main)
    theme/
      app_colors.dart           # tokens de couleur (source de verite unique)
      app_theme.dart            # ThemeData clair / sombre
      app_spacing.dart          # espacements, rayons, tailles
    widgets/                    # composants UI reutilisables, sans metier
    utils/
      result.dart               # type Result / Either pour les retours de use cases
      datetime_x.dart           # helpers UTC / affichage local
  features/
    auth/
      data/
        dtos/                   # *_dto.dart (Freezed + json_serializable)
        datasources/            # appels Dio, ne renvoient que des DTO
        repositories/           # implementation des contrats du domain
      domain/
        entities/               # modeles metier purs (immutables, sans JSON)
        repositories/           # interfaces abstraites
        usecases/               # un cas d'usage = une action (LoginProfile, RefreshSession)
      presentation/
        providers/              # Riverpod : controllers / notifiers / etat d'ecran
        screens/                # ecrans (un widget par route)
        widgets/                # widgets specifiques a la feature
    profile/                    # compte courant (GET /me, changement de mot de passe)
    tours/                      # tournees du livreur
    waybills/                   # bordereaux : coeur du metier livreur
    delivery/                   # capture POD : signature, photo, statut d'arret
    routing/                    # ORS : itineraire, optimisation d'ordre, geocodage
    map/                        # encapsulation carto (Mapbox), jamais de SDK dans un ecran
    notifications/              # FCM, notifications locales
    sync/                       # file d'actions hors-ligne + resynchronisation
config/
  dev.json  beta.json  demo.json  prod.json   # injectes via --dart-define-from-file
l10n.yaml                       # config de gen-l10n
lib/l10n/
  app_en.arb                    # source par defaut
  app_fr.arb
```

---

## 6. Conventions de code

### REGLE ABSOLUE : ne jamais commenter le code

Aucun commentaire dans le code, sauf demande explicite de l'auteur du projet. Le code doit
etre lisible par lui-meme (noms explicites, fonctions courtes). Cette regle vaut pour Dart,
les configs et les scripts.

### Riverpod et injection

- State management et data-fetching serveur : **Riverpod** (avec `riverpod_generator`,
  syntaxe `@riverpod`). C'est l'equivalent Flutter de TanStack Query cote web (cache,
  invalidation, pas de fetch imperatif a la main).
- Pas de fetch manuel dans `initState` / `FutureBuilder` ad hoc pour les donnees serveur :
  passer par un provider.
- Injection de dependances **via Riverpod** (providers qui exposent Dio, repositories, use
  cases). Pas de `get_it` sauf decision contraire documentee.

### Immutabilite

- Tous les states, entites et DTO sont **immutables** (`freezed`). Les `Notifier` exposent
  un etat immutable et produisent un nouvel etat a chaque transition (jamais de mutation en
  place).

### Nommage

- Code, noms de champs JSON, enums, logs, identifiants techniques : **toujours en anglais**
  (voir section 7, i18n).
- Fichiers : `snake_case.dart`. Types : `PascalCase`. Membres : `lowerCamelCase`.
- Suffixes : `*Dto`, `*Repository`, `*UseCase`, `*Notifier` / `*Controller`, `*Screen`, `*Page`.

### Lints

- `flutter analyze` doit etre vert. `analysis_options.yaml` fait foi. Le formatage
  `dart format` est obligatoire avant tout commit.

---

## 7. i18n

**REGLE ABSOLUE. Couvre aussi les messages d'API.**

- **Anglais par defaut (`en`)**, plus **francais (`fr`)**. Aucune autre langue sans decision.
- **Aucun texte visible en dur.** Toute chaine affichee a l'utilisateur passe par une cle de
  traduction (`flutter_localizations` + ARB, classes generees par `flutter gen-l10n`).
- Toute chaine ajoutee doit l'etre **dans les deux locales en meme temps**. `app_en.arb` et
  `app_fr.arb` ont **toujours le meme jeu de cles**. Une cle presente d'un seul cote est un bug.
- Le client HTTP central envoie automatiquement l'en-tete **`Accept-Language: en|fr`** sur
  **chaque** requete, selon la langue active de l'app. Le backend renvoie alors ses messages
  (validation, erreurs metier) deja traduits : on **affiche le `message` renvoye par l'API**,
  on ne le re-traduit pas cote client.
- Identifiants techniques (cles de map, enums, noms de champs, logs) restent **en anglais**.

---

## 8. Dates et heures

**REGLE ABSOLUE.**

- L'API echange **toute date-heure en UTC ISO-8601 avec `Z`** (ex. `2026-06-10T09:15:30Z`),
  cote backend c'est un `Instant`.
- Cote Dart : parser en `DateTime` **UTC** (`DateTime.parse(value).toUtc()`). Conserver et
  manipuler en UTC. Convertir en heure locale **uniquement pour l'affichage**
  (`toLocal()` au dernier moment, dans la couche presentation).
- Les dates civiles seules arrivent au format `2026-06-24` (`LocalDate` backend). Les traiter
  comme des dates sans fuseau, sans conversion d'heure.
- Ne **jamais** envoyer d'epoch millis ni d'heure locale ambigue a l'API. Toujours serialiser
  en ISO-8601 UTC avec `Z`.
- Centraliser ces conversions dans `core/utils/datetime_x.dart`.

---

## 9. Auth et securite

### Modele a deux jetons

- **access token** : JWT court (~15 min). Utilise dans `Authorization: Bearer <accessToken>`.
- **refresh token** : jeton long (~30 j), **tourne (rotation) a chaque usage**. Chaque refresh
  renvoie un **nouveau** refresh token qu'il faut re-stocker immediatement.

### REGLE ABSOLUE : stockage des jetons

- Les jetons sont stockes **uniquement** dans **`flutter_secure_storage`** (Keychain iOS /
  Keystore Android). **Jamais** dans `shared_preferences`, jamais en clair, jamais dans un
  fichier ou la base Drift.
- Decision tranchee : persister **refresh token ET access token** dans le secure storage pour
  survivre a un cold start, l'access token restant la reference en memoire pendant le runtime.
  Le secure storage materiel (Keychain / Keystore) rend la persistance de l'access acceptable
  sur mobile.

### Intercepteur de refresh (single-flight)

- Sur **401**, l'intercepteur tente `POST /auth/refresh` body `{ "refreshToken" }` **une seule
  fois**. **Single-flight** : une seule requete de refresh a la fois, les autres requetes 401
  concurrentes attendent son resultat puis sont rejouees.
- Succes : stocker le nouveau bloc `tokens` (rotation) et **rejouer** la requete initiale.
- Echec : **purge des jetons** + emission d'un signal global "deconnecte" (un stream / notifier
  Riverpod, equivalent de l'evenement `lanely:unauthorized` du web) qui renvoie a l'ecran de
  login.
- Les endpoints **publics** (login, refresh) ne portent pas de Bearer et ne declenchent pas le
  cycle de refresh.

### Permissions (gating)

- Le backend sert un **catalogue de permissions dynamique**. **Ne jamais coder les permissions
  en dur** : type `Permission = String`, constantes uniquement pour les valeurs connues.
- `OWNER` implique toutes les permissions. Le gating UI passe par un helper
  `hasPermission(membership, permission)`. La permission pertinente cote transport est du type
  `MANAGE_TRANSPORTS` (a confirmer avec le backend, voir section 11).
- Multi-entreprise : un compte peut appartenir a plusieurs societes (notion d'entreprise active
  persistee localement). Pour le livreur, le `companyCode` du login fixe deja la societe ; le
  multi-entreprise cote mobile est **a confirmer** (voir section 11).

### Pas de WebSocket

Pas de push temps reel cote API. Pendant une tournee active, prevoir un **polling raisonne**
des tournees / waybills (intervalle adapte, suspendu en arriere-plan) et / ou un rafraichissement
declenche par une notification FCM. Eviter le polling agressif (batterie et data terrain).

---

## 10. Capacites terrain

A prevoir des l'architecture (feature dediee meme si l'implementation arrive plus tard).

### Carte et navigation

- Position du livreur, carte des points de collecte / livraison.
- Orientation par defaut : **Mapbox** (coherence avec le web qui impose Mapbox partout, jeton
  public centralise, meme valeur sur tous les environnements). Le choix exact du package Flutter
  reste **ouvert** (voir section 11) : recommandation `mapbox_maps_flutter`, plus eventuellement
  un SDK de navigation turn-by-turn pour le guidage livreur.
- **Centraliser le jeton et toute la logique carto dans la feature `map/`.** Jamais d'appel
  direct au SDK depuis un ecran.
- Le jeton public Mapbox est injecte via `--dart-define` (`MAPBOX_PUBLIC_TOKEN`), meme valeur
  sur tous les environnements (le jeton reel sera fourni au moment voulu). Ne pas le coder en dur.
- Lancement de la **navigation externe** (itineraire) via `url_launcher` (deep link vers
  l'app de navigation du telephone) en complement de la carte interne.
- Gestion fine des permissions de localisation et de l'economie de batterie (precision et
  frequence adaptees au contexte).

### Photo, signature, preuve de livraison (POD)

- Capture **photo** de preuve (camera ou galerie), upload via l'endpoint `proof` (multipart).
- **Signature** du destinataire (pad de signature) exportee en PNG base64 (`data:image/png;base64,...`)
  pour l'endpoint `signatures`.
- **Scan QR / code-barres**, notamment pour scanner le `companyCode` de la societe a la
  connexion, et potentiellement des colis.

### Notifications push (FCM)

- Firebase Cloud Messaging : nouvelles courses, changements de statut. Affichage via
  notifications locales en premier plan. Un push peut declencher un rafraichissement des donnees.

### REGLE ABSOLUE : mode hors-ligne et file d'actions

Le reseau terrain est instable. L'app reste utilisable hors-ligne pour les actions cles :

- **Cache local** (Drift) des tournees et waybills de la journee pour consultation hors-ligne.
- **File d'actions** persistee : tout changement de statut, signature ou upload de photo realise
  hors-ligne est mis en file et **rejoue automatiquement a la reconnexion** (feature `sync/`).
- La file garantit l'**ordre** et l'**idempotence** des actions, gere les conflits `409`, et
  affiche un etat clair (en attente de synchro, synchronise, en erreur).
- Retour visuel d'etat systematique : chargement, hors-ligne, en attente de synchro, erreur.

---

## 11. Decisions techniques ouvertes (a valider avant de coder)

| Sujet | Recommandation par defaut | A trancher |
| --- | --- | --- |
| HTTP | **Dio** + intercepteurs maison (client central unique) ; `retrofit` optionnel pour generer les datasources | confirmer retrofit ou non |
| Carto | **Mapbox** (`mapbox_maps_flutter`), navigation turn-by-turn a part | confirmer le package exact et le besoin de guidage natif |
| Multi-entreprise cote mobile | suppose mono-societe via `companyCode` du login | confirmer avec le backend |
| Permission transport | `MANAGE_TRANSPORTS` | confirmer le nom exact avec le backend |

Decisions deja tranchees (repercutees dans les sections ci-dessus) : state management **Riverpod**,
modeles **Freezed** + `json_serializable`, navigation **go_router**, i18n **`flutter_localizations`
+ ARB + `gen-l10n`**, stockage securise **`flutter_secure_storage`** (refresh ET access),
cache offline et file d'actions **Drift**, scan **`mobile_scanner`**, push **FCM**
(`firebase_messaging` + `flutter_local_notifications`).

---

Ce document evolue avec le projet. Toute decision tranchee ci-dessus doit etre repercutee dans
la section concernee, et la ligne correspondante retiree du tableau des decisions ouvertes.
