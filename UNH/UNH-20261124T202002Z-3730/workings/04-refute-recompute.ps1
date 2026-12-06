# Independent recomputation and correction of the UNH model-stage DCF.
# Valuation date: 2026-11-24. USD millions except per-share amounts.
# Uses [decimal] throughout and repeated multiplication for discount factors.

$ErrorActionPreference = 'Stop'

function Decimals([string]$Text) {
    $culture = [System.Globalization.CultureInfo]::InvariantCulture
    return [decimal[]]($Text.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), $culture) })
}

function Check-Close([string]$Label,[decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance = [decimal]0.000001) {
    [decimal]$difference = $Actual - $Expected
    if (($difference -gt $Tolerance) -or ($difference -lt -$Tolerance)) {
        throw "$Label failed: actual $Actual expected $Expected"
    }
}

# Market and terminal inputs re-entered from the cited sources.
[decimal]$Treasury = 0.0491
[decimal]$Erp = 0.0441
[decimal]$R = $Treasury + $Erp
[decimal]$G = ((1 + [decimal]0.0200) * (1 + [decimal]0.0200)) - 1
[decimal]$Shares = 902
[decimal]$ExcessAssets = 0

# Latest balance sheet.
[decimal]$OpeningDebt = 74331
[decimal]$OpeningEquity = 104129
[decimal]$OpeningOperatingLiabilities = 39352 + 70866 + 22688 + 1416
[decimal]$OpeningOperatingAssets = 312782
[decimal]$L = $OpeningDebt / ($OpeningDebt + $OpeningEquity)
[decimal]$OperatingLiabilityRatio = $OpeningOperatingLiabilities / [decimal]449141
[decimal]$TaxRate = 0.2000
[decimal]$NciRatio = 0.0017
[decimal]$SbcRatio = [decimal]1019 / [decimal]449662
[decimal]$BaseDebtCost = ([decimal]2880 / 9 * 12) / (((6069 + 72320) + $OpeningDebt) / 2)
[decimal]$HistoricalRoc = ([decimal]23924 * (1 - $TaxRate)) / ((((6069 + 72320) + 100090) + ($OpeningDebt + $OpeningEquity)) / 2)

# Independent TTM baseline inputs.
$Fiscal = [ordered]@{
    Revenue = [decimal[]]@(447567,336447,334352)
    OperatingIncome = [decimal[]]@(18964,23544,18584)
    CommonNetIncome = [decimal[]]@(12056,15874,12046)
    DandA = [decimal[]]@(4361,3142,3244)
    Capex = [decimal[]]@(3622,2421,2674)
    WorkingCapitalInvestment = [decimal[]]@(-2282,-4327,-2777)
    SBC = [decimal[]]@(971,843,795)
    Acquisitions = [decimal[]]@(4509,1538,4436)
}

$Ttm = [ordered]@{}
foreach ($key in $Fiscal.Keys) {
    $values = $Fiscal[$key]
    $Ttm[$key] = [decimal]($values[0] + $values[1] - $values[2])
}
Check-Close 'TTM revenue' $Ttm.Revenue 449662
Check-Close 'TTM operating income' $Ttm.OperatingIncome 23924
Check-Close 'TTM common net income' $Ttm.CommonNetIncome 15884
Check-Close 'TTM D&A' $Ttm.DandA 4259
Check-Close 'TTM capex' $Ttm.Capex 3369
Check-Close 'TTM working-capital investment' $Ttm.WorkingCapitalInvestment -3832
Check-Close 'TTM SBC' $Ttm.SBC 1019
Check-Close 'TTM acquisitions' $Ttm.Acquisitions 1611

# FY2026 annual bridge and Q4 run-rate inputs are stated separately so the
# corrected period-one stub can use only the remaining portion of Q4.
$Fy26Revenue = @{ UHC=[decimal]344942; Health=[decimal]93401; Insight=[decimal]21475; Rx=[decimal]153882 }
$Fy26OperatingIncome = @{ UHC=[decimal]13467; Health=[decimal]3366; Insight=[decimal]4611; Rx=[decimal]5700 }
$Q4Revenue = @{ UHC=[decimal]86330; Health=[decimal]22910; Insight=[decimal]5474; Rx=[decimal]39927 }
$Q4OperatingIncome = @{ UHC=[decimal]1000; Health=[decimal]300; Insight=[decimal]1000; Rx=[decimal]1300 }
[decimal]$Q4ConsolidatedRevenue = 112694
[decimal]$Q4GrossRevenue = $Q4Revenue.UHC + $Q4Revenue.Health + $Q4Revenue.Insight + $Q4Revenue.Rx
[decimal]$Q4Eliminations = $Q4ConsolidatedRevenue - $Q4GrossRevenue
[decimal]$Fy26GrossRevenue = $Fy26Revenue.UHC + $Fy26Revenue.Health + $Fy26Revenue.Insight + $Fy26Revenue.Rx
[decimal]$EliminationRatio = [decimal]164559 / $Fy26GrossRevenue

function Scenario {
    param(
        [int]$Id,[string]$Name,[decimal]$Probability,[decimal]$DebtCost,
        [string]$ReturnMode,[decimal]$ReturnOnCapital,
        [hashtable]$Growth,[hashtable]$Margin,
        [decimal[]]$Capex,[decimal[]]$Dna,[decimal[]]$WorkingCapital,
        [decimal[]]$Other,[decimal[]]$FixedOther
    )
    return @{
        Id=$Id;Name=$Name;Probability=$Probability;DebtCost=$DebtCost
        ReturnMode=$ReturnMode;ReturnOnCapital=$ReturnOnCapital
        Growth=$Growth;Margin=$Margin;Capex=$Capex;Dna=$Dna
        WorkingCapital=$WorkingCapital;Other=$Other;FixedOther=$FixedOther
    }
}

$Scenarios = @(
    (Scenario 1 'Integrated Recovery' 0.40 $BaseDebtCost 'fixed' $HistoricalRoc `
        @{UHC=(Decimals '0.05,0.06,0.06,0.055,0.05,0.048,0.046,0.044,0.042,0.0404');Health=(Decimals '0.07,0.08,0.07,0.06,0.055,0.05,0.047,0.044,0.042,0.0404');Insight=(Decimals '0.08,0.09,0.08,0.07,0.06,0.055,0.05,0.047,0.043,0.0404');Rx=(Decimals '0.06,0.06,0.055,0.052,0.05,0.047,0.045,0.043,0.041,0.0404')} `
        @{UHC=(Decimals '0.045,0.05,0.055,0.055,0.055,0.055,0.055,0.055,0.055,0.055');Health=(Decimals '0.04,0.05,0.06,0.06,0.058,0.056,0.055,0.055,0.055,0.055');Insight=(Decimals '0.215,0.22,0.22,0.218,0.215,0.21,0.205,0.202,0.20,0.20');Rx=(Decimals '0.04,0.042,0.045,0.043,0.041,0.039,0.038,0.037,0.036,0.035')} `
        (Decimals '0.0082,0.0085,0.0085,0.0084,0.0083,0.0081,0.0080,0.0078,0.0076,0.0075') `
        (Decimals '0.0095,0.0094,0.0093,0.0092,0.0090,0.0088,0.0086,0.0084,0.0082,0.0080') `
        (Decimals '-0.0025,-0.0020,-0.0015,-0.0013,-0.0010,-0.0008,-0.0006,-0.0004,-0.0002,0') `
        (Decimals '0.0035,0.0035,0.0035,0.0032,0.0030,0.0028,0.0026,0.0024,0.0022,0.0020') `
        (Decimals '1500,0,0,0,0,0,0,0,0,0')),
    (Scenario 2 'Regulated Utility' 0.35 ($BaseDebtCost+0.0025) 'fixed' 0.10 `
        @{UHC=(Decimals '0.04,0.04,0.04,0.038,0.038,0.039,0.04,0.04,0.0404,0.0404');Health=(Decimals '0.03,0.035,0.04,0.04,0.04,0.04,0.04,0.04,0.0404,0.0404');Insight=(Decimals '0.05,0.055,0.05,0.045,0.042,0.04,0.04,0.04,0.0404,0.0404');Rx=(Decimals '0.035,0.035,0.035,0.035,0.036,0.038,0.04,0.04,0.0404,0.0404')} `
        @{UHC=(Decimals '0.042,0.043,0.043,0.043,0.043,0.043,0.043,0.043,0.043,0.043');Health=(Decimals '0.035,0.037,0.037,0.0365,0.036,0.0355,0.035,0.035,0.035,0.035');Insight=(Decimals '0.205,0.19,0.18,0.175,0.17,0.165,0.162,0.16,0.16,0.16');Rx=(Decimals '0.035,0.032,0.028,0.026,0.024,0.022,0.021,0.02,0.02,0.02')} `
        (Decimals '0.009,0.009,0.009,0.0088,0.0086,0.0084,0.0082,0.008,0.0078,0.0075') `
        (Decimals '0.0095,0.0093,0.009,0.0088,0.0086,0.0085,0.0084,0.0083,0.0082,0.008') `
        (Decimals '0.001,0.001,0.001,0.0009,0.0008,0.0007,0.0006,0.0005,0.0004,0.0003') `
        (Decimals '0.0025,0.0025,0.0025,0.0023,0.0021,0.0019,0.0018,0.0017,0.0016,0.0015') `
        (Decimals '1500,0,0,0,0,0,0,0,0,0')),
    (Scenario 3 'Execution Relapse' 0.20 ($BaseDebtCost+0.01) 'discount' 0 `
        @{UHC=(Decimals '-0.03,0,0.02,0.03,0.035,0.038,0.04,0.04,0.0404,0.0404');Health=(Decimals '-0.10,-0.05,0,0.02,0.03,0.035,0.04,0.04,0.0404,0.0404');Insight=(Decimals '0.02,0.02,0.03,0.035,0.04,0.04,0.04,0.04,0.0404,0.0404');Rx=(Decimals '0,0.01,0.02,0.03,0.035,0.038,0.04,0.04,0.0404,0.0404')} `
        @{UHC=(Decimals '0.03,0.03,0.032,0.033,0.034,0.035,0.035,0.035,0.035,0.035');Health=(Decimals '-0.01,0,0.01,0.012,0.014,0.016,0.018,0.019,0.02,0.02');Insight=(Decimals '0.18,0.17,0.16,0.155,0.15,0.15,0.15,0.15,0.15,0.15');Rx=(Decimals '0.03,0.028,0.026,0.025,0.025,0.025,0.025,0.025,0.025,0.025')} `
        (Decimals '0.0085,0.0085,0.0085,0.0083,0.008,0.0078,0.0076,0.0074,0.0072,0.007') `
        (Decimals '0.0095,0.0093,0.009,0.0088,0.0086,0.0084,0.0082,0.008,0.0078,0.0075') `
        (Decimals '0.005,0.005,0.004,0.0038,0.0035,0.0032,0.003,0.0028,0.0025,0.002') `
        (Decimals '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001') `
        (Decimals '1500,0,0,0,0,0,0,0,0,0')),
    (Scenario 4 'Structural Separation' 0.05 ($BaseDebtCost+0.005) 'fixed' 0.10 `
        @{UHC=(Decimals '0,0.01,0.03,0.035,0.038,0.04,0.04,0.04,0.0404,0.0404');Health=(Decimals '-0.05,-0.02,0.02,0.03,0.035,0.04,0.04,0.04,0.0404,0.0404');Insight=(Decimals '0.04,0.05,0.05,0.045,0.042,0.04,0.04,0.04,0.0404,0.0404');Rx=(Decimals '-0.03,0,0.02,0.03,0.035,0.038,0.04,0.04,0.0404,0.0404')} `
        @{UHC=(Decimals '0.038,0.04,0.042,0.043,0.044,0.045,0.045,0.045,0.045,0.045');Health=(Decimals '0.025,0.025,0.027,0.028,0.029,0.03,0.03,0.03,0.03,0.03');Insight=(Decimals '0.19,0.18,0.175,0.172,0.17,0.17,0.17,0.17,0.17,0.17');Rx=(Decimals '0.032,0.03,0.028,0.027,0.026,0.025,0.025,0.025,0.025,0.025')} `
        (Decimals '0.012,0.011,0.01,0.0095,0.009,0.0085,0.0082,0.008,0.0078,0.0075') `
        (Decimals '0.0095,0.0093,0.009,0.0088,0.0086,0.0085,0.0084,0.0083,0.0082,0.008') `
        (Decimals '0.0075,0.006,0.004,0.0035,0.003,0.0025,0.0022,0.002,0.0018,0.0015') `
        (Decimals '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001') `
        (Decimals '5500,3000,1500,500,0,0,0,0,0,0'))
)

function Value-Outcome {
    param(
        [hashtable]$Case,[decimal]$Rate,[ValidateSet('Modeled','Corrected')][string]$Timing,
        [bool]$NoBorrowing=$false,[bool]$HoldRatios=$false
    )
    [decimal]$terminalReturn = if ($Case.ReturnMode -eq 'discount') { $Rate } else { $Case.ReturnOnCapital }
    [decimal]$debt = $OpeningDebt
    [decimal]$ownersCapital = $OpeningEquity
    [decimal]$discountDenominator = 1
    [decimal]$pvExplicit = 0
    $priorRevenue = @{}
    $rows = @()

    for ($year=0; $year -lt 10; $year++) {
        [int]$ratioYear = if ($HoldRatios -and $year -ge 3) { 2 } else { $year }
        $revenue = @{}
        $operatingIncome = @{}

        foreach ($segment in @('UHC','Health','Insight','Rx')) {
            if ($year -eq 0) {
                [decimal]$fy27Revenue = $Fy26Revenue[$segment] * (1 + $Case.Growth[$segment][0])
                [decimal]$fy27OperatingIncome = $fy27Revenue * $Case.Margin[$segment][$ratioYear]
                if ($Timing -eq 'Modeled') {
                    $revenue[$segment] = ($Fy26Revenue[$segment] / 12) + ($fy27Revenue * 11 / 12)
                    $operatingIncome[$segment] = ($Fy26OperatingIncome[$segment] / 12) + ($fy27OperatingIncome * 11 / 12)
                }
                else {
                    # 37 days remain from 2026-11-25 through 2026-12-31;
                    # they are part of the 92-day Q4. The other 328 days are FY2027.
                    $revenue[$segment] = ($Q4Revenue[$segment] * 37 / 92) + ($fy27Revenue * 328 / 365)
                    $operatingIncome[$segment] = ($Q4OperatingIncome[$segment] * 37 / 92) + ($fy27OperatingIncome * 328 / 365)
                }
            }
            else {
                $revenue[$segment] = $priorRevenue[$segment] * (1 + $Case.Growth[$segment][$year])
                $operatingIncome[$segment] = $revenue[$segment] * $Case.Margin[$segment][$ratioYear]
            }
            $priorRevenue[$segment] = $revenue[$segment]
        }

        [decimal]$grossRevenue = $revenue.UHC + $revenue.Health + $revenue.Insight + $revenue.Rx
        if (($year -eq 0) -and ($Timing -eq 'Corrected')) {
            [decimal]$fy27Gross = 0
            foreach ($segment in @('UHC','Health','Insight','Rx')) {
                $fy27Gross += $Fy26Revenue[$segment] * (1 + $Case.Growth[$segment][0])
            }
            [decimal]$eliminations = ($Q4Eliminations * 37 / 92) - ($fy27Gross * $EliminationRatio * 328 / 365)
        }
        else {
            [decimal]$eliminations = -$grossRevenue * $EliminationRatio
        }
        [decimal]$totalRevenue = $grossRevenue + $eliminations
        [decimal]$opIncome = $operatingIncome.UHC + $operatingIncome.Health + $operatingIncome.Insight + $operatingIncome.Rx
        [decimal]$interest = $debt * $Case.DebtCost
        [decimal]$pretax = $opIncome - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $TaxRate } else { 0 }
        [decimal]$nci = $totalRevenue * $NciRatio
        [decimal]$netIncome = $pretax - $tax - $nci
        [decimal]$dna = $totalRevenue * $Case.Dna[$ratioYear]
        [decimal]$capex = $totalRevenue * $Case.Capex[$ratioYear]
        [decimal]$workingCapital = $totalRevenue * $Case.WorkingCapital[$ratioYear]
        [decimal]$other = ($totalRevenue * $Case.Other[$year]) + $Case.FixedOther[$year]
        [decimal]$netInvestment = $capex - $dna + $workingCapital + $other
        [decimal]$borrowing = if ($NoBorrowing) { 0 } else { $L * $netInvestment }
        [decimal]$ownerCashFlow = $netIncome + $dna - $capex - $workingCapital - $other + $borrowing
        $debt += $borrowing
        $ownersCapital += $netInvestment - $borrowing
        [decimal]$operatingLiabilities = $totalRevenue * $OperatingLiabilityRatio
        [decimal]$operatingAssets = $operatingLiabilities + $debt + $ownersCapital
        [decimal]$balance = $operatingAssets - $operatingLiabilities - $debt - $ownersCapital
        Check-Close "Balance case $($Case.Id), period $($year+1), $Timing" $balance 0

        $discountDenominator *= (1 + $Rate)
        [decimal]$pv = $ownerCashFlow / $discountDenominator
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Period=$year+1;Revenue=$totalRevenue;OperatingIncome=$opIncome
            NetIncome=$netIncome;OwnerCashFlow=$ownerCashFlow;PV=$pv
            Debt=$debt;Balance=$balance
        }
    }

    $last = $rows[-1]
    [decimal]$p10Margin = $last.OperatingIncome / $last.Revenue
    [decimal]$p11Revenue = $last.Revenue * (1 + $G)
    [decimal]$p11OperatingIncome = $p11Revenue * $p10Margin
    [decimal]$p11Nopat = $p11OperatingIncome * (1 - $TaxRate)
    [decimal]$p11NetInvestment = ($G / $terminalReturn) * $p11Nopat
    [decimal]$p11Borrowing = if ($NoBorrowing) { 0 } else { $L * $p11NetInvestment }
    [decimal]$p11Interest = $debt * $Case.DebtCost
    [decimal]$p11Pretax = $p11OperatingIncome - $p11Interest
    [decimal]$p11Tax = if ($p11Pretax -gt 0) { $p11Pretax * $TaxRate } else { 0 }
    [decimal]$p11NetIncome = $p11Pretax - $p11Tax - ($p11Revenue * $NciRatio)
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11Borrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($Rate - $G)
    [decimal]$pvTerminal = $terminalValue / $discountDenominator
    [decimal]$unfloored = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$equity = if ($unfloored -lt 0) { 0 } else { $unfloored }

    return [pscustomobject]@{
        Id=$Case.Id;Name=$Case.Name;Probability=$Case.Probability;Rows=$rows
        P10Margin=$p10Margin;TerminalReturn=$terminalReturn
        P11Nopat=$p11Nopat;P11NetInvestment=$p11NetInvestment
        P11OwnerCashFlow=$p11OwnerCashFlow;TerminalValue=$terminalValue
        PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;Equity=$equity
        PerShare=$equity/$Shares;UnflooredPerShare=$unfloored/$Shares
    }
}

