$ErrorActionPreference = 'Stop'

# USD millions. 2025 Form 10-K operations and cash flows, and Q3 2026 Form 10-Q comparative statements.
$annual = @(
    [ordered]@{ Period='FY 2025'; Revenue=1944; Product=1818; OtherRevenue=126; EBIT=-3074; NetIncome=-2822; CostOfSales=868; Research=3132; SGA=1018; DA=215; Capex=192; SBC=483; CFO=-1873; Acquisitions=0; Intangible=10; EquityInvestments=0; WC=@(156,153,-34,-92,-2,41) },
    [ordered]@{ Period='FY 2024'; Revenue=3236; Product=3109; OtherRevenue=127; EBIT=-3945; NetIncome=-3561; CostOfSales=1464; Research=4543; SGA=1174; DA=189; Capex=1051; SBC=429; CFO=-3004; Acquisitions=0; Intangible=0; EquityInvestments=0; WC=@(534,145,83,-69,-385,-439) },
    [ordered]@{ Period='FY 2023'; Revenue=6848; Product=6671; OtherRevenue=177; EBIT=-4239; NetIncome=-4714; CostOfSales=4693; Research=4845; SGA=1549; DA=621; Capex=707; SBC=305; CFO=-3118; Acquisitions=85; Intangible=0; EquityInvestments=23; WC=@(493,1802,747,13,-340,-2060) }
)
$ytd2026 = [ordered]@{ Period='9M 2026'; Revenue=1847; Product=1719; OtherRevenue=128; EBIT=-2073; NetIncome=-1963; CostOfSales=1366; Research=1883; SGA=671; DA=190; Capex=146; SBC=351; CFO=-2715; Acquisitions=0; Intangible=74; EquityInvestments=0; WC=@(-1184,-28,-159,-32,35,160) }
$ytd2025 = [ordered]@{ Period='9M 2025'; Revenue=1266; Product=1172; OtherRevenue=94; EBIT=-2217; NetIncome=-1996; CostOfSales=416; Research=2357; SGA=710; DA=148; Capex=153; SBC=370; CFO=-2803; Acquisitions=0; Intangible=10; EquityInvestments=0; WC=@(-703,-84,-213,-114,-196,108) }
$settlementCharge = [decimal]876
$settlementIntangibleAmortization = [decimal]14
$settlementOperatingCash = [decimal]876
$cashAndInvestments = [decimal[]]@(1195,3976,2805)
$securedPrincipal = [decimal]600
$convertiblePrincipal = [decimal]3000
$quarterEndCashCoupon = [decimal]0.0923
$novemberSpreadReduction = [decimal]0.0075
$basicOutstandingMillions = [decimal]404.620975
$fy2024YearEndSharesMillions = [decimal]386
$quarterlyEquityAwardIncrementMillions = [decimal]24
$conversionSharesPerThousand = [decimal]4.7487
$q3ProductSales = [decimal]1273
$q3CostOfSales = [decimal]318
$ytd2026Europe = [decimal]569
$ytd2025Europe = [decimal]16
$ytd2026Covid = [decimal]1680
$ytd2025Covid = [decimal]1168
$fy2025Covid = [decimal]1810
$fy2024PriorSeasonTrueUp = [decimal]216

$known = [decimal]100 / ([decimal]1.1 * [decimal]1.1)
if ([decimal]::Round($known, 2) -ne [decimal]82.64) { throw 'Decimal check failed.' }

# WC amounts follow the cash flow statement signs. Investment is cash use, hence negative of their sum.
foreach ($period in @($annual) + @($ytd2026,$ytd2025)) {
    $workingCapitalInvestment = [decimal]0
    foreach ($amount in $period.WC) { $workingCapitalInvestment -= [decimal]$amount }
    $period.WorkingCapitalInvestment = $workingCapitalInvestment
    $period.Remove('WC')
}
$trailing = [ordered]@{ Period='LTM September 2026' }
foreach ($line in $annual[0].Keys) {
    if ($line -eq 'Period') { continue }
    $trailing[$line] = [decimal]$annual[0][$line] + [decimal]$ytd2026[$line] - [decimal]$ytd2025[$line]
}
foreach ($period in @($trailing) + @($annual) + @($ytd2026,$ytd2025)) {
    [pscustomobject]$period | Format-List | Out-String | Write-Output
}

$liquidity = [decimal]0
foreach ($balance in $cashAndInvestments) { $liquidity += $balance }
$cashInterestRunRate = $securedPrincipal * ($quarterEndCashCoupon - $novemberSpreadReduction)
$debt = $securedPrincipal + $convertiblePrincipal
$awardDiluted = $basicOutstandingMillions + $quarterlyEquityAwardIncrementMillions
$initialConversionShares = $convertiblePrincipal * $conversionSharesPerThousand / [decimal]1000
$normalizedEbit = $trailing.EBIT + $settlementCharge
"Settlement-charge-adjusted EBIT (TTM, USDm): $normalizedEbit"
"EBIT also excluding temporary settlement amortization (TTM, USDm): $($normalizedEbit + $settlementIntangibleAmortization)"
"Operating cash flow excluding settlement cash classified as operating (TTM, USDm): $($trailing.CFO + $settlementOperatingCash)"
"Cash and investments (USDm): $liquidity. Debt principal (USDm): $debt. Net cash and investments before leases (USDm): $($liquidity - $debt)"
"Secured cash interest run rate after amendment, holding benchmark rate constant (USDm): $cashInterestRunRate"
"EBIT coverage at that cash interest run rate (raw, adjusted): $([decimal]::Round($trailing.EBIT / $cashInterestRunRate, 2))x, $([decimal]::Round($normalizedEbit / $cashInterestRunRate, 2))x"
"Shares (millions): basic $basicOutstandingMillions, award-diluted proxy $awardDiluted, full initial conversion increment $initialConversionShares, gross if-converted proxy $($awardDiluted + $initialConversionShares)"
"Growth in basic shares since FY24 end: $('{0:P1}' -f ($basicOutstandingMillions / $fy2024YearEndSharesMillions - [decimal]1))"
"Q3 product gross margin: $('{0:P1}' -f (($q3ProductSales - $q3CostOfSales) / $q3ProductSales))"
"9M Europe product growth (USDm): $($ytd2026Europe - $ytd2025Europe); worldwide product growth: $($ytd2026.Product - $ytd2025.Product)"
"TTM COVID net product sales (USDm): $($fy2025Covid + $ytd2026Covid - $ytd2025Covid)"
"FY24 revenue excluding prior-season estimate change (USDm): $($annual[1].Revenue - $fy2024PriorSeasonTrueUp)"
