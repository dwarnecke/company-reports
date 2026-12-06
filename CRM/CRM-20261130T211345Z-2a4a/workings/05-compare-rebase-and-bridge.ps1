# USD millions except per-share values. This bridge leaves the source DCF unchanged.
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$refuteScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
. $refuteScript | Out-Null

# November 30 MarketScreener projected income statement, calendar EPS for cross-check.
$street = @{
    FY27Revenue=46296; FY28Revenue=50737; FY29Revenue=55691
    FY27NI=8757; FY28NI=8103; FY29NI=9644
    FY27EPS=[decimal]10.4; FY28EPS=[decimal]9.81; FY29EPS=[decimal]12
    Q427Revenue=12345; Q128Revenue=12205; Q228Revenue=12461; Q328Revenue=12582; Q428Revenue=13515
    Q129Revenue=13381; Q229Revenue=13680
    Q427NI=1487; Q128NI=1781; Q228NI=1888; Q328NI=1951; Q428NI=2127; Q129NI=2187; Q229NI=2302
}

# Salesforce September Investor Day and July 10-Q, SEC exhibits and filing.
$asr = @{ Prepayment=25000; ExpectedAverage=[decimal]182; Initial=103; PriorInitialFraction=[decimal]0.80 }
# Salesforce July 10-Q Note 3 and concentration, Anthropic 424B4 and Form 8-K.
$stake = @{ Portfolio=11324; Fraction=[decimal]0.45; SeriesHPreferred=[decimal]589.0095;
    EquivalentsPerPreferred=10; IPO=[decimal]83; Retention=[decimal]0.75; DistressRetention=[decimal]0.40 }
# February 2026 archive and Beating The Bull published method inputs. Used only below in diagnostics.
$outside = @{ ArchivedWACC=[decimal]0.088; ArchivedHorizon=20; OlderMultiple=@{A=20;B=17;C=12};
    NewerMultiple=@{A=19;B=15;C=10}; OlderShares=[decimal]805 }

$priorShares = $shares
$expectedASR = [decimal]$asr.Prepayment/$asr.ExpectedAverage
$incrementalDelivery = $expectedASR-$asr.Initial
$valuationShares = $priorShares-$incrementalDelivery
$priorShareExpectation = $priorShares-($asr.Initial/$asr.PriorInitialFraction-$asr.Initial)

$oldHolding = [decimal]$stake.Portfolio*$stake.Fraction
$seriesHCommon = $stake.SeriesHPreferred/$stake.EquivalentsPerPreferred
$estimatedHoldingShares = $oldHolding/$seriesHCommon
$grossHoldingIPO = $estimatedHoldingShares*$stake.IPO
$assetAddition = ($grossHoldingIPO-$oldHolding)*$stake.Retention
$excessFinal = $excess-$loopsNetCash+$assetAddition
$openingDebtCompare = $opening.Debt
$compareIds = @('A','B','C')
$coveredWeight = $weights.A+$weights.B+$weights.C

function Get-Weighted($lookup) {
    $sum = [decimal]0
    foreach ($caseId in $compareIds) { $sum += [decimal]$lookup[$caseId]*$weights[$caseId] }
    $sum
}
function Format-Decimal($value,[string]$format='0.0000') {
    ([decimal]$value).ToString($format,[CultureInfo]::InvariantCulture)
}

$updated = @{}
$afterShares = @{}
$oldComparable = @{}
$caseSchedules = @{}
$compareSensitivity = @{}
foreach ($caseId in $compareIds) {
    $driver = $drivers[$caseId]
    $corrected = Get-PayoutPV $driver $r $true $true $false $false $loopsNetCash
    $caseSchedules[$caseId] = $corrected
    $oldComparable[$caseId] = $corrected.Value
    $afterShares[$caseId] = $corrected.Value*$priorShares/$valuationShares
    $updated[$caseId] = ($corrected.Value*$priorShares+$assetAddition)/$valuationShares
    $stress = @(
        (Get-PayoutPV $driver ($r-[decimal]0.01) $true $true $false $false $loopsNetCash).Value
        (Get-PayoutPV $driver ($r+[decimal]0.01) $true $true $false $false $loopsNetCash).Value
        (Get-PayoutPV $driver $r $true $true $true $false $loopsNetCash).Value
        (Get-PayoutPV $driver $r $true $true $false $true $loopsNetCash).Value
    )
    $compareSensitivity[$caseId] = @($stress | ForEach-Object { ($_*$priorShares+$assetAddition)/$valuationShares })
}
$refuteWeighted = Get-Weighted $oldComparable
Assert-Near $refuteWeighted ([decimal]205.56318556349) $maxError 'Compare starts from Refute'
$asrWeighted = Get-Weighted $afterShares
$compareWeighted = Get-Weighted $updated
$dRecomputed = (($distressedEq-$loopsNetCash+($grossHoldingIPO-$oldHolding)*$stake.DistressRetention)*
    (Get-Factor $r 4))/$valuationShares
Assert-Near ([math]::Max([decimal]0,$dRecomputed)) 0 0 'Distress floor'

