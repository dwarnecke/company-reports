param([switch]$AuditRows)
$ErrorActionPreference = 'Stop'

# Import only the previously documented inputs, through Reinforce's adjustments.
# The forecast, discounting and valuation functions below are independent.
$Stage = 'Refute'
$inputFile = Join-Path $PSScriptRoot '05-refute-dcf.ps1'
$inputText = Get-Content -Raw -LiteralPath $inputFile
$firstInput = $inputText.IndexOf('# Source data')
$endOfInputs = $inputText.IndexOf('$tol =')
if ($firstInput -lt 0 -or $endOfInputs -le $firstInput) {
    throw 'Could not locate documented forecast assumptions'
}
. ([scriptblock]::Create($inputText.Substring($firstInput,$endOfInputs-$firstInput)))

$periodMonths = 12
$fiscalCrossingMonths = 4
$monthsAfterFilingBeforeValuation = 1
$oldFiscalMonths = 9
$severancePlan = [decimal]'0.060'
$severanceRecognizedFY26 = [decimal]'0.049'
$severanceRecognizedOctober = [decimal]'0.004'
$severancePaidFY26 = [decimal]'0.018'
$severancePaidOctober = [decimal]'0.006'
$currency = [cultureinfo]::InvariantCulture
$tolerance = [decimal]'0.000000001'
$rounding = [MidpointRounding]::ToEven

function Confirm-Near([decimal]$Actual,[decimal]$Expected,[string]$What) {
    if ([math]::Abs($Actual-$Expected) -gt $tolerance) {
        throw "$What differs: $Actual versus $Expected"
    }
}

function Get-Total($Numbers) {
    $result = [decimal]0
    foreach ($number in $Numbers) { $result += [decimal]$number }
    return $result
}

function Get-DiscountFactor([decimal]$RequiredReturn,[int]$Years) {
    $presentFactor = [decimal]1
    $oneYearFactor = [decimal]1/(1+$RequiredReturn)
    for ($j=0; $j -lt $Years; $j++) { $presentFactor *= $oneYearFactor }
    return $presentFactor
}

Confirm-Near ([decimal]121*(Get-DiscountFactor ([decimal]'0.10') 2)) 100 'Known discount check'

$ttm = @{}
foreach ($historical in $oldHistory.GetEnumerator()) {
    $values = $historical.Value
    $ttm[$historical.Key] = ([decimal]$values[0] - $values[2] + $values[1])/1000
}
$ttm.WC = ((Get-Total $historicWorkingCash[2])-(Get-Total $historicWorkingCash[0])-(Get-Total $historicWorkingCash[1]))/1000
$ttmFreeCash = $ttm.CFO-$ttm.Capex-$ttm.EquityPay
Confirm-Near (Get-Total $amort) $intangibleFiled 'Filed amortization schedule'

$novemberAmort = $amort[0]*$monthsAfterFilingBeforeValuation/$oldFiscalMonths
$openingIntangibles = $intangibleFiled-$novemberAmort
$decemberOtherAssets = $misc0+$netTax0-$carryingClaims
$openingCapital = $cashNeeded+$wc0+$ppe0+$goodwill0+$openingIntangibles+$decemberOtherAssets
Confirm-Near $openingCapital ($bookEquity-$excess-$novemberAmort+$note) 'Opening operating capital before timing correction'

function Get-ExpenseRatios($Knots,[int]$Year) {
    $previous = $Knots[0]
    foreach ($anchor in $Knots) {
        if ($Year -eq $anchor[0]) { return $anchor }
        if ($Year -lt $anchor[0]) {
            $mix = ([decimal]$Year-$previous[0])/($anchor[0]-$previous[0])
            for ($col=0; $col -lt $anchor.Count; $col++) {
                $previous[$col]+($anchor[$col]-$previous[$col])*$mix
            }
            return
        }
        $previous = $anchor
    }
    throw "No cost input in P$Year"
}

