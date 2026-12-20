// GENERATED from the Ganakix OpenAPI file, openapi.public.v1.json
// (API 0.5.0, spec 800f3d304920136e). Do not edit by hand: it is regenerated when the API changes.

/// Every route of the API, one method each. `GanakixClient` supplies `send`.
library;

typedef Json = Map<String, dynamic>;

abstract class GanakixOperations {
  Future<Json> send(String method, String path,
      {Map<String, String>? pathParams, Map<String, Object?>? query, Object? body, String? requestId});

  /// `POST /ascendant`, scope `charts:read`.
  Future<Json> ascendant(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/ascendant', body: body, requestId: requestId);

  /// `POST /ashtakavarga`, scope `strength:read`.
  Future<Json> ashtakavarga(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/ashtakavarga', body: body, requestId: requestId);

  /// `POST /ashtakavarga-prastara`, scope `strength:read`.
  Future<Json> ashtakavargaPrastara(Map<String, Object?> body, {String? requestId}) =>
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

  /// `POST /birth-chart`, scope `charts:read`.
  Future<Json> birthChart(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/birth-chart', body: body, requestId: requestId);

  /// `POST /dasha`, scope `dasha:read`.
  Future<Json> dasha(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/dasha', body: body, requestId: requestId);

  /// `POST /divisional-chart`, scope `charts:read`.
  Future<Json> divisionalChart(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/divisional-chart', body: body, requestId: requestId);

  /// Sect, lots, the annual profection and zodiacal releasing at `at` (each technique on request), on the whole-sign chart. `POST /hellenistic/reading`, scope `hellenistic:read`.
  Future<Json> hellenisticReading(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/hellenistic/reading', body: body, requestId: requestId);

  /// The birth's and the partner's whole-sign charts, sect and lots, side by side. `POST /hellenistic/relationship`, scope `hellenistic:read`.
  Future<Json> hellenisticRelationship(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/hellenistic/relationship', body: body, requestId: requestId);

  /// `POST /houses`, scope `charts:read`.
  Future<Json> houses(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/houses', body: body, requestId: requestId);

  /// The Lal Kitab chart (houses and planets). `POST /lalkitab/chart`, scope `lalkitab:read`.
  Future<Json> lalkitabChart(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/lalkitab/chart', body: body, requestId: requestId);

  /// A Lal Kitab chart from each of the nine planets placed by house. `POST /lalkitab/chart-by-houses`, scope `lalkitab:read`.
  Future<Json> lalkitabChartByHouses(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/lalkitab/chart-by-houses', body: body, requestId: requestId);

  /// The Lal Kitab year chart (varshphal) for the year of life running on `at` (35-year cycle; Saturn at year 1). `POST /lalkitab/varshphal`, scope `lalkitab:read`.
  Future<Json> lalkitabVarshphal(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/lalkitab/varshphal', body: body, requestId: requestId);

  /// Place suggestions as the user types, proxied to the private Location service. `GET /location/autocomplete`, scope `location:read`.
  Future<Json> locationAutocomplete(Object q, {Object? limit, Object? country, String? requestId}) =>
      send('GET', '/location/autocomplete', query: {'q': q, 'limit': limit, 'country': country}, requestId: requestId);

  /// The place an earlier answer's `id` names (`geonames:<digits>`, or the bare digits), proxied to the private Location service. `GET /location/places`, scope `location:read`.
  Future<Json> locationPlaces(Object placeId, {String? requestId}) =>
      send('GET', '/location/places', query: {'place_id': placeId}, requestId: requestId);

  /// Coordinate to the nearest settlements, proxied to the private Location service; `distanceMeters` is to each settlement's centre, not to a street address. `GET /location/reverse`, scope `location:read`.
  Future<Json> locationReverse(Object latitude, Object longitude, {Object? limit, Object? radiusM, String? requestId}) =>
      send('GET', '/location/reverse', query: {'latitude': latitude, 'longitude': longitude, 'limit': limit, 'radius_m': radiusM}, requestId: requestId);

  /// Forward place search, proxied to the private Location service. `GET /location/search`, scope `location:read`.
  Future<Json> locationSearch(Object q, {Object? limit, Object? country, String? requestId}) =>
      send('GET', '/location/search', query: {'q': q, 'limit': limit, 'country': country}, requestId: requestId);

  /// Coordinate to IANA zone, proxied to the private Location service. `GET /location/timezone`, scope `location:read`.
  Future<Json> locationTimezone(Object latitude, Object longitude, {String? requestId}) =>
      send('GET', '/location/timezone', query: {'latitude': latitude, 'longitude': longitude}, requestId: requestId);

  /// `POST /moon-phases`, scope `panchanga:read`.
  Future<Json> moonPhases(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/moon-phases', body: body, requestId: requestId);

  /// Numerology compatibility facts of two people. `POST /numerology/compatibility`, scope `numerology:read`.
  Future<Json> numerologyCompatibility(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/numerology/compatibility', body: body, requestId: requestId);

  /// Core numbers (Chaldean by default, or Pythagorean). `POST /numerology/core`, scope `numerology:read`.
  Future<Json> numerologyCore(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/numerology/core', body: body, requestId: requestId);

  /// Personal year, month and day cycles. `POST /numerology/cycles`, scope `numerology:read`.
  Future<Json> numerologyCycles(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/numerology/cycles', body: body, requestId: requestId);

  /// The number of a mobile, vehicle or house number. `POST /numerology/everyday`, scope `numerology:read`.
  Future<Json> numerologyEveryday(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/numerology/everyday', body: body, requestId: requestId);

  /// Numbers of other spellings of a name. `POST /numerology/spellings`, scope `numerology:read`.
  Future<Json> numerologySpellings(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/numerology/spellings', body: body, requestId: requestId);

  /// One further topic's numbers, by id: birth_chart (Chaldean); life_stages, essence, name_in_depth or karmic_numbers (Pythagorean). `POST /numerology/topic`, scope `numerology:read`.
  Future<Json> numerologyTopic(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/numerology/topic', body: body, requestId: requestId);

  /// Tithi, vara, nakshatra, yoga and karana at one UTC instant. `POST /panchanga`, scope `panchanga:read`.
  Future<Json> panchanga(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/panchanga', body: body, requestId: requestId);

  /// Sidereal (True Lahiri) ecliptic longitudes at one UTC instant, for the requested bodies or a default nine. `POST /planetary-positions`, scope `charts:read`.
  Future<Json> planetaryPositions(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/planetary-positions', body: body, requestId: requestId);

  /// `POST /shadbala`, scope `strength:read`.
  Future<Json> shadbala(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/shadbala', body: body, requestId: requestId);

  /// The cards of a birth date, by name. `POST /tarot/birth-cards`, scope `tarot:read`.
  Future<Json> tarotBirthCards(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/tarot/birth-cards', body: body, requestId: requestId);

  /// The 78 cards: ids and names. `GET /tarot/cards`, scope `tarot:read`.
  Future<Json> tarotCards({Object? lang, String? requestId}) =>
      send('GET', '/tarot/cards', query: {'lang': lang}, requestId: requestId);

  /// One card: its id and name. `GET /tarot/cards/{card_id}`, scope `tarot:read`.
  Future<Json> tarotCardsCardId(String cardId, {Object? lang, String? requestId}) =>
      send('GET', '/tarot/cards/{card_id}', pathParams: {'card_id': cardId}, query: {'lang': lang}, requestId: requestId);

  /// A spread drawn at random: each position's card id and name, and whether it lies reversed. `POST /tarot/draw`, scope `tarot:read`.
  Future<Json> tarotDraw(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/tarot/draw', body: body, requestId: requestId);

  /// The spreads: ids, and positions by number and key. `GET /tarot/spreads`, scope `tarot:read`.
  Future<Json> tarotSpreads({Object? lang, String? requestId}) =>
      send('GET', '/tarot/spreads', query: {'lang': lang}, requestId: requestId);

  /// The week's card for each sign, by name. `GET /tarot/week-cards`, scope `tarot:read`.
  Future<Json> tarotWeekCards({Object? date, Object? lang, String? requestId}) =>
      send('GET', '/tarot/week-cards', query: {'date': date, 'lang': lang}, requestId: requestId);

  /// The midpoint composite chart (Townley) and its aspects. `POST /western/composite`, scope `western:read`.
  Future<Json> westernComposite(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/composite', body: body, requestId: requestId);

  /// The chart of the midpoint in time and place (Davison) and its aspects. `POST /western/davison`, scope `western:read`.
  Future<Json> westernDavison(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/davison', body: body, requestId: requestId);

  /// The Moon, Sun, Mercury, Venus and Mars across the birth chart on one local date. `POST /western/day`, scope `western:read`.
  Future<Json> westernDay(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/day', body: body, requestId: requestId);

  /// The windows in `days` days from `start` that the electional rules mark for the matter. `POST /western/good-days`, scope `western:read`.
  Future<Json> westernGoodDays(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/good-days', body: body, requestId: requestId);

  /// The horary chart for the moment and place, with the significators of the topic. `POST /western/horary`, scope `western:read`.
  Future<Json> westernHorary(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/horary', body: body, requestId: requestId);

  /// The return chart of the Moon to its natal longitude after `from`, compared with the birth chart. `POST /western/lunar-return`, scope `western:read`.
  Future<Json> westernLunarReturn(Map<String, Object?> body, {String? requestId}) =>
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
  Future<Json> westernProgressed(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/progressed', body: body, requestId: requestId);

  /// The planets' signs and motion at the instant. `POST /western/sky-now`, scope `western:read`.
  Future<Json> westernSkyNow(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/sky-now', body: body, requestId: requestId);

  /// The year from `start`: the eclipses and retrograde periods, placed in the birth chart's houses. `POST /western/sky-year`, scope `western:read`.
  Future<Json> westernSkyYear(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/sky-year', body: body, requestId: requestId);

  /// The return chart (Morin) of the Sun to its natal longitude in `year`, compared with the birth chart. `POST /western/solar-return`, scope `western:read`.
  Future<Json> westernSolarReturn(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/solar-return', body: body, requestId: requestId);

  /// Each chart's aspects to the other (Leo's aspects and orbs) and each one's bodies in the other's houses. `POST /western/synastry`, scope `western:read`.
  Future<Json> westernSynastry(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/synastry', body: body, requestId: requestId);

  /// The transit windows of 1 to 400 days from `start` to `end` across the birth chart. `POST /western/transits`, scope `western:read`.
  Future<Json> westernTransits(Map<String, Object?> body, {String? requestId}) =>
      send('POST', '/western/transits', body: body, requestId: requestId);
}