[pscustomobject]@{
    RefuteShares=$priorShares; ExpectedTotalASR=$expectedASR; IncrementalASR=$incrementalDelivery
    CompareShares=$valuationShares; SharesAtJulyEightyPercent=$priorShareExpectation
    OldStake=$oldHolding; SeriesHCommonEquivalentPrice=$seriesHCommon; ImpliedStakeShares=$estimatedHoldingShares
    GrossStakeAtIPO=$grossHoldingIPO; ExtraExcessAssets=$assetAddition; CorrectedExcess=$excessFinal
    RefuteValue=$refuteWeighted; AfterASR=$asrWeighted; AfterPortfolio=$compareWeighted
    ASREffect=$asrWeighted-$refuteWeighted; PortfolioEffect=$compareWeighted-$asrWeighted
    ValueAtJulyEightyPercent=$compareWeighted*$valuationShares/$priorShareExpectation
    WithoutASRUsingIPO=($refuteWeighted*$priorShares+$coveredWeight*$assetAddition)/$priorShares
    ContentfulPer100=-[decimal]100*$stake.Retention*$coveredWeight/$valuationShares
    DistressedRaw=$dRecomputed
} | Format-List | Out-String

'ID|Old|AfterASR|AfterPortfolio|Minus100|Plus100|NoNewBorrowing|Hold'
foreach ($caseId in $compareIds) {
    @($caseId) + @(@($oldComparable[$caseId],$afterShares[$caseId],$updated[$caseId]) +
        $compareSensitivity[$caseId] | ForEach-Object { Format-Decimal $_ }) -join '|'
}

# Dec-Nov alignment uses full quarters and the observed Q4 fraction.
# FY29 H2 remains an annual consensus residual split using the prior FY forecast's Q4 share.
$fy29H2Revenue = $street.FY29Revenue-$street.Q129Revenue-$street.Q229Revenue
$fy29H2NI = $street.FY29NI-$street.Q129NI-$street.Q229NI
$fy29Q4Revenue = $fy29H2Revenue*([decimal]$street.Q428Revenue/($street.Q328Revenue+$street.Q428Revenue))
$fy29Q4NI = $fy29H2NI*([decimal]$street.Q428NI/($street.Q328NI+$street.Q428NI))

$streetRevenue = [decimal[]]@(
    (([decimal]2*$street.Q427Revenue+$street.Q428Revenue)/3+$street.Q128Revenue+$street.Q228Revenue+$street.Q328Revenue)
    (([decimal]2*$street.Q428Revenue+$fy29Q4Revenue)/3+$street.Q129Revenue+$street.Q229Revenue+
        $fy29H2Revenue-$fy29Q4Revenue)
)
$streetNI = [decimal[]]@(
    (([decimal]2*$street.Q427NI+$street.Q428NI)/3+$street.Q128NI+$street.Q228NI+$street.Q328NI)
    ([decimal]2*$street.Q428NI/3+$street.Q129NI+$street.Q229NI+$fy29H2NI-$fy29Q4NI+$fy29Q4NI/3)
)
# Independent month-stub calculation.
Assert-Near $streetRevenue[1] ([decimal]2*$street.Q428Revenue/3+$street.Q129Revenue+$street.Q229Revenue+
    $fy29H2Revenue-$fy29Q4Revenue+$fy29Q4Revenue/3) $maxError 'FY29 revenue stub'

'Period|Series|Revenue|NetIncome|EPS'
for ($p=0; $p -lt 2; $p++) {
    $salesByCase = @{}
    $incomeByCase = @{}
    foreach ($caseId in $compareIds) {
        $salesByCase[$caseId] = $caseSchedules[$caseId].Years[$p].Revenue
        $incomeByCase[$caseId] = $caseSchedules[$caseId].Years[$p].NI
    }
    $probSales = Get-Weighted $salesByCase
    $probNI = Get-Weighted $incomeByCase
    $diagnostic = [ordered]@{
        'Rebased reported-basis consensus'=@($streetRevenue[$p],$streetNI[$p])
        'Weighted A-C contribution'=@($probSales,$probNI)
        'Weighted conditional on A-C'=@(($probSales/$coveredWeight),($probNI/$coveredWeight))
        'B most likely'=@($salesByCase.B,$incomeByCase.B)
    }
    foreach ($entry in $diagnostic.GetEnumerator()) {
        $sales,$income = $entry.Value
        @(($p+1),$entry.Key,(Format-Decimal $sales),(Format-Decimal $income),(Format-Decimal ($income/$valuationShares))) -join '|'
    }
    $scale = ($streetRevenue[$p]-$salesByCase.B)*($incomeByCase.B/$salesByCase.B)
    $gap = $streetNI[$p]-$incomeByCase.B
    "Gap $($p+1) | $(Format-Decimal $gap) | Scale $(Format-Decimal $scale) | Basis + margin $(Format-Decimal ($gap-$scale))"
}
[pscustomobject]@{
    FY29H2Revenue=$fy29H2Revenue; FY29H2NI=$fy29H2NI; FY29Q4Revenue=$fy29Q4Revenue; FY29Q4NI=$fy29Q4NI
    FY28AnnualMinusQRevenue=$street.FY28Revenue-($street.Q128Revenue+$street.Q228Revenue+$street.Q328Revenue+$street.Q428Revenue)
    FY28AnnualMinusQNI=$street.FY28NI-($street.Q128NI+$street.Q228NI+$street.Q328NI+$street.Q428NI)
    FY27RatioShares=[decimal]$street.FY27NI/$street.FY27EPS; FY28RatioShares=[decimal]$street.FY28NI/$street.FY28EPS
    FY29RatioShares=[decimal]$street.FY29NI/$street.FY29EPS
} | Format-List | Out-String