function Get-LegacyAmortization([int]$Year) {
    $lastFiscal = $amort[$Year-1]
    $nextFiscal = $amort[$Year]
    $nextPortion = [decimal]$nextFiscal*$fiscalCrossingMonths/$periodMonths
    if ($Year -eq 1) { return $openingIntangibles-($intangibleFiled-$lastFiscal)+$nextPortion }
    return [decimal]$lastFiscal*($periodMonths-$fiscalCrossingMonths)/$periodMonths+$nextPortion
}

function Get-OperatingForecast($Path) {
    $lastSegments = [decimal[]]::new(5)
    $previousSales = $ttm.Revenue
    $computePlant = [decimal]0
    for ($year=1; $year -le $Path.Years; $year++) {
        $segments = [decimal[]]::new(5)
        for ($i=0; $i -lt 4; $i++) {
            if ($year -eq 1) {
                $stub = $currentQuarter[$i] + $q2Plan[$i]*$monthsAfterFilingBeforeValuation/3
                $segments[$i] = $Path.FY27[$i]+$stub*$Path.StubGrowth[$i]/100
            } else {
                $growth = if ($year -le 10) {
                    $Path.RevenueGrowth[$i][$year-2]
                } else {
                    $startGrowth = $Path.RevenueGrowth[$i][8]
                    $startGrowth+($Path.Fade[$i]-$startGrowth)*($year-10)/10
                }
                $segments[$i] = $lastSegments[$i]*(1+$growth/100)
            }
        }
        $segments[4] = if ($year -le 10) { $Path.Compute[$year-1] }
            elseif ($Path.Id -eq 'D') { $lastSegments[4]*(1+$Path.ComputeFade[$year-11]/100) }
            else { $lastSegments[4]*(1+$g) }
        $sales = Get-Total $segments
        $computeSales = $segments[4]
        $coreSales = $sales-$computeSales
        $ratios = @(Get-ExpenseRatios $Path.Knots $year)
        $grossBeforeExpenses = [decimal]0
        for ($i=0; $i -lt $segments.Count; $i++) {
            $grossBeforeExpenses += $segments[$i]*$ratios[$i+1]/100
        }
        $stockPay = $coreSales*$ratios[9]/100+$computeSales*[decimal]'0.07'
        $cashCoreCostRate = (Get-Total $ratios[6..8])/100
        $acquisitionAnnualCharge = $purchaseIdentified/$purchaseLife
        $acquisitionAmort = if ($year -in 1,($purchaseLife+1)) { $acquisitionAnnualCharge/2 }
            elseif ($year -le $purchaseLife) { $acquisitionAnnualCharge }
            else { [decimal]0 }
        $legacyAmort = Get-LegacyAmortization $year
        $totalAmort = $legacyAmort+$acquisitionAmort
        $recurringEbit = $grossBeforeExpenses-$coreSales*$cashCoreCostRate-
            $computeSales*[decimal]'0.22'-$stockPay-[decimal]$dealOpCosts[$year-1]
        $ebit = $recurringEbit-$totalAmort
        $computeCapex = if ($year -eq 1) { $Path.ComputeCapex1 }
            elseif ($Path.Id -eq 'D') { $computeSales*$computeCapexRates[$year-1]/100 }
            else { $computeSales*$computeSmallCapexRate }
        $computeDa = $computePlant*$computeDepOpeningRate+$computeCapex*$computeDepCurrentRate
        $computePlant += $computeCapex-$computeDa
        $coreWorkingRate = $ratios[12]/100
        $computeDelta = $computeSales-$lastSegments[4]
        $salesDelta = $sales-$previousSales
        $working = ($salesDelta-$computeDelta)*$coreWorkingRate+$computeDelta*$computeWC
        if ($Path.Id -eq 'C') { $working += [decimal]$leakageC[$year-1] }
        [pscustomobject]@{
            Year=$year; Sales=$sales; Segments=$segments; Ratios=$ratios; Ebit=$ebit
            RecurringEbit=$recurringEbit; Amort=$totalAmort; Working=$working
            Capex=($computeCapex+$coreSales*$ratios[10]/100)
            ProductiveDa=($computeDa+$coreSales*$ratios[11]/100)
            BalanceCash=($salesDelta*$cashRatio); GrowthCapex=($sales*$ratios[13]/100)
            CoreWorkingRate=$coreWorkingRate
        }
        $lastSegments = $segments
        $previousSales = $sales
    }
}

