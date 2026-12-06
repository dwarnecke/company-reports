$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$tolerance = 0.000000001d

# Read primitive driver assignments only. Do not run either earlier DCF or
# consume its forecasts. Rebuild annual and terminal cash flows independently.
foreach ($inputGroup in @(
    @{ File='03-model-owner-cash-flow.ps1'; Names=@('cases','first','distress','stressedGrossLeverageMaximum','stressedCoverageMinimum','fiddlerCash','stockDealOwnership','q4ServiceRevenue','postValuationQ4Share','fy28NineMonthRevenue','fy28NovemberRevenue','fy28TenMonthServices','blendedTax','taxFloor','openingNol','openingCredits','usFederalTax','usTaxableShare','nolLimit','creditUseLimit') },
    @{ File='04-reinforce-sensitivity.ps1'; Names=@('costRamp','sbcRevisions','rdRevisions') }
)) {
    $modelAst = [System.Management.Automation.Language.Parser]::ParseFile(
        (Join-Path $PSScriptRoot $inputGroup.File), [ref]$null, [ref]$null)
    $inputText = foreach ($line in $modelAst.EndBlock.Statements) {
        if ($line -is [System.Management.Automation.Language.AssignmentStatementAst] -and
            $line.Left.VariablePath.UserPath -in $inputGroup.Names) { $line.Extent.Text }
    }
    . ([scriptblock]::Create($inputText -join "`n"))
}

# Primary-sourced inputs touched in Refute. Dollar inputs in USD billions.
$discount = 0.0506d + 0.0462d
$g = 0.035d
$initialDate = [datetime]'2026-12-01'
$shares = 1.030596521d + (1.052189d - 1.025830d)
$parentCoupon = 0.03d
$parentFace = 0.75d
$targetFace = 1.725d
$parentOldMaturity = [datetime]'2029-02-15'
$targetOldMaturity = [datetime]'2028-07-15'
$parentCash = 5.366651d
$parentMinimumCash = 0.55d
$parentInvestments = 0.068423d
$falconFundsMinority = 0.040878d
$dreadnode = 0.074600d
$parentBookDebt = 0.746588d
$targetMinimumCash = 0.300d
$parentNwc = $parentMinimumCash + 1.064101d + 1.308377d + 1.018682d - 1.321297d - 5.099822d
$targetNwc = $targetMinimumCash + 0.624987d + 0.618554d + 0.397348d - 0.635549d - 2.682160d
$parentFixed = 1.243559d + 0.818744d
$parentGoodwill = 2.232186d
$targetFixed = 0.856108d + 0.201751d
$targetGoodwill = 1.217831d
$lc = $parentBookDebt / ($parentNwc + $parentFixed + $parentGoodwill)
$parentExcess = $parentCash - $parentMinimumCash + $parentInvestments - $falconFundsMinority - $dreadnode
$targetExcess = 1.195326d + 2.695915d - $targetMinimumCash
$crwdTtmRevenue = 4.812005d + 4.439945d - 3.506630d
$zsTtmRevenue = 3.352523d + 0.949326d - 0.788112d
$crwdTtmCapitalizedPay = 0.056956d + 0.056859d - 0.042493d
$crwdTtmExpensedPay = 1.097668d + 1.024712d - 0.803032d
$parentExtraPay = $crwdTtmCapitalizedPay / $crwdTtmExpensedPay
$targetExtraPay = 0.039851d / 0.821923d
$firstRevenue = (1.6381d + 1.6441d) / 2d * $postValuationQ4Share + $fy28NineMonthRevenue + $fy28NovemberRevenue
$firstServices = $q4ServiceRevenue * $postValuationQ4Share + $fy28TenMonthServices
$refuteR = 0.15d
$calculationYears = 660
$names = [ordered]@{ A='Integrated Platform'; B='Parallel Platforms'; C='Independent Falcon'
    D='Bundle Displacement'; E='Forced Restructuring' }

function Confirm-Decimal([decimal]$actual,[decimal]$expected,[string]$message) {
    if ([Math]::Abs($actual-$expected) -gt $tolerance) {
        throw "$message -- expected $expected; observed $actual"
    }
}

function Show-Two([decimal]$value) { $value.ToString('0.00',$culture) }

