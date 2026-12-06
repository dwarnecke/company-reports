$ErrorActionPreference = 'Stop'

# MarketScreener Nasdaq financials snapshot retrieved November 30, 2026.
# USD millions. FY 2026, FY 2027, FY 2028. Q4 2028 is not published.
$calendarRevenue = [decimal[]]@(43.15,119,359.7)
$calendarIncome = [decimal[]]@(-441.9,-404.4,-271.1)
$calendarEBIT = [decimal[]]@(-447.5,-411.8,-273.9)
$fourthQuarterRevenue = [decimal[]]@(13.73,33.23,($calendarRevenue[2]/4))
$fourthQuarterIncome = [decimal[]]@(-111.9,-107.1,($calendarIncome[2]/4))
$fourthQuarterEBIT = [decimal[]]@(-115,-106,($calendarEBIT[2]/4))
$quarters2027Revenue = [decimal[]]@(10.84,17.61,23.25,33.23)
$quarters2027Income = [decimal[]]@(-114.8,-110.3,-114,-107.1)

# Intellia Q3 2026 Form 10-Q Note 9, Exhibit 10.2 sections 2, 4 and 8, and original lease section 4(a).
$fifthFloorTotal = [decimal]33.9
$fifthFloorDelivery = [datetime]'2026-12-01'
$fifthFloorRentDelayDays = 427
$fifthFloorAbatementDays = 90
$fifthFloorExpiry = [datetime]'2038-11-30'
$fifthFloorRentIndex = [decimal]0.03
$fifthFloorRentIndexMonth = 7

# Public pricing conventions for one-at-a-time diagnostics only.
$fundamentalyticsRate = [decimal]0.12
$fundamentalyticsGrowth = [decimal]0.025
$publishedGrowthRatePath = [decimal[]]@(0.10,0.10,0.10,0.10,0.10,0.097,0.094,0.091,0.088,0.085)
$knownRefuteValue = [decimal]15.743538361

# Import the declarations and engine, leaving the original script immutable.
$refuteText = Get-Content -Encoding UTF8 -Raw (Join-Path $PSScriptRoot '04-refute-dcf.ps1')
$driverEnd = $refuteText.IndexOf('$probTotal = [decimal]0')
if ($driverEnd -lt 0) { throw 'Refute driver boundary was not found.' }
. ([scriptblock]::Create($refuteText.Substring(0, $driverEnd)))

$fifthFloorFirstPayment = $fifthFloorDelivery.AddDays($fifthFloorRentDelayDays+$fifthFloorAbatementDays+1)
$fifthFloorFirstMonth = [datetime]::new($fifthFloorFirstPayment.Year,$fifthFloorFirstPayment.Month,1)
$fifthFloorCash = [decimal[]]::new(12)
$fifthFloorExpense = [decimal[]]::new(12)
$monthlyWeight = [decimal]1
$totalWeight = [decimal]0
for ($month = $fifthFloorFirstMonth; $month -le $fifthFloorExpiry; $month = $month.AddMonths(1)) {
    if ($month -gt $fifthFloorFirstMonth -and $month.Month -eq $fifthFloorRentIndexMonth) {
        $monthlyWeight *= 1 + $fifthFloorRentIndex
    }
    $periodIndex = 12*($month.Year-$fifthFloorDelivery.Year)+$month.Month-$fifthFloorDelivery.Month
    $fifthFloorCash[[int][math]::Floor($periodIndex/12)] += $monthlyWeight
    $totalWeight += $monthlyWeight
}
$committedMonths = 12*($fifthFloorExpiry.Year-$fifthFloorDelivery.Year)+$fifthFloorExpiry.Month-$fifthFloorDelivery.Month+1
for ($i=0; $i -lt $fifthFloorCash.Length; $i++) {
    $fifthFloorCash[$i] *= $fifthFloorTotal/$totalWeight
    $fifthFloorExpense[$i] = $fifthFloorTotal*12/$committedMonths
}
$cashCheck = [decimal]0
foreach ($cashPayment in $fifthFloorCash) { $cashCheck += $cashPayment }
if ([math]::Abs($cashCheck-$fifthFloorTotal) -gt $workingsPrecision -or $fifthFloorCash[0] -ne 0) {
    throw 'Fifth floor lease does not sum to the filed commitment or reflect the abatement.'
}

