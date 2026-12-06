# Micron Technology (MU) refute-stage independent recomputation.
# All dollar figures are USD millions, except per-share amounts. Rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known-answer decimal test.
[decimal]$known = ([decimal]100 + [decimal]20 - [decimal]5) / [decimal]5
if ($known -ne [decimal]23) { throw 'Decimal arithmetic test failed' }

# Load only the model's stated raw inputs and its reported outputs for comparison.
# The valuation below is independently implemented in Invoke-RefuteOutcome.
. .\03-model-dcf.ps1 | Out-Null

# Recheck the strict trailing-year owner-cash bridge from the 2026 10-K.
[decimal]$fyRevenue = 133188
[decimal]$fyNetIncome = 84969
[decimal]$fyDA = 9503
[decimal]$fyGrossCapex = 30712
[decimal]$fyGovernmentCapexProceeds = 3316
[decimal]$fyNetCapex = $fyGrossCapex - $fyGovernmentCapexProceeds
[decimal]$fyReceivablesInvestment = 25206
[decimal]$fyInventoryInvestment = 2017
[decimal]$fyAccountsPayableSource = 8707
[decimal]$fyOtherCurrentLiabilitiesSource = 3141
[decimal]$fyOtherNoncurrentLiabilitiesSource = 9633
[decimal]$fyOtherOperatingInvestment = 388
[decimal]$fyOtherReinvestment = 1046
[decimal]$fyNetBorrowing = -10043
[decimal]$reportedWCInvestment = $fyReceivablesInvestment + $fyInventoryInvestment - $fyAccountsPayableSource - $fyOtherCurrentLiabilitiesSource
[decimal]$correctedWCInvestment = $reportedWCInvestment - $fyOtherNoncurrentLiabilitiesSource + $fyOtherOperatingInvestment
[decimal]$reportedOwnerCash = $fyNetIncome + $fyDA - $fyNetCapex - $reportedWCInvestment - $fyOtherReinvestment + $fyNetBorrowing
[decimal]$correctedOwnerCash = $fyNetIncome + $fyDA - $fyNetCapex - $correctedWCInvestment - $fyOtherReinvestment + $fyNetBorrowing

# Correct stock-compensation history from the filed cash-flow statements.
$correctedSBC = @(
    [pscustomobject]@{FY=2022;Revenue=[decimal]30758;SBC=[decimal]514},
    [pscustomobject]@{FY=2023;Revenue=[decimal]15540;SBC=[decimal]596},
    [pscustomobject]@{FY=2024;Revenue=[decimal]25111;SBC=[decimal]833},
    [pscustomobject]@{FY=2025;Revenue=[decimal]37378;SBC=[decimal]972},
    [pscustomobject]@{FY=2026;Revenue=[decimal]133188;SBC=[decimal]1333}
)
$correctedWCHistory = @(
    [pscustomobject]@{FY=2022;Revenue=[decimal]30758;WCInvestment=[decimal]1136},
    [pscustomobject]@{FY=2023;Revenue=[decimal]15540;WCInvestment=[decimal]2892},
    [pscustomobject]@{FY=2024;Revenue=[decimal]25111;WCInvestment=[decimal]884},
    [pscustomobject]@{FY=2025;Revenue=[decimal]37378;WCInvestment=[decimal]338},
    [pscustomobject]@{FY=2026;Revenue=[decimal]133188;WCInvestment=[decimal]6130}
)

# Recheck common constants and valuation-date excess assets.
[decimal]$recheckedRate = [decimal]0.0515 + [decimal]0.0441
[decimal]$recheckedProbability = ($outcomes | Measure-Object Probability -Sum).Sum
[decimal]$stubNetBorrowing = $q1NetBorrowing * $elapsedDays / $q1Days
[decimal]$taxPayableReserve = 9820
[decimal]$excessAfterBorrowingFix = $valuationDateExcessAssets - $stubNetBorrowing
[decimal]$correctedExcessAssets = $excessAfterBorrowingFix - $taxPayableReserve
[decimal]$perSharePerBillionOperatingCash = [decimal]1000 / $shares

