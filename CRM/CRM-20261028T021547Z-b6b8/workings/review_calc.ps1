$ErrorActionPreference = 'Stop'

# Load only the model's disclosed driver arrays and constants. All review schedules,
# terminal values and effects below are rebuilt by independent functions.
. "$PSScriptRoot\model_calc.ps1" | Out-Null

function Review-Power([decimal]$rate, [int]$periods) {
    $factor = [decimal]1
    for ($i = 1; $i -le $periods; $i++) { $factor = $factor * ([decimal]1 + $rate) }
    return $factor
}

function Review-BuildPath($scenario, [decimal]$wcCoefficient) {
    $rows = @()
    $apps = [decimal]27880
    $data = [decimal]14022
    $services = [decimal]2036
    $priorRevenue = $apps + $data + $services

    for ($i = 0; $i -lt 10; $i++) {
        $appsGrowth = (([decimal]1 + $scenario.AppP[$i]) * ([decimal]1 + $scenario.AppV[$i])) - [decimal]1
        $dataGrowth = (([decimal]1 + $scenario.DataP[$i]) * ([decimal]1 + $scenario.DataV[$i])) - [decimal]1
        $servicesGrowth = (([decimal]1 + $scenario.SvcP[$i]) * ([decimal]1 + $scenario.SvcV[$i])) - [decimal]1
        $apps = $apps * ([decimal]1 + $appsGrowth)
        $data = $data * ([decimal]1 + $dataGrowth)
        $services = $services * ([decimal]1 + $servicesGrowth)
        $revenue = $apps + $data + $services
        $operatingIncome = $revenue * $scenario.OpM[$i]
        $pretax = $operatingIncome - [decimal]1825
        if ($pretax -gt 0) { $tax = $pretax * $scenario.Tax[$i] } else { $tax = [decimal]0 }
        $netIncome = $pretax - $tax
        $da = $revenue * $scenario.DAPct[$i]
        $capex = $revenue * $scenario.CapexPct[$i]
        $workingCapital = ($revenue - $priorRevenue) * $wcCoefficient
        $otherReinvestment = [decimal]0
        if ($i -eq 0) { $otherReinvestment = [decimal]5660 }
        if ($scenario.Id -eq 'O3' -and $i -ge 1) { $otherReinvestment = $revenue * [decimal]0.05 }
        $ownerCash = $netIncome + $da - $capex - $workingCapital - $otherReinvestment
        $valuedCash = $ownerCash
        if ($scenario.DefaultAt -gt 0 -and ($i + 1) -ge $scenario.DefaultAt) { $valuedCash = [decimal]0 }

        $rows += [ordered]@{
            T = $i + 1; Date = $dates[$i]; Apps = $apps; Data = $data; Services = $services
            Revenue = $revenue; OperatingIncome = $operatingIncome; NetIncome = $netIncome
            DA = $da; Capex = $capex; WorkingCapital = $workingCapital
            OtherReinvestment = $otherReinvestment; OwnerCash = $ownerCash; ValuedCash = $valuedCash
        }
        $priorRevenue = $revenue
    }
    return $rows
}

function Review-Value(
    $scenario,
    $rows,
    [decimal]$rate,
    [decimal]$shareCount,
    [decimal]$assets,
    [decimal]$wcCoefficient,
    [string]$terminalRule
) {
    $pvFlows = [decimal]0
    foreach ($row in $rows) { $pvFlows += $row.ValuedCash / (Review-Power $rate $row.T) }

    $terminalRevenue = [decimal]0
    $terminalNopat = [decimal]0
    $terminalReinvestment = [decimal]0
    $terminalOwnerCash = [decimal]0
    $terminalValue = [decimal]0
    if ($scenario.DefaultAt -eq 0) {
        $last = $rows[9]
        $terminalRevenue = $last.Revenue * ([decimal]1 + $scenario.TerminalG)
        $terminalOperatingIncome = $terminalRevenue * $scenario.OpM[9]
        $terminalPretax = $terminalOperatingIncome - [decimal]1825
        if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $scenario.Tax[9] } else { $terminalTax = [decimal]0 }
        $terminalNetIncome = $terminalPretax - $terminalTax
        $terminalNopat = $terminalOperatingIncome * ([decimal]1 - $scenario.Tax[9])
        $terminalDA = $terminalRevenue * $scenario.DAPct[9]
        $terminalCapex = $terminalRevenue * $scenario.CapexPct[9]
        $terminalWorkingCapital = ($terminalRevenue - $last.Revenue) * $wcCoefficient
        $terminalOther = [decimal]0
        if ($scenario.Id -eq 'O3') { $terminalOther = $terminalRevenue * [decimal]0.05 }
        $terminalReinvestment = $terminalCapex - $terminalDA + $terminalWorkingCapital + $terminalOther

        if ($terminalRule -eq 'Corrected') {
            if (($scenario.Id -eq 'O1' -or $scenario.Id -eq 'O2') -and $terminalReinvestment -lt 0) { $terminalReinvestment = [decimal]0 }
            if ($scenario.Id -eq 'O3') { $terminalReinvestment = ($scenario.TerminalG / $rate) * $terminalNopat }
            if ($scenario.Id -eq 'O4') { $terminalReinvestment = [decimal]0 }
        }

        $terminalOwnerCash = $terminalNetIncome - $terminalReinvestment
        $terminalValue = $terminalOwnerCash / ($rate - $scenario.TerminalG)
    }

    $pvTerminal = $terminalValue / (Review-Power $rate 10)
    $equity = $pvFlows + $pvTerminal + $assets
    $unfloored = $equity
    if ($equity -lt 0) { $equity = [decimal]0 }
    return [ordered]@{
        PVFlows = $pvFlows; TerminalRevenue = $terminalRevenue; TerminalNopat = $terminalNopat
        TerminalReinvestment = $terminalReinvestment; TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue; PVTerminal = $pvTerminal; Assets = $assets
        UnflooredEquity = $unfloored; Equity = $equity; PerShare = $equity / $shareCount
    }
}

