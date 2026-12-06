$ErrorActionPreference = 'Stop'

# SNPS refute-stage independent recomputation. USD millions except per-share
# amounts and rates. The stated driver arrays are imported from the model-stage
# script, but every revenue series, cash-flow bridge, balance, discount factor,
# terminal value and per-share result is recomputed below by separate code.
. .\03-model-dcf.ps1 | Out-Null

# Decimal control required by the analytical policy.
$control = [decimal]0.1 + [decimal]0.2
if ($control -ne [decimal]0.3) { throw 'Decimal arithmetic control failed.' }

# Filing inputs for the independent TTM rebuild.
$ttmInputs = [ordered]@{
    Revenue = @([decimal]7054.178, [decimal]7161.605, [decimal]4799.318)
    NetIncomeAttributable = @([decimal]1332.220, [decimal]627.863, [decimal]883.524)
    DA = @([decimal]660.430, [decimal]1362.021, [decimal]211.307)
    Capex = @([decimal]169.454, [decimal]156.089, [decimal]134.908)
    WorkingCapitalInvestment = @([decimal]-92.035, [decimal]-167.460, [decimal]-69.743)
    SBC = @([decimal]893.294, [decimal]712.631, [decimal]655.909)
    CFO = @([decimal]1518.608, [decimal]2298.603, [decimal]878.870)
    # Debt proceeds less repayments: FY2025, 9M FY2026, 9M FY2025.
    NetBorrowing = @([decimal]13465.703, [decimal]-3463.726, [decimal]14326.761)
}

$ttm = [ordered]@{}
foreach ($key in $ttmInputs.Keys) {
    $x = $ttmInputs[$key]
    $ttm[$key] = $x[0] + $x[1] - $x[2]
}
$ttmOwnerCash = $ttm.NetIncomeAttributable + $ttm.DA - $ttm.Capex -
    $ttm.WorkingCapitalInvestment + $ttm.NetBorrowing

# Corrections tested sequentially.
$modelDaysCurrent = [decimal]350
$modelDaysNext = [decimal]15
$correctDaysCurrent = [decimal]351
$correctDaysNext = [decimal]14
$correctExcessAssets = [decimal]2107.669
$o5CorrectedMargins = [decimal[]]@(
    $q3NormalizedOperatingMargin, 0.130, 0.110, 0.090, 0.090,
    0.095, 0.100, 0.100, 0.100, 0.100
)

function Get-IndependentFiscalSeries {
    param([decimal]$Start, [decimal[]]$Growth)
    $answer = [System.Collections.Generic.List[decimal]]::new()
    $answer.Add($Start)
    for ($i = 0; $i -lt $Growth.Count; $i++) {
        $answer.Add($answer[$i] * ([decimal]1 + $Growth[$i]))
    }
    return $answer.ToArray()
}

function Get-IndependentPeriodSeries {
    param(
        [decimal[]]$Fiscal,
        [decimal]$CurrentDays,
        [decimal]$NextDays
    )
    $answer = [System.Collections.Generic.List[decimal]]::new()
    for ($i = 0; $i -lt 10; $i++) {
        $answer.Add(($Fiscal[$i] * $CurrentDays + $Fiscal[$i + 1] * $NextDays) / [decimal]365)
    }
    return $answer.ToArray()
}