# O1 ratios after the current five-year RPO horizon: fade from O1 period 5 to
# O2's normalized period-10 economics. Revenue drivers remain O1's.
$o1Corrected = @{
    GrossMargin = @([decimal]0.624,0.568,0.512,0.456,0.400)
    OpexRate = @([decimal]0.0644,0.0708,0.0772,0.0836,0.0900)
    CapexRate = @([decimal]0.160,0.160,0.160,0.160,0.160)
    DARate = @([decimal]0.076,0.082,0.088,0.094,0.100)
    NWCRate = @([decimal]0.092,0.094,0.096,0.098,0.100)
    OtherRate = @([decimal]0.0034,0.0033,0.0032,0.0031,0.0030)
}

function Get-RefuteRatio($Outcome, [string]$Name, [int]$Index, [string]$Mode) {
    if ($Mode -eq 'HoldP5' -and $Index -ge 5) {
        return [decimal]$Outcome.$Name[4]
    }
    if ($Mode -eq 'Corrected' -and $Outcome.ID -eq 'O1' -and $Index -ge 5 -and $o1Corrected.ContainsKey($Name)) {
        return [decimal]$o1Corrected[$Name][$Index-5]
    }
    return [decimal]$Outcome.$Name[$Index]
}

function Get-RefuteDiscountFactors([decimal]$Rate) {
    $factors = @()
    [decimal]$factor = 1
    1..10 | ForEach-Object {
        $factor = $factor * (1 + $Rate)
        $factors += $factor
    }
    return ,$factors
}

