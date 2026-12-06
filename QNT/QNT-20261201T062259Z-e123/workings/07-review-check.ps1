$ErrorActionPreference = 'Stop'

# The refute file declares the historical and forecast drivers before its
# first function. Load just the declarations. All balances and PVs below
# are calculated independently of the earlier valuation functions.
$driverText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '05-refute-independent.ps1') -Raw
$driverEnd = $driverText.IndexOf('function Sum-Money(')
if ($driverEnd -lt 0) { throw 'Could not locate the end of refute driver declarations.' }
. ([scriptblock]::Create($driverText.Substring(0,$driverEnd)))

$epsilon = [decimal]0.000000001
$valuationDate = [datetime]'2026-12-01'
$publishedRefute = [decimal]1.6520295267082742734330158324
$publishedR1Effect = [decimal]-0.167533
$publishedC13Effect = [decimal]0
$referenceValueBeforeR1 = [decimal]1.4846960302425647012
$referenceValueAfterR1 = [decimal]0.3678103340428783486
$consoleCulture = [System.Globalization.CultureInfo]::InvariantCulture

function Sum-Decimal([decimal[]]$Items) {
    $total = [decimal]0
    foreach ($item in $Items) { $total += $item }
    return $total
}

function Round-Decimal([decimal]$Value,[int]$Places) {
    return [math]::Round($Value,$Places,[MidpointRounding]::AwayFromZero)
}

if ([decimal]100 / ([decimal]1.25 * [decimal]1.25) -ne 64) { throw 'Discount arithmetic failed.' }
$discount = $treasury + $erp
$discountFactor = [decimal[]]::new(211)
$discountFactor[0] = 1
foreach ($year in 1..210) { $discountFactor[$year] = $discountFactor[$year-1] * (1+$discount) }

$ttm = for ($i = 0; $i -lt $labels.Count; $i++) { ($nine26[$i] - $nine25[$i]) + $fy25[$i] }
$ttmWC = (Sum-Decimal $cashWC[1]) - (Sum-Decimal $cashWC[2]) - (Sum-Decimal $cashWC[0])
$ttmBroadWC = $ttmWC + (Sum-Decimal $otherCFO[1]) - (Sum-Decimal $otherCFO[2]) - (Sum-Decimal $otherCFO[0])
$shareCount = Sum-Decimal $shareInputs
$finDebt = Sum-Decimal $financeLiabilities
$balanceCapital = $equitySep + $finDebt - $cashSep + $reserve
$debtShare = $finDebt / $balanceCapital
$fixedAssets = $goodwill + $rou - $leaseObligation + $reserve
$noncashAssetSep = $plant + $intangibles
$workingCapital = $balanceCapital - $fixedAssets - $noncashAssetSep
$directWC = (Sum-Decimal $opCurrentAssets) - ($payables + $accruals + $otherOpLiabilities) + $currentOpLease + $financeLiabilities[0] + $financeLiabilities[2]
if ($workingCapital -ne $directWC) { throw 'Operating and financing September balances differ.' }
$quarterUse = -($nine26[7] + $sixMonthOperatingUse)
$quarterCapex = $nine26[4] - $sixMonthCapex
$quarterDA = $nine26[3] - $sixMonthDA
$surplusCash = $cashSep - $reserve - ($quarterUse + $quarterCapex) * 2 / 3
$noncashOpen = $noncashAssetSep + ($quarterCapex - $quarterDA) * 2 / 3
$commonCore = $fixedAssets + $noncashOpen + $workingCapital - $finDebt

$remainingGuidance = (Sum-Decimal $guidance) / 2 - $nine26[0]
$p1Stream = [decimal[]]@(($remainingGuidance / 3 + $fy27Revenue[0] * 11 / 12),$fy27Revenue[1],($fy27Revenue[2] * 11 / 12))
$p1Budget = for ($i = 0; $i -lt $q4Budgets.Count; $i++) { (4 * $q4Budgets[$i] + 11 * $fy27Budgets[$i]) / 12 }
$jurisdiction = @(
    @{ EBITShare=$usFraction; Rate=$usTaxRate; MaxUse=$usUse; InitialLoss=[decimal]0 }
    @{ EBITShare=1-$usFraction; Rate=$ukTaxRate; MaxUse=$ukUse; InitialLoss=$initialUKNOL }
)

