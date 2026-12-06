$ErrorActionPreference = 'Stop'
# Inputs are USD billions except rates, dates and per-share amounts.
# Treasury 2026-11-30 and Damodaran 2026-11-01 adjusted payout.
$valuationDate = [datetime]'2026-11-30'
[decimal]$r = [decimal]'.0493' + [decimal]'.0441'
# November 30 ECB units per EUR, with issuance face values from R1 sources.
[decimal]$usdEur = '1.0894'
[decimal]$cadEur = '1.5554'
[decimal]$hkdEur = '8.5326'
[decimal]$sgdEur = '1.4071'
[decimal]$hongKongFace = 16
[decimal]$singaporeFace = '2.28'
[decimal]$asiaFees = '.05'
[decimal]$waymoDebt = 5
[decimal]$waymoRate = [decimal]'.0398' + [decimal]'.0525'
$waymoMaturityPeriod = 6
$waymoFinalFraction = [decimal]11 / 12
# Historical FY2025, 9M2025 and 9M2026 filing figures, respectively.
$history = @{
    Revenue=@(402.836,289.007,357.269); EBIT=@(129.039,93.105,121.042)
    CommonNI=@(132.170,97.715,200.855); CashCapex=@(91.447,63.596,131.953)
}
$ids = @('A','B','C','D','E','F')
$going = $ids[0..4]
$tolerance = [decimal]'.000000001'
$numericTolerance = [decimal]'.00000001'
$culture = [Globalization.CultureInfo]::InvariantCulture

function Assert-Review([decimal]$computed, [decimal]$expected, [string]$label, [decimal]$tol=$numericTolerance) {
    if ([math]::Abs($computed - $expected) -gt $tol) { throw "$label calculated $computed, expected $expected" }
}
function Round-PerShare([decimal]$amount) { return [decimal]::Round($amount,2,[MidpointRounding]::AwayFromZero) }
function PV-Factor([decimal]$rate, [int]$years) {
    [decimal]$factor = 1
    for ($k=0;$k -lt $years;$k++) { $factor *= 1 + $rate }
    return 1 / $factor
}
function Section-Rows([string]$file, [string]$title, [string[]]$validKeys) {
    $lines = Get-Content -Encoding UTF8 $file
    $active = $false
    foreach ($line in $lines) {
        if ($line -match '^## (.+)$') {
            if ($active) { break }
            $active = $Matches[1] -eq $title
        }
        if ($active -and $line.StartsWith('|')) {
            $columns = $line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
            if ($columns[0] -in $validKeys) { [pscustomobject]@{ Columns=$columns } }
        }
    }
}
function Money-Value([string]$text) { return [decimal]$text.Replace('$','').Replace(',','') }
function Check-Log($row, [decimal]$weight, [decimal]$before, [decimal]$after) {
    if (!$row) { throw 'Required published change log row missing' }
    $col = $row.Columns
    $p0,$p1 = $col[2].Split([char]0x2192)
    $v0,$v1 = $col[3].Split([char]0x2192)
    Assert-Review ([decimal]$p0) $weight "Log $($col[0]) $($col[1]) before probability" 0
    Assert-Review ([decimal]$p1) $weight "Log $($col[0]) $($col[1]) after probability" 0
    Assert-Review (Money-Value $v0) (Round-PerShare $before) "Log $($col[0]) $($col[1]) before value" 0
    Assert-Review (Money-Value $v1) (Round-PerShare $after) "Log $($col[0]) $($col[1]) after value" 0
}

Assert-Review (121 * (PV-Factor ([decimal]'.10') 2)) 100 'Known two-period calculation' 0
$trailing = @{}
foreach ($metric in $history.Keys) {
    $series = $history[$metric]
    $trailing[$metric] = [decimal]$series[0] - [decimal]$series[1] + [decimal]$series[2]
}

