# Rocket Lab research-stage baseline calculations.
# Monetary inputs are USD thousands unless otherwise noted.
# Sources: Rocket Lab 2025 Form 10-K; 2023 Form 10-K; Q3 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required arithmetic sanity check.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic sanity check failed.' }

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return 'n/m' }
    return ('{0:N1}%' -f (($numerator / $denominator) * [decimal]100))
}

function Ttm([decimal]$fy, [decimal]$cytd, [decimal]$pytd) {
    return $fy + $cytd - $pytd
}

# Annual history: revenue, net income/(loss), D&A, capex, current operating
# working-capital investment, SBC, and gross profit.
$history = @(
    [pscustomobject]@{ Year = 2021; Revenue = [decimal]62237;  NetIncome = [decimal]-117320; DA = [decimal]10851; Capex = [decimal]25699;  WCInvestment = [decimal]1423;   SBC = [decimal]32557; GrossProfit = [decimal]-1893 },
    [pscustomobject]@{ Year = 2022; Revenue = [decimal]210996; NetIncome = [decimal]-135944; DA = [decimal]29947; Capex = [decimal]42412;  WCInvestment = [decimal]37596;  SBC = [decimal]55649; GrossProfit = [decimal]18990 },
    [pscustomobject]@{ Year = 2023; Revenue = [decimal]244592; NetIncome = [decimal]-182571; DA = [decimal]29744; Capex = [decimal]54707;  WCInvestment = [decimal]-9026;  SBC = [decimal]53461; GrossProfit = [decimal]51409 },
    [pscustomobject]@{ Year = 2024; Revenue = [decimal]436214; NetIncome = [decimal]-190175; DA = [decimal]33655; Capex = [decimal]67093;  WCInvestment = [decimal]-62908; SBC = [decimal]56816; GrossProfit = [decimal]116149 },
    [pscustomobject]@{ Year = 2025; Revenue = [decimal]601799; NetIncome = [decimal]-198209; DA = [decimal]43935; Capex = [decimal]156285; WCInvestment = [decimal]63327;  SBC = [decimal]71099; GrossProfit = [decimal]207181 }
)

# TTM bridge inputs: FY2025 + 9M2026 - 9M2025.
$baseline = @(
    [pscustomobject]@{ Line = 'Revenue';             FY2025 = [decimal]601799; CYTD = [decimal]702248;  PYTD = [decimal]422147 },
    [pscustomobject]@{ Line = 'Net income/(loss)';   FY2025 = [decimal]-198209; CYTD = [decimal]-173957; PYTD = [decimal]-145287 },
    [pscustomobject]@{ Line = 'D&A';                 FY2025 = [decimal]43935;  CYTD = [decimal]57651;   PYTD = [decimal]29191 },
    [pscustomobject]@{ Line = 'Capex';               FY2025 = [decimal]156285; CYTD = [decimal]84185;   PYTD = [decimal]106631 },
    [pscustomobject]@{ Line = 'WC investment';       FY2025 = [decimal]63327;  CYTD = [decimal]60638;   PYTD = [decimal]15947 },
    [pscustomobject]@{ Line = 'SBC expense';         FY2025 = [decimal]71099;  CYTD = [decimal]66001;   PYTD = [decimal]52894 }
)

$ttm = @{}
foreach ($row in $baseline) { $ttm[$row.Line] = Ttm $row.FY2025 $row.CYTD $row.PYTD }

# TTM segment bridge.
$segments = @(
    [pscustomobject]@{ Segment='Launch services'; FYRevenue=[decimal]199042; YTDRevenue=[decimal]161323; PYTDRevenue=[decimal]123159; FYCost=[decimal]117772; YTDCost=[decimal]95241; PYTDCost=[decimal]77964 },
    [pscustomobject]@{ Segment='Space systems';   FYRevenue=[decimal]402757; YTDRevenue=[decimal]540925; PYTDRevenue=[decimal]298988; FYCost=[decimal]276846; YTDCost=[decimal]355867; PYTDCost=[decimal]205234 }
)

