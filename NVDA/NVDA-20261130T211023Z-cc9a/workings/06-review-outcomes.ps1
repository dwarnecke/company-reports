[CmdletBinding()]
param([switch]$ShowPeriods)
$ErrorActionPreference = 'Stop'

# Filing figures and modeled conventions, USD billions unless indicated.
$asOf = [datetime]'2026-11-30'
$quarterEnd = [datetime]'2026-10-25'
$nextFiscalYear = [datetime]'2027-01-31'
$fy28LastQuarter = [datetime]'2027-10-31'
$fy28End = [datetime]'2028-01-30'
$reviewRate = 0.0493d+0.0441d
$shareCount = 24.186d
$carryingDebt = 32.371d
$refiRate = 0.055d
$sellerClaim = 0.986d
$q3Sales = 115.844d
$q3Repurchases = 22.122d
$lastCash = 29.089d
$lastWC = @(12d,81.033d,39.724d,3.506d,21.074d,(33.287d-$sellerClaim))
$fixedCapital = 19.227d+26.451d+4.056d+17.166d-4.669d
$lastDta = 11.383d
$lastLeaseAssets = 6.383d
$lastLeaseClaims = 5.777d
$otherOperatingClaims = 13.013d
$liquidAndInvestments = @(@(20.952d,1d),@(3.471d,0.8d),@(44.219d,0.9d),@(4.669d,0.8d),@(65.528d,0.6d))
$trappedCashProxy = 1.7d
$q4Driver = @{CN=120d;G=10d;Margin=0.715d;RD=8.9d;SGA=2.1d;Capex=6d;DA=1.45d;Other=0.8d;Tax=0.175d;AR=64d;Inventory=120d;AP=68d}
$graphicsGrowth = @(0.10d,0.075d,0.06d,0.055d,0.05d,0.045d,0.04d,0.0375d,0.035d)
$graphicGross = 0.56d
$otherWorkingRatios = @(0.026d,0.008d,0.07d)
$leaseRate = 0.0125d
$annualizedGrowthWeight = 0.4d
$dtaUse = @(0.050d,0.040d,0.030d,0d,0d,0d,0d,0d,0d,0d)
$recent = [ordered]@{
    Revenue=@(215.938d,293.681d,147.811d); OperatingIncome=@(130.387d,194.791d,86.088d)
    NetIncome=@(120.067d,183.297d,77.107d); DA=@(2.843d,3.378d,2.031d)
    StockComp=@(6.386d,6.042d,4.753d); CashCapex=@((6.042d+0.101d),(8.856d+0.147d),(4.758d+0.097d))
}
$notes = @(
    @('2028-06-15',1.25d,0.0155d),@('2028-06-15',3.5d,0.0425d),@('2029-06-15',3.5d,0.0435d),
    @('2030-04-01',1.5d,0.0285d),@('2031-06-15',1.25d,0.0200d),@('2031-06-15',4d,0.0450d),
    @('2033-06-15',3.5d,0.0475d),@('2036-06-15',4d,0.0495d),@('2040-04-01',1d,0.0350d),
    @('2046-06-15',3d,0.0555d),@('2050-04-01',2d,0.0350d),@('2056-06-15',3.5d,0.05625d),@('2060-04-01',0.5d,0.0370d)
)
$placementShares = 120481927d
$placementDollars = 83d
$placementHaircut = 0.40d
$acquisitionPrice = 11.9d
$retentionCap = 1d
$retentionTaken = 0.50d
$retentionMonths = 48d
$retentionCalendar = @(5d,12d,12d,12d,7d,0d,0d,0d,0d,0d)
$restructuringAssets = 30d,35d,27d,12d,31d
$restructuringClaims = 32.5d,62d,65d,5d
$restructuringYear = 4
$names = [ordered]@{A='Integrated Platform';B='Custom Silicon';C='Portable Workloads';D='Project Credit Losses';E='Restricted Market Access';F='Financial Restructuring'}
$weights = [ordered]@{A=0.50d;B=0.20d;C=0.10d;D=0.10d;E=0.09d;F=0.01d}
$reportedEffects = @(-0.163731d,-0.416245d,0.000024d,-0.003428d)

