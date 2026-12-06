# Vertiv (VRT) research-stage baseline calculations
# All dollar inputs are USD millions and come from SEC filings cited in the report.

$ErrorActionPreference = 'Stop'

# Known-value test required by the analytical policy.
$test = [decimal]1.2 + [decimal]3.4
if ($test -ne [decimal]4.6) { throw 'Decimal arithmetic test failed.' }

$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]4998.1; GrossProfit=[decimal]1522.7; OperatingProfit=[decimal]259.9;  NetIncome=[decimal]119.6; DA=[decimal]227.0; Capex=[decimal]84.6;  WcCashContribution=[decimal]-132.8; SBC=[decimal]23.2 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]5691.5; GrossProfit=[decimal]1616.1; OperatingProfit=[decimal]223.4;  NetIncome=[decimal]76.6;  DA=[decimal]302.4; Capex=[decimal]111.0; WcCashContribution=[decimal]-449.2; SBC=[decimal]24.7 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]6863.2; GrossProfit=[decimal]2400.5; OperatingProfit=[decimal]872.2;  NetIncome=[decimal]460.2; DA=[decimal]271.0; Capex=[decimal]134.6; WcCashContribution=[decimal]66.7;   SBC=[decimal]25.0 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]8011.8; GrossProfit=[decimal]2934.2; OperatingProfit=[decimal]1367.4; NetIncome=[decimal]495.8; DA=[decimal]277.0; Capex=[decimal]184.1; WcCashContribution=[decimal]114.1;  SBC=[decimal]34.6 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]10229.9;GrossProfit=[decimal]3715.2; OperatingProfit=[decimal]1829.7; NetIncome=[decimal]1332.8;DA=[decimal]308.6; Capex=[decimal]226.4; WcCashContribution=[decimal]339.3;  SBC=[decimal]45.9 }
)

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [math]::Round(($numerator / $denominator) * [decimal]100, 2)
}

"Known decimal test: 1.2 + 3.4 = $test"
""
"Five-year history and ratios"
$history | ForEach-Object {
    $wcInvestment = -$_.WcCashContribution
    [pscustomobject]@{
        Year = $_.Year
        Revenue = $_.Revenue
        GrossMarginPct = Pct $_.GrossProfit $_.Revenue
        OperatingMarginPct = Pct $_.OperatingProfit $_.Revenue
        NetIncome = $_.NetIncome
        NetMarginPct = Pct $_.NetIncome $_.Revenue
        DA = $_.DA
        DAPctRevenue = Pct $_.DA $_.Revenue
        Capex = $_.Capex
        CapexPctRevenue = Pct $_.Capex $_.Revenue
        WcInvestment = $wcInvestment
        WcInvestmentPctRevenue = Pct $wcInvestment $_.Revenue
        SBC = $_.SBC
        SBCPctRevenue = Pct $_.SBC $_.Revenue
    }
} | Format-Table -AutoSize

# TTM bridge: FY 2025 + nine months ended September 30, 2026 - prior-year period.
$fy = [ordered]@{
    Revenue=[decimal]10229.9; NetIncome=[decimal]1332.8; DA=[decimal]308.6;
    Capex=[decimal]226.4; WcCashContribution=[decimal]339.3; SBC=[decimal]45.9; OtherReinvestment=[decimal]1184.8; NetBorrowing=[decimal]-20.9
}
$cy = [ordered]@{
    Revenue=[decimal]10236.6; NetIncome=[decimal]1652.4; DA=[decimal]331.4;
    Capex=[decimal]430.3; WcCashContribution=[decimal]540.5; SBC=[decimal]50.5; OtherReinvestment=[decimal]278.1; NetBorrowing=[decimal]12.0
}
$py = [ordered]@{
    Revenue=[decimal]7349.9; NetIncome=[decimal]887.2; DA=[decimal]220.3;
    Capex=[decimal]131.4; WcCashContribution=[decimal]-166.7; SBC=[decimal]38.7; OtherReinvestment=[decimal]195.7; NetBorrowing=[decimal]-15.7
}

$ttm = [ordered]@{}
foreach ($line in $fy.Keys) { $ttm[$line] = $fy[$line] + $cy[$line] - $py[$line] }
$ttmWcInvestment = -$ttm.WcCashContribution

