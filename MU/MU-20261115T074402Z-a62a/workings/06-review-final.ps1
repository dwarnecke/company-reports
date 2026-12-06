# Micron Technology (MU) review-stage independent recomputation.
# All dollar figures are USD millions except per-share values. Rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-answer test required by the analytical policy.
[decimal]$known = ([decimal]100 + [decimal]20 - [decimal]5) / [decimal]5
if ($known -ne [decimal]23) { throw 'Decimal arithmetic test failed' }

# Load the model-stage driver definitions. No refute-stage code or values are loaded.
. .\03-model-dcf.ps1 | Out-Null

# Independently restated 2026 owner-cash bridge inputs from the filed cash-flow statement.
[decimal]$fyRevenue = 133188
[decimal]$fyNetIncome = 84969
[decimal]$fyDA = 9503
[decimal]$fyGrossCapex = 30712
[decimal]$fyGovernmentCapexProceeds = 3316
[decimal]$fyReceivablesInvestment = 25206
[decimal]$fyInventoryInvestment = 2017
[decimal]$fyAccountsPayableSource = 8707
[decimal]$fyOtherCurrentLiabilitiesSource = 3141
[decimal]$fyOtherNoncurrentLiabilitiesSource = 9633
[decimal]$fyOtherOperatingUse = 388
[decimal]$fyOtherReinvestment = 1046
[decimal]$fyNetBorrowing = -10043
[decimal]$fyNetCapex = $fyGrossCapex - $fyGovernmentCapexProceeds
[decimal]$fyWCInvestment = $fyReceivablesInvestment + $fyInventoryInvestment - $fyAccountsPayableSource - $fyOtherCurrentLiabilitiesSource - $fyOtherNoncurrentLiabilitiesSource + $fyOtherOperatingUse
[decimal]$fyOwnerCash = $fyNetIncome + $fyDA - $fyNetCapex - $fyWCInvestment - $fyOtherReinvestment + $fyNetBorrowing

# SBC expense from the compensation footnotes. These are the relevant history ratios.
$filedSBCExpense = @(
    [pscustomobject]@{FiscalYear=2022; Revenue=[decimal]30758; SBCExpense=[decimal]496},
    [pscustomobject]@{FiscalYear=2023; Revenue=[decimal]15540; SBCExpense=[decimal]557},
    [pscustomobject]@{FiscalYear=2024; Revenue=[decimal]25111; SBCExpense=[decimal]821},
    [pscustomobject]@{FiscalYear=2025; Revenue=[decimal]37378; SBCExpense=[decimal]975},
    [pscustomobject]@{FiscalYear=2026; Revenue=[decimal]133188; SBCExpense=[decimal]1282}
)

# Cash-flow reconciliation add-backs that R6 incorrectly called expense.
$cashFlowSBCReconciliation = @(
    [pscustomobject]@{FiscalYear=2022; CashFlowSBC=[decimal]514},
    [pscustomobject]@{FiscalYear=2023; CashFlowSBC=[decimal]596},
    [pscustomobject]@{FiscalYear=2024; CashFlowSBC=[decimal]833},
    [pscustomobject]@{FiscalYear=2025; CashFlowSBC=[decimal]972},
    [pscustomobject]@{FiscalYear=2026; CashFlowSBC=[decimal]1333}
)

# Independently restated valuation-date excess assets.
[decimal]$stubNetBorrowing = $q1NetBorrowing * $elapsedDays / $q1Days
[decimal]$taxPayableReserve = 9820
[decimal]$afterBorrowingExcess = $valuationDateExcessAssets - $stubNetBorrowing
[decimal]$finalExcessAssets = $afterBorrowingExcess - $taxPayableReserve

# O1's post-contract period ratios: a linear fade after period 5 to O2's period-10
# normalized operating and capital intensity. Revenue drivers remain O1's.
$o1PostContract = @{
    GrossMargin = @([decimal]0.624,0.568,0.512,0.456,0.400)
    OpexRate   = @([decimal]0.0644,0.0708,0.0772,0.0836,0.0900)
    CapexRate  = @([decimal]0.160,0.160,0.160,0.160,0.160)
    DARate     = @([decimal]0.076,0.082,0.088,0.094,0.100)
    NWCRate    = @([decimal]0.092,0.094,0.096,0.098,0.100)
    OtherRate  = @([decimal]0.0034,0.0033,0.0032,0.0031,0.0030)
}