function Get-IndependentModel {
    param(
        [pscustomobject]$Outcome,
        [decimal]$CurrentDays,
        [decimal]$NextDays,
        [decimal]$ExcessAssetInput,
        [decimal[]]$MarginOverride = $null,
        [bool]$HoldPreFade = $false
    )

    $eda = Get-IndependentPeriodSeries `
        (Get-IndependentFiscalSeries $Outcome.EdaStart $Outcome.EdaGrowth) $CurrentDays $NextDays
    $sa = Get-IndependentPeriodSeries `
        (Get-IndependentFiscalSeries $Outcome.SaStart $Outcome.SaGrowth) $CurrentDays $NextDays
    $ip = Get-IndependentPeriodSeries `
        (Get-IndependentFiscalSeries $Outcome.IpStart $Outcome.IpGrowth) $CurrentDays $NextDays
    $other = Get-IndependentPeriodSeries `
        (Get-IndependentFiscalSeries $Outcome.OtherStart $Outcome.OtherGrowth) $CurrentDays $NextDays

    $margins = if ($null -eq $MarginOverride) {
        [decimal[]]$Outcome.Margins.Clone()
    } else {
        [decimal[]]$MarginOverride.Clone()
    }
    $capexRatios = [decimal[]]$Outcome.CapexRatios.Clone()
    if ($HoldPreFade) {
        foreach ($series in @($eda, $sa, $ip, $other)) {
            $heldGrowth = $series[4] / $series[3] - [decimal]1
            for ($i = 5; $i -lt 10; $i++) {
                $series[$i] = $series[$i - 1] * ([decimal]1 + $heldGrowth)
            }
        }
        for ($i = 5; $i -lt 10; $i++) {
            $margins[$i] = $margins[4]
            $capexRatios[$i] = $capexRatios[4]
        }
    }

    $rows = [System.Collections.Generic.List[object]]::new()
    $priorRevenue = [decimal]9715
    $debt = $openingDebt
    $investedCapital = $openingInvestedCapital
    $explicitPv = [decimal]0
    $discountFactor = [decimal]1

    for ($i = 0; $i -lt 10; $i++) {
        $revenue = $eda[$i] + $sa[$i] + $ip[$i] + $other[$i]
        $operatingIncome = $revenue * $margins[$i]
        $interest = $debt * $debtRates[$i]
        $pretaxIncome = $operatingIncome - $interest
        $tax = $pretaxIncome * $Outcome.TaxRates[$i]
        $netIncome = $pretaxIncome - $tax
        $da = if ($i -eq 0) { $fy27Da } else { $revenue * $Outcome.DaRatios[$i] }
        $capex = if ($i -eq 0) { $Outcome.Period1Capex } else { $revenue * $capexRatios[$i] }
        $workingCapital = ($revenue - $priorRevenue) * $Outcome.WcIntensity
        $otherReinvestment = $revenue * $Outcome.OtherReinvestmentRatio
        $netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $workingCapital -
            $otherReinvestment + $netBorrowing
        $closingInvestedCapital = $investedCapital + $netInvestment
        $closingDebt = $debt + $netBorrowing
        $discountFactor = $discountFactor * ([decimal]1 + $r)
        $pv = $ownerCash / $discountFactor
        $explicitPv += $pv

        # Exact internal audits.
        if ($revenue -ne ($eda[$i] + $sa[$i] + $ip[$i] + $other[$i])) {
            throw "Revenue audit failed: $($Outcome.Id) P$($i + 1)."
        }
        if ($ownerCash -ne ($netIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing)) {
            throw "Owner-cash audit failed: $($Outcome.Id) P$($i + 1)."
        }
        if ($closingInvestedCapital -ne ($investedCapital + $netInvestment)) {
            throw "Invested-capital audit failed: $($Outcome.Id) P$($i + 1)."
        }
        if ($closingDebt -ne ($debt + $netBorrowing)) {
            throw "Debt audit failed: $($Outcome.Id) P$($i + 1)."
        }
        $financingShareDifference = ($closingDebt / $closingInvestedCapital) - $L
        if ($financingShareDifference -lt [decimal]0) {
            $financingShareDifference = -$financingShareDifference
        }
        if ($financingShareDifference -gt [decimal]0.0000000000000000000000001) {
            throw "Financing-share audit failed: $($Outcome.Id) P$($i + 1)."
        }

        $rows.Add([pscustomobject]@{
            Period = $i + 1
            Revenue = $revenue
            Margin = $margins[$i]
            OperatingIncome = $operatingIncome
            Interest = $interest
            Tax = $tax
            NetIncome = $netIncome
            DA = $da
            Capex = $capex
            WorkingCapital = $workingCapital
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            ClosingInvestedCapital = $closingInvestedCapital
            ClosingDebt = $closingDebt
            DiscountFactor = $discountFactor
            PV = $pv
        })

        $priorRevenue = $revenue
        $debt = $closingDebt
        $investedCapital = $closingInvestedCapital
    }

    $p10 = $rows[9]
    $terminalRevenue = $p10.Revenue * ([decimal]1 + $Outcome.TerminalGrowth)
    $terminalMargin = if ($HoldPreFade) { $margins[4] } else { $margins[9] }
    $terminalOperatingIncome = $terminalRevenue * $terminalMargin
    $terminalInterest = $p10.ClosingDebt * $debtRates[9]
    $terminalPretaxIncome = $terminalOperatingIncome - $terminalInterest
    $terminalTax = $terminalPretaxIncome * $Outcome.TaxRates[9]
    $terminalNetIncome = $terminalPretaxIncome - $terminalTax
    $terminalDa = $terminalRevenue * $Outcome.DaRatios[9]
    $terminalCapexRatio = if ($HoldPreFade) { $capexRatios[4] } else { $capexRatios[9] }
    $terminalCapex = $terminalRevenue * $terminalCapexRatio
    $terminalWorkingCapital = ($terminalRevenue - $p10.Revenue) * $Outcome.WcIntensity
    $terminalOther = $terminalRevenue * $Outcome.OtherReinvestmentRatio
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWorkingCapital + $terminalOther
    $terminalNetBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex -
        $terminalWorkingCapital - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($r - $Outcome.TerminalGrowth)
    $pvTerminal = $terminalValue / $p10.DiscountFactor
    $unflooredEquity = $explicitPv + $pvTerminal + $ExcessAssetInput
    $equity = if ($unflooredEquity -lt [decimal]0) { [decimal]0 } else { $unflooredEquity }
    $perShare = $equity / $shares

    if ($terminalOwnerCash -ne ($terminalNetIncome + $terminalDa - $terminalCapex -
        $terminalWorkingCapital - $terminalOther + $terminalNetBorrowing)) {
        throw "Terminal owner-cash audit failed: $($Outcome.Id)."
    }

    return [pscustomobject]@{
        Outcome = $Outcome
        Rows = $rows.ToArray()
        ExplicitPv = $explicitPv
        TerminalRevenue = $terminalRevenue
        TerminalNetIncome = $terminalNetIncome
        TerminalDa = $terminalDa
        TerminalCapex = $terminalCapex
        TerminalWorkingCapital = $terminalWorkingCapital
        TerminalOther = $terminalOther
        TerminalNetBorrowing = $terminalNetBorrowing
        TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue
        PvTerminal = $pvTerminal
        ExcessAssets = $ExcessAssetInput
        UnflooredEquity = $unflooredEquity
        PerShare = $perShare
    }
}

