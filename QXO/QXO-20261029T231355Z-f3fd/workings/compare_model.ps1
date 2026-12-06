$ErrorActionPreference = 'Stop'

# Reuse the independently rebuilt Refute schedules and functions. This executes
# their source-input reconstruction before running the comparison diagnostics.
. .\refute_model.ps1 | Out-Null

$cmpShares = [decimal]1701.970085
$coverShares = [decimal]1037.490709
$cmpTax = [decimal]0.26
$cmpG = [decimal]0.025
$integrationCostP1Pretax = ([decimal]36+[decimal]24)*[decimal]2
$integrationCostP1AfterTax = $integrationCostP1Pretax * ([decimal]1-$cmpTax)

$known = [decimal]2 + [decimal]3 * [decimal]4
if ($known -ne [decimal]14) { throw 'Decimal arithmetic check failed.' }

function Get-WeightedPeriod([int]$period) {
    $out = [ordered]@{
        Period=$period; Revenue=[decimal]0; EBITDA=[decimal]0; NetIncome=[decimal]0;
        AdjustedNetIncome=[decimal]0; OwnerCash=[decimal]0
    }
    foreach ($result in $corrected.Results) {
        $row = $result.Rows[$period-1]
        $p = [decimal]$result.Probability
        # QXO's reported adjusted-net-income convention excludes amortization
        # and SBC. The schedule contains no separately forecast transaction,
        # restructuring, transformation, or inventory step-up costs.
        $adjPretax = [decimal]$row.EBITDA - [decimal]$row.Depreciation - [decimal]$row.Interest
        $adjNI = $adjPretax * ([decimal]1 - $cmpTax)
        $transformation = [decimal]0
        if ($period -eq 1 -and ($result.ID -eq 'O1' -or $result.ID -eq 'O2')) {
            $transformation = $integrationCostP1AfterTax
        }
        $out.Revenue += $p * [decimal]$row.Revenue
        $out.EBITDA += $p * [decimal]$row.EBITDA
        $out.NetIncome += $p * ([decimal]$row.NetIncome-$transformation)
        $out.AdjustedNetIncome += $p * $adjNI
        $out.OwnerCash += $p * ([decimal]$row.OwnerCash-$transformation)
    }
    return [pscustomobject]$out
}

$periodRows = @()
1..3 | ForEach-Object { $periodRows += Get-WeightedPeriod $_ }

function Get-CalendarBlend([string]$year, $first, $second) {
    $a = [decimal]10/[decimal]12
    $b = [decimal]2/[decimal]12
    $revenue = $a*[decimal]$first.Revenue + $b*[decimal]$second.Revenue
    $ebitda = $a*[decimal]$first.EBITDA + $b*[decimal]$second.EBITDA
    $netIncome = $a*[decimal]$first.NetIncome + $b*[decimal]$second.NetIncome
    $adjustedNetIncome = $a*[decimal]$first.AdjustedNetIncome + $b*[decimal]$second.AdjustedNetIncome
    return [pscustomobject]@{
        FiscalYear=$year; Revenue=$revenue; EBITDA=$ebitda; NetIncome=$netIncome;
        GAAPEPS_MaxDiluted=$netIncome/$cmpShares; GAAPEPS_CoverShares=$netIncome/$coverShares;
        AdjustedNetIncome=$adjustedNetIncome;
        AdjustedEPS_MaxDiluted=$adjustedNetIncome/$cmpShares;
        AdjustedEPS_CoverShares=$adjustedNetIncome/$coverShares
    }
}

$calendarRows = @(
    (Get-CalendarBlend 'FY2027' $periodRows[0] $periodRows[1]),
    (Get-CalendarBlend 'FY2028' $periodRows[1] $periodRows[2])
)

$periodCompare = foreach ($row in $periodRows | Where-Object { $_.Period -le 2 }) {
    [pscustomobject]@{
        Period=$row.Period; End=if($row.Period -eq 1){'2027-10-29'}else{'2028-10-29'};
        Revenue=$row.Revenue; EBITDA=$row.EBITDA; NetIncome=$row.NetIncome;
        GAAPEPS_MaxDiluted=$row.NetIncome/$cmpShares;
        GAAPEPS_CoverShares=$row.NetIncome/$coverShares;
        AdjustedNetIncome=$row.AdjustedNetIncome;
        AdjustedEPS_MaxDiluted=$row.AdjustedNetIncome/$cmpShares;
        AdjustedEPS_CoverShares=$row.AdjustedNetIncome/$coverShares
    }
}