function Invoke-RefuteOutcome($Outcome, [decimal]$ExcessAssets, [string]$Mode = 'Original', [bool]$ZeroNetBorrowing = $false) {
    [decimal]$p1Revenue = ($Outcome.P1QuarterRevenue | Measure-Object -Sum).Sum
    [decimal]$rawP1 = 0
    foreach ($segment in $segmentNames) {
        $rawP1 += [decimal]$q4SegmentAnnualized[$segment] * [decimal]$Outcome.P1SegmentFactors[$segment]
    }
    [decimal]$scale = $p1Revenue / $rawP1
    $segmentRevenue = @{}
    foreach ($segment in $segmentNames) {
        $segmentRevenue[$segment] = @([decimal]$q4SegmentAnnualized[$segment] * [decimal]$Outcome.P1SegmentFactors[$segment] * $scale)
    }
    for ($i = 1; $i -lt 10; $i++) {
        foreach ($segment in $segmentNames) {
            $segmentRevenue[$segment] += [decimal]$segmentRevenue[$segment][$i-1] * (1 + [decimal]$Outcome.Growth[$segment][$i])
        }
    }

    $rows = @()
    [decimal]$openingPPERecheck = $openingPPE
    [decimal]$openingNWCRecheck = $openingNWC
    [decimal]$otherOperatingRecheck = $openingOtherOperating
    [decimal]$debtRecheck = $openingDebt
    [decimal]$nolRecheck = 0
    [decimal]$maxBridgeResidual = 0
    [decimal]$maxBalanceResidual = 0

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$revenue = 0
        foreach ($segment in $segmentNames) { $revenue += [decimal]$segmentRevenue[$segment][$i] }
        [decimal]$gm = Get-RefuteRatio $Outcome 'GrossMargin' $i $Mode
        [decimal]$opexRate = Get-RefuteRatio $Outcome 'OpexRate' $i $Mode
        [decimal]$capexRate = Get-RefuteRatio $Outcome 'CapexRate' $i $Mode
        [decimal]$daRate = Get-RefuteRatio $Outcome 'DARate' $i $Mode
        [decimal]$nwcRate = Get-RefuteRatio $Outcome 'NWCRate' $i $Mode
        [decimal]$otherRate = Get-RefuteRatio $Outcome 'OtherRate' $i $Mode
        [decimal]$operatingIncome = $revenue * ($gm - $opexRate)
        [decimal]$interest = $debtRecheck * [decimal]$interestRates[$i]
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$taxable = 0
        if ($pretax -lt 0) {
            $nolRecheck += -$pretax
        } else {
            [decimal]$nolUsed = if ($nolRecheck -lt $pretax) { $nolRecheck } else { $pretax }
            $nolRecheck -= $nolUsed
            $taxable = $pretax - $nolUsed
        }
        [decimal]$tax = $taxable * [decimal]$Outcome.TaxRate[$i]
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daRate
        [decimal]$capex = $revenue * $capexRate
        [decimal]$closingNWC = $revenue * $nwcRate
        [decimal]$wcInvestment = $closingNWC - $openingNWCRecheck
        [decimal]$otherReinvestment = $revenue * $otherRate
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($ZeroNetBorrowing) { 0 } else { $L * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$closingPPE = $openingPPERecheck + $capex - $da
        [decimal]$priorOther = $otherOperatingRecheck
        $otherOperatingRecheck += $otherReinvestment
        [decimal]$investedCapital = $closingPPE + $closingNWC + $otherOperatingRecheck
        [decimal]$priorDebt = $debtRecheck
        $debtRecheck += $netBorrowing

        [decimal]$bridgeResidual = $ownerCash - ($netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing)
        [decimal]$balanceResidual = $investedCapital - ($closingPPE + $closingNWC + $priorOther + $otherReinvestment)
        [decimal]$debtResidual = $debtRecheck - ($priorDebt + $netBorrowing)
        [decimal]$segmentResidual = $revenue - ([decimal]$segmentRevenue.CMBU[$i] + [decimal]$segmentRevenue.CDBU[$i] + [decimal]$segmentRevenue.MCBU[$i] + [decimal]$segmentRevenue.AEBU[$i])
        foreach ($residual in @($bridgeResidual,$balanceResidual,$debtResidual,$segmentResidual)) {
            [decimal]$absolute = if ($residual -lt 0) { -$residual } else { $residual }
            if ($absolute -gt $maxBalanceResidual) { $maxBalanceResidual = $absolute }
        }
        [decimal]$bridgeAbsolute = if ($bridgeResidual -lt 0) { -$bridgeResidual } else { $bridgeResidual }
        if ($bridgeAbsolute -gt $maxBridgeResidual) { $maxBridgeResidual = $bridgeAbsolute }

        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; GM=$gm; OpexRate=$opexRate; OperatingIncome=$operatingIncome
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex
            NWC=$closingNWC; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            PPE=$closingPPE; OtherOperating=$otherOperatingRecheck; InvestedCapital=$investedCapital; Debt=$debtRecheck
        }
        $openingPPERecheck = $closingPPE
        $openingNWCRecheck = $closingNWC
    }

    $last = $rows[9]
    [decimal]$terminalGM = Get-RefuteRatio $Outcome 'GrossMargin' 9 $Mode
    [decimal]$terminalOpexRate = Get-RefuteRatio $Outcome 'OpexRate' 9 $Mode
    [decimal]$terminalCapexRate = Get-RefuteRatio $Outcome 'CapexRate' 9 $Mode
    [decimal]$terminalDARate = Get-RefuteRatio $Outcome 'DARate' 9 $Mode
    [decimal]$terminalNWCRate = Get-RefuteRatio $Outcome 'NWCRate' 9 $Mode
    [decimal]$terminalOtherRate = Get-RefuteRatio $Outcome 'OtherRate' 9 $Mode
    [decimal]$terminalRevenue = [decimal]$last.Revenue * (1 + $g)
    [decimal]$terminalOperatingIncome = $terminalRevenue * ($terminalGM - $terminalOpexRate)
    [decimal]$terminalInterest = [decimal]$last.Debt * [decimal]$interestRates[9]
    [decimal]$terminalPretax = $terminalOperatingIncome - $terminalInterest
    [decimal]$terminalTax = if (($terminalPretax * [decimal]$Outcome.TaxRate[9]) -gt 0) { $terminalPretax * [decimal]$Outcome.TaxRate[9] } else { 0 }
    [decimal]$terminalNI = $terminalPretax - $terminalTax
    [decimal]$terminalDA = $terminalRevenue * $terminalDARate
    [decimal]$terminalCapex = $terminalRevenue * $terminalCapexRate
    [decimal]$terminalNWC = $terminalRevenue * $terminalNWCRate
    [decimal]$terminalWCInvestment = $terminalNWC - [decimal]$last.NWC
    [decimal]$terminalOther = $terminalRevenue * $terminalOtherRate
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOther
    [decimal]$terminalNetBorrowing = if ($ZeroNetBorrowing) { 0 } else { $L * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalNOPAT = $terminalOperatingIncome * (1 - [decimal]$Outcome.TaxRate[9])
    [decimal]$terminalReinvestmentRate = $terminalNetInvestment / $terminalNOPAT
    [decimal]$terminalRONIC = $g / $terminalReinvestmentRate
    [decimal]$terminalIC = [decimal]$last.InvestedCapital + $terminalNetInvestment
    [decimal]$terminalBSRONIC = $terminalNOPAT / (([decimal]$last.InvestedCapital + $terminalIC) / 2)

    $discountFactors = Get-RefuteDiscountFactors $r
    [decimal]$pvCash = 0
    for ($i = 0; $i -lt 10; $i++) { $pvCash += [decimal]$rows[$i].OwnerCash / [decimal]$discountFactors[$i] }
    [decimal]$terminalValue = $terminalOwnerCash / ($r - $g)
    [decimal]$pvTerminal = $terminalValue / [decimal]$discountFactors[9]
    [decimal]$equity = $pvCash + $pvTerminal + $ExcessAssets

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Probability=[decimal]$Outcome.Probability; Rows=$rows
        PVCash=$pvCash; PVTerminal=$pvTerminal; ExcessAssets=$ExcessAssets; Equity=$equity; PerShare=$equity/$shares
        TerminalRevenue=$terminalRevenue; TerminalOperatingMargin=($terminalGM-$terminalOpexRate)
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalNWC=$terminalNWC
        TerminalWCInvestment=$terminalWCInvestment; TerminalOther=$terminalOther; TerminalNetInvestment=$terminalNetInvestment
        TerminalOwnerCash=$terminalOwnerCash; TerminalReinvestmentRate=$terminalReinvestmentRate
        TerminalRONIC=$terminalRONIC; TerminalBSRONIC=$terminalBSRONIC
        MaxBridgeResidual=$maxBridgeResidual; MaxBalanceResidual=$maxBalanceResidual
    }
}

