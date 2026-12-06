# INTU model — 24 November 2026

All monetary figures are USD millions except per-share amounts. **[S]** sourced, **[D]** derived, **[J]** judgment. All sources were retrieved on 24 November 2026. Calculations use `[decimal]` arithmetic and repeated-multiplication discount factors in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/INTU/INTU-20261124T201954Z-6370/workings/03-model-dcf.ps1:1); the two-year 10% test produced the expected factor of 1.2100.

**Constants —** `r = 9.3300% = 4.9200%` nominal 10-year Treasury par yield dated 23 November 2026 [S] + `4.4100%` implied U.S. equity-risk premium dated 1 November 2026, trailing 12 months with adjusted payout [S]; valuation date `24 November 2026`; diluted shares `265.015 million` [D]; excess assets `$8,159.6 million` [D/J]; latest financing-debt share `L = 30.4802%` [D]; units are USD millions except per share. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve, 23 November 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); [Intuit, Q1 FY2027 Form 10-Q, cover p. 2, balance sheet p. 6, Note 1 p. 11 and liquidity pp. 42–43](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm).

Periods end on 24 November of 2027 through 2036. Cash is assumed received at each period end. `ΔWC` is a cash use when positive. SBC is a memorandum line already included in operating costs and is never added back. Operating assets equal operating working capital plus long-term operating assets; they equal debt plus operating equity exactly in the unrounded model.

## Outcome A — Agentic control

### Income schedule

| P | GBS | Consumer | Mailchimp | Revenue | EBIT margin | EBIT | Interest | Tax | Net income to common | SBC included |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,696.4 | 9,102.1 | 210.2 | 23,008.7 | 31.0% | 7,132.7 | 297.6 | 1,640.4 | 5,194.7 | 1,955.7 |
| 2 | 15,477.0 | 9,921.3 | 0.0 | 25,398.3 | 32.0% | 8,127.4 | 299.4 | 1,878.7 | 5,949.3 | 2,031.9 |
| 3 | 17,334.2 | 10,764.6 | 0.0 | 28,098.8 | 33.0% | 9,272.6 | 302.0 | 2,152.9 | 6,817.7 | 2,107.4 |
| 4 | 19,241.0 | 11,625.8 | 0.0 | 30,866.7 | 34.0% | 10,494.7 | 305.3 | 2,445.4 | 7,743.9 | 2,160.7 |
| 5 | 21,165.1 | 12,497.7 | 0.0 | 33,662.8 | 34.5% | 11,613.7 | 309.3 | 2,713.0 | 8,591.3 | 2,188.1 |
| 6 | 23,069.9 | 13,372.5 | 0.0 | 36,442.5 | 34.5% | 12,572.7 | 314.0 | 2,942.1 | 9,316.6 | 2,295.9 |
| 7 | 24,915.5 | 14,241.8 | 0.0 | 39,157.3 | 34.3% | 13,430.9 | 318.4 | 3,147.0 | 9,965.6 | 2,427.8 |
| 8 | 26,659.6 | 15,096.3 | 0.0 | 41,755.9 | 34.2% | 14,280.5 | 322.8 | 3,349.8 | 10,607.8 | 2,547.1 |
| 9 | 28,259.2 | 15,881.3 | 0.0 | 44,140.5 | 34.1% | 15,051.9 | 326.7 | 3,534.0 | 11,191.1 | 2,648.4 |
| 10 | 29,728.7 | 16,595.9 | 0.0 | 46,324.6 | 34.0% | 15,750.4 | 330.5 | 3,700.8 | 11,719.1 | 2,779.5 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvest. | Net invest. | Net borrowing | Owner CF | PV owner CF | Op. WC | LT op. assets | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 690.3 | 345.1 | 118.0 | 345.1 | 118.0 | 36.0 | 5,112.6 | 4,676.3 | 1,150.4 | 14,995.0 | 5,988.0 | 10,157.5 |
| 2 | 736.5 | 406.4 | 119.5 | 381.0 | 170.3 | 51.9 | 5,830.9 | 4,878.2 | 1,269.9 | 15,045.8 | 6,039.9 | 10,275.8 |
| 3 | 786.8 | 449.6 | 135.0 | 421.5 | 219.3 | 66.9 | 6,665.2 | 5,100.3 | 1,404.9 | 15,130.1 | 6,106.7 | 10,428.3 |
| 4 | 833.4 | 493.9 | 138.4 | 463.0 | 261.9 | 79.8 | 7,561.9 | 5,292.6 | 1,543.3 | 15,253.6 | 6,186.5 | 10,610.4 |
| 5 | 875.2 | 538.6 | 139.8 | 504.9 | 308.1 | 93.9 | 8,377.1 | 5,362.9 | 1,683.1 | 15,421.9 | 6,280.5 | 10,824.6 |
| 6 | 911.1 | 546.6 | 139.0 | 510.2 | 284.8 | 86.8 | 9,118.6 | 5,339.4 | 1,822.1 | 15,567.6 | 6,367.3 | 11,022.5 |
| 7 | 939.8 | 587.4 | 135.7 | 509.0 | 292.4 | 89.1 | 9,762.3 | 5,228.5 | 1,957.9 | 15,724.3 | 6,456.4 | 11,225.8 |
| 8 | 960.4 | 584.6 | 129.9 | 501.1 | 255.2 | 77.8 | 10,430.4 | 5,109.6 | 2,087.8 | 15,849.5 | 6,534.2 | 11,403.2 |
| 9 | 971.1 | 618.0 | 119.2 | 485.5 | 251.7 | 76.7 | 11,016.2 | 4,936.0 | 2,207.0 | 15,982.0 | 6,610.9 | 11,578.1 |
| 10 | 926.5 | 602.2 | 109.2 | 463.2 | 248.2 | 75.6 | 11,546.5 | 4,732.1 | 2,316.2 | 16,120.9 | 6,686.5 | 11,750.7 |

