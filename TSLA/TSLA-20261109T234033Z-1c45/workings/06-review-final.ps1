$ErrorActionPreference = 'Stop'

# Stage 06 final review. USD millions except per-share values.
# This script independently rebuilds each operating path from the Stage 04
# driver arrays, verifies the sequential findings, and validates final JSON.
$decimalCheck = [decimal]1 / [decimal]4
if ($decimalCheck -ne [decimal]0.25) { throw 'Decimal arithmetic check failed.' }

$priorOutput = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-String

function RF([decimal]$value, [int]$places = 6) {
    return $value.ToString("F$places", [Globalization.CultureInfo]::InvariantCulture)
}
function RAbs([decimal]$value) { if ($value -lt 0) { return -$value }; return $value }
function RMax([decimal]$a, [decimal]$b) { if ($a -gt $b) { return $a }; return $b }

function Rebuild-Path {
    param(
        [hashtable]$Spec,
        [decimal]$OtherFactor,
        [bool]$IncludeCashInterest,
        [bool]$ForceTerminalReturn,
        [bool]$HoldP6Ratios
    )

    $reviewRows = @()
    $priorRevenue = $baseRevenue
    $reviewDebt = $openingDebt
    $reviewIC = $openingIC
    $reviewNWC = $openingNWC
    $discountFactor = [decimal]1
    $explicitPV = [decimal]0
    $cumulativeOwnerCash = [decimal]0
    $p6OperatingMargin = [decimal]0
    $p6DARatio = [decimal]0
    $p6CapexRatio = [decimal]0
    $maxBalanceError = [decimal]0

    for ($index = 0; $index -lt 10; $index++) {
        $autoRevenue = $Spec.Deliveries[$index] * $Spec.AutoK[$index] * [decimal]1000
        $servicesRevenue = $Spec.ServicesB[$index] * [decimal]1000
        $energyRevenue = $Spec.EnergyGWh[$index] * $Spec.EnergyPriceM[$index]
        $aiRevenue = $Spec.AIRevenueB[$index] * [decimal]1000
        $totalRevenue = $autoRevenue + $servicesRevenue + $energyRevenue + $aiRevenue

        $grossProfit = ($autoRevenue * $Spec.AutoGM[$index]) +
            ($servicesRevenue * $Spec.ServicesGM[$index]) +
            ($energyRevenue * $Spec.EnergyGM[$index]) +
            ($aiRevenue * $Spec.AIGM[$index])
        $rawOperatingIncome = $grossProfit - ($totalRevenue * $Spec.OpexRatio[$index])
        $rawDA = $Spec.DAB[$index] * [decimal]1000
        $rawCapex = $Spec.CapexB[$index] * [decimal]1000

        if ($index -eq 5) {
            $p6OperatingMargin = $rawOperatingIncome / $totalRevenue
            $p6DARatio = $rawDA / $totalRevenue
            $p6CapexRatio = $rawCapex / $totalRevenue
        }
        if ($HoldP6Ratios -and $index -ge 6) {
            $operatingIncome = $totalRevenue * $p6OperatingMargin
            $da = $totalRevenue * $p6DARatio
            $capex = $totalRevenue * $p6CapexRatio
        } else {
            $operatingIncome = $rawOperatingIncome
            $da = $rawDA
            $capex = $rawCapex
        }

        $debtInterest = $reviewDebt * $Spec.DebtRate[$index]
        $cashInterest = if ($IncludeCashInterest) { $operatingCashInterest } else { [decimal]0 }
        $pretaxIncome = $operatingIncome - $debtInterest + $cashInterest
        $tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $taxRate } else { [decimal]0 }
        $nci = $totalRevenue * $nciRatio
        $commonNI = $pretaxIncome - $tax - $nci
        $workingCapital = ($totalRevenue - $priorRevenue) * $wcFactor
        $otherReinvestment = ($totalRevenue - $priorRevenue) * $OtherFactor
        $netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        $netBorrowing = $debtShare * $netInvestment
        $ownerCash = $commonNI + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing

        $cumulativeOwnerCash += $ownerCash
        $reviewIC += $netInvestment
        $reviewDebt += $netBorrowing
        $reviewNWC += $workingCapital
        $longAssets = $reviewIC - $reviewNWC
        $ownerCapital = $reviewIC - $reviewDebt
        $balanceError = (RAbs ($reviewIC - ($reviewDebt + $ownerCapital))) +
            (RAbs ($reviewIC - ($reviewNWC + $longAssets)))
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }

        $discountFactor *= ([decimal]1 + $hurdle)
        $periodPV = $ownerCash / $discountFactor
        $explicitPV += $periodPV

        $energyGP = $energyRevenue * $Spec.EnergyGM[$index]
        $aiGP = $aiRevenue * $Spec.AIGM[$index]
        $energyShare = if ($grossProfit -ne 0) { $energyGP / $grossProfit } else { [decimal]0 }
        $aiRevenueShare = if ($totalRevenue -ne 0) { $aiRevenue / $totalRevenue } else { [decimal]0 }
        $aiGPShare = if ($grossProfit -ne 0) { $aiGP / $grossProfit } else { [decimal]0 }

        $reviewRows += [pscustomobject]@{
            Period = $index + 1; Date = $dates[$index]; Revenue = $totalRevenue
            OperatingIncome = $operatingIncome; CommonNI = $commonNI; DA = $da; Capex = $capex
            WC = $workingCapital; Other = $otherReinvestment; NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing; OwnerCash = $ownerCash; CumOwnerCash = $cumulativeOwnerCash
            InvestedCapital = $reviewIC; Debt = $reviewDebt; NOPAT = $operatingIncome * ([decimal]1 - $taxRate)
            EnergyGPShare = $energyShare; AIRevenueShare = $aiRevenueShare; AIGPShare = $aiGPShare
            AISharePass = [int](($aiRevenueShare -ge [decimal]0.20) -or ($aiGPShare -ge [decimal]0.30))
            PositiveOwnerPass = [int]($ownerCash -gt 0); NegativeOwnerPass = [int]($ownerCash -lt 0)
            CombinationPass = [int](($Spec.CombinationPeriod -gt 0) -and (($index + 1) -ge $Spec.CombinationPeriod))
            CorporateBorrowPass = [int]($netBorrowing -gt 0); PV = $periodPV
        }
        $priorRevenue = $totalRevenue
    }

    $last = $reviewRows[9]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $Spec.G)
    $terminalOperatingIncome = $terminalRevenue * ($last.OperatingIncome / $last.Revenue)
    $terminalNOPAT = $terminalOperatingIncome * ([decimal]1 - $taxRate)
    $terminalPretaxBeforeCash = $terminalOperatingIncome - ($last.Debt * $Spec.DebtRate[9])
    $terminalTaxBeforeCash = if ($terminalPretaxBeforeCash -gt 0) { $terminalPretaxBeforeCash * $taxRate } else { [decimal]0 }
    $terminalNIBeforeCash = $terminalPretaxBeforeCash - $terminalTaxBeforeCash - ($terminalRevenue * $nciRatio)
    $terminalPretax = $terminalPretaxBeforeCash + $(if ($IncludeCashInterest) { $operatingCashInterest } else { [decimal]0 })
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { [decimal]0 }
    $terminalNI = $terminalPretax - $terminalTax - ($terminalRevenue * $nciRatio)
    $terminalDA = $last.DA * ([decimal]1 + $Spec.G)
    $terminalCapex = $last.Capex * ([decimal]1 + $Spec.G)
    $terminalWC = ($terminalRevenue - $last.Revenue) * $wcFactor
    $terminalOther = ($terminalRevenue - $last.Revenue) * $OtherFactor
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    if ($ForceTerminalReturn) {
        $terminalNetInvestment = $terminalNOPAT * ($Spec.G / $hurdle)
        $terminalCapex = $terminalNetInvestment + $terminalDA - $terminalWC - $terminalOther
    }
    $terminalBorrowing = $debtShare * $terminalNetInvestment
    $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalBorrowing
    $terminalOwnerBeforeCash = $terminalNIBeforeCash + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalBorrowing
    $levelCashIncome = $terminalOwnerCash - $terminalOwnerBeforeCash
    $terminalValue = ($terminalOwnerBeforeCash / ($hurdle - $Spec.G)) + ($levelCashIncome / $hurdle)
    $terminalPV = $terminalValue / $discountFactor
    $unfloored = ($explicitPV + $terminalPV + $excessAssets) / $shares
    $perShare = RMax ([decimal]0) $unfloored
    $reinvestmentRate = if ($terminalNOPAT -ne 0) { $terminalNetInvestment / $terminalNOPAT } else { [decimal]0 }
    $impliedReturn = if ($reinvestmentRate -ne 0) { $Spec.G / $reinvestmentRate } else { [decimal]0 }
    $marginalReturn = if ($terminalNetInvestment -ne 0) { ($terminalNOPAT - $last.NOPAT) / $terminalNetInvestment } else { [decimal]0 }

    return [pscustomobject]@{
        Id = $Spec.Id; Rows = $reviewRows; PVExplicit = $explicitPV; PVTerminal = $terminalPV
        PerShare = $perShare; Unfloored = $unfloored; TerminalValue = $terminalValue
        TermRevenue = $terminalRevenue; TermNOPAT = $terminalNOPAT; TermCapex = $terminalCapex
        TermNetInvestment = $terminalNetInvestment; TermOwnerCash = $terminalOwnerCash
        ImpliedReturn = $impliedReturn; MarginalReturn = $marginalReturn
        MaxBalanceError = $maxBalanceError
    }
}

