param([ValidateSet('Audit','Json')][string]$Mode='Audit')
$ErrorActionPreference = 'Stop'
$invariant = [Globalization.CultureInfo]::InvariantCulture
$midpoint = [MidpointRounding]::AwayFromZero

# Stage 03 rebuilds operating schedules from its stored annual drivers.
# Review applies N4, then independently recomputes cash tax and value.
$model = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$refute = Join-Path $PSScriptRoot '05-refute-rebuild.ps1'
$targetMiles = @{A=210d; B=190d; C=175d}
$growth = @{A=.0325d; B=.0275d; C=.025d}
$originalAreturn = .14d
$rate = .0493d + .0462d
$rateShock = .01d
$reinforced = @{A=8.144051008436335956d; B=-.702560227736944682d; C=-.531110766824744039d; D=-.009976072203553591d}
$corrected = @{A=7.299273926447181262d; B=-.695883405112250137d; C=-.529799480239074896d; D=-.009976072203553591d}

# Aurora September 2026 10-Q, FY2025 10-K, and retained Q4 bridge.
$reportedTrailing = @{
    Revenue=@(3,6,2); Ebit=@(-901,-767,-663); Net=@(-816,-727,-610)
    DAndA=@(30,18,17); Capex=@(31,92,23); Sbc=@(188,160,140)
    OperatingCash=@(-581,-554,-435); WcCash=@(58,0,40)
}
$shares = (1730329427d+290118430d)/1000000 + 109 + 77
$openingExcess = 141d+893d-(250d+20d)*2/3-100d
$openingPpe = 189d+(65d-9d)*2/3
$usable2026Loss = (727d+(268d-9d)*2/3)*.75d

# Tax ledger inputs from the filed 10-K and retained usability assumptions.
$federalRate = .21d
$stateRate = .04d
$stateLossNewShare = .60d
$fedBucket = 2688d*.80d+$usable2026Loss
$stateLegacyBucket = 3142d*.40d
$stateNewBucket = $usable2026Loss*$stateLossNewShare
$fedCreditBucket = 248d*.50d
$stateCreditBucket = 63d*.25d
$camtBucket = 2300d+$usable2026Loss
$lossLimit = .80d
$stateExpiry = .15d
$camtRate = .15d
$camtTrigger = 1000d
$creditThreshold = .025d
$freezeAt = 7
$workoutPeriod = 2
$workoutProceeds = 100d+17d+.25d*$openingPpe+60d
$workoutClaims = 100d+55d+30d+75d

$expected = [ordered]@{
    A=@{Name='Preferred Platform'; Probability=.15d}
    B=@{Name='Competitive Licensing'; Probability=.35d}
    C=@{Name='Dedicated Freight'; Probability=.20d}
    D=@{Name='Forced Restructuring'; Probability=.30d}
}

function Get-Divisor([decimal]$r,[int]$years) {
    $factor = 1d
    for ($i=0; $i -lt $years; $i++) { $factor *= 1+$r }
    $factor
}

function Assert-Near([decimal]$left,[decimal]$right,[string]$label,[decimal]$tol=.000000001d) {
    if ([math]::Abs($left-$right) -gt $tol) { throw "$label differs: $left vs $right." }
}

if ((Get-Divisor .1d 2) -ne 1.21d -or $rate -ne .0955d) { throw 'Discount arithmetic check failed.' }
Assert-Near $openingExcess 754d 'Opening excess assets'

$n4Overlay = {
    foreach ($definition in $cases) {
        $lines = $definition.Data.Trim() -split '\r?\n'
        $baseEnd = ([decimal[]]($lines[-1] -split '\s+'))[3]
        for ($i=1; $i -lt $lines.Count; $i++) {
            $row = [decimal[]]($lines[$i].Trim() -split '\s+')
            $fraction = [math]::Min(1d,[decimal]$i/6)
            $row[3] += $row[3]*($targetMiles[$definition.Id]/$baseEnd-1)*$fraction
            $lines[$i] = ($row | ForEach-Object { $_.ToString($invariant) }) -join ' '
        }
        $definition.Data = $lines -join [Environment]::NewLine
    }
}
$operating = & $model -AdjustInputs $n4Overlay -AsResult
$beforeN4 = & $model -AsResult
$comparison = @(& $refute -Mode Corrected)
Assert-Near $operating.Excess $openingExcess 'Stage 03 excess bridge'
Assert-Near $operating.Shares $shares 'Diluted denominator'