function Get-ReviewedValue($Path,$Forecast,[int]$Step,[decimal]$RequiredReturn,
    [switch]$NoBorrowing,[switch]$FreezeRatios) {
    $hasAmortCorrection = $Step -ge 4
    $newCapitalReturn = if ($Path.Id -eq 'D' -and $Step -ge 5) { $revisedComputeReturn }
        elseif ($Path.R -eq 0) { $RequiredReturn }
        else { $Path.R }
    $planReturn = if ($Path.R -eq 0) { $rate } else { $newCapitalReturn }
    $leverage = if ($NoBorrowing) { [decimal]0 } else { $debtFraction }
    $normal = if ($FreezeRatios) { $Forecast[$Path.PreFade-1] } else { $Forecast[-1] }
    $recurringMargin = if ($hasAmortCorrection) { $normal.RecurringEbit/$normal.Sales }
        else { $normal.Ebit/$normal.Sales }
    $coreShare = 1-$normal.Segments[4]/$normal.Sales
    $workingRate = $coreShare*$normal.CoreWorkingRate+(1-$coreShare)*$computeWC
    $daAtAnchor = $normal.ProductiveDa
    if (!$hasAmortCorrection) { $daAtAnchor += $normal.Amort }
    $netPlantRate = ($normal.Capex-$daAtAnchor)/$normal.Sales
    $targetOtherRate = $g*((1-$normalizedTax)*$recurringMargin/$planReturn-
        ($workingRate+$cashRatio)/(1+$g))-$netPlantRate

    $novemberJudgment = if ($Step -ge 6) {
        $latestQuarterJudgmentInterest*$monthsAfterFilingBeforeValuation/3
    } else { [decimal]0 }
    $debt = $note
    $capitalBalance = $openingCapital-$novemberJudgment
    $equity = $bookEquity-$excess-$novemberAmort-$novemberJudgment
    $cashBalance = $cashNeeded
    $workingBalance = $wc0
    $plantBalance = $ppe0
    $purchasedBalance = $openingIntangibles
    $goodwill = $goodwill0
    $otherBalance = $decemberOtherAssets-$novemberJudgment
    $pvOwner = [decimal]0
    $lastSales = $ttm.Revenue
    $judgmentFinanced = $novemberJudgment
    $rows = foreach ($period in $Forecast) {
        $year = $period.Year
        $capex = $period.Capex
        $da = $period.ProductiveDa
        $wc = $period.Working
        $ebit = $period.Ebit
        if ($FreezeRatios -and $year -gt $Path.PreFade) {
            $capex = $period.Sales*$normal.Capex/$normal.Sales
            $da = $period.Sales*$daAtAnchor/$normal.Sales
            $ebit = $period.Sales*$recurringMargin
            if ($hasAmortCorrection) { $ebit -= $period.Amort }
            else { $da -= $period.Amort }
            $wc = ($period.Sales-$lastSales)*$workingRate
        }
        if ($Step -ge 2 -and $year -eq $severanceYear) { $wc += $accruedSeverance }
        $openingInterest = if ($year -eq 1) { [decimal]0 } else { $debt*$Path.Rate }
        $preTax = $ebit-$openingInterest
        $tax = [math]::Max([decimal]0,$preTax)*$normalizedTax
        $taxAssetCash = [math]::Min($tax,[decimal]$taxRelease[$year-1])
        $judgmentCharge = [decimal]0
        if ($Step -ge 3 -and $year -le $judgmentPaymentYear) {
            $months = if ($Step -ge 6) { $periodMonths } else { $judgmentMonthsByPeriod[$year-1] }
            $judgmentCharge = $latestQuarterJudgmentInterest*$months/3
            $judgmentFinanced += $judgmentCharge
        }
        $income = $preTax-$tax-$judgmentCharge
        $claimsCash = [decimal]$claimsSettlement[$year-1]
        if ($year -eq $judgmentPaymentYear) { $claimsCash += $judgmentFinanced }
        $newAcquisition = if ($year -eq 1) { $purchasePrice } else { [decimal]0 }
        $cashFromAsset = [decimal]0
        if ($Step -ge 1 -and $year -eq $usTaxReceiptYear) { $cashFromAsset += $usTaxReceipt }
        if ($Step -ge 1 -and $year -eq $israelGrantReceiptYear) { $cashFromAsset += $israelGrantReceipt }
        $transitionWeight = [math]::Max([decimal]0,([decimal]$year-$Path.Years+$lastFadeYears)/$lastFadeYears)
        $routineGrowth = $period.GrowthCapex*(1-$transitionWeight)+$period.Sales*$targetOtherRate*$transitionWeight
        $otherInvestment = $routineGrowth+$claimsCash-$judgmentCharge-$taxAssetCash-$cashFromAsset+$newAcquisition
        $netPlant = $capex-$da
        $workingCash = $wc+$period.BalanceCash
        $netInvestment = $netPlant-$period.Amort+$workingCash+$otherInvestment
        $borrowing = [math]::Max(-$debt,$leverage*($netInvestment-$newAcquisition))
        $owner = $income-$netInvestment+$borrowing
        $debt += $borrowing
        $equity += $income-$owner
        $capitalBalance += $netInvestment
        $otherBalance += $otherInvestment-$newAcquisition
        $cashBalance += $period.BalanceCash
        $workingBalance += $wc
        $plantBalance += $netPlant
        $purchasedBalance -= $period.Amort
        if ($year -eq 1) {
            $purchasedBalance += $purchaseIdentified
            $goodwill += $newAcquisition-$purchaseIdentified
        }
        $assetSum = $cashBalance+$workingBalance+$plantBalance+$purchasedBalance+$goodwill+$otherBalance
        Confirm-Near $assetSum $capitalBalance "$($Path.Id) P$year capital roll"
        Confirm-Near $assetSum ($debt+$equity) "$($Path.Id) P$year balance sheet"
        Confirm-Near ($income+$da+$period.Amort-$capex-$workingCash-$otherInvestment+$borrowing) $owner "$($Path.Id) P$year owner cash flow"
        $present = $owner*(Get-DiscountFactor $RequiredReturn $year)
        $pvOwner += $present
        [pscustomobject]@{
            Period=$year; Sales=$period.Sales; Income=$income; NetInvestment=$netInvestment
            Owner=$owner; EndDebt=$debt; OtherInvestment=$otherInvestment
            JudgmentExpense=$judgmentCharge; ClaimPayment=$claimsCash; Borrowing=$borrowing
        }
        $lastSales = $period.Sales
    }
    $terminalSales = $Forecast[-1].Sales*(1+$g)
    $terminalNopat = $terminalSales*$recurringMargin*(1-$normalizedTax)
    $terminalInvestment = $terminalNopat*$g/$newCapitalReturn
    if ($RequiredReturn -eq $rate) {
        $investmentByDrivers = $terminalSales*($netPlantRate+$targetOtherRate) +
            ($terminalSales-$Forecast[-1].Sales)*($workingRate+$cashRatio)
        Confirm-Near $terminalInvestment $investmentByDrivers "$($Path.Id) terminal investment"
    }
    $terminalIncome = $terminalNopat-$debt*$Path.Rate*(1-$normalizedTax)
    $terminalOwner = $terminalIncome-$terminalInvestment*(1-$leverage)
    $terminalValue = $terminalOwner/($RequiredReturn-$g)
    $terminalPv = $terminalValue*(Get-DiscountFactor $RequiredReturn $Path.Years)
    $tail = [decimal]0
    if ($hasAmortCorrection) {
        for ($year=$Path.Years+1; $year -le $amort.Count; $year++) {
            $tail += (Get-LegacyAmortization $year)*$normalizedTax*(Get-DiscountFactor $RequiredReturn $year)
        }
    }
    $unfloored = ($pvOwner+$terminalPv+$tail+$excess)/$shareCount
    [pscustomobject]@{
        Rows=$rows; OpenCapital=($openingCapital-$novemberJudgment); TailPv=$tail
        PvExplicit=$pvOwner; TerminalNopat=$terminalNopat; TerminalInvestment=$terminalInvestment
        TerminalOwner=$terminalOwner; TerminalValue=$terminalValue; TerminalPv=$terminalPv
        Unfloored=$unfloored; PerShare=[math]::Max([decimal]0,$unfloored)
    }
}