# Baseline lines touched by R1/R2 are re-entered from the filed statement inputs.
$reviewTTMRevenue = [decimal]94827 + [decimal]78669 - [decimal]69926
$reviewTTMNI = [decimal]3794 + [decimal]2378 - [decimal]2954
$reviewTTMDA = [decimal]6148 + [decimal]5061 - [decimal]4505
$reviewTTMCapex = [decimal]8527 + [decimal]13014 - [decimal]6134
$reviewTTMWC = [decimal]-642 + [decimal]-4368 - [decimal]-856
$reviewNetBorrowing = ([decimal]5586 + [decimal]5834 - [decimal]4232) -
    ([decimal]5546 + [decimal]4954 - [decimal]4798) + [decimal]16
$reviewOwnerCash = $reviewTTMNI + $reviewTTMDA - ($reviewTTMCapex + [decimal]98) - $reviewTTMWC + $reviewNetBorrowing

$ids = @('X','A','E','O','C')
$rebuiltOriginal = @{}
$rebuiltR1 = @{}
$rebuiltR2 = @{}
$rebuiltFinal = @{}
$rebuiltP6Hold = @{}
$maxScheduleDifference = [decimal]0
foreach ($id in $ids) {
    $spec = PathInputs $id
    $rebuiltOriginal[$id] = Rebuild-Path $spec $originalOtherFactor $false $false $false
    $rebuiltR1[$id] = Rebuild-Path $spec ([decimal]0) $false $false $false
    $rebuiltR2[$id] = Rebuild-Path $spec ([decimal]0) $true $false $false
    $rebuiltFinal[$id] = Rebuild-Path $spec ([decimal]0) $true ($id -in @('A','E')) $false
    $rebuiltP6Hold[$id] = Rebuild-Path $spec $originalOtherFactor $false $false $true

    for ($rowIndex = 0; $rowIndex -lt 10; $rowIndex++) {
        foreach ($field in @('Revenue','OperatingIncome','CommonNI','DA','Capex','WC','Other','NetInvestment','NetBorrowing','OwnerCash','InvestedCapital','Debt')) {
            $difference = RAbs ([decimal]($rebuiltFinal[$id].Rows[$rowIndex].$field - $corrected[$id].Rows[$rowIndex].$field))
            if ($difference -gt $maxScheduleDifference) { $maxScheduleDifference = $difference }
        }
    }
}