function Get-AnnualTax([decimal]$EBIT,[decimal]$Interest,[decimal[]]$Banks) {
    $tax = [decimal]0
    $statTax = [decimal]0
    $financingCharge = $Interest
    for ($i=0; $i -lt $jurisdiction.Count; $i++) {
        $j = $jurisdiction[$i]
        $taxable = $EBIT * $j.EBITShare - $financingCharge
        $positive = [math]::Max([decimal]0,$taxable)
        $use = [math]::Min($Banks[$i],$positive*$j.MaxUse)
        $tax += ($positive-$use)*$j.Rate
        $statTax += $positive*$j.Rate
        $Banks[$i] += $positive - $taxable - $use
        $financingCharge = [decimal]0
    }
    return @{ Paid=[math]::Max($taxFloor,$tax); BeforeLosses=[math]::Max($taxFloor,$statTax) }
}

function Revalue-Drivers([string]$Id,[decimal]$MarginalReturn) {
    $d = $scenarios[$Id]
    $banks = [decimal[]]@($jurisdiction[0].InitialLoss,$jurisdiction[1].InitialLoss)
    $debt = $finDebt
    $wc = $workingCapital
    $assets = $noncashOpen
    $equity = $commonCore
    $pv = [decimal]0
    foreach ($year in 1..10) {
        if ($year -eq 1) {
            $revenue = Sum-Decimal $p1Stream
            $gross = $p1Stream[0]*$firstMargins[0] + $p1Stream[1]*$firstMargins[1] + $p1Stream[2]*$firstMargins[2]
            $operatingCost = Sum-Decimal @($p1Budget[0],$p1Budget[1],$p1Budget[2])
            $capex,$da,$other = $p1Budget[4..6]
            $nextWC = $revenue*$firstWC + $leaseEndP1
        } else {
            $i = $year-2
            $accessPrice = [decimal]$d.AccessPrice[$i]
            $accessQty = [decimal]$d.AccessUnits[$i]
            $accessCost = $accessPrice * (1-[decimal]$d.AccessMargin[$i]) * $accessQty
            if ($Id -eq 'U') { $accessPrice = (1-$pricePhase[$i])*$accessPrice + $pricePhase[$i]*($accessPrice - [decimal]$d.AccessPrice[8] + $reinforcePrice) }
            $systems = [decimal]$d.Systems[$i]*[decimal]$d.SystemPrice[$i]
            $software = [decimal]$d.SoftwareUnits[$i]*[decimal]$d.SoftwarePrice[$i]
            $revenue = $accessQty*$accessPrice + $systems + $software
            $gross = $accessQty*$accessPrice - $accessCost + $systems*[decimal]$d.SystemMargin[$i] + $software*[decimal]$d.SoftwareMargin[$i]
            $operatingCost = Sum-Decimal @($d.Research[$i],$d.Selling[$i],$d.Admin[$i])
            $capex,$da = [decimal]$d.Capex[$i],[decimal]$d.DA[$i]
            $other = $revenue*$d.OtherRatio
            $nextWC = $revenue*[decimal]$d.WCRatio[$i]
        }
        $ebit = $gross-$operatingCost
        $interest = $debt*$debtRate
        $ni = $ebit-$interest-(Get-AnnualTax $ebit $interest $banks).Paid
        $afterReplacement = $capex + $other - $da
        $investment = $afterReplacement + $nextWC - $wc
        $draw = $investment*$debtShare
        $ownerCash = $ni - $investment + $draw
        $pv += $ownerCash/$discountFactor[$year]

        $debt += $draw
        $equity += $ni - $ownerCash
        $assets += $afterReplacement
        $wc = $nextWC
        if ([math]::Abs($equity+$debt-$assets-$wc-$fixedAssets) -gt $epsilon) {
            throw "Operating balance failed for $Id year $year."
        }
    }

    $growth = $d.Growth
    $ebit11 = $ebit * (1+$growth)
    $interest11 = $debt*$debtRate
    $nopat = $ebit11 * (1 - ($usTaxRate*$usFraction + $ukTaxRate*(1-$usFraction)))
    $investment11 = $growth*$nopat/$MarginalReturn
    $owner11 = $nopat - $interest11*(1-$usTaxRate) - $investment11*(1-$debtShare)
    $tv = $owner11 / ($discount-$growth)

    $taxShield = [decimal]0
    for ($year = 11; $year -le 210; $year++) {
        if (($banks[0] -le 0 -or $ebit11*$usFraction -le $interest11) -and
            ($banks[1] -le 0 -or $ebit11 -le 0)) { break }
        $bill = Get-AnnualTax $ebit11 $interest11 $banks
        $taxShield += ($bill.BeforeLosses-$bill.Paid)/$discountFactor[$year]
        $ebit11 *= 1+$growth
        $interest11 *= 1+$growth
    }
    $raw = ($pv + $tv/$discountFactor[10] + $taxShield + $surplusCash)/$shareCount
    return @{ Raw=$raw; Equity=[math]::Max([decimal]0,$raw); ExplicitPV=$pv; TV=$tv
        TerminalPV=$tv/$discountFactor[10]; P11Investment=$investment11; FiniteTaxPV=$taxShield }
}