$nameById = [ordered]@{}
$probById = @{}
$forecastById = @{}
foreach ($path in $paths) {
    $nameById[$path.Id] = $path.Name
    $probById[$path.Id] = $path.P
    $forecastById[$path.Id] = @(Get-OperatingForecast $path)
}
$nameById.E = 'Financial restructuring'
$probById.E = $estateOdds
$estateResidual = (Get-Total $recoveryAssets)-(Get-Total $recoveryClaims)
$estateUnfloored = $estateResidual*(Get-DiscountFactor $rate $estateYears)/$shareCount
$estate = [math]::Max([decimal]0,$estateUnfloored)
Confirm-Near (Get-Total $probById.Values) 1 'Probabilities'
foreach ($probability in $probById.Values) {
    $stepSize = if ($probability -lt [decimal]'0.10') { [decimal]'0.01' } else { [decimal]'0.05' }
    Confirm-Near ($probability % $stepSize) 0 'Probability increment'
}

$publishedCompare = [decimal[]]@('93.9458','42.1997','14.1495','81.2548','0.0000')
$stepNames = @('Before Refute','R1','R2','R3','R4','R5','V1')
$allRuns = foreach ($findingStep in 0..6) {
    $cases = @{}
    foreach ($path in $paths) {
        $cases[$path.Id] = Get-ReviewedValue $path $forecastById[$path.Id] $findingStep $rate
    }
    $weighted = $probById.E*$estate
    foreach ($id in $cases.Keys) { $weighted += $cases[$id].PerShare*$probById[$id] }
    [pscustomobject]@{ Name=$stepNames[$findingStep]; Values=$cases; Weighted=$weighted }
}