$probabilityTable = [ordered]@{ D=[decimal]0.02; X=[decimal]0.06; A=[decimal]0.22; E=[decimal]0.18; O=[decimal]0.16; C=[decimal]0.36 }
$finalValues = [ordered]@{ D=[decimal]0; X=$rebuiltFinal.X.PerShare; A=$rebuiltFinal.A.PerShare; E=$rebuiltFinal.E.PerShare; O=$rebuiltFinal.O.PerShare; C=$rebuiltFinal.C.PerShare }
$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
foreach ($id in $probabilityTable.Keys) {
    $probabilityTotal += $probabilityTable[$id]
    $weightedValue += $probabilityTable[$id] * $finalValues[$id]
}
if ((RAbs ($probabilityTotal - [decimal]1)) -gt [decimal]0.000000001) { throw 'Probability total failed.' }

# Verify every outcome changed in Refute appears in that stage's change log.
$refuteReport = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Raw
foreach ($requiredEntry in @('| R1 | X |','| R1 | A |','| R1 | E |','| R1 | C |','| R2 | X |','| R2 | A |','| R2 | E |','| R2 | C |','| R3 | A |','| R3 | E |')) {
    if (-not $refuteReport.Contains($requiredEntry)) { throw "Missing change-log entry: $requiredEntry" }
}