function Total($items) {
    [decimal]$value = 0d
    foreach ($item in $items) { $value += [decimal]$item }
    return $value
}
function Verify([decimal]$actual,[decimal]$expected,[string]$field,[decimal]$limit=0.00000000001d) {
    if ([math]::Abs($actual-$expected) -gt $limit) { throw "$field expected $expected, computed $actual" }
}
function Factor([decimal]$rate,[int]$period) {
    [decimal]$factor = 1d
    for ($year=0;$year -lt $period;$year++) { $factor *= 1d+$rate }
    return $factor
}
Verify (121d/(Factor 0.10d 2)) 100d 'Known two-period discount example'
Verify (Total $weights.Values) 1d 'Probability total' 0.000000001d
Verify $reviewRate 0.0934d 'Discount rate'
Verify (Total $retentionCalendar) $retentionMonths 'Retention period total'

# Load the original driver assignments only. Do not evaluate Model or Refute schedules.
$tokens = $null
$modelErrors = $null
$modelAst = [System.Management.Automation.Language.Parser]::ParseFile((Join-Path $PSScriptRoot '03-model-dcf.ps1'),[ref]$tokens,[ref]$modelErrors)
$driverNames = @('taxRates','exportTaxRates','cases')
$driverStatements = $modelAst.FindAll({
    param($node)
    $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
    $node.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
    $driverNames -contains $node.Left.VariablePath.UserPath
},$false)
if ($modelErrors.Count -ne 0 -or $driverStatements.Count -ne 3) { throw 'Original driver declarations are unavailable.' }
foreach ($statement in $driverStatements) { Invoke-Expression $statement.Extent.Text }

foreach ($line in $recent.GetEnumerator()) {
    'TTM {0} {1:F3}' -f $line.Key,($line.Value[0]+$line.Value[1]-$line.Value[2])
}

function Working([decimal]$run,[decimal]$grossMargin,[decimal]$arDays,[decimal]$invDays,[decimal]$apDays) {
    $dailySales = $run/365d
    $dailyInputs = $dailySales*(1d-$grossMargin)
    return @(
        ($run*$otherWorkingRatios[0]),($dailySales*$arDays),($dailyInputs*$invDays),
        ($run*$otherWorkingRatios[1]),($dailyInputs*$apDays),($run*$otherWorkingRatios[2])
    )
}
function NetWorking($items) { return (Total $items[0..3])-(Total $items[4..5]) }

$noteFace = Total ($notes | ForEach-Object { $_[1] })
Verify $noteFace 32.5d 'Face value of outstanding notes'
function Interest([decimal]$debt,[datetime]$start,[datetime]$end,[bool]$exactMaturity) {
    # First separate legacy principal from the amount refinanced or newly borrowed.
    [decimal]$legacyCoupon = 0d
    [decimal]$legacyPrincipalWeight = 0d
    foreach ($note in $notes) {
        $matures = [datetime]$note[0]
        if ($matures -le $start) { continue }
        $weight = $note[1]*$carryingDebt/$noteFace
        if ($exactMaturity -and $matures -lt $end) {
            $weight *= [decimal]($matures-$start).Days/[decimal]($end-$start).Days
        }
        $legacyPrincipalWeight += $weight
        $legacyCoupon += $weight*$note[2]
    }
    return $legacyCoupon+($debt-$legacyPrincipalWeight)*$refiRate
}