# Annual segment history for the five latest fiscal years.
$segmentHistory = @(
    [pscustomobject]@{ Year=2021; LaunchRevenue=[decimal]38971;  LaunchCost=[decimal]53827;  SpaceRevenue=[decimal]23266;  SpaceCost=[decimal]10303 },
    [pscustomobject]@{ Year=2022; LaunchRevenue=[decimal]60686;  LaunchCost=[decimal]67640;  SpaceRevenue=[decimal]150310; SpaceCost=[decimal]124366 },
    [pscustomobject]@{ Year=2023; LaunchRevenue=[decimal]71894;  LaunchCost=[decimal]63827;  SpaceRevenue=[decimal]172698; SpaceCost=[decimal]129356 },
    [pscustomobject]@{ Year=2024; LaunchRevenue=[decimal]125376; LaunchCost=[decimal]90786;  SpaceRevenue=[decimal]310838; SpaceCost=[decimal]229279 },
    [pscustomobject]@{ Year=2025; LaunchRevenue=[decimal]199042; LaunchCost=[decimal]117772; SpaceRevenue=[decimal]402757; SpaceCost=[decimal]276846 }
)

# TTM normalization bridge.  Positive amounts are expenses/downward revenue
# effects; negative expense amounts are gains.  Revenue catch-up is presented
# with positive amounts increasing revenue.
$oneOffs = @(
    [pscustomobject]@{ Line='Transaction expense';                 FY2025=[decimal]12271;  CYTD=[decimal]31584; PYTD=[decimal]11504 },
    [pscustomobject]@{ Line='CEO award-cancellation SBC expense'; FY2025=[decimal]0;      CYTD=[decimal]11180; PYTD=[decimal]0 },
    [pscustomobject]@{ Line='Debt-extinguishment expense';        FY2025=[decimal]5926;   CYTD=[decimal]27259; PYTD=[decimal]0 },
    [pscustomobject]@{ Line='Asset-disposal expense/(gain)';      FY2025=[decimal]2613;   CYTD=[decimal]-369;  PYTD=[decimal]2356 },
    [pscustomobject]@{ Line='Contingent-consideration expense/(gain)'; FY2025=[decimal]-10624; CYTD=[decimal]-2058; PYTD=[decimal]0 },
    [pscustomobject]@{ Line='Equity-securities loss';             FY2025=[decimal]0;      CYTD=[decimal]882;   PYTD=[decimal]0 },
    [pscustomobject]@{ Line='Inventory valuation charge';         FY2025=[decimal]0;      CYTD=[decimal]7462;  PYTD=[decimal]0 },
    [pscustomobject]@{ Line='Inventory fair-value step-up';       FY2025=[decimal]0;      CYTD=[decimal]399;   PYTD=[decimal]0 },
    [pscustomobject]@{ Line='Revenue cumulative catch-up increase/(decrease)'; FY2025=[decimal]-7915; CYTD=[decimal]7279; PYTD=[decimal]-4712 }
)

# Current operating working-capital cash-flow components. Positive values are
# sources of cash in the cash-flow statement; investment is the sign-reversed sum.
$wcComponents = @(
    [pscustomobject]@{ Period='FY2025'; Values=@([decimal]667,[decimal]2296,[decimal]-39885,[decimal]-15460,[decimal]10220,[decimal]-1931,[decimal]1523,[decimal]-21606,[decimal]849); ExpectedInvestment=[decimal]63327 },
    [pscustomobject]@{ Period='9M2026'; Values=@([decimal]-68468,[decimal]-60769,[decimal]-83731,[decimal]-20501,[decimal]6892,[decimal]-280,[decimal]11875,[decimal]144485,[decimal]9859); ExpectedInvestment=[decimal]60638 },
    [pscustomobject]@{ Period='9M2025'; Values=@([decimal]-19442,[decimal]12608,[decimal]-25567,[decimal]-17455,[decimal]-1634,[decimal]2671,[decimal]43417,[decimal]-9187,[decimal]-1358); ExpectedInvestment=[decimal]15947 }
)