# Execute the two stage models without export, using their driver tables.
$pre = & {
    . ./03-model-dcf.ps1 | Out-Null
    [pscustomobject]@{
        Cases=$cases; Results=$answers; BaseTax=$baseTax; Credits=$usableExistingCredits
        Sept=$sept; Distress=$distress; SeptTrade=$sepTradeLiabilities; Claims=$valuationClaims
        Fiscal25=$fy25; Nine25=$fy25NineMonths; Nine26=$fy26NineMonths; ForecastQ4=$q4Sales
        Opening=$opening; Excess=$excess; DebtShare=$debtShare
    }
}
$post = & {
    . ./04-refute-rebuild.ps1 | Out-Null
    [pscustomobject]@{ Results=$corrected; Variants=$sensitivities; Hist=$ttm }
}
$refuteArchive = Import-Csv ./04-refute-values.csv
$refuteConstants = Import-Csv ./04-refute-constants.csv
$refuteSensitivity = Import-Csv ./04-refute-sensitivities.csv
$refuteLog = Section-Rows ../04-refute.md 'Change log' @('R1','R2','R3')
$compareLog = Section-Rows ../05-compare.md 'Change log' @('C1','C2')
$refuteTable = Section-Rows ../04-refute.md 'Outcome table' $ids
$compareTable = Section-Rows ../05-compare.md 'Outcome table' $ids
$weighTable = Section-Rows ../02-weigh.md 'Outcomes' $ids
Assert-Review $trailing.Revenue ([decimal]$post.Hist.Revenue) 'TTM revenue'
Assert-Review $trailing.EBIT ([decimal]$post.Hist.EBIT) 'TTM EBIT'
Assert-Review $trailing.CommonNI ([decimal]$post.Hist.CommonNI) 'TTM common earnings'
Assert-Review $trailing.CashCapex ([decimal]$post.Hist.CashCapex) 'TTM capex'
Assert-Review $r ([decimal]$refuteConstants.Rate) 'Source discount rate' 0

[decimal]$sepFinance = [decimal]$pre.Sept.Debt + [decimal]$pre.Sept.FinanceLeases
[decimal]$sepAssets = [decimal]$pre.Sept.CashEquivalents + [decimal]$pre.Sept.DebtSecurities +
    [decimal]$pre.Sept.ListedEquity + [decimal]$pre.Sept.PrivateSecurities
[decimal]$septIC = [decimal]$pre.Sept.Equity + $sepFinance - $sepAssets + 25 +
    [decimal]$pre.Claims + [decimal]$pre.Sept.SecuritiesDTL
[decimal]$l = $sepFinance / $septIC
Assert-Review $l ([decimal]$refuteConstants.DebtShare) 'September leverage ratio'

# Independent November bridge from the previously recorded inputs and valuation conventions.
[decimal]$baseDebtProceeds = 6 * $usdEur + 6 * $usdEur / $cadEur + [decimal]'1.5' - [decimal]'.15'
[decimal]$asiaGross = $hongKongFace * $usdEur / $hkdEur + $singaporeFace * $usdEur / $sgdEur
[decimal]$asiaNet = $asiaGross - $asiaFees
[decimal]$preferredAnnual = [decimal]'.385' / 20 * 1000 * [decimal]'.0625'
[decimal]$shares = [decimal]'12.294' + [decimal]'.112' +
    [decimal]'.385' / 20 * ([decimal]'2.2520' + [decimal]'2.8160' + [decimal]'2.2740' + [decimal]'2.8420') / 4
[decimal]$cashOperatingStub = (51 - ([decimal]200 - [decimal]'131.953') - [decimal]'4.5' - [decimal]'1.2') * 2 / 3
[decimal]$sepCash = [decimal]$pre.Sept.CashEquivalents + [decimal]$pre.Sept.DebtSecurities
[decimal]$novCashUnadjusted = $sepCash + $baseDebtProceeds + $cashOperatingStub - 10 - $preferredAnnual / 4
[decimal]$portfolio = [decimal]$pre.Sept.ListedEquity - [decimal]$pre.Sept.RestrictedSpaceX * [decimal]'.10' +
    [decimal]$pre.Sept.PrivateSecurities * [decimal]'.65' + 10
[decimal]$excess0 = $novCashUnadjusted - 25 + $portfolio - [decimal]$pre.Sept.SecuritiesDTL -
    [decimal]$pre.Claims - [decimal]$pre.Sept.NCI