$startingAssets = (Total $lastWC[0..3])+$fixedCapital+$lastDta+$lastLeaseAssets
$startingClaims = (Total $lastWC[4..5])+$lastLeaseClaims+$otherOperatingClaims
Verify $startingAssets 216.260d 'October operating assets'
Verify $startingClaims 72.165d 'October operating liabilities'
$debtShare = $carryingDebt/($startingAssets-$startingClaims)
$q4Revenue = $q4Driver.CN+$q4Driver.G
$q4Ebit = $q4Revenue*$q4Driver.Margin-$q4Driver.RD-$q4Driver.SGA
$q4NetSpend = $q4Driver.Capex-$q4Driver.DA+$q4Driver.Other
$q4Days = [decimal]($nextFiscalYear-$quarterEnd).Days
$elapsed = [decimal]($asOf-$quarterEnd).Days
$elapsedFraction = $elapsed/$q4Days
$remainingFraction = ($q4Days-$elapsed)/$q4Days
$firstEnd = $asOf.AddYears(1)
$currentYearDays = [decimal]($nextFiscalYear-$asOf).Days
$firstYearDays = [decimal]($firstEnd-$asOf).Days
$nextYearQuarterFraction = [decimal]($firstEnd-$fy28LastQuarter).Days/[decimal]($fy28End-$fy28LastQuarter).Days
Verify $currentYearDays 62d 'P1 FY27 days'
Verify ($firstYearDays-$currentYearDays) 303d 'P1 FY28 days'
$q4Run = $q4Revenue/$q4Days*364d
$january = Working $q4Run $q4Driver.Margin $q4Driver.AR $q4Driver.Inventory $q4Driver.AP
$november = for ($i=0;$i -lt $lastWC.Count;$i++) { $lastWC[$i]+$elapsedFraction*($january[$i]-$lastWC[$i]) }
$elapsedNetInvestment = $elapsedFraction*$q4NetSpend+(NetWorking $november)-(NetWorking $lastWC)
$elapsedInterest = (Interest $carryingDebt $asOf $firstEnd $true)*$elapsed/365d
$cashFromElapsed = ($q4Ebit*$elapsedFraction-$elapsedInterest)*(1d-$q4Driver.Tax)-$elapsedNetInvestment
$octoberPortfolio = Total ($liquidAndInvestments | ForEach-Object { $_[0]*$_[1] })
$excessBeforeRefute = $lastCash-$lastWC[0]-$trappedCashProxy+$octoberPortfolio-$sellerClaim+$cashFromElapsed-$q3Repurchases*$elapsed/91d
$placementCost = $placementShares*$placementDollars/1000000000d
$excessAfterRefute = $excessBeforeRefute-$placementCost*$placementHaircut
$novemberRun = $q3Sales*4d+($q4Run-$q3Sales*4d)*$elapsedFraction
$novemberPlant = $fixedCapital+$elapsedFraction*$q4NetSpend
$novemberLeaseAddition = $leaseRate*($novemberRun-$q3Sales*4d)
'Cutoff excess before R1 {0:F9}; restricted equity payment {1:F9}; after R1 {2:F9}; L {3:P8}' -f $excessBeforeRefute,$placementCost,$excessAfterRefute,$debtShare

