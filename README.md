# Finnmart Spain Merchant feed

Automated full-product feed for the Finnmart Spain market.

- Shared Shopify catalog for ES, IE, FR, PT and IT: `Nova Engel + Royal Textile`
- NovaEngel and Royal Textile products only
- ES, IE, FR, PT and IT include only variants with Shopify `inventoryQuantity > 0`
  and `availableForSale = true`, belonging to active Market products. Sold-out
  variants return with the same offer ID after replenishment. Missing inventory
  data stops publication rather than being interpreted as zero stock.
- The Finland production and pilot generators do not use this stock filter.
- Spanish Shopify landing pages only
- Stable `shopify_ES_` offer IDs
- Spain shipping submitted per offer: `Entrega estándar (3–5 días laborables)`
- Shopify weight determines the matching `4.90 EUR` (up to 10 kg inclusive) or `6.90 EUR` (over 10 kg, up to 20 kg inclusive) rate
- Invalid supplier weights use the approved 1 kg fallback
- Products without a required image are reported and excluded
- No dependency on the Finland feed or Simprosys

Public feed endpoint after deployment:

`/finnmart-es.xml`

Machine-readable validation report:

`/finnmart-es-summary.json`

Ireland English feed endpoint:

`/finnmart-ie.xml`

Ireland validation report:

`/finnmart-ie-summary.json`

France French feed endpoint:

`/finnmart-fr.xml`

France validation report:

`/finnmart-fr-summary.json`

Portugal European Portuguese feed endpoint:

Shipping: EUR 4.90 up to 10 kg inclusive; EUR 6.90 over 10 kg through 20 kg inclusive.

`/finnmart-pt.xml`

Portugal validation report:

`/finnmart-pt-summary.json`

Finland replacement pilot (100 Shopify products, isolated from live ads):

`/vuodevaatteet-fi-pilot.xml`

Pilot validation and field-coverage report:

`/vuodevaatteet-fi-pilot-summary.json`

Google custom labels 0–4 are read at variant level and never inherited from the
parent Shopify product.

Full Finland production candidate (all active and published Shopify products):

`/vuodevaatteet-fi-production-candidate.xml.gz`

Full field-coverage and validation report:

`/vuodevaatteet-fi-production-candidate-summary.json`

OpenAI Ads Finland pilot (100 in-stock variants, OpenAI-native UTF-8 CSV.gz):

`/vuodevaatteet-fi-openai-ads-test.csv.gz`

OpenAI Ads pilot validation report:

`/vuodevaatteet-fi-openai-ads-test-summary.json`

The OpenAI Ads pilot is a separate output derived from the already validated
Finnish XML. It contains plain-text descriptions, stable variant IDs, EUR
prices, Finnish landing pages, seller identity, ad eligibility, and variant
custom labels in `ads_metadata`. It does not replace or modify the GMC source.

The full candidate uses stable `shopify_FI_` offer IDs and is intentionally not
connected to Merchant Center automatically. It is generated with Shopify Bulk
GraphQL and written/validated as a stream so the complete catalog does not need
to fit in memory.

The current Simprosys/GMC field audit and label findings are documented in
`FI_FEED_FIELD_AUDIT.md`.

The guarded, non-overlapping migration procedure is documented in
`FI_CUTOVER_RUNBOOK.md`. The live Simprosys source must not overlap with the own
production source under the same Finnish language and `FI` feed label.

## Full Market synchronization

`sync_feed.py` reads only Shopify MarketCatalog
`gid://shopify/MarketCatalog/176899195204`, requires the exact catalog title and
publication `gid://shopify/Publication/339274367300`,
allows only NovaEngel and Royal Textile tags, requires reviewed Spanish
translations, and exports the exact catalog with Shopify Bulk GraphQL. It then
validates unique Spanish offer IDs, localized landing pages, required fields,
shipping details, supplier coverage, and safety thresholds before publishing.

The scheduled GitHub Actions workflow builds the Spain, Ireland, France, Portugal, Italy and Finland feeds
daily and deploys the
`public` directory to GitHub Pages without committing generated XML files to Git
history. The required repository secret is `SHOPIFY_CLIENT_SECRET`.