""
"TTM bridge (FY2025 + 9M2026 - 9M2025)"
foreach ($line in $fy.Keys) {
    "{0,-22} {1,10:N1} + {2,10:N1} - {3,10:N1} = {4,10:N1}" -f $line,$fy[$line],$cy[$line],$py[$line],$ttm[$line]
}
"{0,-22} {1,10:N1}" -f 'WcInvestment', $ttmWcInvestment

# Mechanical, unnormalized owner cash flow. Net cash acquisitions are the
# identified "other reinvestment" required by the owner-cash policy.
$ownerCashFlowBeforeOtherReinvestment = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttmWcInvestment + $ttm.NetBorrowing
$ownerCashFlow = $ownerCashFlowBeforeOtherReinvestment - $ttm.OtherReinvestment
""
"Mechanical TTM owner cash flow (unnormalized)"
"Before other reinvestment: net income {0:N1} + D&A {1:N1} - capex {2:N1} - WC investment ({3:N1}) + net borrowing {4:N1} = {5:N1}" -f $ttm.NetIncome,$ttm.DA,$ttm.Capex,$ttmWcInvestment,$ttm.NetBorrowing,$ownerCashFlowBeforeOtherReinvestment
"After net cash acquisitions: {0:N1} - other reinvestment {1:N1} = {2:N1}" -f $ownerCashFlowBeforeOtherReinvestment,$ttm.OtherReinvestment,$ownerCashFlow

# Product/service gross margins from the 2025 Form 10-K income statement.
$unitEconomics = @(
    [pscustomobject]@{ Year=2024; ProductRevenue=[decimal]6393.6; ProductCost=[decimal]4099.4; ServiceRevenue=[decimal]1618.2; ServiceCost=[decimal]978.2 },
    [pscustomobject]@{ Year=2025; ProductRevenue=[decimal]8390.6; ProductCost=[decimal]5447.2; ServiceRevenue=[decimal]1839.3; ServiceCost=[decimal]1067.5 },
    [pscustomobject]@{
        Year='TTM';
        ProductRevenue=([decimal]8390.6 + [decimal]8419.6 - [decimal]6030.1);
        ProductCost=([decimal]5447.2 + [decimal]5307.7 - [decimal]3980.8);
        ServiceRevenue=([decimal]1839.3 + [decimal]1817.0 - [decimal]1319.8);
        ServiceCost=([decimal]1067.5 + [decimal]1050.9 - [decimal]775.3)
    }
)

""
"Product and service unit-economics proxy"
$unitEconomics | ForEach-Object {
    $productGrossProfit = $_.ProductRevenue - $_.ProductCost
    $serviceGrossProfit = $_.ServiceRevenue - $_.ServiceCost
    [pscustomobject]@{
        Year = $_.Year
        ProductGrossProfit = $productGrossProfit
        ProductGrossMarginPct = Pct $productGrossProfit $_.ProductRevenue
        ServiceGrossProfit = $serviceGrossProfit
        ServiceGrossMarginPct = Pct $serviceGrossProfit $_.ServiceRevenue
        ServiceMarginPremiumPts = [math]::Round((Pct $serviceGrossProfit $_.ServiceRevenue) - (Pct $productGrossProfit $_.ProductRevenue), 2)
    }
} | Format-Table -AutoSize

# Reported 2025 after-tax return on invested capital. This is only a broad
# company-level proxy: the December 2025 PurgeRite acquisition entered the
# balance sheet with less than one month of earnings.
$operatingProfit2025 = [decimal]1829.7
$pretaxIncome2025 = [decimal]1741.9
$incomeTax2025 = [decimal]409.1
$taxRate2025 = $incomeTax2025 / $pretaxIncome2025
$nopat2025 = $operatingProfit2025 * ([decimal]1 - $taxRate2025)
$investedCapital2024 = [decimal]2434.3 + [decimal]2928.2 - [decimal]1227.6
$investedCapital2025 = [decimal]3941.3 + [decimal]2913.0 - [decimal]1827.9
$averageInvestedCapital = ($investedCapital2024 + $investedCapital2025) / [decimal]2
$reportedRoic = $nopat2025 / $averageInvestedCapital

