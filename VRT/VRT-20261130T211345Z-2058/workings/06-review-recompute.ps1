$ErrorActionPreference = 'Stop'

# Review inputs. USD millions except shares (millions) and value per share.
$maturitySecured = [datetime]::new(2028, 11, 15)
$maturityUnsecured = [datetime]::new(2036, 3, 15)
$eligibilityShare = 0.50d
$maximumTranche = 575d
$comparisonShift = @(100d, 150d)
$comparisonQuarterSales = 4312.8d
$filedYear = @(10229.9d, 1829.7d, 1332.8d, 1839.3d, 1067.5d, 5447.2d)
$filedNinePrior = @(7349.9d, 1249.8d, 887.2d, 1319.8d, 775.3d, 3980.8d)
$filedNineCurrent = @(10236.6d, 2061.8d, 1652.4d, 1817.0d, 1050.9d, 5307.7d)

# Import only the model's declared inputs.
$modelSyntax = [System.Management.Automation.Language.Parser]::ParseFile(
    (Join-Path $PSScriptRoot '03-model-dcf.ps1'), [ref]$null, [ref]$null
)
foreach ($statement in $modelSyntax.EndBlock.Statements) {
    if ($statement -is [System.Management.Automation.Language.FunctionDefinitionAst]) { break }
    if ($statement -isnot [System.Management.Automation.Language.AssignmentStatementAst]) { throw 'Model inputs changed layout.' }
    . ([scriptblock]::Create($statement.Extent.Text))
}

function Sum-Review($Amounts) {
    [decimal]$sum = 0d
    foreach ($amount in $Amounts) { $sum += [decimal]$amount }
    $sum
}

if (121d / (1.1d * 1.1d) -ne 100d) { throw 'Known decimal calculation failed.' }
$rate = $treasury + $erp
$fundedPrincipal = Sum-Review $principal
$openingReserve = $reserveRatio * ((Sum-Review $nineMonthSales) + $q4Sales)
$openingOtherTrade = $septTradeAssets[2] - $restrictedCash
$tradeClaims = (Sum-Review $septTradeLiabilities) - $preExistingEarnout[0] - $septOtherLiabilities[0]
$otherOperatingAssets = (Sum-Review $septOtherAssets) - $privateInvestments
$otherOperatingClaims = (Sum-Review $septOtherLiabilities) - $preExistingEarnout[1]
$otherOperatingNet = $otherOperatingAssets - $otherOperatingClaims
$septemberWorkingCapital = (Sum-Review $septTradeAssets) - $restrictedCash + $openingReserve - $tradeClaims - $septDeposits
$capital = $septemberWorkingCapital + $septPpe + $septGoodwill + $septIntangibles + $otherOperatingNet
$oldEarnouts = Sum-Review $preExistingEarnout
$fundingCapital = $bookEquity + $bookDebt + $oldEarnouts - $septemberCash - $shortInvestments - $restrictedCash - $privateInvestments + $openingReserve
if ($capital -ne $fundingCapital) { throw 'Opening balance sheet failed.' }
$fundingShare = $bookDebt / $capital
$quarterFreeCash = $fyAdjustedFcf - $nineMonthCfo + $nineMonthCapexWithSoftware
$quarterCapex = $fyCapexWithSoftware - $nineMonthCapexWithSoftware - $q4Software
$cashAboveReserve = $septemberCash + $shortInvestments + $stubActualFraction * $quarterFreeCash - $uigCash - $openingReserve - $trappedCash - $dividendPayable + $privateInvestments

