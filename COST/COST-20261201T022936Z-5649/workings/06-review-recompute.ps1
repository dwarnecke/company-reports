param([switch]$AsJson)
$ErrorActionPreference = 'Stop'

# Read the original model's input assignments. Its forecast and output code do not run here.
$inputFile = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$modelText = Get-Content -LiteralPath $inputFile -Raw -Encoding utf8
$inputStart = $modelText.IndexOf('# Money is USD billions')
$inputEnd = $modelText.IndexOf('if ([Math]::Abs(')
if ($inputStart -lt 0 -or $inputEnd -le $inputStart) { throw 'Original input section not found.' }
$driverInputs = [scriptblock]::Create($modelText.Substring($inputStart, $inputEnd - $inputStart))
. $driverInputs

# Costco FY2026 Form 10-K, pp. 37, 41, 46, 54 and 59. USD billions.
$fy26 = @{Revenue=303.154d; Cost=264.279d; Sga=27.190d; OtherIncome=0.711d
    Tax=3.025d; Dna=2.674d; Sbc=0.924d; Cfo=15.817d; WorkingFlows=@(-1.153d,2.755d,0.718d)}
$financeLeaseAssets = 1.413d
$goodwill = 0.953d + 0.026d + 0.015d
$deferredTaxAsset = 0.635d
$deferredTaxLiability = 1.066d
$capitalPayable = 0.220d
$findings = @('R1','R2','R3','C1')

function Get-Total($items) {
    $total = 0d
    foreach ($item in $items) { $total += [decimal]$item }
    $total
}

function Assert-Amount([decimal]$actual,[decimal]$expected,[string]$description,[decimal]$tolerance=0.000000001d) {
    if ([Math]::Abs($actual-$expected) -gt $tolerance) {
        throw "$description differs. Recomputed $actual; expected $expected."
    }
}

function Get-DiscountFactors([decimal]$rate,[int]$count) {
    $factor = 1d
    for ($index=0; $index -le $count; $index++) {
        1d/$factor
        $factor *= 1d+$rate
    }
}

$known = @(Get-DiscountFactors 0.10d 2)
Assert-Amount (121d*$known[2]) 100d 'Known discounted value'

$r = $treasuryYield+$equityRiskPremium
$bookSales = $reportedSales+$reportedFees
$bookEbit = $bookSales-$fy26.Cost-$fy26.Sga
$bookIncome = $bookEbit-$interestAugust+$fy26.OtherIncome-$fy26.Tax
Assert-Amount $bookSales $fy26.Revenue 'FY26 revenue'
Assert-Amount (Get-Total $reportedRevenue) $bookSales 'FY26 segment sum'
Assert-Amount $bookEbit 11.685d 'FY26 operating income'
Assert-Amount $bookIncome 9.226d 'FY26 net income'

$physicalCash = $cashInvestAugust-$cardReceivables
$financeDebt = $notesAugust+$finLeaseCurrent+$finLeaseLong
$opLease = $currentOpLease+$longOpLease
$longOperatingPayables = $otherLiabs-$finLeaseLong
$bookOpCA = $currentAssetsAugust-$physicalCash
$bookOpCL = $currentLiabsAugust-$currentNotes-$finLeaseCurrent-$currentOpLease
$openingInvestedCapital = $equityAugust+$financeDebt-$physicalCash+$minimumCash+$blocked
$debtWeight = $financeDebt/$openingInvestedCapital
Assert-Amount ($bookOpCA+$minimumCash+$blocked+$ppeAugust+$opRou+$otherAssets-$bookOpCL-$opLease-$longOperatingPayables) $openingInvestedCapital 'August balance sheet'