# Unlevered cash flow matches the external methodology, using our own earnings and reinvestment.
function Get-FirmBridge([decimal]$firmRate,[bool]$returnAtWACC,[int]$terminalYear) {
    $result = @{}
    foreach ($caseId in $compareIds) {
        $value = $caseSchedules[$caseId]
        $pv = [decimal]0
        foreach ($year in $value.Years) {
            $tax = $common.StableTax
            if ($year.Year -le 2) { $tax = $common.InterimTax }
            $nopat = $year.EBIT*(1-$tax)
            $pv += ($nopat-$year.NetInvestment)*(Get-Factor $firmRate $year.Year)
        }
        $nopat = $value.Years[9].EBIT*(1-$common.StableTax)
        for ($yearNumber=11; $yearNumber -le $terminalYear; $yearNumber++) {
            $nopat *= 1+$value.G
            $return = $value.R+($firmRate-$value.R)*[decimal]($yearNumber-10)/($terminalYear-10)
            $pv += $nopat*(1-$value.G/$return)*(Get-Factor $firmRate $yearNumber)
        }
        $terminalR = $value.R
        if ($returnAtWACC) { $terminalR = $firmRate }
        $nextNopat = $nopat*(1+$value.G)
        $pv += ($nextNopat*(1-$value.G/$terminalR)/($firmRate-$value.G))*(Get-Factor $firmRate $terminalYear)
        $result[$caseId] = [math]::Max([decimal]0,(($pv+$excessFinal-$openingDebtCompare)/$valuationShares))
    }
    Get-Weighted $result
}

function Get-MultipleBridge($multiples,[decimal]$denominator,[bool]$adjustEarnings) {
    $result = @{}
    foreach ($caseId in $compareIds) {
        $driver = $drivers[$caseId]
        $caseYears = $caseSchedules[$caseId].Years
        $fiscalIncome = [decimal]0
        foreach ($position in @(0,1)) {
            $year = $caseYears[$position]
            $months = 10
            if ($position -eq 1) { $months = 2 }
            $income = $year.NI
            if ($adjustEarnings) {
                $sbc = $year.Revenue*(Get-Rate $driver.SBC $year.Year)
                $purchasedDA = $year.DA-$year.Revenue*(Get-Rate $driver.PPEda $year.Year)
                $restruct = $year.Revenue*(Get-Rate $driver.Restruct $year.Year)+(Get-Rate $driver.Integration $year.Year)
                $income += ($sbc+$purchasedDA+$restruct)*(1-$common.InterimTax)
            }
            $fiscalIncome += $income*[decimal]$months/12
        }
        $result[$caseId] = $multiples[$caseId]*$fiscalIncome/$denominator
    }
    Get-Weighted $result
}

$currentFirm = Get-FirmBridge $r $false 10
$currentNoRONIC = Get-FirmBridge $r $true 10
$archivedRate = Get-FirmBridge $outside.ArchivedWACC $true 10
$archivedLong = Get-FirmBridge $outside.ArchivedWACC $true $outside.ArchivedHorizon
$newMethod = Get-MultipleBridge $outside.NewerMultiple $valuationShares $false
$newAdjusted = Get-MultipleBridge $outside.NewerMultiple $valuationShares $true
$oldMethod = Get-MultipleBridge $outside.OlderMultiple $valuationShares $false
$oldAdjusted = Get-MultipleBridge $outside.OlderMultiple $valuationShares $true
$oldShareMethod = Get-MultipleBridge $outside.OlderMultiple $outside.OlderShares $true
$bridgeRows = [ordered]@{
    'Morningstar FCFF basis'=@($currentFirm,$compareWeighted)
    'Morningstar terminal R equals WACC'=@($currentNoRONIC,$currentFirm)
    'Historic Morningstar WACC'=@($archivedRate,$currentNoRONIC)
    'Historic Morningstar P20 proxy'=@($archivedLong,$archivedRate)
    'Late November multipliers'=@($newMethod,$compareWeighted)
    'Late November adjusted earnings proxy'=@($newAdjusted,$newMethod)
    'November 2 multipliers'=@($oldMethod,$compareWeighted)
    'November 2 adjusted earnings proxy'=@($oldAdjusted,$oldMethod)
    'November 2 share count'=@($oldShareMethod,$oldAdjusted)
}
'Convention|Value|Change'
foreach ($row in $bridgeRows.GetEnumerator()) {
    $bridged,$openingValue = $row.Value
    "$($row.Key)|$(Format-Decimal $bridged)|$(Format-Decimal ($bridged-$openingValue))"
}

