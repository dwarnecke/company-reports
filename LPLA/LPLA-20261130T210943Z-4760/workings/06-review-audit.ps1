$ErrorActionPreference = 'Stop'

# USD millions unless stated otherwise. September 2026 10-Q cover and Notes 9, 13 and 17.
$date = [datetime]'2026-11-30'
$treasuryRate = 0.0493D
$impliedPremium = 0.0441D
$recordShareProxy = 77.868413D
$dilutiveShares = 0.310D
$payoutPerShare = 0.30D
$corporateCashProxy = 562.759D
$minimumOperatingCash = 450D
$septemberDebt = 7802.917D
$septemberBookEquity = 5812.318D
$septemberFaceDebt = 7836D
# November 424B5, Use of Proceeds and Capitalization, and November 18 8-K, Items 1.01 and 2.03.
$additionalRevolvingDebt = 411D
$newSeniorPrincipal = 750D
$intendedRepayment = 743.6D
$tranches = @(
    ,@(500D, 0.057D,   '2027-05-20')
    ,@(400D, 0.04625D, '2027-11-15')
    ,@(500D, 0.049D,   '2028-04-03')
    ,@(750D, 0.0675D,  '2028-11-17')
    ,@(1020D,0.05151D, '2028-12-05')
    ,@(900D, 0.04D,    '2029-03-15')
    ,@((616D + $additionalRevolvingDebt - $intendedRepayment), 0.05299D, '2029-05-20')
    ,@($newSeniorPrincipal, 0.0585D, '2029-11-16')
    ,@(750D, 0.052D,   '2030-03-15')
    ,@(500D, 0.0515D,  '2030-06-15')
    ,@(400D, 0.04375D, '2031-05-15')
    ,@(500D, 0.06D,    '2034-05-20')
    ,@(500D, 0.0565D,  '2035-03-15')
    ,@(500D, 0.0575D,  '2035-06-15')
)
$distressName = 'Financial Restructuring'
$publishedWeight = 316.75D
$tolerance = 0.000000001D

function Assert-Near([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt $Tolerance) { throw "$Label differs: $Actual versus $Expected" }
}

function Get-Cents([decimal]$Value) { [decimal]::Round($Value, 2) }

function Read-StageTable([string]$File, [string]$Heading) {
    $target = "## $Heading"
    $inside = $false
    foreach ($line in Get-Content -LiteralPath (Join-Path $PSScriptRoot "..\$File") -Encoding UTF8) {
        if ($line -eq $target) { $inside = $true; continue }
        if ($inside -and $line.StartsWith('## ')) { break }
        if ($inside -and $line.StartsWith('|')) {
            ,@($line.Trim('|').Split('|') | ForEach-Object { $_.Trim() })
        }
    }
}

function Read-Number([string]$Value) {
    [decimal]::Parse($Value.Trim().Replace('$','').Replace([char]0x2212, '-'), [cultureinfo]::InvariantCulture)
}

# Run Model's operating driver engine. Ignore its debt service, net income, FCFE and value.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Compact
$reviewRate = $treasuryRate + $impliedPremium
$shareCount = $recordShareProxy + $dilutiveShares
$dividendPaid = $recordShareProxy * $payoutPerShare
$beforeCash = $corporateCashProxy - $minimumOperatingCash
$afterCash = $beforeCash - $dividendPaid
$fundingCapital = $septemberDebt + $septemberBookEquity - $beforeCash
$fundingFraction = $septemberDebt / $fundingCapital
$grossOpeningDebt = $septemberFaceDebt + $additionalRevolvingDebt + $newSeniorPrincipal - $intendedRepayment

[decimal]$trancheTotal = 0
[decimal]$runRate = 0
foreach ($tranche in $tranches) {
    $trancheTotal += $tranche[0]
    $runRate += $tranche[0] * $tranche[1]
}
Assert-Near $trancheTotal $grossOpeningDebt 0 'Principal tie-out'
Assert-Near $fundingFraction $debtShare $tolerance 'Opening debt allocation'
Assert-Near $reviewRate $discountRate 0 'Discount rate'
Assert-Near $shareCount $shares 0 'Share denominator'

function Get-ExistingDays([datetime]$Maturity, [datetime]$Start, [datetime]$End) {
    if ($Maturity -le $Start) { return 0 }
    if ($Maturity -ge $End) { return ($End - $Start).Days }
    ($Maturity - $Start).Days
}