function Get-RefuteSet([decimal]$ExcessAssets, [string]$Mode, [bool]$ZeroNetBorrowing = $false) {
    $set = @()
    foreach ($outcome in $outcomes) { $set += Invoke-RefuteOutcome $outcome $ExcessAssets $Mode $ZeroNetBorrowing }
    return ,$set
}

function Get-WeightedValue($Set) {
    [decimal]$weighted = 0
    foreach ($item in $Set) { $weighted += [decimal]$item.Probability * [decimal]$item.PerShare }
    return $weighted
}

$recomputedOriginal = Get-RefuteSet $valuationDateExcessAssets 'Original'
$afterBorrowingFix = Get-RefuteSet $excessAfterBorrowingFix 'Original'
$afterTaxReserve = Get-RefuteSet $correctedExcessAssets 'Original'
$corrected = Get-RefuteSet $correctedExcessAssets 'Corrected'
$correctedZeroBorrow = Get-RefuteSet $correctedExcessAssets 'Corrected' $true
$truePreFade = Get-RefuteSet $valuationDateExcessAssets 'HoldP5'

"Known test: (100 + 20 - 5) / 5 = $known"
"Rate recheck: $treasury10Y + $impliedERP = $recheckedRate"
"Probability recheck: $recheckedProbability"
"Historical bridge: reported WC=$reportedWCInvestment corrected WC=$correctedWCInvestment reported owner cash=$reportedOwnerCash corrected owner cash=$correctedOwnerCash"
"Corrected SBC history:"
$correctedSBC | ForEach-Object { [pscustomobject]@{FY=$_.FY;SBC=$_.SBC;SBCPct=$_.SBC/$_.Revenue} } | Format-Table -AutoSize
"Corrected working-capital history:"
$correctedWCHistory | ForEach-Object { [pscustomobject]@{FY=$_.FY;WCInvestment=$_.WCInvestment;WCPct=$_.WCInvestment/$_.Revenue} } | Format-Table -AutoSize
"Excess assets: modeled=$valuationDateExcessAssets stub net borrowing=$stubNetBorrowing tax reserve=$taxPayableReserve corrected=$correctedExcessAssets"
"Operating-cash sensitivity: each additional USD1bn reserve reduces per-share value by $perSharePerBillionOperatingCash"

