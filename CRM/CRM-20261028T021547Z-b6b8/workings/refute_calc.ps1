$ErrorActionPreference = 'Stop'

# Independent arithmetic audit of the stated model inputs. Monetary values are USD millions.
# Loading the prior file supplies only the disclosed driver arrays and constants; its printed
# schedules are discarded. Every schedule and value below is recalculated by separate functions.
. "$PSScriptRoot\model_calc.ps1" | Out-Null

function Pow-Factor([decimal]$rate, [int]$periods) {
    $factor = [decimal]1
    for ($n = 1; $n -le $periods; $n++) { $factor = $factor * ([decimal]1 + $rate) }
    return $factor
}

function Rebuild-Path($scenario, [decimal]$wcCoefficient, [decimal]$annualInterest) {
    $path = @()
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
        $pretaxIncome = $operatingIncome - $annualInterest
        if ($pretaxIncome -gt 0) { $tax = $pretaxIncome * $scenario.Tax[$i] } else { $tax = [decimal]0 }
        $netIncome = $pretaxIncome - $tax
        $da = $revenue * $scenario.DAPct[$i]
        $capex = $revenue * $scenario.CapexPct[$i]
        $workingCapital = ($revenue - $priorRevenue) * $wcCoefficient
        $otherReinvestment = [decimal]0
        if ($i -eq 0) { $otherReinvestment = [decimal]5660 }
        if ($scenario.Id -eq 'O3' -and $i -ge 1) { $otherReinvestment = $revenue * [decimal]0.05 }
        $ownerCash = $netIncome + $da - $capex - $workingCapital - $otherReinvestment
        $valuedCash = $ownerCash
        if ($scenario.DefaultAt -gt 0 -and ($i + 1) -ge $scenario.DefaultAt) { $valuedCash = [decimal]0 }

        $path += [ordered]@{
            T = $i + 1; Revenue = $revenue; OperatingIncome = $operatingIncome
            TaxRate = $scenario.Tax[$i]; NetIncome = $netIncome; DA = $da; Capex = $capex
            WorkingCapital = $workingCapital; OtherReinvestment = $otherReinvestment
            OwnerCash = $ownerCash; ValuedCash = $valuedCash
        }
        $priorRevenue = $revenue
    }
    return $path
}

function Revalue-Path(
    $scenario,
    $path,
    [decimal]$rate,
    [decimal]$assets,
    [decimal]$shareCount,
    [decimal]$wcCoefficient,
    [decimal]$annualInterest,
    [string]$terminalRule
) {
    $pvFlows = [decimal]0
    foreach ($row in $path) { $pvFlows += $row.ValuedCash / (Pow-Factor $rate $row.T) }

    $terminalValue = [decimal]0
    $terminalOwnerCash = [decimal]0
    $terminalReinvestment = [decimal]0
    if ($scenario.DefaultAt -eq 0) {
        $last = $path[9]
        $terminalRevenue = $last.Revenue * ([decimal]1 + $scenario.TerminalG)
        $terminalOperatingIncome = $terminalRevenue * $scenario.OpM[9]
        $terminalPretax = $terminalOperatingIncome - $annualInterest
        if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $scenario.Tax[9] } else { $terminalTax = [decimal]0 }
        $terminalNetIncome = $terminalPretax - $terminalTax
        $terminalNopat = $terminalOperatingIncome * ([decimal]1 - $scenario.Tax[9])

        $terminalDA = $terminalRevenue * $scenario.DAPct[9]
        $terminalCapex = $terminalRevenue * $scenario.CapexPct[9]
        $terminalWorkingCapital = ($terminalRevenue - $last.Revenue) * $wcCoefficient
        $terminalOther = [decimal]0
        if ($scenario.Id -eq 'O3') { $terminalOther = $terminalRevenue * [decimal]0.05 }
        $terminalReinvestment = $terminalCapex - $terminalDA + $terminalWorkingCapital + $terminalOther

        if ($terminalRule -eq 'O3AtHurdle' -and $scenario.Id -eq 'O3') {
            $terminalReinvestment = ($scenario.TerminalG / $rate) * $terminalNopat
        }
        if ($terminalRule -eq 'NoPerpetualRunoff' -and $scenario.Id -eq 'O4') {
            $terminalReinvestment = [decimal]0
        }
        if ($terminalRule -eq 'AppliedCorrections') {
            if (($scenario.Id -eq 'O1' -or $scenario.Id -eq 'O2') -and $terminalReinvestment -lt 0) { $terminalReinvestment = [decimal]0 }
            if ($scenario.Id -eq 'O3') { $terminalReinvestment = ($scenario.TerminalG / $rate) * $terminalNopat }
            if ($scenario.Id -eq 'O4') { $terminalReinvestment = [decimal]0 }
        }
        if ($terminalRule -eq 'AllTerminalAtHistorical' -and ($scenario.Id -eq 'O1' -or $scenario.Id -eq 'O2')) {
            $terminalReinvestment = ($scenario.TerminalG / [decimal]0.1558) * $terminalNopat
        }

        $terminalOwnerCash = $terminalNetIncome - $terminalReinvestment
        $terminalValue = $terminalOwnerCash / ($rate - $scenario.TerminalG)
    }

    $equity = $pvFlows + ($terminalValue / (Pow-Factor $rate 10)) + $assets
    if ($equity -lt 0) { $equity = [decimal]0 }
    return [ordered]@{
        PVFlows = $pvFlows; TerminalOwnerCash = $terminalOwnerCash; TerminalValue = $terminalValue
        TerminalReinvestment = $terminalReinvestment; Equity = $equity; PerShare = $equity / $shareCount
    }
}