function Interest-OnDebt([decimal]$Debt, [decimal]$NewRate, [int]$Period, [bool]$UseReviewedDays) {
    $end = [datetime]::new($valuationYear + $Period, 11, 30)
    $start = $end.AddYears(-1)
    # Original P10 denominator is retained only for reproducing the published stages.
    $periodDays = [decimal]($end - $start).Days
    if ($Period -eq 10 -and -not $UseReviewedDays) { $periodDays = 365d }
    $oldDebt = [Math]::Min($Debt, $fundedPrincipal)
    $total = ($Debt - $oldDebt) * $NewRate
    for ($i = 0; $i -lt $principal.Count; $i++) {
        $refinanced = 0d
        if ($i -eq 0 -or $i -eq 1) {
            $maturity = @($maturitySecured, $maturityUnsecured)[$i]
            $daysAfter = [decimal]($end - $maturity).Days
            if ($maturity -le $start) { $refinanced = 1d }
            elseif ($daysAfter -gt 0d) { $refinanced = $daysAfter / $periodDays }
        }
        if ($i -eq 5 -and $Period -ge 5) { $refinanced = 1d }
        $couponRate = $coupon[$i] + $refinanced * ($NewRate - $coupon[$i])
        $total += $oldDebt * ($principal[$i] / $fundedPrincipal) * $couponRate
    }
    $total
}

$quarterInterest = (Interest-OnDebt $fundedPrincipal 0d 1 $true) / 4d
$quarterEbit = $q4AdjustedEbit - $q4IntangibleAmort
$quarterIncome = ($quarterEbit - $quarterInterest + 15d) * (1d - $taxRate)
$quarterWcUse = $quarterIncome + $q4Depreciation + $q4IntangibleAmort - $quarterCapex - $q4Software - $quarterFreeCash
$initialWc = $septemberWorkingCapital + $stubActualFraction * $quarterWcUse
$initialPpe = $septPpe + $stubActualFraction * ($quarterCapex - $q4Depreciation)
$initialIntangibles = $septIntangibles + $uigIntangibles + $stubActualFraction * ($q4Software - $q4IntangibleAmort)