Period-10 revenue growth is 4.95%, within 1.45 percentage points of `g`. Period 11 has revenue $47,946.0, EBIT $16,301.6, interest $334.3, net income $12,135.1 and NOPAT $12,389.2. With `R = 18.00%`, reinvestment is 19.44% of NOPAT, or $2,409.0; borrowing is $734.3 and owner cash flow is $10,460.4. Terminal value is $179,423.8.

Forecast owner-cash-flow PV is $50,656.0; terminal-value PV is $73,533.7; excess assets are $8,159.6. Equity value is therefore $132,349.3, or **$499.40 per share**, unfloored and floored.

## Outcome B — Workflow incumbent

### Income schedule

| P | GBS | Consumer | Mailchimp | Revenue | EBIT margin | EBIT | Interest | Tax | Net income to common | SBC included |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,529.7 | 8,961.5 | 210.2 | 22,701.4 | 30.5% | 6,923.9 | 297.6 | 1,590.3 | 5,036.0 | 1,929.6 |
| 2 | 14,747.4 | 9,320.0 | 0.0 | 24,067.4 | 31.0% | 7,460.9 | 296.7 | 1,719.4 | 5,444.7 | 1,973.5 |
| 3 | 16,000.9 | 9,692.7 | 0.0 | 25,693.7 | 31.2% | 8,016.4 | 295.6 | 1,853.0 | 5,867.8 | 2,055.5 |
| 4 | 17,281.0 | 10,080.5 | 0.0 | 27,361.5 | 31.3% | 8,564.1 | 295.3 | 1,984.5 | 6,284.4 | 2,134.2 |
| 5 | 18,577.1 | 10,463.5 | 0.0 | 29,040.6 | 31.3% | 9,089.7 | 295.3 | 2,110.7 | 6,683.8 | 2,178.0 |
| 6 | 19,877.5 | 10,861.1 | 0.0 | 30,738.6 | 31.2% | 9,590.5 | 295.7 | 2,230.7 | 7,064.0 | 2,243.9 |
| 7 | 21,169.5 | 11,263.0 | 0.0 | 32,432.5 | 31.1% | 10,086.5 | 296.0 | 2,349.7 | 7,440.8 | 2,302.7 |
| 8 | 22,439.7 | 11,668.5 | 0.0 | 34,108.2 | 31.0% | 10,573.5 | 296.3 | 2,466.5 | 7,810.7 | 2,353.5 |
| 9 | 23,629.0 | 12,076.9 | 0.0 | 35,705.9 | 30.5% | 10,890.3 | 296.6 | 2,542.5 | 8,051.2 | 2,392.3 |
| 10 | 24,692.3 | 12,499.5 | 0.0 | 37,191.9 | 30.0% | 11,157.6 | 296.7 | 2,606.6 | 8,254.3 | 2,417.5 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvest. | Net invest. | Net borrowing | Owner CF | PV owner CF | Op. WC | LT op. assets | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 681.0 | 295.1 | 102.7 | 227.0 | -56.2 | -17.1 | 5,075.1 | 4,642.0 | 1,135.1 | 14,836.1 | 5,934.9 | 10,036.3 |
| 2 | 698.0 | 312.9 | 68.3 | 240.7 | -76.1 | -23.2 | 5,497.7 | 4,599.4 | 1,203.4 | 14,691.7 | 5,911.7 | 9,983.4 |
| 3 | 719.4 | 359.7 | 81.3 | 256.9 | -21.5 | -6.5 | 5,882.8 | 4,501.6 | 1,284.7 | 14,588.9 | 5,905.1 | 9,968.5 |
| 4 | 738.8 | 383.1 | 83.4 | 273.6 | 1.3 | 0.4 | 6,283.4 | 4,397.9 | 1,368.1 | 14,506.8 | 5,905.5 | 9,969.4 |
| 5 | 755.1 | 406.6 | 84.0 | 290.4 | 25.9 | 7.9 | 6,665.8 | 4,267.3 | 1,452.0 | 14,448.7 | 5,913.4 | 9,987.4 |
| 6 | 768.5 | 430.3 | 84.9 | 276.6 | 23.4 | 7.1 | 7,047.8 | 4,126.8 | 1,536.9 | 14,387.3 | 5,920.5 | 10,003.7 |
| 7 | 778.4 | 437.8 | 84.7 | 275.7 | 19.8 | 6.0 | 7,427.0 | 3,977.7 | 1,621.6 | 14,322.4 | 5,926.6 | 10,017.4 |
| 8 | 784.5 | 443.4 | 83.8 | 272.9 | 15.6 | 4.7 | 7,799.9 | 3,821.0 | 1,705.4 | 14,254.2 | 5,931.3 | 10,028.3 |
| 9 | 785.5 | 446.3 | 79.9 | 267.8 | 8.5 | 2.6 | 8,045.3 | 3,604.9 | 1,785.3 | 14,182.8 | 5,933.9 | 10,034.2 |
| 10 | 743.8 | 446.3 | 74.3 | 260.3 | 37.1 | 11.3 | 8,228.5 | 3,372.3 | 1,859.6 | 14,145.6 | 5,945.2 | 10,060.0 |