function Get-ReviewRatio($Outcome, [string]$RatioName, [int]$Index, [string]$Mode) {
    if ($Mode -eq 'HoldP5' -and $Index -ge 5) {
        return [decimal]$Outcome.$RatioName[4]
    }
    if ($Mode -eq 'Final' -and $Outcome.ID -eq 'O1' -and $Index -ge 5 -and $o1PostContract.ContainsKey($RatioName)) {
        return [decimal]$o1PostContract[$RatioName][$Index - 5]
    }
    return [decimal]$Outcome.$RatioName[$Index]
}

function Get-ReviewDiscountFactors([decimal]$Rate) {
    $factors = @()
    [decimal]$factor = 1
    foreach ($period in 1..10) {
        $factor = $factor * (1 + $Rate)
        $factors += $factor
    }
    return ,$factors
}

function Invoke-ReviewOutcome($Outcome, [decimal]$ExcessAssets, [string]$Mode) {
    [decimal]$periodOneRevenue = ($Outcome.P1QuarterRevenue | Measure-Object -Sum).Sum
    [decimal]$unscaledSegmentRevenue = 0
    foreach ($segment in $segmentNames) {
        $unscaledSegmentRevenue += [decimal]$q4SegmentAnnualized[$segment] * [decimal]$Outcome.P1SegmentFactors[$segment]
    }
    [decimal]$segmentScale = $periodOneRevenue / $unscaledSegmentRevenue
    $segmentRevenue = @{}
    foreach ($segment in $segmentNames) {
        $segmentRevenue[$segment] = @([decimal]$q4SegmentAnnualized[$segment] * [decimal]$Outcome.P1SegmentFactors[$segment] * $segmentScale)
    }
    for ($index = 1; $index -lt 10; $index++) {
        foreach ($segment in $segmentNames) {
            $segmentRevenue[$segment] += [decimal]$segmentRevenue[$segment][$index - 1] * (1 + [decimal]$Outcome.Growth[$segment][$index])
        }
    }

    $rows = @()
    [decimal]$ppe = $openingPPE
    [decimal]$priorNWC = $openingNWC
    [decimal]$otherOperating = $openingOtherOperating
    [decimal]$debt = $openingDebt
    [decimal]$nol = 0
    [decimal]$maximumResidual = 0

    for ($index = 0; $index -lt 10; $index++) {
        [decimal]$revenue = 0
        foreach ($segment in $segmentNames) { $revenue += [decimal]$segmentRevenue[$segment][$index] }
        [decimal]$gm = Get-ReviewRatio $Outcome 'GrossMargin' $index $Mode
        [decimal]$opexRate = Get-ReviewRatio $Outcome 'OpexRate' $index $Mode
        [decimal]$capexRate = Get-ReviewRatio $Outcome 'CapexRate' $index $Mode
        [decimal]$daRate = Get-ReviewRatio $Outcome 'DARate' $index $Mode
        [decimal]$nwcRate = Get-ReviewRatio $Outcome 'NWCRate' $index $Mode
        [decimal]$otherRate = Get-ReviewRatio $Outcome 'OtherRate' $index $Mode
        [decimal]$operatingIncome = $revenue * ($gm - $opexRate)
        [decimal]$interest = $debt * [decimal]$interestRates[$index]
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$taxableIncome = 0
        if ($pretaxIncome -lt 0) {
            $nol += -$pretaxIncome
        } else {
            [decimal]$nolUsed = if ($nol -lt $pretaxIncome) { $nol } else { $pretaxIncome }
            $nol -= $nolUsed
            $taxableIncome = $pretaxIncome - $nolUsed
        }
        [decimal]$tax = $taxableIncome * [decimal]$Outcome.TaxRate[$index]
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$da = $revenue * $daRate
        [decimal]$capex = $revenue * $capexRate
        [decimal]$nwc = $revenue * $nwcRate
        [decimal]$wcInvestment = $nwc - $priorNWC
        [decimal]$otherReinvestment = $revenue * $otherRate
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$nextPPE = $ppe + $capex - $da
        [decimal]$nextOtherOperating = $otherOperating + $otherReinvestment
        [decimal]$investedCapital = $nextPPE + $nwc + $nextOtherOperating
        [decimal]$nextDebt = $debt + $netBorrowing

        [decimal]$bridgeResidual = $ownerCash - ($netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing)
        [decimal]$balanceResidual = $investedCapital - ($nextPPE + $nwc + $nextOtherOperating)
        [decimal]$debtResidual = $nextDebt - ($debt + $netBorrowing)
        [decimal]$segmentResidual = $revenue - ([decimal]$segmentRevenue.CMBU[$index] + [decimal]$segmentRevenue.CDBU[$index] + [decimal]$segmentRevenue.MCBU[$index] + [decimal]$segmentRevenue.AEBU[$index])
        foreach ($residual in @($bridgeResidual,$balanceResidual,$debtResidual,$segmentResidual)) {
            [decimal]$absoluteResidual = if ($residual -lt 0) { -$residual } else { $residual }
            if ($absoluteResidual -gt $maximumResidual) { $maximumResidual = $absoluteResidual }
        }

        $rows += [pscustomobject]@{
            Period=$index + 1
            EndDate=([datetime]'2026-11-15').AddYears($index + 1).ToString('yyyy-MM-dd')
            Revenue=$revenue; GrossMargin=$gm; OpexRate=$opexRate; OperatingIncome=$operatingIncome
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex
            NWC=$nwc; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            PPE=$nextPPE; OtherOperating=$nextOtherOperating; InvestedCapital=$investedCapital; Debt=$nextDebt
        }
        $ppe = $nextPPE
        $priorNWC = $nwc
        $otherOperating = $nextOtherOperating
        $debt = $nextDebt
    }

    $last = $rows[9]
    [decimal]$terminalGM = Get-ReviewRatio $Outcome 'GrossMargin' 9 $Mode
    [decimal]$terminalOpexRate = Get-ReviewRatio $Outcome 'OpexRate' 9 $Mode
    [decimal]$terminalCapexRate = Get-ReviewRatio $Outcome 'CapexRate' 9 $Mode
    [decimal]$terminalDARate = Get-ReviewRatio $Outcome 'DARate' 9 $Mode
    [decimal]$terminalNWCRate = Get-ReviewRatio $Outcome 'NWCRate' 9 $Mode
    [decimal]$terminalOtherRate = Get-ReviewRatio $Outcome 'OtherRate' 9 $Mode
    [decimal]$terminalRevenue = [decimal]$last.Revenue * (1 + $g)
    [decimal]$terminalOperatingIncome = $terminalRevenue * ($terminalGM - $terminalOpexRate)
    [decimal]$terminalInterest = [decimal]$last.Debt * [decimal]$interestRates[9]
    [decimal]$terminalPretax = $terminalOperatingIncome - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]$Outcome.TaxRate[9] } else { 0 }
    [decimal]$terminalNI = $terminalPretax - $terminalTax
    [decimal]$terminalDA = $terminalRevenue * $terminalDARate
    [decimal]$terminalCapex = $terminalRevenue * $terminalCapexRate
    [decimal]$terminalNWC = $terminalRevenue * $terminalNWCRate
    [decimal]$terminalWCInvestment = $terminalNWC - [decimal]$last.NWC
    [decimal]$terminalOther = $terminalRevenue * $terminalOtherRate
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOther
    [decimal]$terminalNetBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalNOPAT = $terminalOperatingIncome * (1 - [decimal]$Outcome.TaxRate[9])
    [decimal]$terminalReinvestmentRate = $terminalNetInvestment / $terminalNOPAT
    [decimal]$terminalRONIC = $g / $terminalReinvestmentRate
    [decimal]$terminalInvestedCapital = [decimal]$last.InvestedCapital + $terminalNetInvestment
    [decimal]$terminalBSROIC = $terminalNOPAT / (([decimal]$last.InvestedCapital + $terminalInvestedCapital) / 2)

    $discountFactors = Get-ReviewDiscountFactors $r
    [decimal]$pvCash = 0
    for ($index = 0; $index -lt 10; $index++) {
        $pvCash += [decimal]$rows[$index].OwnerCash / [decimal]$discountFactors[$index]
    }
    [decimal]$terminalValue = $terminalOwnerCash / ($r - $g)
    [decimal]$pvTerminal = $terminalValue / [decimal]$discountFactors[9]
    [decimal]$equityValue = $pvCash + $pvTerminal + $ExcessAssets

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Probability=[decimal]$Outcome.Probability; Rows=$rows
        PVCash=$pvCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; ExcessAssets=$ExcessAssets
        EquityValue=$equityValue; PerShare=$equityValue/$shares; MaximumResidual=$maximumResidual
        TerminalRevenue=$terminalRevenue; TerminalOperatingMargin=$terminalGM-$terminalOpexRate
        TerminalNI=$terminalNI; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex
        TerminalNWC=$terminalNWC; TerminalWCInvestment=$terminalWCInvestment
        TerminalOther=$terminalOther; TerminalNetInvestment=$terminalNetInvestment
        TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash
        TerminalReinvestmentRate=$terminalReinvestmentRate; TerminalRONIC=$terminalRONIC
        TerminalBSROIC=$terminalBSROIC
    }
}