function Get-LogNumber([string]$Cell,[int]$Position) {
    $numeric = [regex]::Matches($Cell,'[0-9]+\.[0-9]+')
    if ($numeric.Count -ne 2) { throw "Invalid stage change log cell: $Cell" }
    return [decimal]::Parse($numeric[$Position].Value,$currency)
}

$logsVerified = @{}
foreach ($reportStem in '05-refute','06-compare') {
    $reportPath = Join-Path (Split-Path -Parent $PSScriptRoot) ($reportStem+'.md')
    $reportText = Get-Content -Raw -Encoding UTF8 -LiteralPath $reportPath
    $logStart = $reportText.IndexOf('## Change log')
    if ($logStart -lt 0) { throw "Missing stage change log: $reportStem" }
    $recordLines = $reportText.Substring($logStart) -split '\r?\n'
    foreach ($line in $recordLines) {
        if ($line -notmatch '^\| (R[1-5]|C1) \| ([A-D]) \|') { continue }
        $finding = $Matches[1]
        $id = $Matches[2]
        $cells = $line -split '\|'
        $beforeStep = if ($finding -eq 'C1') { 5 } else { [int]$finding.Substring(1)-1 }
        $afterStep = if ($finding -eq 'C1') { 5 } else { $beforeStep+1 }
        $before = $allRuns[$beforeStep].Values[$id].PerShare
        $after = $allRuns[$afterStep].Values[$id].PerShare
        Confirm-Near (Get-LogNumber $cells[3] 0) $probById[$id] "$finding $id prior probability"
        Confirm-Near (Get-LogNumber $cells[3] 1) $probById[$id] "$finding $id next probability"
        Confirm-Near (Get-LogNumber $cells[4] 0) ([math]::Round($before,2,$rounding)) "$finding $id before"
        Confirm-Near (Get-LogNumber $cells[4] 1) ([math]::Round($after,2,$rounding)) "$finding $id after"
        $key = "$finding $id"
        if ($logsVerified.ContainsKey($key)) { throw "Duplicate stage change log entry for $key" }
        $logsVerified[$key] = $true
    }
}
for ($stageFinding=1; $stageFinding -le 5; $stageFinding++) {
    foreach ($path in $paths) {
        $id = $path.Id
        $before = $allRuns[$stageFinding-1].Values[$id].PerShare
        $after = $allRuns[$stageFinding].Values[$id].PerShare
        if ([math]::Abs($after-$before) -gt $tolerance -and !$logsVerified.ContainsKey("R$stageFinding $id")) {
            throw "Missing Refute change log for R$stageFinding $id"
        }
        if (!$logsVerified.ContainsKey("C1 $id")) { throw "Missing C1 entry for $id" }
    }
}
"Stage change log entries verified: $($logsVerified.Count)"

