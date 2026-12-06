$ErrorActionPreference = 'Stop'

# Nominal rates and USD millions, except shares in millions and per-mile prices.
$treasury = [decimal]0.0493
$equityPremium = [decimal]0.0462
$discountRate = $treasury + $equityPremium
$longGrowth = [decimal]0.0325
$inflation = [decimal]0.02
$valuationYear = 2026
$dilutedShares = [decimal]2164.816278
$unrestrictedSeptember = [decimal]1034
$septemberNetPPE = [decimal]189
$quarterCashUse = [decimal]250
$quarterCapitalExpenditure = [decimal]60
$bridgeMonths = [decimal]2
$minimumCash = [decimal]100
$earnoutReserve = [decimal]23
$openingNetPPE = $septemberNetPPE + $quarterCapitalExpenditure * $bridgeMonths / 3 - [decimal]5
$openingIntangibles = [decimal]617
$openingWorkingCapital = [decimal]-73
$restrictedCash = [decimal]17
$leaseAsset = [decimal]81
$leaseLiability = [decimal]80
$otherOperatingAssets = [decimal]42
$otherOperatingLiabilities = [decimal]8
$openingDebt = [decimal]0
$interestRate = [decimal]0 # No contractual borrowings or supportable new borrowing.
$fy2024InvestedCapital = [decimal]800
$fy2025InvestedCapital = [decimal]796
$fy2025NOPAT = [decimal]-901
$latestInvestedCapital = $minimumCash + $septemberNetPPE + $openingIntangibles + $openingWorkingCapital + $restrictedCash + $leaseAsset - $leaseLiability + $otherOperatingAssets - $otherOperatingLiabilities
$debtShare = $openingDebt / $latestInvestedCapital
$valuationLiquidity = $unrestrictedSeptember - $quarterCashUse * $bridgeMonths / 3
$grossExcessCash = $valuationLiquidity - $minimumCash
$netExcessAssets = $grossExcessCash - $earnoutReserve
$openingFederalNol = [decimal]2000
$openingFederalCredits = [decimal]100
$fedRate = [decimal]0.21
$stateRate = [decimal]0.03
$nolLimit = [decimal]0.80
$creditLimit = [decimal]0.75
$lastFederalCreditPeriod = 11 # FY2037 first expirations; no residual credited after it.
$maxTaxTailPeriods = 200
$stubRevenue = [decimal]1
$stubOperatingCashUse = ($quarterCashUse - $quarterCapitalExpenditure) / 3
$stubCapex = $quarterCapitalExpenditure / 3
$stubDA = [decimal]2.5
$stubRAndD = [decimal]49
$stubCashSGA = [decimal]12
$stubSBC = [decimal]18
$stubNI = -$stubOperatingCashUse - $stubDA - $stubSBC
$stubServiceCost = $stubRevenue - $stubRAndD - $stubCashSGA - $stubSBC - $stubNI
$taasRate = [decimal]2.00
$legacyAmortLastYear = 9
$preFade = 8
$probD = [decimal]0.20