function Get-ReviewSet([decimal]$ExcessAssets, [string]$Mode) {
    $set = @()
    foreach ($outcome in $outcomes) { $set += Invoke-ReviewOutcome $outcome $ExcessAssets $Mode }
    return $set
}

function Get-WeightedReviewValue($Set) {
    [decimal]$total = 0
    foreach ($item in $Set) { $total += [decimal]$item.Probability * [decimal]$item.PerShare }
    return $total
}

$original = @(Get-ReviewSet $valuationDateExcessAssets 'Original')
$afterBorrowing = @(Get-ReviewSet $afterBorrowingExcess 'Original')
$afterTaxReserve = @(Get-ReviewSet $finalExcessAssets 'Original')
$final = @(Get-ReviewSet $finalExcessAssets 'Final')
$truePreFade = @(Get-ReviewSet $valuationDateExcessAssets 'HoldP5')

# Values reported by the Compare stage, used only after the independent re-derivation.
$reportedFinal = @{
    O1=[decimal]1632.8811412568
    O2=[decimal]952.0077290039
    O3=[decimal]439.2573817063
    O4=[decimal]190.4979039222
}

# Exact table and JSON checks.
[decimal]$probabilitySum = ($final | Measure-Object Probability -Sum).Sum
if ([math]::Abs([double]($probabilitySum - 1)) -gt 0.000000001) { throw "Probability sum failed: $probabilitySum" }
[decimal]$weightedExact = Get-WeightedReviewValue $final
[decimal]$weightedRoundedTable = 0
foreach ($item in $final) {
    [decimal]$roundedValue = [math]::Round([decimal]$item.PerShare,2)
    $weightedRoundedTable += [decimal]$item.Probability * $roundedValue
}

