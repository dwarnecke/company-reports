# Targeted assumption research

The registry in 02-model-prior-ranges.ps1 records the upper and lower evidence tests set before targeted research. The initial reruns in 02-model-assumption-tests.csv ranked the assumptions by the span in probability-weighted value. The original pricing path is reproducible by passing -Override @{PriorPricing=1} to 02-model-dcf.ps1. No probability changed. All sources retrieved December 4, 2026.

| ID | Assumption and outcomes | Prior bounds | Weighted value at bounds | Evidence and decision |
|---|---|---|---|---|
| N1 | Creative paid-unit growth A–E | -2.70 to +1.60 pp to annual P2–P8, half in P9 | $319.61 / $363.36 | Avid >506,000 paid subscriptions and +23.2% FY22 after subscription conversion. Getty's buying customers in affected creative channels fell from 835,000 to 636,000 from calendar 2022 to June 2026 LTM. Smaller conversion ramp and licensed-content substitution point in opposing directions. Kept scenario-specific curves. |
| N2 | Selling cost A–E | -2.70 to +1.80 pp of sales | $370.89 / $329.04 | Intuit FY26 selling 26%, Docusign 37.4%, and Avid lower selling intensity in its smaller channel mix. Incumbent Adobe can lower expense with bundle renewal and scale, while enterprise acquisition and migration response keep expense elevated. Kept path. |
| N3 | Creative yield growth A–E | -2.00 to +1.15 pp to annual P2–P8, half in P9 | $321.68 / $360.98 | Apple's November Creator Studio feature expansion with unchanged $129 annual price and $295/free DaVinci options increase pressure. Avid Pro Tools lists $299 and $599 tiers, supporting specialist premiums. Reduced annual growth 0.40 pp in B/D P2–P8, 0.20 in P9, and kept A/C/E. |
| N4 | R&D expense A–E | -1.90 to +2.20 pp of sales | $363.45 / $325.32 | Avid FY20–FY22 R&D 16%, Intuit FY26 15.7%, DocuSign 20.7%. Adobe hosting/training and competitive redevelopment can keep the ratio above mature analogues. Kept. |
| N5 | Terminal revenue growth A–E | 2.50%–4.04% | $324.76 / $360.15 | CBO 1.8% real potential growth through 2036 and Fed long-run 2.0% inflation anchor support upper side. BLS 2025–35 projections decline in U.S. graphics design jobs while adjacent film/video grows. Kept 3.50% for mature mix. |

Sources
- Avid FY2022 proxy, Executive Summary, 2022 highlights. https://www.sec.gov/Archives/edgar/data/896841/000089684123000045/avid-20230418.htm
- Avid FY2022 Form 10-K, Item 1 Research and Development and MD&A. https://www.sec.gov/Archives/edgar/data/896841/000089684123000019/avid-20221231.htm
- Getty Images creditor materials, SEC Exhibit 99.1, purchasing customers and restructuring catalysts. https://www.sec.gov/Archives/edgar/data/1898496/000121390026111193/ea030922501ex99-1.htm
- Intuit FY2026 Form 10-K, MD&A and Consolidated Statement of Operations. https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm
- Docusign FY2026 Form 10-K, Consolidated Statements of Operations, p. 64. https://www.sec.gov/Archives/edgar/data/1261333/000126133326000021/docu-20260131.htm
- Apple October 27 Creator Studio release, features and Pricing and Availability. https://www.apple.com/newsroom/2026/10/apple-creator-studio-adds-powerful-new-ai-features-and-even-more-creative-tools/
- Blackmagic Resolve Edit, purchase and download prices. https://www.blackmagicdesign.com/products/davinciresolve/edit
- Avid Pro Tools, Studio and Ultimate tiers. https://www.avid.com/pro-tools
- CBO February 2026 Budget and Economic Outlook, Ch. 2, growth of real potential GDP and GDP. https://www.cbo.gov/publication/62105/
- BLS Occupational Outlook Handbook, Job Outlook for Graphic Designers and Film and Video Editors and Camera Operators. https://www.bls.gov/ooh/Arts-and-Design/graphic-designers.htm https://www.bls.gov/ooh/media-and-communication/film-and-video-editors-and-camera-operators.htm