Confirm-Decimal ((121d / 1.1d) / 1.1d) 100d 'Known discount test'
Confirm-Decimal ($parentNwc + $parentFixed + $parentGoodwill) (5.953016d+$parentBookDebt-($parentCash+$parentInvestments-$parentMinimumCash)) 'CRWD opening book'
Confirm-Decimal ($targetNwc + $targetFixed + $targetGoodwill) (2.793406d+1.696705d-$targetExcess) 'ZS opening book'

function Get-CashTax([decimal]$income,[decimal]$sales,$remaining) {
    $baseCashTax = [Math]::Max($blendedTax*$income,$taxFloor*$sales)
    $headroom = $baseCashTax-$taxFloor*$sales
    $federalIncome = [Math]::Max(0d,$income)*$usTaxableShare
    $lossRelief = [Math]::Min($headroom,$usFederalTax*[Math]::Min($remaining.Loss,$federalIncome*$nolLimit))
    $lossSpent = $lossRelief/$usFederalTax
    $creditRelief = [Math]::Min($remaining.Credit,[Math]::Min($headroom-$lossRelief,($federalIncome-$lossSpent)*$usFederalTax*$creditUseLimit))
    $remaining.Loss -= $lossSpent
    $remaining.Credit -= $creditRelief
    $baseCashTax-$lossRelief-$creditRelief
}

