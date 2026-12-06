$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Review-stage independent recomputation. USD millions; shares in millions.
# The outcome driver arrays are the model-stage inputs; all valuation formulas below
# are reimplemented rather than calling the model/refute valuation functions.
. .\03-model-dcf.ps1 | Out-Null

$ReviewSharesOutstanding = [decimal]'4773.629865'
$ReviewGAAPDilutiveAwards = [decimal]'121'
$ReviewSBCRepurchaseRemoval = [decimal]'50'
$ReviewShares = $ReviewSharesOutstanding + $ReviewGAAPDilutiveAwards + $ReviewSBCRepurchaseRemoval
$ReviewProbabilities = [ordered]@{
    O1 = [decimal]'0.30'; O2 = [decimal]'0.36'; O3 = [decimal]'0.21'
    O4 = [decimal]'0.10'; O5 = [decimal]'0.03'
}
$CompareReportedValues = [ordered]@{
    O1 = [decimal]'393.60'; O2 = [decimal]'177.67'; O3 = [decimal]'183.44'
    O4 = [decimal]'64.58'; O5 = [decimal]'0.00'
}
$RefuteBeforeValues = [ordered]@{
    O1 = [decimal]'397.62'; O2 = [decimal]'179.49'; O3 = [decimal]'185.32'
    O4 = [decimal]'65.24'; O5 = [decimal]'0.00'
}
$OutcomeNames = [ordered]@{
    O1 = 'Platform renewal'; O2 = 'Contract harvest'; O3 = 'Deployment deferral'
    O4 = 'Contract impairment'; O5 = 'Capital workout'
}

if (([decimal]9 / [decimal]4) -ne [decimal]'2.25') { throw 'Decimal arithmetic test failed.' }
if ($ReviewShares -ne [decimal]'4944.629865') { throw 'Corrected share bridge failed.' }