"`nPRIMARY RECOMPUTATION AND CORRECTIONS"
for ($i = 0; $i -lt $outcomes.Count; $i++) {
    [pscustomobject]@{
        ID=$outcomes[$i].ID
        Modeled=$results[$i].Value.PerShare
        RecomputedOriginal=$recomputedOriginal[$i].PerShare
        BorrowingFixEffect=$afterBorrowingFix[$i].PerShare-$recomputedOriginal[$i].PerShare
        TaxReserveEffect=$afterTaxReserve[$i].PerShare-$afterBorrowingFix[$i].PerShare
        O1FadeEffect=$corrected[$i].PerShare-$afterTaxReserve[$i].PerShare
        Corrected=$corrected[$i].PerShare
        CorrectedZeroBorrow=$correctedZeroBorrow[$i].PerShare
        TerminalOM=$corrected[$i].TerminalOperatingMargin
        TerminalRONIC=$corrected[$i].TerminalRONIC
        TerminalBSRONIC=$corrected[$i].TerminalBSRONIC
        MaxBalanceResidual=$corrected[$i].MaxBalanceResidual
    } | Format-List
}

"`nWEIGHTED"
[pscustomobject]@{
    Modeled=Get-WeightedValue $recomputedOriginal
    AfterBorrowingFix=Get-WeightedValue $afterBorrowingFix
    AfterTaxReserve=Get-WeightedValue $afterTaxReserve
    Corrected=Get-WeightedValue $corrected
    BorrowingFixEffect=(Get-WeightedValue $afterBorrowingFix)-(Get-WeightedValue $recomputedOriginal)
    TaxReserveEffect=(Get-WeightedValue $afterTaxReserve)-(Get-WeightedValue $afterBorrowingFix)
    O1FadeEffect=(Get-WeightedValue $corrected)-(Get-WeightedValue $afterTaxReserve)
} | Format-List

"`nPRE-FADE SENSITIVITY FORMULA CHECK"
[decimal]$weightedReportedPreFade=0
[decimal]$weightedTruePreFade=0
for ($i = 0; $i -lt $outcomes.Count; $i++) {
    [decimal]$reportedPF=$results[$i].PreFade.PerShare
    [decimal]$truePF=$truePreFade[$i].PerShare
    $weightedReportedPreFade += [decimal]$outcomes[$i].Probability*$reportedPF
    $weightedTruePreFade += [decimal]$outcomes[$i].Probability*$truePF
    [pscustomobject]@{ID=$outcomes[$i].ID;ReportedPreFade=$reportedPF;TrueHoldP5=$truePF;Effect=$truePF-$reportedPF} | Format-List
}
[pscustomobject]@{WeightedReportedPreFade=$weightedReportedPreFade;WeightedTrueHoldP5=$weightedTruePreFade;Effect=$weightedTruePreFade-$weightedReportedPreFade}|Format-List

"`nCORRECTED SCHEDULES"
foreach ($item in $corrected) {
    "Outcome $($item.ID)"
    $item.Rows | Select-Object Period,Revenue,OperatingIncome,Interest,Tax,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash,InvestedCapital,Debt | Format-Table -AutoSize
    [pscustomobject]@{
        ID=$item.ID;TerminalRevenue=$item.TerminalRevenue;TerminalOperatingMargin=$item.TerminalOperatingMargin
        TerminalDA=$item.TerminalDA;TerminalCapex=$item.TerminalCapex;TerminalNWC=$item.TerminalNWC
        TerminalWCInvestment=$item.TerminalWCInvestment;TerminalOther=$item.TerminalOther
        TerminalNetInvestment=$item.TerminalNetInvestment;TerminalOwnerCash=$item.TerminalOwnerCash
        TerminalReinvestmentRate=$item.TerminalReinvestmentRate;TerminalRONIC=$item.TerminalRONIC
        TerminalBSRONIC=$item.TerminalBSRONIC;PVCash=$item.PVCash;PVTerminal=$item.PVTerminal
        ExcessAssets=$item.ExcessAssets;Equity=$item.Equity;PerShare=$item.PerShare
    } | Format-List
}