function Value-Review($Case, [int]$Correction, [decimal]$Discount, [decimal]$LoanShare, [bool]$Hold, [bool]$UseReviewedDays) {
    $uigPayments = @($Case.UigEarn1, $Case.UigEarn2)
    if ($Correction -ge 1) {
        $minimumEarned = $eligibilityShare * $maximumTranche
        for ($i = 0; $i -lt $uigPayments.Count; $i++) {
            $payment = $uigPayments[$i]
            if ($payment -lt $minimumEarned / 2d) { $uigPayments[$i] = 0d }
            elseif ($payment -lt $minimumEarned) { $uigPayments[$i] = $minimumEarned }
        }
    }
    $firstUigPeriod = 1
    if ($Correction -ge 2) { $firstUigPeriod = 2 }
    $terminalReturn = $Discount
    if ($Correction -lt 3 -and $null -ne $Case.R) { $terminalReturn = $Case.R }
    $salesByRegion = @(0d, 0d, 0d)
    $growthByRegion = @($Case.Americas, $Case.Asia, $Case.Emea)
    $uigMix = @((1d-$euUigMix), 0d, $euUigMix)
    $uigEarnouts = Sum-Review $uigPayments
    $goodwill = $septGoodwill + $uigCash - $uigIntangibles + $uigEarnouts
    $ppe = $initialPpe
    $intangibles = $initialIntangibles
    $lastWc = $initialWc
    $debt = $fundedPrincipal
    $earnout = $oldEarnouts + $uigEarnouts
    $equity = $lastWc + $ppe + $intangibles + $goodwill + $otherOperatingNet - $debt - $earnout
    $divisor = 1d
    $explicitPv = 0d
    $records = @()
    for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        for ($region = 0; $region -lt 3; $region++) {
            $factor = 1d + $growthByRegion[$region][$i] / 100d
            if ($period -eq 1) {
                $legacySales = $nineMonthSales[$region] + $q4Sales * $q4Mix[$region] - $uigQ4Sales * $uigMix[$region]
                $nextCalendarSales = $legacySales * $factor + $Case.Uig27 * $uigMix[$region]
                $salesByRegion[$region] = $nextJanNovFraction * $nextCalendarSales + $decemberFraction * $q4Sales * $q4Mix[$region]
            } else {
                $salesByRegion[$region] *= $factor
            }
        }
        $sales = Sum-Review $salesByRegion
        $driverSales = $sales
        if ($period -eq 1) { $driverSales -= $decemberFraction * $q4Sales }
        $opBeforeAmort = $driverSales * ($Case.Gross[$i] - $Case.Sga[$i] - $Case.Engineering[$i] - $Case.Other[$i]) / 100d
        $amort = [Math]::Min($amortSchedule[$i], $intangibles + $sales * $laterSoftwareRate)
        $dep = $driverSales * $Case.Dep[$i] / 100d
        $capex = $driverSales * $Case.Capex[$i] / 100d
        $software = $driverSales * $laterSoftwareRate
        if ($period -eq 1) {
            $opBeforeAmort += $decemberFraction * $q4AdjustedEbit
            $amort = $amort * $nextJanNovFraction + $decemberFraction * $q4IntangibleAmort
            $dep += $decemberFraction * $q4Depreciation
            $capex += $decemberFraction * $quarterCapex
            $software += $decemberFraction * $q4Software
        }
        $ebit = $opBeforeAmort - $amort
        $wc = $sales * ($Case.Trade[$i] - $Case.Deposits[$i]) / 100d
        if ($Hold -and $period -gt $Case.PreFade) {
            $reference = $records[$Case.PreFade - 1]
            $changeInSales = $sales / $reference.Sales
            $ebit = $changeInSales * $reference.Ebit
            $capex = $changeInSales * $reference.Capex
            $dep = $changeInSales * $reference.Da - $amort
            $wc = $changeInSales * $reference.Wc
        }
        $payment = 0d
        if ($period -le $preExistingEarnout.Count) { $payment += $preExistingEarnout[$i] }
        $tranche = $period - $firstUigPeriod
        if ($tranche -ge 0 -and $tranche -lt $uigPayments.Count) { $payment += $uigPayments[$tranche] }
        $da = $dep + $amort
        $investment = $capex + $software + ($wc - $lastWc) + $payment - $da
        $interest = Interest-OnDebt $debt $Case.FundingRate $period $UseReviewedDays
        $income = ($ebit - $interest) * (1d - $taxRate) + $taxCredits[$i]
        $borrow = [Math]::Max(-$debt, $LoanShare * $investment)
        $ownerCash = $income - $investment + $borrow
        $divisor *= 1d + $Discount
        $flowPv = $ownerCash / $divisor
        $explicitPv += $flowPv
        $lastWc = $wc
        $ppe += $capex - $dep
        $intangibles += $software - $amort
        $earnout -= $payment
        $debt += $borrow
        $equity += $income - $ownerCash
        $balanceGap = $wc + $ppe + $intangibles + $goodwill + $otherOperatingNet - $debt - $earnout - $equity
        if ([Math]::Abs($balanceGap) -gt 0.000000001d) { throw "Balance failed in period $period for $($Case.ID)." }
        $records += [pscustomobject]@{ Sales=$sales; Ebit=$ebit; Capex=$capex; Da=$da; Wc=$wc; Interest=$interest; Income=$income; Cash=$ownerCash; Pv=$flowPv; Payment=$payment }
    }
    $terminalNopat = $records[-1].Ebit * (1d + $Case.G) * (1d - $taxRate)
    $terminalIncome = $terminalNopat - (Interest-OnDebt $debt $Case.FundingRate 11 $UseReviewedDays) * (1d - $taxRate)
    $terminalInvestment = $terminalNopat * $Case.G / $terminalReturn
    $terminalBorrow = $terminalInvestment * $LoanShare
    $terminalCash = $terminalIncome - $terminalInvestment + $terminalBorrow
    $terminalPv = $terminalCash / ($Discount - $Case.G) / $divisor
    $value = [Math]::Max(0d, ($explicitPv + $terminalPv + $cashAboveReserve)/$shares)
    [pscustomobject]@{ Value=$value; Rows=$records; ExplicitPv=$explicitPv; TerminalPv=$terminalPv; Nopat=$terminalNopat; TerminalInvestment=$terminalInvestment; TerminalCash=$terminalCash }
}