# Validate final JSON as the exact rounded outcome table.
$jsonText = @'
[
  {"id":"D","name":"Financial Distress","description":"Tesla enters default, a distressed exchange, restructuring, receivership or liquidation, so common equity is valued by recoveries rather than a going-concern terminal value.","probability":0.02,"fair_value":0.00},
  {"id":"X","name":"SpaceX Combination","description":"Tesla combines with SpaceX or xAI in a transaction that changes the asset perimeter, minority claims, dilution and funding.","probability":0.06,"fair_value":27.49},
  {"id":"A","name":"Physical AI","description":"Paid autonomous transportation, FSD software or Optimus becomes economically material after a heavy buildout and produces positive late-period owner cash.","probability":0.22,"fair_value":107.49},
  {"id":"E","name":"Energy Leader","description":"Energy storage becomes Tesla's largest gross-profit source while autonomy remains sub-material and the company generates positive owner cash.","probability":0.18,"fair_value":25.95},
  {"id":"O","name":"Strategic Overreach","description":"SI and product investment fails to monetize, automotive weakens and cumulative owner cash stays negative without a qualifying restructuring.","probability":0.16,"fair_value":0.00},
  {"id":"C","name":"Core Electrification","description":"Tesla remains principally a vehicle, charging, service and storage company while physical AI remains economically sub-material.","probability":0.36,"fair_value":27.49}
]
'@
$parsedJson = $jsonText | ConvertFrom-Json
if ($parsedJson.Count -ne 6) { throw 'JSON outcome count failed.' }
$uniqueIds = @($parsedJson.id | Sort-Object -Unique)
if ($uniqueIds.Count -ne 6) { throw 'JSON IDs are not unique.' }
$jsonProbability = [decimal]0
foreach ($item in $parsedJson) {
    if ($item.probability -isnot [double] -and $item.probability -isnot [decimal] -and $item.probability -isnot [int]) { throw "Non-numeric JSON probability for $($item.id)" }
    if ($item.fair_value -isnot [double] -and $item.fair_value -isnot [decimal] -and $item.fair_value -isnot [int]) { throw "Non-numeric JSON value for $($item.id)" }
    $jsonProbability += [decimal]$item.probability
    $expectedProbability = $probabilityTable[$item.id]
    $expectedValue = [decimal]::Round($finalValues[$item.id], 2, [MidpointRounding]::AwayFromZero)
    if ([decimal]$item.probability -ne $expectedProbability) { throw "JSON probability mismatch for $($item.id)" }
    if ([decimal]$item.fair_value -ne $expectedValue) { throw "JSON value mismatch for $($item.id)" }
}
if ((RAbs ($jsonProbability - [decimal]1)) -gt [decimal]0.000000001) { throw 'JSON probability total failed.' }