function Rebuild([string]$id,[decimal]$r,[int]$step,[string]$sensitivity) {
    $d = $cases[$id]
    $fraction = if ($d.Close) { $stockDealOwnership } else { 1d }
    $targetCash = if ($d.Close) { $fraction*$targetExcess } else { 0d }
    $endReturn = if ($id -eq 'D') { $r } elseif ($id -eq 'A' -and $step -ge 5) { $refuteR } else { $d.Return }
    $baseReturn = if ($id -eq 'D') { $discount } else { $endReturn }
    $f = $firstRevenue-$firstServices; $s = $firstServices; $z = 0d
    $debt = $parentFace
    $netWorking = $parentNwc
    $ppAndGoodwill = $parentFixed+$parentGoodwill+$dreadnode
    $equity = $ppAndGoodwill+$netWorking-$debt
    $carry = @{ Loss=$openingNol; Credit=$openingCredits }
    $annual = for ($i = 0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $falconGross = $first.SubGross; $zsGross = 0d
            $cashCosts = $first.Sales+$first.Research+$first.Admin
            $bookedPay = $first.Sbc
            $nwcRatio = $first.Cash+$first.Receivables+$first.Contracts+$first.OtherNet-$first.Deferred
            $cost = $first.Charges; $equipRatio=$first.Capex; $daRatio=$first.Da; $mAndARatio=$first.BoltOn
        } else {
            $j = $i-1
            $f *= (1d+$d.FalconVolume[$j])*(1d+$d.FalconPrice[$j])
            $s *= 1d+$d.Services[$j]
            $z = if ($i -eq 1) { $d.ZsStart } else { $z*(1d+$d.ZsVolume[$j])*(1d+$d.ZsPrice[$j]) }
            $k = if ($sensitivity -eq 'PreFade' -and $i -ge 5) { 3 } else { $j }
            $falconGross = $d.SubGross[$k]; $zsGross = $d.ZsGross[$k]
            $cashCosts = $d.Sales[$k]+$d.Research[$k]+$d.Admin[$k]+($sbcRevisions[$id]+$rdRevisions[$id])*$costRamp[$k]
            $bookedPay = $d.Sbc[$k]+$sbcRevisions[$id]*$costRamp[$k]
            $nwcRatio = $d.Cash[$k]+$d.Receivables[$k]+$d.Contracts[$k]+$d.OtherNet[$k]-$d.Deferred[$k]
            $cost=$d.Charges[$j]; $equipRatio=$d.Capex[$k]; $daRatio=$d.Da[$k]; $mAndARatio=$d.BoltOn[$j]
        }
        $sales=$f+$s+$z
        $extraPay = if ($step -ge 1) { ($parentExtraPay*($f+$s)+$targetExtraPay*$z)*$bookedPay } else { 0d }
        $coreEbit = $f*$falconGross+$s*$first.ServiceGross+$z*$zsGross-$sales*$cashCosts-$extraPay
        if ($i -eq 4) { $fifthMargin=$coreEbit/$sales }
        if ($i -ge 5 -and $sensitivity -eq 'PreFade') { $coreEbit=$fifthMargin*$sales }
        $ebit = $coreEbit-$cost
        $newWorking = $nwcRatio*$sales
        $da = $daRatio*$sales
        $ma = $mAndARatio*$sales
        if ($i -eq 0) { $ma += $fiddlerCash }
        $capex = if ($i -eq 9 -and $sensitivity -ne 'PreFade') {
            $da-$ma-$newWorking*$g/(1d+$g)+$g*$ebit*(1d-$blendedTax)/$baseReturn
        } else { $equipRatio*$sales }
        $investment=$capex+$ma-$da+$newWorking-$netWorking
        $iPaid=$d.Coupon*$debt
        if ($i -lt 3) {
            $originalParent = [Math]::Min($debt,$parentFace)
            if ($i -lt 2) {
                $iPaid += $originalParent*($parentCoupon-$d.Coupon)
            } elseif ($step -lt 4) {
                $iPaid += $originalParent*0.20d*($parentCoupon-$d.Coupon)
            } else {
                $start=$initialDate.AddYears(2); $finish=$initialDate.AddYears(3)
                $legacyDays=360*($parentOldMaturity.Year-$start.Year)+30*($parentOldMaturity.Month-$start.Month)+$parentOldMaturity.Day-$start.Day
                $newFraction=[decimal]($finish-$parentOldMaturity).Days/[decimal]($finish-$start).Days
                $iPaid += $originalParent*($parentCoupon*$legacyDays/360d-$d.Coupon*(1d-$newFraction))
            }
        }
        if ($i -eq 1 -and $d.Close) {
            $start=$initialDate.AddYears(1); $finish=$initialDate.AddYears(2)
            $early = if ($step -ge 4) { [decimal]($targetOldMaturity-$start).Days/[decimal]($finish-$start).Days } else { 0.62d }
            $iPaid -= $targetFace*$d.Coupon*$early
        }
        $draw = [Math]::Max(-$debt,$lc*$investment)
        if ($sensitivity -eq 'NoBorrow') { $draw = [Math]::Min($draw,0d) }
        if ($id -eq 'D' -and $i -gt 0 -and $draw -gt 0d) {
            $ebitda=$ebit+$da
            $creditLimit=[Math]::Min($stressedGrossLeverageMaximum*$ebitda-$debt,
                ($ebitda-$stressedCoverageMinimum*$iPaid)/($stressedCoverageMinimum*$d.Coupon))
            $draw=[Math]::Min($draw,[Math]::Max(0d,$creditLimit))
        }
        $cashTax=Get-CashTax ($ebit-$iPaid) $sales $carry
        $ni=$ebit-$iPaid-$cashTax
        $fcfe=$ni-$investment+$draw
        $equity += $ni-$fcfe
        $ppAndGoodwill += $capex+$ma-$da
        $debt += $draw
        $netWorking=$newWorking
        if ($i -eq 0 -and $d.Close) {
            $ppAndGoodwill += $targetFixed+$targetGoodwill
            $netWorking += $targetNwc
            $debt += $targetFace
            $equity += $targetFixed+$targetGoodwill+$targetNwc-$targetFace
        }
        Confirm-Decimal ($ppAndGoodwill+$netWorking) ($debt+$equity) "$id P$($i+1) operating equity"
        [pscustomobject]@{ Revenue=$sales; NI=$ni; Flow=$fcfe; EndDebt=$debt; Equity=$equity; Capex=$capex }
    }

    $terminalRevenue=$sales*(1d+$g)
    $terminalEbit=$ebit*(1d+$g)
    $terminalInvestment=$terminalEbit*(1d-$blendedTax)*$g/$endReturn
    $terminalBorrowing = if ($sensitivity -eq 'NoBorrow') { 0d } else { $lc*$terminalInvestment }
    $unshieldedTax=[Math]::Max($taxFloor*$terminalRevenue,$blendedTax*($terminalEbit-$d.Coupon*$debt))
    $firstTerminalFlow=$terminalEbit-$d.Coupon*$debt-$unshieldedTax-$terminalInvestment+$terminalBorrowing
    $terminalPV=0d
    $terminalLossPV=0d
    $stepFactor=1d
    $grow=1d
    $tailDebt=$debt
    $tailLoss = if ($step -ge 3) { $carry.Loss } else { 0d }
    $newTailAttributes=@{ Loss=$tailLoss; Credit=0d }
    for ($year=0; $year -lt $calculationYears; $year++) {
        $stepFactor /= 1d+$r
        $futureFlow=$firstTerminalFlow*$grow
        if ($step -ge 2) {
            $preTax=$terminalEbit*$grow-$d.Coupon*$tailDebt
            $futureSales=$terminalRevenue*$grow
            $normalTax=[Math]::Max($taxFloor*$futureSales,$blendedTax*$preTax)
            $annualLossRelief=0d
            if ($newTailAttributes.Loss -gt $tolerance) {
                $annualLossRelief=$normalTax-(Get-CashTax $preTax $futureSales $newTailAttributes)
            }
            $termDraw=[Math]::Max(-$tailDebt,$terminalBorrowing*$grow)
            $futureFlow=$preTax-$normalTax-$terminalInvestment*$grow+$termDraw+$annualLossRelief
            $tailDebt += $termDraw
            $terminalLossPV += $annualLossRelief*$stepFactor
        }
        $terminalPV += $futureFlow*$stepFactor
        $grow *= 1d+$g
    }
    $ownerValue=$terminalPV*$fraction
    $explicitValue=0d
    for ($p=9; $p -ge 0; $p--) {
        $ownerFlow = if ($p -eq 0) { $annual[$p].Flow } else { $annual[$p].Flow*$fraction }
        $payment = if ($p -eq 0) { $targetCash } else { 0d }
        $ownerValue=($ownerValue+$ownerFlow+$payment)/(1d+$r)
        $explicitValue=($explicitValue+$ownerFlow)/(1d+$r)
    }
    [pscustomobject]@{
        ID=$id; Annual=$annual; Value=[Math]::Max(0d,($ownerValue+$parentExcess)/$shares)
        TV=$terminalPV; PVExplicit=$explicitValue; TerminalNetInvestment=$terminalInvestment; TerminalLossPV=$terminalLossPV
    }
}

