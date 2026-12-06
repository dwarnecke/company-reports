**Constants —** \(r=9.33\%=4.92\%\) nominal U.S. 10-year par yield on 23 November 2026 + \(4.41\%\) implied U.S. equity-risk premium on 1 November 2026, trailing 12 months with adjusted payout ([U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 11/23/2026 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, “Equity Risk Premiums,” homepage ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date 24 November 2026; diluted shares 1,157m; excess assets €16,103m; debt share \(L=21.975\%\); units are € millions except percentages, discount factors, and € per SAP ADS, with one ADS representing one ordinary share. All sources were retrieved 24 November 2026.

Evidence labels: **[S]** sourced, **[D]** derived from sourced inputs, **[J]** judgment. Period 1 ends 24 November 2027; periods 2–10 end each following 24 November through 2036. Cash flows occur at period end. The calculations are reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SAP/SAP-20261124T210014Z-6252/workings/03-model-dcf.ps1); it uses `[decimal]` arithmetic, verifies \(2+3=5\) and probabilities sum to one, builds discount factors by repeated division, and produces zero balance checks in all 40 operating balance sheets.

## Outcome A — Integrated Suite, probability 0.30

ATS means Applications, Technology & Support; for the interim bridge it is total revenue less reported services revenue. “Unallocated” is the positive cost required to reconcile modeled segment profits to IFRS EBIT. SBC remains an expense in EBIT and is never added back.

| P | ATS revenue | Services | Total revenue | Growth | ATS profit | Services profit | Unallocated | EBIT | Margin | SBC | Interest | Tax | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 41,498.3 | 4,215.2 | 45,713.5 | 16.1% | 16,806.8 | 421.5 | 4,200.0 | 13,028.3 | 28.5% | 1,737.1 | 470.3 | 3,641.8 | 8,782.5 |
| 2 | 46,478.1 | 4,341.6 | 50,819.7 | 11.2% | 19,056.0 | 455.9 | 4,520.1 | 14,991.8 | 29.5% | 1,880.3 | 484.6 | 4,207.1 | 10,145.6 |
| 3 | 51,125.9 | 4,471.9 | 55,597.8 | 9.4% | 21,217.3 | 491.9 | 4,751.8 | 16,957.3 | 30.5% | 2,001.5 | 501.5 | 4,689.9 | 11,589.4 |
| 4 | 55,216.0 | 4,583.7 | 59,799.7 | 7.6% | 23,190.7 | 513.4 | 4,867.2 | 18,836.9 | 31.5% | 2,093.0 | 519.0 | 5,129.0 | 12,991.1 |
| 5 | 59,081.1 | 4,675.4 | 63,756.5 | 6.6% | 25,109.5 | 537.7 | 5,245.1 | 20,402.1 | 32.0% | 2,167.7 | 537.4 | 5,512.4 | 14,136.9 |
| 6 | 62,626.0 | 4,768.9 | 67,394.8 | 5.7% | 26,616.0 | 558.0 | 5,607.6 | 21,566.3 | 32.0% | 2,224.0 | 555.9 | 5,777.9 | 15,004.1 |
| 7 | 65,757.3 | 4,840.4 | 70,597.7 | 4.8% | 27,881.1 | 571.2 | 6,002.2 | 22,450.1 | 31.8% | 2,259.1 | 574.2 | 5,961.2 | 15,675.9 |
| 8 | 68,716.3 | 4,913.0 | 73,629.4 | 4.3% | 28,998.3 | 589.6 | 6,394.6 | 23,193.2 | 31.5% | 2,282.5 | 591.3 | 6,102.5 | 16,251.9 |
| 9 | 71,465.0 | 4,962.1 | 76,427.1 | 3.8% | 30,015.3 | 595.5 | 6,765.5 | 23,845.3 | 31.2% | 2,292.8 | 607.8 | 6,274.1 | 16,708.9 |
| 10 | 73,966.3 | 5,011.8 | 78,978.0 | 3.3% | 30,917.9 | 601.4 | 7,036.1 | 24,483.2 | 31.0% | 2,369.3 | 622.5 | 6,442.4 | 17,157.0 |

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | DF | PV | NWC | Long-term NOA | Total NOA | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,462.8 | 822.8 | 228.6 | 1,600.0 | 1,188.6 | 261.2 | 7,855.1 | 0.9147 | 7,184.8 | -5,709.4 | 45,806.0 | 40,096.6 | 8,811.2 | 31,285.4 |
| 2 | 1,575.4 | 965.6 | 228.7 | 1,778.7 | 1,397.5 | 307.1 | 9,055.2 | 0.8366 | 7,575.6 | -5,480.7 | 46,974.8 | 41,494.1 | 9,118.3 | 32,375.8 |
| 3 | 1,667.9 | 1,112.0 | 222.4 | 1,779.1 | 1,445.5 | 317.7 | 10,461.5 | 0.7652 | 8,005.3 | -5,258.4 | 48,198.0 | 42,939.6 | 9,435.9 | 33,503.7 |
| 4 | 1,734.2 | 1,255.8 | 209.3 | 1,794.0 | 1,524.9 | 335.1 | 11,801.3 | 0.6999 | 8,259.8 | -5,049.1 | 49,513.6 | 44,464.5 | 9,771.0 | 34,693.5 |
| 5 | 1,785.2 | 1,338.9 | 191.3 | 1,785.2 | 1,530.2 | 336.3 | 12,943.0 | 0.6402 | 8,285.9 | -4,857.8 | 50,852.5 | 45,994.7 | 10,107.3 | 35,887.4 |
| 6 | 1,819.7 | 1,415.3 | 168.5 | 1,752.3 | 1,516.4 | 333.2 | 13,820.9 | 0.5855 | 8,092.8 | -4,689.3 | 52,200.4 | 47,511.1 | 10,440.5 | 37,070.6 |
| 7 | 1,835.5 | 1,412.0 | 141.2 | 1,694.3 | 1,412.0 | 310.3 | 14,574.3 | 0.5356 | 7,805.7 | -4,548.1 | 53,471.1 | 48,923.0 | 10,750.8 | 38,172.2 |
| 8 | 1,840.7 | 1,472.6 | 110.4 | 1,619.8 | 1,362.1 | 299.3 | 15,189.1 | 0.4899 | 7,440.8 | -4,437.7 | 54,722.8 | 50,285.2 | 11,050.1 | 39,235.0 |
| 9 | 1,910.7 | 1,528.5 | 76.4 | 1,528.5 | 1,222.8 | 268.7 | 15,754.8 | 0.4481 | 7,059.3 | -4,361.2 | 55,869.2 | 51,508.0 | 11,318.8 | 40,189.2 |
| 10 | 1,974.5 | 1,579.6 | 79.0 | 1,579.6 | 1,263.6 | 277.7 | 16,171.0 | 0.4098 | 6,627.4 | -4,282.3 | 57,053.9 | 52,771.6 | 11,596.5 | 41,175.1 |

**Value.** Explicit cash-flow PV is €76,337.4m. Period-11 NOPAT is €18,408.9m; \(R=15.0\%\) makes required reinvestment €3,681.8m, or 20.0% of NOPAT. Period-11 owner cash flow is €14,801.4m, terminal value €233,830.1m and terminal-value PV €95,831.2m. Adding €16,103.0m excess assets produces €188,271.6m equity value, or **€162.72 per ADS**. Unfloored and floored values are identical.

## Outcome B — Migration Utility, probability 0.45

| P | ATS revenue | Services | Total revenue | Growth | ATS profit | Services profit | Unallocated | EBIT | Margin | SBC | Interest | Tax | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 39,853.8 | 4,104.7 | 43,958.4 | 11.6% | 15,941.5 | 410.5 | 3,823.8 | 12,528.2 | 28.5% | 1,670.4 | 470.3 | 3,496.8 | 8,432.7 |
| 2 | 43,042.1 | 4,104.7 | 47,146.7 | 7.3% | 17,302.9 | 410.5 | 3,946.5 | 13,766.8 | 29.2% | 1,744.4 | 478.8 | 3,853.5 | 9,293.0 |
| 3 | 46,055.0 | 4,145.7 | 50,200.7 | 6.5% | 18,560.2 | 422.9 | 4,173.8 | 14,809.2 | 29.5% | 1,807.2 | 488.2 | 4,081.5 | 10,086.0 |
| 4 | 48,818.3 | 4,187.2 | 53,005.5 | 5.6% | 19,673.8 | 427.1 | 4,464.3 | 15,636.6 | 29.5% | 1,855.2 | 497.3 | 4,239.0 | 10,736.8 |
| 5 | 51,259.2 | 4,229.0 | 55,488.3 | 4.7% | 20,606.2 | 431.4 | 4,724.0 | 16,313.5 | 29.4% | 1,886.6 | 505.9 | 4,386.6 | 11,249.7 |
| 6 | 53,565.9 | 4,271.3 | 57,837.2 | 4.2% | 21,479.9 | 435.7 | 4,969.3 | 16,946.3 | 29.3% | 1,908.6 | 514.6 | 4,518.7 | 11,734.3 |
| 7 | 55,708.5 | 4,314.0 | 60,022.6 | 3.8% | 22,283.4 | 440.0 | 5,196.9 | 17,526.6 | 29.2% | 1,920.7 | 523.4 | 4,633.4 | 12,184.3 |
| 8 | 57,658.3 | 4,357.2 | 62,015.5 | 3.3% | 23,063.3 | 444.4 | 5,461.3 | 18,046.5 | 29.1% | 1,922.5 | 532.1 | 4,728.9 | 12,593.8 |
| 9 | 59,388.1 | 4,400.7 | 63,788.8 | 2.9% | 23,755.2 | 448.9 | 5,705.3 | 18,498.8 | 29.0% | 1,913.7 | 540.7 | 4,848.7 | 12,912.8 |
| 10 | 61,021.3 | 4,444.8 | 65,466.0 | 2.6% | 24,408.5 | 453.4 | 5,876.7 | 18,985.1 | 29.0% | 1,964.0 | 547.6 | 4,978.1 | 13,257.5 |

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | DF | PV | NWC | Long-term NOA | Total NOA | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,406.7 | 791.3 | 219.8 | 1,099.0 | 703.3 | 154.6 | 7,883.9 | 0.9147 | 7,211.1 | -5,718.2 | 45,329.5 | 39,611.3 | 8,704.6 | 30,906.8 |
| 2 | 1,461.5 | 848.6 | 212.2 | 1,178.7 | 777.9 | 170.9 | 8,686.1 | 0.8366 | 7,266.8 | -5,506.0 | 45,895.3 | 40,389.3 | 8,875.5 | 31,513.8 |
| 3 | 1,506.0 | 903.6 | 200.8 | 1,154.6 | 753.0 | 165.5 | 9,498.4 | 0.7652 | 7,268.3 | -5,305.2 | 46,447.5 | 41,142.3 | 9,041.0 | 32,101.3 |
| 4 | 1,537.2 | 954.1 | 185.5 | 1,113.1 | 715.6 | 157.2 | 10,178.5 | 0.6999 | 7,124.0 | -5,119.7 | 46,977.6 | 41,857.8 | 9,198.2 | 32,659.6 |
| 5 | 1,553.7 | 998.8 | 166.5 | 1,109.8 | 721.3 | 158.5 | 10,686.9 | 0.6402 | 6,841.5 | -4,953.3 | 47,532.4 | 42,579.2 | 9,356.7 | 33,222.4 |
| 6 | 1,561.6 | 1,041.1 | 144.6 | 1,098.9 | 723.0 | 158.9 | 11,170.2 | 0.5855 | 6,540.7 | -4,808.7 | 48,110.8 | 43,302.2 | 9,515.6 | 33,786.5 |
| 7 | 1,560.6 | 1,080.4 | 120.0 | 1,080.4 | 720.3 | 158.3 | 11,622.3 | 0.5356 | 6,224.7 | -4,688.6 | 48,711.0 | 44,022.4 | 9,673.9 | 34,348.5 |
| 8 | 1,550.4 | 1,116.3 | 93.0 | 1,054.3 | 713.2 | 156.7 | 12,037.3 | 0.4899 | 5,896.8 | -4,595.6 | 49,331.2 | 44,735.6 | 9,830.6 | 34,905.0 |
| 9 | 1,594.7 | 1,148.2 | 63.8 | 956.8 | 574.1 | 126.2 | 12,464.8 | 0.4481 | 5,585.1 | -4,531.8 | 49,841.5 | 45,309.7 | 9,956.8 | 35,352.9 |
| 10 | 1,636.7 | 1,178.4 | 65.5 | 982.0 | 589.2 | 129.5 | 12,797.8 | 0.4098 | 5,244.9 | -4,466.3 | 50,365.2 | 45,898.9 | 10,086.2 | 35,812.7 |

**Value.** Explicit cash-flow PV is €65,204.0m. Period-11 NOPAT is €14,205.6m; \(R=12.5\%\) requires €2,841.1m reinvestment, or 20.0% of NOPAT. Period-11 owner cash flow is €11,376.9m, terminal value €166,572.0m and terminal-value PV €68,266.6m. Equity value is €149,573.7m, or **€129.28 per ADS**, before and after the zero floor.

## Outcome C — Open Interface, probability 0.20

| P | ATS revenue | Services | Total revenue | Growth | ATS profit | Services profit | Unallocated | EBIT | Margin | SBC | Interest | Tax | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 38,209.2 | 4,178.3 | 42,387.6 | 7.6% | 14,519.5 | 334.3 | 3,621.1 | 11,232.7 | 26.5% | 1,695.5 | 470.3 | 3,121.1 | 7,526.7 |
| 2 | 39,355.5 | 4,261.9 | 43,617.4 | 2.9% | 14,364.8 | 319.6 | 3,780.0 | 10,904.4 | 25.0% | 1,744.7 | 487.7 | 3,020.8 | 7,284.9 |
| 3 | 40,142.6 | 4,347.1 | 44,489.8 | 2.0% | 14,250.6 | 326.0 | 3,676.7 | 10,900.0 | 24.5% | 1,690.6 | 505.6 | 2,962.4 | 7,320.5 |
| 4 | 40,544.0 | 4,390.6 | 44,934.7 | 1.0% | 14,271.5 | 351.2 | 3,613.8 | 11,009.0 | 24.5% | 1,662.6 | 523.3 | 2,936.0 | 7,436.4 |
| 5 | 40,949.5 | 4,434.5 | 45,384.0 | 1.0% | 14,414.2 | 376.9 | 3,581.3 | 11,209.9 | 24.7% | 1,633.8 | 539.9 | 2,960.9 | 7,593.4 |
| 6 | 41,563.7 | 4,478.9 | 46,042.6 | 1.5% | 14,672.0 | 403.1 | 3,610.5 | 11,464.6 | 24.9% | 1,611.5 | 555.8 | 2,999.9 | 7,790.2 |
| 7 | 42,395.0 | 4,523.7 | 46,918.7 | 1.9% | 15,007.8 | 429.7 | 3,707.9 | 11,729.7 | 25.0% | 1,595.2 | 571.1 | 3,040.7 | 7,996.1 |
| 8 | 43,348.9 | 4,568.9 | 47,917.8 | 2.1% | 15,388.9 | 456.9 | 3,866.3 | 11,979.4 | 25.0% | 1,581.3 | 585.9 | 3,076.3 | 8,192.6 |
| 9 | 44,432.6 | 4,614.6 | 49,047.2 | 2.4% | 15,773.6 | 461.5 | 3,973.2 | 12,261.8 | 25.0% | 1,569.5 | 600.0 | 3,148.7 | 8,385.4 |
| 10 | 45,543.4 | 4,660.7 | 50,204.2 | 2.4% | 16,167.9 | 466.1 | 4,082.9 | 12,551.0 | 25.0% | 1,606.5 | 613.1 | 3,223.2 | 8,584.0 |

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | DF | PV | NWC | Long-term NOA | Total NOA | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,398.8 | 847.8 | 296.7 | 1,695.5 | 1,441.2 | 316.7 | 6,402.2 | 0.9147 | 5,855.9 | -5,641.3 | 45,990.5 | 40,349.2 | 8,866.7 | 31,482.5 |
| 2 | 1,439.4 | 916.0 | 261.7 | 1,744.7 | 1,483.0 | 325.9 | 6,127.8 | 0.8366 | 5,126.6 | -5,379.6 | 47,211.8 | 41,832.2 | 9,192.6 | 32,639.6 |
| 3 | 1,423.7 | 978.8 | 222.4 | 1,690.6 | 1,468.2 | 322.6 | 6,175.0 | 0.7652 | 4,725.2 | -5,157.1 | 48,457.5 | 43,300.3 | 9,515.2 | 33,785.1 |
| 4 | 1,393.0 | 988.6 | 202.2 | 1,572.7 | 1,370.5 | 301.2 | 6,367.1 | 0.6999 | 4,456.4 | -4,954.9 | 49,625.8 | 44,670.8 | 9,816.4 | 34,854.5 |
| 5 | 1,361.5 | 998.4 | 181.5 | 1,497.7 | 1,316.1 | 289.2 | 6,566.5 | 0.6402 | 4,203.7 | -4,773.4 | 50,760.4 | 45,987.0 | 10,105.6 | 35,881.4 |
| 6 | 1,335.2 | 1,012.9 | 161.1 | 1,427.3 | 1,266.2 | 278.2 | 6,802.3 | 0.5855 | 3,983.1 | -4,612.2 | 51,865.4 | 47,253.1 | 10,383.8 | 36,869.3 |
| 7 | 1,313.7 | 1,032.2 | 140.8 | 1,360.6 | 1,219.9 | 268.1 | 7,044.3 | 0.5356 | 3,772.8 | -4,471.5 | 52,944.5 | 48,473.0 | 10,651.9 | 37,821.1 |
| 8 | 1,293.8 | 1,054.2 | 119.8 | 1,293.8 | 1,174.0 | 258.0 | 7,276.6 | 0.4899 | 3,564.6 | -4,351.7 | 53,998.7 | 49,647.0 | 10,909.9 | 38,737.1 |
| 9 | 1,324.3 | 1,079.0 | 98.1 | 1,226.2 | 1,079.0 | 237.1 | 7,543.5 | 0.4481 | 3,380.0 | -4,253.6 | 54,979.7 | 50,726.1 | 11,147.0 | 39,579.0 |
| 10 | 1,355.5 | 1,104.5 | 100.4 | 1,255.1 | 1,104.5 | 242.7 | 7,722.2 | 0.4098 | 3,164.8 | -4,153.2 | 55,983.7 | 51,830.5 | 11,389.7 | 40,440.8 |

**Value.** Explicit cash-flow PV is €42,233.0m. Period-11 NOPAT is €9,368.4m; \(R=10.5\%\) requires €2,007.5m reinvestment, or 21.4% of NOPAT. Period-11 owner cash flow is €7,211.1m, terminal value €101,851.4m and terminal-value PV €41,742.0m. Equity value is €100,078.1m, or **€86.50 per ADS**, before and after the zero floor.

## Outcome D — Trust Reset, probability 0.05

This remains the weigh stage’s going-concern restructuring outcome, not default or liquidation. The model assumes lenders refinance existing debt but provide no incremental borrowing in periods 1–3 while the acute event is remediated.

| P | ATS revenue | Services | Total revenue | Growth | ATS profit | Services profit | Unallocated | EBIT | Margin | SBC | Interest | Tax | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 34,262.3 | 4,288.9 | 38,551.2 | -2.1% | 11,649.2 | 214.4 | 3,382.4 | 8,481.3 | 22.0% | 1,734.8 | 470.3 | 2,323.2 | 5,602.5 |
| 2 | 32,549.2 | 4,632.0 | 37,181.2 | -3.6% | 9,113.8 | 0.0 | 3,536.6 | 5,577.2 | 15.0% | 1,859.1 | 470.3 | 1,481.0 | 3,571.5 |
| 3 | 32,549.2 | 4,817.3 | 37,366.5 | 0.5% | 10,090.3 | 144.5 | 3,508.8 | 6,726.0 | 18.0% | 1,681.5 | 470.3 | 1,782.9 | 4,405.7 |
| 4 | 33,200.2 | 4,913.6 | 38,113.8 | 2.0% | 10,956.1 | 245.7 | 3,197.8 | 8,003.9 | 21.0% | 1,524.6 | 470.3 | 2,109.4 | 5,342.9 |
| 5 | 34,196.2 | 4,962.7 | 39,159.0 | 2.7% | 11,626.7 | 297.8 | 2,917.9 | 9,006.6 | 23.0% | 1,488.0 | 476.7 | 2,367.0 | 6,070.4 |
| 6 | 35,222.1 | 5,012.4 | 40,234.5 | 2.7% | 12,257.3 | 350.9 | 2,951.9 | 9,656.3 | 24.0% | 1,448.4 | 482.4 | 2,522.8 | 6,551.3 |
| 7 | 36,278.8 | 5,062.5 | 41,341.3 | 2.8% | 12,770.1 | 379.7 | 3,021.2 | 10,128.6 | 24.5% | 1,446.9 | 487.7 | 2,627.1 | 6,908.5 |
| 8 | 37,367.1 | 5,113.1 | 42,480.2 | 2.8% | 13,228.0 | 409.0 | 3,101.9 | 10,535.1 | 24.8% | 1,444.3 | 492.7 | 2,711.4 | 7,221.0 |
| 9 | 38,488.1 | 5,164.3 | 43,652.4 | 2.8% | 13,663.3 | 413.1 | 3,163.3 | 10,913.1 | 25.0% | 1,440.5 | 497.9 | 2,812.1 | 7,489.1 |
| 10 | 39,642.8 | 5,215.9 | 44,858.7 | 2.8% | 14,073.2 | 417.3 | 3,275.8 | 11,214.7 | 25.0% | 1,435.5 | 503.7 | 2,892.0 | 7,701.7 |

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | DF | PV | NWC | Long-term NOA | Total NOA | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,272.2 | 963.8 | 385.5 | 771.0 | 848.1 | 0.0 | 4,754.4 | 0.9147 | 4,348.6 | -5,552.5 | 45,308.6 | 39,756.1 | 8,550.0 | 31,206.1 |
| 2 | 1,264.2 | 1,041.1 | 557.7 | 557.7 | 892.3 | 0.0 | 2,679.2 | 0.8366 | 2,241.4 | -4,994.8 | 45,643.2 | 40,648.5 | 8,550.0 | 32,098.5 |
| 3 | 1,270.5 | 971.5 | 373.7 | 560.5 | 635.2 | 0.0 | 3,770.5 | 0.7652 | 2,885.2 | -4,621.1 | 45,904.8 | 41,283.7 | 8,550.0 | 32,733.7 |
| 4 | 1,257.8 | 952.8 | 266.8 | 571.7 | 533.6 | 117.3 | 4,926.5 | 0.6999 | 3,448.1 | -4,354.3 | 46,171.6 | 41,817.3 | 8,667.3 | 33,150.0 |
| 5 | 1,253.1 | 939.8 | 195.8 | 587.4 | 469.9 | 103.3 | 5,703.7 | 0.6402 | 3,651.4 | -4,158.5 | 46,445.7 | 42,287.2 | 8,770.5 | 33,516.7 |
| 6 | 1,247.3 | 925.4 | 160.9 | 603.5 | 442.6 | 97.3 | 6,206.0 | 0.5855 | 3,633.9 | -3,997.6 | 46,727.4 | 42,729.8 | 8,867.8 | 33,862.0 |
| 7 | 1,240.2 | 909.5 | 124.0 | 620.1 | 413.4 | 90.8 | 6,586.0 | 0.5356 | 3,527.3 | -3,873.6 | 47,016.8 | 43,143.2 | 8,958.6 | 34,184.6 |
| 8 | 1,231.9 | 934.6 | 85.0 | 637.2 | 424.8 | 93.3 | 6,889.5 | 0.4899 | 3,375.0 | -3,788.6 | 47,356.6 | 43,568.0 | 9,052.0 | 34,516.0 |
| 9 | 1,222.3 | 960.4 | 87.3 | 654.8 | 480.2 | 105.5 | 7,114.4 | 0.4481 | 3,187.8 | -3,701.3 | 47,749.5 | 44,048.2 | 9,157.5 | 34,890.7 |
| 10 | 1,256.0 | 986.9 | 89.7 | 672.9 | 493.4 | 108.4 | 7,316.7 | 0.4098 | 2,998.6 | -3,611.6 | 48,153.2 | 44,541.6 | 9,265.9 | 35,275.7 |

**Value.** Explicit cash-flow PV is €33,297.5m. Period-11 NOPAT is €8,350.4m; with no credited terminal moat, \(R=r=9.33\%\), requiring €1,790.0m reinvestment, or 21.4% of NOPAT. Period-11 owner cash flow is €6,462.1m, terminal value €88,159.3m and terminal-value PV €36,130.5m. Equity value is €85,531.0m, or **€73.92 per ADS**, before and after the zero floor.

The unchanged outcome probabilities produce a probability-weighted value of **€127.99 per ADS** [D].

## Material assumptions

| Assumption | Value and outcomes | Evidence and treatment |
|---|---|---|
| Discount rate | 9.33%, all outcomes and periods [D] | Exact addition of Treasury’s 4.92% nominal 10-year par yield on 23 November 2026 and Damodaran’s 4.41% 1 November 2026 trailing adjusted-payout ERP. No country premium or rounding was added. |
| Shares | 1,157m, all outcomes [S] | Q3 2026 diluted weighted-average shares; held constant because owners fund any shortfall without share issuance. It is not an exact 24 November point count. [SAP, Q3 2026 Quarterly Statement, p. 8](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm). |
| Excess assets | €16,103m, all outcomes [D/J] | €9,364m Q3 cash + €1,311m liquid current investments + €6,716m equity and associate investments − €788m minimum operating cash − €500m TechWolf reserve. Q3 cash is sourced from SAP Q3 p. 10. Investment composition uses the latest detailed audited split: current time deposits and debt securities €1,311m on p. 68 and equity investments €6,716m on p. 264 of [SAP Integrated Report 2025](https://www.sap.com/docs/download/investors/2025/sap-2025-integrated-report.pdf). Minimum cash is 2% of TTM revenue [J]. SAP completed TechWolf on 16 November but disclosed no price, so €500m is an explicit reserve [J], not a sourced consideration amount ([SAP, “SAP Completes Acquisition of TechWolf”](https://news.sap.com/2026/11/sap-completes-acquisition-of-techwolf/)). No post-Q3 free cash flow or buyback is accrued because neither was quantified through the valuation date. The use of year-end 2025 investment composition is the model’s largest opening-balance limitation. |
| Invested capital and \(L\) | Opening invested capital €38,908m; \(L=€8,550m/€38,908m=21.975\%\) [D] | Invested capital is nominal debt €8,550m + Q3 total equity €46,461m − excess assets €16,103m. Debt consists of bonds and commercial paper; SAP’s A1/Stable and A+/Stable ratings and maturity schedule support refinancing. [SAP Fixed Income, “Outstanding Financial Debt as of September 30, 2026”](https://www.sap.com/investors/en/stock/fixed-income.html). |
| Financing classifications | Nominal bonds and commercial paper are financing; leases, pensions, provisions, tax balances and contract liabilities are operating, all outcomes [J] | Lease liabilities arise with operating assets and are therefore netted into NOA; lease payments enter other reinvestment. Pensions, provisions, taxes and advance-billed contract liabilities are operating. Financial investments and excess cash are nonoperating, and their income is excluded. |
| Opening operating balance sheet | NWC −€5,938m; long-term NOA €44,846m; NOA €38,908m [D] | NWC equals Q3 receivables €6,976m + other nonfinancial assets €3,339m + tax assets €804m − trade payables €3,002m − tax liabilities €1,571m − other nonfinancial liabilities €4,218m − provisions €108m − contract liabilities €8,158m. Long-term NOA is the balancing residual. [SAP Q3, p. 10](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm). Each year: \(NWC_t=NWC_{t-1}+WC\ investment\); long-term \(NOA_t=NOA_{t-1}+capex-D\&A+other\ reinvestment\); operating equity \(=NOA-debt\). |
| Period-1 bridge | 37/92 of implied Q4 2026 plus 328/365 of scenario FY2027 [D/J] | FY2026 revenue is €40,701m [J], applying management’s “similar to 2025’s 10.6%” growth statement to FY2025 actual revenue. Against 9M revenue €29,703m, this implies Q4 revenue €10,998m. Services are estimated at €4,100m for FY2026. SAP’s formal revenue guidance is constant-currency, so this actual-euro bridge is judgment, not management guidance. [SAP Q3, pp. 2–4](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm). Period-1 revenue therefore differs from an annualized Q3 run rate: A €45,713m, B €43,958m, C €42,388m and D €38,551m. |
| Revenue paths | A ATS FY2027 +14%, then +12% to +3.5%; services +3% to +1%. B ATS +9%, then +8% to +2.75%; services 0% then +1%. C ATS +4%, then +3% to +2.5%; services +2% then +1%. D ATS −8%, then −5%, 0%, and recovery to +3%; services +5%, then +8% to +1% [J] | These quantify the unchanged weigh-stage mechanisms. Q3 current cloud backlog was €24.144bn, cloud revenue grew 26%, cloud and software 15%, while services fell 4%, supporting near-term migration but not any one terminal path. [SAP Q3, pp. 1–2](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm). Oracle’s FY2026 cloud-app revenue grew 11% while software declined 1%, a relevant incumbent-migration comparison. [Oracle, FY2026 results, “Financial Results”](https://investor.oracle.com/investor-news/news-details/2026/Oracle-Announces-Record-Q4-and-FY-2026-Results-Driven-by-Cloud-Infrastructure--Cloud-Applications/default.aspx). |
| Segment margins | ATS/service period-10 margins: A 41.8%/12.0%; B 40.0%/10.2%; C 35.5%/10.0%; D 35.5%/8.0% [J] | Anchored to FY2025 ATS segment margin of 40.6% and Core Services margin of 10.9%; these are management segment measures, so unallocated costs reconcile them to IFRS EBIT. [SAP Integrated Report 2025, Note C.1, pp. 236–238](https://www.sap.com/docs/download/investors/2025/sap-2025-integrated-report.pdf). |
| Group operating margins | A 28.5%→32.0%→31.0%; B 28.5%→29.5%→29.0%; C 26.5%→24.5%→25.0%; D 22.0%→15.0%→25.0% [J] | SAP’s Q3 2026 IFRS margin was 28.5%. Oracle’s FY2026 GAAP margin was 30.6% [D: $20.6bn/$67.4bn], Salesforce Q2 FY2027 was 20.5%, and Workday Q2 FY2027 was 11.8%. A’s 31% persistence is therefore near a scaled diversified-software peer; B–D are below it. [SAP Q3, p. 2](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm); [Oracle FY2026 results](https://investor.oracle.com/investor-news/news-details/2026/Oracle-Announces-Record-Q4-and-FY-2026-Results-Driven-by-Cloud-Infrastructure--Cloud-Applications/default.aspx); [Salesforce Q2 FY2027 results](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Second-Quarter-Fiscal-2027-Results/default.aspx); [Workday Q2 FY2027 results](https://investor.workday.com/news-and-events/press-releases/news-details/2026/Workday-Announces-Fiscal-2027-Second-Quarter-Financial-Results/default.aspx). |
| SBC | A/B 3.8%→3.0% of revenue; C 4.0%→3.2%; D 4.5%, 5.0%, then 3.2% [J] | TTM SBC was €1,543m, or 3.9% of revenue [D from SAP FY2025 and 9M statements]. It remains in operating expense and is never added to owner cash flow. D’s temporary increase represents retention/remediation pressure. |
| D&A and capex | A D&A 3.2%→2.5%, capex 1.8%→2.0%; B 3.2%→2.5%, capex 1.8%; C 3.3%→2.7%, capex 2.0%→2.2%; D D&A 3.3%→2.8%, capex 2.5%, peaks at 2.8%, ends 2.2% [J] | TTM D&A was €1,279m, or 3.2% of revenue; cash capex €701m, or 1.8% [D]. D requires temporarily higher reliability and remediation capital. [SAP Q3 cash-flow statement, p. 11](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm); [SAP Integrated Report 2025, p. 215](https://www.sap.com/docs/download/investors/2025/sap-2025-integrated-report.pdf). |
| Working-capital investment | A/B 0.5%→0.1% of revenue; C 0.7%→0.2%; D 1.0%, peaks at 1.5%, then 0.2% [J] | TTM investment was €195m, or 0.5% of revenue [D]. Advance-billed contract liabilities make structurally low or negative NWC possible, but collections and migration-credit timing remain volatile. SAP’s Q3 cash-flow statement reports the component movements on p. 11. |
| Other reinvestment | A 3.5%→2.0%; B 2.5%→1.5%; C 4.0%→2.5%; D 2.0%→1.5% of revenue [J] | Includes acquisitions, bought or capitalized intangibles and lease payments; expensed R&D is already in EBIT and is not counted again. TTM acquisition cash outflow was €1,831m, about 4.6% of revenue [D], but it was unusually elevated. SAP’s Reltio, Dremio and Prior Labs acquisitions were initially profit-dilutive, supporting continuing reinvestment without assuming immediate returns. [SAP Q3, pp. 21–22](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm). |
| Tax | 29.0% in P1–2, fading to 27.0% by P8–10, all outcomes [J] | FY2025 effective rate was 28.7%, management’s 2026 non-IFRS outlook was about 29%, and cash taxes paid were €2,981m TTM [D]. The combined German statutory rate was 26.8% in 2025 and corporate rates are scheduled to fall gradually during 2028–2032. Recognized NOL deferred-tax assets were only €172m and unused tax losses without a deferred asset €921m, mostly immaterial relative to forecast profit, so no separate NOL benefit is modeled. [SAP Integrated Report 2025, pp. 247–250](https://www.sap.com/docs/download/investors/2025/sap-2025-integrated-report.pdf); [SAP Q3, pp. 4 and 11](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm). |
| Interest and borrowing | 5.5% on opening debt; A–C borrow \(L\) times net investment; D borrows zero in P1–3 and \(L\) thereafter [J] | The 5.5% refinancing rate equals current Treasury yields plus a modest A1/A+ issuer spread; no actual future lender quote exists. Existing debt is refinanced. D’s temporary lending freeze represents what lenders are assumed to provide, rather than funding the outcome’s need. No-new-borrowing sensitivity sets explicit and terminal incremental borrowing to zero. |
| NCI | 1.5% of post-tax profit, all outcomes [J] | Q3 NCI income was €20m against €2,269m total profit; 9M NCI income was €63m against €6,424m. A 1.5% normalized share is applied before common net income. [SAP Q3, pp. 8–9](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm). |
| Owner cash flow | \(NI_{common}+D\&A-capex-WC\ investment-other\ reinvestment+net\ borrowing\) | Financial-asset income and equity-security gains are omitted because excess assets are added separately. Owners cover any shortfall at \(r\), without issuing shares. All modeled base-case annual owner cash flows are positive. |
| Terminal growth | A 3.0%; B 2.5%; C 2.25%; D 2.0% [J] | The ECB targets 2% medium-term inflation; the increments above 2% are real growth judgments corresponding to each surviving competitive position. [ECB, “Two per cent inflation target”](https://www.ecb.europa.eu/mopo/strategy/pricestab/html/index.en.html). Period-10 growth is respectively 3.3%, 2.6%, 2.4% and 2.8%, each within two percentage points of \(g\). |
| Past ROIC and terminal \(R\) | TTM opening-capital ROIC proxy 20.24%; A \(R=15.0\%\), B 12.5%, C 10.5%, D \(R=r=9.33\%\) [D/J] | The past proxy is normalized TTM EBIT €11,089m × \(1-29\%\), divided by €38,908m opening invested capital. It uses point-in-time rather than average capital and is labeled accordingly. Damodaran’s January 2026 U.S. Software (System & Application) dataset reports 29.32% lease-and-R&D-adjusted after-tax ROIC and 22.95% ten-year normalized ROIC; A–C deliberately use lower incremental returns as their moats narrow. [Damodaran, “Return on Capital by Sector,” Software row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html). D receives no terminal moat and therefore \(R=r\). |
| Terminal mechanics | \(NI_{11}-\frac gR NOPAT_{11}+L\frac gR NOPAT_{11}\), divided by \(r-g\) | Period-10 margin and operating ratios persist; interest is charged on opening period-11 debt. In ±100 bp sensitivities, the spread \(R-r\) is held constant; D remains \(R=r\). The “ratios held” sensitivity holds period-3 margin, capex, D&A and WC ratios from period 4 onward, while leaving SBC and other reinvestment on their base paths because the requested test names only those four ratios. |

## Required tables

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 31.0% | Oracle FY2026 GAAP 30.6% [D] | Structural system-of-record captivity plus outcome-dependent suite, governed-data and workflow-context position | 15.00% | SAP TTM proxy 20.24%; software-sector normalized ROIC 22.95% |
| B | 29.0% | SAP Q3 28.5%; Oracle FY2026 30.6% | Structural core system-of-record switching costs and localization; no separate AI moat | 12.50% | Same benchmarks, with a larger maturity haircut |
| C | 25.0% | Between Salesforce Q2 FY2027 20.5% and Oracle FY2026 30.6% | Narrow core transaction and localization captivity only; interface and adjacent-suite moat fails | 10.50% | Same benchmarks, with return only modestly above \(r\) |
| D | 25.0% | Recovery judgment; below Oracle and SAP’s current margin | None credited beyond period 10 | 9.33% | None; \(R=r\) |

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | €189.62 | €142.84 | €157.45 | €160.00 |
| B | €147.54 | €115.35 | €125.63 | €130.98 |
| C | €97.14 | €78.22 | €83.51 | €85.56 |
| D | €82.80 | €66.92 | €71.86 | €58.45 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Suite | 0.30 | €162.72 |
| B | Migration Utility | 0.45 | €129.28 |
| C | Open Interface | 0.20 | €86.50 |
| D | Trust Reset | 0.05 | €73.92 |