function Get-WeightedRateValue([decimal]$rate) {
    $weighted = [decimal]0
    foreach ($result in $corrected.Results) {
        $x = Get-CorrectedRateSensitivity $result $rate
        $value=[decimal]$x.PerShare
        if ($result.ID -eq 'O1' -or $result.ID -eq 'O2') {
            $value -= ($integrationCostP1AfterTax/(Get-DiscountFactor $rate 1))/$cmpShares
        }
        if ($value -lt 0) { $value=[decimal]0 }
        $weighted += [decimal]$result.Probability * $value
    }
    return $weighted
}

function Get-ShortHorizonValue($result, [decimal]$rate, [int]$horizon) {
    $pv = [decimal]0
    if ($result.ID -eq 'O4') {
        foreach ($row in $result.Rows | Where-Object { $_.Period -le 4 }) {
            $pv += [decimal]$row.OwnerCash/(Get-DiscountFactor $rate ([int]$row.Period))
        }
    } else {
        foreach ($row in $result.Rows | Where-Object { $_.Period -le $horizon }) {
            $pv += [decimal]$row.OwnerCash/(Get-DiscountFactor $rate ([int]$row.Period))
        }
        $nextRow = $result.Rows[$horizon]
        $afterTaxInterest = [decimal]$nextRow.Interest * ([decimal]1-$cmpTax)
        $preInterestOwnerCash = [decimal]$nextRow.OwnerCash + $afterTaxInterest
        $tv = $preInterestOwnerCash/($rate-$cmpG) - $afterTaxInterest/$rate
        $pv += $tv/(Get-DiscountFactor $rate $horizon)
    }
    $perShare = $pv/$cmpShares
    if ($result.ID -eq 'O1' -or $result.ID -eq 'O2') {
        $perShare -= ($integrationCostP1AfterTax/(Get-DiscountFactor $rate 1))/$cmpShares
    }
    if ($perShare -lt 0) { $perShare=[decimal]0 }
    return $perShare
}

function Get-ExitMultipleValue($result, [decimal]$multiple, [int]$exitPeriod, [decimal]$rate, [bool]$useThreeTimesLeverage) {
    $pv = [decimal]0
    foreach ($row in $result.Rows | Where-Object { $_.Period -le $exitPeriod }) {
        $pv += [decimal]$row.OwnerCash/(Get-DiscountFactor $rate ([int]$row.Period))
    }
    $exitRow = $result.Rows[$exitPeriod-1]
    $debt = if ($useThreeTimesLeverage) { [decimal]3*[decimal]$exitRow.EBITDA } else { [decimal]9294 }
    $exitEquity = $multiple*[decimal]$exitRow.EBITDA-$debt
    if ($exitEquity -lt 0) { $exitEquity=[decimal]0 }
    $pv += $exitEquity/(Get-DiscountFactor $rate $exitPeriod)
    $perShare=$pv/$cmpShares
    if ($result.ID -eq 'O1' -or $result.ID -eq 'O2') {
        $perShare -= ($integrationCostP1AfterTax/(Get-DiscountFactor $rate 1))/$cmpShares
    }
    if ($perShare -lt 0) { $perShare=[decimal]0 }
    return $perShare
}

$weightedFiveYear=[decimal]0
$weightedFourYear=[decimal]0
$weightedExitP10FixedDebt=[decimal]0
$weightedExitP4ThreeX=[decimal]0
foreach ($result in $corrected.Results) {
    $p=[decimal]$result.Probability
    $weightedFiveYear += $p*(Get-ShortHorizonValue $result $r 5)
    $weightedFourYear += $p*(Get-ShortHorizonValue $result $r 4)
    $weightedExitP10FixedDebt += $p*(Get-ExitMultipleValue $result ([decimal]12) 10 $r $false)
    $weightedExitP4ThreeX += $p*(Get-ExitMultipleValue $result ([decimal]12) 4 ([decimal]0.10) $true)
}