$distressAssets=$distress.Cash+$distress.Receivables+$distress.Equipment+$distress.Investments+$distress.Platform
$distressClaims=$distress.FaceDebt+$distress.Leases+$distress.VendorPayroll+$distress.CustomerCures+$distress.UninsuredLiability+$distress.Administration
$distressResidual=$distressAssets-$distressClaims
for ($date = 0; $date -lt $distress.Year; $date++) { $distressResidual /= 1d+$discount }
$recoveryValue=[Math]::Max(0d,$distressResidual/$shares)

# The previous script is used only as a comparison after the new calculations.
$independent=@{}
for ($round=0; $round -le 5; $round++) {
    $independent[$round]=@{}
    foreach ($id in $cases.Keys) { $independent[$round][$id]=Rebuild $id $discount $round 'Base' }
}
$refute = & (Join-Path $PSScriptRoot '05-refute-recompute.ps1') -Schedules
$b=[array]::IndexOf($refute,'BRIDGE')
$o=[array]::IndexOf($refute,'OUTCOMES')
$e=[array]::IndexOf($refute,'ECONOMICS CHECKS')
$s=[array]::IndexOf($refute,'SENSITIVITIES')
$a=[array]::IndexOf($refute,'SCHEDULES')
$stages=@($refute[($b+1)..($o-1)] | ConvertFrom-Csv)
$compared=$refute[($o+1)..($e-1)] | ConvertFrom-Csv
$sensTest=$refute[($s+1)..($a-1)] | ConvertFrom-Csv
$annualPrior=$refute[($a+1)..($refute.Count-1)] | ConvertFrom-Csv