function Invoke-ReviewDCF {
    param(
        [Parameter(Mandatory)]$Outcome,
        [decimal]$DiscountRate,
        [bool]$HoldP3OperatingRatios = $false,
        [bool]$ReproduceOldTerminalOnlySensitivity = $false
    )

    $reviewDebt = $OpeningDebtAtValuation
    $reviewIC = $OpeningInvestedCapital
    $reviewNWC = $OpeningNWC
    $reviewDiscountFactor = [decimal]1
    $reviewPVExplicit = [decimal]0
    $reviewRows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $operatingIndex = if ($HoldP3OperatingRatios -and $i -ge 3) { 2 } else { $i }
        $reviewRevenue = $Outcome.AI[$i] + $Outcome.NonAI[$i] + $Outcome.Software[$i]
        $reviewEBIT = $reviewRevenue * $Outcome.OpMargin[$operatingIndex]
        $reviewInterest = $reviewDebt * $Outcome.InterestRate[$i]
        $reviewEBT = $reviewEBIT - $reviewInterest
        $reviewTax = if ($reviewEBT -gt 0) { $reviewEBT * $Outcome.Tax[$i] } else { [decimal]0 }
        $reviewNetIncome = $reviewEBT - $reviewTax
        $reviewDA = $reviewRevenue * $Outcome.DAPct[$operatingIndex]
        $reviewCapex = $reviewRevenue * $Outcome.CapexPct[$operatingIndex]
        $reviewNWCEnd = $reviewRevenue * $Outcome.NWCPct[$operatingIndex]
        $reviewWCInvestment = $reviewNWCEnd - $reviewNWC
        $reviewOther = $reviewRevenue * $Outcome.OtherPct[$operatingIndex]
        $reviewNetInvestment = $reviewCapex - $reviewDA + $reviewWCInvestment + $reviewOther
        $reviewNetBorrowing = $L * $reviewNetInvestment
        $reviewOwnerCash = $reviewNetIncome + $reviewDA - $reviewCapex - $reviewWCInvestment - $reviewOther + $reviewNetBorrowing
        $reviewDebtEnd = $reviewDebt + $reviewNetBorrowing
        $reviewICEnd = $reviewIC + $reviewNetInvestment
        $reviewDiscountFactor = $reviewDiscountFactor * ([decimal]1 + $DiscountRate)
        $reviewPV = $reviewOwnerCash / $reviewDiscountFactor
        $reviewPVExplicit += $reviewPV
        $reviewNOPAT = $reviewEBIT * ([decimal]1 - $Outcome.Tax[$i])
        $reviewRows += [pscustomobject]@{
            Period = $i + 1
            EndDate = $ValuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            Revenue = $reviewRevenue
            EBIT = $reviewEBIT
            Interest = $reviewInterest
            Tax = $reviewTax
            NetIncome = $reviewNetIncome
            DA = $reviewDA
            Capex = $reviewCapex
            WCInvestment = $reviewWCInvestment
            Other = $reviewOther
            NetInvestment = $reviewNetInvestment
            NetBorrowing = $reviewNetBorrowing
            OwnerCash = $reviewOwnerCash
            DebtEnd = $reviewDebtEnd
            ICEnd = $reviewICEnd
            NOPAT = $reviewNOPAT
            DiscountFactor = $reviewDiscountFactor
            PV = $reviewPV
        }
        $reviewDebt = $reviewDebtEnd
        $reviewIC = $reviewICEnd
        $reviewNWC = $reviewNWCEnd
    }

    $reviewLast = $reviewRows[9]
    $terminalOperatingIndex = if ($HoldP3OperatingRatios -or $ReproduceOldTerminalOnlySensitivity) { 2 } else { 9 }
    $terminalTaxInterestIndex = if ($ReproduceOldTerminalOnlySensitivity) { 2 } else { 9 }
    $terminalRevenue = $reviewLast.Revenue * ([decimal]1 + $Outcome.G)
    $terminalEBIT = $terminalRevenue * $Outcome.OpMargin[$terminalOperatingIndex]
    $terminalInterest = $reviewLast.DebtEnd * $Outcome.InterestRate[$terminalTaxInterestIndex]
    $terminalEBT = $terminalEBIT - $terminalInterest
    $terminalTax = if ($terminalEBT -gt 0) { $terminalEBT * $Outcome.Tax[$terminalTaxInterestIndex] } else { [decimal]0 }
    $terminalNetIncome = $terminalEBT - $terminalTax
    $terminalDA = $terminalRevenue * $Outcome.DAPct[$terminalOperatingIndex]
    $terminalCapex = $terminalRevenue * $Outcome.CapexPct[$terminalOperatingIndex]
    $terminalWCInvestment = ($terminalRevenue - $reviewLast.Revenue) * $Outcome.NWCPct[$terminalOperatingIndex]
    $terminalOther = $terminalRevenue * $Outcome.OtherPct[$terminalOperatingIndex]
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOther
    $terminalNetBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $Outcome.G)
    $terminalPV = $terminalValue / $reviewLast.DiscountFactor
    $reviewEquityPV = $reviewPVExplicit + $terminalPV + $ExcessAssets

    [pscustomobject]@{
        Rows = $reviewRows
        PVExplicit = $reviewPVExplicit
        TerminalRevenue = $terminalRevenue
        TerminalNetIncome = $terminalNetIncome
        TerminalDA = $terminalDA
        TerminalCapex = $terminalCapex
        TerminalWCInvestment = $terminalWCInvestment
        TerminalOther = $terminalOther
        TerminalNetInvestment = $terminalNetInvestment
        TerminalNetBorrowing = $terminalNetBorrowing
        TerminalOwnerCash = $terminalOwnerCash
        TerminalPV = $terminalPV
        EquityPV = $reviewEquityPV
        PerShare = $reviewEquityPV / $ReviewShares
        PerShareOnOldShares = $reviewEquityPV / $Shares
    }
}

$ReviewResults = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    $ReviewResults[$id] = Invoke-ReviewDCF -Outcome $Outcomes[$id] -DiscountRate $R
}