$runDays = ($valuationDate-[datetime]'2026-08-30').Days
$nextStub = ($valuationDate.AddYears(1)-[datetime]'2027-08-29').Days
Assert-Amount $runDays $preDateDays 'FY27 elapsed days'
Assert-Amount $nextStub $p1Fy28Days 'FY28 opening days'
$relativeNineWeekGrowth = Get-Total @(for ($i=0; $i -lt 3; $i++) {
    $reportedRevenue[$i]*(1d+$latestNineWeekGeoComp[$i])
})
$seasons = @(for ($i=0; $i -lt 3; $i++) {
    $mix = $reportedRevenue[$i]/$bookSales
    $reportedNine = $latestNineWeeks*$reportedRevenue[$i]*(1d+$latestNineWeekGeoComp[$i])/$relativeNineWeekGrowth
    $feeGrowth = (1d+$fy27FeeMembers[$i])*(1d+$fy27FeeYield[$i])
    $oldNov = $mix*($priorThirteenWeeks-$priorNineWeeks)*29d/28d
    $oldFees = $mix*$priorQuarterFees*$runDays/$priorQuarterDays
    [pscustomobject]@{
        AnnualSales = $reportedNine + $mix*($reportedSales-$priorNineWeeks)*(1d+$fy27PostNineComp[$i]+$fy27PostNineOpening[$i])
        AnnualFees = $mix*$reportedFees*$feeGrowth
        StubSales = $reportedNine + $oldNov*(1d+$novemberGrowthEstimate[$i])
        StubFees = $oldFees*$feeGrowth
        Prior = $mix*$priorNineWeeks+$oldNov+$oldFees
    }
})
$stubRevenue = (Get-Total $seasons.StubSales)+(Get-Total $seasons.StubFees)
$fullYearRevenue = (Get-Total $seasons.AnnualSales)+(Get-Total $seasons.AnnualFees)
$openingRevenue = $bookSales+$stubRevenue-(Get-Total $seasons.Prior)
$workingCashRelease = $cashSourceFraction*$priorQuarterWcCash
$stubCfo = ($priorQuarterCfo-$priorQuarterWcCash)*$stubRevenue/$priorQuarterRevenue+$workingCashRelease
$stubCapex = $planCapexFY27*$priorQuarterCapex/$priorFullYearCapex*$runDays/$priorQuarterDays
$stubDna = $priorQuarterDna*$stubRevenue/$priorQuarterRevenue
$stubNetCash = $stubCfo+$tariffCash-$stubCapex-$quarterlyDividend*$lastBasicShares/1000d-$specialDividend-$knownBuybackEstimate-$awardTaxCash
$excess = $physicalCash+$stubNetCash-$minimumCash-$blocked
$capexP1 = $planCapexFY27-$stubCapex+$estimateCapexFY28*$priorQuarterCapex/$priorFullYearCapex*$nextStub/$priorQuarterDays
$novOpCA = $bookOpCA+$stubAssetBuild
$novOpCL = $bookOpCL+$stubAssetBuild+$workingCashRelease
$novProperty = $ppeAugust+$stubCapex-$stubDna
$openingAssets = $novOpCA+$minimumCash+$blocked+$novProperty+$opRou+$otherAssets
$openingLiabs = $novOpCL+$longOperatingPayables+$opLease
$openingCapital = $openingAssets-$openingLiabs

function Get-Ratio([int]$year,[int[]]$years,[decimal[]]$ratios) {
    for ($j=1; $j -lt $years.Count; $j++) {
        if ($year -le $years[$j]) {
            $weight = ([decimal]($year-$years[$j-1]))/($years[$j]-$years[$j-1])
            return ((1d-$weight)*$ratios[$j-1]+$weight*$ratios[$j])/100d
        }
    }
    throw 'Year exceeds last driver anchor.'
}

function Get-Trading($case) {
    $regions = @('US','CA','Intl')
    $tradeYears = @(2,3,5,10)
    $expenseYears = @(1,2,3,5,10)
    $sales = @($seasons.AnnualSales)
    $fees = @($seasons.AnnualFees)
    for ($period=1; $period -le 10; $period++) {
        $driverPeriod = [Math]::Max($period,2)
        for ($geo=0; $geo -lt $regions.Count; $geo++) {
            $name = $regions[$geo]
            $comp = Get-Ratio $driverPeriod $tradeYears $case["${name}Comp"]
            $openings = Get-Ratio $driverPeriod $tradeYears $case["${name}New"]
            $memberGrowth = Get-Ratio $driverPeriod $tradeYears $case["${name}Members"]
            $feeYield = Get-Ratio $driverPeriod $tradeYears $case.Yield
            $salesFactor = 1d+$comp+$openings
            $feeFactor = (1d+$memberGrowth)*(1d+$feeYield)
            if ($period -eq 1) {
                $sales[$geo] += $seasons[$geo].StubSales*$salesFactor*$nextStub/$runDays-$seasons[$geo].StubSales
                $fees[$geo] += $seasons[$geo].StubFees*$feeFactor*$nextStub/$runDays-$seasons[$geo].StubFees
            } else {
                $sales[$geo] *= $salesFactor
                $fees[$geo] *= $feeFactor
            }
        }
        $merchandise = Get-Total $sales
        $membership = Get-Total $fees
        $media = $sales[0]*(Get-Ratio $period $expenseYears $case.Med)
        $costOfSales = $merchandise*(1d-(Get-Ratio $period $expenseYears $case.Gross)) +
            $media*(1d-(Get-Ratio $period $expenseYears $case.MediaMargin))
        $otherCosts = $merchandise*((Get-Ratio $period $expenseYears $case.Sga)+$sbcRatio)
        $revenue = $merchandise+$membership+$media
        Assert-Amount $revenue ($sales[0]+$fees[0]+$media+$sales[1]+$fees[1]+$sales[2]+$fees[2]) 'Geographic revenue'
        [pscustomobject]@{Revenue=$revenue; Ebit=$revenue-$costOfSales-$otherCosts
            Dna=Get-Ratio $period $expenseYears $case.Dna; Working=Get-Ratio $period $expenseYears $case.WC}
    }
}