function New-AuditedCashFlows($rows,[bool]$deductState,[bool]$freeze) {
    $federalLoss = $fedBucket
    $legacyLoss = $stateLegacyBucket
    $newLoss = $stateNewBucket
    $fedCredit = $fedCreditBucket
    $stateCredit = $stateCreditBucket
    $financialLoss = $camtBucket
    $adjustedIncome = [System.Collections.Generic.List[decimal]]::new()
    $minimumTaxApplies = $false
    $otherWcLast = -39d - 10d*2/3
    $cashLast = 100d
    $baseRow = $rows[$freezeAt-1]
    foreach ($row in $rows) {
        $p = $row.P
        $ebit = $row.Revenue-$row.Cogs-$row.Rnd-$row.Sga
        $dep = $row.PlantDa+$row.LegacyAmort
        $capex = $row.Capex
        $otherWc = $row.Wc
        if ($freeze -and $p -gt $freezeAt) {
            $scale = $row.Revenue/$baseRow.Revenue
            $ebit = $baseRow.Ebit*$scale
            $dep = $baseRow.Da*$scale
            $capex = $baseRow.Capex*$scale
            $otherWc = $baseRow.Wc*$scale
        }

        if ($p -ge 3) { $legacyLoss *= 1-$stateExpiry }
        if ($p -ge 6) { $stateCredit *= 1-$stateExpiry }
        if ($p -ge 4) {
            $recent = $adjustedIncome[$p-2]+$adjustedIncome[$p-3]+$adjustedIncome[$p-4]
            $minimumTaxApplies = $minimumTaxApplies -or ($recent -gt 3*$camtTrigger)
        }
        $stateDue = 0d
        $federalDue = 0d
        $cashBase = $ebit
        $regular = 0d
        $tentativeMinimum = 0d
        if ($ebit -le 0d) {
            $federalLoss -= $ebit
            $newLoss -= $ebit*$stateLossNewShare
            $financialLoss -= $ebit
        }
        else {
            $stateLossUse = [math]::Min($legacyLoss+$newLoss,$ebit*$lossLimit)
            $legacyUsed = [math]::Min($stateLossUse,$legacyLoss)
            $legacyLoss -= $legacyUsed
            $newLoss -= $stateLossUse-$legacyUsed
            $stateBeforeCredit = ($ebit-$stateLossUse)*$stateRate
            $creditUsed = [math]::Min($stateCredit,$stateBeforeCredit/2)
            $stateCredit -= $creditUsed
            $stateDue = $stateBeforeCredit-$creditUsed
            if ($deductState) { $cashBase -= $stateDue }
            $fedLossUsed = [math]::Min($federalLoss,$cashBase*$lossLimit)
            $fsLossUsed = [math]::Min($financialLoss,$cashBase*$lossLimit)
            $federalLoss -= $fedLossUsed
            $financialLoss -= $fsLossUsed
            $regular = ($cashBase-$fedLossUsed)*$federalRate
            if ($minimumTaxApplies) { $tentativeMinimum = ($cashBase-$fsLossUsed)*$camtRate }
            $federalBeforeCredit = [math]::Max($regular,$tentativeMinimum)
            $creditCap = $federalBeforeCredit - [math]::Max(0d,$federalBeforeCredit-$creditThreshold)/4
            $creditUsed = [math]::Min($fedCredit,$creditCap)
            $fedCredit -= $creditUsed
            $federalDue = $federalBeforeCredit-$creditUsed
        }
        $adjustedIncome.Add($cashBase)

        $workingInvestment = $row.Cash+$otherWc-$cashLast-$otherWcLast
        $cashLast = $row.Cash
        $otherWcLast = $otherWc
        $cashTax = $stateDue+$federalDue
        $owner = $ebit-$cashTax+$dep-$capex-$workingInvestment
        Assert-Near $row.BalanceError 0d "Stage 03 balance $p"
        [pscustomobject]@{
            P=$p; Sales=$row.Revenue; Ebit=$ebit; Sbc=$row.Sbc; Tax=$cashTax; Owner=$owner
            RegularBeforeCredit=$regular; MinimumBeforeCredit=$tentativeMinimum
        }
    }
}

function Get-AuditedValue($roll,[decimal]$r,[decimal]$g,[decimal]$newReturn,[bool]$deductState) {
    $discount = 1d
    $ownersPv = 0d
    foreach ($row in $roll) {
        $discount *= 1+$r
        $ownersPv += $row.Owner/$discount
    }
    Assert-Near $discount (Get-Divisor $r 10) 'Period 10 discount factor'
    $taxRate = $stateRate+$federalRate
    if ($deductState) { $taxRate -= $stateRate*$federalRate }
    $nextEbit = $roll[-1].Ebit*(1+$g)
    $nopat = $nextEbit*(1-$taxRate)
    $investment = $g*$nopat/$newReturn
    $terminal = ($nopat-$investment)/($r-$g)
    $terminalPv = $terminal/$discount
    $equity = $ownersPv+$terminalPv+$openingExcess
    [pscustomobject]@{
        OwnerPv=$ownersPv; Nopat11=$nopat; Invest11=$investment; Terminal=$terminal
        TerminalPv=$terminalPv; Equity=$equity; Raw=$equity/$shares
        Price=[math]::Max(0d,$equity/$shares)
    }
}