[decimal]$openingDebt0 = $sepFinance + $baseDebtProceeds + $waymoDebt + 3 - [decimal]'.8'
Assert-Review $openingDebt0 ([decimal]$pre.Opening.Debt) 'Opening pre-fix debt'
Assert-Review $excess0 ([decimal]$pre.Excess) 'Opening pre-fix excess'
Assert-Review $asiaGross ([decimal]$refuteConstants.AsiaFace) 'Asia gross'
Assert-Review ($openingDebt0+$asiaNet) ([decimal]$refuteConstants.DebtAfter) 'Corrected debt'
Assert-Review ($excess0+$asiaNet) ([decimal]$refuteConstants.ExcessAfter) 'Corrected excess'
Assert-Review $shares ([decimal]$refuteConstants.Shares) 'Diluted shares'
Assert-Review $waymoRate ([decimal]$refuteConstants.WaymoRateProxy) 'Waymo interest proxy' 0

function Price-FromDrivers([string]$id, [int]$step, [string]$borrowing='Base', [decimal]$rate=$r) {
    $case = $pre.Cases[$id]
    $op = $pre.Results[$id].Schedule
    [decimal]$currentDebt = $openingDebt0
    [decimal]$excess = $excess0
    if ($step -ge 1) { $currentDebt += $asiaNet; $excess += $asiaNet }
    [decimal]$explicitPV = 0
    [decimal]$caseRate = $case.Interest
    $years = [Collections.Generic.List[object]]::new()
    for ($i=0;$i -lt 10;$i++) {
        $period = $i+1
        $row = $op[$i]
        if ($row.Date -ne $valuationDate.AddYears($period).ToString('yyyy-MM-dd')) { throw "Date drift in $id P$period" }
        [decimal]$interest = $currentDebt * $caseRate
        if ($step -ge 2 -and $period -le $waymoMaturityPeriod) {
            [decimal]$fraction = 1
            if ($period -eq $waymoMaturityPeriod) { $fraction = $waymoFinalFraction }
            $interest += $waymoDebt * ($waymoRate - $caseRate) * $fraction
        }
        [decimal]$preferred = 0
        if ($period -lt 3) { $preferred = $preferredAnnual }
        if ($period -eq 3) { $preferred = $preferredAnnual/2 }
        [decimal]$income = ([decimal]$row.EBIT-$interest)*(1-$pre.BaseTax[$i]) + $pre.Credits[$i] -
            $preferred - [decimal]$case.RiskCash[$i]
        [decimal]$netInvestment = [decimal]$row.Capex-[decimal]$row.DA+[decimal]$row.WCI+[decimal]$row.OtherI
        [decimal]$draw = [math]::Max(-$currentDebt,$l*$netInvestment)
        if ($borrowing -eq 'Zero') { $draw = 0 }
        if ($borrowing -eq 'Repayments') { $draw = [math]::Min([decimal]0,$draw) }
        [decimal]$flow = $income - $netInvestment + $draw
        $explicitPV += $flow * (PV-Factor $rate $period)
        $currentDebt += $draw
        $years.Add([pscustomobject]@{Date=$row.Date; NI=$income; Debt=$currentDebt; Interest=$interest; OwnerCF=$flow})
    }
    [decimal]$g = $case.G
    [decimal]$rNew = $case.R
    [decimal]$afterTax = 1-$pre.BaseTax[9]
    [decimal]$nopat11 = [decimal]$op[9].EBIT * (1+$g) * $afterTax
    [decimal]$investment11 = $g/$rNew*$nopat11
    [decimal]$terminalBorrowing = $l*$investment11
    if ($borrowing -ne 'Base') { $terminalBorrowing = 0 }
    [decimal]$cash11 = $nopat11 - $currentDebt*$caseRate*$afterTax - $investment11 + $terminalBorrowing
    [decimal]$terminal = $cash11/($rate-$g)
    [decimal]$terminalPV = $terminal * (PV-Factor $rate 10)
    [decimal]$unfloored = ($explicitPV+$terminalPV+$excess)/$shares
    return [pscustomobject]@{
        Price=[math]::Max([decimal]0,$unfloored); PV=$explicitPV; TV=$terminal; TerminalPV=$terminalPV
        NOPAT11=$nopat11; Invest11=$investment11; Cash11=$cash11; Years=$years
    }
}