function Get-RepricedInterest([datetime]$start,[datetime]$end,[decimal]$coupon) {
    $increment = 0d
    foreach ($note in $maturities) {
        $repricedStart = $note.Date
        if ($start -gt $repricedStart) { $repricedStart = $start }
        if ($end -gt $repricedStart) {
            $fraction = [decimal]($end-$repricedStart).Days/($end-$start).Days
            $increment += ($note.Principal*$coupon-$note.PriorInterest)*$fraction
        }
    }
    $increment
}

function Get-Value($case,$trading,[int]$step,[decimal]$rate,[decimal]$borrowShare,[bool]$holdRatios) {
    $growth = $case.G
    $returnOnNewCapital = $case.R
    $normalReturn = $case.R
    if ($null -eq $case.R) {
        $returnOnNewCapital = $rate
        $normalReturn = $r
    }
    $fixedOtherAssets = $blocked
    $fixedOtherPayables = 0d
    $facilities = $novProperty
    if ($step -ge 1) { $facilities += $financeLeaseAssets }
    if ($step -ge 2) { $fixedOtherAssets += $goodwill }
    if ($step -ge 3) {
        $fixedOtherAssets += $deferredTaxAsset
        $fixedOtherPayables += $deferredTaxLiability
    }
    if ($step -ge 4) { $fixedOtherPayables += $capitalPayable }
    $scalableOtherAssets = $openingAssets-$novOpCA-$minimumCash-$facilities-$fixedOtherAssets
    $scalableOtherPayables = $openingLiabs-$novOpCL-$fixedOtherPayables

    $lastRevenue = $trading[9].Revenue
    $nextRevenue = $lastRevenue*(1d+$growth)
    $terminalWorkingAndOtherGrowth = $growth*($lastRevenue*$trading[9].Working +
        $lastRevenue/$openingRevenue*($scalableOtherAssets+$minimumCash-$scalableOtherPayables))
    $targetInvestment = (1d+$growth)*$trading[9].Ebit*(1d-$taxRate)*$growth/$normalReturn
    $capexAnchor = $trading[9].Dna-$financeLeaseCapitalRatio+($targetInvestment-$terminalWorkingAndOtherGrowth)/$nextRevenue
    $discount = @(Get-DiscountFactors $rate 10)
    $coupon = $treasuryYield+$aaSpread+$case.Spread
    $debt = $financeDebt
    $equity = $openingCapital-$debt
    $capital = $openingCapital
    $previousWorking = $novOpCA+$minimumCash-$novOpCL
    $previousOtherNet = $scalableOtherAssets+$fixedOtherAssets-$scalableOtherPayables-$fixedOtherPayables
    $pv = 0d
    $lastEbit = 0d
    $schedule = @(for ($period=1; $period -le 10; $period++) {
        $start = $valuationDate.AddYears($period-1)
        $end = $valuationDate.AddYears($period)
        $row = $trading[$period-1]
        $revenue = $row.Revenue
        $margin = $row.Ebit/$revenue
        $dnaRatio = $row.Dna
        $workingRatio = $row.Working
        if ($period -eq 1) { $capexRatio = $capexP1/$revenue }
        else { $capexRatio = Get-Ratio $period @(2,3,5,10) ($case.Capex+@($capexAnchor*100d)) }
        if ($period -eq $preFadeYear) {
            $held = @{Margin=$margin; Dna=$dnaRatio; Working=$workingRatio; Capex=$capexRatio}
        }
        if ($holdRatios -and $period -gt $preFadeYear) {
            $margin = $held.Margin
            $dnaRatio = $held.Dna
            $workingRatio = $held.Working
            $capexRatio = $held.Capex
        }
        $scale = $revenue/$openingRevenue
        $periodCapex = $revenue*$capexRatio
        $depreciation = $revenue*$dnaRatio
        $leases = $revenue*$financeLeaseCapitalRatio
        $facilities += $periodCapex-$depreciation+$leases
        $opCurrentAssets = $novOpCA*$scale
        $opCurrentLiabs = $opCurrentAssets-$revenue*$workingRatio
        $operatingCash = $minimumCash*$scale
        $otherOpAssets = $scalableOtherAssets*$scale+$fixedOtherAssets
        $otherOpLiabs = $scalableOtherPayables*$scale+$fixedOtherPayables
        $assets = $opCurrentAssets+$operatingCash+$otherOpAssets+$facilities
        $liabs = $opCurrentLiabs+$otherOpLiabs
        $investedCapital = $assets-$liabs
        $investment = $investedCapital-$capital
        $working = $operatingCash+$opCurrentAssets-$opCurrentLiabs
        $otherNet = $otherOpAssets-$otherOpLiabs
        Assert-Amount $investment ($periodCapex-$depreciation+$working-$previousWorking+$otherNet-$previousOtherNet+$leases) "P$period cash reinvestment"
        $interest = $interestAugust+($debt-$financeDebt)*$coupon+(Get-RepricedInterest $start $end $coupon)
        $lastEbit = $revenue*$margin
        $pretax = $lastEbit-$interest
        $ni = $pretax-[Math]::Max(0d,$pretax)*$taxRate
        $borrowing = $investment*$borrowShare
        $ownerCF = $ni-$investment+$borrowing
        $debt += $borrowing
        $equity += $ni-$ownerCF
        Assert-Amount $assets ($liabs+$debt+$equity) "P$period balance sheet"
        $pv += $ownerCF*$discount[$period]
        $capital = $investedCapital
        $previousWorking = $working
        $previousOtherNet = $otherNet
        [pscustomobject]@{Period=$period; Date=$end.ToString('yyyy-MM-dd'); Revenue=$revenue; Ebit=$lastEbit
            Capex=$periodCapex; Dna=$depreciation; Interest=$interest; Debt=$debt; NI=$ni
            Investment=$investment; Borrowing=$borrowing; OwnerCF=$ownerCF; Discount=$discount[$period]}
    })
    $period11Start = $valuationDate.AddYears(10)
    $terminalInterest = $interestAugust+($debt-$financeDebt)*$coupon+(Get-RepricedInterest $period11Start $period11Start.AddYears(1) $coupon)
    $nopat = $lastEbit*(1d+$growth)*(1d-$taxRate)
    $terminalInvestment = $growth/$returnOnNewCapital*$nopat
    $terminalOwnerCF = $nopat-$terminalInterest*(1d-$taxRate)-$terminalInvestment*(1d-$borrowShare)
    $terminal = $terminalOwnerCF/($rate-$growth)
    $terminalPV = $terminal*$discount[10]
    if (!$holdRatios -and $rate -eq $r) {
        $terminalWorking = $nextRevenue*($workingRatio+$minimumCash/$openingRevenue)
        $terminalOther = $nextRevenue/$openingRevenue*($scalableOtherAssets-$scalableOtherPayables)+$fixedOtherAssets-$fixedOtherPayables
        $termNetFromRatios = $nextRevenue*($capexRatio-$dnaRatio+$financeLeaseCapitalRatio) +
            $terminalWorking-$previousWorking+$terminalOther-$previousOtherNet
        Assert-Amount $termNetFromRatios $terminalInvestment 'P11 reinvestment from steady ratios'
    }
    $value = ($pv+$terminalPV+$excess)*1000d/$shares
    [pscustomobject]@{Value=[Math]::Max(0d,$value); Raw=$value; AnnualPV=$pv; Terminal=$terminal; TerminalPV=$terminalPV
        Nopat11=$nopat; Invest11=$terminalInvestment; Owner11=$terminalOwnerCF; Schedule=$schedule}
}