$jsonText = @'
[
  {"name": "Contracted scarcity", "probability": 0.30, "fair_value": 1632.88},
  {"name": "Orderly normalization", "probability": 0.45, "fair_value": 952.01},
  {"name": "Contract unwind", "probability": 0.17, "fair_value": 439.26},
  {"name": "Micron displacement", "probability": 0.08, "fair_value": 190.50}
]
'@
$parsedJson = ConvertFrom-Json -InputObject $jsonText
if ($parsedJson.Count -ne $final.Count) { throw "JSON outcome count failed: json=$($parsedJson.Count) final=$($final.Count)" }
for ($index = 0; $index -lt $final.Count; $index++) {
    $propertyNames = @($parsedJson[$index].PSObject.Properties.Name | Sort-Object)
    if (($propertyNames -join ',') -ne 'fair_value,name,probability') { throw "JSON properties failed at index $index" }
    if ($parsedJson[$index].name -ne $final[$index].Name) { throw "JSON name failed at index $index" }
    if ([decimal]$parsedJson[$index].probability -ne [decimal]$final[$index].Probability) { throw "JSON probability failed at index $index" }
    if ([decimal]$parsedJson[$index].fair_value -ne [math]::Round([decimal]$final[$index].PerShare,2)) { throw "JSON fair value failed at index $index" }
}

"Known test: (100 + 20 - 5) / 5 = $known"
"FY2026 bridge: revenue=$fyRevenue NI=$fyNetIncome DA=$fyDA netCapex=$fyNetCapex WCInvestment=$fyWCInvestment otherReinvestment=$fyOtherReinvestment netBorrowing=$fyNetBorrowing ownerCash=$fyOwnerCash"
"Excess assets: model=$valuationDateExcessAssets less stub borrowing=$stubNetBorrowing less tax reserve=$taxPayableReserve final=$finalExcessAssets"
"Probability sum=$probabilitySum; exact weighted value=$weightedExact; rounded-table weighted value=$weightedRoundedTable"
"JSON parse/schema/table match=PASS"
"SBC expense series, contrasted with the cash-flow reconciliation values R6 mislabeled"
$sbcCheck = @()
for ($index = 0; $index -lt $filedSBCExpense.Count; $index++) {
    $sbcCheck += [pscustomobject]@{
        FiscalYear=$filedSBCExpense[$index].FiscalYear
        SBCExpense=$filedSBCExpense[$index].SBCExpense
        CashFlowReconciliation=$cashFlowSBCReconciliation[$index].CashFlowSBC
        ExpensePercent=[decimal]$filedSBCExpense[$index].SBCExpense/[decimal]$filedSBCExpense[$index].Revenue
    }
}
$sbcCheck | Format-Table -AutoSize