$audit = @{}
foreach ($id in $going) {
    $d = $pre.Cases[$id]
    $driverGrowth = [decimal[]]@(
        ((1+[decimal]$d.Volume[0])*(1+[decimal]$d.Yield[0])-1),
        $d.YouTube[0],$d.Network[0],$d.Subs[0],$d.Hosted[0],$d.TPU[0],$d.Bets[0]
    )
    [decimal]$p1=0
    for ($j=0;$j -lt 7;$j++) {
        [decimal]$q4Share = [decimal]1/12
        if ($j -lt 5) { $q4Share = (1 - $pre.Nine25[$j]/$pre.Fiscal25[$j])/3 }
        $p1 += $pre.ForecastQ4[$j]/3 +
            ($pre.Nine26[$j]+$pre.ForecastQ4[$j])*(1+$driverGrowth[$j])*(1-$q4Share)
    }
    $p0 = Price-FromDrivers $id 0
    $pAsia = Price-FromDrivers $id 1
    $pFinal = Price-FromDrivers $id 2
    $result = $post.Results[$id]
    $archive = $refuteArchive | Where-Object ID -eq $id
    Assert-Review $p1 ([decimal]$result.Rows[0].Revenue) "$id first fiscal stub"
    Assert-Review $p0.Price ([decimal]$pre.Results[$id].PerShare) "$id model value"
    Assert-Review $pFinal.Price ([decimal]$archive.Price) "$id refute value"
    Assert-Review $pFinal.PV ([decimal]$archive.ExplicitPV) "$id explicit PV"
    Assert-Review $pFinal.TV ([decimal]$archive.TV) "$id terminal value"
    Assert-Review $pFinal.TerminalPV ([decimal]$archive.TerminalPV) "$id terminal PV"
    Assert-Review $pFinal.NOPAT11 ([decimal]$archive.NOPAT11) "$id terminal NOPAT"
    Assert-Review $pFinal.Invest11 ([decimal]$archive.NetI11) "$id terminal reinvestment"
    Assert-Review $pFinal.Cash11 ([decimal]$archive.Flow11) "$id terminal cash flow"
    for ($i=0;$i -lt 10;$i++) {
        $row = $result.Rows[$i]
        $test = $pFinal.Years[$i]
        Assert-Review $test.OwnerCF $row.OwnerCF "$id P$($i+1) cash"
        Assert-Review $test.Interest $row.Interest "$id P$($i+1) interest"
        Assert-Review $test.NI $row.CommonNI "$id P$($i+1) normalized income"
        Assert-Review $test.Debt $row.Debt "$id P$($i+1) opening-to-closing debt"
        Assert-Review ([decimal]$row.Asset-[decimal]$row.OpLiab) ([decimal]$row.Debt+[decimal]$row.Equity) "$id P$($i+1) balance"
    }
    $freshSensitivity = $post.Variants | Where-Object ID -eq $id
    $archivedSensitivity = $refuteSensitivity | Where-Object ID -eq $id
    $compareSensitivity = Section-Rows ../05-compare.md 'Sensitivities' @($id)
    $sensColumns = @('Minus100','Plus100','NoNewBorrowing','Freeze')
    for ($i=0;$i -lt $sensColumns.Count;$i++) {
        $key = $sensColumns[$i]
        Assert-Review ([decimal]$freshSensitivity.$key) ([decimal]$archivedSensitivity.$key) "$id $key rebuilt sensitivity"
        Assert-Review (Round-PerShare ([decimal]$freshSensitivity.$key)) (Money-Value $compareSensitivity.Columns[$i+1]) "$id $key published sensitivity" 0
    }
    Assert-Review (Price-FromDrivers $id 2 'Repayments').Price ([decimal]$freshSensitivity.NoNewBorrowing) "$id independent repayments sensitivity"
    [decimal]$probability = $d.Prob
    Check-Log ($refuteLog | Where-Object { $_.Columns[0] -eq 'R1' -and $_.Columns[1] -eq $id }) $probability $p0.Price $pAsia.Price
    Check-Log ($refuteLog | Where-Object { $_.Columns[0] -eq 'R2' -and $_.Columns[1] -eq $id }) $probability $pAsia.Price $pFinal.Price
    Check-Log ($compareLog | Where-Object { $_.Columns[0] -eq 'C1' -and $_.Columns[1] -eq $id }) $probability $pFinal.Price $pFinal.Price
    if ($id -in 'B','C') {
        Check-Log ($compareLog | Where-Object { $_.Columns[0] -eq 'C2' -and $_.Columns[1] -eq $id }) $probability $pFinal.Price $pFinal.Price
    }
    $audit[$id] = [pscustomobject]@{Base=$p0.Price; Asia=$pAsia.Price; Value=$pFinal.Price; Prob=$probability; P1=$p1; TV=$pFinal.TV}
}

