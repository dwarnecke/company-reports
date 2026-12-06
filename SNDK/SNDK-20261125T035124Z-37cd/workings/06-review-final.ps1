# Independent final review of the outcomes changed or added in Refute.
# USD millions except per-share amounts. Decimal arithmetic only.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs ------------------------------------
[decimal]$treasury = 0.0491
[decimal]$erp = 0.0441
[decimal]$r = $treasury + $erp
[decimal]$g = ([decimal]1.02 * [decimal]1.02) - [decimal]1.0
[decimal]$shares = 1208.0
[decimal]$excessAssets = 5495.0
[decimal]$openingNOWC = 6918.0
[decimal]$openingPPE = 705.0
[decimal]$openingFV = 827.0
[decimal]$goodwill = 4995.0
[decimal]$otherNCA = 1370.0
[decimal]$otherLTL = 381.0
[decimal]$minimumCash = 2000.0
[decimal]$moatR = 0.1200
[decimal]$moatSpread = $moatR - $r
[decimal[]]$taxRates = 0.143,0.16,0.18,0.20,0.21,0.21,0.21,0.21,0.21,0.21

function D([string]$text) {
    return [decimal]::Parse($text,[Globalization.CultureInfo]::InvariantCulture)
}
function A([string]$text) {
    [string[]]$parts = $text.Split(',')
    [decimal[]]$values = New-Object decimal[] $parts.Count
    for ($i=0; $i -lt $parts.Count; $i++) { $values[$i] = D $parts[$i] }
    return ,$values
}
function Clone-Decimals([decimal[]]$source) {
    [decimal[]]$copy = New-Object decimal[] $source.Count
    for ($i=0; $i -lt $source.Count; $i++) { $copy[$i] = $source[$i] }
    return ,$copy
}