# O5 is a one-period workout rather than a going-concern terminal model.
$ReviewO5Revenue = [decimal]'90000'
$ReviewO5EBIT = $ReviewO5Revenue * [decimal]'-0.20'
$ReviewO5Interest = $OpeningDebtAtValuation * [decimal]'0.09'
$ReviewO5NetIncome = $ReviewO5EBIT - $ReviewO5Interest
$ReviewO5DA = $ReviewO5Revenue * [decimal]'0.08'
$ReviewO5Capex = $ReviewO5Revenue * [decimal]'0.01'
$ReviewO5WCInvestment = $ReviewO5Revenue * [decimal]'0.05'
$ReviewO5Other = $ReviewO5Revenue * [decimal]'0.50'
$ReviewO5OwnerCash = $ReviewO5NetIncome + $ReviewO5DA - $ReviewO5Capex - $ReviewO5WCInvestment - $ReviewO5Other
$ReviewO5UnflooredEquity = ($ReviewO5OwnerCash / ([decimal]1 + $R)) + $ExcessAssets
$ReviewO5UnflooredPerShare = $ReviewO5UnflooredEquity / $ReviewShares
$ReviewO5PerShare = if ($ReviewO5UnflooredPerShare -gt 0) { $ReviewO5UnflooredPerShare } else { [decimal]0 }

$ReviewExactValues = [ordered]@{
    O1 = $ReviewResults.O1.PerShare
    O2 = $ReviewResults.O2.PerShare
    O3 = $ReviewResults.O3.PerShare
    O4 = $ReviewResults.O4.PerShare
    O5 = $ReviewO5PerShare
}

$ReviewProbabilitySum = [decimal]0
$ReviewWeightedExact = [decimal]0
$ReviewWeightedFromDisplayed = [decimal]0
foreach ($id in $ReviewProbabilities.Keys) {
    $ReviewProbabilitySum += $ReviewProbabilities[$id]
    $ReviewWeightedExact += $ReviewProbabilities[$id] * $ReviewExactValues[$id]
    $ReviewWeightedFromDisplayed += $ReviewProbabilities[$id] * $CompareReportedValues[$id]
    if ([decimal]::Round($ReviewExactValues[$id], 2, [MidpointRounding]::AwayFromZero) -ne $CompareReportedValues[$id]) {
        throw "$id does not match the compare-stage value."
    }
}
if ([math]::Abs(($ReviewProbabilitySum - [decimal]1)) -gt [decimal]'0.000000001') { throw 'Probabilities do not sum to one.' }

# R1: reproduce the reported faulty sensitivity and the corrected P3-ratios-held sensitivity.
$ReviewR1 = [ordered]@{}
$ReviewR1WeightedReported = [decimal]0
$ReviewR1WeightedCorrectedOldShares = [decimal]0
foreach ($id in @('O1','O2','O3','O4')) {
    $oldSensitivity = Invoke-ReviewDCF -Outcome $Outcomes[$id] -DiscountRate $R -ReproduceOldTerminalOnlySensitivity $true
    $correctSensitivity = Invoke-ReviewDCF -Outcome $Outcomes[$id] -DiscountRate $R -HoldP3OperatingRatios $true
    $ReviewR1[$id] = [pscustomobject]@{
        ReportedFormula = $oldSensitivity.PerShareOnOldShares
        CorrectedOldShares = $correctSensitivity.PerShareOnOldShares
        CorrectedNewShares = $correctSensitivity.PerShare
        IsolatedEffectOldShares = $correctSensitivity.PerShareOnOldShares - $oldSensitivity.PerShareOnOldShares
    }
    $ReviewR1WeightedReported += $ReviewProbabilities[$id] * $oldSensitivity.PerShareOnOldShares
    $ReviewR1WeightedCorrectedOldShares += $ReviewProbabilities[$id] * $correctSensitivity.PerShareOnOldShares
}

# C3: the $1bn conditional investment swaps cash for a separately valued asset at cost.
$ReviewAnthropicCashLeg = -[decimal]'1000' / $ReviewShares
$ReviewAnthropicAssetLeg = [decimal]'1000' / $ReviewShares
$ReviewAnthropicNetAtCost = $ReviewAnthropicCashLeg + $ReviewAnthropicAssetLeg
$ReviewAnthropicO4FullImpairmentBound = $ReviewAnthropicCashLeg
$ReviewAnthropicWeightedBound = $ReviewProbabilities.O4 * $ReviewAnthropicO4FullImpairmentBound