function Read-OutcomeTable([string]$path) {
    $doc=Get-Content -Raw -Encoding UTF8 $path
    $table=[regex]::Match($doc,'(?ms)^## Outcome table\s*$(.*?)(?=^## |\z)').Groups[1].Value
    $rows=[regex]::Matches($table,'(?m)^\| ([A-E]) \| ([^|]+?) \| (\d\.\d+) \| \$(\d+\.\d\d) \|')
    foreach ($row in $rows) {
        [pscustomobject]@{ ID=$row.Groups[1].Value; Name=$row.Groups[2].Value
            Probability=[decimal]$row.Groups[3].Value; Value=[decimal]$row.Groups[4].Value }
    }
}
$refuteDoc=Join-Path $PSScriptRoot '..\05-refute.md'
$compareDoc=Join-Path $PSScriptRoot '..\06-compare.md'
$refuteTable=@(Read-OutcomeTable $refuteDoc)
$compareTable=@(Read-OutcomeTable $compareDoc)
if ($refuteTable.Count -ne 5 -or $compareTable.Count -ne 5) { throw 'Missing or duplicate outcome rows' }
$probSum=0d
$roundedWeights=0d
$resultRows=@()
$jsonObjects=@()
foreach ($id in $names.Keys) {
    $p = if ($id -eq 'E') { $distress.Probability } else { $cases[$id].Probability }
    $small = if ($p -lt 0.1d) { 0.01d } else { 0.05d }
    Confirm-Decimal ($p % $small) 0d "$id probability step"
    $probSum += $p
    $value = if ($id -eq 'E') { $recoveryValue } else { $independent[5][$id].Value }
    $printed=[decimal](Show-Two $value)
    $roundedWeights += $p*$printed
    foreach ($docTable in @($refuteTable,$compareTable)) {
        $label=@($docTable | Where-Object ID -eq $id)
        if ($label.Count -ne 1 -or $label[0].Name -ne $names[$id]) { throw "$id erroneous identity" }
        Confirm-Decimal $label[0].Probability $p "$id printed probability"
        Confirm-Decimal $label[0].Value $printed "$id printed value"
    }
    $resultRows += [pscustomobject][ordered]@{ ID=$id; Name=$names[$id]; Probability=$p; Value=$value; Printed=$printed }
    $jsonName=ConvertTo-Json -InputObject $names[$id] -Compress
    $jsonObjects += ('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $jsonName,(Show-Two $p),(Show-Two $value))
}
Confirm-Decimal $probSum 1d 'Total probability'
$rawSum=0d
foreach ($row in $resultRows) { $rawSum += $row.Probability*$row.Value }
Confirm-Decimal ([decimal](Show-Two $rawSum)) ([decimal](Show-Two $roundedWeights)) 'Weighted values from exact and printed inputs'
foreach ($file in @($refuteDoc,$compareDoc)) {
    $statedWeighted=[regex]::Match((Get-Content -Raw -Encoding UTF8 $file),'(?m)^\| \| \*\*Probability-weighted (?:fair )?value\*\* \| \*\*1\.00\*\* \| \*\*\$(\d+\.\d\d)\*\* \|')
    if (!$statedWeighted.Success) { throw "Missing weighted value in $file" }
    Confirm-Decimal ([decimal]$statedWeighted.Groups[1].Value) ([decimal](Show-Two $roundedWeights)) "Weighted value in $file"
}

$refuteText=Get-Content -Raw -Encoding UTF8 $refuteDoc
$previousChanges=[regex]::Matches($refuteText,
    '(?m)^\| (R[1-5]) \| ([A-D]) \| (\d\.\d+) \u2192 (\d\.\d+) \| \$(\d+\.\d\d) \u2192 \$(\d+\.\d\d) \|')
foreach ($entry in $previousChanges) {
    $id=$entry.Groups[2].Value; $version=[int]$entry.Groups[1].Value.Substring(1)
    Confirm-Decimal ([decimal]$entry.Groups[3].Value) $cases[$id].Probability "$id log starting probability"
    Confirm-Decimal ([decimal]$entry.Groups[4].Value) $cases[$id].Probability "$id log ending probability"
    Confirm-Decimal ([decimal]$entry.Groups[5].Value) ([decimal](Show-Two $independent[$version-1][$id].Value)) "$id log starting value"
    Confirm-Decimal ([decimal]$entry.Groups[6].Value) ([decimal](Show-Two $independent[$version][$id].Value)) "$id log ending value"
}
if ($previousChanges.Count -ne 14) { throw 'Refute change-log count' }
if (@($previousChanges | ForEach-Object { $_.Groups[1].Value + $_.Groups[2].Value } | Sort-Object -Unique).Count -ne 14) {
    throw 'Duplicate Refute finding and outcome in the change log'
}
if ((Get-Content -Raw -Encoding UTF8 $compareDoc) -notmatch '\| No discrepancy adopted \|') { throw 'Compare change log differs' }
$effectRows=for ($round=0; $round -le 5; $round++) {
    $weight=0d
    foreach ($id in $cases.Keys) {
        $want=$stages[$round].$id
        Confirm-Decimal $independent[$round][$id].Value ([decimal]$want) "$id R$round effect"
        $weight += $cases[$id].Probability*$independent[$round][$id].Value
    }
    $effect=if ($round -eq 0) { 0d } else { $weight-$priorWeight }
    $priorWeight=$weight
    Confirm-Decimal $weight ([decimal]$stages[$round].Weighted) "R$round weighted value"
    [pscustomobject]@{ Round=$round; Weighted=$weight; Effect=$effect }
}
$publishedEffects=[regex]::Matches($refuteText,
    '(?m)^\| R([1-6]) \| [^|]+ \| [^|]+ \| (?:Partly confirmed|Confirmed), applied[^|]*\| ([+\u2212]?)\$(\d+\.(\d+)) \|')
if ($publishedEffects.Count -ne 6) { throw 'Refute findings with applied effects' }
foreach ($entry in $publishedEffects) {
    $round=[int]$entry.Groups[1].Value
    $sign=if ($entry.Groups[2].Value -eq [char]0x2212) { -1d } else { 1d }
    $effect=if ($round -eq 6) { 0d } else { $effectRows[$round].Effect }
    Confirm-Decimal ([Math]::Round($effect,$entry.Groups[4].Length)) ($sign*[decimal]$entry.Groups[3].Value) "Reported R$round effect"
}
foreach ($case in $compared) {
    $id=$case.ID
    $work=$independent[5][$id]
    Confirm-Decimal $work.TV ([decimal]$case.Terminal) "$id terminal PV"
    Confirm-Decimal $work.PVExplicit ([decimal]$case.PVExplicit) "$id explicit PV"
    Confirm-Decimal $work.TerminalNetInvestment ([decimal]$case.Invest11) "$id terminal invest"
    Confirm-Decimal $work.TerminalLossPV ([decimal]$case.FiniteNOL) "$id finite NOL"
    $annualExpected=@($annualPrior | Where-Object ID -eq $id)
    for ($i=0; $i -lt 10; $i++) {
        Confirm-Decimal $work.Annual[$i].Flow ([decimal]$annualExpected[$i].FCFE) "$id explicit owner cash flow"
        Confirm-Decimal $work.Annual[$i].EndDebt ([decimal]$annualExpected[$i].Debt) "$id end debt"
    }
    $sensWant=$sensTest|Where-Object ID -eq $id
    Confirm-Decimal (Rebuild $id ($discount-0.01d) 5 'Base').Value ([decimal]$sensWant.RateDown) "$id lower discount rate"
    Confirm-Decimal (Rebuild $id ($discount+0.01d) 5 'Base').Value ([decimal]$sensWant.RateUp) "$id higher discount rate"
    Confirm-Decimal (Rebuild $id $discount 5 'NoBorrow').Value ([decimal]$sensWant.NoDraw) "$id no-new-borrowing"
    Confirm-Decimal (Rebuild $id $discount 5 'PreFade').Value ([decimal]$sensWant.PreFade) "$id pre-fade ratios"
}
$finalJson="[`n"+($jsonObjects -join ",`n")+"`n]"
$parsed=ConvertFrom-Json -InputObject $finalJson
if ($parsed.Count -ne 5 -or !$finalJson.StartsWith('[')) { throw 'JSON array form' }
for ($i=0; $i -lt 5; $i++) {
    $item=$parsed[$i]
    if ((@($item.PSObject.Properties.Name) -join ',') -ne 'name,probability,fair_value' -or $item.name -ne $resultRows[$i].Name -or
        $item.probability -is [string] -or $item.fair_value -is [string]) { throw 'JSON fields or numeric type' }
    Confirm-Decimal ([decimal]$item.probability) $resultRows[$i].Probability 'JSON probability'
    Confirm-Decimal ([decimal]$item.fair_value) $resultRows[$i].Printed 'JSON value'
}
'PRIMARY BASELINE CHECKS'
[pscustomobject]@{ CrwdTTM=$crwdTtmRevenue; ZsTTM=$zsTtmRevenue; P1=$firstRevenue; Discount=$discount
    Diluted=$shares; Excess=$parentExcess; DebtShare=$lc; CrwdCapitalizedSbc=$crwdTtmCapitalizedPay; ZsCapitalizedSbc=0.039851d
    DistressRaw=$distressResidual/$shares } | ConvertTo-Csv -NoTypeInformation
'RESULTS'
$resultRows | ConvertTo-Csv -NoTypeInformation
'WEIGHTED'
[pscustomobject]@{ Exact=$rawSum; AtPrintedValues=$roundedWeights; Printed=(Show-Two $roundedWeights) } | ConvertTo-Csv -NoTypeInformation
'INDEPENDENT EFFECTS'
$effectRows | ConvertTo-Csv -NoTypeInformation
'VALIDATED OUTCOME JSON'
$finalJson