$reviewCases = @(
    [pscustomobject]@{
        ID='O1'; Name='Contracted Durability'; PreFade=4; HasMoat=$true
        P1=(A '27500,24000,1800')
        DCG=(A '0.18,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.045')
        EG=(A '0.08,0.07,0.06,0.05,0.04,0.04,0.04,0.04,0.04')
        CG=(A '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02')
        GM=(A '0.83,0.80,0.75,0.68,0.62,0.58,0.55,0.53,0.52,0.51')
        RD=(A '0.035,0.038,0.042,0.047,0.052,0.057,0.060,0.063,0.066,0.070')
        SGA=(A '0.020,0.021,0.022,0.024,0.025,0.026,0.027,0.028,0.029,0.030')
        DSO=(A '54,54,54,55,55,56,56,57,58,60')
        DIO=(A '150,150,150,150,145,145,145,140,140,140')
        DPO=(A '70,70,70,70,68,68,68,65,65,65')
        OCL=(A '0.090,0.085,0.080,0.070,0.060,0.055,0.050,0.047,0.045,0.045')
        Capex=(A '0.007,0.008,0.009,0.009,0.008,0.008,0.007,0.007,0.007,0.007')
        Dep=(A '0.005,0.0055,0.006,0.0065,0.007,0.007,0.007,0.007,0.007,0.007')
        Other=(A '0.015,0.015,0.014,0.013,0.012,0.011,0.010,0.009,0.008,0.008')
    },
    [pscustomobject]@{
        ID='O3'; Name='Contract Fracture'; PreFade=6; HasMoat=$false
        P1=(A '16000,14000,1400')
        DCG=(A '-0.30,-0.10,0.10,0.08,0.07,0.06,0.055,0.05,0.045')
        EG=(A '-0.35,-0.10,0.08,0.06,0.05,0.05,0.045,0.04,0.04')
        CG=(A '-0.20,-0.05,0.04,0.03,0.03,0.03,0.03,0.03,0.03')
        GM=(A '0.68,0.05,0.12,0.25,0.30,0.31,0.30,0.29,0.28,0.28')
        RD=(A '0.050,0.120,0.130,0.120,0.110,0.110,0.110,0.115,0.120,0.120')
        SGA=(A '0.030,0.080,0.070,0.060,0.055,0.055,0.055,0.057,0.060,0.060')
        DSO=(A '58,70,65,62,60,60,60,60,60,60')
        DIO=(A '180,250,220,180,160,155,150,150,150,150')
        DPO=(A '55,40,45,50,55,55,58,60,60,60')
        OCL=(A '0.080,0.030,0.030,0.035,0.040,0.040,0.040,0.040,0.040,0.040')
        Capex=(A '0.006,0.006,0.007,0.008,0.008,0.008,0.007,0.007,0.007,0.007')
        Dep=(A '0.005,0.006,0.007,0.008,0.008,0.008,0.007,0.007,0.007,0.007')
        Other=(A '0.020,0.030,0.020,0.015,0.012,0.010,0.008,0.007,0.006,0.005')
    },
    [pscustomobject]@{
        ID='O4'; Name='Technology Displacement'; PreFade=7; HasMoat=$false
        P1=(A '20000,18000,1600')
        DCG=(A '-0.25,-0.10,0.05,0.06,0.06,0.055,0.05,0.045,0.04')
        EG=(A '-0.10,-0.05,0.04,0.05,0.05,0.045,0.04,0.04,0.04')
        CG=(A '-0.10,0.00,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        GM=(A '0.74,0.30,0.22,0.25,0.28,0.29,0.29,0.28,0.27,0.27')
        RD=(A '0.050,0.120,0.150,0.150,0.140,0.140,0.140,0.140,0.140,0.140')
        SGA=(A '0.025,0.060,0.070,0.070,0.065,0.065,0.065,0.065,0.060,0.060')
        DSO=(A '55,60,60,58,58,58,58,58,60,60')
        DIO=(A '170,220,250,230,200,180,170,160,155,150')
        DPO=(A '60,45,40,45,50,52,55,55,55,55')
        OCL=(A '0.090,0.050,0.040,0.040,0.040,0.040,0.040,0.040,0.040,0.040')
        Capex=(A '0.008,0.012,0.015,0.015,0.012,0.010,0.009,0.008,0.008,0.008')
        Dep=(A '0.005,0.006,0.008,0.010,0.010,0.010,0.009,0.008,0.008,0.008')
        Other=(A '0.020,0.040,0.050,0.040,0.030,0.025,0.020,0.015,0.010,0.008')
    }
)

$finalOutcomes = @(
    [pscustomobject]@{ID='O1';Name='Contracted Durability';Probability=(D '0.15');FairValue=(D '315.17')},
    [pscustomobject]@{ID='O6';Name='Market Durability';Probability=(D '0.15');FairValue=(D '293.98')},
    [pscustomobject]@{ID='O2';Name='Managed Reversion';Probability=(D '0.45');FairValue=(D '72.22')},
    [pscustomobject]@{ID='O3';Name='Contract Fracture';Probability=(D '0.15');FairValue=(D '24.61')},
    [pscustomobject]@{ID='O4';Name='Technology Displacement';Probability=(D '0.08');FairValue=(D '26.93')},
    [pscustomobject]@{ID='O5';Name='Supply Restructuring';Probability=(D '0.02');FairValue=(D '0.00')}
)

# ---------------------------- Calculation ---------------------------------
function Discount-Factors([decimal]$rate,[int]$count) {
    [decimal[]]$factors = New-Object decimal[] $count
    [decimal]$step = 1 / (1 + $rate)
    [decimal]$running = 1
    for ($i=0; $i -lt $count; $i++) {
        $running *= $step
        $factors[$i] = $running
    }
    return ,$factors
}

[decimal]$known = (D '100') / (D '1.10')
if ([math]::Abs($known-(D '90.90909090909090909090909091')) -gt (D '0.000000000000000000000001')) {
    throw 'Known decimal calculation failed.'
}

function Review-Case($case,[decimal]$rate,[bool]$holdRatios,[bool]$noMoat) {
    [decimal[]]$gm=Clone-Decimals $case.GM; [decimal[]]$rd=Clone-Decimals $case.RD
    [decimal[]]$sga=Clone-Decimals $case.SGA; [decimal[]]$dso=Clone-Decimals $case.DSO
    [decimal[]]$dio=Clone-Decimals $case.DIO; [decimal[]]$dpo=Clone-Decimals $case.DPO
    [decimal[]]$ocl=Clone-Decimals $case.OCL; [decimal[]]$capexRatio=Clone-Decimals $case.Capex
    [decimal[]]$depRatio=Clone-Decimals $case.Dep; [decimal[]]$otherRatio=Clone-Decimals $case.Other

    if ($holdRatios) {
        [int]$anchor = $case.PreFade - 1
        for ($i=$anchor+1; $i -lt 10; $i++) {
            $gm[$i]=$gm[$anchor]; $rd[$i]=$rd[$anchor]; $sga[$i]=$sga[$anchor]
            $dso[$i]=$dso[$anchor]; $dio[$i]=$dio[$anchor]; $dpo[$i]=$dpo[$anchor]
            $ocl[$i]=$ocl[$anchor]; $capexRatio[$i]=$capexRatio[$anchor]
            $depRatio[$i]=$depRatio[$anchor]
        }
    }

    [decimal[]]$df = Discount-Factors $rate 10
    [decimal]$terminalR = if ($case.HasMoat -and -not $noMoat) { $rate+$moatSpread } else { $rate }
    [decimal]$dc=$case.P1[0]; [decimal]$edge=$case.P1[1]; [decimal]$consumer=$case.P1[2]
    [decimal]$priorNOWC=$openingNOWC; [decimal]$ppe=$openingPPE; [decimal]$fv=$openingFV
    [decimal]$nol=0; [decimal]$pvExplicit=0; [decimal]$lastEbit=0; [decimal]$balanceError=0

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $dc *= 1+$case.DCG[$i-1]
            $edge *= 1+$case.EG[$i-1]
            $consumer *= 1+$case.CG[$i-1]
        }
        [decimal]$revenue=$dc+$edge+$consumer
        [decimal]$grossProfit=$revenue*$gm[$i]
        [decimal]$ebit=$grossProfit-($revenue*$rd[$i])-($revenue*$sga[$i])
        [decimal]$cashTax=0
        if ($ebit -gt 0) {
            [decimal]$nolUsed=[math]::Min($nol,$ebit)
            $nol-=$nolUsed
            $cashTax=($ebit-$nolUsed)*$taxRates[$i]
        } else { $nol += -$ebit }
        [decimal]$netIncome=$ebit-$cashTax
        [decimal]$cogs=$revenue-$grossProfit
        [decimal]$operatingCash=[math]::Max($minimumCash,$revenue*(D '0.04'))
        [decimal]$ar=$revenue*$dso[$i]/365
        [decimal]$inventory=$cogs*$dio[$i]/365
        [decimal]$otherCurrentAssets=$revenue*(D '0.013')
        [decimal]$ap=$cogs*$dpo[$i]/365
        [decimal]$otherCurrentLiabilities=$revenue*$ocl[$i]
        [decimal]$nowc=$operatingCash+$ar+$inventory+$otherCurrentAssets-$ap-$otherCurrentLiabilities
        [decimal]$workingCapitalInvestment=$nowc-$priorNOWC
        [decimal]$da=$revenue*$depRatio[$i]
        [decimal]$capex=$revenue*$capexRatio[$i]
        [decimal]$otherReinvestment=$revenue*$otherRatio[$i]
        [decimal]$ownerCashFlow=$netIncome+$da-$capex-$workingCapitalInvestment-$otherReinvestment
        $pvExplicit += $ownerCashFlow*$df[$i]

        $ppe += $capex-$da; $fv += $otherReinvestment
        [decimal]$operatingAssets=$operatingCash+$ar+$inventory+$otherCurrentAssets+$ppe+$fv+$goodwill+$otherNCA
        [decimal]$operatingLiabilities=$ap+$otherCurrentLiabilities+$otherLTL
        [decimal]$investedCapital=$operatingAssets-$operatingLiabilities
        [decimal]$error=$operatingAssets-$operatingLiabilities-$investedCapital
        if ([math]::Abs($error) -gt $balanceError) { $balanceError=[math]::Abs($error) }
        $priorNOWC=$nowc; $lastEbit=$ebit
    }

    [decimal]$p11Nopat=$lastEbit*(1+$g)*(1-(D '0.21'))
    [decimal]$p11Investment=($g/$terminalR)*$p11Nopat
    [decimal]$p11OwnerCashFlow=$p11Nopat-$p11Investment
    [decimal]$terminalValue=$p11OwnerCashFlow/($rate-$g)
    [decimal]$pvTerminal=$terminalValue*$df[9]
    [decimal]$equityValue=$pvExplicit+$pvTerminal+$excessAssets
    return [pscustomobject]@{
        PerShare=$equityValue/$shares; PVExplicit=$pvExplicit; P11NOPAT=$p11Nopat
        P11Investment=$p11Investment; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        TerminalR=$terminalR; BalanceError=$balanceError
    }
}