$zeroDrawD = Price-FromDrivers 'D' 2 'Zero'
$repayD = Price-FromDrivers 'D' 2 'Repayments'
Check-Log ($refuteLog | Where-Object { $_.Columns[0] -eq 'R3' }) ([decimal]'.10') $zeroDrawD.Price $repayD.Price

# F remains a point-in-time recovery; independently verify its prior floor.
$f = $pre.Distress
[decimal]$assetsF = [decimal]$f.Liquid + [decimal]$f.OtherOpAssetsAndIP +
    [decimal]$pre.Sept.ListedEquity*[decimal]$f.MarketableRealization +
    ([decimal]$pre.Sept.PrivateSecurities+10)*[decimal]$f.PrivateRealization +
    [decimal]$pre.Sept.Receivables*[decimal]$f.CustomerCollection +
    [decimal]$pre.Sept.Inventory*[decimal]$f.InventoryRealization +
    [decimal]$f.PPEAtEvent*[decimal]$f.PPERealization
[decimal]$claimsF = [decimal]$pre.SeptTrade + [decimal]$pre.Claims + [decimal]$pre.Sept.NCI +
    [decimal]$f.DebtAtEvent + [decimal]$f.WindDownLease + [decimal]$f.IncrementalSupplyClaims +
    [decimal]$f.BackstopClaims + [decimal]$f.Administration
[decimal]$unflooredF = ($assetsF-$claimsF)*(PV-Factor $r $f.Year)/$shares
Assert-Review $unflooredF ([decimal]$refuteConstants.FUnfloored) 'F unfloored value'
[decimal]$valueF = [math]::Max([decimal]0,$unflooredF)
$audit.F = [pscustomobject]@{Base=$valueF; Asia=$valueF; Value=$valueF; Prob=[decimal]'.01'; P1=$null; TV=$null}