Period-10 revenue growth is 4.16%. Period 11 has revenue $38,493.6, EBIT $11,548.1, interest $297.3, net income $8,550.6 and NOPAT $8,776.5. With `R = 14.00%`, reinvestment is 25.00% of NOPAT, or $2,194.1; borrowing is $668.8 and owner cash flow is $7,025.3. Terminal value is $120,501.9.

Forecast owner-cash-flow PV is $41,310.8; terminal-value PV is $49,385.6; excess assets are $8,159.6. Equity value is $98,856.0, or **$373.02 per share**, unfloored and floored.

## Outcome C — Open unbundling

### Income schedule

| P | GBS | Consumer | Mailchimp | Revenue | EBIT margin | EBIT | Interest | Tax | Net income to common | SBC included |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,321.4 | 8,792.8 | 210.2 | 22,324.3 | 27.0% | 6,027.6 | 297.6 | 1,375.2 | 4,354.8 | 2,009.2 |
| 2 | 13,587.8 | 8,441.0 | 0.0 | 22,028.8 | 25.0% | 5,507.2 | 295.5 | 1,250.8 | 3,960.9 | 1,982.6 |
| 3 | 13,723.7 | 8,019.0 | 0.0 | 21,742.7 | 23.0% | 5,000.8 | 291.9 | 1,130.1 | 3,578.8 | 1,956.8 |
| 4 | 13,723.7 | 7,698.2 | 0.0 | 21,421.9 | 21.0% | 4,498.6 | 288.4 | 1,010.5 | 3,199.8 | 1,928.0 |
| 5 | 13,860.9 | 7,544.3 | 0.0 | 21,405.2 | 19.0% | 4,067.0 | 285.2 | 907.6 | 2,874.2 | 1,926.5 |
| 6 | 14,138.1 | 7,544.3 | 0.0 | 21,682.4 | 18.5% | 4,011.2 | 282.6 | 894.9 | 2,833.8 | 1,908.1 |
| 7 | 14,491.6 | 7,619.7 | 0.0 | 22,111.3 | 19.0% | 4,201.1 | 280.1 | 941.0 | 2,980.0 | 1,901.6 |
| 8 | 14,926.3 | 7,772.1 | 0.0 | 22,698.4 | 19.3% | 4,380.8 | 277.9 | 984.7 | 3,118.2 | 1,906.7 |
| 9 | 15,374.1 | 7,927.5 | 0.0 | 23,301.7 | 19.7% | 4,590.4 | 275.9 | 1,035.5 | 3,279.0 | 1,910.7 |
| 10 | 15,835.3 | 8,086.1 | 0.0 | 23,921.4 | 20.0% | 4,784.3 | 274.1 | 1,082.4 | 3,427.7 | 1,913.7 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvest. | Net invest. | Net borrowing | Owner CF | PV owner CF | Op. WC | LT op. assets | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 669.7 | 267.9 | 83.8 | 178.6 | -139.4 | -42.5 | 4,451.7 | 4,071.8 | 1,116.2 | 14,771.8 | 5,909.5 | 9,978.5 |
| 2 | 638.8 | 242.3 | -14.8 | 176.2 | -235.1 | -71.6 | 4,124.3 | 3,450.4 | 1,101.4 | 14,551.5 | 5,837.9 | 9,815.1 |
| 3 | 608.8 | 217.4 | -14.3 | 173.9 | -231.7 | -70.6 | 3,739.9 | 2,861.8 | 1,087.1 | 14,334.0 | 5,767.2 | 9,654.0 |
| 4 | 578.4 | 214.2 | -16.0 | 171.4 | -208.8 | -63.7 | 3,345.0 | 2,341.2 | 1,071.1 | 14,141.2 | 5,703.6 | 9,508.8 |
| 5 | 556.5 | 214.1 | -0.8 | 171.2 | -172.1 | -52.4 | 2,993.8 | 1,916.6 | 1,070.3 | 13,970.0 | 5,651.1 | 9,389.1 |
| 6 | 542.1 | 216.8 | 13.9 | 151.8 | -159.6 | -48.6 | 2,944.8 | 1,724.3 | 1,084.1 | 13,796.5 | 5,602.5 | 9,278.2 |
| 7 | 530.7 | 221.1 | 21.4 | 143.7 | -144.4 | -44.0 | 3,080.4 | 1,649.8 | 1,105.6 | 13,630.7 | 5,558.5 | 9,177.8 |
| 8 | 522.1 | 227.0 | 29.4 | 136.2 | -129.5 | -39.5 | 3,208.2 | 1,571.6 | 1,134.9 | 13,471.8 | 5,519.0 | 9,087.8 |
| 9 | 512.6 | 233.0 | 30.2 | 128.2 | -121.3 | -37.0 | 3,363.3 | 1,507.0 | 1,165.1 | 13,320.4 | 5,482.0 | 9,003.4 |
| 10 | 478.4 | 239.2 | 31.0 | 119.6 | -88.6 | -27.0 | 3,489.4 | 1,430.0 | 1,196.1 | 13,200.8 | 5,455.0 | 8,941.8 |

