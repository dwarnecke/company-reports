$ErrorActionPreference = 'Stop'
# Reuse the original operating drivers. No published valuation is an input.
. (Join-Path $PSScriptRoot '03-model-dcf.ps1') | Out-Null

# Filed September and June data, USD millions, and reopened statutory inputs.
[decimal]$rate = [decimal]0.0493 + [decimal]0.0462
[decimal]$sepCash = 1936.114
[decimal]$sepAssets = 3084.876
[decimal]$sepCurrent = 79.953
[decimal]$longLease = 29.137
[decimal]$otherLong = 0.605
[decimal]$licensePrincipal = [decimal]4.607 + [decimal]55.345
[decimal]$accruedInterest = 3.974
[decimal]$cashUse = (([decimal]229.912 - [decimal]129.085) + ([decimal]64.705 - [decimal]39.177)) * 2 / 3
[decimal]$fixedAdded = (([decimal]64.705 - [decimal]39.177) - ([decimal]27.868 - [decimal]18.460)) * 2 / 3
[decimal]$decRevenue = ([decimal]32.5 - [decimal]22.285) / 3
[decimal]$ukAnnualAllowanceGbp = 5
[decimal]$usdPerEur = 1.0894
[decimal]$gbpPerEur = 0.83490
$reviewShares = ([decimal]45555575 + 220260482 - 2369528 + 189452 + 5584728) / 1000000
$septemberIC = $sepAssets - $sepCash + $cashMinimum - ($sepCurrent + $longLease + $otherLong - $licenseCurrent - $accruedInterest)
$baselineRows = @{
    'Revenue'=@(30.931,22.285,23.908); 'EBIT'=@(-199.295,-764.992,-133.841)
    'Net Income'=@(-192.561,-850.964,-139.442); 'Capex'=@(65.077,64.705,61.021)
    'D&A'=@(29.775,27.868,22.442); 'SBC'=@(0,484.699,0)
}

