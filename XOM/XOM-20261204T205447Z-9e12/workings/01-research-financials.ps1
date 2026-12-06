# USD millions, except share counts in millions. Sources: FY25 10-K statements
# and Notes 3, 12, 14 and 20, and Q3 2026 10-Q statements, Notes 2 and 3 and MD&A.
$periods = 'FY25','FY24','FY23','9M26','9M25'
$inputs = [ordered]@{
    Sales = 323905,339247,334697,308193,243866
    TotalRevenueAndOtherIncome = 332238,349585,344582,314319,249930
    PretaxIncome = 41268,48873,52783,47627,33237
    Interest = 603,996,849,705,440
    CashInterestIncludingCapitalized = 1752,1900,1736,1403,1473
    EquityIncome = 5064,6194,6385,3388,4098
    OtherIncome = 3269,4144,3500,2738,1966
    ParentNetIncome = 28844,33680,36010,34121,22343
    ConsolidatedNetIncome = 29764,35063,37354,35375,23155
    DepreciationDepletionInclImpairments = 25993,23442,20641,22263,18278
    CashPPandE = 28358,24306,21919,20175,20908
    WorkingCapitalInvestment = 7728,1826,4255,1641,5000
    StockBasedAwardAmortization = 812,735,565,780,601
    InvestmentsAndAdvances = 4133,3299,2995,1579,973
    OtherInvestingInflows = 3406,1926,1562,1431,949
    AssetSalesAndReturns = 3158,4987,4078,1457,2138
    OperatingCashFlow = 51970,55022,55369,57910,39291
    SharesRepurchasedCash = 20273,19629,17748,15110,14894
}
$segments = @(
    [pscustomobject]@{ Name='Upstream'; Sales25=25396+13993; Sales24=22929+14202; Pretax=6167+25524; Interest=128+40; Equity=19+4340; Other=437+560 }
    [pscustomobject]@{ Name='Energy Products'; Sales25=99073+145378; Sales24=101325+159531; Pretax=4010+5942; Interest=5+37; Equity=139+198; Other=113+849 }
    [pscustomobject]@{ Name='Chemical Products'; Sales25=7594+14615; Sales24=8558+14338; Pretax=978-221; Interest=-2; Equity=135+544; Other=3-10 }
    [pscustomobject]@{ Name='Specialty Products'; Sales25=5502+12269; Sales24=5790+12463; Pretax=1529+2040; Interest=13; Equity=7-52; Other=13+89 }
)
$debtShort = [decimal]4523
$debtLong = [decimal]29727
$cash = [decimal]12153
$undrawn = [decimal]7400 + [decimal]300
$basicShares = [decimal]4079.222444
$beginQuarterBasic = [decimal]4112
$reportedQuarterDilutedAverage = [decimal]4140
$buybackSharesNineMonths = [decimal]99.4
$reportedROCE = [decimal]9.3,[decimal]12.7,[decimal]15.0
$check = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($check, 6) -ne [decimal]82.644628) { throw 'Decimal check failed.' }
"Decimal check: $check"
$operating = foreach ($i in 0..4) {
    [decimal]$inputs.PretaxIncome[$i] + [decimal]$inputs.Interest[$i] - [decimal]$inputs.EquityIncome[$i] - [decimal]$inputs.OtherIncome[$i]
}
$inputs['OperatingIncomeProxy'] = $operating
$inputs['NetInvestmentsAndAdvances'] = @(foreach ($i in 0..4) { [decimal]$inputs.InvestmentsAndAdvances[$i] - [decimal]$inputs.OtherInvestingInflows[$i] })
'Line | TTM | FY25 | FY24 | FY23 | 9M26 | 9M25'
foreach ($key in $inputs.Keys) {
    $v = $inputs[$key]
    $ttm = [decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]
    "$key | $ttm | $($v -join ' | ')"
}
'Segment | External sales FY25 | External sales FY24 | Operating income proxy FY25'
$segmentOperating = [decimal]0
foreach ($segment in $segments) {
    $segmentEbit = [decimal]$segment.Pretax + [decimal]$segment.Interest - [decimal]$segment.Equity - [decimal]$segment.Other
    $segmentOperating += $segmentEbit
    "$($segment.Name) | $($segment.Sales25) | $($segment.Sales24) | $segmentEbit"
}
"Corporate and Financing | 85 | 111 | $([decimal]$operating[0] - $segmentOperating)"
$ttmOperating = [decimal]$operating[0] + [decimal]$operating[3] - [decimal]$operating[4]
$ttmInterest = [decimal]$inputs.Interest[0] + [decimal]$inputs.Interest[3] - [decimal]$inputs.Interest[4]
$restrictedAwardsProxy = $reportedQuarterDilutedAverage - ($beginQuarterBasic + $basicShares) / [decimal]2
"Debt: $($debtShort + $debtLong) | Net debt: $($debtShort + $debtLong - $cash) | Cash plus unused lines (Sep): $($cash + $undrawn)"
"Interest coverage (TTM): $([decimal]::Round($ttmOperating / $ttmInterest, 2)) | FY25: $([decimal]::Round($operating[0] / [decimal]$inputs.Interest[0], 2))"
"Sep30 estimated diluted shares: $([decimal]::Round($basicShares + $restrictedAwardsProxy, 2)) million"
"9M26 cash repurchase per program share: $([decimal]::Round([decimal]$inputs.SharesRepurchasedCash[3] / $buybackSharesNineMonths, 2))"
"FY23-25 simple mean reported ROCE: $(($reportedROCE[0] + $reportedROCE[1] + $reportedROCE[2]) / [decimal]3)%"


$ttmCashInterest = [decimal]$inputs.CashInterestIncludingCapitalized[0] + [decimal]$inputs.CashInterestIncludingCapitalized[3] - [decimal]$inputs.CashInterestIncludingCapitalized[4]
"Cash interest coverage (TTM): $([decimal]::Round($ttmOperating / $ttmCashInterest, 2)) | FY25: $([decimal]::Round($operating[0] / [decimal]$inputs.CashInterestIncludingCapitalized[0], 2))"
"Average program share cost FY25: $([decimal]::Round([decimal]20000 / [decimal]180.1, 2)) | FY24: $([decimal]::Round([decimal]19100 / [decimal]167, 2))"
$units = @(
    @{ Name='Energy Products'; Sales=244451; EBIT=8695; Quantity=[decimal]5.593*[decimal]365 }
    @{ Name='Chemical Products'; Sales=22209; EBIT=83; Quantity=[decimal]21.303 }
    @{ Name='Specialty Products'; Sales=17771; EBIT=3525; Quantity=[decimal]7.791 }
)
foreach ($unit in $units) {
    "$($unit.Name) sales/unit: $([decimal]::Round([decimal]$unit.Sales / $unit.Quantity, 2)) | proxy EBIT/unit: $([decimal]::Round([decimal]$unit.EBIT / $unit.Quantity, 2))"
}