# Truck counts are averages; first year counts are for Jan-Nov, with miles over
# those eleven months. Per-truck miles in thousands. Prices and costs in 2026 USD.
# R&D and SG&A vectors exclude SBC; SBC itself is fully charged to income.
$cases = @(
    @{
        ID='A'; Probability=[decimal]0.25; Weigh5=1800; Weigh10=6300
        TaaSTrucks=@(450,575,550,450,350,300,250,240,240,240)
        TaaSMiles=@(145,175,185,195,200,200,200,200,200,200)
        DaaSTrucks=@(25,1200,3500,6500,10000,13200,16500,19000,20500,20900)
        DaaSMiles=@(120,160,185,205,215,225,230,232,234,236)
        DaaSPrice=@(0.85,0.85,0.87,0.88,0.89,0.89,0.88,0.87,0.86,0.86)
        TaaSUnitCost=@(1.95,1.75,1.65,1.60,1.57,1.55,1.55,1.55,1.55,1.55)
        Hardware=@(0.32,0.28,0.245,0.22,0.205,0.20,0.195,0.195,0.195,0.195)
        Support=@(0.24,0.23,0.215,0.20,0.195,0.19,0.185,0.185,0.185,0.185)
        FixedService=@(57,68,73,80,86,93,104,116,126,132)
        CashRAndD=@(600,635,665,690,710,725,745,765,780,783)
        FixedCashSGA=@(98,108,112,116,120,126,130,135,137,138)
        VariableSGA=[decimal]0.037
        SBC=@(186,196,203,209,215,220,225,231,237,241)
        Capex=@(165,195,180,165,150,150,155,165,0,0)
        HistoricalAccrual=@(55,41,28,18,10,5,0,0,0,0); WorkingCapitalRatio=[decimal]0.045
        PPEDA=@(31,52,70,84,93,100,0,0,0,0); EndingDARatio=[decimal]0.026
        Impairment=0
    },
    @{
        ID='B'; Probability=[decimal]0.35; Weigh5=700; Weigh10=2450
        TaaSTrucks=@(430,500,450,390,330,300,290,280,270,265)
        TaaSMiles=@(140,168,180,190,195,200,200,200,200,200)
        DaaSTrucks=@(20,600,1800,3400,5300,7500,9500,11000,11600,11950)
        DaaSMiles=@(120,150,180,195,205,215,222,226,228,230)
        DaaSPrice=@(0.85,0.81,0.77,0.74,0.72,0.70,0.68,0.67,0.66,0.655)
        TaaSUnitCost=@(1.99,1.83,1.73,1.66,1.65,1.63,1.63,1.63,1.63,1.63)
        Hardware=@(0.33,0.30,0.26,0.235,0.22,0.216,0.21,0.21,0.21,0.21)
        Support=@(0.25,0.24,0.225,0.211,0.205,0.199,0.195,0.195,0.195,0.195)
        FixedService=@(53,59,62,65,68,72,76,80,82,83)
        CashRAndD=@(590,560,490,430,370,340,325,320,321,323)
        FixedCashSGA=@(97,102,95,87,80,78,78,80,82,82)
        VariableSGA=[decimal]0.033
        SBC=@(183,175,150,127,107,92,83,78,78,79)
        Capex=@(156,155,126,109,94,86,86,87,0,0)
        HistoricalAccrual=@(53,40,27,17,8,3,0,0,0,0); WorkingCapitalRatio=[decimal]0.055
        PPEDA=@(30,49,61,65,66,65,0,0,0,0); EndingDARatio=[decimal]0.034
        Impairment=0
    },
    @{
        ID='C'; Probability=[decimal]0.20; Weigh5=180; Weigh10=400
        TaaSTrucks=@(250,300,330,390,470,540,600,655,695,710)
        TaaSMiles=@(110,135,155,168,180,187,192,196,199,200)
        DaaSTrucks=@(0,0,0,0,0,0,0,0,0,0)
        DaaSMiles=@(0,0,0,0,0,0,0,0,0,0)
        DaaSPrice=@(0,0,0,0,0,0,0,0,0,0)
        TaaSUnitCost=@(2.15,1.99,1.85,1.72,1.62,1.58,1.54,1.53,1.54,1.55)
        Hardware=@(0,0,0,0,0,0,0,0,0,0)
        Support=@(0,0,0,0,0,0,0,0,0,0)
        FixedService=@(37,30,23,17,13,10,9,8,8,8)
        CashRAndD=@(325,147,77,46,31,25,21,19,19,19)
        FixedCashSGA=@(66,36,25,20,17,15,13,12,12,12)
        VariableSGA=[decimal]0.020
        SBC=@(106,56,31,18,11,8,7,6,6,6)
        Capex=@(82,58,52,53,55,55,55,55,0,0)
        HistoricalAccrual=@(38,18,10,5,0,0,0,0,0,0); WorkingCapitalRatio=[decimal]0.08
        PPEDA=@(25,34,39,42,45,48,0,0,0,0); EndingDARatio=[decimal]0.18
        Impairment=500
    }
)

# Distress. Outlays after the valuation date are separated from closing claims.
$distressPeriods=2
$distressYear1Use=[decimal]500
$distressYear2Use=[decimal]210
$distressEquipmentProceeds=[decimal]75
$distressIPProceeds=[decimal]25
$distressClosingTradeClaims=[decimal]65
$distressLeaseSettlement=[decimal]55
$distressExitCosts=[decimal]50