$results = [ordered]@{}
foreach ($id in $scenarios.Keys) { $results[$id] = Revalue-Drivers $id $discount }
$failureRaw = ($failure.Cash+$failure.OtherProceeds-$failure.FinancingClaims-$failure.OperatingClaimsAndCosts)/$discountFactor[$failure.Year]/$shareCount
$results.F = @{ Raw=$failureRaw; Equity=[math]::Max([decimal]0,$failureRaw) }

$beforeR1 = Revalue-Drivers 'U' $priorProtectedReturn
$afterR1 = $results.U
$r1Effect = ($afterR1.Equity-$beforeR1.Equity)*$scenarios.U.Probability
if ([math]::Abs($beforeR1.Equity-$referenceValueBeforeR1) -gt $epsilon -or
    [math]::Abs($afterR1.Equity-$referenceValueAfterR1) -gt $epsilon -or
    (Round-Decimal $r1Effect 6) -ne $publishedR1Effect -or
    [math]::Abs($beforeR1.ExplicitPV-$afterR1.ExplicitPV) -gt $epsilon) { throw 'R1 before, after or effect failed.' }
Write-Output ('R1 U value {0:F12} -> {1:F12}; terminal net investment {2:F6} -> {3:F6}; terminal PV {4:F6} -> {5:F6}; weighted effect {6:F12}.' -f $beforeR1.Equity,$afterR1.Equity,$beforeR1.P11Investment,$afterR1.P11Investment,$beforeR1.TerminalPV,$afterR1.TerminalPV,$r1Effect)

function Read-OutcomeTable([string]$Path) {
    $body = (Get-Content -LiteralPath $Path -Raw -Encoding UTF8) -split '(?m)^## Outcome table\s*$',2
    if ($body.Count -ne 2) { throw "Missing outcome table in $Path." }
    $rows = [ordered]@{}
    $pattern = '(?m)^\|\s*([RCUPF])\s*\|\s*([^|]+?)\s*\|\s*(\d+\.\d+)\s*\|\s*\$([0-9.]+)\s*\|'
    foreach ($match in [regex]::Matches($body[1],$pattern)) {
        $id = $match.Groups[1].Value
        if ($rows.Contains($id)) { throw "Duplicate outcome $id in $Path." }
        $rows[$id] = @{ Name=$match.Groups[2].Value; Probability=[decimal]$match.Groups[3].Value; Value=[decimal]$match.Groups[4].Value }
    }
    if ($rows.Count -ne 5) { throw "Expected five outcome rows in $Path." }
    return $rows
}