Write-Output ("CHECK 100/1.10={0:N12}; r={1:P4}; g={2:P4}" -f $known,$r,$g)

foreach ($case in $reviewCases) {
    $base=Review-Case $case $r $false $false
    $minus=Review-Case $case ($r-(D '0.01')) $false $false
    $plus=Review-Case $case ($r+(D '0.01')) $false $false
    $held=Review-Case $case $r $true $false
    Write-Output ("{0} base={1:N6}; explicit={2:N6}; p11_nopat={3:N6}; p11_investment={4:N6}; TV={5:N6}; pvTV={6:N6}; R={7:P4}; balance_error={8}; sens={9:N6}/{10:N6}/{11:N6}/{12:N6}" -f `
        $case.ID,$base.PerShare,$base.PVExplicit,$base.P11NOPAT,$base.P11Investment,$base.TerminalValue,$base.PVTerminal,$base.TerminalR,$base.BalanceError,$minus.PerShare,$plus.PerShare,$base.PerShare,$held.PerShare)
    if ($case.ID -eq 'O1') {
        $o6=Review-Case $case $r $false $true
        $o6Minus=Review-Case $case ($r-(D '0.01')) $false $true
        $o6Plus=Review-Case $case ($r+(D '0.01')) $false $true
        $o6Held=Review-Case $case $r $true $true
        Write-Output ("O6 base={0:N6}; explicit={1:N6}; p11_nopat={2:N6}; p11_investment={3:N6}; TV={4:N6}; pvTV={5:N6}; R={6:P4}; balance_error={7}; sens={8:N6}/{9:N6}/{10:N6}/{11:N6}" -f `
            $o6.PerShare,$o6.PVExplicit,$o6.P11NOPAT,$o6.P11Investment,$o6.TerminalValue,$o6.PVTerminal,$o6.TerminalR,$o6.BalanceError,$o6Minus.PerShare,$o6Plus.PerShare,$o6.PerShare,$o6Held.PerShare)
        [decimal]$r1Effect=(D '0.15')*($o6.PerShare-$base.PerShare)
        Write-Output ("R1 effect={0:N9}" -f $r1Effect)
    }
}