$ttm = for ($i=0; $i -lt $filedYear.Count; $i++) { $filedYear[$i] + $filedNineCurrent[$i] - $filedNinePrior[$i] }
$servicesGrossProfit = $ttm[3] - $ttm[4]
$groupGrossProfit = $ttm[0] - $ttm[4] - $ttm[5]
$averageTraneCapital = ($traneCapital.Debt+$traneCapital.Equity-$traneCapital.Cash+$tranePriorCapital.Debt+$tranePriorCapital.Equity-$tranePriorCapital.Cash)/2d
$traneReturn = $traneCapital.EBIT * (1d-$taxRate) / $averageTraneCapital
'OPEN | r {0:P2} | invested capital {1:F3} | L {2:F9} | excess {3:F6}' -f $rate,$capital,$fundingShare,$cashAboveReserve
'BASELINE | trailing sales {0:F1} EBIT {1:F1} NI {2:F1} | December EBIT from {3:F1} Q4 EBIT | Q4 free cash {4:F1}' -f $ttm[0],$ttm[1],$ttm[2],$quarterEbit,$quarterFreeCash
'R3 | TTM service share sales {0:P4} and gross profit {1:P4} | Trane average IC {2:F3} ROIC {3:P4} | hurdle share {4:P4}' -f ($ttm[3]/$ttm[0]),($servicesGrossProfit/$groupGrossProfit),$averageTraneCapital,$traneReturn,(($scenarios[0].R-$rate)/($traneReturn-$rate))

$recoveryAssets = $distress.Cash + $distress.AR*$septTradeAssets[0] + $distress.Inventory*$septTradeAssets[1] + $distress.Ppe*$initialPpe
$recoveryAssets += $distress.IpAndGoodwill * ($initialIntangibles + $septGoodwill + $uigCash - $uigIntangibles)
$recoveryAssets += $distress.OtherOpAssets * ($openingOtherTrade + $otherOperatingAssets)
$leaseClaims = $septOtherLiabilities[0] + $septOtherLiabilities[1]
$seniorClaims = $fundedPrincipal + $tradeClaims + $distress.Deposits*$septDeposits + $leaseClaims
$seniorClaims += $distress.LongOpClaims*($otherOperatingClaims - $leaseClaims) + $distress.PriorAndUigClaim + $distress.Admin
$recoveryDiscount = 1d
for ($i=0; $i -lt $distress.Years; $i++) { $recoveryDiscount *= 1d + $rate }
$rawRecovery = ($recoveryAssets - $seniorClaims) / $recoveryDiscount / $shares
$recovery = [Math]::Max(0d, $rawRecovery)
'D | assets {0:F3} | claims {1:F3} | raw {2:F6} | final {3:F2}' -f $recoveryAssets,$seniorClaims,$rawRecovery,$recovery