function Get-Distress([bool]$removeGoodwill,[decimal]$rate) {
    $recoveryOther = $bookOpCA-$inventoryAugust-$otherBookReceivables-$cardReceivables+$otherAssets
    if ($removeGoodwill) { $recoveryOther -= $goodwill }
    $proceeds = $minimumCash+$distress.Inventory*$inventoryAugust+
        $distress.Receivables*($otherBookReceivables+$cardReceivables)+$distress.FixedAssets*$ppeAugust+$distress.OtherAssets*$recoveryOther
    $claims = $financeDebt+$payablesAugust+$distress.OtherCurrentClaims*($bookOpCL-$payablesAugust)+
        $distress.OtherLongClaims*$longOperatingPayables+$distress.LeaseClaims*$opLease+$distress.AdminAndPriority
    $factors = @(Get-DiscountFactors $rate $distress.Time)
    $pv = ($proceeds-$claims)*$factors[-1]
    $raw = $pv*1000d/$shares
    [pscustomobject]@{Value=[Math]::Max(0d,$raw); Raw=$raw; Proceeds=$proceeds; Claims=$claims; PV=$pv}
}

$initialRecovery = Get-Distress $false $r
$finalRecovery = Get-Distress $true $r
$recomputed = @(foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $trading = @(Get-Trading $case)
    $versions = @(0..4 | ForEach-Object { Get-Value $case $trading $_ $r $debtWeight $false })
    $refuteSensitivity = @(
        (Get-Value $case $trading 3 ($r-0.01d) $debtWeight $false).Value
        (Get-Value $case $trading 3 ($r+0.01d) $debtWeight $false).Value
        (Get-Value $case $trading 3 $r 0d $false).Value
        (Get-Value $case $trading 3 $r $debtWeight $true).Value
    )
    [pscustomobject]@{ID=$id; Name=$case.Name; P=$case.Probability; Versions=$versions.Value; Final=$versions[-1]
        RefuteSensitivity=$refuteSensitivity
        Minus=(Get-Value $case $trading 4 ($r-0.01d) $debtWeight $false).Value
        Plus=(Get-Value $case $trading 4 ($r+0.01d) $debtWeight $false).Value
        NoBorrow=(Get-Value $case $trading 4 $r 0d $false).Value
        Hold=(Get-Value $case $trading 4 $r $debtWeight $true).Value}
})
$recomputed += [pscustomobject]@{ID='W6'; Name='Financial Distress'; P=$distress.Probability
    Versions=@($initialRecovery.Value,$initialRecovery.Value,$finalRecovery.Value,$finalRecovery.Value,$finalRecovery.Value)
    Final=$finalRecovery; Minus=(Get-Distress $true ($r-0.01d)).Value; Plus=(Get-Distress $true ($r+0.01d)).Value
    RefuteSensitivity=@((Get-Distress $true ($r-0.01d)).Value,(Get-Distress $true ($r+0.01d)).Value,$finalRecovery.Value,$finalRecovery.Value)
    NoBorrow=$finalRecovery.Value; Hold=$finalRecovery.Value}

