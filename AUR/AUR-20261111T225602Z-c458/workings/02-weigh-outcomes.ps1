# Aurora Innovation (AUR) - Stage 02 Weigh calculations
# All currency figures are USD millions unless explicitly stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-value arithmetic test required by the analytical policy.
[decimal]$test = ([decimal]2 + [decimal]3) * [decimal]4
if ($test -ne [decimal]20) { throw "Decimal arithmetic test failed." }

# Management's Investor Day unit inputs (2026-09-23).
[decimal]$taasMilesPerTruck = 200000
[decimal]$taasRevenuePerMile = 2.00
[decimal]$daasMilesPerTruck = 250000
[decimal]$daasRevenuePerMile = 0.85
[decimal]$management2030Trucks = 30000
[decimal]$management2030Revenue = 5000

[decimal]$taasRevenuePerTruckMillions = $taasMilesPerTruck * $taasRevenuePerMile / 1000000
[decimal]$daasRevenuePerTruckMillions = $daasMilesPerTruck * $daasRevenuePerMile / 1000000
[decimal]$revenueAtThirtyThousandMillions = $management2030Trucks * $daasRevenuePerTruckMillions
[decimal]$impliedPriceAtFiveBillion = $management2030Revenue * 1000000 / ($management2030Trucks * $daasMilesPerTruck)

# September 2026 liquidity and a funding-gap illustration.
[decimal]$sepCashAndShortTermInvestments = 1034
[decimal]$q4CashUseGuidance = 250
[decimal]$minimumOperatingLiquidity = 300 # judgment carried from Stage 01
[decimal]$postQ4Liquidity = $sepCashAndShortTermInvestments - $q4CashUseGuidance
[decimal]$postQ4UsableLiquidity = $postQ4Liquidity - $minimumOperatingLiquidity

# Illustrative 2027 bridge. Revenue and capex are management targets; the other
# expense inputs are judgments anchored to the Investor Day statement that R&D
# stays around its current level while G&A rises. This is not a forecast or DCF.
[decimal]$illustrative2027Revenue = 200
[decimal]$illustrative2027GrossMargin = 0.00
[decimal]$illustrative2027RandD = 750
[decimal]$illustrative2027SgAndA = 160
[decimal]$illustrative2027DandA = 30
[decimal]$illustrative2027Capex = 185
[decimal]$illustrative2027WorkingCapitalInvestment = 0
[decimal]$illustrative2027NetIncome = $illustrative2027Revenue * $illustrative2027GrossMargin - $illustrative2027RandD - $illustrative2027SgAndA
[decimal]$illustrative2027OwnerCash = $illustrative2027NetIncome + $illustrative2027DandA - $illustrative2027Capex - $illustrative2027WorkingCapitalInvestment
[decimal]$illustrative2027FundingNeed = -$illustrative2027OwnerCash
[decimal]$illustrative2027FundingGapAboveUsableLiquidity = $illustrative2027FundingNeed - $postQ4UsableLiquidity

