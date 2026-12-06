# ServiceNow (NOW) research-stage baseline calculations.
# Units are USD millions except shares (millions), ratios, and per-customer figures.
# Source inputs: ServiceNow 2021-2025 Forms 10-K and 2026 Q3 Form 10-Q.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [math]::Round([decimal]100 * $numerator / $denominator, 2)
}

function Ttm([decimal]$fy, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fy + $currentYtd - $priorYtd
}

# Small known-value decimal test required before relying on the bridges below.
$knownTest = [decimal]100 + [decimal]50 - [decimal]25
if ($knownTest -ne [decimal]125) { throw 'Known decimal arithmetic test failed.' }

# Fiscal-year history.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]5896; GrossProfit=[decimal]4543; OperatingIncome=[decimal]257; NetIncome=[decimal]230; DA=[decimal]472; Capex=[decimal]392; SBC=[decimal]1131; AR=[decimal]-401; DeferredCommissions=[decimal]-565; Prepaids=[decimal]-93; AP=[decimal]55; DeferredRevenue=[decimal]960; Accrued=[decimal]102; Repurchases=[decimal]0; Acquisitions=[decimal]785 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]7245; GrossProfit=[decimal]5672; OperatingIncome=[decimal]355; NetIncome=[decimal]325; DA=[decimal]433; Capex=[decimal]550; SBC=[decimal]1401; AR=[decimal]-340; DeferredCommissions=[decimal]-566; Prepaids=[decimal]-39; AP=[decimal]172; DeferredRevenue=[decimal]904; Accrued=[decimal]43; Repurchases=[decimal]0; Acquisitions=[decimal]91 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]8971; GrossProfit=[decimal]7050; OperatingIncome=[decimal]762; NetIncome=[decimal]1731; DA=[decimal]562; Capex=[decimal]694; SBC=[decimal]1604; AR=[decimal]-300; DeferredCommissions=[decimal]-717; Prepaids=[decimal]-203; AP=[decimal]-142; DeferredRevenue=[decimal]1085; Accrued=[decimal]176; Repurchases=[decimal]538; Acquisitions=[decimal]279 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]10984; GrossProfit=[decimal]8697; OperatingIncome=[decimal]1364; NetIncome=[decimal]1425; DA=[decimal]564; Capex=[decimal]852; SBC=[decimal]1746; AR=[decimal]-254; DeferredCommissions=[decimal]-713; Prepaids=[decimal]-332; AP=[decimal]-52; DeferredRevenue=[decimal]1179; Accrued=[decimal]107; Repurchases=[decimal]696; Acquisitions=[decimal]113 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]13278; GrossProfit=[decimal]10295; OperatingIncome=[decimal]1824; NetIncome=[decimal]1748; DA=[decimal]738; Capex=[decimal]868; SBC=[decimal]1955; AR=[decimal]-312; DeferredCommissions=[decimal]-758; Prepaids=[decimal]-384; AP=[decimal]55; DeferredRevenue=[decimal]1179; Accrued=[decimal]249; Repurchases=[decimal]1840; Acquisitions=[decimal]1084 }
)

foreach ($row in $history) {
    # A positive filing cash-flow change is a cash source, so investment is its negative.
    $cashChange = $row.AR + $row.DeferredCommissions + $row.Prepaids + $row.AP + $row.DeferredRevenue + $row.Accrued
    $wcInvestment = -$cashChange
    $row | Add-Member NoteProperty WcCashChange $cashChange
    $row | Add-Member NoteProperty WcInvestment $wcInvestment
}

# TTM bridge: FY 2025 + nine months ended 2026-09-30 - nine months ended 2025-09-30.
$fy25 = [ordered]@{ Revenue=[decimal]13278; NetIncome=[decimal]1748; OperatingIncome=[decimal]1824; DA=[decimal]738; Capex=[decimal]868; SBC=[decimal]1955; AR=[decimal]-312; DeferredCommissions=[decimal]-758; Prepaids=[decimal]-384; AP=[decimal]55; DeferredRevenue=[decimal]1179; Accrued=[decimal]249 }
$ytd26 = [ordered]@{ Revenue=[decimal]11863; NetIncome=[decimal]1044; OperatingIncome=[decimal]1050; DA=[decimal]1055; Capex=[decimal]346; SBC=[decimal]1846; AR=[decimal]442; DeferredCommissions=[decimal]-589; Prepaids=[decimal]-221; AP=[decimal]81; DeferredRevenue=[decimal]-845; Accrued=[decimal]-122 }
$ytd25 = [ordered]@{ Revenue=[decimal]9710; NetIncome=[decimal]1347; OperatingIncome=[decimal]1381; DA=[decimal]526; Capex=[decimal]630; SBC=[decimal]1461; AR=[decimal]740; DeferredCommissions=[decimal]-462; Prepaids=[decimal]-199; AP=[decimal]48; DeferredRevenue=[decimal]-713; Accrued=[decimal]-211 }