# Read the saved stage documents only after recomputing all scenarios.
$runDirectory = Split-Path -Parent $PSScriptRoot
$modelReport = Get-Content -LiteralPath (Join-Path $runDirectory '03-model.md') -Raw -Encoding utf8
$refuteReport = Get-Content -LiteralPath (Join-Path $runDirectory '04-refute.md') -Raw -Encoding utf8
$compareReport = Get-Content -LiteralPath (Join-Path $runDirectory '05-compare.md') -Raw -Encoding utf8
$weighReport = Get-Content -LiteralPath (Join-Path $runDirectory '02-weigh.md') -Raw -Encoding utf8
$rowPattern = '(?m)^\| (W[1-6]) \| ([^|]+) \| ([0-9.]+) \| \$([0-9.]+) \|\s*$'

function Get-PrintedTable([string]$report) {
    $matches = [regex]::Matches($report,$rowPattern)
    if ($matches.Count -ne 6) { throw "Expected six printed outcomes, got $($matches.Count)." }
    foreach ($match in $matches) {
        [pscustomobject]@{ID=$match.Groups[1].Value; Name=$match.Groups[2].Value.Trim()
            P=[decimal]$match.Groups[3].Value; Value=[decimal]$match.Groups[4].Value}
    }
}

$refuteRows = @(Get-PrintedTable $refuteReport)
$compareRows = @(Get-PrintedTable $compareReport)
$modelRows = @(Get-PrintedTable $modelReport)
$printedHistory = @($modelRows,$refuteRows,$compareRows)
$versionIndexes = @(0,3,4)
$checks = 0
for ($table=0; $table -lt $printedHistory.Count; $table++) {
    $seen = @{}
    foreach ($row in $printedHistory[$table]) {
        if ($seen.ContainsKey($row.ID)) { throw "Duplicate ID $($row.ID)." }
        $seen[$row.ID] = $true
        $item = $recomputed | Where-Object ID -eq $row.ID
        if ($item.Name -cne $row.Name -or $item.P -ne $row.P) { throw "Name or probability differs for $($row.ID)." }
        Assert-Amount ([decimal]::Round($item.Versions[$versionIndexes[$table]],2)) $row.Value "Printed value $($row.ID)" 0d
        $checks++
    }
}