'KNOWN DECIMAL TEST: ' + (([decimal]1.2 + [decimal]3.4).ToString('0.0'))

# TTM reconstruction: FY2026 + six months FY2027 - six months FY2026.
$ttmRevenue = [decimal]41525 + [decimal]22478 - [decimal]20065
$ttmNetIncome = [decimal]7457 + [decimal]5633 - [decimal]3428
$ttmDA = [decimal]3631 + [decimal]1951 - [decimal]1660
$ttmContractAmort = [decimal]2197 + [decimal]1173 - [decimal]1089
$ttmCapex = [decimal]594 + [decimal]316 - [decimal]314
$ttmRawWC = [decimal]-465
$ttmNetWC = $ttmRawWC - $ttmContractAmort
$ttmGain = [decimal]1017 + [decimal]3171 - [decimal]-57
$ttmNormalizedNI = $ttmNetIncome - $ttmGain * ([decimal]1 - [decimal]0.235)
$ttmOwnerCash = $ttmNormalizedNI + $ttmDA - $ttmCapex - $ttmNetWC

'TTM revenue=' + $ttmRevenue + '; NI=' + $ttmNetIncome + '; D&A=' + $ttmDA + '; contract-cost amortization=' + $ttmContractAmort + '; capex=' + $ttmCapex
'TTM raw WC investment=' + $ttmRawWC + '; corrected net WC investment=' + $ttmNetWC + '; normalized owner cash=' + $ttmOwnerCash

$rawWC = @([decimal]1658,[decimal]2069,[decimal]2850,[decimal]1981,[decimal]781)
$contractAmort = @([decimal]1348,[decimal]1668,[decimal]1925,[decimal]2095,[decimal]2197)
$incrementalRevenue = @([decimal]5240,[decimal]4860,[decimal]3505,[decimal]3038,[decimal]3630)
$correctedRatios = @()
for ($i = 0; $i -lt 5; $i++) {
    $net = $rawWC[$i] - $contractAmort[$i]
    $ratio = $net / $incrementalRevenue[$i]
    $correctedRatios += $ratio
    'FY' + (2022 + $i) + ' corrected WC=' + $net + '; incremental-revenue ratio=' + $ratio.ToString('P3')
}
$sortedRatios = $correctedRatios | Sort-Object
$medianWc = $sortedRatios[2]
'Five-year median corrected WC coefficient=' + $medianWc.ToString('P3') + '; applied rounded coefficient=6.000%'

$audit = @()
foreach ($scenario in $scenarios) {
    $originalPath = Rebuild-Path $scenario $scenario.WcCoeff ([decimal]1825)
    $originalAssets = [decimal]14763
    if ($scenario.Id -eq 'O5') { $originalAssets = [decimal]14763 }
    $original = Revalue-Path $scenario $originalPath ([decimal]0.0919) $originalAssets ([decimal]824) $scenario.WcCoeff ([decimal]1825) 'AsModeled'

    $wcPath = Rebuild-Path $scenario ([decimal]0.06) ([decimal]1825)
    $wcOnly = Revalue-Path $scenario $wcPath ([decimal]0.0919) ([decimal]14763) ([decimal]824) ([decimal]0.06) ([decimal]1825) 'AsModeled'

    $correctedAssets = [decimal]14763
    if ($scenario.Id -eq 'O5') { $correctedAssets = [decimal]0 }
    $corrected = Revalue-Path $scenario $wcPath ([decimal]0.0919) $correctedAssets ([decimal]824) ([decimal]0.06) ([decimal]1825) 'AppliedCorrections'

    $terminalCap = Revalue-Path $scenario $wcPath ([decimal]0.0919) $correctedAssets ([decimal]824) ([decimal]0.06) ([decimal]1825) 'AllTerminalAtHistorical'

    $audit += [ordered]@{Scenario=$scenario; Original=$original; WCOnly=$wcOnly; Corrected=$corrected; TerminalCap=$terminalCap}
}