function Get-Interest([decimal]$Debt, [decimal]$Marginal, [datetime]$Start, [datetime]$End) {
    [decimal]$days = ($End - $Start).Days
    [decimal]$remainingDebt = $Debt
    [decimal]$legacyExpense = 0
    foreach ($tranche in $tranches) {
        $dayCount = Get-ExistingDays ([datetime]$tranche[2]) $Start $End
        $weightedPrincipal = $tranche[0] * $dayCount / $days
        $legacyExpense += $weightedPrincipal * $tranche[1]
        $remainingDebt -= $weightedPrincipal
    }
    $legacyExpense + $remainingDebt * $Marginal
}

$knownFactor = 1D
foreach ($period in 1..2) { $knownFactor *= 1D / 1.25D }
Assert-Near $knownFactor 0.64D 0 'Known discount check'
$knownDays = Get-ExistingDays ([datetime]'2028-02-29') ([datetime]'2028-02-28') ([datetime]'2028-03-01')
Assert-Near $knownDays 1D 0 'Known maturity-day check'

function Get-ReviewedValue($Case, [decimal]$Rate, [decimal]$Funding, [bool]$HoldRatios) {
    # Extract operating lines recalculated from the scenario anchors and monthly stub.
    $operating = (Get-Outcome $Case $Rate $Funding $HoldRatios).Years
    [decimal]$debt = $grossOpeningDebt
    [decimal]$factor = 1
    [decimal]$pv = 0
    [decimal]$pvDelta = 0
    $start = $date
    $reviewRows = @(foreach ($period in 1..10) {
        $row = $operating[$period-1]
        $end = $date.AddYears($period)
        if ([datetime]$row.End -ne $end) { throw "Period $period timing differs." }
        $coupon = $borrowRate
        if ($Case.Name -eq 'Advisor Portability') { $coupon = Get-RateAtPeriod $portabilityBorrowRate $period }
        $interest = Get-Interest $debt $coupon $start $end
        $credit = 0D
        if ($period -le 2) { $credit = $earlyCashTaxCredit }
        $income = ($row.OpIncome - $interest) * (1D - $taxRate) + $credit
        $netInvestment = $row.Capex + $row.WC + $row.OtherInvestment - $row.DA
        $borrowing = $Funding * $netInvestment
        $ownerFlow = $income - $netInvestment + $borrowing
        $factor *= 1D / (1D + $Rate)
        $pv += $ownerFlow * $factor
        $pvDelta += ($debt * $coupon - $interest) * (1D - $taxRate) * $factor
        $debt += $borrowing
        Assert-Near $debt $row.EndingDebt $tolerance "Ending debt P$period"
        Assert-Near ($row.NetOpAssets - $debt) $row.EndingEquity $tolerance "Balance sheet P$period"
        $start = $end
        [pscustomobject]@{Period=$period; Date=$end.ToString('yyyy-MM-dd'); Interest=$interest; NetIncome=$income; FCFE=$ownerFlow; Debt=$debt; DF=$factor; PV=$ownerFlow*$factor}
    })
    $last = $operating[-1]
    $g = $Case.TerminalGrowth
    $return = $Rate
    if ($Case.MoatReturn -gt 0D) { $return = $Case.MoatReturn }
    $nopat = $last.OpIncome * (1D + $g) * (1D - $taxRate)
    $reinvestment = ($g / $return) * $nopat
    $terminalInterest = $debt * $coupon
    $terminalIncome = $nopat - $terminalInterest * (1D - $taxRate)
    $terminalFlow = $terminalIncome - $reinvestment + $Funding * $reinvestment
    $tv = $terminalFlow / ($Rate - $g)
    $pvTerminal = $tv * $factor
    $before = ($pv - $pvDelta + $pvTerminal + $beforeCash) / $shareCount
    $dividendOnly = ($pv - $pvDelta + $pvTerminal + $afterCash) / $shareCount
    $reviewed = ($pv + $pvTerminal + $afterCash) / $shareCount
    [pscustomobject]@{Before=$before; DividendOnly=$dividendOnly; Value=[math]::Max(0D,$reviewed); Rows=$reviewRows; NOPAT=$nopat; Reinvestment=$reinvestment;
        TerminalFlow=$terminalFlow; TerminalValue=$tv; PVTerminal=$pvTerminal; PVYears=$pv; InterestEffect=$pvDelta/$shareCount}
}