$logs = @{}
$pattern = '(?m)^\| (R[123]|C1) \| (W[1-6]) \| ([0-9.]+) \u2192 ([0-9.]+) \| \$([0-9.]+) \u2192 \$([0-9.]+)([^|]*)\|'
$unicodeMinus = [string][char]0x2212
$arrow = [string][char]0x2192
foreach ($match in [regex]::Matches($refuteReport+$compareReport,$pattern)) {
    $key = $match.Groups[1].Value+$match.Groups[2].Value
    if ($logs.ContainsKey($key)) { throw "Duplicate change-log entry $key." }
    $logs[$key] = $match
}
$weighted = @(for ($i=0; $i -lt 5; $i++) {
    Get-Total @($recomputed | ForEach-Object {$_.P*$_.Versions[$i]})
})
$effects = @(for ($i=0; $i -lt $findings.Count; $i++) {
    $finding = $findings[$i]
    $delta = $weighted[$i+1]-$weighted[$i]
    $direction = '+'
    if ($delta -lt 0d) { $direction = $unicodeMinus }
    $displayed = $direction+'$'+('{0:F2}' -f [Math]::Abs($delta))
    $findingReport = $refuteReport
    if ($finding -eq 'C1') { $findingReport = $compareReport }
    if ($findingReport -notmatch ('(?m)^\| '+$finding+' \|[^\r\n]+\| '+[regex]::Escape($displayed)+' \|')) {
        throw "Weighted effect for $finding differs."
    }
    foreach ($item in $recomputed) {
        $key = $finding+$item.ID
        $loggedRecovery = $finding -eq 'R2' -and $item.ID -eq 'W6'
        if ($item.Versions[$i] -eq $item.Versions[$i+1] -and !$loggedRecovery) { continue }
        if (!$logs.ContainsKey($key)) { throw "Missing change-log entry $key." }
        $entry = $logs[$key]
        Assert-Amount ([decimal]$entry.Groups[3].Value) $item.P "$key before probability" 0d
        Assert-Amount ([decimal]$entry.Groups[4].Value) $item.P "$key after probability" 0d
        Assert-Amount ([decimal]$entry.Groups[5].Value) ([decimal]::Round($item.Versions[$i],2)) "$key before value" 0d
        Assert-Amount ([decimal]$entry.Groups[6].Value) ([decimal]::Round($item.Versions[$i+1],2)) "$key after value" 0d
        if ($loggedRecovery) {
            $rawPair = 'unfloored '+$unicodeMinus+'$'+('{0:F2}' -f [Math]::Abs($initialRecovery.Raw))+
                ' '+$arrow+' '+$unicodeMinus+'$'+('{0:F2}' -f [Math]::Abs($finalRecovery.Raw))
            if (!$entry.Groups[7].Value.Contains($rawPair)) { throw 'Change log raw recovery differs.' }
        }
        $logs.Remove($key)
    }
    [pscustomobject]@{Finding=$finding; Effect=$delta; Printed=$displayed}
})
if ($logs.Count -gt 0) { throw 'Unexpected change-log entries.' }

