Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$culture = [System.Globalization.CultureInfo]::InvariantCulture

# Source inputs and documented judgments. USD billions and billions of shares.
$reviewRate = .0493d+.0441d
$reviewShares = 2.041898070d+.011960d
$reviewTax = .23d
$reviewFX = 1.0894d
$fundedDebt = 15.664d+.200d
$startingMinorityCapital = .388d+.916d
$nonCurrentOther = 5.454d-1.477d-1.900d+1.634d-2.073d-(.548d-.080d)
$startingCore = 4.427d+2.758d-1.479d-(8.631d-.120d)-.047d
$startingProductive = 1.816d+1.370d+10.577d+3.372d+1.477d
$septCapital = 2.5d+$startingCore+11.372d-13.709d+$startingProductive+10.118d+1.900d+$nonCurrentOther
$reviewL = $fundedDebt/$septCapital
$reviewInsuranceYield = .035d
$issuedTarget = .309639110d
$ownedTarget = .075911043d
$securedTarget = .8713d
$offer = 41.50d*$reviewFX
$incrementalTarget = $issuedTarget*$securedTarget-$ownedTarget
$oldTarget = .314d
$oldIncrementalTarget = $oldTarget*($securedTarget-.245d)
$auroraCash = .870d*.80d
$limeNetPerShare = (407958d/14482d)*.80d
$limeLegacyHalf = (.014859661d-.000800d)/2d
$limeFirst = (.000800d+$limeLegacyHalf)*$limeNetPerShare
$limeSecond = $limeLegacyHalf*$limeNetPerShare
$privacyCash = .824990d*$reviewFX
$forwardMark = .134d
$probE = .02d