if ($refuteTable.Count -ne 6 -or $compareTable.Count -ne 6 -or $weighTable.Count -ne 6) { throw 'Outcome row count mismatch' }
if ($refuteLog.Count -ne 11 -or $compareLog.Count -ne 7) { throw 'Change log row count mismatch' }
[decimal]$probSum = 0
[decimal]$totalPrinted = 0
[decimal]$totalFull = 0
[decimal]$totalStarting = 0
[decimal]$totalAfterAsia = 0
$final = foreach ($id in $ids) {
    $ref = ($refuteTable | Where-Object { $_.Columns[0] -eq $id }).Columns
    $comp = ($compareTable | Where-Object { $_.Columns[0] -eq $id }).Columns
    $weigh = ($weighTable | Where-Object { $_.Columns[0] -eq $id }).Columns
    if ($ref.Count -ne 4 -or $comp.Count -ne 4 -or $weigh.Count -lt 4) { throw "$id has a missing or duplicate table row" }
    if ([string]::IsNullOrWhiteSpace($comp[1]) -or $comp[1] -cne $ref[1] -or $comp[1] -cne $weigh[1]) { throw "$id name mismatch" }
    [decimal]$p = $audit[$id].Prob
    [decimal]$step = '.05'
    if ($p -lt [decimal]'.10') { $step = [decimal]'.01' }
    if ($p % $step -ne 0) { throw "Weigh step invalid for $id" }
    foreach ($press in @($ref[2],$comp[2],$weigh[3])) { Assert-Review ([decimal]$press) $p "$id published weight" $tolerance }
    [decimal]$perShare = Round-PerShare $audit[$id].Value
    Assert-Review (Money-Value $ref[3]) $perShare "$id refute published value" 0
    Assert-Review (Money-Value $comp[3]) $perShare "$id compare published value" 0
    $probSum += $p
    $totalPrinted += $p*$perShare
    $totalFull += $p*$audit[$id].Value
    $totalStarting += $p*$audit[$id].Base
    $totalAfterAsia += $p*$audit[$id].Asia
    [pscustomobject]@{ id=$id; name=$comp[1]; probability=$p; fair_value=$perShare }
}
Assert-Review $probSum 1 'Probability total' $tolerance
Assert-Review $totalStarting ([decimal]$refuteConstants.WeightedBefore) 'Pre-fix weighted value'
Assert-Review $totalAfterAsia ([decimal]$refuteConstants.WeightedAsia) 'After R1 weighted value'
Assert-Review $totalFull ([decimal]$refuteConstants.WeightedAfter) 'After R2 weighted value'
Assert-Review (Round-PerShare $totalPrinted) (Round-PerShare $totalFull) 'Weighted value from printed table' 0
foreach ($file in '../04-refute.md','../05-compare.md') {
    $printedTotal = Get-Content -Encoding UTF8 $file | Where-Object { $_ -match '^\| \| \*\*Probability-weighted value\*\* \|' }
    if (@($printedTotal).Count -ne 1) { throw "Printed aggregate missing or duplicated in $file" }
    $totalColumns = $printedTotal.Trim('|').Split('|') | ForEach-Object { $_.Trim().Replace('*','') }
    Assert-Review ([decimal]$totalColumns[2]) $probSum "$file printed total probability" 0
    Assert-Review (Money-Value $totalColumns[3]) (Round-PerShare $totalPrinted) "$file weighted fair value" 0
}

$jsonLines = foreach ($value in $final) {
    $jsonName = ConvertTo-Json -InputObject $value.name -Compress
    '  {"name": ' + $jsonName + ', "probability": ' + $value.probability.ToString('F2',$culture) +
        ', "fair_value": ' + $value.fair_value.ToString('F2',$culture) + '}'
}
$json = '[' + [Environment]::NewLine + ($jsonLines -join (','+[Environment]::NewLine)) + [Environment]::NewLine + ']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $final.Count -or $json -notmatch '^\[') { throw 'JSON must be a bare array' }
[decimal]$jsonWeighted = 0
for ($i=0;$i -lt $final.Count;$i++) {
    $v = $parsed[$i]
    if (($v.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $v.name -cne $final[$i].name -or $v.probability -is [string] -or $v.fair_value -is [string]) { throw 'JSON shape or name mismatch' }
    Assert-Review ([decimal]$v.probability) $final[$i].probability 'JSON probability' 0
    Assert-Review ([decimal]$v.fair_value) $final[$i].fair_value 'JSON per-share value' 0
    $jsonWeighted += [decimal]$v.probability*[decimal]$v.fair_value
}
Assert-Review $jsonWeighted $totalPrinted 'JSON weighted sum' 0

$final | Format-Table -AutoSize
"Weight total $probSum. Weighted from printed rows $totalPrinted. Unrounded weighted $totalFull."
"R1 weighted effect $($totalAfterAsia-$totalStarting). R2 weighted effect $($totalFull-$totalAfterAsia)."
"R3 D sensitivity $($zeroDrawD.Price) -> $($repayD.Price). F unfloored $unflooredF."
foreach ($id in $going) { "Audit $id P1 revenue $($audit[$id].P1). P10 terminal value $($audit[$id].TV)." }
$json