$refuteRows = @(Read-StageTable '04-refute.md' 'Outcome table' | Where-Object { $_[0] -match '^[A-E]$' })
$compareRows = @(Read-StageTable '05-compare.md' 'Outcome table' | Where-Object { $_[0] -match '^[A-E]$' })
$weighRows = @(Read-StageTable '02-weigh.md' 'Outcomes' | Where-Object { $_[0] -match '^[A-E]$' })
$modelRows = @(Read-StageTable '03-model.md' 'Outcome table' | Where-Object { $_[0] -match '^[A-E]$' })
$appliedRefute = @(Read-StageTable '04-refute.md' 'Findings' | Where-Object { $_[0] -match '^R\d+$' -and $_[3] -match 'applied$' })
$adoptedCompare = @(Read-StageTable '05-compare.md' 'Findings' | Where-Object { $_[0] -match '^C\d+$' -and $_[3] -eq 'Confirmed' })
$refuteLog = @(Read-StageTable '04-refute.md' 'Change log' | Where-Object { $_[0] -in 'R1','R2' })
$compareLog = @(Read-StageTable '05-compare.md' 'Change log' | Where-Object { $_[0] -match '^C\d+$' })
$refuteSens = @(Read-StageTable '04-refute.md' 'Sensitivities' | Where-Object { $_[0] -match '^[A-D]$' })
$compareSens = @(Read-StageTable '05-compare.md' 'Sensitivities' | Where-Object { $_[0] -match '^[A-E]$' })
if ($refuteRows.Count -ne 5 -or $compareRows.Count -ne 5 -or $weighRows.Count -ne 5 -or $modelRows.Count -ne 5 -or
    $adoptedCompare.Count -ne 0 -or $compareLog.Count -ne 0 -or $refuteLog.Count -ne 8 -or (($appliedRefute | ForEach-Object { $_[0] }) -join ',') -ne 'R1,R2') {
    throw 'Unexpected outcome or change log count.'
}

$audited = [ordered]@{}
[decimal]$weightedR1 = 0
[decimal]$weightedR2 = 0
[decimal]$preciseWeight = 0
foreach ($id in $path.Keys) {
    $case = $path[$id]
    $one = Get-ReviewedValue $case $reviewRate $fundingFraction $false
    $sensitivity = @(
        (Get-ReviewedValue $case ($reviewRate - 0.01D) $fundingFraction $false).Value
        (Get-ReviewedValue $case ($reviewRate + 0.01D) $fundingFraction $false).Value
        (Get-ReviewedValue $case $reviewRate 0D $false).Value
        (Get-ReviewedValue $case $reviewRate $fundingFraction $true).Value
    )
    for ($i = 0; $i -lt 4; $i++) {
        foreach ($table in @(@{Rows=$refuteSens}, @{Rows=$compareSens})) {
            $sensitivityRow = $table.Rows | Where-Object { $_[0] -eq $id } | ForEach-Object { ,$_ }
            Assert-Near (Get-Cents $sensitivity[$i]) (Read-Number $sensitivityRow[$i+1]) 0 "$id sensitivity $i"
        }
    }
    foreach ($finding in 'R1','R2') {
        $log = $refuteLog | Where-Object { $_[0] -eq $finding -and $_[1] -eq $id } | ForEach-Object { ,$_ }
        # Parse the printed arrow by its Unicode code point for Windows PowerShell compatibility.
        $logProbabilities = $log[2].Split([char]0x2192)
        $logValues = $log[3].Split([char]0x2192)
        $startValue = $one.Before
        $endValue = $one.DividendOnly
        if ($finding -eq 'R2') { $startValue = $one.DividendOnly; $endValue = $one.Value }
        Assert-Near (Read-Number $logProbabilities[0]) $case.Probability 0 "$finding $id prior probability"
        Assert-Near (Read-Number $logProbabilities[1]) $case.Probability 0 "$finding $id final probability"
        Assert-Near (Read-Number $logValues[0]) (Get-Cents $startValue) 0 "$finding $id prior value"
        Assert-Near (Read-Number $logValues[1]) (Get-Cents $endValue) 0 "$finding $id final value"
    }
    $modelRow = $modelRows | Where-Object { $_[0] -eq $id } | ForEach-Object { ,$_ }
    Assert-Near (Get-Cents $one.Before) (Read-Number $modelRow[3]) 0 "$id original model"
    $weightedR1 += $case.Probability * ($one.DividendOnly - $one.Before)
    $weightedR2 += $case.Probability * ($one.Value - $one.DividendOnly)
    $preciseWeight += $case.Probability * $one.Value
    $audited[$id] = [pscustomobject]@{ID=$id; Name=$case.Name; Probability=$case.Probability; Value=Get-Cents $one.Value}
    [pscustomobject]@{ID=$id; Before=$one.Before; DividendOnly=$one.DividendOnly; Final=$one.Value; P1Interest=$one.Rows[0].Interest;
        P1Flow=$one.Rows[0].FCFE; P10DF=$one.Rows[9].DF; PVYears=$one.PVYears; NOPAT=$one.NOPAT; Reinvestment=$one.Reinvestment;
        P11Flow=$one.TerminalFlow; TerminalValue=$one.TerminalValue; PVTerminal=$one.PVTerminal; Sensitivities=$sensitivity} | Format-List | Out-String -Width 200
}