# Inject the new direct operating lease and independently changeable diagnostic conventions.
$compareEngine = $refuteText.Substring($refuteText.IndexOf('function Get-Value('),$driverEnd-$refuteText.IndexOf('function Get-Value('))
$edits = [ordered]@{
    'function Get-Value([string]$id,[decimal]$r,[int]$revision,[bool]$noNewDebt,[bool]$frozen) {' = @'
function Get-CompareValue([string]$id,[decimal]$r,[decimal]$terminalReturn,[decimal]$growthOverride,[bool]$noNewDebt,[bool]$frozen,[bool]$firmBasis = $false,[decimal[]]$discountPath = $null) {
    $revision = 5
    $fifthFloorNet = [decimal]0
'@
    '    $workingCapital = $wcOpening' = @'
    $debtClaim = [decimal]0
    if ($firmBasis) {
        $noNewDebt = $true
        $debtClaim = $debt
        $debt = [decimal]0
        $undrawn = [decimal]0
    }
    $workingCapital = $wcOpening
'@
    '        $draw = [decimal]0' = @'
        $ebit -= $fifthFloorExpense[$i]
        $fifthFloorInvestment = $fifthFloorCash[$i] - $fifthFloorExpense[$i]
        $fifthFloorNet += $fifthFloorInvestment
        $draw = [decimal]0
'@
    ' + ($endLease-$lease)' = ' + ($endLease-$lease) + $fifthFloorInvestment'
    '        $discountFactor *= 1 + $r' = @'
        $periodDiscount = $r
        if ($discountPath) { $periodDiscount = $discountPath[$i] }
        $discountFactor *= 1 + $periodDiscount
'@
    '$assetCheck = $fixedOpBalances+$workingCapital+$lease+$equipment' = '$assetCheck = $fixedOpBalances+$workingCapital+$lease+$equipment+$fifthFloorNet'
    'WC=$workingCapital; PPE=$equipment; Lease=$lease; Debt=$debt; Equity=$equity' = 'WC=$workingCapital; PPE=$equipment; Lease=($lease+$fifthFloorNet); Debt=$debt; Equity=$equity'
    '$margin = $last.EBIT / $last.Revenue' = '$margin = ($last.EBIT+$fifthFloorExpense[9]) / $last.Revenue'
    '$growth = $op.Growth' = @'
    $growth = $op.Growth
    if ($growthOverride -gt 0) { $growth = $growthOverride }
'@
    '$growth/$r' = '$growth/$terminalReturn'
    '            $periodEbit = $margin*($currentVolume+$tailValue)' = @'
            $periodEbit = $margin*($currentVolume+$tailValue)
            $fifthFloorRunoffInvestment = [decimal]0
            $fifthFloorYear = 9+$future
            if ($fifthFloorYear -lt $fifthFloorExpense.Length) {
                $periodEbit -= $fifthFloorExpense[$fifthFloorYear]
                $fifthFloorRunoffInvestment = $fifthFloorCash[$fifthFloorYear] - $fifthFloorExpense[$fifthFloorYear]
                $fifthFloorNet += $fifthFloorRunoffInvestment
            }
'@
    '$cash = $net-$recurringReinvestment+$futureDraw+$wcReleased' = '$cash = $net-$recurringReinvestment+$futureDraw+$wcReleased-$fifthFloorRunoffInvestment'
    '+$assetAddback)/$shares' = '+$assetAddback-$debtClaim)/$shares'
    '        if ([math]::Abs($cash/$terminalFactor)' = @'
        if ([math]::Abs($fifthFloorNet) -gt $workingsPrecision) { throw "Nonzero expired lease balance for $id." }
        if ([math]::Abs($cash/$terminalFactor)
'@
}
foreach ($source in $edits.Keys) {
    if (!$compareEngine.Contains($source)) { throw "Engine anchor was not found: $source" }
    $compareEngine = $compareEngine.Replace($source,$edits[$source])
}
. ([scriptblock]::Create($compareEngine))

function Get-Rebased([decimal]$year,[decimal]$priorQ4,[decimal]$nextQ4) {
    return $year + ($priorQ4-$nextQ4)/3
}
if ((Get-Rebased 120 27 30) -ne 119) { throw 'Known calendar rebase check failed.' }

$stageStart = [decimal]0
$stageEnd = [decimal]0
$outsideRateStep = [decimal]0
$outsideGrowthStep = [decimal]0
$outsideFirmBasis = [decimal]0
$outsideFirmRateStep = [decimal]0
$outsideFirmGrowthStep = [decimal]0
$outsideGrowthPath = [decimal]0
$weighted = [decimal[,]]::new(2,3)
$result = foreach ($id in $outcomes.Keys) {
    $p = $outcomes[$id][3]
    $old = Get-Value $id $rate 5 $false $false
    $base = Get-CompareValue $id $rate $rate 0 $false $false
    $down = Get-CompareValue $id ($rate-[decimal]0.01) ($rate-[decimal]0.01) 0 $false $false
    $up = Get-CompareValue $id ($rate+[decimal]0.01) ($rate+[decimal]0.01) 0 $false $false
    $noDebt = Get-CompareValue $id $rate $rate 0 $true $false
    $freeze = Get-CompareValue $id $rate $rate 0 $false $true
    $rateOnly = Get-CompareValue $id $fundamentalyticsRate $rate 0 $false $false
    $thenGrowth = Get-CompareValue $id $fundamentalyticsRate $rate $fundamentalyticsGrowth $false $false
    $firmBasis = Get-CompareValue $id $rate $rate 0 $false $false $true
    $firmNewRate = Get-CompareValue $id $fundamentalyticsRate $rate 0 $false $false $true
    $firmNewGrowth = Get-CompareValue $id $fundamentalyticsRate $rate $fundamentalyticsGrowth $false $false $true
    $firmRatePath = Get-CompareValue $id $publishedGrowthRatePath[9] $rate $fundamentalyticsGrowth $false $false $true $publishedGrowthRatePath
    $stageStart += $p * $old.Value
    $stageEnd += $p * $base.Value
    $outsideRateStep += $p * $rateOnly.Value
    $outsideGrowthStep += $p * $thenGrowth.Value
    $outsideFirmBasis += $p * $firmBasis.Value
    $outsideFirmRateStep += $p * $firmNewRate.Value
    $outsideFirmGrowthStep += $p * $firmNewGrowth.Value
    $outsideGrowthPath += $p * $firmRatePath.Value
    if ($base.Rows) {
        for ($i=0; $i -lt 2; $i++) {
            $row = $base.Rows[$i]
            $weighted[$i,0] += $p*$row.Revenue
            $weighted[$i,1] += $p*$row.NetIncome
            $weighted[$i,2] += $p*$row.EBIT
        }
    }
    if ($id -eq 'F') { $mostLikely = $base.Rows }
    [pscustomobject][ordered]@{
        ID=$id; Probability=$p; Old=[math]::Round($old.Value,6); Corrected=[math]::Round($base.Value,6)
        CorrectedRaw=[math]::Round($base.Raw,6); Down=[math]::Round($down.Value,6); Up=[math]::Round($up.Value,6)
        NoNewBorrowing=[math]::Round($noDebt.Value,6); RatiosFrozen=[math]::Round($freeze.Value,6)
    }
}
if ([math]::Abs($stageStart-$knownRefuteValue) -gt [decimal]0.00000001) { throw 'Refute baseline changed.' }

$comparison = for ($i=0; $i -lt 2; $i++) {
    $next = $i+1
    $sales = Get-Rebased $calendarRevenue[$next] $fourthQuarterRevenue[$i] $fourthQuarterRevenue[$next]
    $income = Get-Rebased $calendarIncome[$next] $fourthQuarterIncome[$i] $fourthQuarterIncome[$next]
    $ebit = Get-Rebased $calendarEBIT[$next] $fourthQuarterEBIT[$i] $fourthQuarterEBIT[$next]
    $likely = $mostLikely[$i]
    $gap = $income-$likely.NetIncome
    $scale = ($sales-$likely.Revenue)*$likely.NetIncome/$likely.Revenue
    [pscustomobject][ordered]@{
        P=$next; ConsensusRevenue=$sales; ConsensusNetIncome=$income; ConsensusEPS=$income/$shares
        WeightedRevenue=$weighted[$i,0]; WeightedNetIncome=$weighted[$i,1]; WeightedEPS=$weighted[$i,1]/$shares
        ModalRevenue=$likely.Revenue; ModalNetIncome=$likely.NetIncome; ModalEPS=$likely.NetIncome/$shares
        ModalNetMargin=$likely.NetIncome/$likely.Revenue; Gap=$gap; Scale=$scale; BasisAndMargin=$gap-$scale
        ConsensusBelowEBIT=$income-$ebit; ModalBelowEBIT=$likely.NetIncome-$likely.EBIT
    }
}
[decimal]$quarterSalesSum = 0
[decimal]$quarterIncomeSum = 0
foreach ($quarter in $quarters2027Revenue) { $quarterSalesSum += $quarter }
foreach ($quarter in $quarters2027Income) { $quarterIncomeSum += $quarter }
"Fifth-floor delivery $($fifthFloorDelivery.ToString('yyyy-MM-dd')) | first rent $($fifthFloorFirstPayment.ToString('yyyy-MM-dd')) | funded cash $cashCheck"
'P1-P12 cash rent: ' + (($fifthFloorCash | ForEach-Object { '{0:F5}' -f $_ }) -join ', ')
'As reported quarterly calendar 2027 totals: revenue {0:F2}, net income {1:F2}' -f $quarterSalesSum,$quarterIncomeSum
'Q4-swapped quarterly check P1: revenue {0:F2}, net income {1:F2}' -f (Get-Rebased $quarterSalesSum $fourthQuarterRevenue[0] $fourthQuarterRevenue[1]),(Get-Rebased $quarterIncomeSum $fourthQuarterIncome[0] $fourthQuarterIncome[1])
'Weighted start {0:F9} | C1 effect {1:F9} | corrected {2:F9}' -f $stageStart,($stageEnd-$stageStart),$stageEnd
'Bridge discount only {0:F9} | delta {1:F9} | then g {2:F9} | delta {3:F9}' -f $outsideRateStep,($outsideRateStep-$stageEnd),$outsideGrowthStep,($outsideGrowthStep-$outsideRateStep)
'Bridge firm cash flow {0:F9} | delta {1:F9}' -f $outsideFirmBasis,($outsideFirmBasis-$stageEnd)
'Bridge firm 12% {0:F9} | delta {1:F9} | then g {2:F9} | delta {3:F9} | replace 12% by published path {4:F9} | delta {5:F9}' -f $outsideFirmRateStep,($outsideFirmRateStep-$outsideFirmBasis),$outsideFirmGrowthStep,($outsideFirmGrowthStep-$outsideFirmRateStep),$outsideGrowthPath,($outsideGrowthPath-$outsideFirmGrowthStep)
$result | Format-Table -AutoSize
$comparison | Format-List
