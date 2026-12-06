# Real-World Tool Integration

## Implemented boundaries

The product includes explicit, read-only provider adapters for geocoding, routing, and weather, with source, attribution, freshness/cache, and limitation metadata. Calls are user-submitted; loading the application does not invoke public services. These observations are not silently merged into the deterministic itinerary estimates. The local MCP server uses stdio and exposes registered local capabilities; the browser workflow is restricted to configured loopback HTTP origins and an allowlist.

## v0.5 one-case provider smoke

The recorded acceptance made one request to each public service using public place names, not private user locations:

| Provider | Observed result | Latency | Evidence boundary |
| --- | --- | ---: | --- |
| Nominatim | Geocoded “Auckland, New Zealand” | 84.47 ms | One request; no reliability or broad coverage estimate. Respect attribution, caching, identifying request policy, and one-request-per-second limit. |
| OSRM demo | Auckland–Rotorua: 226,712 m, 10,370 s, 42 simplified geometry points | 839.76 ms | One route through a low-volume public demo without an uptime guarantee. |
| Open-Meteo | Auckland forecast for 2026-12-07 through 2026-12-08 | 492.38 ms | One request; accuracy and provider availability were not evaluated. Free endpoint use is bounded by its published terms. |

These smoke results establish only that the selected request paths returned one observation at that time. They do not validate live itinerary prices, provider reliability, schedule availability, or suitability for commercial use. Review each provider's current terms before changing usage.

## Browser and API path comparison

On the v0.5 local fixture, the direct fixture API matched 14/14 expected fields in 53.992 ms. A fixed loopback browser workflow also matched 14/14 fields in 1,920 ms, recovered one injected HTTP 503 after two form submissions, blocked one external tracker, and produced zero writes to the fixture. This is browser-path isolation evidence, not LLM prompt-injection resistance.

## Not integrated or validated

The core planning workflow still uses static reference points and deterministic/simulated route, lodging, flight, activity, and price estimates. Live flight search, accommodation inventory, rental cars, booking, and payment are not connected. Read-only provider observations remain separate from saved planning estimates. No unrestricted internet browser or real booking action is present.