'KNOWN DECIMAL TEST=' + ([decimal]1.2 + [decimal]3.4)

# Rebuild the baseline items changed in refute.
$ttmRevenue = [decimal]41525 + [decimal]22478 - [decimal]20065
$ttmNetIncome = [decimal]7457 + [decimal]5633 - [decimal]3428
$ttmDA = [decimal]3631 + [decimal]1951 - [decimal]1660
$ttmContractAmortization = [decimal]2197 + [decimal]1173 - [decimal]1089
$ttmCapex = [decimal]594 + [decimal]316 - [decimal]314
$ttmRawWorkingCapital = [decimal]781 + [decimal]-621 - [decimal]625
$ttmCorrectedWorkingCapital = $ttmRawWorkingCapital - $ttmContractAmortization
$ttmInvestmentGain = [decimal]1017 + [decimal]3171 - [decimal]-57
$ttmNormalizedNetIncome = $ttmNetIncome - $ttmInvestmentGain * ([decimal]1 - [decimal]0.235)
$ttmOwnerCash = $ttmNormalizedNetIncome + $ttmDA - $ttmCapex - $ttmCorrectedWorkingCapital
'BASELINE revenue=' + $ttmRevenue + '; NI=' + $ttmNetIncome + '; D&A=' + $ttmDA + '; contract amort=' + $ttmContractAmortization + '; capex=' + $ttmCapex
'BASELINE raw WC=' + $ttmRawWorkingCapital + '; corrected WC=' + $ttmCorrectedWorkingCapital + '; normalized NI=' + $ttmNormalizedNetIncome + '; owner cash=' + $ttmOwnerCash + '; margin=' + ($ttmOwnerCash / $ttmRevenue)

$rawWcHistory = @([decimal]1658,[decimal]2069,[decimal]2850,[decimal]1981,[decimal]781)
$amortHistory = @([decimal]1348,[decimal]1668,[decimal]1925,[decimal]2095,[decimal]2197)
$revenueIncrease = @([decimal]5240,[decimal]4860,[decimal]3505,[decimal]3038,[decimal]3630)
$ratios = @()
for ($i = 0; $i -lt 5; $i++) { $ratios += ($rawWcHistory[$i] - $amortHistory[$i]) / $revenueIncrease[$i] }
$sortedRatios = $ratios | Sort-Object
'WC MEDIAN=' + $sortedRatios[2]

$review = @()
$weightedOriginal = [decimal]0
$weightedFinal = [decimal]0
$probabilityTotal = [decimal]0
foreach ($scenario in $scenarios) {
    $originalPath = Review-BuildPath $scenario $scenario.WcCoeff
    $originalValue = Review-Value $scenario $originalPath ([decimal]0.0919) ([decimal]824) ([decimal]14763) $scenario.WcCoeff 'Original'

    $correctedPath = Review-BuildPath $scenario ([decimal]0.06)
    $wcOnlyValue = Review-Value $scenario $correctedPath ([decimal]0.0919) ([decimal]824) ([decimal]14763) ([decimal]0.06) 'Original'
    $terminalCorrectedValue = Review-Value $scenario $correctedPath ([decimal]0.0919) ([decimal]824) ([decimal]14763) ([decimal]0.06) 'Corrected'
    $finalAssets = [decimal]14763
    if ($scenario.Id -eq 'O5') { $finalAssets = [decimal]0 }
    $finalValue = Review-Value $scenario $correctedPath ([decimal]0.0919) ([decimal]824) $finalAssets ([decimal]0.06) 'Corrected'

    $review += [ordered]@{
        Scenario = $scenario; Path = $correctedPath; Original = $originalValue
        WCOnly = $wcOnlyValue; TerminalCorrected = $terminalCorrectedValue; Final = $finalValue
    }
    $weightedOriginal += $scenario.Prob * $originalValue.PerShare
    $weightedFinal += $scenario.Prob * $finalValue.PerShare
    $probabilityTotal += $scenario.Prob
}