Period-10 revenue growth is 2.66%. Period 11 has revenue $24,758.7, EBIT $4,951.7, interest $272.7, net income $3,556.0 and NOPAT $3,763.3. With no terminal moat, `R = r = 9.33%`; reinvestment is 37.51% of NOPAT, or $1,411.7. Borrowing is $430.3 and owner cash flow is $2,574.6. Terminal value is $44,161.0.

Forecast owner-cash-flow PV is $22,524.6; terminal-value PV is $18,098.6; excess assets are $8,159.6. Equity value is $48,782.8, or **$184.08 per share**, unfloored and floored.

## Outcome D — Trust rupture

### Income schedule

| P | GBS | Consumer | Mailchimp | Revenue | EBIT margin | EBIT | Interest | Tax | Net income to common | SBC included |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 11,500.0 | 7,500.0 | 210.2 | 19,210.2 | 10.0% | 1,921.0 | 386.9 | 368.2 | 1,165.9 | 1,921.0 |
| 2 | 9,775.0 | 6,000.0 | 0.0 | 15,775.0 | 5.0% | 788.8 | 386.9 | 96.4 | 305.4 | 1,735.3 |
| 3 | 9,286.3 | 5,520.0 | 0.0 | 14,806.3 | 8.0% | 1,184.5 | 386.9 | 191.4 | 606.2 | 1,480.6 |
| 4 | 9,286.3 | 5,409.6 | 0.0 | 14,695.9 | 11.0% | 1,616.5 | 386.9 | 295.1 | 934.5 | 1,396.1 |
| 5 | 9,472.0 | 5,463.7 | 0.0 | 14,935.7 | 13.0% | 1,941.6 | 386.9 | 373.1 | 1,181.6 | 1,344.2 |
| 6 | 9,756.1 | 5,573.0 | 0.0 | 15,329.1 | 14.0% | 2,146.1 | 386.9 | 422.2 | 1,337.0 | 1,303.0 |
| 7 | 10,048.8 | 5,712.3 | 0.0 | 15,761.1 | 14.5% | 2,285.4 | 386.9 | 455.6 | 1,442.8 | 1,260.9 |
| 8 | 10,350.3 | 5,855.1 | 0.0 | 16,205.4 | 15.0% | 2,430.8 | 386.9 | 490.5 | 1,553.4 | 1,264.0 |
| 9 | 10,660.8 | 6,001.5 | 0.0 | 16,662.3 | 15.0% | 2,499.3 | 386.9 | 507.0 | 1,605.5 | 1,266.3 |
| 10 | 10,980.6 | 6,151.5 | 0.0 | 17,132.1 | 15.0% | 2,569.8 | 386.9 | 523.9 | 1,659.0 | 1,284.9 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvest. | Net invest. | Net borrowing | Owner CF | PV owner CF | Op. WC | LT op. assets | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 576.3 | 192.1 | 888.6 | 96.1 | 600.5 | 0.0 | 565.5 | 517.2 | 1,921.0 | 14,706.8 | 5,952.0 | 10,675.9 |
| 2 | 473.3 | 126.2 | -343.5 | 78.9 | -611.7 | 0.0 | 917.1 | 767.3 | 1,577.5 | 14,438.7 | 5,952.0 | 10,064.2 |
| 3 | 429.4 | 118.5 | -96.9 | 74.0 | -333.8 | 0.0 | 940.0 | 719.3 | 1,480.6 | 14,201.8 | 5,952.0 | 9,730.4 |
| 4 | 411.5 | 132.3 | -11.0 | 73.5 | -216.8 | 0.0 | 1,151.3 | 805.8 | 1,469.6 | 13,996.0 | 5,952.0 | 9,513.6 |
| 5 | 403.3 | 149.4 | 24.0 | 74.7 | -155.2 | 0.0 | 1,336.9 | 855.8 | 1,493.6 | 13,816.8 | 5,952.0 | 9,358.4 |
| 6 | 398.6 | 153.3 | -113.9 | 76.6 | -282.6 | 0.0 | 1,619.6 | 948.3 | 1,379.6 | 13,648.2 | 5,952.0 | 9,075.8 |
| 7 | 394.0 | 157.6 | -118.7 | 78.8 | -276.3 | 0.0 | 1,719.2 | 920.8 | 1,260.9 | 13,490.6 | 5,952.0 | 8,799.5 |
| 8 | 388.9 | 162.1 | -126.5 | 81.0 | -272.4 | 0.0 | 1,825.7 | 894.4 | 1,134.4 | 13,344.7 | 5,952.0 | 8,527.1 |
| 9 | 366.6 | 166.6 | -134.6 | 83.3 | -251.3 | 0.0 | 1,856.7 | 832.0 | 999.7 | 13,228.1 | 5,952.0 | 8,275.8 |
| 10 | 342.6 | 171.3 | -143.1 | 85.7 | -228.8 | 0.0 | 1,887.8 | 773.7 | 856.6 | 13,142.4 | 5,952.0 | 8,047.0 |