$weight = 0d
$weightedPrior = 0d
$weightedAfterTax = 0d
$weightedFinal = 0d
$results = [ordered]@{}
foreach ($id in $expected.Keys) {
    $prior = $operating.Cases[$id]
    $known = $comparison | Where-Object ID -eq $id
    $weight += $prior.Probability
    if ($prior.Probability -ne $expected[$id].Probability -or $prior.Probability % .05d -ne 0) {
        throw "Probability step or recorded probability failed for $id."
    }
    if ($id -eq 'D') {
        $raw = ($workoutProceeds-$workoutClaims)/(Get-Divisor $rate $workoutPeriod)/$shares
        $base = [pscustomobject]@{Raw=$raw; Price=[math]::Max(0d,$raw)}
        $updated = $base
        $taxOnly = $base
    }
    else {
        $rows = $prior.Rows
        $past = @(New-AuditedCashFlows $rows $false $false)
        $current = @(New-AuditedCashFlows $rows $true $false)
        $frozen = @(New-AuditedCashFlows $rows $true $true)
        $oldReturn = $rate
        if ($id -eq 'A') { $oldReturn = $originalAreturn }
        $base = Get-AuditedValue $past $rate $growth[$id] $oldReturn $false
        $taxOnly = Get-AuditedValue $current $rate $growth[$id] $oldReturn $true
        $updated = Get-AuditedValue $current $rate $growth[$id] $rate $true
        $lowRate = $rate-$rateShock
        $highRate = $rate+$rateShock
        $low = Get-AuditedValue $current $lowRate $growth[$id] $lowRate $true
        $high = Get-AuditedValue $current $highRate $growth[$id] $highRate $true
        $freezeValue = Get-AuditedValue $frozen $rate $growth[$id] $rate $true
        Assert-Near $low.Raw $known.Lower "$id low-rate sensitivity"
        Assert-Near $high.Raw $known.Upper "$id high-rate sensitivity"
        Assert-Near $updated.Raw $known.NoDebt "$id no-borrowing sensitivity"
        Assert-Near $freezeValue.Raw $known.Frozen "$id freeze sensitivity"
        for ($i=0; $i -lt $current.Count; $i++) {
            Assert-Near $past[$i].Owner $rows[$i].OwnerCf "$id pre-R1 owner cash $i"
            Assert-Near $known.Rows[$i].Sales $current[$i].Sales "$id revenue $i"
            Assert-Near $known.Rows[$i].Tax $current[$i].Tax "$id cash tax $i"
            Assert-Near $known.Rows[$i].CF $current[$i].Owner "$id owner cash $i"
        }
        Assert-Near $updated.Invest11 $known.Invest11 "$id P11 reinvestment"
        if ($id -eq 'C') {
            Assert-Near ([decimal]::Round($current[4].Owner,2,$midpoint)) (-225.04d) 'R3 P5 owner cash'
            Assert-Near ([decimal]::Round($current[7].Owner,2,$midpoint)) 15.75d 'R3 P8 owner cash'
        }
        if ($id -eq 'A') {
            $p10 = $current[-1]
            Assert-Near (($p10.Ebit+$p10.Sbc)/$p10.Sales) .408333460800088166d 'C5 ex-SBC operating margin'
        }
    }
    Assert-Near $base.Raw $reinforced[$id] "$id against Stage 04"
    Assert-Near $updated.Raw $corrected[$id] "$id against Stage 05 and 06"
    $weightedPrior += $prior.Probability*$base.Price
    $weightedAfterTax += $prior.Probability*$taxOnly.Price
    $weightedFinal += $prior.Probability*$updated.Price

    $results[$id] = [pscustomobject]@{
        ID=$id; Name=$expected[$id].Name; Probability=$prior.Probability
        Stage04=$base.Raw; TaxOnly=$taxOnly.Raw; Corrected=$updated.Raw
        Printed=[decimal]::Round($updated.Price,2,$midpoint); OwnerPv=$updated.OwnerPv
        TerminalPv=$updated.TerminalPv; TerminalInvestment=$updated.Invest11
    }
}
Assert-Near $weight 1d 'Probability total'
Assert-Near ($weightedPrior-$beforeN4.Weighted) (-.093061006622554557d) 'N4 effect'
Assert-Near ($weightedAfterTax-$weightedPrior) .013696465099238807d 'R1 effect'
Assert-Near ($weightedFinal-$weightedAfterTax) (-.140413027397612012d) 'R2 effect'