# Known repeated-multiplication check.
[decimal]$known = 1
$known *= 1.10
$known *= 1.10
Check-Close 'Known repeated multiplication' $known 1.21
Check-Close 'Discount rate' $R 0.0932
Check-Close 'Opening balance' $OpeningOperatingAssets ($OpeningOperatingLiabilities+$OpeningDebt+$OpeningEquity)

$ModelReported = [decimal[]]@(493.35,298.37,183.18,260.92)
$Review = @()
[decimal]$probability = 0
[decimal]$weightedBefore = 0
[decimal]$weightedAfter = 0

foreach ($case in $Scenarios) {
    $modeled = Value-Outcome $case $R 'Modeled'
    $corrected = Value-Outcome $case $R 'Corrected'
    $minus = Value-Outcome $case ($R-0.01) 'Corrected'
    $plus = Value-Outcome $case ($R+0.01) 'Corrected'
    $noBorrow = Value-Outcome $case $R 'Corrected' $true
    $held = Value-Outcome $case $R 'Corrected' $false $true
    Check-Close "Reported value case $($case.Id)" ([decimal]::Round($modeled.PerShare,2)) $ModelReported[$case.Id-1] 0.001
    Check-Close "Terminal investment case $($case.Id)" $corrected.P11NetInvestment (($G/$corrected.TerminalReturn)*$corrected.P11Nopat)
    $probability += $case.Probability
    $weightedBefore += $case.Probability * $modeled.PerShare
    $weightedAfter += $case.Probability * $corrected.PerShare
    $Review += [pscustomobject]@{
        Id=$case.Id;Name=$case.Name;Probability=$case.Probability
        Modeled=$modeled;Corrected=$corrected;Minus=$minus;Plus=$plus
        NoBorrow=$noBorrow;Held=$held;Change=$corrected.PerShare-$modeled.PerShare
    }
}
Check-Close 'Probabilities' $probability 1