$printedTotal = Get-Total @($compareRows | ForEach-Object {$_.P*$_.Value})
$printWeighted = [decimal]::Round($printedTotal,2)
Assert-Amount (Get-Total $compareRows.P) 1d 'Probability sum'
Assert-Amount $printWeighted ([decimal]::Round($weighted[-1],2)) 'Weighted value from printed rows' 0d
if ($compareReport -notmatch ('(?m)^\| \*\*Total\*\* \| \*\*Probability-weighted fair value\*\* \| \*\*1\.00\*\* \| \*\*\$'+[regex]::Escape(('{0:F2}' -f $printWeighted))+'\*\* \|')) {
    throw 'Published weighted value is different.'
}
foreach ($row in $compareRows) {
    $idAndName = [regex]::Escape("| $($row.ID) | $($row.Name) |")
    $prob = [regex]::Escape(('{0:F2}' -f $row.P))
    if ($weighReport -notmatch ('(?m)^'+$idAndName+'[^\r\n]*\| \*\*'+$prob+'\*\* \|')) {
        throw "Weigh label or probability differs for $($row.ID)."
    }
    if (($row.P -ge 0.10d -and $row.P%0.05d -ne 0d) -or $row.P%0.01d -ne 0d) {
        throw "Probability steps differ for $($row.ID)."
    }
}

$sensitivityPattern = '(?m)^\| (W[1-6]) \| \$([0-9.]+) \| \$([0-9.]+) \| \$([0-9.]+) \| \$([0-9.]+) \|\s*$'
$sensitivityChecks = 0
foreach ($stage in @(@{Report=$refuteReport; Expected=6; Name='Refute'},@{Report=$compareReport; Expected=5; Name='Compare'})) {
    $matches = [regex]::Matches($stage.Report,$sensitivityPattern)
    if ($matches.Count -ne $stage.Expected) { throw "Unexpected $($stage.Name) sensitivity row count." }
    foreach ($match in $matches) {
        $item = $recomputed | Where-Object ID -eq $match.Groups[1].Value
        $sensitivities = @($item.Minus,$item.Plus,$item.NoBorrow,$item.Hold)
        if ($stage.Name -eq 'Refute') { $sensitivities = $item.RefuteSensitivity }
        for ($i=0; $i -lt 4; $i++) {
            Assert-Amount ([decimal]::Round($sensitivities[$i],2)) ([decimal]$match.Groups[$i+2].Value) "$($stage.Name) sensitivity for $($item.ID)" 0d
            $sensitivityChecks++
        }
    }
}

$culture = [cultureinfo]::InvariantCulture
$jsonLines = @(foreach ($row in $compareRows) {
    '  {"name": '+(ConvertTo-Json -InputObject $row.Name -Compress)+
        ', "probability": '+$row.P.ToString('F2',$culture)+', "fair_value": '+$row.Value.ToString('F2',$culture)+'}'
})
$finalJson = "[`n"+($jsonLines -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $finalJson
if ($parsed.Count -ne $compareRows.Count) { throw 'JSON count differs.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    $row = $compareRows[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $item.name -cne $row.Name -or [decimal]$item.probability -ne $row.P -or [decimal]$item.fair_value -ne $row.Value) {
        throw "JSON schema or value differs for $($row.ID)."
    }
}

$results = [pscustomobject]@{Rate=$r; Shares=$shares; L=$debtWeight; Excess=$excess; OpeningCapital=$openingCapital
    FY26Revenue=$bookSales; FY26EBIT=$bookEbit; FY26Income=$bookIncome; FY26Dna=$fy26.Dna; FY26Sbc=$fy26.Sbc
    FY26Cfo=$fy26.Cfo; FY26CashCapex=$priorFullYearCapex; FY26WorkingCash=(Get-Total $fy26.WorkingFlows)
    FY27Revenue=$fullYearRevenue; StubRevenue=$stubRevenue; StubCfo=$stubCfo; StubCapex=$stubCapex; CapexP1=$capexP1
    OpeningRevenue=$openingRevenue; Weighted=$weighted; Effects=$effects; TableChecks=$checks; SensitivityChecks=$sensitivityChecks; PrintedWeighted=$printedTotal
    PriorRecovery=$initialRecovery; Refuted=$refuteRows; Compared=$compareRows; Recomputed=$recomputed; FinalJson=$finalJson}
if ($AsJson) { $results | ConvertTo-Json -Depth 8 -Compress }
else {
    $results | Select-Object -Property * -ExcludeProperty Effects,Recomputed,Refuted,Compared,FinalJson | Format-List
    $effects | Format-Table
    $recomputed | Select-Object ID,P,@{N='Refute';E={$_.Versions[3]}},@{N='Compare';E={$_.Versions[4]}},Minus,Plus,NoBorrow,Hold | Format-Table -AutoSize
    $finalJson
}
