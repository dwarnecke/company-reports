param()
$ErrorActionPreference = 'Stop'

# USD and share figures are in millions except per-share amounts.
# MarketScreener AMD Financials, projected income statements, retrieved 2026-11-30.
$quarters = [ordered]@{
    '26Q4' = @{ Revenue=[decimal]17057; NI=[decimal]4186 }
    '27Q1' = @{ Revenue=[decimal]19071; NI=[decimal]4669 }
    '27Q2' = @{ Revenue=[decimal]22224; NI=[decimal]5976 }
    '27Q3' = @{ Revenue=[decimal]25903; NI=[decimal]7366 }
    '27Q4' = @{ Revenue=[decimal]29201; NI=[decimal]8596 }
    '28Q1' = @{ Revenue=[decimal]28973; NI=[decimal]8897 }
    '28Q2' = @{ Revenue=[decimal]30863; NI=[decimal]9352 }
    '28Q3' = @{ Revenue=[decimal]33874; NI=[decimal]10726 }
}
$annual = @{
    '27' = @{ Revenue=[decimal]95766; NI=[decimal]25548 }
    '28' = @{ Revenue=[decimal]133743; NI=[decimal]38926 }
}
# GuruFocus AMD FCF-based DCF, Calculation, as of 2026-11-29, retrieved 2026-11-30.
[decimal]$guruRate = 0.11
[decimal]$guruGrowth = 0.04
[int]$guruTerm = 10
[decimal]$guruInputFCF = 4.270
[decimal]$guruFirstGrowth = 0.20
# AMD FY2025 10-K and Q3 FY2026 10-Q, continuing cash flows, recomputed in Refute.
[decimal]$continuingFCF = 6760
# MarketScreener Financials, Forecast Financial Ratios, Number of stocks.
[decimal]$vendorBasicShares = 1656.318

if ([math]::Abs([decimal]100 / ([decimal]1.1 * [decimal]1.1) - [decimal]82.64462809917355371900826446) -gt [decimal]0.00000001) {
    throw 'Known discounting check failed.'
}
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

function Get-WeightedShare($series) {
    [decimal]$total = 0
    foreach ($key in $scenarios.Keys) {
        $total += $series[$key] * $scenarios[$key].Probability
    }
    return $total
}

function Get-DiagnosticValue($terms,$value,[decimal]$rate,[decimal]$terminalGrowth,[decimal]$terminalReturn,
    [bool]$unlevered,[int]$terminalYears,[bool]$includeExcess) {
    [decimal]$present = 0
    [decimal]$divisor = 1
    for ($index = 0; $index -lt 10; $index++) {
        $line = $value.Rows[$index]
        [decimal]$cash = $line.Owner
        if ($unlevered) {
            $cash = $line.EBIT - (Get-CashTax $line.EBIT 0 $line.Amort $taxRate[$index] $legacyCredits[$index]) - $line.NetInvestment
        }
        $divisor *= 1 + $rate
        $present += $cash / $divisor
    }
    $last = $value.Rows[9]
    [decimal]$ebit11 = $last.EBIT * (1 + $terminalGrowth)
    [decimal]$amort11 = $last.Amort * (1 + $terminalGrowth)
    [decimal]$nopat11 = $ebit11 - (Get-CashTax $ebit11 0 $amort11 $taxRate[9] 0)
    [decimal]$investment11 = ($terminalGrowth / $terminalReturn) * $nopat11
    [decimal]$cash11 = $nopat11 - $investment11
    if (!$unlevered) {
        $periodTenEnd = $asOf.AddYears(10)
        [decimal]$interest11 = Get-Interest $last.Debt $periodTenEnd $periodTenEnd.AddYears(1) $terms.DebtRate $true
        [decimal]$income11 = $ebit11 - $interest11 - (Get-CashTax $ebit11 $interest11 $amort11 $taxRate[9] 0)
        $cash11 = $income11 - $investment11 + $correctedOpening.Leverage * $investment11
    }
    if ($terminalYears -eq 0) {
        $present += $cash11 / ($rate - $terminalGrowth) / $divisor
    } else {
        [decimal]$cash = $cash11
        for ($index = 1; $index -le $terminalYears; $index++) {
            $divisor *= 1 + $rate
            $present += $cash / $divisor
            $cash *= 1 + $terminalGrowth
        }
    }
    if ($includeExcess) { $present += $correctedOpening.Excess }
    if ($unlevered) { $present -= $correctedOpening.Debt }
    return [math]::Max([decimal]0, ($present / $valuationShares))
}