$correctedOutcomeRows=@()
$compareScheduleRows=@()
$baseWeighted=[decimal]0
foreach ($result in $corrected.Results) {
    $value=[decimal]$result.PerShare
    $effect=[decimal]0
    if ($result.ID -eq 'O1' -or $result.ID -eq 'O2') {
        $effect=-(($integrationCostP1AfterTax/(Get-DiscountFactor $r 1))/$cmpShares)
        $value += $effect
    }
    if ($value -lt 0) { $value=[decimal]0 }
    $baseWeighted += [decimal]$result.Probability*$value
    $correctedOutcomeRows += [pscustomobject]@{
        ID=$result.ID;Name=$result.Name;Probability=$result.Probability;
        RefuteValue=$result.PerShare;TransformationEffect=$effect;CompareValue=$value
    }
    foreach ($row in $result.Rows) {
        $cost=[decimal]0
        if ([int]$row.Period -eq 1 -and ($result.ID -eq 'O1' -or $result.ID -eq 'O2')) {
            $cost=$integrationCostP1AfterTax
        }
        $compareScheduleRows += [pscustomobject]@{
            ID=$result.ID;Period=$row.Period;End=$row.End;Revenue=$row.Revenue;
            EBITDA=$row.EBITDA;IntegrationCostPretax=if($cost -ne 0){$integrationCostP1Pretax}else{[decimal]0};
            IntegrationCostAfterTax=$cost;NetIncome=([decimal]$row.NetIncome-$cost);
            OwnerCash=([decimal]$row.OwnerCash-$cost);
            OwnerMargin=([decimal]$row.OwnerCash-$cost)/[decimal]$row.Revenue;
            PV=([decimal]$row.OwnerCash-$cost)/[decimal]$row.DiscountFactor
        }
    }
}
$baseEquity=$baseWeighted*$cmpShares
$fundamentalyticsImpliedShares=[decimal]8100/[decimal]11.02
$fundamentalyticsShareValue=$baseEquity/$fundamentalyticsImpliedShares

# D.A. Davidson's disclosed shorthand: 12x FY30 EBITDA, 3x leverage and a
# 10% present-value rate. Four whole annual discount periods are used because
# the exact report date convention is unavailable.
$daEbitda=[decimal]4500
$daExitEquity=([decimal]12-[decimal]3)*$daEbitda
$daDf=Get-DiscountFactor ([decimal]0.10) 4
$daValueOurShares=($daExitEquity/$daDf)/$cmpShares
$daValueCoverShares=($daExitEquity/$daDf)/$coverShares
$daImpliedSharesAt20=($daExitEquity/$daDf)/[decimal]20

$bridgeRows=@(
    [pscustomobject]@{OutsideMethod='Fundamentalytics growth DCF';Convention='Discount rate 8.50% only';Value=(Get-WeightedRateValue ([decimal]0.085));Effect=(Get-WeightedRateValue ([decimal]0.085))-$baseWeighted},
    [pscustomobject]@{OutsideMethod='Fundamentalytics growth DCF';Convention='Five-year explicit horizon only';Value=$weightedFiveYear;Effect=$weightedFiveYear-$baseWeighted},
    [pscustomobject]@{OutsideMethod='Fundamentalytics blended';Convention='Implied 735.027m share count only';Value=$fundamentalyticsShareValue;Effect=$fundamentalyticsShareValue-$baseWeighted},
    [pscustomobject]@{OutsideMethod='D.A. Davidson exit multiple';Convention='Discount rate 10.00% only';Value=(Get-WeightedRateValue ([decimal]0.10));Effect=(Get-WeightedRateValue ([decimal]0.10))-$baseWeighted},
    [pscustomobject]@{OutsideMethod='D.A. Davidson exit multiple';Convention='Four-year explicit horizon only';Value=$weightedFourYear;Effect=$weightedFourYear-$baseWeighted},
    [pscustomobject]@{OutsideMethod='D.A. Davidson exit multiple';Convention='12x P10 EBITDA, fixed filed debt';Value=$weightedExitP10FixedDebt;Effect=$weightedExitP10FixedDebt-$baseWeighted},
    [pscustomobject]@{OutsideMethod='D.A. Davidson full shorthand';Convention='12x FY30E EBITDA, 3x leverage, 10%, 4 years, model shares';Value=$daValueOurShares;Effect=$daValueOurShares-$baseWeighted},
    [pscustomobject]@{OutsideMethod='D.A. Davidson applied to model paths';Convention='P4 horizon, 12x EBITDA, 3x leverage, 10%';Value=$weightedExitP4ThreeX;Effect=$weightedExitP4ThreeX-$baseWeighted}
)

$periodCompare | Export-Csv -NoTypeInformation '.\compare_periods.csv'
$calendarRows | Export-Csv -NoTypeInformation '.\compare_consensus.csv'
$bridgeRows | Export-Csv -NoTypeInformation '.\compare_bridge.csv'
$correctedOutcomeRows | Export-Csv -NoTypeInformation '.\compare_values.csv'
$compareScheduleRows | Export-Csv -NoTypeInformation '.\compare_schedule.csv'

"known_decimal=$known"
"base_weighted=$baseWeighted"
$periodCompare | Format-Table -AutoSize
$calendarRows | Format-Table -AutoSize
$bridgeRows | Format-Table -AutoSize
"DA_value_our_shares=$daValueOurShares"
"DA_value_cover_shares=$daValueCoverShares"
"DA_implied_shares_at_20=$daImpliedSharesAt20"
"Fundamentalytics_implied_shares=$fundamentalyticsImpliedShares"