Period-10 revenue growth is 2.82%. Period 11 has revenue $17,731.8, EBIT $2,659.8, interest $386.9, net income $1,727.4 and NOPAT $2,021.4. With no terminal moat, `R = r = 9.33%`; reinvestment is 37.51% of NOPAT, or $758.3. No new borrowing is available, so owner cash flow is $969.1. Terminal value is $16,622.4.

Forecast owner-cash-flow PV is $8,034.5; terminal-value PV is $6,812.4; excess assets are $8,159.6. Equity value is $23,006.6, or **$86.81 per share**, unfloored and floored.

## Outcome E — Distress reset

This is a recovery valuation, not a going-concern DCF. Customer funds and their equal payable are excluded. SPV debt is netted against the associated loan assets. Goodwill and acquired intangibles receive no recovery.

| Recovery source | Input and recovery assumption | Recovery |
|---|---|---:|
| Cash, investments and net Mailchimp consideration | $5,692 + $3,500 [D/J] | 9,192.0 |
| Accounts receivable | $612 × 90% [J] | 550.8 |
| Loan assets net of SPV funding | ($1,566 + $92 − $970) × 80% [D/J] | 550.4 |
| Property and equipment | $1,054 × 50% [J] | 527.0 |
| Other separable operating assets | ($33 + $714 + $168 + $772) × 20% [J] | 337.4 |
| **Gross recovery** |  | **11,157.6** |

| Claim | Amount |
|---|---:|
| Financing debt | 5,952.0 |
| Operating current claims, excluding financing debt and customer funds | 3,500.0 |
| Deferred-tax liabilities | 286.0 |
| Operating-lease claims | 789.0 |
| Other long-term obligations | 320.0 |
| Restructuring and customer claims [J] | 2,500.0 |
| **Total claims** | **13,347.0** |

Unfloored common equity is negative $2,189.4 million, or **negative $8.26 per share**. The floored value is **$0.00**. The result remains zero despite assuming receipt of net Mailchimp consideration, making it a relatively generous recovery case.

Balance-sheet inputs come from Intuit’s [Q1 FY2027 Form 10-Q, balance sheet p. 6, Notes 3, 4, 6 and 8, pp. 15–22](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm).

## Material assumptions

### Forecast vectors

All percentages below are judgments unless identified otherwise.