# Electron mission metrics, USD millions per launch, as reported by the company.
$launchMetrics = @(
    [pscustomobject]@{ Period='2021'; RevenuePerLaunch=[decimal]8.1; CostPerLaunch=[decimal]9.2 },
    [pscustomobject]@{ Period='2022'; RevenuePerLaunch=[decimal]6.7; CostPerLaunch=[decimal]7.5 },
    [pscustomobject]@{ Period='2023'; RevenuePerLaunch=[decimal]7.1; CostPerLaunch=[decimal]7.0 },
    [pscustomobject]@{ Period='2024'; RevenuePerLaunch=[decimal]7.8; CostPerLaunch=[decimal]5.7 },
    [pscustomobject]@{ Period='2025'; RevenuePerLaunch=[decimal]8.5; CostPerLaunch=[decimal]4.8 },
    [pscustomobject]@{ Period='9M 2026'; RevenuePerLaunch=[decimal]8.7; CostPerLaunch=[decimal]4.9 }
)

# Cash and share bridge at the valuation date.
$cash = [decimal]4447665
$currentMarketable = [decimal]160290
$noncurrentMarketable = [decimal]95894
$restrictedCash = [decimal]8414
$minimumOperatingCash = [decimal]350000       # judgment
$iridiumCashEarmarkFloor = [decimal]3000000   # disclosed as more than $3.0bn; floor only
$liquidAssets = $cash + $currentMarketable + $noncurrentMarketable
$grossExcess = $liquidAssets - $minimumOperatingCash
$uncommittedExcessUpperBound = $grossExcess - $iridiumCashEarmarkFloor

$coverCommonExPledged = [decimal]632020915
$pledgedForwardShares = [decimal]7451200
$seriesA = [decimal]40951250
$awards = [decimal]11169834
$convertShares = [decimal]255585
$grossDilutedShares = $coverCommonExPledged + $pledgedForwardShares + $seriesA + $awards + $convertShares

Write-Output ('Known decimal test: 10 / 4 = {0}' -f $known)
Write-Output ''
Write-Output 'TTM baseline (USD thousands)'
foreach ($row in $baseline) {
    $result = $ttm[$row.Line]
    Write-Output ('{0}: {1:N0} + {2:N0} - {3:N0} = {4:N0}' -f $row.Line,$row.FY2025,$row.CYTD,$row.PYTD,$result)
}

Write-Output ''
Write-Output 'Annual history and ratios'
foreach ($row in $history) {
    Write-Output ('{0}: revenue {1:N0}; net margin {2}; gross margin {3}; capex/revenue {4}; D&A/revenue {5}; WC investment/revenue {6}; SBC/revenue {7}' -f $row.Year,$row.Revenue,(Pct $row.NetIncome $row.Revenue),(Pct $row.GrossProfit $row.Revenue),(Pct $row.Capex $row.Revenue),(Pct $row.DA $row.Revenue),(Pct $row.WCInvestment $row.Revenue),(Pct $row.SBC $row.Revenue))
}
Write-Output ('TTM: revenue {0:N0}; net margin {1}; gross margin {2}; capex/revenue {3}; D&A/revenue {4}; WC investment/revenue {5}; SBC/revenue {6}' -f $ttm['Revenue'],(Pct $ttm['Net income/(loss)'] $ttm['Revenue']),(Pct ([decimal]319372) $ttm['Revenue']),(Pct $ttm['Capex'] $ttm['Revenue']),(Pct $ttm['D&A'] $ttm['Revenue']),(Pct $ttm['WC investment'] $ttm['Revenue']),(Pct $ttm['SBC expense'] $ttm['Revenue']))

Write-Output ''
Write-Output 'TTM segments (USD thousands)'
foreach ($row in $segments) {
    $revenue = Ttm $row.FYRevenue $row.YTDRevenue $row.PYTDRevenue
    $cost = Ttm $row.FYCost $row.YTDCost $row.PYTDCost
    $grossProfit = $revenue - $cost
    Write-Output ('{0}: revenue {1:N0}; cost {2:N0}; gross profit {3:N0}; gross margin {4}' -f $row.Segment,$revenue,$cost,$grossProfit,(Pct $grossProfit $revenue))
}