$weightedOriginal = [decimal]0
$weightedCorrected = [decimal]0
$weightedWcEffect = [decimal]0
$weightedTerminalAppliedEffect = [decimal]0
$weightedO5Effect = [decimal]0
$weightedTerminalCap = [decimal]0

foreach ($item in $audit) {
    $p = $item.Scenario.Prob
    $weightedOriginal += $p * $item.Original.PerShare
    $weightedCorrected += $p * $item.Corrected.PerShare
    $weightedWcEffect += $p * ($item.WCOnly.PerShare - $item.Original.PerShare)
    $weightedTerminalAppliedEffect += $p * ($item.Corrected.PerShare - $item.WCOnly.PerShare)
    $weightedTerminalCap += $p * $item.TerminalCap.PerShare
}

'AUDIT VALUES'
foreach ($item in $audit) {
    $s = $item.Scenario
    $wcEffect = $item.WCOnly.PerShare - $item.Original.PerShare
    $otherEffect = $item.Corrected.PerShare - $item.WCOnly.PerShare
    $capEffect = $item.TerminalCap.PerShare - $item.Corrected.PerShare
    '{0}: modeled={1:N6}; independent={2:N6}; corrected={3:N6}; WC effect={4:N6}; applied terminal/default effect={5:N6}; historical-terminal-return sensitivity={6:N6}; corrected PV flows={7:N1}; corrected TV={8:N1}; corrected PVTV={9:N1}; corrected equity={10:N1}' -f $s.Id,$item.Original.PerShare,$item.Original.PerShare,$item.Corrected.PerShare,$wcEffect,$otherEffect,$capEffect,$item.Corrected.PVFlows,$item.Corrected.TerminalValue,($item.Corrected.TerminalValue/(Pow-Factor ([decimal]0.0919) 10)),$item.Corrected.Equity
}
'Weighted modeled=' + $weightedOriginal.ToString('N6')
'Weighted corrected=' + $weightedCorrected.ToString('N6')
'Weighted WC effect=' + $weightedWcEffect.ToString('N6')
'Weighted other applied effect=' + $weightedTerminalAppliedEffect.ToString('N6')

'CORRECTED CASH SCHEDULES (WC investment / owner cash)'
foreach ($item in $audit) {
    $scenario = $item.Scenario
    $path = Rebuild-Path $scenario ([decimal]0.06) ([decimal]1825)
    $pairs = @()
    foreach ($row in $path) { $pairs += ('P' + $row.T + '=' + $row.WorkingCapital.ToString('N1') + '/' + $row.OwnerCash.ToString('N1')) }
    $terminalReinvestment = $item.Corrected.TerminalReinvestment.ToString('N1')
    $terminalOwnerCash = $item.Corrected.TerminalOwnerCash.ToString('N1')
    $scenario.Id + ': ' + ($pairs -join '; ') + '; terminal reinvestment/owner cash=' + $terminalReinvestment + '/' + $terminalOwnerCash
}

# Joint sensitivity of findings not applied: historical 15.58% terminal return for O1/O2,
# 4.0% O1 perpetual growth, Q2 annualized interest expense of $1,892, and 827 diluted shares.
# O3/O4/O5 retain applied fixes.
$jointWeighted = [decimal]0
'JOINT NOT-APPLIED SENSITIVITY'
foreach ($scenario in $scenarios) {
    $jointPath = Rebuild-Path $scenario ([decimal]0.06) ([decimal]1892)
    $jointAssets = [decimal]14763
    if ($scenario.Id -eq 'O5') { $jointAssets = [decimal]0 }
    $rule = 'AppliedCorrections'
    if ($scenario.Id -eq 'O1' -or $scenario.Id -eq 'O2') { $rule = 'AllTerminalAtHistorical' }
    $savedTerminalGrowth = $scenario.TerminalG
    if ($scenario.Id -eq 'O1') { $scenario.TerminalG = [decimal]0.04 }
    $joint = Revalue-Path $scenario $jointPath ([decimal]0.0919) $jointAssets ([decimal]827) ([decimal]0.06) ([decimal]1892) $rule
    $scenario.TerminalG = $savedTerminalGrowth
    $jointWeighted += $scenario.Prob * $joint.PerShare
    $base = ($audit | Where-Object { $_.Scenario.Id -eq $scenario.Id }).Corrected.PerShare
    '{0}: joint={1:N6}; effect vs corrected={2:N6}' -f $scenario.Id,$joint.PerShare,($joint.PerShare-$base)
}
'Joint weighted=' + $jointWeighted.ToString('N6') + '; effect=' + ($jointWeighted-$weightedCorrected).ToString('N6')