'RECOMPUTED OUTCOMES AND SEQUENTIAL EFFECTS'
foreach ($item in $review) {
    $s = $item.Scenario
    $wcEffect = $item.WCOnly.PerShare - $item.Original.PerShare
    $terminalEffect = $item.TerminalCorrected.PerShare - $item.WCOnly.PerShare
    $assetEffect = $item.Final.PerShare - $item.TerminalCorrected.PerShare
    '{0}|original={1}|wc={2}|terminal={3}|final={4}|wc effect={5}|terminal effect={6}|asset effect={7}|PV flows={8}|TV={9}|PV TV={10}|assets={11}|equity={12}|terminal reinvest={13}|terminal owner cash={14}' -f $s.Id,$item.Original.PerShare,$item.WCOnly.PerShare,$item.TerminalCorrected.PerShare,$item.Final.PerShare,$wcEffect,$terminalEffect,$assetEffect,$item.Final.PVFlows,$item.Final.TerminalValue,$item.Final.PVTerminal,$item.Final.Assets,$item.Final.Equity,$item.Final.TerminalReinvestment,$item.Final.TerminalOwnerCash
}
'PROBABILITY TOTAL=' + $probabilityTotal
'WEIGHTED ORIGINAL=' + $weightedOriginal
'WEIGHTED FINAL=' + $weightedFinal

# Check the weighted value again from the outcome-table values rounded to cents.
$roundedWeighted = [decimal]0
$roundedValues = @([decimal]353.48,[decimal]196.25,[decimal]156.29,[decimal]72.11,[decimal]8.18)
for ($i = 0; $i -lt $scenarios.Count; $i++) { $roundedWeighted += $scenarios[$i].Prob * $roundedValues[$i] }
'WEIGHTED FROM CENT-ROUNDED TABLE=' + $roundedWeighted

'CORRECTED WC / OWNER-CASH SCHEDULES'
foreach ($item in $review) {
    $parts = @()
    foreach ($row in $item.Path) { $parts += ('P' + $row.T + ':' + $row.Date + ':' + $row.WorkingCapital + '/' + $row.OwnerCash + '/' + $row.ValuedCash) }
    $item.Scenario.Id + ' ' + ($parts -join ';')
}

# Partition tests on the representative paths. Ordered precedence makes the flags exclusive.
'PARTITION TESTS'
foreach ($item in $review) {
    $s = $item.Scenario
    $path = $item.Path
    $o5 = 0
    if ($s.DefaultAt -gt 0) { $o5 = 1 }
    $o1 = 1
    foreach ($index in @(7,8,9)) {
        if ($s.AgentShare[$index] -lt [decimal]0.20 -or $s.AcqAdjG[$index] -lt [decimal]0.07 -or $s.Attrition[$index] -gt [decimal]0.10) { $o1 = 0 }
    }
    $o3 = 0
    if ($s.Id -eq 'O3') {
        $lateOrganic = [decimal]0
        for ($i = 5; $i -lt 10; $i++) { $lateOrganic += $s.AcqAdjG[$i] }
        $lateOrganic = $lateOrganic / [decimal]5
        $minimumFiveYearAcquisitionRatio = [decimal]1
        for ($start = 0; $start -le 5; $start++) {
            $cash = [decimal]0
            $revenue = [decimal]0
            for ($i = $start; $i -lt ($start + 5); $i++) { $cash += $path[$i].OtherReinvestment; $revenue += $path[$i].Revenue }
            $ratio = $cash / $revenue
            if ($ratio -lt $minimumFiveYearAcquisitionRatio) { $minimumFiveYearAcquisitionRatio = $ratio }
        }
        if ($minimumFiveYearAcquisitionRatio -ge [decimal]0.05 -and $lateOrganic -le [decimal]0.05) { $o3 = 1 }
    }
    $o4 = 0
    $subscriptionP7 = $path[6].Apps + $path[6].Data
    $subscriptionP10 = $path[9].Apps + $path[9].Data
    if ($subscriptionP10 -lt $subscriptionP7 -and $s.Attrition[9] -gt [decimal]0.12) { $o4 = 1 }
    $assigned = 'O2'
    if ($o5 -eq 1) { $assigned = 'O5' }
    elseif ($o1 -eq 1) { $assigned = 'O1' }
    elseif ($o3 -eq 1) { $assigned = 'O3' }
    elseif ($o4 -eq 1) { $assigned = 'O4' }
    $s.Id + '|O5=' + $o5 + '|O1=' + $o1 + '|O3=' + $o3 + '|O4=' + $o4 + '|assigned=' + $assigned
}
