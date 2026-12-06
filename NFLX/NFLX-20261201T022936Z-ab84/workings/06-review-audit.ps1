$ErrorActionPreference = 'Stop'

# USD billions and billions of shares, except per-share outputs.
$tolerance = [decimal]0.000000001
$culture = [cultureinfo]::InvariantCulture
$refuteDocument = Join-Path $PSScriptRoot '..\04-refute.md'
$compareDocument = Join-Path $PSScriptRoot '..\05-compare.md'

function Assert-Near([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt $tolerance) {
        throw "$Label differs: $Actual vs $Expected"
    }
}

$knownFactor = [decimal]1
foreach ($year in 1..2) { $knownFactor *= [decimal]1.10 }
if ([decimal]121 / $knownFactor -ne [decimal]100) { throw 'Known discount calculation failed.' }

# Reuse the model's stated inputs and operating drivers, not its cash flows.
$inputs = & {
    . (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Json > $null
    $driverTable = @{}
    $frozenTable = @{}
    foreach ($key in $cases.Keys) {
        $driverTable[$key] = @(Get-Drivers $key)
        $frozenTable[$key] = @(Get-Drivers $key -HoldRatios)
    }
    @{
        Filed = $filed; Q4 = $q4; StartingDTA = $realizableDeferredTax; DTAUse = $dtaUse
        Taxes = $taxRates; Cases = $cases; Probabilities = $probability; Distress = $distress
        Treasury = $treasury; ERP = $erp; Shares = $shares; Date = $valuationDate
        MinimumCash = $minimumCash; TrappedCash = $trappedUnrestrictedCash
        Drivers = $driverTable; Frozen = $frozenTable; Original = $output
    }
}

$filed = $inputs.Filed
$q4 = $inputs.Q4
$date = $inputs.Date
$rate = $inputs.Treasury + $inputs.ERP
$fullYearSales = $q4.NineMonthRevenue + $q4.Revenue
$netSwap = $filed.InterestSwapLiability - $filed.InterestSwapAsset
$operatingCash = $inputs.MinimumCash + $inputs.TrappedCash
$liquid = $filed.Cash + $filed.ShortInvestments
$fundedCapital = $filed.Equity + $filed.Debt + $netSwap - ($liquid - $operatingCash)
$l = $filed.Debt / $fundedCapital
$q4Fcf = $q4.YearFCF - $q4.NineMonthCFO + $q4.NineMonthCapex
$q4Trade = ($q4.OperatingIncome - $q4.BookInterest) * (1 - $q4.Tax) +
    $q4.SBC + $q4.DA - $q4.RegularCapex - $q4.StudioCapex - $q4.ContentCash + $q4.ContentDA - $q4Fcf
$excess = $liquid + ($q4Fcf + $q4.StudioCapex) * 2 / 3 -
    $q4.PrincipalMaturity * $q4.NoteCoupon / 6 - $q4.PrincipalMaturity - $q4.Q3Buybacks * 2 / 3 - $operatingCash
$severance = $q4.Revenue * $q4.RestructuringRate * (1 - $q4.Tax) / 3
$filedTrade = $filed.OtherCurrentAssets - $filed.AccountsPayable - $filed.Accrued - $filed.DeferredRevenue + $filed.CurrentLeaseLiabilities
$filedOther = $filed.OtherNonCurrentAssets - $filed.LeaseAssets - $inputs.StartingDTA -
    ($filed.OtherNonCurrentLiabilities - $filed.LongLeaseLiabilities - $filed.InterestSwapLiability)
$correctedFiledTrade = $filedTrade - $filed.InterestSwapAsset
Assert-Near $fundedCapital ($operatingCash + $correctedFiledTrade + $filedOther + $inputs.StartingDTA +
    $filed.ContentAssets - $filed.ContentLiabilities + $filed.PPE + $filed.LeaseAssets - $filed.LeaseLiabilities) 'September funded operating capital'
Assert-Near $l $inputs.Original.DebtShare 'Debt share'
Assert-Near $excess $inputs.Original.Excess 'November excess cash'
Assert-Near $rate ([decimal]0.0955) 'Discount rate'

function Get-ReviewValue(
    [string]$Id, [decimal]$Discount, [bool]$CurrentSwap, [bool]$ExpenseUnlevered,
    [switch]$NoBorrow, [switch]$Freeze
) {
    $case = $inputs.Cases[$Id]
    $drivers = $inputs.Drivers[$Id]
    if ($Freeze) { $drivers = $inputs.Frozen[$Id] }
    $startTrade = $filedTrade
    $startOther = $filedOther - $filed.InterestSwapAsset
    if ($CurrentSwap) {
        $startTrade = $correctedFiledTrade
        $startOther = $filedOther
    }
    $startTrade += $q4Trade * 2 / 3
    $otherRatio = $startOther / $fullYearSales
    $growth = $case.G
    $next = 1 + $growth
    $reinvestmentReturn = $case.MoatReturn
    $forecastReturn = $case.MoatReturn
    if ($reinvestmentReturn -eq 0) {
        $reinvestmentReturn = $Discount
        $forecastReturn = $rate
    }
    $last = $drivers[-1]
    $lastTaxFactor = 1 - $inputs.Taxes[-1]
    $nopat = $last.EBIT * $next * $lastTaxFactor
    $otherTerminalInvestment = ($last.Capex - $last.DA) * $next +
        $growth * ($last.Cash - $inputs.TrappedCash + $last.Trade + $last.Revenue * $otherRatio + $last.ROU - $last.Lease)
    $matureContentCash = $last.ContentDA + ($growth / $forecastReturn * $nopat - $otherTerminalInvestment) / $next
    $matureContentRatio = $matureContentCash / $last.ContentDA

    $contentPayables = $filed.ContentLiabilities
    $content = $filed.ContentAssets + ($q4.ContentCash - $q4.ContentDA) * 2 / 3
    $ppe = $filed.PPE + ($q4.RegularCapex - $q4.DA) * 2 / 3
    $dta = $inputs.StartingDTA
    $debt = $filed.Debt - $q4.PrincipalMaturity
    $openingAssets = $operatingCash + $startTrade + $startOther + $content - $contentPayables +
        $ppe + $dta + $filed.LeaseAssets - $filed.LeaseLiabilities
    $assets = $openingAssets
    $equity = $assets - $debt - $netSwap
    $factor = [decimal]1
    $pvCash = [decimal]0
    $rows = @(
        for ($i = 0; $i -lt $drivers.Count; $i++) {
            $row = $drivers[$i]
            $period = $i + 1
            if ($row.Date -ne $date.AddYears($period).ToString('yyyy-MM-dd')) { throw "$Id cash-flow date differs in period $period" }
            if ($i -lt 3) { $paymentRatio = $case.Core.ContentCash[$i] }
            else { $paymentRatio = $case.Core.ContentCash[2] + ($matureContentRatio - $case.Core.ContentCash[2]) * ($period - 3) / 7 }
            $cashContent = $row.ContentDA * $paymentRatio
            $oneOff = [decimal]0
            if ($period -eq 1) {
                $cashContent += ($q4.ContentCash - $q4.ContentDA * $paymentRatio) / 3
                $oneOff = $severance
            }
            $income = ($row.EBIT - $case.Core.Interest[$i] * $debt) * (1 - $inputs.Taxes[$i])
            $content += $cashContent - $row.ContentDA + $row.ContentLiability - $contentPayables
            $contentPayables = $row.ContentLiability
            $ppe += $row.Capex - $row.DA
            $dta -= $inputs.DTAUse[$i]
            $endingAssets = $row.Cash + $row.Trade + $row.Revenue * $otherRatio + $row.ROU - $row.Lease +
                $content - $contentPayables + $ppe + $dta
            $investment = $endingAssets - $assets
            $fundable = $investment
            if (!$ExpenseUnlevered) { $fundable += $oneOff }
            $borrow = $fundable * $l
            if ($NoBorrow) { $borrow = [decimal]0 }
            $owner = $income - $oneOff - $investment + $borrow
            $debt += $borrow
            $equity += $income - $oneOff - $owner
            Assert-Near $endingAssets ($equity + $debt + $netSwap) "$Id period $period balance sheet"
            $assets = $endingAssets
            $factor *= 1 + $Discount
            $pvCash += $owner / $factor
            [pscustomobject]@{
                Period = $period; Revenue = $row.Revenue; EBIT = $row.EBIT; Owner = $owner
                Investment = $investment; Borrow = $borrow; Assets = $assets; Factor = $factor
            }
        }
    )
    $invest11 = $growth / $reinvestmentReturn * $nopat
    if ($Discount -eq $rate) {
        Assert-Near (($matureContentCash - $last.ContentDA) * $next + $otherTerminalInvestment) $invest11 "$Id mature ratios"
    }
    $owner11 = $nopat - $debt * $case.Core.Interest[-1] * $lastTaxFactor - $invest11
    if (!$NoBorrow) { $owner11 += $invest11 * $l }
    $terminal = $owner11 / ($Discount - $growth)
    $pvTerminal = $terminal / $factor
    $raw = ($pvCash + $pvTerminal + $excess) / $inputs.Shares
    [pscustomobject]@{
        Rows = $rows; PVExplicit = $pvCash; Terminal = $terminal; PVTerminal = $pvTerminal
        Invest11 = $invest11; NOPAT11 = $nopat; Owner11 = $owner11; Raw = $raw
        Value = [math]::Max([decimal]0, $raw); OpenAssets = $openingAssets; OpenTrade = $startTrade; OpenOther = $startOther
    }
}

# The prior rebuild is read only to check results after the driver calculation.
$reference = & {
    . (Join-Path $PSScriptRoot '04-refute-rebuild.ps1') -Json > $null
    $output
}
$refute = Get-Content -LiteralPath $refuteDocument -Raw -Encoding UTF8
$compare = Get-Content -LiteralPath $compareDocument -Raw -Encoding UTF8
$results = [ordered]@{}
$weightedR1 = [decimal]0
$weightedR2 = [decimal]0
foreach ($id in $inputs.Cases.Keys) {
    $base = Get-ReviewValue $id $rate $false $false
    $r1 = Get-ReviewValue $id $rate $true $false
    $r2 = Get-ReviewValue $id $rate $true $true
    $prior = $reference.Results[$id]
    Assert-Near $base.Value $inputs.Original.Reports[$id].Base.Floored "$id original model"
    Assert-Near $r1.Value $prior.SwapOnly.Value "$id R1"
    Assert-Near $r2.Value $prior.Corrected.Value "$id R2"
    Assert-Near $r1.OpenAssets $base.OpenAssets "$id R1 net opening assets"
    Assert-Near ($r1.OpenTrade - $base.OpenTrade) (-$filed.InterestSwapAsset) "$id R1 opening trade"
    Assert-Near ($r1.OpenOther - $base.OpenOther) $filed.InterestSwapAsset "$id R1 opening other"
    Assert-Near ($r2.Rows[0].Borrow - $r1.Rows[0].Borrow) (-$severance * $l) "$id R2 December borrowing"
    Assert-Near $r2.PVExplicit $prior.Corrected.PVExplicit "$id PV explicit"
    Assert-Near $r2.Terminal $prior.Corrected.Terminal "$id terminal"
    Assert-Near $r2.PVTerminal $prior.Corrected.PVTerminal "$id PV terminal"
    Assert-Near $r2.Invest11 $prior.Corrected.Invest11 "$id period 11 investment"
    for ($i = 0; $i -lt $r2.Rows.Count; $i++) {
        Assert-Near $r2.Rows[$i].Revenue $prior.Corrected.Rows[$i].Revenue "$id annual revenue"
        Assert-Near $r2.Rows[$i].Owner $prior.Corrected.Rows[$i].Owner "$id annual owner cash flow"
        Assert-Near $r2.Rows[$i].Assets $prior.Corrected.Rows[$i].NetAssets "$id annual net assets"
        Assert-Near $r2.Rows[$i].Investment $prior.Corrected.Rows[$i].CapitalMove "$id annual operating investment"
    }
    $low = (Get-ReviewValue $id ($rate - [decimal]0.01) $true $true).Value
    $high = (Get-ReviewValue $id ($rate + [decimal]0.01) $true $true).Value
    $noBorrow = (Get-ReviewValue $id $rate $true $true -NoBorrow).Value
    $freeze = (Get-ReviewValue $id $rate $true $true -Freeze).Value
    Assert-Near $low $prior.Low "$id -100 bp"
    Assert-Near $high $prior.High "$id +100 bp"
    Assert-Near $noBorrow $prior.NoBorrow "$id no new borrowing"
    Assert-Near $freeze $prior.Freeze "$id pre-fade ratios"
    foreach ($finding in @('R1','R2')) {
        $pattern = '(?m)^\| ' + $finding + ' \| ' + $id + ' \| (?<beforeP>\d\.\d+) [^\d\r\n]+ (?<afterP>\d\.\d+) \| \$(?<before>\d+\.\d{2}) [^\d\r\n]+ \$(?<after>\d+\.\d{2}) \|'
        $log = [regex]::Match($refute, $pattern)
        if (!$log.Success) { throw "$finding $id missing from the Refute change log" }
        $before = $base.Value
        $after = $r1.Value
        if ($finding -eq 'R2') { $before = $r1.Value; $after = $r2.Value }
        Assert-Near ([decimal]$log.Groups['beforeP'].Value) $inputs.Probabilities[$id] "$finding $id before probability"
        Assert-Near ([decimal]$log.Groups['afterP'].Value) $inputs.Probabilities[$id] "$finding $id after probability"
        Assert-Near ([decimal]$log.Groups['before'].Value) ([decimal]::Round($before, 2)) "$finding $id before value"
        Assert-Near ([decimal]$log.Groups['after'].Value) ([decimal]::Round($after, 2)) "$finding $id after value"
    }
    $weightedR1 += ($r1.Value - $base.Value) * $inputs.Probabilities[$id]
    $weightedR2 += ($r2.Value - $r1.Value) * $inputs.Probabilities[$id]
    $results[$id] = $r2.Value
    [pscustomobject]@{
        ID = $id; Original = $base.Value; R1 = $r1.Value; R2 = $r2.Value; FirstRevenue = $r2.Rows[0].Revenue
        FirstEBIT = $r2.Rows[0].EBIT; FirstOwner = $r2.Rows[0].Owner; NOPAT11 = $r2.NOPAT11
        Invest11 = $r2.Invest11; Owner11 = $r2.Owner11; PVExplicit = $r2.PVExplicit
        Terminal = $r2.Terminal; PVTerminal = $r2.PVTerminal
        Low = $low; High = $high; NoBorrow = $noBorrow; Freeze = $freeze
    } | Format-List
}
Assert-Near $weightedR1 ($reference.Weighted.Swap - $reference.Weighted.Rebuilt) 'Signed R1 effect'
Assert-Near $weightedR2 ($reference.Weighted.Corrected - $reference.Weighted.Swap) 'Signed R2 effect'
$effects = [ordered]@{ R1 = $weightedR1; R2 = $weightedR2 }
foreach ($finding in $effects.Keys) {
    $effectPattern = '(?m)^\| ' + $finding + ' \| .* \| Confirmed, applied \| \*\*[^0-9$]+\$(?<magnitude>\d+\.\d+)\*\* \|'
    $printedEffect = [regex]::Match($refute, $effectPattern)
    if (!$printedEffect.Success) { throw "$finding signed finding is missing." }
    Assert-Near ([decimal]$printedEffect.Groups['magnitude'].Value) (-[decimal]::Round($effects[$finding], 6)) "$finding printed effect"
}
foreach ($discrepancy in [regex]::Matches($compare, '(?m)^\| C\d+ \| Outside discrepancy \| .+$')) {
    if ($discrepancy.Value -notmatch '\| Rejected \| \$0\.00 \|\s*$') { throw 'Compare contains an adopted discrepancy.' }
}

$estate = $inputs.Distress
$estateFactor = [decimal]1
foreach ($year in 1..$estate.Period) { $estateFactor *= 1 + $rate }
$estateResidual = $estate.Cash + $estate.OtherRecoveries + $estate.PlatformAndRights - $estate.PriorityAndCosts - $estate.DebtClaims
$estateRaw = $estateResidual / $estateFactor / $inputs.Shares
Assert-Near $estateRaw $reference.Results.D.Unfloored 'D unfloored recovery'
$results['D'] = [math]::Max([decimal]0, $estateRaw)

$tablePattern = '(?m)^\| (?<id>[A-D]) \| (?<name>[^|]+?) \| (?<probability>\d\.\d+) \| \$(?<value>\d+\.\d{2}) \|'
$table = [regex]::Matches($compare, $tablePattern)
$refuteTable = [regex]::Matches($refute, $tablePattern)
if ($table.Count -ne $results.Count -or $refuteTable.Count -ne $table.Count) { throw 'Both tables must list every outcome exactly once.' }
$ids = @()
$sumP = [decimal]0
$weightPrinted = [decimal]0
$weightRaw = [decimal]0
$lines = @(
    foreach ($row in $table) {
        $id = $row.Groups['id'].Value
        $name = $row.Groups['name'].Value.Trim()
        $p = [decimal]$row.Groups['probability'].Value
        $v = [decimal]$row.Groups['value'].Value
        if ($row.Value -cne $refuteTable[$ids.Count].Value) { throw 'The Refute and Compare outcome rows differ.' }
        if (!$name -or $ids -contains $id) { throw 'Outcome ID or name is invalid.' }
        $ids += $id
        Assert-Near $p $inputs.Probabilities[$id] "$id probability"
        $step = [decimal]0.05
        if ($p -lt [decimal]0.10) { $step = [decimal]0.01 }
        if ($p -le 0 -or $p % $step -ne 0) { throw "Invalid probability step for $id" }
        $sumP += $p
        Assert-Near $v ([decimal]::Round($results[$id], 2)) "$id Compare printed value"
        $weightPrinted += $p * $v
        $weightRaw += $p * $results[$id]
        '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
            (ConvertTo-Json -InputObject $name -Compress), $p.ToString('F2', $culture), $v.ToString('F2', $culture)
    }
)
Assert-Near $sumP 1 'Probability sum'
Assert-Near $weightRaw $reference.Weighted.Corrected 'Unrounded final weight'
$reported = [regex]::Match($compare, '\*\*Probability-weighted value\*\* \| \*\*1\.00\*\* \| \*\*\$(?<value>\d+\.\d{2})\*\*')
if (!$reported.Success) { throw 'The printed Compare weighted value is missing.' }
$printedFairValue = [decimal]::Round($weightPrinted, 2)
Assert-Near $printedFairValue ([decimal]$reported.Groups['value'].Value) 'Weighted value from printed cents'

$json = "[`n" + ($lines -join ",`n") + "`n]"
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $table.Count -or !$json.StartsWith('[') -or !$json.EndsWith(']')) { throw 'Invalid JSON array.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $fields = @($parsed[$i].PSObject.Properties.Name)
    if ($fields.Count -ne 3 -or $fields -notcontains 'name' -or $fields -notcontains 'probability' -or $fields -notcontains 'fair_value' -or
        $parsed[$i].probability -is [string] -or $parsed[$i].fair_value -is [string]) { throw 'Invalid JSON object.' }
    if ($parsed[$i].name -cne $table[$i].Groups['name'].Value.Trim()) { throw 'JSON and outcome names differ.' }
    Assert-Near ([decimal]$parsed[$i].probability) ([decimal]$table[$i].Groups['probability'].Value) 'JSON probability'
    Assert-Near ([decimal]$parsed[$i].fair_value) ([decimal]$table[$i].Groups['value'].Value) 'JSON fair value'
}

[pscustomobject]@{
    DiscountRate = $rate; DebtShare = $l; Excess = $excess; Severance = $severance; EstateRaw = $estateRaw
    R1WeightedEffect = $weightedR1; R2WeightedEffect = $weightedR2; ProbabilitySum = $sumP
    WeightedUnrounded = $weightRaw; WeightedFromPrintedCents = $weightPrinted; FairValue = $printedFairValue
} | Format-List
$json