Write-Output ''
Write-Output 'Annual segment history (USD thousands)'
foreach ($row in $segmentHistory) {
    $launchGrossProfit = $row.LaunchRevenue - $row.LaunchCost
    $spaceGrossProfit = $row.SpaceRevenue - $row.SpaceCost
    Write-Output ('{0}: launch revenue {1:N0}, gross profit {2:N0}, margin {3}; space revenue {4:N0}, gross profit {5:N0}, margin {6}' -f $row.Year,$row.LaunchRevenue,$launchGrossProfit,(Pct $launchGrossProfit $row.LaunchRevenue),$row.SpaceRevenue,$spaceGrossProfit,(Pct $spaceGrossProfit $row.SpaceRevenue))
}

Write-Output ''
Write-Output 'TTM one-off and normalization bridge (USD thousands)'
foreach ($row in $oneOffs) {
    $result = Ttm $row.FY2025 $row.CYTD $row.PYTD
    Write-Output ('{0}: {1:N0} + {2:N0} - {3:N0} = {4:N0}' -f $row.Line,$row.FY2025,$row.CYTD,$row.PYTD,$result)
}

Write-Output ''
Write-Output 'Current working-capital component cross-checks (USD thousands)'
foreach ($row in $wcComponents) {
    [decimal]$cashEffect = 0
    foreach ($value in $row.Values) { $cashEffect += $value }
    $investment = -$cashEffect
    Write-Output ('{0}: cash-flow effect {1:N0}; investment {2:N0}' -f $row.Period,$cashEffect,$investment)
    if ($investment -ne $row.ExpectedInvestment) { throw ('Working-capital cross-check failed for {0}' -f $row.Period) }
}

Write-Output ''
Write-Output ('FAA FY2025 licensed-launch count share: 15 / 195 = {0}' -f (Pct ([decimal]15) ([decimal]195)))

Write-Output ''
Write-Output 'Electron per-launch unit economics (USD millions)'
foreach ($row in $launchMetrics) {
    $contribution = $row.RevenuePerLaunch - $row.CostPerLaunch
    Write-Output ('{0}: revenue {1:N1}; cost {2:N1}; contribution {3:N1}; contribution margin {4}' -f $row.Period,$row.RevenuePerLaunch,$row.CostPerLaunch,$contribution,(Pct $contribution $row.RevenuePerLaunch))
}

Write-Output ''
Write-Output 'Liquid assets and excess-asset judgments (USD thousands)'
Write-Output ('Cash + marketable securities: {0:N0} + {1:N0} + {2:N0} = {3:N0}' -f $cash,$currentMarketable,$noncurrentMarketable,$liquidAssets)
Write-Output ('Gross excess above $350m operating minimum: {0:N0} - {1:N0} = {2:N0}' -f $liquidAssets,$minimumOperatingCash,$grossExcess)
Write-Output ('Uncommitted excess upper bound after >$3.0bn Iridium floor: {0:N0} - {1:N0} = {2:N0}' -f $grossExcess,$iridiumCashEarmarkFloor,$uncommittedExcessUpperBound)
Write-Output ('Restricted cash excluded: {0:N0}' -f $restrictedCash)

Write-Output ''
Write-Output 'Gross diluted share bridge (shares)'
Write-Output ('{0:N0} + {1:N0} + {2:N0} + {3:N0} + {4:N0} = {5:N0}' -f $coverCommonExPledged,$pledgedForwardShares,$seriesA,$awards,$convertShares,$grossDilutedShares)

# Cross-checks against disclosed totals.
if ($ttm['Revenue'] -ne [decimal]881900) { throw 'Revenue TTM cross-check failed.' }
if ($ttm['Net income/(loss)'] -ne [decimal]-226879) { throw 'Net-loss TTM cross-check failed.' }
if ($ttm['D&A'] -ne [decimal]72395) { throw 'D&A TTM cross-check failed.' }
if ($ttm['Capex'] -ne [decimal]133839) { throw 'Capex TTM cross-check failed.' }
if ($ttm['WC investment'] -ne [decimal]108018) { throw 'Working-capital TTM cross-check failed.' }
if ($ttm['SBC expense'] -ne [decimal]84206) { throw 'SBC TTM cross-check failed.' }