$previousWeight = $allRuns[0].Weighted
foreach ($run in $allRuns) {
    '{0,-15} weighted={1:F12} effect={2:+0.000000000000;-0.000000000000;0.000000000000}' -f
        $run.Name,$run.Weighted,($run.Weighted-$previousWeight)
    $previousWeight = $run.Weighted
}
'TTM ' + (($ttm.GetEnumerator() | Sort-Object Key | ForEach-Object { "$($_.Key)=$($_.Value)" }) -join '  ')
"CFO less capex and SBC $ttmFreeCash; estate residual $estateResidual; estate raw per share $estateUnfloored"
$severanceUnrecognized = $severancePlan-$severanceRecognizedFY26-$severanceRecognizedOctober
$severanceUnfundedCash = $accruedSeverance+$severanceUnrecognized
$severanceNonCash = $severanceRecognizedFY26+$severanceRecognizedOctober-$severancePaidFY26-
    $severancePaidOctober-$accruedSeverance
'R2 source reconciliation: accrued={0:F6}; remaining expense={1:F6}; previously recognized noncash={2:F6}; remaining cash upper bound={3:F6}' -f
    $accruedSeverance,$severanceUnrecognized,$severanceNonCash,$severanceUnfundedCash
$reopenedBenchmark = ($peerEbit-$peerIPGain)*(1-$normalizedTax)/((Get-Total $peerAssets)/2)
$endD = $forecastById.D[-1]
$endRatios = $endD.Ratios
$commonCost = Get-Total $endRatios[6..9]
$protectedEbit = ($endD.Segments[0]*($endRatios[1]-$commonCost)+$endD.Segments[2]*($endRatios[3]-$commonCost))/100
$positiveEbit = $protectedEbit + $endD.Segments[1]*($endRatios[2]-$commonCost)/100 +
    $endD.Segments[4]*($endRatios[5]-29)/100
$protectedShare = $protectedEbit/$positiveEbit
$combinedReturn = 1/($protectedShare/$reopenedBenchmark+(1-$protectedShare)/$rate)
'R5 benchmark={0:P8}; protected EBIT share={1:P8}; combined return={2:P8}' -f $reopenedBenchmark,$protectedShare,$combinedReturn

