# 02 · Model conclusions · KLAR

**December 19, 2026 model value $16.91 per NYSE ordinary share.** Weighted on unrounded values, $16.9084. Operating case probabilities carry forward from research. The separate PriceRunner event is weighted 0.65 for material recovery and 0.35 for no material recovery in each operating path. Inclusion of that claim changes the conditional portfolio from $16.45 to $17.16. Its weighted contribution is about $0.46. Its appeal result and allocation are unverified.

| ID | Last period and operating margin | Basis | Moat beyond forecast | Return on new capital | Benchmark |
|---|---|---|---|---:|---|
| A | P10, 13.52% | Seasoned installment economics, resilient checkout and gradual scale across expenses. | European deposit franchise against capital-market-dependent specialists. | 11.00% | Synchrony reported FY23–25 ROE of 16.4–22.5%. Allow a modest 140 bp premium to r for Klarna. |
| B | P20, 17.66% | Direct card and membership monetization, funded term credit and higher spend for servicing and rewards. | European deposit franchise continues. | 11.00% | Same. No terminal shareholder return premium attributed to the card itself. |
| C | P10, 8.21% | Some cost and retention discipline offsets expensive deposits. | Funding advantage no longer persists. | 9.60% | None at r. |
| D | P10, 5.69% | Lower margin on platform volume and a smaller direct cost base. | Deposit access remains, but net benefits accrue substantially to gatekeepers and incremental group returns converge. | 9.60% | None at r. |
| E | P10, 9.58% | Lower credit losses and savings from exiting affected lines offset tighter economics. | Deposit capability remains subject to enforcement. No material incremental group return premium assumed. | 9.60% | None at r. |

| ID | Name | Probability | USD per share |
|---|---|---:|---:|
| A | Merchant Led Growth | 0.45 | 14.52 |
| B | Everyday Card Adoption | 0.25 | 37.64 |
| C | Deposit Advantage Erodes | 0.15 | 4.88 |
| D | Gatekeeper Capture | 0.10 | 0.81 |
| E | Credit Rule Reset | 0.03 | 5.08 |
| F | Funding Led Resolution | 0.02 | 0.00 |
| L0 | Claim Fails | 0.35 conditional | 16.45 conditional portfolio |
| L1 | Material Claim Recovery | 0.65 conditional | 17.16 conditional portfolio |
| | Weighted value | 1.00 operating | 16.91 |

Model A–E P5/P10 sizes in billions are 6.85/10.19, 9.50/17.16, 5.48/7.37, 4.45/5.60 and 4.82/6.49. Every anchor is within 25% of its research counterpart. No reset to research sizes or probabilities. F has 15,171.36 of realizable proceeds versus 16,896 of senior and junior priority claims and costs at year 2. Unfloored expected present value is -1,254.22, or -3.25 per share. The two conditional F branches both floor to zero. D year-three voluntary runoff stress gives 312 at the decision date compared with 602.08 for a continuation after exits and cost reductions before the legal asset. Continued operating losses are limited by that resizing. D has $32m present value of finite post-P10 NOL utilization.

The main, conditional branch and stress calculations ran successfully in PowerShell. The code verifies the annual consolidated accounting balance, the common equity roll-forward, and the probability-weighting identity. The annual operating schedule forecasts 10 periods for A/C/D/E and 20 for B.
