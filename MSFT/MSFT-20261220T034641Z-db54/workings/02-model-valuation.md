# Microsoft valuation tables

December 19, 2026 Central time. USD billions except share prices, rates and shares. r = 0.0498 + 0.0462 = 0.0960, g = 0.0325, shares = 7.446194552 billion, L = 0.211955894123597. Common excess assets $69.460 plus the case-specific marked OpenAI stake. See `02-model-assumptions.md` for evidence and measurement limitations.

| ID | Terminal EBIT | NOPAT | Net income | Net investment | New borrowing | Owner CF | Terminal value | PV of periods | PV of terminal | Excess assets |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 754.3 | 595.9 | 585.1 | 143.5 | 30.4 | 472.1 | 7434.3 | 1742.2 | 1188.6 | 196.6 |
| B | 1390.5 | 1098.5 | 1079.2 | 230.3 | 48.8 | 897.7 | 14137.3 | 2311.0 | 2260.2 | 196.6 |
| C | 241.4 | 190.7 | 183.4 | 51.6 | 10.9 | 142.7 | 2247.5 | 661.3 | 898.7 | 150.8 |
| D | 245.0 | 193.5 | 185.4 | 54.7 | 11.6 | 142.3 | 2241.5 | 587.1 | 896.2 | 186.4 |
| E | 646.9 | 511.1 | 501.3 | 125.8 | 26.7 | 402.2 | 6333.3 | 1584.9 | 1012.6 | 77.1 |
| F | 192.4 | 152.0 | 144.1 | 51.5 | 10.9 | 103.6 | 1630.9 | 502.5 | 652.1 | 176.2 |
| G | 666.1 | 526.3 | 513.8 | 134.7 | 28.5 | 407.6 | 6419.5 | 1466.9 | 1026.3 | 182.6 |

H year-four gross realizations $237, priority and administration claims $282, unfloored residual −$45, PV −$31.19 or −$4.19 per share. Equity value after floor $0.00.

| ID | Last year and EBIT margin | Margin basis | Moat beyond it | R and g/R | Benchmark |
|---|---|---|---|---|---|
| A | P20, 45.7% | Legacy cloud, retained suite pricing and cheaper replacement | M1, M3 and M4 | 13.5%, 24.1% | Adobe return and AWS margin, reduced for Microsoft’s blended capital intensity |
| B | P20, 44.1% | Paid workflows spread overhead and use a common estate, with inference costs retained | M1 and M4 | 15.5%, 21.0% | Adobe return and AWS margin, plus Salesforce subscription margin evidence |
| C | P10, 38.5% | Fewer uneconomic deployments and a repriced infrastructure mix | M1 and M4 | 12.0%, 27.1% | Adobe return and AWS margin, discounted for weaker compute yields |
| D | P10, 32.2% | Renewal discounts and compliance persist alongside embedded workflows | Residual M1 and M4 | 11.5%, 28.3% | Adobe and AWS benchmarks, with smaller sustainable commercial advantage |
| E | P20, 46.9% | Refilled fleets and less low-margin lab mix, after credit and deployment loss | M1, M3 and M4 | 13.2%, 24.6% | Adobe and AWS benchmarks, adjusted for redeployment and credit conditions |
| F | P10, 29.9% | Lower suite yields and expensive third-party distribution | No materially sized durable moat | 9.6%, 33.9% | None |
| G | P20, 41.5% | Grid throughput recovers, with continuing commissioning and power costs | M1, M3 and M4 | 12.7%, 25.6% | Adobe and AWS benchmarks, adjusted for physical capacity costs |

| ID | −100 bp | +100 bp | No new borrowing | Peak margin and ratios |
|---|---:|---:|---:|---:|
| A | 514.01 | 352.58 | 403.55 | 425.48 |
| B | 809.25 | 521.01 | 611.36 | 644.74 |
| C | 270.91 | 199.76 | 218.48 | 158.32 |
| D | 264.92 | 194.69 | 210.32 | 180.58 |
| E | 440.34 | 300.80 | 346.44 | 365.07 |
| F | 203.58 | 159.37 | 166.13 | 144.17 |
| G | 439.76 | 301.85 | 343.83 | 363.93 |
| H | 0.00 | 0.00 | 0.00 | 0.00 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Enterprise Cloud Migration | 0.35 | 419.99 |
| B | Paid Agent Workflows | 0.20 | 640.30 |
| C | AI Capacity Glut | 0.15 | 229.75 |
| D | Forced Licensing Parity | 0.10 | 224.24 |
| E | Lab Credit Break | 0.07 | 359.18 |
| F | Agent Platform Bypass | 0.07 | 178.73 |
| G | Power Connection Delays | 0.05 | 359.36 |
| H | Corporate Debt Restructuring | 0.01 | 0.00 |
| | Probability-weighted | 1.00 | **387.56** |

Holding the first peak through the horizon preserves that year's capex, depreciation and working-capital ratios. In C/D/F the peak is in P1 with disproportionately high capex, so the sensitivity lowers value. The constant-dollar compute replacement check (`-FlatComputeCost`) gives weighted $267.13 with unchanged revenue, probabilities and rate. It is a diagnostic of the fleet efficiency assumption.