$jsonRows = foreach ($id in $nameById.Keys) {
    $display = if ($id -eq 'E') { $estate } else { $allRuns[-1].Values[$id].PerShare }
    [pscustomobject][ordered]@{
        name=$nameById[$id]; probability=$probById[$id]
        fair_value=[math]::Round($display,2,$rounding)
    }
}
$jsonLines = foreach ($row in $jsonRows) {
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
        (ConvertTo-Json -InputObject $row.name -Compress),
        $row.probability.ToString('F2',$currency),
        $row.fair_value.ToString('F2',$currency)
}
$lineBreak = [Environment]::NewLine
$json = '['+$lineBreak+($jsonLines -join (','+$lineBreak))+$lineBreak+']'
$fromJson = ConvertFrom-Json -InputObject $json
$printedWeighted = [decimal]0
$j = 0
foreach ($id in $nameById.Keys) {
    $row = $fromJson[$j]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $row.name -cne $nameById[$id] -or [decimal]$row.probability -ne $probById[$id]) {
        throw "Wrong JSON record for $id"
    }
    Confirm-Near ([decimal]$row.fair_value) $jsonRows[$j].fair_value "$id serialized value"
    $prior = if ($id -eq 'E') { $estate } else { $allRuns[5].Values[$id].PerShare }
    Confirm-Near ([math]::Round($prior,4,$rounding)) $publishedCompare[$j] "$id published Compare value"
    '{0} Refute and Compare={1:F10}; reviewed={2:F10}; printed={3:F2}' -f
        $id,$prior,($(if($id -eq 'E'){$estate}else{$allRuns[-1].Values[$id].PerShare})),$row.fair_value
    $printedWeighted += [decimal]$row.probability*[decimal]$row.fair_value
    $j++
}
if ($fromJson.Count -ne $nameById.Count) { throw 'Wrong JSON object count' }
$roundedWeight = [math]::Round($printedWeighted,2,$rounding)
Confirm-Near $roundedWeight ([math]::Round($allRuns[-1].Weighted,2,$rounding)) 'Rounded weighted value'
"Share-level rounding to nearest cent, ties to even"
"Printed-weighted value $printedWeighted; report $roundedWeight"
"Dec 1 opening operating capital $($allRuns[-1].Values.A.OpenCapital), equity $($allRuns[-1].Values.A.OpenCapital-$note)"
for ($i=0; $i -lt 2; $i++) {
    $expected = [decimal]0
    foreach ($id in $allRuns[-1].Values.Keys) {
        $expected += $probById[$id]*$allRuns[-1].Values[$id].Rows[$i].Income
    }
    $caseAIncome = $allRuns[-1].Values.A.Rows[$i].Income
    'Compare P{0} model NI and EPS: A {1:F9} / {2:F9}; weighted {3:F9} / {4:F9}' -f
        ($i+1),$caseAIncome,($caseAIncome/$shareCount),$expected,($expected/$shareCount)
}

foreach ($path in $paths) {
    $id = $path.Id
    $before = $allRuns[5].Values[$id]
    $after = $allRuns[-1].Values[$id]
    $forecast = $forecastById[$id]
    $low = Get-ReviewedValue $path $forecast 6 ($rate-[decimal]'0.01')
    $high = Get-ReviewedValue $path $forecast 6 ($rate+[decimal]'0.01')
    $noDebt = Get-ReviewedValue $path $forecast 6 $rate -NoBorrowing
    $frozen = Get-ReviewedValue $path $forecast 6 $rate -FreezeRatios
    '{0} sensitivity {1:F9} {2:F9} {3:F9} {4:F9}; terminal NOPAT {5:F9} investment {6:F9} owner {7:F9} terminal {8:F9} PV {9:F9}; explicit PV {10:F9} tail PV {11:F9}' -f
        $id,$low.PerShare,$high.PerShare,$noDebt.PerShare,$frozen.PerShare,$after.TerminalNopat,
        $after.TerminalInvestment,$after.TerminalOwner,$after.TerminalValue,$after.TerminalPv,$after.PvExplicit,$after.TailPv
    '{0} P1 accrual {1:F9} -> {2:F9}; income {3:F9} -> {4:F9}; other investment {5:F9} -> {6:F9}; borrowing {7:F9} -> {8:F9}; owner {9:F9} -> {10:F9}; P3 judgment cash {11:F9}' -f
        $id,$before.Rows[0].JudgmentExpense,$after.Rows[0].JudgmentExpense,$before.Rows[0].Income,$after.Rows[0].Income,
        $before.Rows[0].OtherInvestment,$after.Rows[0].OtherInvestment,$before.Rows[0].Borrowing,$after.Rows[0].Borrowing,
        $before.Rows[0].Owner,$after.Rows[0].Owner,$after.Rows[2].ClaimPayment
    if ($AuditRows) { $after.Rows | Format-Table | Out-String }
}
$json