# Final-table and JSON checks use the values exactly as printed to cents.
[decimal]$probabilityTotal=0
[decimal]$printedWeighted=0
$ids=@{}
foreach ($outcome in $finalOutcomes) {
    if ([string]::IsNullOrWhiteSpace($outcome.ID) -or [string]::IsNullOrWhiteSpace($outcome.Name)) { throw 'Blank ID or name.' }
    if ($ids.ContainsKey($outcome.ID)) { throw 'Duplicate outcome ID.' }
    $ids[$outcome.ID]=$true
    $probabilityTotal += $outcome.Probability
    $printedWeighted += $outcome.Probability*$outcome.FairValue
    if ($outcome.Probability -ge (D '0.10')) {
        if (($outcome.Probability % (D '0.05')) -ne 0) { throw "Probability step failed for $($outcome.ID)." }
    } elseif (($outcome.Probability % (D '0.01')) -ne 0) { throw "Tail probability step failed for $($outcome.ID)." }
}
if ([math]::Abs($probabilityTotal-(D '1.0')) -gt (D '0.000000001')) { throw 'Probability sum failed.' }
if ([math]::Round($printedWeighted,2) -ne (D '129.72')) { throw 'Printed weighted value failed.' }

$jsonRows=@()
foreach ($outcome in $finalOutcomes) {
    $jsonRows += [ordered]@{name=$outcome.Name;probability=$outcome.Probability;fair_value=$outcome.FairValue}
}
$json=$jsonRows | ConvertTo-Json -Compress
$parsed=$json | ConvertFrom-Json
if ($parsed.Count -ne $finalOutcomes.Count) { throw 'JSON row count failed.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $keys=@($parsed[$i].PSObject.Properties.Name)
    if ($keys.Count -ne 3 -or $keys[0] -ne 'name' -or $keys[1] -ne 'probability' -or $keys[2] -ne 'fair_value') { throw 'JSON schema failed.' }
    if ($parsed[$i].name -ne $finalOutcomes[$i].Name -or [decimal]$parsed[$i].probability -ne $finalOutcomes[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $finalOutcomes[$i].FairValue) { throw 'JSON/table match failed.' }
}
Write-Output ("FINAL probability={0:N10}; printed_weighted={1:N6}; rounded={2:N2}" -f $probabilityTotal,$printedWeighted,[math]::Round($printedWeighted,2))
Write-Output ("JSON {0}" -f $json)

