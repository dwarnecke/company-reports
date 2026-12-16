# Final evidence and range tests

Source retrieval December 15, 2026. See 02-model-evidence-tests.md for pre-registered raise/lower conditions. 02-model-dcf.ps1 reruns both endpoints and generates 02-model-assumption-ranges.csv. The five top inputs remained the same after revisions.

| ID | Assumption, A/B/C | Base and range | Weighted value at low / high | Evidence and disposition |
|---|---|---|---:|---|
| N1 | P3 core-unit adjustment | 0, -15 to +3.5 points | 217.54 / 258.15 | Federal Reserve October 2026 SLOOS C&I reported large/middle borrower standards steady, tightening for small firms and some respondents linking weaker demand to plant and equipment. BEA real industrial equipment 2019 253.167, 2020 231.744 and 2008 210.504, 2009 164.391, establishing two risk amplitudes. Keep ordinary P3 and leave deeper credit shock conditional. |
| N2 | Terminal nominal g | 3.5%, 2.5%–4.2% | 232.72 / 266.73 | CBO February 2026, Chapter 2 and Table 2-3, ~1.8% real potential growth in 2031–36 and 2% PCE. BEA industrial investment and Fed December SEP corroborate range. Keep 3.5%. |
| N3 | P10 shared cost burden, ramped from P1 | -0.8 points, -2.0 to +1.6 | 238.98 / 273.31 | Rockwell Q2 FY24 Prepared Remarks pp. 10–11 split around $100m savings into temporary and structural and anticipate $60m restructuring. Emerson FY26 Form 10-K Item 7 software/systems margin bridges show renewal timing, volume/pricing, and reduced intangible amortization. Increase through-cycle cost allowance from zero to 0.8 points of sales. |
| N4 | Post-P4 volume for Devices, hardware and projects | -0.75 points, -2 to +1.5 | 240.15 / 270.40 | BEA annual real industrial equipment 224.929bn in 2016 and 268.783bn in 2025, CAGR about 2%. AMT September 2026 USMTO full report p. 2 has very strong machinery orders, but trade-show concentration and dollar/volume differences. Emerson 10-K Item 7 final control 2% underlying sales. Lower recurring long-range core-volume curve, retain relative spacing. |
| N5 | Paid-site growth adjustment after P4 | 0 points, -3 to +3 | 243.64 / 258.06 | PTC FY26 10-K Item 7 ARR +10% CC excluding the two divested businesses, recurring revenue -1% CC. Schneider Q1 2026 report p. 2 AVEVA ARR +12% with existing-customer upsell and new logos and a subscription transition, Industrial Automation field service low single digits. Keep case-specific site curves. |

- N1 Federal Reserve https://www.federalreserve.gov/data/sloos/sloos-202610.htm, and BEA/FRED https://fred.stlouisfed.org/data/A680RX1A020NBEA.
- N2 CBO https://www.cbo.gov/publication/62105 and Fed projections table 1 https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm.
- N3 Rockwell https://www.rockwellautomation.com/content/dam/rockwell-automation/documents/pdf/company/about-us/ir/2024/ROK%20Prepared%20Remarks%20Q2%20FY24%20Final.pdf and Emerson https://www.sec.gov/Archives/edgar/data/32604/000003260426000054/emr-20260930.htm.
- N4 AMT https://assets.ctfassets.net/9izvyg3pqx53/6jkldoF7uw78JEm29ct5WI/bb443001f1c121a6fd843891fb2620fb/USMTO_PR_November_2026.pdf.
- N5 PTC https://www.sec.gov/Archives/edgar/data/857005/000119312526470217/ptc-20260930.htm and Schneider https://www.se.com/ww/en/assets/pdf/release-q1-revenues-2026.

On final accounting and capex inputs, before N3 and N4, per-share A/B/C 252.89 / 370.72 / 145.03, weighted 264.72. N3 only 245.25 / 360.40 / 140.07, weighted 256.86. Both changes A/B/C 239.00 / 351.53 / 136.72, weighted 250.42. D stays zero.

| ID | P10 margin | Moat past P10 | R | NOPAT reinvested |
|---|---:|---|---:|---:|
| A | 22.70% | M1 | 15.00% | 23.33% |
| B | 25.60% | M1 | 15.00% | 23.33% |
| C | 18.66% | None | 9.46% | 37.00% |
