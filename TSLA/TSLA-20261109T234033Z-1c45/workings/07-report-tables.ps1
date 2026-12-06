$ErrorActionPreference = 'Stop'

# Report-table calculations from the final corrected schedules. USD millions
# except per-share figures. This file adds no forecast assumptions.
$reviewOutput = . (Join-Path $PSScriptRoot '06-review-final.ps1') | Out-String

function F([decimal]$Value, [int]$Places = 6) {
    $Value.ToString("F$Places", [Globalization.CultureInfo]::InvariantCulture)
}
function DMax([decimal]$A, [decimal]$B) { if ($A -gt $B) { $A } else { $B } }

function Value-AtRate {
    param([object]$Outcome, [decimal]$Rate)
    $factor = [decimal]1
    $explicit = [decimal]0
    foreach ($row in $Outcome.Rows) {
        $factor *= ([decimal]1 + $Rate)
        $explicit += $row.OwnerCash / $factor
    }
    $terminalBeforeCash = $Outcome.TermOwnerCash - $operatingCashInterest * ([decimal]1 - $taxRate)
    $cashIncome = $Outcome.TermOwnerCash - $terminalBeforeCash
    $terminalValue = $terminalBeforeCash / ($Rate - $Outcome.G) + $cashIncome / $Rate
    DMax ([decimal]0) (($explicit + $terminalValue / $factor + $excessAssets) / $shares)
}

function Value-NoBorrowing {
    param([object]$Outcome, [hashtable]$Spec)
    $factor = [decimal]1
    $explicit = [decimal]0
    foreach ($row in $Outcome.Rows) {
        $period = [int]$row.Period
        $pretax = $row.OperatingIncome - $openingDebt * $Spec.DebtRate[$period - 1] + $operatingCashInterest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        $ni = $pretax - $tax - $row.Revenue * $nciRatio
        $owner = $ni + $row.DA - $row.Capex - $row.WC - $row.Other
        $factor *= ([decimal]1 + $hurdle)
        $explicit += $owner / $factor
    }

    $last = $Outcome.Rows[9]
    $termOperatingIncome = $Outcome.TermRevenue * ($last.OperatingIncome / $last.Revenue)
    $termPretaxBeforeCash = $termOperatingIncome - $openingDebt * $Spec.DebtRate[9]
    $termTaxBeforeCash = if ($termPretaxBeforeCash -gt 0) { $termPretaxBeforeCash * $taxRate } else { [decimal]0 }
    $termNIBeforeCash = $termPretaxBeforeCash - $termTaxBeforeCash - $Outcome.TermRevenue * $nciRatio
    $termPretax = $termPretaxBeforeCash + $operatingCashInterest
    $termTax = if ($termPretax -gt 0) { $termPretax * $taxRate } else { [decimal]0 }
    $termNI = $termPretax - $termTax - $Outcome.TermRevenue * $nciRatio
    $termDA = $last.DA * ([decimal]1 + $Spec.G)
    $termWC = ($Outcome.TermRevenue - $last.Revenue) * $wcFactor
    $termOther = [decimal]0
    $termCapex = $Outcome.TermCapex
    $ownerBeforeCash = $termNIBeforeCash + $termDA - $termCapex - $termWC - $termOther
    $owner = $termNI + $termDA - $termCapex - $termWC - $termOther
    $levelCashIncome = $owner - $ownerBeforeCash
    $terminalValue = $ownerBeforeCash / ($hurdle - $Spec.G) + $levelCashIncome / $hurdle
    DMax ([decimal]0) (($explicit + $terminalValue / $factor + $excessAssets) / $shares)
}