$corrected = @{}
$baseShares = @{}
$morningFirm = @{}
$morningReturn = @{}
$guruDiscount = @{}
$guruHorizon = @{}
$guruTerminal = @{}
$guruAssets = @{}
foreach ($caseId in $scenarios.Keys) {
    $caseTerms = $scenarios[$caseId]
    $caseValue = Invoke-IndependentValue $caseTerms $correctedOpening $discountRate $true $false $false ($caseId -in @('B','C','D'))
    $corrected[$caseId] = $caseValue
    $baseShares[$caseId] = $caseValue.Share
    [decimal]$reconstructed = Get-DiagnosticValue $caseTerms $caseValue $discountRate $caseTerms.Growth $caseValue.Return $false 0 $true
    if ([math]::Abs($reconstructed - $caseValue.Share) -gt [decimal]0.00000001) {
        throw "Bridge failed to reproduce Refute for $caseId."
    }
    $morningFirm[$caseId] = Get-DiagnosticValue $caseTerms $caseValue $discountRate $caseTerms.Growth $caseValue.Return $true 0 $true
    $morningReturn[$caseId] = Get-DiagnosticValue $caseTerms $caseValue $discountRate $caseTerms.Growth $discountRate $true 0 $true
    $guruDiscount[$caseId] = Get-DiagnosticValue $caseTerms $caseValue $guruRate $caseTerms.Growth $caseValue.Return $false 0 $true
    $guruHorizon[$caseId] = Get-DiagnosticValue $caseTerms $caseValue $guruRate $caseTerms.Growth $caseValue.Return $false $guruTerm $true
    $guruTerminal[$caseId] = Get-DiagnosticValue $caseTerms $caseValue $guruRate $guruGrowth $caseValue.Return $false $guruTerm $true
    $guruAssets[$caseId] = Get-DiagnosticValue $caseTerms $caseValue $guruRate $guruGrowth $caseValue.Return $false $guruTerm $false
}
[decimal]$baseWeighted = Get-WeightedShare $baseShares
if ([math]::Abs($baseWeighted - [decimal]421.57922698) -gt [decimal]0.00000001) { throw 'Corrected baseline changed.' }
'Base weighted value {0:F8}; probabilities {1}; funded debt {2:F3}; excess {3:F6}; shares {4:F9}' -f $baseWeighted,$probabilitySum,$correctedOpening.Debt,$correctedOpening.Excess,$valuationShares
foreach ($caseId in $scenarios.Keys) {
    $fiscal27 = @(Get-FiscalSales $scenarios[$caseId] 2027)
    $fiscal28 = @(Get-FiscalSales $scenarios[$caseId] 2028)
    $fiscal30 = @(Get-FiscalSales $scenarios[$caseId] 2030)
    'Fiscal drivers {0} | FY27 center gross {1:F3} | FY28 center gross {2:F3} | FY30 center gross {3:F3} | FY27 client {4:F3}' -f $caseId,($fiscal27[0]+$fiscal27[1]),($fiscal28[0]+$fiscal28[1]),($fiscal30[0]+$fiscal30[1]),$fiscal27[2]
}

foreach ($method in @(
    @{ Name='Morningstar'; Steps=[ordered]@{ Firm=$morningFirm; SteadyStateReturn=$morningReturn } },
    @{ Name='GuruFocus'; Steps=[ordered]@{ Discount=$guruDiscount; Horizon=$guruHorizon; TerminalGrowth=$guruTerminal; OpeningAssets=$guruAssets } }
)) {
    [decimal]$previous = $baseWeighted
    foreach ($step in $method.Steps.Keys) {
        [decimal]$level = Get-WeightedShare $method.Steps[$step]
        '{0} | {1} | change {2:+0.000000;-0.000000;0.000000} | level {3:F6}' -f $method.Name,$step,($level-$previous),$level
        $previous = $level
    }
}