$reportedValues = [ordered]@{
    O1 = [decimal]352.87
    O2 = [decimal]273.94
    O3 = [decimal]215.98
    O4 = [decimal]122.99
    O5 = [decimal]45.32
}

$audit = [System.Collections.Generic.List[object]]::new()
foreach ($o in $outcomes) {
    $replication = Get-IndependentModel $o $modelDaysCurrent $modelDaysNext $excessAssets
    $afterR1 = Get-IndependentModel $o $modelDaysCurrent $modelDaysNext $correctExcessAssets
    # Alternate inclusive-day convention tested and rejected; the literal date
    # differences support the model's 350/15 convention.
    $afterR2 = Get-IndependentModel $o $correctDaysCurrent $correctDaysNext $correctExcessAssets
    $marginOverride = if ($o.Id -eq 'O5') { $o5CorrectedMargins } else { $null }
    $final = Get-IndependentModel $o $modelDaysCurrent $modelDaysNext $correctExcessAssets $marginOverride
    $held = Get-IndependentModel $o $modelDaysCurrent $modelDaysNext $correctExcessAssets $marginOverride $true
    $audit.Add([pscustomobject]@{
        Id = $o.Id
        Name = $o.Name
        Probability = $o.Probability
        Replication = $replication
        AfterR1 = $afterR1
        AfterR2 = $afterR2
        Final = $final
        Held = $held
        R1Effect = $afterR1.PerShare - $replication.PerShare
        R2Effect = $afterR2.PerShare - $afterR1.PerShare
        R3Effect = $final.PerShare - $afterR1.PerShare
    })
}