$compareText = Get-Content (Join-Path $PSScriptRoot '..\06-compare.md') -Raw -Encoding utf8
$publishedPattern = '(?m)^\| ([A-D]) \| ([^|]+?) \| (\d+\.\d+) \| \$(\d+\.\d+)'
$published = [regex]::Matches($compareText,$publishedPattern)
if ($published.Count -ne $results.Count) { throw 'Compare outcome table has the wrong set of rows.' }
foreach ($match in $published) {
    $entry = $results[$match.Groups[1].Value]
    $quotedWeight = [decimal]::Parse($match.Groups[3].Value,$invariant)
    $quotedValue = [decimal]::Parse($match.Groups[4].Value,$invariant)
    $refuteValue = [decimal]::Round([math]::Max(0d,$entry.Corrected),4,$midpoint)
    if ($entry.Name -cne $match.Groups[2].Value -or $quotedWeight -ne $entry.Probability -or
        $refuteValue -ne $quotedValue) { throw 'Compare outcome table differs from Refute.' }
}

$logPatterns = [ordered]@{
    '04-reinforce.md'=@(
        '(?m)^\| N4 \| A \| 0\.15 \u2192 0\.15 \| \$8\.7645 \u2192 \$8\.1441'
        '(?m)^\| N4 \| B \| 0\.35 \u2192 0\.35 \| \$0\.0000 \u2192 \$0\.0000'
    )
    '05-refute.md'=@(
        '(?m)^\| R1 \| A \| 0\.15 \u2192 0\.15 \| \$8\.14 \u2192 \$8\.24'
        '(?m)^\| R1 \| B \| 0\.35 \u2192 0\.35 \| \$0\.00 \u2192 \$0\.00'
        '(?m)^\| R1 \| C \| 0\.20 \u2192 0\.20 \| \$0\.00 \u2192 \$0\.00'
        '(?m)^\| R2 \| A \| 0\.15 \u2192 0\.15 \| \$8\.24 \u2192 \$7\.30'
    )
    '06-compare.md'=@(
        '(?m)^\| C5 \| A \| 0\.15 \u2192 0\.15 \| \$7\.30 \u2192 \$7\.30'
        '(?m)^\| C8 \| C \| 0\.20 \u2192 0\.20 \| \$0\.00 \u2192 \$0\.00'
    )
}
foreach ($file in $logPatterns.Keys) {
    $stageText = Get-Content (Join-Path (Split-Path $PSScriptRoot) $file) -Raw -Encoding utf8
    foreach ($pattern in $logPatterns[$file]) {
        if ($stageText -cnotmatch $pattern) { throw "Change log entry differs in $file." }
    }
}

$strings = foreach ($result in $results.Values) {
    $p = $result.Probability.ToString('F2',$invariant)
    $v = $result.Printed.ToString('F2',$invariant)
    $n = ConvertTo-Json $result.Name -Compress
    '  {"name": '+$n+', "probability": '+$p+', "fair_value": '+$v+'}'
}
$json = "["+[Environment]::NewLine+($strings -join (','+[Environment]::NewLine))+[Environment]::NewLine+"]"
$fromJson = ConvertFrom-Json -InputObject $json
if ($fromJson.Count -ne $results.Count -or -not $json.StartsWith('[')) { throw 'Bad JSON shape.' }
$printedWeighted = 0d
for ($i=0; $i -lt $fromJson.Count; $i++) {
    $item = $fromJson[$i]
    $reference = @($results.Values)[$i]
    if ((@($item.PSObject.Properties.Name) -join ',') -cne 'name,probability,fair_value' -or
        $item.name -cne $reference.Name -or [decimal]$item.probability -ne $reference.Probability -or
        [decimal]$item.fair_value -ne $reference.Printed) { throw 'JSON row differs from the printed table.' }
    $printedWeighted += [decimal]$item.probability*[decimal]$item.fair_value
}

$history = [ordered]@{}
foreach ($line in $reportedTrailing.Keys) {
    $values = [decimal[]]$reportedTrailing[$line]
    $history[$line] = $values[0]+$values[1]-$values[2]
}
Assert-Near $history.Revenue 7d 'LTM sales'
Assert-Near $history.Net (-933d) 'LTM net income'
Assert-Near $history.Ebit (-1005d) 'LTM EBIT'
Assert-Near $history.OperatingCash (-700d) 'LTM CFO'
if ($Mode -eq 'Json') { $json; return }
[pscustomobject]$history
$results.Values
[pscustomobject]@{
    N4=$weightedPrior-$beforeN4.Weighted; R1=$weightedAfterTax-$weightedPrior
    R2=$weightedFinal-$weightedAfterTax; FullWeighted=$weightedFinal
    PrintedWeighted=$printedWeighted; WeightedCents=[decimal]::Round($printedWeighted,2,$midpoint)
    FullPrecisionCents=[decimal]::Round($weightedFinal,2,$midpoint)
}