$reportIds = @('X','A','E','O','C')
"ARITHMETIC CHECK: 1 / 4 = $(F ([decimal]1 / [decimal]4) 2)"
"SENSITIVITIES"
"ID | r-100bp | r+100bp | no new borrowing"
foreach ($id in $reportIds) {
    $outcome = $corrected[$id]
    $spec = PathInputs $id
    $low = Value-AtRate $outcome ([decimal]($hurdle - [decimal]0.01))
    $high = Value-AtRate $outcome ([decimal]($hurdle + [decimal]0.01))
    $noBorrow = Value-NoBorrowing $outcome $spec
    "$id | $(F $low 6) | $(F $high 6) | $(F $noBorrow 6)"
}
"D | 0.000000 | 0.000000 | 0.000000"

"TERMINAL ECONOMICS"
"ID | g | reinvestment rate | implied return | terminal revenue | terminal owner cash | terminal owner margin"
foreach ($id in $reportIds) {
    $outcome = $corrected[$id]
    $rr = $outcome.TermNetInvestment / $outcome.TermNOPAT
    "$id | $(F $outcome.G 8) | $(F $rr 8) | $(F ($outcome.G / $rr) 8) | $(F $outcome.TermRevenue 4) | $(F $outcome.TermOwnerCash 4) | $(F ($outcome.TermOwnerCash / $outcome.TermRevenue) 8)"
}

"KEY YEARS"
"ID | Metric | P1 | P5 | P10 | Terminal"
foreach ($id in $reportIds) {
    $outcome = $corrected[$id]
    $p1 = $outcome.Rows[0]
    $p5 = $outcome.Rows[4]
    $p10 = $outcome.Rows[9]
    "$id | Revenue | $(F $p1.Revenue 4) | $(F $p5.Revenue 4) | $(F $p10.Revenue 4) | $(F $outcome.TermRevenue 4)"
    "$id | Owner margin | $(F ($p1.OwnerCash / $p1.Revenue) 8) | $(F ($p5.OwnerCash / $p5.Revenue) 8) | $(F ($p10.OwnerCash / $p10.Revenue) 8) | $(F ($outcome.TermOwnerCash / $outcome.TermRevenue) 8)"
    "$id | Owner cash | $(F $p1.OwnerCash 4) | $(F $p5.OwnerCash 4) | $(F $p10.OwnerCash 4) | $(F $outcome.TermOwnerCash 4)"
    $p1Factor = [decimal]1 + $hurdle
    $p5Factor = [decimal]1
    $p10Factor = [decimal]1
    1..5 | ForEach-Object { $p5Factor *= ([decimal]1 + $hurdle) }
    1..10 | ForEach-Object { $p10Factor *= ([decimal]1 + $hurdle) }
    "$id | PV cash / terminal value | $(F ($p1.OwnerCash / $p1Factor) 4) | $(F ($p5.OwnerCash / $p5Factor) 4) | $(F ($p10.OwnerCash / $p10Factor) 4) | $(F $outcome.PVTerminal 4)"
}

$dP1Owner = [decimal]-9498
$dP1Revenue = [decimal]80000
$dP1PV = $dP1Owner / ([decimal]1 + $hurdle)
"D | Revenue | 80000.0000 | 0.0000 | 0.0000 | 0.0000"
"D | Owner margin | $(F ($dP1Owner / $dP1Revenue) 8) | 0.00000000 | 0.00000000 | 0.00000000"
"D | Owner cash | -9498.0000 | 0.0000 | 0.0000 | 0.0000"
"D | PV cash / terminal recovery | $(F $dP1PV 4) | 0.0000 | 0.0000 | 0.0000"

"BRIDGE EQUITY VALUES"
foreach ($id in $reportIds) {
    $outcome = $corrected[$id]
    $equity = $outcome.PVExplicit + $outcome.PVTerminal + $excessAssets
    "$id | $(F $equity 4)"
}

$quote = [decimal]377.96
$weighted = [decimal]39.865775
$top = [decimal]107.49
"QUOTE / WEIGHTED = $(F ($quote / $weighted) 6)"
"QUOTE - TOP = $(F ($quote - $top) 2)"
"QUOTE / TOP = $(F ($quote / $top) 6)"
