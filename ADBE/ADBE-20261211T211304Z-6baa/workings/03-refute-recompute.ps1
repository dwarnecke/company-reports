param([switch]$Export)

$ErrorActionPreference = 'Stop'
$date = [datetime]'2026-12-11'
[decimal]$baseRate = .0493 + [decimal]0.0462
[decimal]$g = .0275
[decimal]$shares = .385
[decimal]$reserve = 1.250
[decimal]$debt0 = 1.349 + [decimal]4.743
[decimal]$excess = 4.726 + [decimal]1.221 - $reserve
[decimal]$assets0 = 31.001 - $excess
[decimal]$opLiabilities0 = 18.840 - $debt0
[decimal]$equity0 = $assets0 - $opLiabilities0 - $debt0
[decimal]$leverage = $debt0 / ($assets0 - $opLiabilities0)
[decimal]$sales0 = 26.642
[decimal]$priorWcAssets = $reserve + 2.381 + 1.657 + .400
[decimal]$priorWcLiabilities = .518 + [decimal]3.098
[decimal]$priorDeferred = 7.350 + [decimal]0.102
[decimal]$remainingAssets = .337 + [decimal]1.839 + 1.751 - .400
[decimal]$remainingOpLiabilities = .092 + [decimal]0.359 + .053 + .597 + .579
[decimal]$ppe0 = 1.862
[decimal]$intang0 = .954
[decimal]$goodwill0 = 14.273
[decimal[]]$core0 = @((11.89-[decimal]0.26),(7.49-[decimal]0.09),(6.39-[decimal]0.10),($sales0-11.89-7.49-6.39))
[decimal[]]$unitDelivery = @(.056,.070,.180,.600)
[decimal[]]$remainingPar = @(6.15,4.80,4.00,3.25,1.25,1.25,1.25,1.25,.50,0)
$noteDates = @(
    @{Day=[datetime]'2027-02-01'; Par=[decimal]0.850}
    @{Day=[datetime]'2027-04-04'; Par=[decimal]0.500}
    @{Day=[datetime]'2028-01-17'; Par=[decimal]0.800}
    @{Day=[datetime]'2029-04-04'; Par=[decimal]0.750}
    @{Day=[datetime]'2030-01-17'; Par=[decimal]0.700}
    @{Day=[datetime]'2030-02-01'; Par=[decimal]1.300}
    @{Day=[datetime]'2034-04-04'; Par=[decimal]0.750}
    @{Day=[datetime]'2035-01-17'; Par=[decimal]0.500}
)
$rough = @{ A=@(38.6,54.5); B=@(46.7,79.6); C=@(28.6,33.5); D=@(23.6,21.5) }