function Build-Operations($case,[int]$level,[bool]$withoutBorrowing,$lockedAtFive) {
    $priorDebt = $carryingDebt
    $priorWorking = $november
    $plant = $novemberPlant
    $leaseAsset = $lastLeaseAssets+$novemberLeaseAddition
    $leaseOwed = $lastLeaseClaims+$novemberLeaseAddition
    $deferredTax = $lastDta
    $priorRun = $novemberRun
    $opEquity = (NetWorking $november)+$plant+$deferredTax+$leaseAsset-$leaseOwed-$otherOperatingClaims-$priorDebt
    $priorSales = 0d
    for ($i=0;$i -lt 10;$i++) {
        $period = $i+1
        $interestCost = Interest $priorDebt ($asOf.AddYears($i)) ($asOf.AddYears($period)) ($level -ge 4)
        $taxRate = $case.Tax[$i]
        if ($period -eq 1) {
            $cnEarly = (Total $case.C28[0..2])+$case.C28[3]*$nextYearQuarterFraction
            $graphicsEarly = (Total $case.G28[0..2])+$case.G28[3]*$nextYearQuarterFraction
            $earlySales = $cnEarly+$graphicsEarly
            $cn = $cnEarly+$q4Driver.CN*$remainingFraction
            $graphics = $graphicsEarly+$q4Driver.G*$remainingFraction
            $sales = $cn+$graphics
            $gross = $cnEarly*$case.ComputeGM[$i]+$graphicsEarly*$graphicGross+$q4Revenue*$q4Driver.Margin*$remainingFraction
            $research = $earlySales*$case.RD[$i]+$q4Driver.RD*$remainingFraction
            $overhead = $earlySales*$case.SGA[$i]+$q4Driver.SGA*$remainingFraction
            $capex = $earlySales*$case.Cap[$i]+$q4Driver.Capex*$remainingFraction
            $depreciation = $earlySales*$case.Dep[$i]+$q4Driver.DA*$remainingFraction
            $otherSpend = $earlySales*$case.Other+$q4Driver.Other*$remainingFraction
            $run = 4d*($case.C28[3]+$case.G28[3])
            $runMargin = 4d*($case.C28[3]*$case.ComputeGM[$i]+$case.G28[3]*$graphicGross)/$run
            $growth = 0d
            $taxRate = ($earlySales*$taxRate+$q4Revenue*$remainingFraction*$q4Driver.Tax)/$sales
        } else {
            $cn *= (1d+$case.Deploy[$i-1])*(1d+$case.Content[$i-1])
            $graphics *= 1d+$graphicsGrowth[$i-1]
            $sales = $cn+$graphics
            $growth = $sales/$priorSales-1d
            $gross = $cn*$case.ComputeGM[$i]+$graphics*$graphicGross
            $research = $case.RD[$i]*$sales
            $overhead = $case.SGA[$i]*$sales
            $capex = $case.Cap[$i]*$sales
            $depreciation = $case.Dep[$i]*$sales
            $otherSpend = $case.Other*$sales
            $run = $sales*(1d+$annualizedGrowthWeight*$growth)
            $runMargin = $gross/$sales
        }
        $ar = $case.AR[$i]
        $inventory = $case.Inv[$i]
        $ap = $case.AP[$i]
        if ($lockedAtFive -and $i -ge 5) {
            $anchor = $lockedAtFive[4]
            $gross = $sales*$anchor.GrossMargin
            $research = $sales*$anchor.RDRatio
            $overhead = $sales*$anchor.SGARatio
            $capex = $sales*$anchor.CapRatio
            $depreciation = $sales*$anchor.DARatio
            $ar = $anchor.AR
            $inventory = $anchor.Inventory
            $ap = $anchor.AP
            $runMargin = $anchor.GrossMargin
        }
        if ($level -ge 2) {
            if ($period -eq 1) { $otherSpend += $acquisitionPrice }
            $overhead += $retentionCap*$retentionTaken*$retentionCalendar[$i]/$retentionMonths
        }
        $ebit = $gross-$research-$overhead
        $pretax = $ebit-$interestCost
        $tax = $pretax*$taxRate
        if ($level -ge 3 -and $period -eq 1) {
            $stubPretax = $q4Ebit*$remainingFraction-$interestCost*$currentYearDays/$firstYearDays
            $tax = $stubPretax*$q4Driver.Tax+($pretax-$stubPretax)*$case.Tax[$i]
            $taxRate = $tax/$pretax
        }
        $income = $pretax-$tax-$case.Loss[$i]
        $closingWorking = Working $run $runMargin $ar $inventory $ap
        $workingUse = (NetWorking $closingWorking)-(NetWorking $priorWorking)-$dtaUse[$i]
        $organicUse = $capex-$depreciation+$workingUse+$otherSpend
        $fadeCapital = 0d
        $newCapitalReturn = $case.R
        if (!$newCapitalReturn) { $newCapitalReturn = $reviewRate }
        if ($i -ge 5) {
            $targetUse = $case.G/$newCapitalReturn*$ebit*(1d-$taxRate)
            $fadeCapital = [math]::Max(0d,$targetUse-$organicUse)*($period-5)/5d
            if ($lockedAtFive) { $fadeCapital = $sales*$lockedAtFive[$i].FadeRatio }
        }
        $invest = $organicUse+$fadeCapital
        $borrowing = $debtShare*$invest
        if ($withoutBorrowing) { $borrowing = 0d }
        $owner = $income-$invest+$borrowing
        $priorDebt += $borrowing
        $plant += $capex-$depreciation+$otherSpend+$fadeCapital
        $deferredTax -= $dtaUse[$i]
        $leaseAddition = $leaseRate*($run-$priorRun)
        $leaseAsset += $leaseAddition
        $leaseOwed += $leaseAddition
        $assets = (Total $closingWorking[0..3])+$plant+$deferredTax+$leaseAsset
        $claims = (Total $closingWorking[4..5])+$leaseOwed+$otherOperatingClaims
        $opEquity += $income-$owner
        Verify ($claims+$priorDebt+$opEquity) $assets "P$period asset funding identity"
        $priorWorking = $closingWorking
        $priorSales = $sales
        $priorRun = $run
        [pscustomobject]@{
            Period=$period;Sales=$sales;Growth=$growth;EBIT=$ebit;Tax=$tax;TaxRate=$taxRate;Income=$income
            Invest=$invest;Borrow=$borrowing;Owner=$owner;Debt=$priorDebt;Interest=$interestCost
            GrossMargin=$gross/$sales;RDRatio=$research/$sales;SGARatio=$overhead/$sales;CapRatio=$capex/$sales
            DARatio=$depreciation/$sales;AR=$ar;Inventory=$inventory;AP=$ap;FadeRatio=$fadeCapital/$sales
        }
    }
}