| Driver | A | B | C | D | Evidence |
|---|---|---|---|---|---|
| Period-1 construction | FY27 midpoint blended 249/365 with FY28 at GBS +14%, Consumer +9%; two months Mailchimp | Same, using +10% and +4% | Same, using +5% and −2% | Direct $11,500 GBS and $7,500 Consumer after an early trust event | FY2027 guidance midpoints are GBS $13,113, Consumer $8,849, Mailchimp $1,261; total revenue $23,223 and GAAP operating income $7,449. [Intuit Q1 release, pp. 1–2 and Table E p. 13](https://investors.intuit.com/_assets/_53abfe4db2892907ae9461888a527033/intuit/news/2026-11-19_Intuit_Reports_First_Quarter_Results_and_Enters_1331.pdf). |
| GBS growth, P2–P10 | 13, 12, 11, 10, 9, 8, 7, 6, 5.2% | 9, 8.5, 8, 7.5, 7, 6.5, 6, 5.3, 4.5% | 2, 1, 0, 1, 2, 2.5, 3, 3, 3% | −15, −5, 0, 2, then 3% annually | A assumes the action-feedback moat forms; B retains workflow captivity; C assumes unbundling; D assumes abrupt withdrawals. Intuit’s early connector evidence and limits are in its [Q1 FY27 earnings script, pp. 2–12](https://investors.intuit.com/_assets/_690fe507d2c156d4f7b81644fe8d51d5/intuit/db/946/10425/webcast_transcript/Q1_FY27_Earnings_Script.pdf). Xero demonstrates a replicable competing agent and payments architecture in its [H1 FY27 Interim Report, pp. 3–5](https://brandfolder.xero.com/NE531UQB/at/nt6f563sxp6pwtxxt7563f/Interim_Report_H1_FY27.pdf). |
| Consumer growth, P2–P10 | 9, 8.5, 8, 7.5, 7, 6.5, 6, 5.2, 4.5% | 4, 4, 4, 3.8, 3.8, 3.7, 3.6, 3.5, 3.5% | −4, −5, −4, −2, 0, 1, 2, 2, 2% | −20, −8, −2, 1, 2, then 2.5% annually | Intuit cut Credit Karma guidance after AI-led discovery changes while tax price and product experiments remained unproven. [Intuit Q1 FY27 earnings script, pp. 12–15 and 19–24](https://investors.intuit.com/_assets/_690fe507d2c156d4f7b81644fe8d51d5/intuit/db/946/10425/webcast_transcript/Q1_FY27_Earnings_Script.pdf). |
| EBIT margin, P1–P10 | 31, 32, 33, 34, 34.5, 34.5, 34.3, 34.2, 34.1, 34% | 30.5, 31, 31.2, 31.3, 31.3, 31.2, 31.1, 31, 30.5, 30% | 27, 25, 23, 21, 19, 18.5, 19, 19.3, 19.7, 20% | 10, 5, 8, 11, 13, 14, 14.5, then 15% | FY2027 guidance implies 32.08%. A and B are initially below guidance because of divestiture costs and Mailchimp stranded-cost uncertainty. Adobe’s FY2025 GAAP margin was 36.63% [D] from $23,769 revenue and $8,706 operating income. [Adobe FY2025 Form 10-K, statements of income, lines 1531–1559](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm). Salesforce’s FY2026 GAAP margin was 20.1%. [Salesforce FY2026 filing, performance highlights](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000085/crm-20260416.htm). |
| D&A/revenue, P1–P10 | 3.0, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.2, 2.0% | Same as A | Same as A | 3.0, 3.0, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.2, 2.0% | TTM D&A was $849, or 3.87% of revenue [D]. The lower forecast reflects the Mailchimp disposal and amortization runoff. FY2026 amortization was $659 and depreciation $187. [Intuit FY2026 Form 10-K, cash flows pp. 58–59 and acquired-intangible schedule p. 76](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000037/intu-20260731.htm). |
| Capex/revenue, P1–P10 | 1.5, 1.6, 1.6, 1.6, 1.6, 1.5, 1.5, 1.4, 1.4, 1.3% | 1.3, 1.3, 1.4, 1.4, 1.4, 1.4, 1.35, 1.3, 1.25, 1.2% | 1.2, 1.1, then 1.0% | 1.0, 0.8, 0.8, 0.9, then 1.0% | TTM property/equipment purchases were $212, or 0.97% of revenue [D]. FY2024–FY2026 purchases were $191, $84 and $175. [Intuit FY2026 10-K, cash-flow statement pp. 58–59](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000037/intu-20260731.htm). |
| Operating-WC/revenue | 5% throughout | 5% throughout | 5% throughout | 10% P1–P5, then 9, 8, 7, 6 and 5% | The normalized balance includes minimum operating cash. It replaces the volatile TTM $283 cash release with a stable proportional requirement. D holds an additional remediation/liquidity buffer before returning to 5%. [J] |
| Other reinvestment/revenue | 1.5% P1–P5, then 1.4, 1.3, 1.2, 1.1, 1.0% | 1.0% P1–P5, then 0.9, 0.85, 0.8, 0.75, 0.7% | 0.8% P1–P5, then 0.7, 0.65, 0.6, 0.55, 0.5% | 0.5% throughout | Includes capitalized software, tuck-in acquisitions and the loan-book investment not financed through SPVs. FY2026 capitalized software was $46; TTM acquisitions were $126 and TTM net loan-book cash investment was $53 [S/D]. Expensed R&D is not subtracted again because it is already in EBIT. [Intuit FY2026 10-K, cash flows pp. 58–59 and internal-use software Note 1](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000037/intu-20260731.htm). |
| SBC/revenue, memorandum | 8.5% to 6.0% | 8.5% to 6.5% | 9.0% to 8.0% | 10.0%, 11.0%, then 7.5% | TTM SBC was $2,008, or 9.16% of revenue [D]. It remains an operating expense in every period. FY2026 SBC was $2,056. [Intuit FY2026 10-K, Note 13 p. 87](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000037/intu-20260731.htm). |

Period 1 departs most sharply from management guidance in C and D. C assumes competitive erosion begins during the guidance horizon; D assumes the outcome-defining trust event occurs soon after the valuation date. A and B remain close to the guidance run rate but reduce the guided 32.08% margin for partial divestiture, stranded costs and continuing AI investment.

### Common financing, tax and balance-sheet assumptions

| Assumption | Value and coverage | Evidence |
|---|---|---|
| Recurring tax | 24% of positive pretax income in A–D; losses create NOLs before cash tax. No opening NOL is modeled. | Q1’s reported effective rate was 28%, but approximately 24% excluding discrete SBC items; the federal statutory rate was 21%, with state taxes and non-deductible SBC partly offset by R&D and foreign-derived-income benefits. [Intuit Q1 FY2027 10-Q, Note 9 p. 23](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm). |
| Financing debt and `L` | $5,952 carrying value: $6,922 reported debt less $970 SPV facilities. Invested capital is $5,952 debt + $18,235 equity − $4,659.6 existing excess assets = $19,527.4; therefore `L=30.4802%`. | Reported debt principal was $6,970 and carrying debt $6,922. The $970 facilities are non-recourse, secured solely by SPV loan assets. [Intuit Q1 FY2027 10-Q, Note 6 pp. 20–21](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm). |
| Borrowing | A–C borrow or repay `L × net investment`; D receives no new borrowing. Existing debt is refinanced. | Ordinary-course liquidity and an undrawn revolver support A–C. D follows the weigh-stage assumption that financing costs rise and repurchases stop. Negative net investment causes repayment rather than borrowing. |
| Interest | 5.0% of opening financing debt in A–C; 6.5% in D. | Senior-note coupons range from 1.35% to 5.5%, with substantial maturities requiring refinancing. The 6.5% D rate is a judgmental distress spread. [Intuit Q1 FY2027 10-Q, Note 6 pp. 20–21](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm). |
| Excess assets | $5,321 unrestricted current cash/investments + $371 long-term investments − $1,032.4 minimum operating balance + $3,500 net Mailchimp value = $8,159.6. | The reported balances were $5,321 and $371; none of the $5,321 was restricted and 92% was in the U.S. [Intuit Q1 FY2027 10-Q, liquidity pp. 42–43](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm). The 5% minimum balance and $3,500 net sale value are judgments. |
| Mailchimp sale | $3,500 net value versus approximately $3,680 signing-date consideration; two months of Mailchimp revenue in P1 and none thereafter. | Gross consideration was approximately $3,310 cash plus $368 buyer stock, with expected early-calendar-2027 closing subject to conditions. The haircut covers fees, adjustments and buyer-share remeasurement; tax basis is not disclosed. [Intuit Q1 release, p. 1](https://investors.intuit.com/_assets/_53abfe4db2892907ae9461888a527033/intuit/news/2026-11-19_Intuit_Reports_First_Quarter_Results_and_Enters_1331.pdf); [Q1 10-Q, Note 14 p. 30](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm). |
| Cash after latest balance sheet | October 31 balances are retained. No sale proceeds are recognized before closing. | No primary source quantifies net cash movement from October 31 through November 24. The $22 million of October repurchases settled in early November represented settlement of a transaction already recognized at October 31, so it is not deducted again. [Intuit Q1 10-Q, Note 10 p. 24](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm). |
| Shares | 265.015 million, held constant. Owners fund any shortfall without new shares. | 264.015 million basic shares on November 12 plus the Q1 one-million-share dilutive increment [D]. Five million anti-dilutive awards remain an unmodeled overhang. [Intuit Q1 10-Q, cover p. 2 and Note 1 p. 11](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm). |
| Opening operating balance sheet | Latest adjusted invested capital $19,527.4; post-sale opening operating capital $16,027.4 after removing a $3,500 Mailchimp asset proxy. Opening normalized operating WC is $1,032.4. | The actual carrying amount transferred in the sale is not disclosed. Using sale value as the operating-asset removal is a balancing proxy and does not alter the DCF cash flows. [J] |
| Non-operating income | Zero in the forecast. | Cash and investments are valued separately as excess assets, so their interest and long-term investment gains are removed from earnings. Q1 included a $119 million long-term-investment gain. [Intuit Q1 10-Q, Item 2 p. 41](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm). |
| Liability classification | Operating leases, AP, compensation, deferred revenue, taxes and other operating obligations are operating. Senior notes are financing. Customer funds/payables and SPV debt/loan assets are matched operating balances. No separate material pension obligation is disclosed. | Operating-lease ROU assets were $652 and lease liabilities $789. Customer funds and payables were each $5,749. [Intuit Q1 10-Q, balance sheet p. 6 and Notes 3, 6 and 8](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm). |
| Historical ROIC | Illustrative acquisition-inclusive TTM ROIC is 25.52%: normalized EBIT $6,522 × 76% = $4,956.7 NOPAT, divided by $19,421.4 average adjusted invested capital. | Normalized EBIT adds back the substantially completed $304 million TTM restructuring charge but does not add back SBC or amortization. [D/J] |
| Terminal growth | `g=3.50%` in every outcome. | CBO’s February 2026 baseline nominal GDP rises from $45,431 billion in 2035 to $47,147 billion in 2036, or 3.78% [D]. The model uses a slightly lower rate. [CBO, “How Changes in Economic Conditions Might Affect the Federal Budget, 2026 to 2036,” nominal GDP table](https://www.cbo.gov/publication/61914). |
| Terminal returns | A 18%; B 14%; C and D `R=r=9.33%`. | Damodaran’s January 2026 dataset reports 22.95% ten-year normalized ROIC for system/application software and 14.92% for the nonfinancial market. [Damodaran, “Return on Capital by Sector (US),” Software and Total Market rows](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.htm). |
| Ratio-hold sensitivity | Period-5 operating margin, D&A, capex and WC ratios replace the base ratios in P6–P10; segment growth and other reinvestment remain unchanged. | This defines “pre-fade year” consistently as P5. |

The largest limitations are the undisclosed post-Mailchimp cost allocation and tax basis, unknown fully allocated segment margins, the judgmental 5% normalized operating-cash/WC requirement, the point-in-time diluted-share proxy, the assumed timing of a trust event in D, and the recovery haircuts and additional claims in E.

## Required tables

### Persistence

| ID | Period-10 operating margin | Benchmark or peer for margin | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 34.0% | Adobe FY2025 GAAP 36.63%; Damodaran software after-tax operating margin 32.62% | QuickBooks and ProTax captivity plus the outcome-dependent financial-action feedback network | 18.00% | Below software’s 22.95% normalized ROIC and Intuit’s illustrative 25.52% historical ROIC |
| B | 30.0% | Intuit normalized TTM EBIT margin 29.76%; Adobe 36.63% | Existing QuickBooks and ProTax workflow captivity and compliance scale; no new AI moat | 14.00% | Near the 14.92% normalized nonfinancial-market ROIC and below software |
| C | 20.0% | Salesforce FY2026 GAAP 20.1% and Q2 FY2027 20.5% | None at whole-company level | 9.33% | None; set equal to `r` |
| D | 15.0% | Judgment below Salesforce 20.1% and H&R Block FY2026 23.01% because remediation persists | None | 9.33% | None; set equal to `r` |

The peer-margin inputs are from [Adobe FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm), [Salesforce Q2 FY2027 results](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm), [H&R Block FY2026 Form 10-K, consolidated results and statements of operations](https://www.sec.gov/Archives/edgar/data/12659/000001265926000026/hrb-20260630.htm), and [Damodaran, “Margins and ROC by Sector”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html).

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade year |
|---|---:|---:|---:|---:|
| A | $599.07 | $428.88 | $479.21 | $504.84 |
| B | $440.96 | $324.71 | $355.32 | $383.18 |
| C | $205.61 | $167.60 | $173.21 | $180.55 |
| D | $93.58 | $81.12 | $86.81 | $79.37 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

For C and D, where no terminal moat exists, the sensitivity also sets `R` equal to the changed discount rate. A and B retain their benchmark-supported 18% and 14% returns.

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Agentic control | 0.30 | $499.40 |
| B | Workflow incumbent | 0.40 | $373.02 |
| C | Open unbundling | 0.25 | $184.08 |
| D | Trust rupture | 0.04 | $86.81 |
| E | Distress reset | 0.01 | $0.00 |

The probability-weighted model value is **$348.52 per share** [D].