function Assert-Near([string]$Name,[decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance=.000000001d) {
    if ([math]::Abs($Actual-$Expected) -gt $Tolerance) {
        throw "$Name differs: $Actual versus $Expected"
    }
}

function Convert-InvariantDecimal([string]$Value) {
    return [decimal]::Parse($Value,$culture)
}

function Round-Cents([decimal]$Amount) {
    return [decimal]::Round($Amount,2,[System.MidpointRounding]::AwayFromZero)
}

function Get-PeriodFactor([decimal]$ChosenRate,[int]$Periods) {
    $factor = 1d
    for ($periodIndex = 0; $periodIndex -lt $Periods; $periodIndex++) { $factor *= 1d+$ChosenRate }
    return $factor
}

Assert-Near 'Discount arithmetic' (Get-PeriodFactor .10d 2) 1.21d 0d
Assert-Near 'Trailing-period construction' (52.017d-37.651d+42.160d) 56.526d 0d
Assert-Near 'Opening invested capital' $septCapital 29.111d 0d
Assert-Near 'Opening other net operating assets' $nonCurrentOther 1.170d 0d
$reviewLtmEbit = 5.565d-3.791d+5.260d
$reviewFy24Cap = (8.347d+1.150d)+.310d+22.383d+.093d-((5.893d+1.084d)-2.50d)-8.460d-.302d
$reviewFy25Cap = 10.521d+.222d+27.918d+.165d-((7.105d+.528d)-2.50d)-9.178d-.287d
$reviewSep25Cap = (10.615d+1.150d)+.244d+28.997d+.158d-((8.432d+.654d)-2.50d)-10.330d-.315d
Assert-Near 'FY2024 operating capital' $reviewFy24Cap 19.044d 0d
Assert-Near 'FY2025 operating capital' $reviewFy25Cap 24.228d 0d
Assert-Near 'September 2025 operating capital' $reviewSep25Cap 23.933d 0d
Assert-Near 'FY2025 ROIC' (5.565d*.77d/(($reviewFy24Cap+$reviewFy25Cap)/2d)) .198051858d
Assert-Near 'LTM ROIC' ($reviewLtmEbit*.77d/(($reviewSep25Cap+$septCapital)/2d)) .204214614d

# Re-run the audited operating driver generator. Disregard its valuation outputs
# when recomputing the cash flows, terminal value, and share prices below.
$null = . (Join-Path $PSScriptRoot '04-refute-dcf.ps1')
$refuteTable = Get-Content (Join-Path $PSScriptRoot '..\04-refute.md') -Raw -Encoding UTF8
$compareTable = Get-Content (Join-Path $PSScriptRoot '..\05-compare.md') -Raw -Encoding UTF8
$weighTable = Get-Content (Join-Path $PSScriptRoot '..\02-weigh.md') -Raw -Encoding UTF8

# Re-enter the cutoff arithmetic from the forecast drivers, separate from
# Refute's computed excess asset balance and quarterly earnings.
$reviewQuarterRevenue = 0d
$quarterGross = 0d
$quarterBooked = 0d
$quarterCostRate = 0d
$reviewOrganicFY27 = 0d
for ($j = 0; $j -lt 3; $j++) {
    $reviewQuarterRevenue += $q4[$j]*$q4Take[$j]
    $quarterGross += $q4[$j]*$q4Direct[$j]
    $quarterBooked += $q4[$j]
    $reviewOrganicFY27 += ($q3Ytd[$j]+$q4[$j])*(1d+$fyVolume[$j])*(1d+$fyPrice[$j])*$fyTake[$j]
}
foreach ($component in $q4Opex) { $quarterCostRate += $component }
$quarterEbit = $quarterGross-$quarterBooked*$quarterCostRate-.250d
$quarterPretax = $quarterEbit + 11.372d*.035d/4d - $fundedDebt*.04d/4d
$quarterIncome = $quarterPretax*.77d-.040d
$reviewCutoff = ($quarterIncome+.250d-.150d-.080d-.180d+$quarterPretax*.13d)*2d/3d
$reviewExcess = 10.068d-2.5d+$reviewCutoff-.5d+1.667d*.80d+2.061d*.65d+2.297d*.35d+.126d*.5d+.047d*.9d
$reviewP1Revenue = $reviewQuarterRevenue/3d+$reviewOrganicFY27*11d/12d+42d*1.08d*1.08d*.28d/4d+2.90d*10d/12d*.22d
Assert-Near 'P1 revenue blend' $reviewP1Revenue 71.60270982173d
Assert-Near 'Opening excess assets' $reviewExcess 11.925369666666666666666666667d
Assert-Near 'Delivery Hero incremental amount' ($incrementalTarget*$offer) 8.7652217750303843d

function Measure-ReviewedValue {
    param(
        [string]$Id,
        [decimal]$ChosenRate = $reviewRate,
        [decimal]$RefundCash = 0d,
        [switch]$OriginalTender,
        [switch]$Aurora,
        [switch]$Lime,
        [switch]$Fine,
        [switch]$Forward,
        [switch]$NoBorrow,
        [switch]$Freeze
    )
    $targetShareCapital = $issuedTarget
    $incrementalShares = $incrementalTarget
    if ($OriginalTender) {
        $targetShareCapital = $oldTarget
        $incrementalShares = $oldIncrementalTarget
    }
    $operating = Get-AuditValue $Id $ChosenRate $RefundCash $incrementalShares $targetShareCapital $securedTarget -NoDebt:$NoBorrow -HoldRatios:$Freeze
    $branch = $drivers[$Id]
    $principal = $fundedDebt
    $initialPrincipal = $fundedDebt
    $collateralBefore = 11.372d
    $factor = 1d
    $explicitCash = 0d

    foreach ($yr in $operating.Rows) {
        $interestRate = .040d
        if ($yr.P -gt 2) { $interestRate = .045d }
        $fundedInterest = $initialPrincipal*$interestRate + ($principal-$initialPrincipal)*$branch.NewDebtRate
        $interestIncome = $collateralBefore*$reviewInsuranceYield
        $ebit = $yr.Gross-$yr.Support-$yr.Sales-$yr.RD-$yr.GA-$yr.DA
        if ($Freeze -and $yr.P -ge 7) { $ebit = $yr.Revenue*$operating.Rows[5].Margin }
        $ebt = $ebit+$interestIncome-$fundedInterest
        $netIncome = $ebt-[math]::Max(0d,$ebt)*$reviewTax-$yr.NCI
        $investment = $yr.Capex-$yr.DA+$yr.WC+$yr.Other
        $netLoans = 0d
        if (!$NoBorrow) {
            $netLoans = $investment*$reviewL
            if ($yr.P -eq 1) { $netLoans += 7.50d-$reviewL*$operating.AllDealCash }
            $netLoans = [math]::Max(-$principal,$netLoans)
        }
        $ownerCash = $netIncome-$investment+$netLoans
        $factor *= 1d+$ChosenRate
        $explicitCash += $ownerCash/$factor
        $principal += $netLoans
        $initialPrincipal = [math]::Min($initialPrincipal,$principal)
        $collateralBefore = $yr.Collateral
        Assert-Near "$Id P$($yr.P) revenue" ($yr.Mobility+$yr.Delivery+$yr.Freight) $yr.Revenue
        Assert-Near "$Id P$($yr.P) opening-debt interest" $fundedInterest $yr.Interest
        Assert-Near "$Id P$($yr.P) owner cash" $ownerCash $yr.FCFE
        Assert-Near "$Id P$($yr.P) present value" ($ownerCash/$factor) $yr.PV
        Assert-Near "$Id P$($yr.P) liability-side capital" ($principal+$yr.Common+$yr.MinorityCapital) $yr.IC
        Assert-Near "$Id P$($yr.P) asset-side capital" ($yr.Cash+$yr.CoreWC+$yr.Collateral-$yr.Reserves+$yr.Productive+$yr.OtherNetAssets) $yr.IC
    }
    Assert-Near "$Id P1 timing" $operating.Rows[0].Revenue $reviewP1Revenue

    $end = $operating.Rows[9]
    $growth = [decimal]$branch.G
    $returnOnNew = if ($branch.R -eq 0d) { $ChosenRate } else { $branch.R }
    $operating11 = $end.EBIT*(1d+$growth)
    $nopat11 = $operating11*(1d-$reviewTax)
    $investment11 = $nopat11*$growth/$returnOnNew
    $interest11 = $initialPrincipal*.045d+($principal-$initialPrincipal)*$branch.NewDebtRate
    $pretax11 = $operating11+$collateralBefore*$reviewInsuranceYield-$interest11
    $netIncome11 = $pretax11-[math]::Max(0d,$pretax11)*$reviewTax-$end.NCI*(1d+$growth)
    $borrow11 = if ($NoBorrow) { 0d } else { $investment11*$reviewL }
    $terminal11 = ($netIncome11-$investment11+$borrow11)/($ChosenRate-$growth)
    Assert-Near "$Id terminal investment" $investment11 $operating.P11Investment
    Assert-Near "$Id terminal value" $terminal11 $operating.Terminal

    $supplement = 0d
    if ($Aurora) { $supplement += $auroraCash/(Get-PeriodFactor $ChosenRate 2) }
    if ($Lime) { $supplement += $limeFirst/(1d+$ChosenRate)+$limeSecond/(Get-PeriodFactor $ChosenRate 2) }
    if ($Fine) { $supplement -= $privacyCash/(Get-PeriodFactor $ChosenRate 3) }
    if ($Forward) { $supplement -= $forwardMark }
    $rawValue = ($explicitCash+$terminal11/$factor+$reviewExcess+$supplement)/$reviewShares
    return [pscustomobject]@{
        Value=[math]::Max(0d,$rawValue); P1=$operating.Rows[0].FCFE
        Explicit=$explicitCash; Investment11=$investment11; TerminalPV=$terminal11/$factor
        OtherPV=$supplement; Probability=$branch.Prob
    }
}

function Read-PrintedOutcome([string]$Document,[string]$Id) {
    $rowFormat = '(?m)^\| '+$Id+' \| (?<name>[^|]+?) \| (?<prob>\d+\.\d+) \| \$(?<value>\d+\.\d+) \|'
    $heading = $Document.LastIndexOf('Outcome table')
    if ($heading -lt 0) { throw 'Outcome table heading missing.' }
    $hit = [regex]::Match($Document.Substring($heading),$rowFormat)
    if (!$hit.Success) { throw "Outcome $Id missing in source table." }
    return [pscustomobject]@{
        Name=$hit.Groups['name'].Value
        Probability=Convert-InvariantDecimal $hit.Groups['prob'].Value
        Value=Convert-InvariantDecimal $hit.Groups['value'].Value
    }
}

function Confirm-ChangeLog([string]$Doc,[string]$Finding,[string]$Id,[decimal]$Probability,[decimal]$Before,[decimal]$After) {
    $row = '| {0} | {1} | {2:F2} → {2:F2} | ${3:F2} → ${4:F2} |' -f
        $Finding,$Id,$Probability,(Round-Cents $Before),(Round-Cents $After)
    if (!$Doc.Contains($row)) { throw "Change log does not contain $row" }
}

$probTotal = $probE
$fullPrecision = 0d
$centPrecision = 0d
$finalRows = [System.Collections.Generic.List[object]]::new()
$effects = [ordered]@{ R1=0d; R2=0d; R5=0d; R6=0d; C1=0d; C4=0d }
foreach ($branchId in $drivers.Keys) {
    $original = Measure-ReviewedValue $branchId -OriginalTender -RefundCash 1.70d
    $vatCorrected = Measure-ReviewedValue $branchId -OriginalTender
    $tenderCorrected = Measure-ReviewedValue $branchId
    $auroraCorrected = Measure-ReviewedValue $branchId -Aurora
    $afterRefute = Measure-ReviewedValue $branchId -Aurora -Lime
    $afterFine = Measure-ReviewedValue $branchId -Aurora -Lime -Fine
    $afterCompare = Measure-ReviewedValue $branchId -Aurora -Lime -Fine -Forward
    $sensitivityLow = Measure-ReviewedValue $branchId -Aurora -Lime -Fine -Forward -ChosenRate ($reviewRate-.01d)
    $sensitivityHigh = Measure-ReviewedValue $branchId -Aurora -Lime -Fine -Forward -ChosenRate ($reviewRate+.01d)
    $sensitivityDebt = Measure-ReviewedValue $branchId -Aurora -Lime -Fine -Forward -NoBorrow
    $sensitivityFade = Measure-ReviewedValue $branchId -Aurora -Lime -Fine -Forward -Freeze
    $prior = Read-PrintedOutcome $refuteTable $branchId
    $comparison = Read-PrintedOutcome $compareTable $branchId
    $probability = $afterCompare.Probability
    Assert-Near "$branchId Refute result" $afterRefute.Value $prior.Value .0000005d
    Assert-Near "$branchId Compare result" $afterCompare.Value $comparison.Value .0000005d
    Assert-Near "$branchId Refute probability" $probability $prior.Probability 0d
    Assert-Near "$branchId Compare probability" $probability $comparison.Probability 0d
    $weighedRow = '(?m)^\| '+$branchId+' \| '+[regex]::Escape($comparison.Name)+' \| [^|]+ \| \*\*'+
        [regex]::Escape(('{0:F2}' -f $probability))+'\*\* \|'
    if (![regex]::IsMatch($weighTable,$weighedRow)) { throw "$branchId missing from Weigh." }
    if ($probability % .01d -ne 0d -or ($probability -ge .10d -and $probability % .05d -ne 0d)) {
        throw "$branchId probability lies outside the prescribed steps."
    }
    if ($comparison.Name -cne $drivers[$branchId].Name) { throw "$branchId name mismatch." }
    foreach ($entry in @(
        ('R1',$refuteTable,$original.Value,$vatCorrected.Value),
        ('R2',$refuteTable,$vatCorrected.Value,$tenderCorrected.Value),
        ('R5',$refuteTable,$tenderCorrected.Value,$auroraCorrected.Value),
        ('R6',$refuteTable,$auroraCorrected.Value,$afterRefute.Value),
        ('C1',$compareTable,$afterRefute.Value,$afterFine.Value),
        ('C4',$compareTable,$afterFine.Value,$afterCompare.Value)
    )) {
        Confirm-ChangeLog $entry[1] $entry[0] $branchId $probability $entry[2] $entry[3]
        $effects[$entry[0]] += $probability*($entry[3]-$entry[2])
    }
    $rounded = Round-Cents $afterCompare.Value
    $sens = '| {0} | ${1:F2} | ${2:F2} | ${3:F2} | ${4:F2} |' -f
        $branchId,$sensitivityLow.Value,$sensitivityHigh.Value,$sensitivityDebt.Value,$sensitivityFade.Value
    if (!$compareTable.Contains($sens)) { throw "$branchId sensitivity row differs." }
    $probTotal += $probability
    $fullPrecision += $probability*$afterCompare.Value
    $centPrecision += $probability*$rounded
    $finalRows.Add([pscustomobject]@{ ID=$branchId; name=$comparison.Name; probability=$probability; fair_value=$rounded })
    '{0} Refute {1:F6}, Compare {2:F6}; explicit PV {3:F6}, terminal PV {4:F6}, P11 investment {5:F6}, other PV {6:F6}' -f
        $branchId,$afterRefute.Value,$afterCompare.Value,$afterCompare.Explicit,$afterCompare.TerminalPV,
        $afterCompare.Investment11,$afterCompare.OtherPV
}

if (!$compareTable.Contains('| C2 | B, C | 0.25 / 0.20 → 0.25 / 0.20 | $126.57 / $42.82 → $126.57 / $42.82 |') -or
    !$compareTable.Contains('| C3 | A–D | 0.45 / 0.25 / 0.20 / 0.08 → same | $118.08 / $126.57 / $42.82 / $45.82 → same |')) {
    throw 'Qualitative finding change log differs.'
}
Assert-Near 'Total probability' $probTotal 1d
$distress = Read-PrintedOutcome $compareTable 'E'
$distressValue = [math]::Max(0d,(6d+2d+3d*6d-23d-3.5d-2d)/$reviewShares)
if ($distress.Name -cne 'Creditor Restructuring' -or $distress.Probability -ne $probE -or
    $probE % .01d -ne 0d -or $distressValue -ne $distress.Value) {
    throw 'Distress row differs.'
}
$finalRows.Add([pscustomobject]@{ ID='E'; name=$distress.Name; probability=$probE; fair_value=$distressValue })
Assert-Near 'Weighted value from cents' (Round-Cents $centPrecision) (Round-Cents $fullPrecision) 0d
foreach ($measure in $effects.Keys) {
    $formattedEffect = '{0:+0.00000;-0.00000;0.00000}' -f $effects[$measure]
    $publishedEffect = [regex]::Escape($formattedEffect.Substring(0,1).Replace('-','−')+'$'+$formattedEffect.Substring(1))
    $publishedDocument = if ($measure.StartsWith('R')) { $refuteTable } else { $compareTable }
    if (![regex]::IsMatch($publishedDocument,'(?m)^\| '+$measure+' \| [^\r\n]*'+$publishedEffect+' \|')) {
        throw "$measure weighted effect differs."
    }
    "$measure weighted effect $formattedEffect"
}
'Weighted value full precision {0:F9}; from printed values {1:F6}; final cents {2:F2}' -f $fullPrecision,$centPrecision,(Round-Cents $centPrecision)

$jsonRows = foreach ($printed in $finalRows) {
    $fields = '"name": {0}, "probability": {1:F2}, "fair_value": {2:F2}' -f
        (ConvertTo-Json -InputObject $printed.name -Compress),$printed.probability,$printed.fair_value
    '  {'+$fields+'}'
}
$json = "[`n"+($jsonRows -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $finalRows.Count) { throw 'JSON length mismatch.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $record = $parsed[$i]
    if ((@($record.PSObject.Properties.Name) -join ',') -cne 'name,probability,fair_value' -or
        $record.name -cne $finalRows[$i].name -or [decimal]$record.probability -ne $finalRows[$i].probability -or
        [decimal]$record.fair_value -ne $finalRows[$i].fair_value) { throw "JSON row $i differs." }
}
$json
