$ErrorActionPreference = 'Stop'
$null = . .\refute-calcs.ps1

# USD millions except per-share values and ratios.
$known = [decimal]100 / ([decimal]1 + [decimal]0.10)
Write-Output ("KNOWN_TEST`t{0}" -f $known)

$reviewRate = [decimal]0.0918
$reviewShares = [decimal]24242
$reviewExcess = [decimal]96892
$reviewInterest = [decimal]1477.425
$reviewStartNwc = [decimal]56024
$periodNames = @('P1','P2','P3','P4','P5','P6','P7','P8','P9','P10')
$periodDates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')
$finalProbabilities = @{O1=[decimal]0.35;O2=[decimal]0.33;O3=[decimal]0.16;O4=[decimal]0.15;O5=[decimal]0.01}
$compareValues = @{O1=[decimal]278.43613633483751215787632537;O2=[decimal]150.05349829893158458625470116;O3=[decimal]49.197829064949382972084111818;O4=[decimal]22.907427160579279583806708254;O5=[decimal]0}
$reviewResults = @{}

function Invoke-ReviewOutcome {
    param($o)
    $previousNwc = $reviewStartNwc
    $factor = [decimal]1
    $pvExplicit = [decimal]0
    $netIncome = @()
    $ownerCash = @()
    $discountFactors = @()
    $presentValues = @()
    $nwcBalances = @()
    $daValues = @()
    $capexValues = @()
    $wcInvestments = @()
    $otherValues = @()

    for ($i=0; $i -lt 10; $i++) {
        $revenue = [decimal]$o.Revenue[$i]
        $ebit = $revenue * ([decimal]$o.Gm[$i] - [decimal]$o.Opex[$i]) - [decimal]$o.Charge[$i]
        $ni = ($ebit - $reviewInterest) * ([decimal]1 - [decimal]$o.Tax[$i])
        $capex = $revenue * [decimal]$o.Capex[$i]
        $da = $revenue * [decimal]$o.Da[$i]
        $nwc = $revenue * [decimal]$o.Nwc[$i]
        $wcInvestment = $nwc - $previousNwc
        $other = $revenue * [decimal]$o.Other[$i]
        $fcfe = $ni + $da - $capex - $wcInvestment - $other
        $factor = $factor * ([decimal]1 + $reviewRate)
        $pv = $fcfe / $factor
        $pvExplicit = $pvExplicit + $pv
        $netIncome += $ni
        $ownerCash += $fcfe
        $discountFactors += $factor
        $presentValues += $pv
        $nwcBalances += $nwc
        $daValues += $da
        $capexValues += $capex
        $wcInvestments += $wcInvestment
        $otherValues += $other
        $previousNwc = $nwc
    }

    $rev11 = [decimal]$o.Revenue[9] * ([decimal]1 + [decimal]$o.G)
    $ebit11 = $rev11 * ([decimal]$o.Gm[9] - [decimal]$o.Opex[9])
    $ni11 = ($ebit11 - $reviewInterest) * ([decimal]1 - [decimal]$o.Tax[9])
    $capex11 = $rev11 * [decimal]$o.Capex[9]
    $da11 = $rev11 * [decimal]$o.Da[9]
    $nwc11 = $rev11 * [decimal]$o.Nwc[9]
    $wc11 = $nwc11 - $nwcBalances[9]
    $other11 = $rev11 * [decimal]$o.Other[9]
    $fcfe11 = $ni11 + $da11 - $capex11 - $wc11 - $other11
    $terminalValue = $fcfe11 / ($reviewRate - [decimal]$o.G)
    $pvTerminal = $terminalValue / $factor
    $equity = $pvExplicit + $pvTerminal + $reviewExcess
    $perShare = $equity / $reviewShares
    return @{
        NetIncome=$netIncome; OwnerCash=$ownerCash; DiscountFactors=$discountFactors; PresentValues=$presentValues
        Da=$daValues; Capex=$capexValues; WcInvestment=$wcInvestments; Other=$otherValues
        PvExplicit=$pvExplicit; Rev11=$rev11; Ni11=$ni11; Fcfe11=$fcfe11; TerminalValue=$terminalValue
        PvTerminal=$pvTerminal; Equity=$equity; PerShare=$perShare
    }
}

foreach ($o in $outcomes) {
    $result = Invoke-ReviewOutcome $o
    $reviewResults[$o.Id] = $result
    Write-Output ("SUMMARY`t{0}`tReview={1}`tCompare={2}`tDifference={3}`tPVExplicit={4}`tPVTerminal={5}`tEquity={6}`tFCFE11={7}" -f $o.Id,$result.PerShare,$compareValues[$o.Id],($result.PerShare-$compareValues[$o.Id]),$result.PvExplicit,$result.PvTerminal,$result.Equity,$result.Fcfe11)
    for ($i=0; $i -lt 10; $i++) {
        Write-Output ("SCHEDULE`t{0}`t{1}`t{2}`tRevenue={3}`tNI={4}`tDA={5}`tCapex={6}`tWC={7}`tOther={8}`tOwnerCash={9}`tDF={10}`tPV={11}" -f $o.Id,$periodNames[$i],$periodDates[$i],[decimal]$o.Revenue[$i],$result.NetIncome[$i],$result.Da[$i],$result.Capex[$i],$result.WcInvestment[$i],$result.Other[$i],$result.OwnerCash[$i],$result.DiscountFactors[$i],$result.PresentValues[$i])
    }
    Write-Output ("TERMINAL`t{0}`tRev11={1}`tNI11={2}`tFCFE11={3}`tTV={4}`tPVTerminal={5}" -f $o.Id,$result.Rev11,$result.Ni11,$result.Fcfe11,$result.TerminalValue,$result.PvTerminal)
}

# O5 recovery check; common floor binds.
$o5EventDeficit = [decimal]96892 + [decimal]179789 * [decimal]0.30 - [decimal]91288 - [decimal]105000 - [decimal]279000 * [decimal]0.10
$o5Pv = $o5EventDeficit / ([decimal]1 + $reviewRate)
$o5PerShareUnfloored = $o5Pv / $reviewShares
$reviewResults['O5'] = @{PerShare=[decimal]0}
Write-Output ("SUMMARY`tO5`tEventDeficit={0}`tUnflooredPV={1}`tUnflooredPS={2}`tReview=0`tCompare=0`tDifference=0" -f $o5EventDeficit,$o5Pv,$o5PerShareUnfloored)

$probabilitySum = [decimal]0
$weightedExact = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $probabilitySum = $probabilitySum + $finalProbabilities[$id]
    $weightedExact = $weightedExact + $finalProbabilities[$id] * [decimal]$reviewResults[$id].PerShare
}

# Recompute from the displayed table values, not hidden precision.
$displayValues = @{O1=[decimal]278.44;O2=[decimal]150.05;O3=[decimal]49.20;O4=[decimal]22.91;O5=[decimal]0.00}
$weightedDisplayed = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $weightedDisplayed = $weightedDisplayed + $finalProbabilities[$id] * $displayValues[$id]
}
Write-Output ("FINAL`tProbabilitySum={0}`tWeightedExact={1}`tWeightedDisplayed={2}`tExactMinusDisplayed={3}" -f $probabilitySum,$weightedExact,$weightedDisplayed,($weightedExact-$weightedDisplayed))