function Price-Operations($case,$rows,[decimal]$rate,[int]$level,[bool]$withoutBorrowing) {
    $last = $rows[-1]
    if ([math]::Abs($last.Growth-$case.G) -gt 0.02d -or $rate -le $case.G) { throw 'Continuing growth failed.' }
    $terminalReturn = $case.R
    if (!$terminalReturn) { $terminalReturn = $rate }
    $terminalEbit = $last.EBIT*(1d+$case.G)
    $terminalTaxMultiplier = 1d-$last.TaxRate
    $terminalInterest = Interest $last.Debt ($asOf.AddYears(10)) ($asOf.AddYears(11)) ($level -ge 4)
    $nopat = $terminalEbit*$terminalTaxMultiplier
    $requiredCapital = $nopat*$case.G/$terminalReturn
    $selfFundingShare = 1d-$debtShare
    if ($withoutBorrowing) { $selfFundingShare = 1d }
    $terminalOwner = $nopat-$terminalInterest*$terminalTaxMultiplier-$requiredCapital*$selfFundingShare
    Verify ($requiredCapital*$terminalReturn) ($nopat*$case.G) 'Terminal reinvestment identity'
    $pvCash = Total ($rows | ForEach-Object { $_.Owner/(Factor $rate $_.Period) })
    $terminalValue = $terminalOwner/($rate-$case.G)
    $pvTerminal = $terminalValue/(Factor $rate 10)
    $excessAssets = $excessAfterRefute
    if ($level -eq 0) { $excessAssets = $excessBeforeRefute }
    $rawEquity = ($pvCash+$pvTerminal+$excessAssets)/$shareCount
    return @{Value=[math]::Max(0d,$rawEquity);PV=$pvCash;TerminalPV=$pvTerminal;TerminalOwner=$terminalOwner;TInv=$requiredCapital;NOPAT=$nopat}
}

$distressResidual = (Total $restructuringAssets)-(Total $restructuringClaims)
$distressRaw = $distressResidual/(Factor $reviewRate $restructuringYear)/$shareCount
$recovery = [math]::Max(0d,$distressRaw)
'F recovery residual {0:F3}bn; unfloored {1:F9}; floored {2:F2}' -f $distressResidual,$distressRaw,$recovery

$valuations = @()
for ($level=0;$level -le 4;$level++) {
    $stage = [ordered]@{}
    foreach ($id in $cases.Keys) {
        $rows = @(Build-Operations $cases[$id] $level $false $null)
        $stage[$id] = @{Rows=$rows;DCF=(Price-Operations $cases[$id] $rows $reviewRate $level $false)}
    }
    $stage.F = @{DCF=@{Value=$recovery}}
    $valuations += $stage
}