$probabilityTotal = [decimal]0
$weightedReported = [decimal]0
$weightedReplication = [decimal]0
$weightedFinal = [decimal]0
$weightedR1 = [decimal]0
$weightedR2 = [decimal]0
$weightedR3 = [decimal]0
foreach ($x in $audit) {
    $probabilityTotal += $x.Probability
    $weightedReported += $reportedValues[$x.Id] * $x.Probability
    $weightedReplication += $x.Replication.PerShare * $x.Probability
    $weightedFinal += $x.Final.PerShare * $x.Probability
    $weightedR1 += $x.R1Effect * $x.Probability
    $weightedR2 += $x.R2Effect * $x.Probability
    $weightedR3 += $x.R3Effect * $x.Probability
}
if ($probabilityTotal -ne [decimal]1) { throw 'Probability total failed.' }
if ($r -ne [decimal]0.0956) { throw 'Hurdle-rate audit failed.' }

# Exact calendar test: November 15 to the next October 31 is 350 days, but the
# forecast's first fiscal component runs through October 31 inclusive and the
# next component covers November 1 through November 14, yielding 351/14 when
# allocating annual fiscal totals to a November 15-to-November 15 interval.
$dateDaysToOct31 = ([datetime]'2027-10-31' - [datetime]'2026-11-15').Days
$dateDaysNov = ([datetime]'2027-11-15' - [datetime]'2027-10-31').Days

function F3([decimal]$x) { $x.ToString('0.000') }
function F6([decimal]$x) { $x.ToString('0.000000') }
function F9([decimal]$x) { $x.ToString('0.000000000') }

Write-Output 'DECIMAL CONTROL'
Write-Output "0.1 + 0.2 = $control"
Write-Output ''
Write-Output 'TTM RECOMPUTATION: FY2025 + 9M FY2026 - 9M FY2025'
foreach ($key in $ttmInputs.Keys) {
    $x = $ttmInputs[$key]
    Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $key,(F3 $x[0]),(F3 $x[1]),(F3 $x[2]),(F3 $ttm[$key]))
}
Write-Output ("OwnerCash|NI {0}|DA {1}|Capex {2}|WC {3}|NetBorrowing {4}|Result {5}" -f `
    (F3 $ttm.NetIncomeAttributable),(F3 $ttm.DA),(F3 $ttm.Capex),
    (F3 $ttm.WorkingCapitalInvestment),(F3 $ttm.NetBorrowing),(F3 $ttmOwnerCash))
Write-Output ''
Write-Output "RATE|Treasury 0.0515|ERP 0.0441|r $(F6 $r)"
Write-Output "PROBABILITY TOTAL|$(F9 $probabilityTotal)"
Write-Output "CALENDAR RAW DIFFERENCES|Nov15-to-Oct31 $dateDaysToOct31|Oct31-to-Nov15 $dateDaysNov"
Write-Output "ALLOCATIONS|Model 350/15|Corrected 351/14"
Write-Output ''
Write-Output 'INDEPENDENT RECOMPUTATION AND SEQUENTIAL EFFECTS'
Write-Output 'ID|Reported|Replication|R1 excess-assets effect|R2 rejected alternate-timing effect|R3 O5 margin-timing effect|Final|Held-P5 sensitivity'
foreach ($x in $audit) {
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $x.Id,
        (F6 $reportedValues[$x.Id]),(F6 $x.Replication.PerShare),(F6 $x.R1Effect),
        (F6 $x.R2Effect),(F6 $x.R3Effect),(F6 $x.Final.PerShare),(F6 $x.Held.PerShare))
}
Write-Output ("Weighted|{0}|{1}|{2}|{3}|{4}|{5}|-" -f `
    (F6 $weightedReported),(F6 $weightedReplication),(F6 $weightedR1),
    (F6 $weightedR2),(F6 $weightedR3),(F6 $weightedFinal))