$root = Split-Path $PSScriptRoot -Parent
$refuteFile = Join-Path $root '05-refute.md'
$compareFile = Join-Path $root '06-compare.md'
$refuteTable = Read-OutcomeTable $refuteFile
$compareTable = Read-OutcomeTable $compareFile
$probTotal = [decimal]0
$weightedRaw = [decimal]0
$weightedPrinted = [decimal]0
$c13Effect = [decimal]0
$jsonLines = [System.Collections.Generic.List[string]]::new()
foreach ($id in $results.Keys) {
    $actual = $scenarios[$id]
    if ($id -eq 'F') { $actual = $failure }
    $p = [decimal]$actual.Probability
    $step = [decimal]0.05
    if ($p -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($p -le 0 -or $p -gt 1 -or $p % $step -ne 0) { throw "Invalid probability for $id." }

    $value = $results[$id].Equity
    foreach ($table in @($refuteTable,$compareTable)) {
        if ($table[$id].Name -cne $actual.Name -or $table[$id].Probability -ne $p -or
            $table[$id].Value -ne (Round-Decimal $value 3)) { throw "Stage table mismatch for $id." }
    }
    $c13Effect += $compareTable[$id].Probability*$compareTable[$id].Value - $refuteTable[$id].Probability*$refuteTable[$id].Value
    $rounded = Round-Decimal $value 2
    $probTotal += $p
    $weightedRaw += $p*$value
    $weightedPrinted += $p*$rounded
    $jsonLines.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json -InputObject $actual.Name -Compress),$p.ToString('0.00',$consoleCulture),$rounded.ToString('0.00',$consoleCulture)))
    Write-Output ('{0} | {1} | {2:F2} | Refute/Compare {3:F3} | Recomputed {4:F12} | Printed {5:F2}' -f $id,$actual.Name,$p,$refuteTable[$id].Value,$value,$rounded)
}

$refuteLog = (Get-Content -LiteralPath $refuteFile -Raw -Encoding UTF8) -split '(?m)^## Change log\s*$',2
$compareLog = (Get-Content -LiteralPath $compareFile -Raw -Encoding UTF8) -split '(?m)^## Change log\s*$',2
if ($refuteLog.Count -ne 2 -or $refuteLog[1] -notmatch '(?m)^\|\s*R1\s*\|\s*U\s*\|\s*0\.15\s*\D+0\.15\s*\|\s*\$1\.48\s*\D+\$0\.37\s*\|') { throw 'R1 change log failed.' }
if ($compareLog.Count -ne 2) { throw 'Missing compare change log.' }
foreach ($id in @('R','C','U')) {
    $p = $compareTable[$id].Probability.ToString('0.00',$consoleCulture)
    $v = (Round-Decimal $compareTable[$id].Value 2).ToString('0.00',$consoleCulture)
    $p = [regex]::Escape($p)
    $v = [regex]::Escape('$'+$v)
    if ($compareLog[1] -notmatch ('(?m)^\|\s*C13\s*\|\s*'+$id+'\s*\|\s*'+$p+'\s*\D+'+$p+'\s*\|\s*'+$v+'\s*\D+'+$v)) { throw "C13 change log failed for $id." }
}
if ($c13Effect -ne $publishedC13Effect -or [math]::Abs($probTotal-1) -gt $epsilon -or
    [math]::Abs($weightedRaw-$publishedRefute) -gt $epsilon -or
    (Round-Decimal $weightedPrinted 2) -ne (Round-Decimal $weightedRaw 2)) { throw 'Final total or C13 validation failed.' }

$json = '[' + [Environment]::NewLine + ($jsonLines -join (','+[Environment]::NewLine)) + [Environment]::NewLine + ']'
$decoded = ConvertFrom-Json -InputObject $json
if ($decoded -isnot [array] -or $decoded.Count -ne $results.Count) { throw 'JSON outcome count failed.' }
$i = 0
foreach ($id in $results.Keys) {
    $entry = $decoded[$i]
    if (($entry.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $entry.name -cne $compareTable[$id].Name -or [decimal]$entry.probability -ne $compareTable[$id].Probability -or
        [decimal]$entry.fair_value -ne (Round-Decimal $results[$id].Equity 2)) { throw "JSON table mapping failed for $id." }
    $i++
}
Write-Output "Baseline TTM sales=$($ttm[0]), EBIT=$($ttm[1]), net income=$($ttm[2]), D&A=$($ttm[3]), capex=$($ttm[4]), core/broad WC use=$ttmWC/$ttmBroadWC."
Write-Output "Opening excess cash=$surplusCash, invested capital=$balanceCapital, debt=$finDebt, shares=$shareCount, r=$discount, P1 revenue=$(Sum-Decimal $p1Stream)."
Write-Output "As of $($valuationDate.ToString('yyyy-MM-dd')), probability=$probTotal, C13 effect=$c13Effect, weighted exact=$weightedRaw, weighted printed=$weightedPrinted, to cents=$(Round-Decimal $weightedPrinted 2)."
Write-Output $json