Write-Output ('Checks: r={0:P4}; probability={1:N2}; weighted before={2:N2}; weighted after={3:N2}; change={4:N2}' -f $R,$probability,$weightedBefore,$weightedAfter,($weightedAfter-$weightedBefore))
Write-Output ('TTM: revenue={0:N0}; op income={1:N0}; common NI={2:N0}; D&A={3:N0}; capex={4:N0}; WC investment={5:N0}; SBC={6:N0}; acquisitions={7:N0}' -f $Ttm.Revenue,$Ttm.OperatingIncome,$Ttm.CommonNetIncome,$Ttm.DandA,$Ttm.Capex,$Ttm.WorkingCapitalInvestment,$Ttm.SBC,$Ttm.Acquisitions)
foreach ($item in $Review) {
    Write-Output ('ID {0}: modeled={1:N4}; corrected={2:N4}; change={3:N4}; r-100={4:N2}; r+100={5:N2}; no borrow={6:N2}; ratios held={7:N2}; P1 op modeled={8:N0}; P1 op corrected={9:N0}; P1 revenue modeled={10:N0}; P1 revenue corrected={11:N0}' -f $item.Id,$item.Modeled.PerShare,$item.Corrected.PerShare,$item.Change,$item.Minus.PerShare,$item.Plus.PerShare,$item.NoBorrow.PerShare,$item.Held.PerShare,$item.Modeled.Rows[0].OperatingIncome,$item.Corrected.Rows[0].OperatingIncome,$item.Modeled.Rows[0].Revenue,$item.Corrected.Rows[0].Revenue)
}

$Review | ForEach-Object {
    [pscustomobject]@{
        ID=$_.Id;Name=$_.Name;Probability=$_.Probability
        ModeledValue=$_.Modeled.PerShare;RecomputedValue=$_.Corrected.PerShare
        Minus100bp=$_.Minus.PerShare;Plus100bp=$_.Plus.PerShare
        NoBorrowing=$_.NoBorrow.PerShare;RatiosHeld=$_.Held.PerShare
    }
} | Format-Table -AutoSize