function Get-OwnerCashMargin {
    param(
        [decimal]$Revenue,
        [decimal]$GrossMarginPct,
        [decimal]$RandDPct,
        [decimal]$SgAndAPct,
        [decimal]$TaxPct,
        [decimal]$DaPct,
        [decimal]$CapexPct,
        [decimal]$WorkingCapitalPct,
        [decimal]$OtherReinvestmentPct = 0,
        [decimal]$NetBorrowingPct = 0
    )

    [decimal]$grossProfit = $Revenue * $GrossMarginPct
    [decimal]$randD = $Revenue * $RandDPct
    [decimal]$sgAndA = $Revenue * $SgAndAPct
    [decimal]$operatingIncome = $grossProfit - $randD - $sgAndA
    [decimal]$tax = if ($operatingIncome -gt 0) { $operatingIncome * $TaxPct } else { 0 }
    [decimal]$netIncome = $operatingIncome - $tax
    [decimal]$da = $Revenue * $DaPct
    [decimal]$capex = $Revenue * $CapexPct
    [decimal]$workingCapitalInvestment = $Revenue * $WorkingCapitalPct
    [decimal]$otherReinvestment = $Revenue * $OtherReinvestmentPct
    [decimal]$netBorrowing = $Revenue * $NetBorrowingPct
    [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

    [pscustomobject]@{
        Revenue = $Revenue
        GrossProfit = $grossProfit
        OperatingIncome = $operatingIncome
        NetIncome = $netIncome
        DandA = $da
        Capex = $capex
        WorkingCapitalInvestment = $workingCapitalInvestment
        OtherReinvestment = $otherReinvestment
        NetBorrowing = $netBorrowing
        OwnerCash = $ownerCash
        OwnerCashMarginPct = $ownerCash / $Revenue * 100
    }
}

# Representative economics used only to size the retained mechanisms.
# Net income includes interest/minority claims/SBC expense by policy; no SBC add-back.
$managementScale = Get-OwnerCashMargin -Revenue 5000 -GrossMarginPct 0.60 -RandDPct (1 / [decimal]7) -SgAndAPct 0.07 -TaxPct 0.21 -DaPct 0.005 -CapexPct 0.01 -WorkingCapitalPct 0.01
$daasFlywheel = Get-OwnerCashMargin -Revenue 4000 -GrossMarginPct 0.58 -RandDPct (1 / [decimal]7) -SgAndAPct 0.075 -TaxPct 0.21 -DaPct 0.005 -CapexPct 0.01 -WorkingCapitalPct 0.01
$sharedPlatform = Get-OwnerCashMargin -Revenue 1300 -GrossMarginPct 0.42 -RandDPct 0.23 -SgAndAPct 0.09 -TaxPct 0.21 -DaPct 0.01 -CapexPct 0.02 -WorkingCapitalPct 0.01
$corridorNiche = Get-OwnerCashMargin -Revenue 400 -GrossMarginPct 0.15 -RandDPct 0.45 -SgAndAPct 0.12 -TaxPct 0.21 -DaPct 0.03 -CapexPct 0.05 -WorkingCapitalPct 0.01

# Revenue envelopes from distinct deployment/pricing mechanisms.
[decimal]$flywheelLowRevenue = 15000 * 230000 * 0.75 / 1000000
[decimal]$flywheelUncappedHighRevenue = 30000 * 250000 * 0.85 / 1000000
[decimal]$flywheelHighRevenue = if ($flywheelUncappedHighRevenue -lt [decimal]5000) { $flywheelUncappedHighRevenue } else { [decimal]5000 }
[decimal]$sharedLowRevenue = 5000 * 220000 * 0.55 / 1000000
[decimal]$sharedHighRevenue = 12000 * 220000 * 0.70 / 1000000
[decimal]$nicheTaasRevenue = 500 * 200000 * 2.00 / 1000000
[decimal]$nicheDaasRevenue = 1000 * 200000 * 0.55 / 1000000

# Subjective unconditional probabilities set directly from primary evidence.
[decimal]$pFlywheel = 0.28
[decimal]$pShared = 0.24
[decimal]$pNiche = 0.28
[decimal]$pSafety = 0.10
[decimal]$pFunding = 0.10
[decimal]$probabilityTotal = $pFlywheel + $pShared + $pNiche + $pSafety + $pFunding
if ([math]::Abs([double]($probabilityTotal - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities do not sum to one: $probabilityTotal"
}

Write-Output "DECIMAL TEST: $test"
Write-Output ""
Write-Output "MANAGEMENT UNIT ECONOMICS"
Write-Output ("TaaS annual revenue/truck: {0:N3}m" -f $taasRevenuePerTruckMillions)
Write-Output ("DaaS annual revenue/truck: {0:N4}m" -f $daasRevenuePerTruckMillions)
Write-Output ("30,000 DaaS trucks at stated inputs: {0:N1}m" -f $revenueAtThirtyThousandMillions)
Write-Output ("Implied price for 5,000m revenue at 30,000 x 250,000 miles: {0:N4}/mile" -f $impliedPriceAtFiveBillion)
Write-Output ""
Write-Output "LIQUIDITY AND ILLUSTRATIVE 2027 GAP"
Write-Output ("Post-Q4 liquidity: {0:N1}m" -f $postQ4Liquidity)
Write-Output ("Post-Q4 liquidity above 300m minimum: {0:N1}m" -f $postQ4UsableLiquidity)
Write-Output ("Illustrative 2027 owner cash: NI {0:N1} + D&A {1:N1} - capex {2:N1} - WC investment {3:N1} = {4:N1}m" -f $illustrative2027NetIncome, $illustrative2027DandA, $illustrative2027Capex, $illustrative2027WorkingCapitalInvestment, $illustrative2027OwnerCash)
Write-Output ("Illustrative 2027 cash need: {0:N1}m" -f $illustrative2027FundingNeed)
Write-Output ("Illustrative gap above usable liquidity: {0:N1}m" -f $illustrative2027FundingGapAboveUsableLiquidity)
Write-Output ""
Write-Output "REPRESENTATIVE OWNER-CASH BRIDGES"
foreach ($item in @(
    [pscustomobject]@{ Name = 'Management scale'; Data = $managementScale },
    [pscustomobject]@{ Name = 'DaaS flywheel'; Data = $daasFlywheel },
    [pscustomobject]@{ Name = 'Shared platform'; Data = $sharedPlatform },
    [pscustomobject]@{ Name = 'Corridor niche'; Data = $corridorNiche }
)) {
    $d = $item.Data
    Write-Output ("{0}: Revenue {1:N1}; GP {2:N1}; OpInc {3:N1}; NI {4:N1}; D&A {5:N1}; Capex {6:N1}; WC investment {7:N1}; Other reinvestment {8:N1}; Net borrowing {9:N1}; Owner cash {10:N1}; owner-cash margin {11:N2}%" -f `
        $item.Name, $d.Revenue, $d.GrossProfit, $d.OperatingIncome, $d.NetIncome, $d.DandA, $d.Capex, $d.WorkingCapitalInvestment, $d.OtherReinvestment, $d.NetBorrowing, $d.OwnerCash, $d.OwnerCashMarginPct)
}
Write-Output ""
Write-Output "2030 REVENUE ENVELOPES"
Write-Output ("DaaS flywheel: {0:N1}m to {1:N1}m" -f $flywheelLowRevenue, $flywheelHighRevenue)
Write-Output ("Shared platform: {0:N1}m to {1:N1}m" -f $sharedLowRevenue, $sharedHighRevenue)
Write-Output ("Corridor niche representative mix: TaaS {0:N1}m + DaaS {1:N1}m = {2:N1}m" -f $nicheTaasRevenue, $nicheDaasRevenue, ($nicheTaasRevenue + $nicheDaasRevenue))
Write-Output ""
Write-Output ("PROBABILITY TOTAL: {0:N9}" -f $probabilityTotal)