$estateTangible = $fundingCapital + $afterCash - $filed.Goodwill - $filed.BoughtIntangibles
$estateProceeds = $estateTangible - (1D-$distressLoanRecovery)*$filed.AdvisorLoans - (1D-$distressPropertyRecovery)*$filed.PPE +
    $distressFranchiseRecovery*($filed.Goodwill+$filed.BoughtIntangibles) - $defaultAdminCost
$estateBefore = ($estateProceeds + $dividendPaid - $grossOpeningDebt) / $shareCount
$estateUnfloored = ($estateProceeds - $grossOpeningDebt) / $shareCount
$audited['E'] = [pscustomobject]@{ID='E'; Name=$distressName; Probability=$defaultProbability; Value=Get-Cents ([math]::Max(0D,$estateUnfloored))}
$distressSens = $compareSens | Where-Object { $_[0] -eq 'E' } | ForEach-Object { ,$_ }
foreach ($entry in $distressSens[1..4]) { Assert-Near (Read-Number $entry) $audited['E'].Value 0 'E sensitivity' }

[decimal]$probabilityTotal = 0
[decimal]$printedWeight = 0
foreach ($record in $audited.Values) {
    foreach ($table in @(@{Rows=$refuteRows}, @{Rows=$compareRows}, @{Rows=$weighRows})) {
        $reported = $table.Rows | Where-Object { $_[0] -eq $record.ID } | ForEach-Object { ,$_ }
        if ($record.Name -cne $reported[1]) { throw "Name mismatch for $($record.ID)." }
        if ($reported.Count -eq 4) {
            Assert-Near (Read-Number $reported[2]) $record.Probability 0 'Final probability'
            Assert-Near (Read-Number $reported[3]) $record.Value 0 'Final per-share value'
        } else {
            Assert-Near (Read-Number $reported[3]) $record.Probability 0 'Weigh probability'
        }
    }
    $step = 0.05D
    if ($record.Probability -lt 0.10D) { $step = 0.01D }
    if ($record.Probability -le 0D -or $record.Probability % $step -ne 0D) { throw 'Invalid probability increment.' }
    $probabilityTotal += $record.Probability
    $printedWeight += $record.Probability * $record.Value
}
Assert-Near $probabilityTotal 1D $tolerance 'Probability sum'
Assert-Near (Get-Cents $printedWeight) $publishedWeight 0 'Printed weighted value'
Assert-Near (Get-Cents $preciseWeight) $publishedWeight 0 'Unrounded weighted value'
Assert-Near (Get-Cents $weightedR1) (Read-Number $appliedRefute[0][4]) 0 'R1 weighted effect'
Assert-Near (Get-Cents $weightedR2) (Read-Number $appliedRefute[1][4]) 0 'R2 weighted effect'

$jsonRows = foreach ($record in $audited.Values) {
    $quotedName = ConvertTo-Json -InputObject $record.Name -Compress
    '  {"name": ' + $quotedName + ', "probability": ' + $record.Probability.ToString('F2',[cultureinfo]::InvariantCulture) +
        ', "fair_value": ' + $record.Value.ToString('F2',[cultureinfo]::InvariantCulture) + '}'
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = @(ConvertFrom-Json -InputObject $json | ForEach-Object { $_ })
$expectedRecords = @($audited.Values | ForEach-Object { $_ })
if ($parsed.Count -ne $expectedRecords.Count) { throw 'Wrong JSON array length.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    $expected = $expectedRecords[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $item.name -cne $expected.Name -or
        $item.probability -is [string] -or $item.fair_value -is [string]) { throw "Invalid structure or name in JSON row $i." }
    Assert-Near ([decimal]$item.probability) $expected.Probability 0 'JSON probability'
    Assert-Near ([decimal]$item.fair_value) $expected.Value 0 'JSON fair value'
}

[pscustomobject]@{Dividend=$dividendPaid; ExcessCash=$afterCash; Debt=$grossOpeningDebt; OpeningCoupons=$runRate; DebtShare=$fundingFraction;
    DistressBefore=$estateBefore; DistressAfter=$estateUnfloored; DistressResidual=$estateProceeds-$grossOpeningDebt;
    ProbabilityTotal=$probabilityTotal; PreciseWeight=$preciseWeight; PrintedWeight=$printedWeight; R1=$weightedR1; R2=$weightedR2} | Format-List | Out-String -Width 200
$json