function Assert-Near([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label) {
    if ([math]::Abs($Actual-$Expected) -gt $Tolerance) {
        throw "Mismatch for $Label. Review $Actual, comparison $Expected."
    }
}
function Get-Discount([decimal]$R,[int]$Years) {
    [decimal]$factor=1
    for ($i=0;$i -lt $Years;$i++) { $factor *= 1 + $R }
    return $factor
}
Assert-Near (121 / (Get-Discount ([decimal]0.10) 2)) 100 0 'discount check'
$openingFinancing = $licensePrincipal + $accruedInterest
$shareL = $openingFinancing / $septemberIC
$reviewCash = $sepCash - $cashUse
$reviewExcess = $reviewCash - $cashMinimum
$allowanceUsd = $ukAnnualAllowanceGbp * $usdPerEur / $gbpPerEur
Assert-Near $reviewShares $shares 0 'shares'
Assert-Near $reviewExcess $excessAssets ([decimal]0.000000001) 'opening excess cash'
Assert-Near $shareL $leverage ([decimal]0.000000001) 'financing share'

function Get-OperatingDrivers($Plan) {
    for ($i=0;$i -lt 10;$i++) {
        $hw = [decimal]$Plan.Units[$i] * [decimal]$Plan.ASP[$i]
        $accessRev = [decimal]$Plan.Access[$i] * [decimal]$Plan.Yield[$i]
        $researchRev = [decimal]$Plan.Research[$i]
        [decimal]$softwareRev = 0
        [decimal]$softwareGM = 0
        [decimal]$misc = 0
        if ($Plan.ContainsKey('Software')) {
            $softwareRev = [decimal]$Plan.Software[$i] * [decimal]$Plan.SoftwareYield[$i]
            $softwareGM = [decimal]$Plan.SoftwareGM[$i]
        }
        if ($i -eq 0) {
            $coreDecember = $decRevenue - $q4OtherRevenue/3
            $hw = $hw * 11/12
            $accessRev = $accessRev * 11/12 + $coreDecember*$q4AccessShare
            $researchRev = $researchRev * 11/12 + $coreDecember*(1-$q4AccessShare)
            $softwareRev = $softwareRev * 11/12
            $misc = $q4OtherRevenue / 3 + $periodOne2027OtherRevenue * 11/12
        }
        if ($i -eq 1) { $misc = $periodTwoOtherRevenue }
        $rev = $hw + $accessRev + $researchRev + $softwareRev + $misc
        $gp = ($hw*[decimal]$Plan.HardwareGM[$i] + $accessRev*[decimal]$Plan.AccessGM[$i] + $researchRev*[decimal]$Plan.ResearchGM[$i] + $softwareRev*$softwareGM) / 100
        $opex = [decimal]$Plan.RD[$i] + [decimal]$Plan.Sales[$i] + [decimal]$Plan.Admin[$i]
        [pscustomobject]@{
            Sales=$rev; EBIT=$gp-$opex; Opex=$opex; Capex=[decimal]$Plan.Capex[$i]
            DA=[decimal]$Plan.DA[$i]; Other=[decimal]$Plan.Other[$i]
            Core=$rev*[decimal]$Plan.Working[$i]/100
            Cash=[math]::Max([decimal]$Plan.CashFloor[$i],$rev*$minimumCashIntensity)
        }
    }
}

function Get-CashTax([decimal]$Ebt,[decimal]$UKMix,[decimal]$Allowance,$Losses) {
    $uk = $Ebt * $UKMix
    $us = $Ebt - $uk
    if ($Ebt -lt 0) {
        $Losses.UK -= $uk
        $Losses.US -= $us*$parentEligibleFraction
        return $taxLeakage
    }
    $ukLimit = $uk*$ukLossLimit + [math]::Min($uk,$Allowance)*(1-$ukLossLimit)
    $usedUK = [math]::Min($Losses.UK,$ukLimit)
    $usedUS = [math]::Min($Losses.US,$us*$parentEligibleFraction*$usLossLimit)
    $Losses.UK -= $usedUK
    $Losses.US -= $usedUS
    return [math]::Max($taxLeakage,($uk-$usedUK)*$ukTax + ($us-$usedUS)*$domesticOtherTax)
}

function Measure-ReviewPath {
    param([string]$Id,[int]$Stage,[decimal]$Discount,[switch]$NoBorrow,[switch]$Hold)
    $plan=$scenarios[$Id]
    $rows = @(Get-OperatingDrivers $plan)
    $lossPool=@{UK=$openingLossDTA*$ukShareOfLossDTA/$ukTax;US=[decimal]0}
    $g=[decimal]$plan.G
    $taxRate = $plan.UK*$ukTax + (1-$plan.UK)*$domesticOtherTax
    [decimal]$allowance=0
    if ($Stage -ge 2) { $allowance=$allowanceUsd }
    $last=$rows[9]
    [decimal]$capexDelta=0
    if ($Stage -ge 1 -and $Id -eq 'W1' -and -not $Hold) {
        $newCapex=(($g/$rate)*$last.EBIT*(1+$g)*(1-$taxRate)-($last.Core+$last.Cash)*$g)/(1+$g)+$last.DA-$last.Other
        $capexDelta=$newCapex-$last.Capex
    }
    $debt=$openingFinancing
    $leaseNet=$operatingLeaseROU-$operatingLeaseCurrent-$longLease
    $fixed=$ppAndE+$finiteIntangibles+$fixedAdded
    $legacy=$legacyReceivable
    $coreCash=$septemberIC-$ppAndE-$finiteIntangibles-$goodwill-$leaseNet-$legacy
    $equity=$septemberIC+$fixedAdded-$debt
    $pv=[decimal]0
    for ($i=0;$i -lt 10;$i++) {
        $row=$rows[$i]
        if ($i -ge 7) {
            $row.Capex += $capexDelta*($i-6)/3
            if ($Hold) {
                $anchor=$rows[6]
                $scale=$row.Sales/$anchor.Sales
                foreach($ratio in @('EBIT','Opex','Capex','DA','Core','Cash')) { $row.$ratio=$anchor.$ratio*$scale }
            }
        }
        $collected=[decimal]$legacyCollections[$i]
        $dwc=$row.Core+$row.Cash-$coreCash-$collected
        $investment=$row.Capex+$row.Other-$row.DA+$dwc
        $pretax=$row.EBIT-$debt*$refinancingRate
        $cashTax=Get-CashTax $pretax $plan.UK $allowance $lossPool
        $ni=$pretax-$cashTax
        [decimal]$borrow=0
        if (-not $NoBorrow) { $borrow=[math]::Max(-$debt,$shareL*$investment) }
        $fcfe=$ni+$row.DA-$row.Capex-$dwc-$row.Other+$borrow
        $pv += $fcfe / (Get-Discount $Discount ($i+1))
        $fixed+=$row.Capex+$row.Other-$row.DA
        $legacy-=$collected
        $coreCash=$row.Core+$row.Cash
        $debt+=$borrow
        $equity+=$ni-$fcfe
        $coreLiab=$forecastGrossOperatingPayablesShare*$row.Sales+$forecastExpenseAccrualShare*$row.Opex
        $opLiab=$coreLiab+$operatingLeaseCurrent+$longLease
        $opAssets=$coreLiab+$coreCash+$legacy+$fixed+$goodwill+$operatingLeaseROU
        Assert-Near $opAssets ($opLiab+$debt+$equity) ([decimal]0.000000001) "$Id balance P$($i+1)"
    }
    $capitalReturn=$Discount
    if ($Stage -eq 0 -and $Id -eq 'W1') { $capitalReturn=$protectedPlatformR }
    $ebit11=$last.EBIT*(1+$g)
    $pretax11=$ebit11-$debt*$refinancingRate
    $nopat11=$ebit11*(1-$taxRate)
    $netInvestment11=($g/$capitalReturn)*$nopat11
    [decimal]$borrow11=0
    if (-not $NoBorrow) { $borrow11=[math]::Max(-$debt,$shareL*$netInvestment11) }
    $fcfe11=$pretax11-[math]::Max($taxLeakage,$pretax11*$taxRate)-$netInvestment11+$borrow11
    $terminal=$fcfe11/($Discount-$g)
    $factor10=Get-Discount $Discount 10
    $pvTerminal=$terminal/$factor10
    $finitePV=[decimal]0
    $tailYears=0
    if ($Stage -ge 3 -and $pretax11 -gt 0) {
        $ebt=$pretax11
        $factor=$factor10
        while ($lossPool.UK -gt 0 -or $lossPool.US -gt 0) {
            if ($tailYears -eq 250) { throw "Loss pool bound reached for $Id." }
            $factor *= 1+$Discount
            $full=[math]::Max($taxLeakage,$ebt*$taxRate)
            $after=Get-CashTax $ebt $plan.UK $allowance $lossPool
            $finitePV+=($full-$after)/$factor
            $ebt*=1+$g
            $tailYears++
        }
    }
    $raw=($reviewExcess+$pv+$pvTerminal+$finitePV)/$reviewShares
    [pscustomobject]@{ID=$Id;Name=$plan.Name;Prob=$plan.Probability;P1=$rows[0].Sales;Explicit=$pv;NOPAT=$nopat11;Investment=$netInvestment11;Owner11=$fcfe11;Terminal=$terminal;PvTerminal=$pvTerminal;TaxTail=$finitePV;TailYears=$tailYears;Raw=$raw;Value=[math]::Max([decimal]0,$raw)}
}

$cashAtFailure=$reviewCash
foreach ($burn in $distressAnnualCashUse) { $cashAtFailure-=[decimal]$burn }
$gross=$cashAtFailure+$distressEquipmentBasis*$distressEquipmentRecoveryRate+$distressReceivablesRecovery+$distressIPRecovery
$claims=$openingFinancing+$distressLeaseExit+$distressOtherOperatingClaims+$distressProfessionalCosts+$distressOtherContingencies
$recovery=($gross-$claims)/(Get-Discount $rate $distressAnnualCashUse.Count)/$reviewShares
$outcomes=[System.Collections.Generic.List[object]]::new()
$changeLog=[System.Collections.Generic.List[object]]::new()
$sensitivityChecks=[System.Collections.Generic.List[object]]::new()
$stepTotals=@([decimal]0,[decimal]0,[decimal]0,[decimal]0)
foreach ($entry in $scenarios.GetEnumerator()) {
    $previous=$null
    for ($stage=0;$stage -le 3;$stage++) {
        $current=Measure-ReviewPath $entry.Key $stage $rate
        $stepTotals[$stage]+=$current.Prob*$current.Value
        if ($stage -gt 0 -and $current.Value -ne $previous.Value) {
            $changeLog.Add([pscustomobject]@{ID=$entry.Key;Stage=$stage;Prob=$current.Prob;Before=$previous.Value;After=$current.Value})
        }
        $previous=$current
    }
    $outcomes.Add($current)
    '{0} | P1 {1:F6} | Explicit PV {2:F6} | P11 NOPAT {3:F6} | P11 investment {4:F6} | P11 CF {5:F6} | TV {6:F6} | TV PV {7:F6} | Tax PV {8:F6} ({9} years) | Value {10:F8}' -f $entry.Key,$current.P1,$current.Explicit,$current.NOPAT,$current.Investment,$current.Owner11,$current.Terminal,$current.PvTerminal,$current.TaxTail,$current.TailYears,$current.Value
    $less=Measure-ReviewPath $entry.Key 3 ($rate-[decimal]0.01)
    $more=Measure-ReviewPath $entry.Key 3 ($rate+[decimal]0.01)
    $noDebt=Measure-ReviewPath $entry.Key 3 $rate -NoBorrow
    $held=Measure-ReviewPath $entry.Key 3 $rate -Hold
    $sensitivityChecks.Add([pscustomobject]@{ID=$entry.Key; Values=@($less.Value,$more.Value,$noDebt.Value,$held.Value)})
    '   Sensitivities {0:F6} | {1:F6} | {2:F6} | {3:F6}' -f $less.Value,$more.Value,$noDebt.Value,$held.Value
}
$outcomes.Add([pscustomobject]@{ID='W5';Name='Capital Failure';Prob=$distressProbability;Value=$recovery})
'W5 | Gross {0:F6} | Claims {1:F6} | Value {2:F8}' -f $gross,$claims,$recovery
for ($stage=1;$stage -le 3;$stage++) {
    'R{0} weighted effect {1:+0.00000000;-0.00000000;0.00000000}' -f $stage,($stepTotals[$stage]-$stepTotals[$stage-1])
}

$root=Split-Path $PSScriptRoot -Parent
$refute=Get-Content -LiteralPath (Join-Path $root '04-refute.md') -Raw -Encoding UTF8
$compare=Get-Content -LiteralPath (Join-Path $root '05-compare.md') -Raw -Encoding UTF8
$weigh=Get-Content -LiteralPath (Join-Path $root '02-weigh.md') -Raw -Encoding UTF8
$reviewTable=[System.Collections.Generic.List[string]]::new()
$jsonLines=[System.Collections.Generic.List[string]]::new()
[decimal]$pTotal=0
[decimal]$weightedCents=0
$culture=[cultureinfo]::InvariantCulture
foreach ($case in $outcomes) {
    $p=$case.Prob
    if ($p -lt 0 -or $p -gt 1 -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0) -or $p % [decimal]0.01 -ne 0) {
        throw "Invalid probability for $($case.ID)."
    }
    $key='(?m)^\|\s*'+$case.ID+'\s*\|\s*'+[regex]::Escape($case.Name)+'\s*\|'
    foreach ($doc in @($refute,$compare)) {
        $match=[regex]::Match($doc,$key+'\s*(?<p>\d+\.\d+)\s*\|\s*\$(?<v>\d+\.\d{4})\s*\|')
        if (-not $match.Success) { throw "Outcome missing for $($case.ID)." }
        Assert-Near ([decimal]$match.Groups['p'].Value) $p 0 'prior probability'
        Assert-Near ([decimal]$match.Groups['v'].Value) $case.Value ([decimal]0.00005) $case.ID
    }
    $original=[regex]::Match($weigh,$key+'[^|\r\n]+\|\s*(?:\*\*)?(?<p>0\.\d+)(?:\*\*)?\s*\|')
    if (-not $original.Success) { throw "Weigh row missing for $($case.ID)." }
    Assert-Near ([decimal]$original.Groups['p'].Value) $p 0 'weigh probability'
    $value=[decimal]::Round($case.Value,2)
    $pTotal+=$p
    $weightedCents+=$p*$value
    $pString=$p.ToString('F2',$culture)
    $vString=$value.ToString('F2',$culture)
    $reviewTable.Add(('| {0} | {1} | {2} | {3} |' -f $case.ID,$case.Name,$pString,('$'+$vString)))
    $jsonLines.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json $case.Name -Compress),$pString,$vString))
}
$weightedFull=$stepTotals[3]+$distressProbability*$recovery
Assert-Near $pTotal 1 ([decimal]0.000000001) 'probability sum'
Assert-Near ([decimal]::Round($weightedFull,2)) ([decimal]::Round($weightedCents,2)) 0 'weighted cent'
$printedEffects = [decimal[]]@(-0.306454,0.001844,0.048461)
for ($step=1;$step -le 3;$step++) {
    Assert-Near ($stepTotals[$step]-$stepTotals[$step-1]) $printedEffects[$step-1] ([decimal]0.0000005) "R$step effect"
}
$sensitivityFixes = [System.Collections.Generic.List[string]]::new()
foreach ($entry in $sensitivityChecks) {
    $pattern='(?m)^\| '+$entry.ID+' \|(?: \$(\d+\.\d{4}) \|){4}'
    $published=[regex]::Match($refute,$pattern)
    if (-not $published.Success) { throw "Refute sensitivities missing for $($entry.ID)." }
    $values=$published.Groups[1].Captures
    for ($index=0;$index -lt $values.Count;$index++) {
        $correct = [decimal]::Round($entry.Values[$index], 4)
        if ($correct -ne [decimal]$values[$index].Value) {
            $fix = '{0}, column {1}: published {2:F4}; full precision {3:F12}; corrected {4:F4}' -f $entry.ID,($index+1),([decimal]$values[$index].Value),$entry.Values[$index],$correct
            $sensitivityFixes.Add($fix)
        }
    }
}
$sensitivityFixes
foreach ($entry in $sensitivityChecks | Where-Object { $rowId=$_.ID; $sensitivityFixes -match "^$rowId," }) {
    'Corrected {0} sensitivity row: {1}' -f $entry.ID,(($entry.Values | ForEach-Object { ([decimal]::Round($_,4)).ToString('F4',$culture) }) -join ' | ')
}
foreach ($entry in $changeLog) {
    $arrow=[char]0x2192
    $before='$'+$entry.Before.ToString('F2',$culture)
    $after='$'+$entry.After.ToString('F2',$culture)
    $expected='| R{0} | {1} | {2:F2} {3} {2:F2} | {4} {3} {5} |' -f $entry.Stage,$entry.ID,$entry.Prob,$arrow,$before,$after
    if (-not $refute.Contains($expected)) { throw "Refute log mismatch $expected" }
}
if ([regex]::Matches($refute,'(?m)^\| R[123] \| W[1-5] \|').Count -ne $changeLog.Count) { throw 'Log count mismatch.' }
if ([regex]::IsMatch($compare,'(?m)^\| C\d+ \| W[1-5] \|')) { throw 'Compare has outcome changes that require a review.' }
$payload="["+[Environment]::NewLine+($jsonLines -join (','+[Environment]::NewLine))+[Environment]::NewLine+"]"
$parsed=ConvertFrom-Json -InputObject $payload
if ($parsed.Count -ne $outcomes.Count) { throw 'JSON length mismatch.' }
for ($i=0;$i -lt $parsed.Count;$i++) {
    $item=$parsed[$i]
    $row=$outcomes[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $item.name -cne $row.Name -or $item.probability -is [string] -or $item.fair_value -is [string]) { throw 'JSON schema mismatch.' }
    Assert-Near ([decimal]$item.probability) $row.Prob 0 'JSON probability'
    Assert-Near ([decimal]$item.fair_value) ([decimal]::Round($row.Value,2)) 0 'JSON value'
}
foreach ($line in $baselineRows.GetEnumerator()) {
    'TTM {0} {1:F3}' -f $line.Key,([decimal]$line.Value[0]+[decimal]$line.Value[1]-[decimal]$line.Value[2])
}
'P1 ends {0:yyyy-MM-dd} | 10-year PV factor {1:F10} | r {2:P2} | shares {3:F6} | L {4:P8} | excess {5:F6} | allowance {6:F6}' -f $valuationDate.AddYears(1),(1/(Get-Discount $rate 10)),$rate,$reviewShares,$shareL,$reviewExcess,$allowanceUsd
'Weighted full precision {0:F8} | from printed cents {1:F4} | probabilities {2:F9} | prior changes checked {3}' -f $weightedFull,$weightedCents,$pTotal,$changeLog.Count
$reviewTable
$payload