""
"Reported 2025 ROIC proxy"
"Tax rate = 409.1 / 1,741.9 = {0:N2}%" -f ($taxRate2025 * [decimal]100)
"NOPAT = 1,829.7 x (1 - tax rate) = {0:N1}" -f $nopat2025
"2024 invested capital = 2,434.3 + 2,928.2 - 1,227.6 = {0:N1}" -f $investedCapital2024
"2025 invested capital = 3,941.3 + 2,913.0 - 1,827.9 = {0:N1}" -f $investedCapital2025
"Average invested capital = {0:N1}; reported ROIC = {1:N2}%" -f $averageInvestedCapital,($reportedRoic * [decimal]100)

# Valuation-date diluted share count: latest cover-page shares plus the exact
# incremental dilutive equity-award effect from the latest quarter.
$coverShares = [decimal]385060421
$q3DilutiveAwards = [decimal]7686353
$dilutedShares = $coverShares + $q3DilutiveAwards

""
"Valuation-date diluted shares"
"385,060,421 cover shares + 7,686,353 Q3 dilutive awards = {0:N0}" -f $dilutedShares

# Excess-assets bridge adjusted for the material post-balance-sheet UIG close.
$cash = [decimal]3512.9
$shortInvestments = [decimal]198.8
$uigUpfront = [decimal]1450.0
$minimumOperatingCash = [decimal]750.0
$proFormaLiquidAssets = $cash + $shortInvestments - $uigUpfront
$excessAssets = $proFormaLiquidAssets - $minimumOperatingCash
$minimumCashPctRevenue = Pct $minimumOperatingCash $ttm.Revenue
$minimumCashWeeksRevenue = ($minimumOperatingCash / $ttm.Revenue) * [decimal]52

""
"Excess-assets bridge (UIG earn-out excluded because it is contingent)"
"3,512.9 cash + 198.8 short investments - 1,450.0 UIG upfront = {0:N1} pro forma liquid assets" -f $proFormaLiquidAssets
"Pro forma liquid assets {0:N1} - judgmental minimum operating cash 750.0 = {1:N1} excess assets" -f $proFormaLiquidAssets,$excessAssets
"Minimum operating cash is {0:N2}% of TTM revenue, or {1:N2} weeks of revenue" -f $minimumCashPctRevenue,$minimumCashWeeksRevenue

# Identified TTM non-recurring items. Positive values are expenses/losses unless
# the label says gain. These are identification bridges, not automatic earnings
# normalization; tax and operational recurrence require separate judgment.
$ttmRestructuring = [decimal]54.5 + [decimal]-8.6 - [decimal]33.7
$ttmContingentConsideration = [decimal]4.9 + [decimal]96.1 - [decimal]0.0
$ttmMAndA = [decimal]5.2 + [decimal]6.9 - [decimal]0.0
$ttmDebtExtinguishment = [decimal]1.7 + [decimal]6.2 - [decimal]1.7
$ttmSecuritiesGain = [decimal]0.0 + [decimal]18.1 - [decimal]0.0

""
"TTM identified non-recurring-item bridges"
"Restructuring expense = 54.5 + (-8.6) - 33.7 = {0:N1}" -f $ttmRestructuring
"Contingent-consideration expense = 4.9 + 96.1 - 0.0 = {0:N1}" -f $ttmContingentConsideration
"M&A expense = 5.2 + 6.9 - 0.0 = {0:N1}" -f $ttmMAndA
"Debt-extinguishment loss = 1.7 + 6.2 - 1.7 = {0:N1}" -f $ttmDebtExtinguishment
"Measurement-alternative securities gain = 0.0 + 18.1 - 0.0 = {0:N1}" -f $ttmSecuritiesGain

# Capital-allocation amounts used in the report.
$dividends = @(
    [pscustomobject]@{ Year=2021; CashPaid=[decimal]3.8 },
    [pscustomobject]@{ Year=2022; CashPaid=[decimal]3.8 },
    [pscustomobject]@{ Year=2023; CashPaid=[decimal]9.5 },
    [pscustomobject]@{ Year=2024; CashPaid=[decimal]42.2 },
    [pscustomobject]@{ Year=2025; CashPaid=[decimal]66.6 },
    [pscustomobject]@{ Year=2026; CashPaid=[decimal]71.8 }
)

""
"Cash dividends (2026 is nine months)"
$dividends | Format-Table -AutoSize