function Get-CompoundFactor([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    for ($step = 0; $step -lt $Periods; $step++) {
        $factor *= (1 + $Rate)
    }
    $factor
}

if ((Get-CompoundFactor ([decimal]0.1) 2) -ne [decimal]1.21) {
    throw 'Known decimal compounding check failed.'
}

function Get-OperatingRows($Case) {
    $provisional = @(for ($index=0; $index -lt 10; $index++) {
        $factor = Get-CompoundFactor $inflation ($index + 1)
        $tMiles = [decimal]$Case.TaaSTrucks[$index] * [decimal]$Case.TaaSMiles[$index] / 1000
        $dMiles = [decimal]$Case.DaaSTrucks[$index] * [decimal]$Case.DaaSMiles[$index] / 1000
        $transport = $tMiles * $taasRate * $factor
        $driver = $dMiles * [decimal]$Case.DaaSPrice[$index] * $factor
        $cost = ($tMiles * [decimal]$Case.TaaSUnitCost[$index] + $dMiles * ([decimal]$Case.Hardware[$index] + [decimal]$Case.Support[$index]) + [decimal]$Case.FixedService[$index]) * $factor
        $research = [decimal]$Case.CashRAndD[$index] * $factor
        $cashSga = [decimal]$Case.FixedCashSGA[$index] * $factor + ($transport + $driver) * $Case.VariableSGA
        $sbc = [decimal]$Case.SBC[$index] * $factor
        $capex = [decimal]$Case.Capex[$index] * $factor
        $equipmentDA = [decimal]$Case.PPEDA[$index] * $factor
        if ($index -eq 0) {
            $transport += $stubRevenue
            $cost += $stubServiceCost
            $research += $stubRAndD
            $cashSga += $stubCashSGA
            $sbc += $stubSBC
            $capex += $stubCapex
            $equipmentDA += $stubDA
        }
        $revenue = $transport + $driver
        if ($index -ge 6) {
            $equipmentDA = $revenue * $Case.EndingDARatio
        }
        [pscustomobject]@{
            Period=$index + 1; Factor=$factor; TaaS=$transport; DaaS=$driver; Revenue=$revenue
            DirectCost=$cost; Research=$research; SGA=$cashSga; SBC=$sbc; Capex=$capex; EquipmentDA=$equipmentDA
            WC=$revenue * $Case.WorkingCapitalRatio - [decimal]$Case.HistoricalAccrual[$index] * $factor
            LegacyAmort=[decimal]0; Impairment=[decimal]0
        }
    })
    $lifeRevenue = [decimal]0
    for ($index=0; $index -lt $legacyAmortLastYear; $index++) {
        $lifeRevenue += $provisional[$index].Revenue
    }
    $amortizable = $openingIntangibles - [decimal]$Case.Impairment
    $remaining = $amortizable
    for ($index=0; $index -lt $legacyAmortLastYear; $index++) {
        $allocation = $amortizable * $provisional[$index].Revenue / $lifeRevenue
        if ($index -eq $legacyAmortLastYear - 1) { $allocation = $remaining }
        $provisional[$index].LegacyAmort = $allocation
        $remaining -= $allocation
    }
    $provisional[0].Impairment = [decimal]$Case.Impairment
    $last = $provisional[-1]
    $longMargin = ($last.Revenue - $last.DirectCost - $last.Research - $last.SGA - $last.SBC) / $last.Revenue
    $sustainableCapexRatio = $Case.EndingDARatio + $longGrowth / $discountRate * $longMargin * (1 - $fedRate - $stateRate) - $Case.WorkingCapitalRatio * $longGrowth / (1 + $longGrowth)
    $provisional[8].Capex = ($provisional[7].Capex / $provisional[7].Revenue + $sustainableCapexRatio) / 2 * $provisional[8].Revenue
    $last.Capex = $last.Revenue * $sustainableCapexRatio
    $provisional
}

function Get-ScenarioValue($Case, $Operations, [decimal]$Rate, [decimal]$Leverage, [bool]$HoldRatios) {
    $nol = $openingFederalNol
    $credits = $openingFederalCredits
    $workingCapital = $openingWorkingCapital
    $netPPE = $openingNetPPE
    $intangibles = $openingIntangibles
    $debt = $openingDebt
    $fixedAssets = $minimumCash + $restrictedCash + $leaseAsset + $otherOperatingAssets
    $fixedLiabilities = $leaseLiability + $otherOperatingLiabilities
    $equity = $fixedAssets + $netPPE + $intangibles + $workingCapital - $fixedLiabilities - $debt
    $discountFactor = [decimal]1
    $flowPV = [decimal]0
    $previousRevenue = [decimal]0
    $reference = $Operations[$preFade - 1]
    $refMargin = 1 - ($reference.DirectCost + $reference.Research + $reference.SGA + $reference.SBC) / $reference.Revenue
    $refCapex = $reference.Capex / $reference.Revenue
    $refDA = $reference.EquipmentDA / $reference.Revenue
    $refWC = $reference.WC / $reference.Revenue

    $rows = @(foreach ($op in $Operations) {
        $ratioHeld = $HoldRatios -and $op.Period -gt $preFade
        $gross = $op.Revenue - $op.DirectCost - $op.LegacyAmort
        $ebit = $gross - $op.Research - $op.SGA - $op.SBC
        $equipmentDA = $op.EquipmentDA
        $capex = $op.Capex
        $targetWC = $op.WC
        if ($ratioHeld) {
            $ebit = $op.Revenue * $refMargin - $op.LegacyAmort
            $equipmentDA = $op.Revenue * $refDA
            $capex = $op.Revenue * $refCapex
            $targetWC = $op.Revenue * $refWC
        }
        $da = $equipmentDA + $op.LegacyAmort
        $interest = $debt * $interestRate
        $pretax = $ebit - $interest
        # NOL and credit use based on normalized taxable income. Impairment is
        # treated as nondeductible; no NOL is assumed on that book adjustment.
        $tax = [decimal]0
        $taxable = $pretax + $op.LegacyAmort
        if ($taxable -lt 0) {
            $nol -= $taxable
        } else {
            $nolUsed = [Math]::Min($nol, $nolLimit * $taxable)
            $nol -= $nolUsed
            $federal = ($taxable - $nolUsed) * $fedRate
            $creditUsed = [Math]::Min($credits, $creditLimit * $federal)
            $credits -= $creditUsed
            $tax = $federal - $creditUsed + $taxable * $stateRate
        }
        $ni = $pretax - $tax
        $changeWC = $targetWC - $workingCapital
        $investment = $capex - $da + $changeWC
        $newBorrowing = $Leverage * $investment
        $flow = $ni - $investment + $newBorrowing
        $discountFactor *= 1 + $Rate
        $presentValue = $flow / $discountFactor
        $flowPV += $presentValue
        $netPPE += $capex - $equipmentDA
        $intangibles -= $op.LegacyAmort + $op.Impairment
        $workingCapital = $targetWC
        $debt += $newBorrowing
        $equity += $ni - $op.Impairment - $flow
        $netOperatingAssets = $fixedAssets + $netPPE + $intangibles + $workingCapital - $fixedLiabilities
        if ([Math]::Abs($netOperatingAssets - $debt - $equity) -gt [decimal]0.000001) { throw "Balance sheet failure: $($Case.ID), $($op.Period)" }
        $growth = if ($previousRevenue -gt 0) { $op.Revenue / $previousRevenue - 1 } else { $null }
        $previousRevenue = $op.Revenue
        [pscustomobject]@{
            Period=$op.Period; TaaS=$op.TaaS; DaaS=$op.DaaS; Revenue=$op.Revenue; Growth=$growth
            Gross=$gross; RD=$op.Research; SGA=$op.SGA; SBC=$op.SBC; EBIT=$ebit; Margin=$ebit/$op.Revenue
            Tax=$tax; NI=$ni; DA=$da; Capex=$capex; DeltaWC=$changeWC; Interest=$interest; Borrowing=$newBorrowing
            Flow=$flow; PV=$presentValue; PPE=$netPPE; Intangibles=$intangibles; WC=$workingCapital
            NetAssets=$netOperatingAssets; Equity=$equity; Debt=$debt; NOL=$nol; Credits=$credits; Impairment=$op.Impairment
        }
    })
    $last = $rows[-1]
    # The recurring perpetuity uses full normalized tax. The surviving finite
    # tax assets run off on the same terminal operating path and discount rate.
    $terminalRevenue = $last.Revenue * (1 + $longGrowth)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalNOPAT = $terminalEBIT * (1 - $fedRate - $stateRate)
    $terminalInterest = $debt * $interestRate
    $terminalNI = $terminalNOPAT - $terminalInterest * (1 - $fedRate - $stateRate)
    $returnOnNewCapital = $Rate
    $reinvestShare = $longGrowth / $returnOnNewCapital
    $terminalInvestment = $reinvestShare * $terminalNOPAT
    $terminalFlow = $terminalNI - $terminalInvestment + $Leverage * $terminalInvestment
    $recurringTerminalPV = $terminalFlow / ($Rate - $longGrowth) / $discountFactor
    $taxTailPV = [decimal]0
    $tailTaxable = $terminalEBIT - $terminalInterest
    $tailFactor = $discountFactor
    for ($period = 11; $period -le $maxTaxTailPeriods -and $tailTaxable -gt 0 -and ($nol -gt 0 -or $credits -gt 0); $period++) {
        if ($period -gt $lastFederalCreditPeriod) { $credits = [decimal]0 }
        $tailFactor *= 1 + $Rate
        $nolUsed = [Math]::Min($nol, $nolLimit * $tailTaxable)
        $nol -= $nolUsed
        $creditUsed = [Math]::Min($credits, $creditLimit * ($tailTaxable - $nolUsed) * $fedRate)
        $credits -= $creditUsed
        $taxTailPV += ($nolUsed * $fedRate + $creditUsed) / $tailFactor
        $tailTaxable *= 1 + $longGrowth
    }
    $terminalPV = $recurringTerminalPV + $taxTailPV
    $equityValue = $flowPV + $terminalPV + $netExcessAssets
    [pscustomobject]@{
        Rows=$rows; FlowPV=$flowPV; TerminalPV=$terminalPV; TerminalRevenue=$terminalRevenue
        RecurringTerminalPV=$recurringTerminalPV; TaxTailPV=$taxTailPV
        TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalInvestment=$terminalInvestment
        TerminalFlow=$terminalFlow; TerminalNI=$terminalNI; ReinvestShare=$reinvestShare
        EquityValue=$equityValue; Unfloored=$equityValue/$dilutedShares
        Value=[Math]::Max([decimal]0,$equityValue)/$dilutedShares
    }
}

function Write-Row($Values) {
    ($Values | ForEach-Object {
        if ($null -eq $_) { '-' }
        elseif ($_ -is [decimal]) { $_.ToString('0.0', [cultureinfo]::InvariantCulture) }
        else { $_ }
    }) -join ' | '
}

Write-Output "r=$discountRate, g=$longGrowth, L=$debtShare, shares=$dilutedShares, IC Sep=$latestInvestedCapital"
Write-Output "FY2025 after-tax operating return on average invested capital: $(100 * $fy2025NOPAT / (($fy2024InvestedCapital + $fy2025InvestedCapital) / 2))%"
Write-Output "Valuation liquidity=$valuationLiquidity; gross excess cash=$grossExcessCash; net excess assets=$netExcessAssets; P0 PPE=$openingNetPPE; bridge December EBIT=$stubNI; capex=$stubCapex; DA=$stubDA; direct cost=$stubServiceCost"
$weighted = [decimal]0
$totalProbability = $probD
foreach ($case in $cases) {
    $operations = @(Get-OperatingRows $case)
    $base = Get-ScenarioValue $case $operations $discountRate $debtShare $false
    $lower = Get-ScenarioValue $case $operations ($discountRate - [decimal]0.01) $debtShare $false
    $upper = Get-ScenarioValue $case $operations ($discountRate + [decimal]0.01) $debtShare $false
    $noDebt = Get-ScenarioValue $case $operations $discountRate ([decimal]0) $false
    $held = Get-ScenarioValue $case $operations $discountRate $debtShare $true
    if ([Math]::Abs($base.Rows[-1].Growth - $longGrowth) -gt [decimal]0.02) { throw "Growth did not converge: $($case.ID)" }
    if ($noDebt.EquityValue -ne $base.EquityValue) { throw "No-debt sensitivity differs with zero leverage: $($case.ID)" }
    Write-Output "CASE $($case.ID)"
    Write-Output 'P | TaaS | DaaS | Rev | YoY% | Gross | R&D ex SBC | SG&A ex SBC | SBC | EBIT | EBIT% | Tax | NI | DA | Capex | deltaWC | OCF | PV'
    foreach ($row in $base.Rows) {
        $growthPercent = if ($null -ne $row.Growth) { 100 * $row.Growth } else { $null }
        Write-Row @($row.Period,$row.TaaS,$row.DaaS,$row.Revenue,$growthPercent,$row.Gross,$row.RD,$row.SGA,$row.SBC,$row.EBIT,(100*$row.Margin),$row.Tax,$row.NI,$row.DA,$row.Capex,$row.DeltaWC,$row.Flow,$row.PV)
    }
    Write-Output 'P | PPE | Intangibles | WC | NetAssets | Equity | FederalNOL | FederalCredits | Impairment'
    foreach ($row in $base.Rows) {
        Write-Row @($row.Period,$row.PPE,$row.Intangibles,$row.WC,$row.NetAssets,$row.Equity,$row.NOL,$row.Credits,$row.Impairment)
    }
    Write-Output "TT: Revenue=$($base.TerminalRevenue), EBIT=$($base.TerminalEBIT), NOPAT=$($base.TerminalNOPAT), NI=$($base.TerminalNI), Investment=$($base.TerminalInvestment), Flow=$($base.TerminalFlow), recurring PV=$($base.RecurringTerminalPV), finite tax PV=$($base.TaxTailPV), Reinvest=$($base.ReinvestShare)"
    Write-Output "FlowPV=$($base.FlowPV), equity=$($base.EquityValue), unfloored=$($base.Unfloored), floored=$($base.Value)"
    Write-Output "Sensitivity: minus=$($lower.Value), plus=$($upper.Value), no debt=$($noDebt.Value), held=$($held.Value); unfloored=$($lower.Unfloored),$($upper.Unfloored),$($noDebt.Unfloored),$($held.Unfloored)"
    $reference = $base.Rows[$preFade-1]
    $referenceLegacyAmort = $operations[$preFade-1].LegacyAmort
    Write-Output "Recurring pre-fade ratios (%) margin/capex/D&A/WC: $(100*($reference.EBIT+$referenceLegacyAmort)/$reference.Revenue) / $(100*$reference.Capex/$reference.Revenue) / $(100*($reference.DA-$referenceLegacyAmort)/$reference.Revenue) / $(100*$reference.WC/$reference.Revenue)"
    foreach ($year in @(5,10)) {
        $period = $base.Rows[$year-1]
        $realRevenue = $period.Revenue / (Get-CompoundFactor $inflation $year)
        $anchor = $case["Weigh$year"]
        Write-Output "P$year real revenue=$realRevenue; vs weigh (%)=$(100*($realRevenue/$anchor-1))"
    }
    $weighted += $case.Probability * $base.Value
    $totalProbability += $case.Probability
}

$distressNet = $valuationLiquidity - $distressYear1Use - $distressYear2Use + $distressEquipmentProceeds + $distressIPProceeds - $distressClosingTradeClaims - $distressLeaseSettlement - $distressExitCosts
foreach ($rate in @($discountRate,($discountRate-[decimal]0.01),($discountRate+[decimal]0.01))) {
    $rawDistress = $distressNet / (Get-CompoundFactor $rate $distressPeriods) / $dilutedShares
    $distressValue = [Math]::Max([decimal]0,$rawDistress)
    Write-Output "Distress at r=${rate}: undiscounted=$distressNet; equity PV=$($rawDistress*$dilutedShares); PV per share unfloored=$rawDistress, floored=$distressValue"
    if ($rate -eq $discountRate) { $weighted += $probD * $distressValue }
}
if ($totalProbability -ne [decimal]1) { throw 'Probabilities must sum to 1.' }
Write-Output "Probability-weighted per share=$weighted"
