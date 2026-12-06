# Micron Technology (MU) report tables
# Inputs are the reviewed schedules and final fixed-note tail correction.
# Units: USD millions except ratios and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

$null = . "$PSScriptRoot\06-review-final.ps1"

function Report-DF([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    foreach ($n in 1..$period) { $factor *= ([decimal]1 + $rate) }
    return $factor
}

$bridgeRows = @()
$terminalRows = @()
$keyRows = @()
$weighted = [decimal]0

foreach ($id in @('O1','O2','O3','O4','O5')) {
    $scenario = $scenarios[$id]
    $result = $stages.Interest.Set[$id]
    $reviewRow = $auditRows | Where-Object ID -eq $id
    $terminalPV = $reviewRow.StableTerminalPV + $reviewRow.FixedNoteTailPV
    $equity = $reviewRow.FinalValue * $shares

    $bridgeRows += [pscustomobject]@{
        ID = $id
        ExplicitPV = $reviewRow.ExplicitPV
        TerminalPV = $terminalPV
        ExcessAssets = $reviewExcessAssets
        ValuationDateStub = $valuationDateStub
        EquityValue = $equity
        PerShare = $reviewRow.FinalValue
    }
    $weighted += $scenario.Probability * $reviewRow.FinalValue

    foreach ($period in @(1,5,10)) {
        $row = $result.Rows[$period-1]
        $keyRows += [pscustomobject]@{
            ID = $id
            Period = "P$period"
            Revenue = $row.Revenue
            OwnerCashMargin = if ($row.Revenue -ne 0) { $row.OCF / $row.Revenue } else { [decimal]0 }
            OwnerCash = $row.OCF
            PresentValue = $row.OCF / (Report-DF $r $period)
        }
    }

    if (!$scenario.Contains('FailurePeriod')) {
        $y10 = $result.Rows[9]
        $terminalRevenue = $y10.Revenue * ([decimal]1 + $terminalG)
        $terminalGM = $y10.GrossProfit / $y10.Revenue
        $terminalOpIncome = $terminalRevenue * ($terminalGM - $scenario.Opex[9])
        $terminalNOPAT = if ($terminalOpIncome -gt 0) { $terminalOpIncome * ([decimal]1-$scenario.Tax[9]) } else { $terminalOpIncome }
        $terminalInterest = $y10.Debt * $scenario.Interest[9]
        $terminalPretax = $terminalOpIncome - $terminalInterest
        $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $scenario.Tax[9] } else { [decimal]0 }
        $terminalNI = $terminalPretax - $terminalTax
        $terminalDA = $terminalRevenue * $scenario.DA[9]
        $terminalCapex = $terminalRevenue * $scenario.Capex[9]
        $terminalAR = $terminalRevenue * $scenario.AR[9]
        $terminalInventory = $terminalRevenue * $scenario.Inventory[9]
        $terminalOCA = $terminalRevenue * $scenario.OtherCA[9]
        $terminalAP = $terminalRevenue * $scenario.AP[9]
        $terminalOCL = $terminalRevenue * $scenario.OtherCL[9]
        $terminalDeposits = $terminalRevenue * $scenario.Deposits[9]
        $terminalWC = ($terminalAR+$terminalInventory+$terminalOCA-$terminalAP-$terminalOCL)-($y10.AR+$y10.Inventory+$y10.OtherCA-$y10.AP-$y10.OtherCL)
        $terminalOther = -($terminalDeposits-$y10.Deposits)
        $terminalInvestment = $terminalCapex-$terminalDA+$terminalWC+$terminalOther
        $terminalBorrow = $L*$terminalInvestment
        $terminalOCF = $terminalNI+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalBorrow
        $reinvestmentRate = $terminalInvestment/$terminalNOPAT
        $ronic = $terminalG/$reinvestmentRate

        $terminalRows += [pscustomobject]@{
            ID = $id
            Growth = $terminalG
            Revenue = $terminalRevenue
            NOPAT = $terminalNOPAT
            Investment = $terminalInvestment
            ReinvestmentRate = $reinvestmentRate
            RONIC = $ronic
            OwnerCash = $terminalOCF
            TerminalPV = $terminalPV
        }
        $keyRows += [pscustomobject]@{
            ID = $id
            Period = 'Terminal'
            Revenue = $terminalRevenue
            OwnerCashMargin = $terminalOCF / $terminalRevenue
            OwnerCash = $terminalOCF
            PresentValue = $terminalPV
        }
    } else {
        $terminalRows += [pscustomobject]@{
            ID = $id
            Growth = $null
            Revenue = [decimal]0
            NetIncome = [decimal]0
            Investment = [decimal]0
            ReinvestmentRate = $null
            RONIC = $null
            OwnerCash = [decimal]0
            TerminalPV = [decimal]0
        }
        $keyRows += [pscustomobject]@{
            ID = $id
            Period = 'Terminal'
            Revenue = [decimal]0
            OwnerCashMargin = $null
            OwnerCash = [decimal]0
            PresentValue = [decimal]0
        }
    }
}

if ([math]::Abs([double]($weighted-$weightedExact)) -gt 0.000001) { throw 'Weighted value mismatch' }

Write-Output 'Valuation bridge'
$bridgeRows | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
Write-Output 'Terminal economics'
$terminalRows | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
Write-Output 'Key-year schedules'
$keyRows | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
Write-Output "Weighted=$weighted"