"DECIMAL CHECK: 1 / 4 = $(RF $decimalCheck 2)"
"BASELINE: Revenue=$(RF $reviewTTMRevenue 0); CommonNI=$(RF $reviewTTMNI 0); DA=$(RF $reviewTTMDA 0); Capex=$(RF $reviewTTMCapex 0); WC=$(RF $reviewTTMWC 0); NetBorrowing=$(RF $reviewNetBorrowing 0); OwnerCash=$(RF $reviewOwnerCash 0)"
"PROBABILITY TOTAL: $(RF $probabilityTotal 10)"
"MAX FINAL-SCHEDULE DIFFERENCE FROM STAGE 04: $(RF $maxScheduleDifference 10)"
""
"FINAL VALUE RECOMPUTATION"
"ID | Earlier corrected | Review rebuild | Difference | Explicit PV | Terminal PV | Unfloored"
foreach ($id in $ids) {
    $earlier = $corrected[$id]
    $review = $rebuiltFinal[$id]
    "$id | $(RF $earlier.PerShare 6) | $(RF $review.PerShare 6) | $(RF ($review.PerShare-$earlier.PerShare) 10) | $(RF $review.PVExplicit 2) | $(RF $review.PVTerminal 2) | $(RF $review.Unfloored 6)"
}
"D | 0.000000 | 0.000000 | 0.0000000000 | $(RF $distress.PVExplicit 2) | 0.00 | $(RF $distress.Unfloored 6)"
"Weighted | $(RF $weightedCorrected 6) | $(RF $weightedValue 6) | $(RF ($weightedValue-$weightedCorrected) 10)"
""
"SEQUENTIAL FINDING CHECK"
"ID | R1 effect | R2 effect | R3 effect | P6-hold review | P6-hold prior | Marginal return final"
foreach ($id in $ids) {
    "$id | $(RF ($rebuiltR1[$id].PerShare-$rebuiltOriginal[$id].PerShare) 6) | $(RF ($rebuiltR2[$id].PerShare-$rebuiltR1[$id].PerShare) 6) | $(RF ($rebuiltFinal[$id].PerShare-$rebuiltR2[$id].PerShare) 6) | $(RF $rebuiltP6Hold[$id].PerShare 6) | $(RF $fullPreFade[$id].PerShare 6) | $(RF $rebuiltFinal[$id].MarginalReturn 6)"
}
""
"TERMINAL CHECK"
"ID | Terminal value | Terminal net investment | Terminal capex | Implied return | Balance error"
foreach ($id in $ids) {
    $review = $rebuiltFinal[$id]
    "$id | $(RF $review.TerminalValue 2) | $(RF $review.TermNetInvestment 2) | $(RF $review.TermCapex 2) | $(RF $review.ImpliedReturn 6) | $(RF $review.MaxBalanceError 10)"
}
""
"WEIGHTED FAIR VALUE: $(RF $weightedValue 6) -> $([decimal]::Round($weightedValue,2,[MidpointRounding]::AwayFromZero).ToString('F2',[Globalization.CultureInfo]::InvariantCulture))"
"JSON: parsed=$($parsedJson.Count); unique_ids=$($uniqueIds.Count); probability=$(RF $jsonProbability 10); matches_table=yes"