$weightedBook = @(0d,0d,0d,0d,0d)
$comparisons = @{}
$outcomes = foreach ($case in $scenarios) {
    $paths = for ($stage = 0; $stage -le 3; $stage++) {
        Value-Review $case $stage $rate $fundingShare $false $false
    }
    $final = Value-Review $case 3 $rate $fundingShare $false $true
    $comparisons[$case.ID] = $paths
    for ($i=0; $i -lt $paths.Count; $i++) { $weightedBook[$i] += $case.Probability * $paths[$i].Value }
    $weightedBook[4] += $case.Probability * $final.Value
    '{0} | model {1:F9} | R1 {2:F9} | R2 {3:F9} | R3 {4:F9} | reviewed {5:F9}' -f $case.ID,$paths[0].Value,$paths[1].Value,$paths[2].Value,$paths[3].Value,$final.Value | Write-Host
    '{0} | P1 sales {1:F3}, FCFE {2:F3} | terminal NOPAT {3:F3}, investment {4:F3}, FCFE {5:F3} | corrected PV explicit {6:F6}, terminal {7:F6}' -f $case.ID,$final.Rows[0].Sales,$final.Rows[0].Cash,$final.Nopat,$final.TerminalInvestment,$final.TerminalCash,$final.ExplicitPv,$final.TerminalPv | Write-Host
    $before = $paths[3].Rows[-1]
    $after = $final.Rows[-1]
    '{0} | P10 interest {1:F6} -> {2:F6} | NI {3:F6} -> {4:F6} | FCFE {5:F6} -> {6:F6} | PV {7:F6} -> {8:F6}' -f $case.ID,$before.Interest,$after.Interest,$before.Income,$after.Income,$before.Cash,$after.Cash,$before.Pv,$after.Pv | Write-Host
    $runs = @(
        (Value-Review $case 3 ($rate-0.01d) $fundingShare $false $true),
        (Value-Review $case 3 ($rate+0.01d) $fundingShare $false $true),
        (Value-Review $case 3 $rate 0d $false $true),
        (Value-Review $case 3 $rate $fundingShare $true $true)
    )
    '{0} | REVIEWED SENSITIVITIES {1:F9} | {2:F9} | {3:F9} | {4:F9}' -f $case.ID,$runs[0].Value,$runs[1].Value,$runs[2].Value,$runs[3].Value | Write-Host
    [pscustomobject]@{ ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Value=[Math]::Round($final.Value,2) }
}
$outcomes += [pscustomobject]@{ ID='D'; Name='Financial Restructuring'; Probability=$probabilityD; Value=[Math]::Round($recovery,2) }
for ($i=0; $i -lt $weightedBook.Count; $i++) { $weightedBook[$i] += $probabilityD * $recovery }
'WEIGHTED | model {0:F9} | R1 {1:F9} | R2 {2:F9} | R3 {3:F9} | final {4:F9}' -f $weightedBook
'EFFECT | R1 {0:F9} | R2 {1:F9} | R3 {2:F9} | review {3:F9}' -f ($weightedBook[1]-$weightedBook[0]),($weightedBook[2]-$weightedBook[1]),($weightedBook[3]-$weightedBook[2]),($weightedBook[4]-$weightedBook[3])
'R4 | timing-adjusted range {0:F1} to {1:F1} | C first-period sales {2:F3}' -f (($comparisonQuarterSales-$comparisonShift[1])*4d),(($comparisonQuarterSales-$comparisonShift[0])*4d),$comparisons['C'][3].Rows[0].Sales

$compareReport = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\05-compare.md') -Raw -Encoding UTF8
$outcomePattern = '(?m)^\| ([A-D]) \| ([^|]+?) \| ([0-9.]+) \| \$([0-9.]+) \|\s*$'
$published = [regex]::Matches($compareReport,$outcomePattern)
if ($published.Count -ne $outcomes.Count) { throw 'Missing or extra Compare outcome.' }
foreach ($row in $published) {
    $reported = $outcomes | Where-Object ID -eq $row.Groups[1].Value
    $reportedValue = $recovery
    if ($reported.ID -ne 'D') { $reportedValue = $comparisons[$reported.ID][3].Value }
    if ($reported.Name -cne $row.Groups[2].Value -or $reported.Probability -ne [decimal]$row.Groups[3].Value -or [Math]::Round($reportedValue,2) -ne [decimal]$row.Groups[4].Value) {
        throw 'Compare table does not match the independent reproduction.'
    }
}