# Infer FY28 Q4 from the vendor's FY28 total and the first three quarters.
# Annual and quarterly contributor sets can differ.
$quarters['28Q4'] = @{}
foreach ($metric in @('Revenue','NI')) {
    $quarters['28Q4'][$metric] = $annual['28'][$metric] - (
        $quarters['28Q1'][$metric] + $quarters['28Q2'][$metric] + $quarters['28Q3'][$metric])
}
$fiscal27End = Get-FiscalClose 2027
$fiscal28End = Get-FiscalClose 2028
$q327End = [datetime]'2027-09-25'
$q328End = [datetime]'2028-09-23'
$p1End = $asOf.AddYears(1)
$p2End = $asOf.AddYears(2)
[decimal]$days26 = ($december-$asOf).Days
[decimal]$length26 = ($december-$september).Days
[decimal]$days27P1 = ($p1End-$q327End).Days
[decimal]$length27Q4 = ($fiscal27End-$q327End).Days
[decimal]$days28P2 = ($p2End-$q328End).Days
[decimal]$length28Q4 = ($fiscal28End-$q328End).Days
'Fiscal ends: {0:yyyy-MM-dd}, {1:yyyy-MM-dd}; partial windows {2}/{3}, {4}/{5}, {6}/{5}, {7}/{8}.' -f $fiscal27End,$fiscal28End,$days26,$length26,$days27P1,$length27Q4,($length27Q4-$days27P1),$days28P2,$length28Q4
'FY28 Q4 residual | Revenue {0:F3} | NI {1:F3}' -f $quarters['28Q4'].Revenue,$quarters['28Q4'].NI
$weights = @(
    [ordered]@{ '26Q4'=($days26/$length26); '27Q1'=1; '27Q2'=1; '27Q3'=1; '27Q4'=($days27P1/$length27Q4) },
    [ordered]@{ '27Q4'=(1-$days27P1/$length27Q4); '28Q1'=1; '28Q2'=1; '28Q3'=1; '28Q4'=($days28P2/$length28Q4) }
)
$annualWeights = @(
    [ordered]@{ '26Q4'=($days26/$length26); '27'=(($p1End-$december).Days/[decimal]($fiscal27End-$december).Days) },
    [ordered]@{ '27'=(($fiscal27End-$p1End).Days/[decimal]($fiscal27End-$december).Days); '28'=(($p2End-$fiscal27End).Days/[decimal]($fiscal28End-$fiscal27End).Days) }
)
$annual['26Q4'] = $quarters['26Q4']
for ($index = 0; $index -lt 2; $index++) {
    $quarterWeight = $weights[$index]
    [decimal]$revenue = 0
    [decimal]$income = 0
    foreach ($quarter in $quarterWeight.Keys) {
        $revenue += $quarters[$quarter].Revenue * $quarterWeight[$quarter]
        $income += $quarters[$quarter].NI * $quarterWeight[$quarter]
    }
    [decimal]$annualRevenue = 0
    [decimal]$annualIncome = 0
    foreach ($fiscalYear in $annualWeights[$index].Keys) {
        $annualRevenue += $annual[$fiscalYear].Revenue * $annualWeights[$index][$fiscalYear]
        $annualIncome += $annual[$fiscalYear].NI * $annualWeights[$index][$fiscalYear]
    }
    [decimal]$weightedRevenue = 0
    [decimal]$weightedIncome = 0
    foreach ($caseId in $scenarios.Keys) {
        $line = $corrected[$caseId].Rows[$index]
        $weightedRevenue += $scenarios[$caseId].Probability * $line.Revenue
        $weightedIncome += $scenarios[$caseId].Probability * $line.NI
    }
    $mostLikely = $corrected['B'].Rows[$index]
    [decimal]$gap = $income - $mostLikely.NI
    [decimal]$scale = ($revenue - $mostLikely.Revenue) * ($mostLikely.NI/$mostLikely.Revenue)
    [decimal]$jointResidual = $gap - $scale
    'Consensus P{0} | Revenue {1:F6} | NI {2:F6} | EPS {3:F6}' -f ($index+1),$revenue,$income,($income/$valuationShares)
    'Share-basis only P{0} | basic-share EPS {1:F6} | change to run EPS {2:F6} | change to NI 0' -f ($index+1),($income/$vendorBasicShares),($income/$valuationShares-$income/$vendorBasicShares)
    'Annual-weight check P{0} | Revenue {1:F6} | NI {2:F6} | EPS {3:F6}' -f ($index+1),$annualRevenue,$annualIncome,($annualIncome/$valuationShares)
    'Weighted P{0} | Revenue {1:F6} | NI {2:F6} | EPS {3:F6}' -f ($index+1),$weightedRevenue,$weightedIncome,($weightedIncome/$valuationShares)
    'B P{0} | Revenue {1:F6} | NI {2:F6} | EPS {3:F6} | Net margin {4:P6}' -f ($index+1),$mostLikely.Revenue,$mostLikely.NI,($mostLikely.NI/$valuationShares),($mostLikely.NI/$mostLikely.Revenue)
    'Gap P{0} | NI {1:F6} | Scale {2:F6} | Joint basis and margin {3:F6}' -f ($index+1),$gap,$scale,$jointResidual
}

function Get-GuruFormula([decimal]$startingFCF) {
    [decimal]$cash = $startingFCF
    [decimal]$divisor = 1
    [decimal]$value = 0
    for ($year = 1; $year -le 10 + $guruTerm; $year++) {
        if ($year -le 10) { $cash *= 1 + $guruFirstGrowth } else { $cash *= 1 + $guruGrowth }
        $divisor *= 1 + $guruRate
        $value += $cash/$divisor
    }
    return $value
}
[decimal]$publishedFormula = Get-GuruFormula $guruInputFCF
if ([math]::Abs($publishedFormula - [decimal]133.44) -gt [decimal]0.01) { throw 'Outside formula did not replay.' }
'GuruFocus formula replay | Published FCF/share {0:F6} | output {1:F6} | sourced continuing CFO less capex per run share {2:F6} | formula with run input {3:F6}' -f $guruInputFCF,$publishedFormula,($continuingFCF/$valuationShares),(Get-GuruFormula ($continuingFCF/$valuationShares))