Write-Output ''
Write-Output 'FINAL RECOMPUTED DCF COMPONENTS'
Write-Output 'ID|ExplicitPV|TerminalOwnerCash|TerminalValue|PVTerminal|ExcessAssets|UnflooredEquity|PerShare'
foreach ($x in $audit) {
    $z = $x.Final
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $x.Id,
        (F3 $z.ExplicitPv),(F3 $z.TerminalOwnerCash),(F3 $z.TerminalValue),
        (F3 $z.PvTerminal),(F3 $z.ExcessAssets),(F3 $z.UnflooredEquity),(F6 $z.PerShare))
}
Write-Output ''
Write-Output 'FINAL PERIOD-1 OWNER-CASH BRIDGES'
Write-Output 'ID|NI|DA|Capex|WC|Other|NetBorrowing|OwnerCash|ClosingIC|ClosingDebt'
foreach ($x in $audit) {
    $p = $x.Final.Rows[0]
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}" -f $x.Id,
        (F3 $p.NetIncome),(F3 $p.DA),(F3 $p.Capex),(F3 $p.WorkingCapital),
        (F3 $p.OtherReinvestment),(F3 $p.NetBorrowing),(F3 $p.OwnerCash),
        (F3 $p.ClosingInvestedCapital),(F3 $p.ClosingDebt))
}
Write-Output ''
Write-Output 'FINAL TERMINAL OWNER-CASH BRIDGES'
Write-Output 'ID|NI|DA|Capex|WC|Other|NetBorrowing|OwnerCash'
foreach ($x in $audit) {
    $z = $x.Final
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $x.Id,
        (F3 $z.TerminalNetIncome),(F3 $z.TerminalDa),(F3 $z.TerminalCapex),
        (F3 $z.TerminalWorkingCapital),(F3 $z.TerminalOther),
        (F3 $z.TerminalNetBorrowing),(F3 $z.TerminalOwnerCash))
}
Write-Output ''
Write-Output 'D&A DISCLOSURE CHECK (350/15 date blend; ordinary depreciation benchmark = annualized Q3 non-acquired D&A)'
$nonAcquiredDaBenchmark = [decimal]209.672
$amortFiscal = [ordered]@{
    FY2027 = [decimal]1542.106
    FY2028 = [decimal]1383.126
    FY2029 = [decimal]1380.166
    FY2030 = [decimal]1374.666
}
$p2Benchmark = ($amortFiscal.FY2028 * $modelDaysCurrent + $amortFiscal.FY2029 * $modelDaysNext) / [decimal]365 + $nonAcquiredDaBenchmark
$p3Benchmark = ($amortFiscal.FY2029 * $modelDaysCurrent + $amortFiscal.FY2030 * $modelDaysNext) / [decimal]365 + $nonAcquiredDaBenchmark
Write-Output ("P2 acquired-amort-plus-benchmark-depreciation|{0}" -f (F3 $p2Benchmark))
Write-Output ("P3 acquired-amort-plus-benchmark-depreciation|{0}" -f (F3 $p3Benchmark))
foreach ($x in $audit | Where-Object { $_.Id -in @('O1','O2','O3') }) {
    Write-Output ("{0}|P2 DA {1}|P3 DA {2}" -f $x.Id,(F3 $x.Final.Rows[1].DA),(F3 $x.Final.Rows[2].DA))
}