$comparisonFile = Join-Path (Split-Path $PSScriptRoot -Parent) '05-compare.md'
$refutationFile = Join-Path (Split-Path $PSScriptRoot -Parent) '04-refute.md'
function Read-OutcomeTable([string]$file) {
    $result = [ordered]@{}
    $collect = $false
    foreach ($line in (Get-Content -LiteralPath $file -Encoding UTF8)) {
        if ($line -eq '## Outcome table') { $collect = $true; continue }
        if ($collect -and $line -match '^## ') { break }
        if ($collect -and $line -match '^\| ([A-F]) \| ([^|]+?) \| (\d+\.\d+) \| \$(\d+\.\d\d) \|$') {
            $result[$Matches[1]] = @{Name=$Matches[2];Weight=[decimal]$Matches[3];Value=[decimal]$Matches[4]}
        }
    }
    if ($result.Count -ne $names.Count) { throw "Outcome rows missing from $file" }
    return $result
}

$priorRefute = Read-OutcomeTable $refutationFile
$priorCompare = Read-OutcomeTable $comparisonFile
$loggedRefute = @{}
foreach ($line in (Get-Content -LiteralPath $refutationFile -Encoding UTF8)) {
    if ($line -match '^\| R([1-4]) \| ([A-E]) \| (\d+\.\d+) \D+ (\d+\.\d+) \| \$(\d+\.\d\d) \D+ \$(\d+\.\d\d) \|$') {
        $level = [int]$Matches[1]
        $id = $Matches[2]
        $loggedRefute["$level-$id"] = $true
        Verify ([decimal]$Matches[3]) $weights[$id] "R$level $id logged prior weight"
        Verify ([decimal]$Matches[4]) $weights[$id] "R$level $id logged new weight"
        Verify ([math]::Round($valuations[$level-1][$id].DCF.Value,2)) ([decimal]$Matches[5]) "R$level $id logged prior value"
        Verify ([math]::Round($valuations[$level][$id].DCF.Value,2)) ([decimal]$Matches[6]) "R$level $id logged new value"
    }
}
for ($level=1;$level -le 4;$level++) {
    $before = $valuations[$level-1]
    $after = $valuations[$level]
    $effect = Total ($names.Keys | ForEach-Object { $weights[$_]*($after[$_].DCF.Value-$before[$_].DCF.Value) })
    foreach ($id in $cases.Keys) {
        $moved = [math]::Abs($after[$id].DCF.Value-$before[$id].DCF.Value) -gt 0.00000000001d
        if ($moved -and !$loggedRefute.ContainsKey("$level-$id")) { throw "R$level $id has no change log entry." }
    }
    Verify ([math]::Round($effect,6)) $reportedEffects[$level-1] "R$level weighted effect as printed"
    'R{0} weighted effect {1:F9}' -f $level,$effect
}
$loggedCompare = @{}
foreach ($line in (Get-Content -LiteralPath $comparisonFile -Encoding UTF8)) {
    if ($line -match '^\| C8 \| ([A-C]) \| (\d+\.\d+) \D+ (\d+\.\d+) \| \$(\d+\.\d\d) \D+ \$(\d+\.\d\d) \|$') {
        $id = $Matches[1]
        $loggedCompare[$id] = $true
        Verify ([decimal]$Matches[2]) $priorRefute[$id].Weight "C8 $id before probability"
        Verify ([decimal]$Matches[3]) $priorCompare[$id].Weight "C8 $id after probability"
        Verify ([decimal]$Matches[4]) $priorRefute[$id].Value "C8 $id before value"
        Verify ([decimal]$Matches[5]) $priorCompare[$id].Value "C8 $id after value"
    }
}
if ($loggedCompare.Count -ne 3) { throw 'C8 change log has missing entries.' }