# Read the stated driver table as input data. No prior model functions or outputs are called.
$sourceFile = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$parseTokens = $null
$parseErrors = $null
$tree = [Management.Automation.Language.Parser]::ParseFile($sourceFile,[ref]$parseTokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Could not read driver source' }
$caseAssignment = @($tree.EndBlock.Statements | Where-Object {
    $_ -is [Management.Automation.Language.AssignmentStatementAst] -and $_.Left.Extent.Text -eq '$cases'
})
if ($caseAssignment.Length -ne 1) { throw 'Expected one input table' }
$drivers = & ([scriptblock]::Create($caseAssignment[0].Right.Extent.Text))

function Assert-Near([decimal]$Expected, [decimal]$Actual, [string]$Label) {
    if ([math]::Abs($Expected-$Actual) -gt [decimal]0.00000001) { throw "$Label expected $Expected, got $Actual" }
}

function Segment-Blend([decimal]$First, [decimal]$Last, [int]$Offset, [int]$Length) {
    return ($First*($Length-$Offset) + $Last*$Offset)/$Length
}

function Get-YearEnds([int]$Start, [int]$End) {
    $dates = @{}
    foreach ($year in $Start..$End) {
        $date = [datetime]::new($year,11,27)
        while ($date.DayOfWeek -ne [DayOfWeek]::Friday) { $date = $date.AddDays(1) }
        $dates[$year] = $date
    }
    return $dates
}

function Read-Weight([decimal]$R, [int]$Years) {
    [decimal]$weight = 1
    for ($i=0; $i -lt $Years; $i++) { $weight /= 1+$R }
    return $weight
}

function Build-Fiscal($driver) {
    $dates = Get-YearEnds 2026 (2027+$driver.N)
    $volume = @($driver.Creat,$driver.Prod,$driver.CXO,$driver.ResidualGrowth)
    [decimal[]]$core = $core0.Clone()
    for ($i=1; $i -le $driver.N+1; $i++) {
        $points = if ($i -le 5) { @{Start=$driver.Usage1; End=$driver.Usage5; Step=$i-1; Len=4} }
            elseif ($i -le 10) { @{Start=$driver.Usage5; End=$driver.Usage10; Step=$i-5; Len=5} }
            else { @{Start=$driver.Usage10; End=$driver.UsageEnd; Step=$i-10; Len=[math]::Max(1,$driver.N-10)} }
        [decimal]$amount = 0
        [decimal]$aiTotal = 0
        [decimal[]]$product = 0,0,0,0
        [decimal[]]$ai = 0,0,0,0
        for ($j=0; $j -lt 4; $j++) {
            [decimal]$netVolume = [decimal]$volume[$j][$i-1]/100
            [decimal]$netPrice = 0
            if ($j -lt 3) {
                $netPrice = (Segment-Blend $driver.Prices[$j] $driver.EndPrices[$j] ([math]::Min($i,$driver.N)-1) ($driver.N-1))/100
                $ai[$j] = Segment-Blend $points.Start[$j] $points.End[$j] $points.Step $points.Len
                if ($i -gt 10 -and $driver.N -eq 10) { $ai[$j] = [decimal]$driver.UsageEnd[$j]*[decimal]1.03 }
                if ($j -eq 0 -and $driver.ID -in 'A','C') { $netVolume -= [decimal]0.005*[math]::Min(3,$i-1)/3 }
            }
            $core[$j] = $core[$j]*(1+$netVolume)*(1+$netPrice)
            $product[$j] = $core[$j] + $ai[$j]
            $amount += $product[$j]
            $aiTotal += $ai[$j]
        }
        [int]$yearSpan = ($dates[2026+$i]-$dates[2025+$i]).Days
        [decimal]$extra = 0
        if ($yearSpan -eq 371) { $extra = $amount/52 }
        if ($i -eq 1) { $extra = .520 }
        [decimal]$season = ([decimal]7.325-.520)/(28-[decimal]0.520)
        [decimal]$q1 = $season*$amount + $extra
        if ($i -eq 1) { $q1 = [decimal]7.325*($amount+$extra)/28 }
        [pscustomobject]@{
            End=$dates[2026+$i]; Start=$dates[2025+$i]; Q1=$q1; Q1Length=($yearSpan-273)
            Sales=($amount+$extra); Mix=@($product | ForEach-Object { $_/$amount })
            AiMix=@($ai | ForEach-Object { $_/$amount })
        }
    }
}

function Price-Outcome($driver, [decimal]$Rate, [decimal]$DebtFraction, [bool]$Frozen, [bool]$MaturityTiming) {
    $fiscal = @(Build-Fiscal $driver)
    [decimal]$ppe = $ppe0
    [decimal]$intang = $intang0
    [decimal]$goodwill = $goodwill0
    [decimal]$debt = $debt0
    [decimal]$equity = $equity0
    [decimal]$wc = $priorWcAssets - $priorWcLiabilities - $priorDeferred
    [decimal]$pv = 0
    [decimal]$discount = 1
    $priorSales = $sales0
    $frozenRatios = $null
    $years = for ($i=1; $i -le $driver.N; $i++) {
        $current = $fiscal[$i-1]
        $next = $fiscal[$i]
        [decimal]$out = $current.Q1*($date.AddYears($i-1)-$current.Start).Days/$current.Q1Length
        [decimal]$in = $next.Q1*($date.AddYears($i)-$next.Start).Days/$next.Q1Length
        [decimal]$periodSales = $current.Sales-$out+$in
        [decimal[]]$products = for ($j=0; $j -lt 4; $j++) { ($current.Sales-$out)*$current.Mix[$j]+$in*$next.Mix[$j] }
        [decimal]$inputsTotal = 0
        [decimal]$usageTotal = 0
        for ($j=0; $j -lt 4; $j++) {
            [decimal]$usage = ($current.Sales-$out)*$current.AiMix[$j]+$in*$next.AiMix[$j]
            $inputsTotal += ($products[$j]-$usage)*$unitDelivery[$j]
            $usageTotal += $usage
        }
        [decimal[]]$ratios = if ($i -le $driver.Freeze) {
            for ($j=0; $j -lt 9; $j++) { Segment-Blend $driver.Costs1[$j] $driver.CostsMid[$j] ($i-1) ($driver.Freeze-1) }
        } else {
            for ($j=0; $j -lt 9; $j++) { Segment-Blend $driver.CostsMid[$j] $driver.CostsEnd[$j] ($i-$driver.Freeze) ($driver.N-$driver.Freeze) }
        }
        if ($driver.ID -eq 'B' -and $i -gt 10) { $ratios[3] += [decimal]0.008*($i-10)/10 }
        [decimal]$depreciation = $ppe*[decimal]0.3265
        [decimal]$amortization = $intang*[decimal]0.2117
        [decimal]$delivery = $inputsTotal*$ratios[0]+$usageTotal*$ratios[1]+$periodSales*$ratios[2]
        [decimal]$ebit = $periodSales*(1-$ratios[3]-$ratios[4]-$ratios[5])-$delivery-$amortization
        [decimal]$capex = $periodSales*$ratios[6]
        [decimal]$deferredIndex = $ratios[8]
        if ($Frozen -and $i -gt $driver.Freeze) {
            $ebit = $periodSales*$frozenRatios.Margin
            $capex = $periodSales*$frozenRatios.Capex
            $depreciation = [math]::Min($periodSales*$frozenRatios.Dep,$ppe+$capex)
            $amortization = $periodSales*$frozenRatios.DA-$depreciation
            $deferredIndex = $frozenRatios.Deferred
        }
        [decimal]$da = $depreciation+$amortization
        [decimal]$reinvestment = $ratios[7]*$periodSales
        [decimal]$scale = $periodSales/$sales0
        [decimal]$workingAssets = $scale*$priorWcAssets
        [decimal]$workingLiabilities = $scale*($priorWcLiabilities+$deferredIndex*$priorDeferred)
        [decimal]$nextWc = $workingAssets-$workingLiabilities
        [decimal]$changeWc = $nextWc-$wc
        [decimal]$capitalChange = $capex+$reinvestment+$changeWc-$da
        [decimal]$incrementalDebt = $capitalChange*$DebtFraction
        [decimal]$weightedLegacyPar = $remainingPar[[math]::Min($i-1,9)]
        if ($MaturityTiming) {
            $periodStart = $date.AddYears($i-1)
            $periodEnd = $date.AddYears($i)
            foreach ($note in $noteDates) {
                if ($note.Day -gt $periodStart -and $note.Day -le $periodEnd) {
                    $weightedLegacyPar -= $note.Par*($periodEnd-$note.Day).Days/($periodEnd-$periodStart).Days
                }
            }
        }
        [decimal]$legacy = [math]::Min($debt,$debt0*$weightedLegacyPar/[decimal]6.15)
        [decimal]$interest = $debt*[decimal]$driver.CostDebt + $legacy*([decimal]0.260/$debt0-[decimal]$driver.CostDebt)
        [decimal]$taxRate = @([decimal]0.205,[decimal]0.210,[decimal]0.215)[[math]::Min($i-1,2)]
        [decimal]$income = ($ebit-$interest)*(1-$taxRate)
        [decimal]$flow = $income+$da-$capex-$changeWc-$reinvestment+$incrementalDebt
        $wc = $nextWc
        $debt += $incrementalDebt
        $equity += $income-$flow
        $ppe += $capex-$depreciation
        [decimal]$acquired = $reinvestment*[decimal]0.35
        if ($Frozen) { $acquired = [math]::Max($acquired,$amortization-$intang) }
        $intang += $acquired-$amortization
        $goodwill += $reinvestment-$acquired
        [decimal]$assets = $workingAssets+$ppe+$intang+$goodwill+$remainingAssets
        [decimal]$liabilities = $workingLiabilities+$remainingOpLiabilities
        Assert-Near $assets ($liabilities+$debt+$equity) "$($driver.ID) year $i balance"
        Assert-Near $periodSales ($products[0]+$products[1]+$products[2]+$products[3]) "$($driver.ID) year $i revenue"
        if ($Frozen -and $i -eq $driver.Freeze) {
            $frozenRatios = @{Margin=$ebit/$periodSales; Capex=$capex/$periodSales; Dep=$depreciation/$periodSales; DA=$da/$periodSales; Deferred=$deferredIndex}
        }
        $discount /= 1+$Rate
        $pv += $discount*$flow
        [pscustomobject]@{
            ID=$driver.ID; P=$i; FiscalSales=$current.Sales; Q1=$current.Q1; Q1Length=$current.Q1Length; StubOut=$out; StubIn=$in
            Creative=$products[0]; Productivity=$products[1]; CXO=$products[2]; OtherSales=$products[3]; Sales=$periodSales; Growth=$periodSales/$priorSales-1
            PaidAI=$usageTotal; COGS=$delivery; EBIT=$ebit; Interest=$interest; Tax=($ebit-$interest)*$taxRate; NetIncome=$income; DA=$da; Capex=$capex; WC=$changeWc
            OtherInvestment=$reinvestment; NetInvestment=$capitalChange; Borrowing=$incrementalDebt; Flow=$flow; PV=$discount*$flow
            Assets=$assets; OpLiabilities=$liabilities; Debt=$debt; Equity=$equity; OperatingWC=$wc
        }
        $priorSales = $periodSales
    }
    $last = $years[-1]
    [decimal]$return = if ($driver.R -eq 0) { $Rate } else { $driver.R }
    [decimal]$ebitAfterTax = $last.EBIT*(1+$g)*(1-$taxRate)
    [decimal]$terminalIncome = $ebitAfterTax-$debt*$driver.CostDebt*(1-$taxRate)
    [decimal]$terminalInvestment = $ebitAfterTax*$g/$return
    [decimal]$terminalDebt = $terminalInvestment*$DebtFraction
    [decimal]$terminalFlow = $terminalIncome-$terminalInvestment+$terminalDebt
    [decimal]$terminalValue = $terminalFlow/($Rate-$g)
    [decimal]$value = ($pv+$discount*$terminalValue+$excess)/$shares
    return [pscustomobject]@{
        ID=$driver.ID; Probability=$driver.Prob; P5=$years[4].Sales; P10=$years[9].Sales
        Diff5=$years[4].Sales/[decimal]$rough[$driver.ID][0]-1; Diff10=$years[9].Sales/[decimal]$rough[$driver.ID][1]-1
        R=$return; TermNOPAT=$ebitAfterTax; TermNI=$terminalIncome; TermNetInvestment=$terminalInvestment; TermNetBorrowing=$terminalDebt; TermOwnerCF=$terminalFlow
        TermValue=$terminalValue; PVTerm=$discount*$terminalValue; PVExplicit=$pv; Value=$value; Rows=$years
    }
}

Assert-Near 110.25 (100/(Read-Weight .05 2)) 'known compounding calculation'
Assert-Near $assets0 ($priorWcAssets+$ppe0+$intang0+$goodwill0+$remainingAssets) 'opening operating assets'
Assert-Near $opLiabilities0 ($priorWcLiabilities+$priorDeferred+$remainingOpLiabilities) 'opening operating liabilities'
function Run-Sensitivities([bool]$MaturityTiming) {
    foreach ($driver in $drivers) {
        [pscustomobject]@{
            ID=$driver.ID; Minus=(Price-Outcome $driver ($baseRate-.01) $leverage $false $MaturityTiming).Value
            Plus=(Price-Outcome $driver ($baseRate+.01) $leverage $false $MaturityTiming).Value
            NoBorrow=(Price-Outcome $driver $baseRate 0 $false $MaturityTiming).Value
            Freeze=(Price-Outcome $driver $baseRate $leverage $true $MaturityTiming).Value
        }
    }
}
$base = foreach ($driver in $drivers) { Price-Outcome $driver $baseRate $leverage $false $false }
$checks = @(Run-Sensitivities $false)
[decimal]$distress = (2+[decimal]1.50+3+.45+.15-6.15-2.80-.60)*(Read-Weight $baseRate 3)/$shares
[decimal]$distressFloored = [math]::Max([decimal]0,$distress)
[decimal]$probSum = .01
foreach ($b in $base) { $probSum += $b.Probability }
Assert-Near 1 $probSum 'total probability'

$oldResults = Import-Csv -LiteralPath "$PSScriptRoot/02-model-terminal.csv"
$oldSchedules = Import-Csv -LiteralPath "$PSScriptRoot/02-model-forecast.csv"
$oldSensitivity = Import-Csv -LiteralPath "$PSScriptRoot/02-model-sensitivities.csv"
[decimal]$weighted = .01*$distressFloored
[decimal]$printedWeighted = 0
foreach ($b in $base) {
    $weighted += $b.Value*$b.Probability
    $printedWeighted += [math]::Round($b.Value,2)*$b.Probability
    $old = $oldResults | Where-Object ID -eq $b.ID
    Assert-Near ([decimal]$old.Raw) $b.Value "$($b.ID) reported value"
    Assert-Near ([decimal]$old.TermInvestment) $b.TermNetInvestment "$($b.ID) terminal investment"
    foreach ($a in $b.Rows) {
        $previous = $oldSchedules | Where-Object { $_.ID -eq $b.ID -and [int]$_.Period -eq $a.P }
        Assert-Near ([decimal]$previous.Revenue) $a.Sales "$($b.ID) year $($a.P) sales"
        Assert-Near ([decimal]$previous.NetIncome) $a.NetIncome "$($b.ID) year $($a.P) income"
        Assert-Near ([decimal]$previous.FCFE) $a.Flow "$($b.ID) year $($a.P) owner CF"
        Assert-Near ([decimal]$previous.Assets) $a.Assets "$($b.ID) year $($a.P) assets"
    }
}
foreach ($s in $checks) {
    $old = $oldSensitivity | Where-Object ID -eq $s.ID
    foreach ($key in 'Minus','Plus','NoBorrow','Freeze') { Assert-Near ([decimal]$old.$key) $s.$key "$($s.ID) $key" }
}

'r={0} | L={1} | excess assets={2} | E raw/floor={3:F6}/{4:F2} | weighted exact={5} | weighted on printed cents={6} ({7:F2})' -f $baseRate,$leverage,$excess,$distress,$distressFloored,$weighted,$printedWeighted,$printedWeighted
$base | Select-Object -Property * -ExcludeProperty Rows | Format-Table -AutoSize | Out-String -Width 270 | Write-Output
$checks | Format-Table -AutoSize | Out-String -Width 185 | Write-Output
$corrected = foreach ($driver in $drivers) { Price-Outcome $driver $baseRate $leverage $false $true }
$correctedSensitivity = @(Run-Sensitivities $true)
[decimal]$correctedWeighted = 0
[decimal]$correctedPrintedWeighted = 0
foreach ($b in $corrected) {
    $correctedWeighted += $b.Value*$b.Probability
    $correctedPrintedWeighted += [math]::Round($b.Value,2)*$b.Probability
    $before = $base | Where-Object ID -eq $b.ID
    '{0} {1:F8} -> {2:F8}' -f $b.ID,$before.Value,$b.Value
}
'Corrected weighted exact={0} | printed={1} ({2:F2})' -f $correctedWeighted,$correctedPrintedWeighted,$correctedPrintedWeighted
$correctedSensitivity | Format-Table -AutoSize | Out-String -Width 185 | Write-Output
if ($Export) {
    $base.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/03-refute-annual.csv"
    $base | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/03-refute-valuation.csv"
    $checks | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/03-refute-sensitivities.csv"
    $corrected.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/03-refute-corrected-annual.csv"
    $corrected | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/03-refute-corrected-valuation.csv"
    $correctedSensitivity | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/03-refute-corrected-sensitivities.csv"
}