$fy25WcCash = $fy25.AR + $fy25.DeferredCommissions + $fy25.Prepaids + $fy25.AP + $fy25.DeferredRevenue + $fy25.Accrued
$ytd26WcCash = $ytd26.AR + $ytd26.DeferredCommissions + $ytd26.Prepaids + $ytd26.AP + $ytd26.DeferredRevenue + $ytd26.Accrued
$ytd25WcCash = $ytd25.AR + $ytd25.DeferredCommissions + $ytd25.Prepaids + $ytd25.AP + $ytd25.DeferredRevenue + $ytd25.Accrued
$fy25WcInvestment = -$fy25WcCash
$ytd26WcInvestment = -$ytd26WcCash
$ytd25WcInvestment = -$ytd25WcCash

$ttm = [ordered]@{
    Revenue = Ttm $fy25.Revenue $ytd26.Revenue $ytd25.Revenue
    NetIncome = Ttm $fy25.NetIncome $ytd26.NetIncome $ytd25.NetIncome
    OperatingIncome = Ttm $fy25.OperatingIncome $ytd26.OperatingIncome $ytd25.OperatingIncome
    DA = Ttm $fy25.DA $ytd26.DA $ytd25.DA
    Capex = Ttm $fy25.Capex $ytd26.Capex $ytd25.Capex
    SBC = Ttm $fy25.SBC $ytd26.SBC $ytd25.SBC
    WcInvestment = Ttm $fy25WcInvestment $ytd26WcInvestment $ytd25WcInvestment
}

# Debt cash flows and acquisition reinvestment are kept separate because the 2026
# acquisition financing is non-recurring and should not inflate normalized owner cash.
$fy25NetBorrowing = [decimal]0
$ytd26NetBorrowing = [decimal]3943 + [decimal]3991 - [decimal]4000 + [decimal]4529 - [decimal]2484
$ytd25NetBorrowing = [decimal]0
$ttmNetBorrowing = Ttm $fy25NetBorrowing $ytd26NetBorrowing $ytd25NetBorrowing
$fy25Acquisitions = [decimal]1084
$ytd26Acquisitions = [decimal]9167
$ytd25Acquisitions = [decimal]215
$ttmAcquisitions = Ttm $fy25Acquisitions $ytd26Acquisitions $ytd25Acquisitions
$ttmOwnerCashBeforeAcquisitions = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WcInvestment + $ttmNetBorrowing
$ttmOwnerCashAfterAcquisitions = $ttmOwnerCashBeforeAcquisitions - $ttmAcquisitions

# Diluted share proxy at valuation date.
$coverShares = [decimal]1037.917
$q3DilutiveEffect = [decimal]8.069
$dilutedShareProxy = $coverShares + $q3DilutiveEffect

# Balance sheet and operating context.
$cash = [decimal]2393
$currentMarketable = [decimal]2214
$longMarketable = [decimal]2354
$liquidAssets = $cash + $currentMarketable + $longMarketable
$minimumOperatingCash = [decimal]1500
$excessLiquidAssets = $liquidAssets - $minimumOperatingCash
$strategicInvestments = [decimal]2050
$grossDebtPrincipal = [decimal]7600
$netDebtVsExcessLiquid = $grossDebtPrincipal - $excessLiquidAssets

$customerCount = [decimal]8700
$largeCustomerCountFy25 = [decimal]603
$largeCustomerAcvFloor = $largeCustomerCountFy25 * [decimal]5
$revenuePerCustomerThousands = [decimal]1000 * $fy25.Revenue / $customerCount

# Capital allocation checks.
$repurchases2023ToYtd26 = [decimal]538 + [decimal]696 + [decimal]1840 + [decimal]2225
$sbc2021ToYtd26 = [decimal]1131 + [decimal]1401 + [decimal]1604 + [decimal]1746 + [decimal]1955 + [decimal]1846
$acquisitionCash2021ToYtd26 = [decimal]785 + [decimal]91 + [decimal]279 + [decimal]113 + [decimal]1084 + [decimal]9167
$capex2021ToYtd26 = [decimal]392 + [decimal]550 + [decimal]694 + [decimal]852 + [decimal]868 + [decimal]346
$shareGrowth = ([decimal]1037.917 / [decimal]998.040) - [decimal]1