$latest = $valuations[-1]
$jsonRows = [System.Collections.Generic.List[string]]::new()
$culture = [System.Globalization.CultureInfo]::InvariantCulture
'ID | name | weight | Refute | Compare | recomputed | minus 100bp | plus 100bp | no new borrowing | pre-fade ratios'
foreach ($id in $names.Keys) {
    $probability = $weights[$id]
    if ($probability -lt 0.01d -or $probability -gt 1d -or $probability%0.01d -ne 0d -or
        ($probability -ge 0.10d -and $probability%0.05d -ne 0d)) { throw "Probability step check failed for $id." }
    if ($names[$id] -ne $priorRefute[$id].Name -or $names[$id] -ne $priorCompare[$id].Name) { throw "Name mismatch for $id." }
    Verify $priorRefute[$id].Weight $probability "$id Refute weight"
    Verify $priorCompare[$id].Weight $probability "$id Compare weight"
    $rounded = [math]::Round($latest[$id].DCF.Value,2)
    Verify $rounded $priorRefute[$id].Value "$id Refute displayed value"
    Verify $rounded $priorCompare[$id].Value "$id Compare displayed value"
    $jsonRows.Add(('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $names[$id],$probability.ToString('F2',$culture),$rounded.ToString('F2',$culture)))
    [decimal]$minus=0d; [decimal]$plus=0d; [decimal]$noDebt=0d; [decimal]$frozen=0d
    if ($id -ne 'F') {
        $case = $cases[$id]
        $baseRows = $latest[$id].Rows
        $minus = (Price-Operations $case $baseRows ($reviewRate-0.01d) 4 $false).Value
        $plus = (Price-Operations $case $baseRows ($reviewRate+0.01d) 4 $false).Value
        $noDebtRows = @(Build-Operations $case 4 $true $null)
        $frozenRows = @(Build-Operations $case 4 $false $baseRows)
        $noDebt = (Price-Operations $case $noDebtRows $reviewRate 4 $true).Value
        $frozen = (Price-Operations $case $frozenRows $reviewRate 4 $false).Value
    }
    '{0} | {1} | {2:F2} | {3:F2} | {4:F2} | {5:F9} | {6:F2} | {7:F2} | {8:F2} | {9:F2}' -f $id,$names[$id],$probability,$priorRefute[$id].Value,$priorCompare[$id].Value,$latest[$id].DCF.Value,$minus,$plus,$noDebt,$frozen
    if ($id -ne 'F') {
        $check = $latest[$id].DCF
        '   P1 sales {0:F6}, P1 owner {1:F6}; P11 NOPAT {2:F6}, capital {3:F6}, owner {4:F6}; PV explicit {5:F6}, PV terminal {6:F6}' -f $baseRows[0].Sales,$baseRows[0].Owner,$check.NOPAT,$check.TInv,$check.TerminalOwner,$check.PV,$check.TerminalPV
        if ($ShowPeriods) { $baseRows | Format-Table Period,Sales,EBIT,Tax,Income,Invest,Borrow,Owner,Debt -AutoSize }
    }
}
$jsonBlock = "[`n"+($jsonRows -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $jsonBlock
if (!$jsonBlock.StartsWith('[') -or $parsed -isnot [array] -or $parsed.Count -ne $names.Count) { throw 'JSON array shape failed.' }
[decimal]$weightedCents = 0d
$rowNumber = 0
foreach ($id in $names.Keys) {
    $jsonRow = $parsed[$rowNumber]
    if (($jsonRow.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $jsonRow.name -ne $names[$id]) { throw "JSON field mismatch for $id." }
    Verify ([decimal]$jsonRow.probability) $weights[$id] "$id JSON weight"
    Verify ([decimal]$jsonRow.fair_value) $priorCompare[$id].Value "$id JSON value"
    $weightedCents += [decimal]$jsonRow.probability*[decimal]$jsonRow.fair_value
    $rowNumber++
}
$weightedExact = Total ($names.Keys | ForEach-Object { $weights[$_]*$latest[$_].DCF.Value })
Verify ([math]::Round($weightedCents,2)) ([math]::Round($weightedExact,2)) 'Weighted precision check'
'Weighted from unrounded outcomes {0:F9}; from printed values {1:F4}; to cents {2:F2}' -f $weightedExact,$weightedCents,$weightedCents
$jsonBlock
