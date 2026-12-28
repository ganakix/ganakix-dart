// GENERATED from the Ganakix OpenAPI file, openapi.public.v1.json
// (API 0.6.0, spec fe6c875212091c5b). Do not edit by hand: it is regenerated when the API changes.

/// Every route of the API, one method each. `GanakixClient` supplies `send`.
library;

typedef Json = Map<String, dynamic>;

abstract class GanakixOperations {
  Future<Json> send(String method, String path,
      {Map<String, String>? pathParams,
      Map<String, Object?>? query,
      Object? body,
      String? requestId});

  /// `POST /ascendant`, scope `charts:read`.
  Future<Json> ascendant(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/ascendant', body: body, requestId: requestId);

  /// `POST /ashtakavarga`, scope `strength:read`.
  Future<Json> ashtakavarga(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/ashtakavarga', body: body, requestId: requestId);

  /// `POST /ashtakavarga-prastara`, scope `strength:read`.
  Future<Json> ashtakavargaPrastara(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/ashtakavarga-prastara', body: body, requestId: requestId);

  /// The year that begins at the Lichun of `lichun_year`, its pillar and the twelve animals' rows; `animal` keeps that animal's row only. `POST /bazi/animal-year`, scope `bazi:read`.
  Future<Json> baziAnimalYear(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/bazi/animal-year', body: body, requestId: requestId);

  /// The pillars, stems and branches, the day master, element counts, relations and luck pillars, read on the birth's local clock in true solar time. `POST /bazi/chart`, scope `bazi:read`.
  Future<Json> baziChart(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/bazi/chart', body: body, requestId: requestId);

  /// The day's pillar, its hours with the noble helper's marked, and tomorrow's day pillar with the chart's pillars it clashes with. `POST /bazi/day`, scope `bazi:read`.
  Future<Json> baziDay(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/bazi/day', body: body, requestId: requestId);

  /// The lunar New Year that falls in the civil `year`, and each lunar month that holds a day of it: its lunar year's stem and branch, its number, whether it is a leap month, its first day (China Standard Time) and its length in days. `POST /bazi/lunar-calendar`, scope `bazi:read`.
  Future<Json> baziLunarCalendar(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/bazi/lunar-calendar', body: body, requestId: requestId);

  /// Each side's day master and the relations between the two charts' pillars. `POST /bazi/match`, scope `bazi:read`.
  Future<Json> baziMatch(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/bazi/match', body: body, requestId: requestId);

  /// The month pillars of the Chinese year that holds `at`, each with its relations to the chart. `POST /bazi/months`, scope `bazi:read`.
  Future<Json> baziMonths(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/bazi/months', body: body, requestId: requestId);

  /// The year, month, day and hour pillars of the moment `at` (default the moment of the request), with their relations to the chart. `POST /bazi/now`, scope `bazi:read`.
  Future<Json> baziNow(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/bazi/now', body: body, requestId: requestId);

  /// The 24 terms whose instant falls in the civil `year` on the clock of `timezone`, in time order. `POST /bazi/solar-terms`, scope `bazi:read`.
  Future<Json> baziSolarTerms(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/bazi/solar-terms', body: body, requestId: requestId);

  /// The Chinese year that holds `at` and its pillar's relations to the chart's pillars. `POST /bazi/year`, scope `bazi:read`.
  Future<Json> baziYear(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/bazi/year', body: body, requestId: requestId);

  /// Each house's strength in virupas and rupas, by its method; `notes` are codes. `POST /bhava-bala`, scope `strength:read`.
  Future<Json> bhavaBala(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/bhava-bala', body: body, requestId: requestId);

  /// The twelve bhavas by Sripati's midpoints, each with its sign and the grahas it holds. `POST /bhava-chalit`, scope `charts:read`.
  Future<Json> bhavaChalit(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/bhava-chalit', body: body, requestId: requestId);

  /// Each house's span, its sign and occupants, and the grahas that sit in another house by the Chalit. `POST /bhava-spans`, scope `charts:read`.
  Future<Json> bhavaSpans(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/bhava-spans', body: body, requestId: requestId);

  /// `POST /birth-chart`, scope `charts:read`.
  Future<Json> birthChart(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/birth-chart', body: body, requestId: requestId);

  /// The routes of this version with their methods and credit prices. `GET /catalog`, scope `meta:read`.
  Future<Json> catalog({String? requestId}) =>
      send('GET', '/catalog', requestId: requestId);

  /// For each sign, its Argala lines and whether a reverse Argala applies; and the Pachakadi roles, by their ids. `POST /chart-overlays`, scope `charts:read`.
  Future<Json> chartOverlays(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/chart-overlays', body: body, requestId: requestId);

  /// The eight kootas of two births, each with its score and the total out of 36, read from both Moons. `POST /compatibility`, scope `compatibility:read`.
  Future<Json> compatibility(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/compatibility', body: body, requestId: requestId);

  /// `POST /dasha`, scope `dasha:read`.
  Future<Json> dasha(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/dasha', body: body, requestId: requestId);

  /// The Mahadashas of the dasha named by `system`, from birth: lord or sign, years, start and end; `applies` is false where the system's own condition is not met. `POST /dasha-system`, scope `dasha:read`.
  Future<Json> dashaSystem(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/dasha-system', body: body, requestId: requestId);

  /// Each day from `from` for `days` days at the place, read for each birth. `POST /day-range`, scope `panchanga:read`.
  Future<Json> dayRange(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/day-range', body: body, requestId: requestId);

  /// Each period of `date` (today without one) at the place, with its start and end on the place's clock. `POST /day-timings`, scope `panchanga:read`.
  Future<Json> dayTimings(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/day-timings', body: body, requestId: requestId);

  /// The moments in `days` days from `from` when `graha` reaches `degree`, on the reader's clock. `POST /degree-search`, scope `transit:read`.
  Future<Json> degreeSearch(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/degree-search', body: body, requestId: requestId);

  /// `POST /divisional-chart`, scope `charts:read`.
  Future<Json> divisionalChart(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/divisional-chart', body: body, requestId: requestId);

  /// The next or previous eclipse, or every eclipse within a window, with its type, its greatest instant and its magnitudes. `POST /eclipses`, scope `panchanga:read`.
  Future<Json> eclipses(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/eclipses', body: body, requestId: requestId);

  /// Store one rating of a route, with optional text, for the key's account. `POST /feedback`, scope `meta:read`.
  Future<Json> feedback(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/feedback', body: body, requestId: requestId);

  /// The Lagna and the nine grahas in each of the finer vargas, by sign. `POST /fine-vargas`, scope `charts:read`.
  Future<Json> fineVargas(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/fine-vargas', body: body, requestId: requestId);

  /// The Ghatak table row for the natal Moon sign, and the favourable signs with their lords and days. `POST /ghatak-favorable`, scope `charts:read`.
  Future<Json> ghatakFavorable(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/ghatak-favorable', body: body, requestId: requestId);

  /// Each requested Lot's longitude and sign under the ruleset, reversed by sect where the ruleset says so. `POST /hellenistic/lots/calculate`, scope `hellenistic:read`.
  Future<Json> hellenisticLotsCalculate(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/hellenistic/lots/calculate',
          body: body, requestId: requestId);

  /// The profected sign and its lord, the lord of the year, for the year of life the target instant falls in. `POST /hellenistic/profections/annual`, scope `hellenistic:read`.
  Future<Json> hellenisticProfectionsAnnual(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/hellenistic/profections/annual',
          body: body, requestId: requestId);

  /// One profected sign and lord of the year per year of life, from `start_age` to `end_age`. `POST /hellenistic/profections/timeline`, scope `hellenistic:read`.
  Future<Json> hellenisticProfectionsTimeline(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/hellenistic/profections/timeline',
          body: body, requestId: requestId);

  /// Sect, lots, the annual profection and zodiacal releasing at `at` (each technique on request), on the whole-sign chart. `POST /hellenistic/reading`, scope `hellenistic:read`.
  Future<Json> hellenisticReading(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/hellenistic/reading', body: body, requestId: requestId);

  /// The birth's and the partner's whole-sign charts, sect and lots, side by side. `POST /hellenistic/relationship`, scope `hellenistic:read`.
  Future<Json> hellenisticRelationship(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/hellenistic/relationship',
          body: body, requestId: requestId);

  /// Each ruleset id the Hellenistic routes take, shipped, reserved or rejected. `GET /hellenistic/rulesets`, scope `hellenistic:read`.
  Future<Json> hellenisticRulesets({String? requestId}) =>
      send('GET', '/hellenistic/rulesets', requestId: requestId);

  /// The chart's sect and the sect light. `POST /hellenistic/sect`, scope `hellenistic:read`.
  Future<Json> hellenisticSect(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/hellenistic/sect', body: body, requestId: requestId);

  /// The period at each level, down to `through_level`, that the target instant falls in, released from the Lot asked. `POST /hellenistic/zodiacal-releasing/active`, scope `hellenistic:read`.
  Future<Json> hellenisticZodiacalReleasingActive(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/hellenistic/zodiacal-releasing/active',
          body: body, requestId: requestId);

  /// The periods down to `through_level` from `start_days` to `end_days` after birth, released from the Lot asked, at most `max_periods` of them. `POST /hellenistic/zodiacal-releasing/timeline`, scope `hellenistic:read`.
  Future<Json> hellenisticZodiacalReleasingTimeline(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/hellenistic/zodiacal-releasing/timeline',
          body: body, requestId: requestId);

  /// The KP horary (prashna) chart for a number from the querent, cast for the moment and place asked. `POST /horary`, scope `kp:read`.
  Future<Json> horary(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/horary', body: body, requestId: requestId);

  /// `POST /houses`, scope `charts:read`.
  Future<Json> houses(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/houses', body: body, requestId: requestId);

  /// The Indu Lagna's sign and lord, with the Lagna's and the Moon's signs and the ninth signs it is counted from. `POST /indu-lagna`, scope `charts:read`.
  Future<Json> induLagna(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/indu-lagna', body: body, requestId: requestId);

  /// The Karakamsha and the twelfth from it, and the graha the Ishta devata is read from, by their ids. `POST /ishta-devata`, scope `jaimini:read`.
  Future<Json> ishtaDevata(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/ishta-devata', body: body, requestId: requestId);

  /// Each graha's Ishta and Kashta phala in virupas, from its exaltation and Chesta rays. `POST /ishta-kashta`, scope `strength:read`.
  Future<Json> ishtaKashta(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/ishta-kashta', body: body, requestId: requestId);

  /// The Varnada Lagna, each graha's pada and the Pranapada; the Pranapada is null when `birth_time_exact` is false. `POST /jaimini-points`, scope `jaimini:read`.
  Future<Json> jaiminiPoints(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/jaimini-points', body: body, requestId: requestId);

  /// `present`, the rule it was read by, the direction, and Rahu's and Ketu's signs. `POST /kaal-sarp`, scope `yoga:read`.
  Future<Json> kaalSarp(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/kaal-sarp', body: body, requestId: requestId);

  /// The chakra's places and the grahas in each on `date`, against the birth chart. `POST /kalanala`, scope `charts:read`.
  Future<Json> kalanala(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/kalanala', body: body, requestId: requestId);

  /// The Krishnamurti Paddhati chart of a birth: the cusps and planets with their star and sub lords. `POST /kp`, scope `kp:read`.
  Future<Json> kp(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/kp', body: body, requestId: requestId);

  /// The KP Vimshottari periods of a birth, from the Moon's position in the KP frame. `POST /kp-dasha`, scope `kp:read`.
  Future<Json> kpDasha(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/kp-dasha', body: body, requestId: requestId);

  /// The ruling planets at the moment (now without one), by their ids. `POST /kp-moment`, scope `kp:read`.
  Future<Json> kpMoment(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/kp-moment', body: body, requestId: requestId);

  /// The houses Rahu and Ketu signify by KP rules: their own placement, their star lord, their sign lord and the planets they conjoin or are aspected by. `POST /kp-node-signification`, scope `kp:read`.
  Future<Json> kpNodeSignification(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/kp-node-signification', body: body, requestId: requestId);

  /// For each sidereal longitude, its sign lord, star lord, sub lord and sub-sub lord. `POST /kp-position`, scope `kp:read`.
  Future<Json> kpPosition(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/kp-position', body: body, requestId: requestId);

  /// Each requested body's sidereal longitude at one instant with its KP sign, star, sub and sub-sub lords. `POST /kp-transit`, scope `kp:read`.
  Future<Json> kpTransit(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/kp-transit', body: body, requestId: requestId);

  /// The Lal Kitab chart (houses and planets). `POST /lalkitab/chart`, scope `lalkitab:read`.
  Future<Json> lalkitabChart(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/lalkitab/chart', body: body, requestId: requestId);

  /// A Lal Kitab chart from each of the nine planets placed by house. `POST /lalkitab/chart-by-houses`, scope `lalkitab:read`.
  Future<Json> lalkitabChartByHouses(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/lalkitab/chart-by-houses',
          body: body, requestId: requestId);

  /// The Lal Kitab year chart (varshphal) for the year of life running on `at` (35-year cycle; Saturn at year 1). `POST /lalkitab/varshphal`, scope `lalkitab:read`.
  Future<Json> lalkitabVarshphal(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/lalkitab/varshphal', body: body, requestId: requestId);

  /// Place suggestions as the user types, proxied to the private Location service. `GET /location/autocomplete`, scope `location:read`.
  Future<Json> locationAutocomplete(Object q,
          {Object? limit, Object? country, String? requestId}) =>
      send('GET', '/location/autocomplete',
          query: {'q': q, 'limit': limit, 'country': country},
          requestId: requestId);

  /// The place an earlier answer's `id` names (`geonames:<digits>`, or the bare digits), proxied to the private Location service. `GET /location/places`, scope `location:read`.
  Future<Json> locationPlaces(Object placeId, {String? requestId}) =>
      send('GET', '/location/places',
          query: {'place_id': placeId}, requestId: requestId);

  /// Coordinate to the nearest settlements, proxied to the private Location service; `distanceMeters` is to each settlement's centre, not to a street address. `GET /location/reverse`, scope `location:read`.
  Future<Json> locationReverse(Object latitude, Object longitude,
          {Object? limit, Object? radiusM, String? requestId}) =>
      send('GET', '/location/reverse',
          query: {
            'latitude': latitude,
            'longitude': longitude,
            'limit': limit,
            'radius_m': radiusM
          },
          requestId: requestId);

  /// Forward place search, proxied to the private Location service. `GET /location/search`, scope `location:read`.
  Future<Json> locationSearch(Object q,
          {Object? limit, Object? country, String? requestId}) =>
      send('GET', '/location/search',
          query: {'q': q, 'limit': limit, 'country': country},
          requestId: requestId);

  /// Coordinate to IANA zone, proxied to the private Location service. `GET /location/timezone`, scope `location:read`.
  Future<Json> locationTimezone(Object latitude, Object longitude,
          {String? requestId}) =>
      send('GET', '/location/timezone',
          query: {'latitude': latitude, 'longitude': longitude},
          requestId: requestId);

  /// Each pair of grahas' relation, by their ids. `POST /maitri-table`, scope `charts:read`.
  Future<Json> maitriTable(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/maitri-table', body: body, requestId: requestId);

  /// Whether Mars forms Mangal dosha in one chart, and the cancellation rules the chosen profile applies. `POST /manglik`, scope `compatibility:read`.
  Future<Json> manglik(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/manglik', body: body, requestId: requestId);

  /// `POST /moon-phases`, scope `panchanga:read`.
  Future<Json> moonPhases(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/moon-phases', body: body, requestId: requestId);

  /// The Koota facts that two Moon signs alone give. `POST /moon-sign-matching`, scope `compatibility:read`.
  Future<Json> moonSignMatching(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/moon-sign-matching', body: body, requestId: requestId);

  /// Rahu kalam, yamaganda, gulika kalam, abhijit, brahma, vijaya and nishita kala for the civil day of the instant at the place. `POST /muhurta`, scope `muhurta:read`.
  Future<Json> muhurta(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/muhurta', body: body, requestId: requestId);

  /// The dates in the next `days` days on which `act` is classically allowed at the place. `POST /muhurta-act-dates`, scope `muhurta:read`.
  Future<Json> muhurtaActDates(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/muhurta-act-dates', body: body, requestId: requestId);

  /// The dates and windows for `activity` from `from`, checked against the people the occasion names (bride and groom, householder, traveller or child). `POST /muhurta-dates`, scope `muhurta:read`.
  Future<Json> muhurtaDates(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/muhurta-dates', body: body, requestId: requestId);

  /// Each occurrence of the named muhurta from the instant onward, within the window, at the place. `POST /muhurta-search`, scope `muhurta:read`.
  Future<Json> muhurtaSearch(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/muhurta-search', body: body, requestId: requestId);

  /// The chart's grahas by nakshatra, by their ids. `POST /nakshatra-matrix`, scope `charts:read`.
  Future<Json> nakshatraMatrix(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/nakshatra-matrix', body: body, requestId: requestId);

  /// The Koota facts that the nakshatra padas of two names' first sounds give. `POST /name-matching`, scope `compatibility:read`.
  Future<Json> nameMatching(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/name-matching', body: body, requestId: requestId);

  /// Exactly one of: the one sound it opens with, the sounds the table leaves open, or none. `POST /name-read`, scope `compatibility:read`.
  Future<Json> nameRead(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/name-read', body: body, requestId: requestId);

  /// The name sounds of the avakahada table, each with its nakshatra pada and sign. `POST /name-sounds`, scope `compatibility:read`.
  Future<Json> nameSounds(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/name-sounds', body: body, requestId: requestId);

  /// The nine taras counted from the Moon's nakshatra, with the nakshatras in each, by their ids. `POST /navatara`, scope `charts:read`.
  Future<Json> navatara(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/navatara', body: body, requestId: requestId);

  /// From `from` (today without one): the coming phases and the next eclipse visible at the place. `POST /next-sky-events`, scope `panchanga:read`.
  Future<Json> nextSkyEvents(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/next-sky-events', body: body, requestId: requestId);

  /// Numerology compatibility facts of two people. `POST /numerology/compatibility`, scope `numerology:read`.
  Future<Json> numerologyCompatibility(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/numerology/compatibility',
          body: body, requestId: requestId);

  /// Core numbers (Chaldean by default, or Pythagorean). `POST /numerology/core`, scope `numerology:read`.
  Future<Json> numerologyCore(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/numerology/core', body: body, requestId: requestId);

  /// Personal year, month and day cycles. `POST /numerology/cycles`, scope `numerology:read`.
  Future<Json> numerologyCycles(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/numerology/cycles', body: body, requestId: requestId);

  /// The number of a mobile, vehicle or house number. `POST /numerology/everyday`, scope `numerology:read`.
  Future<Json> numerologyEveryday(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/numerology/everyday', body: body, requestId: requestId);

  /// Numbers of other spellings of a name. `POST /numerology/spellings`, scope `numerology:read`.
  Future<Json> numerologySpellings(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/numerology/spellings', body: body, requestId: requestId);

  /// One further topic's numbers, by id: birth_chart (Chaldean); life_stages, essence, name_in_depth or karmic_numbers (Pythagorean). `POST /numerology/topic`, scope `numerology:read`.
  Future<Json> numerologyTopic(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/numerology/topic', body: body, requestId: requestId);

  /// Each check's convention, whether it is present and, for the Pitra dosha, its level. `POST /other-afflictions`, scope `yoga:read`.
  Future<Json> otherAfflictions(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/other-afflictions', body: body, requestId: requestId);

  /// Tithi, vara, nakshatra, yoga and karana at one UTC instant. `POST /panchanga`, scope `panchanga:read`.
  Future<Json> panchanga(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/panchanga', body: body, requestId: requestId);

  /// The current tithi, vara, nakshatra, yoga and karana at the instant, and each change of them within the window, at the place. `POST /panchanga-transitions`, scope `panchanga:read`.
  Future<Json> panchangaTransitions(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/panchanga-transitions', body: body, requestId: requestId);

  /// The sign ingresses, retrograde and direct stations and conjunctions of one body within the window after the instant. `POST /planetary-events`, scope `transit:read`.
  Future<Json> planetaryEvents(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/planetary-events', body: body, requestId: requestId);

  /// Sidereal (True Lahiri) ecliptic longitudes at one UTC instant, for the requested bodies or a default nine. `POST /planetary-positions`, scope `charts:read`.
  Future<Json> planetaryPositions(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/planetary-positions', body: body, requestId: requestId);

  /// The chart cast at `asked_at` at the place, and for the question's kind each verse's conditions, formed or not; never added up into a verdict. `POST /prashna`, scope `charts:read`.
  Future<Json> prashna(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/prashna', body: body, requestId: requestId);

  /// The day in each regional calendar at the moment (now without one). `POST /regional-calendars`, scope `panchanga:read`.
  Future<Json> regionalCalendars(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/regional-calendars', body: body, requestId: requestId);

  /// The next occurrence of each requested event kind after the instant, at the place, within the search window; an event that does not occur in the window says why. `POST /rise-set`, scope `panchanga:read`.
  Future<Json> riseSet(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/rise-set', body: body, requestId: requestId);

  /// Whether Saturn, at the instant asked, is in sade sati from the natal Moon: the phase, the natal Moon sign and Saturn's house from the Moon. `POST /sade-sati`, scope `transit:read`.
  Future<Json> sadeSati(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/sade-sati', body: body, requestId: requestId);

  /// The Sarvatobhadra chakra rulesets. `GET /sarvatobhadra/rulesets`, scope `sarvatobhadra:read`.
  Future<Json> sarvatobhadraRulesets({String? requestId}) =>
      send('GET', '/sarvatobhadra/rulesets', requestId: requestId);

  /// Saturn's house from the natal Moon at the instant asked, and whether that is ashtama, kantaka or ardhashtama shani. `POST /saturn-transits`, scope `transit:read`.
  Future<Json> saturnTransits(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/saturn-transits', body: body, requestId: requestId);

  /// `POST /shadbala`, scope `strength:read`.
  Future<Json> shadbala(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/shadbala', body: body, requestId: requestId);

  /// The Sun's sidereal sign as the solar month, the sankrantis within the window, the ayana and the ritu. `POST /solar-calendar`, scope `panchanga:read`.
  Future<Json> solarCalendar(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/solar-calendar', body: body, requestId: requestId);

  /// The calling key's prefix, plan, daily and monthly quotas, per-minute rate and burst. `GET /status`, scope `meta:read`.
  Future<Json> status({String? requestId}) =>
      send('GET', '/status', requestId: requestId);

  /// The running Tajika month and day: each with its starts and ends on the birthplace's clock. `POST /tajika-month-day`, scope `charts:read`.
  Future<Json> tajikaMonthDay(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/tajika-month-day', body: body, requestId: requestId);

  /// The cards of a birth date, by name. `POST /tarot/birth-cards`, scope `tarot:read`.
  Future<Json> tarotBirthCards(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/tarot/birth-cards', body: body, requestId: requestId);

  /// The 78 cards: ids and names. `GET /tarot/cards`, scope `tarot:read`.
  Future<Json> tarotCards({Object? lang, String? requestId}) =>
      send('GET', '/tarot/cards', query: {'lang': lang}, requestId: requestId);

  /// One card: its id and name. `GET /tarot/cards/{card_id}`, scope `tarot:read`.
  Future<Json> tarotCardsCardId(String cardId,
          {Object? lang, String? requestId}) =>
      send('GET', '/tarot/cards/{card_id}',
          pathParams: {'card_id': cardId},
          query: {'lang': lang},
          requestId: requestId);

  /// One card for a date (today, UTC, when none is sent), fixed by the date and, when sent, the developer's seed: the same date and seed give the same card to anyone. `POST /tarot/daily`, scope `tarot:read`.
  Future<Json> tarotDaily(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/tarot/daily', body: body, requestId: requestId);

  /// A spread drawn at random: each position's card id and name, and whether it lies reversed. `POST /tarot/draw`, scope `tarot:read`.
  Future<Json> tarotDraw(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/tarot/draw', body: body, requestId: requestId);

  /// count cards dealt from the 78 in order, each with whether it lies reversed. `POST /tarot/shuffle`, scope `tarot:read`.
  Future<Json> tarotShuffle(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/tarot/shuffle', body: body, requestId: requestId);

  /// The spreads: ids, and positions by number and key. `GET /tarot/spreads`, scope `tarot:read`.
  Future<Json> tarotSpreads({Object? lang, String? requestId}) =>
      send('GET', '/tarot/spreads',
          query: {'lang': lang}, requestId: requestId);

  /// The week's card for each sign, by name. `GET /tarot/week-cards`, scope `tarot:read`.
  Future<Json> tarotWeekCards(
          {Object? date, Object? lang, String? requestId}) =>
      send('GET', '/tarot/week-cards',
          query: {'date': date, 'lang': lang}, requestId: requestId);

  /// Each of the ten Poruthams for the bride and the groom, from their Moon nakshatras. `POST /ten-poruthams`, scope `compatibility:read`.
  Future<Json> tenPoruthams(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/ten-poruthams', body: body, requestId: requestId);

  /// The day the thousandth Moon since birth is reached, on the place's clock. `POST /thousand-moons`, scope `panchanga:read`.
  Future<Json> thousandMoons(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/thousand-moons', body: body, requestId: requestId);

  /// The moment the Sun and Moon return to the birth tithi in `target_year` (the year running now without one), and its chart. `POST /tithi-pravesha`, scope `charts:read`.
  Future<Json> tithiPravesha(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/tithi-pravesha', body: body, requestId: requestId);

  /// The transiting planets at one instant, each with the house it occupies counted from the natal reference (the Moon by default) and its vedha. `POST /transit`, scope `transit:read`.
  Future<Json> transit(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/transit', body: body, requestId: requestId);

  /// Each change from `start` for `days` days, on the reader's clock, against the birth chart. `POST /transit-calendar`, scope `transit:read`.
  Future<Json> transitCalendar(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/transit-calendar', body: body, requestId: requestId);

  /// The events of one planet's transit within a window, each with the sign entered, its house from the natal reference and the vedha that obstructs it. `POST /transit-events`, scope `transit:read`.
  Future<Json> transitEvents(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/transit-events', body: body, requestId: requestId);

  /// Gulika's and Mandi's longitudes and signs, and whether the birth is by day. `POST /upagraha`, scope `charts:read`.
  Future<Json> upagraha(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/upagraha', body: body, requestId: requestId);

  /// The solar return of `target_year` (the year running now without one): its chart, Muntha and year lord; `matter_house` asks one life area. `POST /varshaphala`, scope `charts:read`.
  Future<Json> varshaphala(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/varshaphala', body: body, requestId: requestId);

  /// The Vastu marma rulesets. `GET /vastu/marma/rulesets`, scope `vastu:read`.
  Future<Json> vastuMarmaRulesets({String? requestId}) =>
      send('GET', '/vastu/marma/rulesets', requestId: requestId);

  /// The Vastu rulesets. `GET /vastu/rulesets`, scope `vastu:read`.
  Future<Json> vastuRulesets({String? requestId}) =>
      send('GET', '/vastu/rulesets', requestId: requestId);

  /// Each graha's strength out of 20 in each scheme; `notes` are codes. `POST /vimsopaka`, scope `strength:read`.
  Future<Json> vimsopaka(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/vimsopaka', body: body, requestId: requestId);

  /// The six special nakshatras from the birth star with the grahas in each at noon on `date`, and the birth grahas in a pushkara degree. `POST /vital-stars`, scope `charts:read`.
  Future<Json> vitalStars(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/vital-stars', body: body, requestId: requestId);

  /// The midpoint composite chart (Townley) and its aspects. `POST /western/composite`, scope `western:read`.
  Future<Json> westernComposite(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/western/composite', body: body, requestId: requestId);

  /// The chart of the midpoint in time and place (Davison) and its aspects. `POST /western/davison`, scope `western:read`.
  Future<Json> westernDavison(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/davison', body: body, requestId: requestId);

  /// The Moon, Sun, Mercury, Venus and Mars across the birth chart on one local date. `POST /western/day`, scope `western:read`.
  Future<Json> westernDay(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/day', body: body, requestId: requestId);

  /// The windows in `days` days from `start` that the electional rules mark for the matter. `POST /western/good-days`, scope `western:read`.
  Future<Json> westernGoodDays(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/western/good-days', body: body, requestId: requestId);

  /// The horary chart for the moment and place, with the significators of the topic. `POST /western/horary`, scope `western:read`.
  Future<Json> westernHorary(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/horary', body: body, requestId: requestId);

  /// The return chart of the Moon to its natal longitude after `from`, compared with the birth chart. `POST /western/lunar-return`, scope `western:read`.
  Future<Json> westernLunarReturn(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/western/lunar-return', body: body, requestId: requestId);

  /// The Moon's phase, sign, void-of-course and next phases at the instant. `POST /western/moon`, scope `western:read`.
  Future<Json> westernMoon(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/moon', body: body, requestId: requestId);

  /// Planets, houses, angles, aspects, dignities and patterns of the birth chart, in the modern or the traditional layer. `POST /western/natal`, scope `western:read`.
  Future<Json> westernNatal(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/natal', body: body, requestId: requestId);

  /// The windows of the span that starts at `start`, across the birth chart. `POST /western/periods`, scope `western:read`.
  Future<Json> westernPeriods(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/periods', body: body, requestId: requestId);

  /// The secondary progressed chart (Leo) for `target_date` and its aspects to the birth chart. `POST /western/progressed`, scope `western:read`.
  Future<Json> westernProgressed(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/western/progressed', body: body, requestId: requestId);

  /// The birth chart, or a solar or lunar return, in the sidereal zodiac (Fagan-Bradley); `chart` picks `natal` (the default), `solar_return` (with `year`) or `lunar_return` (with `from` and `from_timezone`). `POST /western/sidereal`, scope `western:read`.
  Future<Json> westernSidereal(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/western/sidereal', body: body, requestId: requestId);

  /// Each sign's element, modality and traditional ruler, and the angle between the two signs (the same sign, sextile, square, trine, opposition or disjunct), in the tropical zodiac. `POST /western/sign-pair`, scope `western:read`.
  Future<Json> westernSignPair(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/western/sign-pair', body: body, requestId: requestId);

  /// The planets' signs and motion at the instant. `POST /western/sky-now`, scope `western:read`.
  Future<Json> westernSkyNow(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/sky-now', body: body, requestId: requestId);

  /// The year from `start`: the eclipses and retrograde periods, placed in the birth chart's houses. `POST /western/sky-year`, scope `western:read`.
  Future<Json> westernSkyYear(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/sky-year', body: body, requestId: requestId);

  /// The return chart (Morin) of the Sun to its natal longitude in `year`, compared with the birth chart. `POST /western/solar-return`, scope `western:read`.
  Future<Json> westernSolarReturn(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/western/solar-return', body: body, requestId: requestId);

  /// The tropical sign the Sun stands in at `datetime_utc`, with the sign's element, modality and traditional ruler, the Sun's longitude, and the exact UTC instants of the Sun's ingress into this sign and into the next one (for a birth on a cusp day). `POST /western/sun-sign`, scope `western:read`.
  Future<Json> westernSunSign(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/sun-sign', body: body, requestId: requestId);

  /// Each chart's aspects to the other (Leo's aspects and orbs) and each one's bodies in the other's houses. `POST /western/synastry`, scope `western:read`.
  Future<Json> westernSynastry(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/western/synastry', body: body, requestId: requestId);

  /// The transit windows of 1 to 400 days from `start` to `end` across the birth chart. `POST /western/transits`, scope `western:read`.
  Future<Json> westernTransits(Map<String, Object?> body,
          {String? requestId}) =>
      send('POST', '/western/transits', body: body, requestId: requestId);

  /// The yogas the engine evaluates for a birth chart. `POST /yogas`, scope `yoga:read`.
  Future<Json> yogas(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/yogas', body: body, requestId: requestId);

  /// The eight Yoginis' Mahadashas from birth: Yogini, lord, years, start and end, and the balance at birth. `POST /yogini-dasha`, scope `dasha:read`.
  Future<Json> yoginiDasha(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/yogini-dasha', body: body, requestId: requestId);
}