# Four-year CAGRs use repeated decimal multiplication only for the verification rebuild.
$revenueCagr = [math]::Pow([double]($fy25.Revenue / [decimal]5896), [double]([decimal]1 / [decimal]4)) - 1
$cagrFactor = [decimal]1 + [decimal]$revenueCagr
$rebuild = [decimal]5896
1..4 | ForEach-Object { $rebuild = $rebuild * $cagrFactor }

"TTM bridge (USD millions)"
"Known decimal test: 100 + 50 - 25 = $knownTest (PASS)"
"Line|FY2025|9M2026|9M2025|TTM"
"Revenue|$($fy25.Revenue)|$($ytd26.Revenue)|$($ytd25.Revenue)|$($ttm.Revenue)"
"Net income|$($fy25.NetIncome)|$($ytd26.NetIncome)|$($ytd25.NetIncome)|$($ttm.NetIncome)"
"Operating income|$($fy25.OperatingIncome)|$($ytd26.OperatingIncome)|$($ytd25.OperatingIncome)|$($ttm.OperatingIncome)"
"D&A|$($fy25.DA)|$($ytd26.DA)|$($ytd25.DA)|$($ttm.DA)"
"Capex|$($fy25.Capex)|$($ytd26.Capex)|$($ytd25.Capex)|$($ttm.Capex)"
"SBC expense|$($fy25.SBC)|$($ytd26.SBC)|$($ytd25.SBC)|$($ttm.SBC)"
"Working-capital investment|$fy25WcInvestment|$ytd26WcInvestment|$ytd25WcInvestment|$($ttm.WcInvestment)"
"Net borrowing|$fy25NetBorrowing|$ytd26NetBorrowing|$ytd25NetBorrowing|$ttmNetBorrowing"
"Cash acquisitions|$fy25Acquisitions|$ytd26Acquisitions|$ytd25Acquisitions|$ttmAcquisitions"
"WC cash-change checks|$fy25WcCash|$ytd26WcCash|$ytd25WcCash|n/a"
"TTM operating margin=$(Pct $ttm.OperatingIncome $ttm.Revenue)%"
"TTM SBC/revenue=$(Pct $ttm.SBC $ttm.Revenue)%"
"Mechanical owner cash before cash acquisitions=$ttmOwnerCashBeforeAcquisitions; after cash acquisitions=$ttmOwnerCashAfterAcquisitions"
""
"Fiscal-year history"
"Year|Gross margin|Operating margin|Net margin|D&A/revenue|Capex/revenue|WC investment/revenue|SBC/revenue|WC investment"
foreach ($row in $history) {
    "$($row.Year)|$(Pct $row.GrossProfit $row.Revenue)%|$(Pct $row.OperatingIncome $row.Revenue)%|$(Pct $row.NetIncome $row.Revenue)%|$(Pct $row.DA $row.Revenue)%|$(Pct $row.Capex $row.Revenue)%|$(Pct $row.WcInvestment $row.Revenue)%|$(Pct $row.SBC $row.Revenue)%|$($row.WcInvestment)"
}
""
"Shares and balance sheet"
"Cover shares=$coverShares; Q3 dilutive effect=$q3DilutiveEffect; diluted proxy=$dilutedShareProxy"
"Liquid assets=$liquidAssets; minimum operating cash=$minimumOperatingCash; excess liquid assets=$excessLiquidAssets"
"Strategic investments=$strategicInvestments; gross debt principal=$grossDebtPrincipal; net debt vs excess liquid=$netDebtVsExcessLiquid"
""
"Operating and capital-allocation checks"
"FY2025 revenue/customer proxy (USD thousands)=$([math]::Round($revenuePerCustomerThousands,1))"
"603 customers x USD5m minimum ACV=$largeCustomerAcvFloor; percent of FY2025 subscription revenue=$(Pct $largeCustomerAcvFloor ([decimal]12883))%"
"Repurchases 2023-9M2026=$repurchases2023ToYtd26"
"SBC expense 2021-9M2026=$sbc2021ToYtd26"
"Acquisition cash 2021-9M2026=$acquisitionCash2021ToYtd26"
"Capex 2021-9M2026=$capex2021ToYtd26"
"Shares outstanding growth 2021 year-end to 2026-09-30=$([math]::Round([decimal]100*$shareGrowth,2))%"
"Revenue CAGR 2021-2025=$([math]::Round([decimal]100*[decimal]$revenueCagr,2))%; rebuilt FY2025=$([math]::Round($rebuild,2))"