# Validate the exact deliverable schema and its agreement with the displayed table.
$ReviewJsonObjects = @()
foreach ($id in $ReviewProbabilities.Keys) {
    $ReviewJsonObjects += [pscustomobject][ordered]@{
        name = $OutcomeNames[$id]
        probability = $ReviewProbabilities[$id]
        fair_value = $CompareReportedValues[$id]
    }
}
$ReviewJson = $ReviewJsonObjects | ConvertTo-Json -Compress
$ReviewParsedJson = $ReviewJson | ConvertFrom-Json
if ($ReviewParsedJson.Count -ne 5) { throw 'JSON outcome count is not five.' }
for ($i = 0; $i -lt $ReviewParsedJson.Count; $i++) {
    $properties = @($ReviewParsedJson[$i].PSObject.Properties.Name)
    if (($properties -join ',') -ne 'name,probability,fair_value') { throw "JSON schema mismatch at item $i." }
    $id = @($ReviewProbabilities.Keys)[$i]
    if ($ReviewParsedJson[$i].name -ne $OutcomeNames[$id] -or
        [decimal]$ReviewParsedJson[$i].probability -ne $ReviewProbabilities[$id] -or
        [decimal]$ReviewParsedJson[$i].fair_value -ne $CompareReportedValues[$id]) {
        throw "JSON/table mismatch at $id."
    }
}

"KNOWN TEST: 9 / 4 = $([decimal]9 / [decimal]4)"
"SHARES: $ReviewSharesOutstanding + $ReviewGAAPDilutiveAwards + $ReviewSBCRepurchaseRemoval = $ReviewShares"
"PROBABILITY SUM: $ReviewProbabilitySum"
"OUTCOME|PV P1-P10|PV terminal|Excess assets|Equity PV|Exact/share|Displayed/share|Before R2|R2 displayed effect"
foreach ($id in @('O1','O2','O3','O4')) {
    $x = $ReviewResults[$id]
    $effect = $CompareReportedValues[$id] - $RefuteBeforeValues[$id]
    "$id|$($x.PVExplicit)|$($x.TerminalPV)|$ExcessAssets|$($x.EquityPV)|$($x.PerShare)|$($CompareReportedValues[$id])|$($RefuteBeforeValues[$id])|$effect"
}
"O5|OwnerCash=$ReviewO5OwnerCash|UnflooredEquity=$ReviewO5UnflooredEquity|Unfloored/share=$ReviewO5UnflooredPerShare|Floored/share=$ReviewO5PerShare"
"WEIGHTED EXACT: $ReviewWeightedExact"
"WEIGHTED DISPLAYED INPUTS: $ReviewWeightedFromDisplayed"
"WEIGHTED ROUNDED: $([decimal]::Round($ReviewWeightedExact,2,[MidpointRounding]::AwayFromZero))"
"R1 ID|reported formula old shares|corrected old shares|corrected new shares|isolated effect old shares"
foreach ($id in @('O1','O2','O3','O4')) {
    $x = $ReviewR1[$id]
    "$id|$($x.ReportedFormula)|$($x.CorrectedOldShares)|$($x.CorrectedNewShares)|$($x.IsolatedEffectOldShares)"
}
"R1 WEIGHTED REPORTED: $ReviewR1WeightedReported"
"R1 WEIGHTED CORRECTED OLD SHARES: $ReviewR1WeightedCorrectedOldShares"
"R1 WEIGHTED ISOLATED EFFECT: $($ReviewR1WeightedCorrectedOldShares-$ReviewR1WeightedReported)"
"C3 CASH LEG: $ReviewAnthropicCashLeg"
"C3 ASSET LEG: $ReviewAnthropicAssetLeg"
"C3 NET AT COST: $ReviewAnthropicNetAtCost"
"C3 O4 FULL-IMPAIRMENT BOUND: $ReviewAnthropicO4FullImpairmentBound"
"C3 WEIGHTED BOUND: $ReviewAnthropicWeightedBound"
"JSON: $ReviewJson"