"`nRECOMPUTATION AGAINST REPORTED FINAL VALUES"
for ($index = 0; $index -lt $final.Count; $index++) {
    [pscustomobject]@{
        ID=$final[$index].ID
        Reported=$reportedFinal[$final[$index].ID]
        Recomputed=$final[$index].PerShare
        Difference=$final[$index].PerShare-$reportedFinal[$final[$index].ID]
        MaxIdentityResidual=$final[$index].MaximumResidual
    } | Format-List
}

"`nCHANGE-LEDGER EFFECT REPRODUCTION"
[pscustomobject]@{
    R2_O1=$afterBorrowing[0].PerShare-$original[0].PerShare
    R2_O2=$afterBorrowing[1].PerShare-$original[1].PerShare
    R2_O3=$afterBorrowing[2].PerShare-$original[2].PerShare
    R2_O4=$afterBorrowing[3].PerShare-$original[3].PerShare
    R2_Weighted=(Get-WeightedReviewValue $afterBorrowing)-(Get-WeightedReviewValue $original)
    R3_O1=$afterTaxReserve[0].PerShare-$afterBorrowing[0].PerShare
    R3_O2=$afterTaxReserve[1].PerShare-$afterBorrowing[1].PerShare
    R3_O3=$afterTaxReserve[2].PerShare-$afterBorrowing[2].PerShare
    R3_O4=$afterTaxReserve[3].PerShare-$afterBorrowing[3].PerShare
    R3_Weighted=(Get-WeightedReviewValue $afterTaxReserve)-(Get-WeightedReviewValue $afterBorrowing)
    R4_O1=$final[0].PerShare-$afterTaxReserve[0].PerShare
    R4_Weighted=(Get-WeightedReviewValue $final)-(Get-WeightedReviewValue $afterTaxReserve)
} | Format-List

"`nR5 PRE-FADE SENSITIVITY REPRODUCTION"
[decimal]$weightedReportedPreFade = 0
[decimal]$weightedTruePreFade = 0
for ($index = 0; $index -lt $outcomes.Count; $index++) {
    [decimal]$reportedPreFade = [decimal]$results[$index].PreFade.PerShare
    [decimal]$recomputedPreFade = [decimal]$truePreFade[$index].PerShare
    $weightedReportedPreFade += [decimal]$outcomes[$index].Probability * $reportedPreFade
    $weightedTruePreFade += [decimal]$outcomes[$index].Probability * $recomputedPreFade
    [pscustomobject]@{
        ID=$outcomes[$index].ID
        Reported=$reportedPreFade
        RecomputedHoldP5=$recomputedPreFade
        Effect=$recomputedPreFade-$reportedPreFade
    } | Format-List
}
[pscustomobject]@{
    WeightedReported=$weightedReportedPreFade
    WeightedRecomputed=$weightedTruePreFade
    Effect=$weightedTruePreFade-$weightedReportedPreFade
} | Format-List

"`nONLY CHANGED SCHEDULE: O1 CONTRACTED SCARCITY"
$final[0].Rows | Select-Object Period,EndDate,Revenue,GrossMargin,OpexRate,OperatingIncome,Interest,Tax,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash,InvestedCapital,Debt | Format-Table -AutoSize
"O1 terminal and DCF"
$final[0] | Select-Object TerminalRevenue,TerminalOperatingMargin,TerminalNI,TerminalDA,TerminalCapex,TerminalNWC,TerminalWCInvestment,TerminalOther,TerminalNetInvestment,TerminalNetBorrowing,TerminalOwnerCash,TerminalReinvestmentRate,TerminalRONIC,TerminalBSROIC,PVCash,TerminalValue,PVTerminal,ExcessAssets,EquityValue,PerShare | Format-List

"`nALL FINAL VALUES"
$final | Select-Object ID,Name,Probability,PerShare,PVCash,PVTerminal,ExcessAssets | Format-Table -AutoSize