$refuteReport = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Raw -Encoding UTF8
$changePattern = '(?m)^\| R([123]) \| ([A-C]) \| ([0-9.]+) \u2192 ([0-9.]+) \| \$([0-9.]+) \u2192 \$([0-9.]+) \|\s*$'
$changeRows = [regex]::Matches($refuteReport,$changePattern)
$weightedEffectPattern = '(?m)^\| R([1-3]) \| [^\r\n]+ \| [^|]+ \| ([+\u2212])\$([0-9.]+) \|\s*$'
$publishedEffects = [regex]::Matches($refuteReport, $weightedEffectPattern)
if ($publishedEffects.Count -ne 3) { throw 'Refute weighted effects are missing.' }
foreach ($finding in $publishedEffects) {
    $step = [int]$finding.Groups[1].Value
    $reportedEffect = [decimal]$finding.Groups[3].Value
    if ($finding.Groups[2].Value -eq [string][char]0x2212) { $reportedEffect = -$reportedEffect }
    if ([Math]::Round($weightedBook[$step] - $weightedBook[$step-1], 2) -ne $reportedEffect) {
        throw 'Refute signed weighted effect does not reconcile.'
    }
}
$expectedChanges = 0
foreach ($case in $scenarios) {
    for ($step=1; $step -le 3; $step++) {
        if ([Math]::Abs($comparisons[$case.ID][$step].Value - $comparisons[$case.ID][$step-1].Value) -gt 0.000000001d) {
            $expectedChanges++
        }
    }
}
if ($changeRows.Count -ne $expectedChanges) { throw 'Refute change log is incomplete.' }
foreach ($row in $changeRows) {
    $step = [int]$row.Groups[1].Value
    $caseId = $row.Groups[2].Value
    $probability = ($scenarios | Where-Object ID -eq $caseId).Probability
    if ($probability -ne [decimal]$row.Groups[3].Value -or $probability -ne [decimal]$row.Groups[4].Value -or
        [Math]::Round($comparisons[$caseId][$step-1].Value,2) -ne [decimal]$row.Groups[5].Value -or
        [Math]::Round($comparisons[$caseId][$step].Value,2) -ne [decimal]$row.Groups[6].Value) {
        throw 'Refute change log does not reconcile.'
    }
}

$weightedPrinted = 0d
if ([Math]::Abs((Sum-Review $outcomes.Probability) - 1d) -gt 0.000000001d) { throw 'Probabilities do not sum to one.' }
foreach ($item in $outcomes) {
    if (-not $item.ID -or -not $item.Name -or $item.Probability -lt 0d -or $item.Value -lt 0d -or $item.Probability % 0.05d -ne 0d) {
        throw 'Outcome field or probability grid error.'
    }
    $weightedPrinted += $item.Value * $item.Probability
}
if ([Math]::Round($weightedPrinted,2) -ne [Math]::Round($weightedBook[4],2)) { throw 'Table rounds to a different weighted fair value.' }
'PRINTED WEIGHTED | raw {0:F6} | rounded {1:F2}' -f $weightedPrinted,[Math]::Round($weightedPrinted,2)

$jsonRows = foreach ($item in $outcomes) {
    $jsonName = ConvertTo-Json -InputObject $item.Name -Compress
    $jsonWeight = $item.Probability.ToString('F2', [cultureinfo]::InvariantCulture)
    $jsonValue = $item.Value.ToString('F2', [cultureinfo]::InvariantCulture)
    '  {"name": ' + $jsonName + ', "probability": ' + $jsonWeight + ', "fair_value": ' + $jsonValue + '}'
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $outcomes.Count -or -not $json.StartsWith('[')) { throw 'JSON shape error.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $fields = $parsed[$i].PSObject.Properties.Name -join ','
    if ($fields -cne 'name,probability,fair_value' -or $parsed[$i].name -cne $outcomes[$i].Name -or
        [decimal]$parsed[$i].probability -ne $outcomes[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $outcomes[$i].Value) {
        throw 'JSON does not match the outcome table.'
    }
}
$json
