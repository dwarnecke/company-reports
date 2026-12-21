# Ancillary research calculations. USD and tonnes as labeled. Source inputs in report.
[decimal]$recurringAssetsRate=[decimal]0.08
$discount=[decimal]1
1..25 | ForEach-Object { $discount *= (1+$recurringAssetsRate) }
$annuityFactor=(1-1/$discount)/$recurringAssetsRate
$phaseOneCapex=[decimal]3830000000
$phaseOneTonnes=[decimal]40000
$phaseOpex=[decimal]6238
"Thacker illustrative annualized construction cost plus technical report operating cost: USD/t {0:F0}" -f ($phaseOneCapex/$annuityFactor/$phaseOneTonnes + $phaseOpex)
"Today common: {0}; midpoint fully diluted: {1}" -f (118009849+536000),([decimal]118009849+[decimal]536000+[decimal]2299769*([decimal]7.618+[decimal]9.140)/2)
"Debt less cash USD mm: {0}" -f ([decimal]1881.352-[decimal]1845.999)
"TTM adjusted EBITDA coverage versus GAAP interest and financing: {0:F2}x" -f ([decimal]2436.165/[decimal]149.624)
"Energy Storage FY25 revenue, business cash cost proxy, EBITDA ex affiliates, D&A, USD/kg: {0:F2}, {1:F2}, {2:F2}, {3:F2}" -f ([decimal]2710.035/235),([decimal]2084.515/235),(([decimal]697.215-[decimal]265.253)/235),([decimal]497.903/235)
"Specialties FY25 COGS ex D&A, SG&A ex D&A, as percent of sales: {0:P1}, {1:P1}" -f ([decimal]948.295/[decimal]1366.435),([decimal]87.981/[decimal]1366.435)
"FY25 prepayment-adjusted OCF USD mm: {0}" -f ([decimal]1282.267-350)
"2018 EBIT margin ex sale gain: {0:P1}; FY2022–2025 average GAAP EBIT margin: {1:P1}" -f (([decimal]911540-210428)/3374950),(([decimal]2470061/7320104+[decimal]251881/9617203-[decimal]1776545/5377526-[decimal]367084/5142733)/4)
"ALB Energy Storage revenue decline from FY23 to FY25: {0:P1}" -f ([decimal]2710035/7078998-1)
"Global new car sales estimate in 2026, mm: {0:F1}" -f ([decimal]23/[decimal]0.28)

