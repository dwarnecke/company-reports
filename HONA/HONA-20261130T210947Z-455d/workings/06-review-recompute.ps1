$ErrorActionPreference = 'Stop'
$culture = [System.Globalization.CultureInfo]::InvariantCulture

# Reuse the original Model stage's segment, cost, debt and distress input definitions.
# The review calculation below does not call the Model or Refute valuation functions.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')

# Primary inputs for checking applied findings. Dollar amounts are USD millions.
# Form S-4, Description of Notes. Fixed coupons use 30/360.
$valuationDay = [datetime]::new(2026, 11, 30)
$maturityMonth = 3
$maturityDay = 16
# Q3 Form 10-Q Note 15.
[decimal]$unfundedCurrent = 18
[decimal]$unfundedNoncurrent = 121
[decimal]$unfundedPlanAssets = 0
# Information Statement F-5/F-7 and Notes 3 and 6.
[decimal[]]$annualAssets = 16845d, 17685d
[decimal[]]$annualCash = 244d, 213d
[decimal[]]$annualLiabilities = 8017d, 9189d
[decimal[]]$annualThirdPartyDebt = 0d, 9d
[decimal[]]$parentLoansReceivable = 24d, 44d
[decimal[]]$parentLoansPayable = 34d, 16d
[decimal[]]$annualIdentifiedPensionAsset = 0d, 13d
[decimal[]]$reportedSales = 17404d, 13518d, 12896d
[decimal[]]$reportedEbit = 3716d, (13518d - 8592d - 586d - 1757d), (12896d - 8152d - 520d - 1189d)
[decimal[]]$reportedCommonNI = 2687d, 1606d, 2265d
$distressName = 'Forced Recapitalization'

function Get-ReviewDiscount([decimal]$rate, [int]$years) {
    [decimal]$result = 1d
    for ($year = 1; $year -le $years; $year++) { $result *= 1d + $rate }
    return $result
}

if (121d / (Get-ReviewDiscount .10d 2) -ne 100d) { throw 'Known calculation failed.' }
'Decimal check: 121 discounted two years at 10% = 100.'

[decimal]$claim = $unfundedCurrent + $unfundedNoncurrent - $unfundedPlanAssets
if ($claim -ne $unfundedPension) { throw 'Pension input disagrees with the filing.' }
[decimal]$septemberOperatingAssets = $balance.Assets - $quarterCash - $balance.PensionAsset
[decimal]$septemberOperatingLiabilities = $balance.Liabilities - $bookDebt - $claim - $balance.AccruedInterest
[decimal]$septemberNetOperating = $septemberOperatingAssets - $septemberOperatingLiabilities
[decimal]$fundingRatio = $openingDebt / ($operatingCash + $septemberNetOperating)
[decimal]$septemberWC = $balance.AR + $balance.Inv + $balance.ContractAsset - $balance.AP - $balance.ContractLiab
[decimal]$decemberCash = $quarterCash + $preDateCashFlow - $declaredDividend * $commonBasic
[decimal]$cashAvailable = $decemberCash - $operatingCash - $foreignReserve
[decimal]$trailingSales = $reportedSales[0] + $reportedSales[1] - $reportedSales[2]
[decimal]$trailingEbit = $reportedEbit[0] + $reportedEbit[1] - $reportedEbit[2]
[decimal]$trailingNI = $reportedCommonNI[0] + $reportedCommonNI[1] - $reportedCommonNI[2]
[decimal[]]$historicalIC = @(0d, 0d)
[decimal[]]$restatedIC = @(0d, 0d)
for ($year = 0; $year -lt 2; $year++) {
    $historicalIC[$year] = $annualAssets[$year] - $annualCash[$year] - $annualLiabilities[$year] + $annualThirdPartyDebt[$year]
    $restatedIC[$year] = $historicalIC[$year] - $parentLoansReceivable[$year] + $parentLoansPayable[$year] - $annualIdentifiedPensionAsset[$year]
}
[decimal]$fyNopat = $reportedEbit[0] * (1d - $historicalTax)
[decimal]$tailNopat = $trailingEbit * (1d - $historicalTax)
[decimal]$oldFyRoic = 2d * $fyNopat / ($historicalIC[0] + $historicalIC[1])
[decimal]$newFyRoic = 2d * $fyNopat / ($restatedIC[0] + $restatedIC[1])
[decimal]$oldTailRoic = 2d * $tailNopat / ($historicalIC[1] + $septemberNetOperating)
[decimal]$newTailRoic = 2d * $tailNopat / ($restatedIC[1] + $septemberNetOperating)
'Trailing sales={0:N0}; EBIT={1:N0}; attributable earnings={2:N0}; September operating capital including buffer={3:N0}' -f $trailingSales,$trailingEbit,$trailingNI,($septemberNetOperating + $operatingCash)
'R2 gross excess cash={0:F6}; pension={1:F2}; net nonoperating claim bridge={2:F6}; L={3:F12}' -f $cashAvailable,$claim,($cashAvailable - $claim),$fundingRatio
'R3 capital FY24/FY25 {0:N0}/{1:N0} -> {2:N0}/{3:N0}; FY25 ROIC {4:P4} -> {5:P4}; TTM ROIC {6:P4} -> {7:P4}' -f $historicalIC[0],$historicalIC[1],$restatedIC[0],$restatedIC[1],$oldFyRoic,$newFyRoic,$oldTailRoic,$newTailRoic

function Get-CouponInterest([decimal]$debt, [decimal]$replacement, [int]$endYear, [bool]$sameYearRefinance) {
    [decimal]$interest = $debt * $replacement
    foreach ($item in $fixedNotes.GetEnumerator()) {
        [int]$maturityYear = $item.Key
        [decimal]$par = $item.Value[0]
        [decimal]$originalRate = $item.Value[1]
        [decimal]$fractionAtOldCoupon = 0d
        if ($endYear -lt $maturityYear -or ($endYear -eq $maturityYear -and -not $sameYearRefinance)) {
            $fractionAtOldCoupon = 1d
        } elseif ($endYear -eq $maturityYear) {
            $start = [datetime]::new($endYear - 1, $valuationDay.Month, $valuationDay.Day)
            $matures = [datetime]::new($maturityYear, $maturityMonth, $maturityDay)
            $fractionAtOldCoupon = (360d * ($matures.Year - $start.Year) +
                30d * ($matures.Month - $start.Month) + $matures.Day - $start.Day) / 360d
        }
        $interest += $par * ($originalRate - $replacement) * $fractionAtOldCoupon
    }
    return $interest
}

function Get-ReviewCase([string]$key, [decimal]$discount, [bool]$sameYearRefinance, [bool]$withClaim,
    [bool]$noDraw = $false, $frozenBase = $null) {
    [decimal]$charge = 0d
    if ($withClaim) { $charge = $claim }
    if ($key -eq 'D') {
        [decimal]$sustainable = $distressedEbitda - $distressedCapex - $distressedCashTax - $distressedWorkingAndOther
        [decimal]$recoverable = $sustainable / $discount + $distressedReserve
        [decimal]$residual = $recoverable - ($openingDebt + $distressedSeniorAdditional + $minorityBook + $charge)
        [decimal]$raw = $residual / (Get-ReviewDiscount $discount $recoveryYear) / $shares
        return [pscustomobject]@{ Raw = $raw; Fair = [Math]::Max(0d, $raw); Residual = $residual }
    }

    $case = $cases[$key]
    [decimal]$growth = $case.g
    [decimal]$explicitReturn = $case.R
    [decimal]$terminalReturn = $case.R
    if ($case.R -eq 0d) {
        $explicitReturn = $r
        $terminalReturn = $discount
    }
    [decimal]$replacement = $refi + $case.Spread
    [decimal]$wc = $septemberWC + $preDateWC
    [decimal]$longLivedAssets = $balance.CapitalAssets + ($q4Capex - $q4DA) * 2d / 3d
    [decimal]$netOtherAssets = $septemberNetOperating - $septemberWC - $balance.CapitalAssets + $q4Other * 2d / 3d - $transitionReserve
    [decimal]$debt = $openingDebt
    [decimal]$bookCommon = $operatingCash + $wc + $longLivedAssets + $netOtherAssets - $debt - $minorityBook
    [decimal]$explicitPv = 0d
    [decimal[]]$segmentSales = @(0d, 0d, 0d)
    $volumeInputs = @('ESv', 'EPv', 'CSv')
    $marginInputs = @('ESg', 'EPg', 'CSg')

    $reviewRows = for ($index = 0; $index -lt 10; $index++) {
        [int]$period = $index + 1
        [int]$costIndex = $index
        if ($null -ne $frozenBase -and $period -gt 4) { $costIndex = 3 }
        [decimal]$revenue = 0d
        [decimal]$grossProfit = 0d
        [decimal]$decemberSales = 0d
        [decimal]$novemberStub = 0d
        [decimal]$wholeFY27 = 0d
        for ($segment = 0; $segment -lt 3; $segment++) {
            [decimal]$rateOfChange = $case.Price[$index] + $case[$volumeInputs[$segment]][$index]
            [decimal]$grossRatio = $case[$marginInputs[$segment]][$costIndex]
            if ($period -eq 1) {
                [decimal]$december = $q4Sales[$segment] / 3d
                [decimal]$full2027 = ($nineMonth[$segment] + $q4Sales[$segment]) * (1d + $rateOfChange)
                [decimal]$stub = $full2027 - $december * (1d + $rateOfChange)
                $segmentSales[$segment] = $stub + $december
                $wholeFY27 += $full2027
                $decemberSales += $december
                $novemberStub += $stub
                $grossProfit += $stub * $grossRatio + $december * $q4Gross[$segment]
            } else {
                $segmentSales[$segment] *= 1d + $rateOfChange
                $grossProfit += $segmentSales[$segment] * $grossRatio
            }
            $revenue += $segmentSales[$segment]
        }
        [decimal]$expenseSales = $revenue
        if ($period -eq 1) { $expenseSales = $novemberStub }
        [decimal]$researchCost = $expenseSales * $case.RD[$costIndex]
        [decimal]$overhead = $expenseSales * $case.SGA[$costIndex]
        [decimal]$stockCost = $expenseSales * $sbc[$index]
        [decimal]$environment = $expenseSales * $ongoingEnvPct
        [decimal]$nci = $expenseSales * $minorityPct
        [decimal]$amortization = $acqAm[$index]
        [decimal]$capex = $expenseSales * $case.Cap[$costIndex]
        [decimal]$da = $expenseSales * $case.DA[$costIndex]
        [decimal]$other = $expenseSales * $case.Other[$index]
        if ($period -eq 1) {
            $researchCost += $q4RD / 3d
            $overhead += $q4SGA / 3d
            $stockCost += $q4SBC / 3d
            $environment += $q4Env / 3d
            $nci += $q4Minority / 3d
            $capex += $q4Capex / 3d
            $da += $q4DA / 3d
            $other += $q4Other / 3d
            $amortization = $amortization * 11d / 12d + $q4AcqAm / 3d
        }
        [decimal]$operatingIncome = $grossProfit - $researchCost - $overhead - $stockCost - $environment - $amortization - $brand[$index]
        if ($null -ne $frozenBase -and $period -gt 4) {
            $operatingIncome = $revenue * ($frozenBase[3].EBIT / $frozenBase[3].Sales)
        }
        [decimal]$taxRate = $taxMature
        [decimal]$credit = 0d
        if ($period -le 2) { $taxRate = $taxNear; $credit = 5d }
        [decimal]$nopat = $operatingIncome * (1d - $taxRate)
        [decimal]$closingWC = $revenue * $case.WC[$costIndex]
        [decimal]$need = $closingWC - $wc
        [decimal]$coreInvestment = $capex - $da + $need
        if ($period -ge 9) {
            if ($null -ne $frozenBase) {
                $other = $frozenBase[$index].Other
            } else {
                [decimal]$normalizedOther = $growth / $explicitReturn * $nopat - $coreInvestment
                if ($period -eq 9) { $other = ($other + $normalizedOther) / 2d }
                else { $other = $normalizedOther }
            }
        }
        [decimal]$investment = $coreInvestment + $other
        [decimal]$interest = Get-CouponInterest $debt $replacement ($valuationDay.Year + $period) $sameYearRefinance
        [decimal]$income = ($operatingIncome - $interest) * (1d - $taxRate) + $credit - $nci
        [decimal]$draw = 0d
        if ($case.Credit -and -not $noDraw -and $investment -gt 0d) {
            [decimal]$economicEbitda = $operatingIncome + $da
            [decimal]$adjustedEbitda = $economicEbitda + $stockCost + $environment + $brand[$index]
            [decimal]$maximumPrincipal = [Math]::Min($grossLeverageCap * $economicEbitda, $netLeveragePolicy * $adjustedEbitda + $operatingCash)
            [decimal]$remainingCredit = [Math]::Max(0d, $maximumPrincipal - $debt)
            [decimal]$remainingCommitment = $openingDebt + $revolver - $debt
            $draw = [Math]::Min([Math]::Min($fundingRatio * $investment, $investment), [Math]::Min($remainingCredit, $remainingCommitment))
        }
        [decimal]$transition = $transitionPayments[$index]
        [decimal]$cash = $income + $da - $capex - $need - $other - $transition + $draw
        [decimal]$pv = $cash / (Get-ReviewDiscount $discount $period)
        $explicitPv += $pv
        $wc = $closingWC
        $longLivedAssets += $capex - $da
        $netOtherAssets += $other + $transition
        $debt += $draw
        $bookCommon += $income - $cash
        [decimal]$balanceError = $operatingCash + $wc + $longLivedAssets + $netOtherAssets - ($debt + $minorityBook + $bookCommon)
        if ([Math]::Abs($balanceError) -gt .000001d) { throw "Operating balance sheet is out of balance for $key period $period." }
        [pscustomobject]@{ P = $period; Sales = $revenue; FullFY27 = $wholeFY27; December = $decemberSales; Stub = $novemberStub
            EBIT = $operatingIncome; NOPAT = $nopat; NI = $income; Interest = $interest; Cash = $cash; PV = $pv; Capex = $capex
            DA = $da; WC = $wc; Other = $other; Debt = $debt; Stock = $stockCost; Environmental = $environment; BalanceError = $balanceError }
    }

    $last = $reviewRows[-1]
    [decimal]$p11Sales = $last.Sales * (1d + $growth)
    [decimal]$p11Ebit = $last.EBIT * (1d + $growth)
    [decimal]$p11Nopat = $p11Ebit * (1d - $taxMature)
    [decimal]$p11NI = $p11Nopat - $debt * $replacement * (1d - $taxMature) - $p11Sales * $minorityPct
    [decimal]$p11Investment = $p11Nopat * ($growth / $terminalReturn)
    [decimal]$p11Draw = 0d
    if ($case.Credit -and -not $noDraw) {
        [decimal]$eEbitda = ($last.EBIT + $last.DA) * (1d + $growth)
        [decimal]$aEbitda = $eEbitda + ($last.Stock + $last.Environmental) * (1d + $growth)
        [decimal]$capacity = [Math]::Max(0d, [Math]::Min($eEbitda * $grossLeverageCap, $aEbitda * $netLeveragePolicy + $operatingCash) - $debt)
        $p11Draw = [Math]::Min([Math]::Min($p11Investment * $fundingRatio, $p11Investment), [Math]::Min($capacity, $debt * $growth))
    }
    [decimal]$p11Cash = $p11NI - $p11Investment + $p11Draw
    [decimal]$terminalValue = $p11Cash / ($discount - $growth)
    [decimal]$terminalPv = $terminalValue / (Get-ReviewDiscount $discount 10)
    [decimal]$raw = ($explicitPv + $terminalPv + $cashAvailable - $charge) / $shares
    [pscustomobject]@{ Fair = [Math]::Max(0d, $raw); Raw = $raw; Rows = $reviewRows; TV = $terminalValue; P11Cash = $p11Cash
        P11NI = $p11NI; P11Nopat = $p11Nopat; P11Investment = $p11Investment; P11Draw = $p11Draw; TerminalPv = $terminalPv; ExplicitPv = $explicitPv }
}

function Format-ReviewNumber([decimal]$amount, [string]$style = '0.00') {
    return $amount.ToString($style, $culture)
}

$parentFolder = Split-Path $PSScriptRoot -Parent
$weighReport = Get-Content (Join-Path $parentFolder '02-weigh.md') -Raw -Encoding UTF8
$modelReport = Get-Content (Join-Path $parentFolder '03-model.md') -Raw -Encoding UTF8
$refuteReport = Get-Content (Join-Path $parentFolder '04-refute.md') -Raw -Encoding UTF8
$compareReport = Get-Content (Join-Path $parentFolder '05-compare.md') -Raw -Encoding UTF8
$reviewIds = @('A', 'B', 'C', 'D')
$caseRollup = [ordered]@{}
[decimal]$probabilitySum = 0d
[decimal]$originalWeightedValue = 0d
[decimal]$r1WeightedValue = 0d
[decimal]$correctedWeightedValue = 0d
[decimal]$printedWeightedValue = 0d

'Ten-period divisor={0:F12}; D three-period divisor={1:F12}' -f (Get-ReviewDiscount $r 10),(Get-ReviewDiscount $r $recoveryYear)
foreach ($key in $reviewIds) {
    $label = $distressName
    if ($key -ne 'D') { $label = $cases[$key].Name }
    [decimal]$weight = $probabilities[$key]
    [decimal]$step = 0.05d
    if ($weight -lt 0.10d) { $step = 0.01d }
    if ($weight -le 0d -or $weight % $step -ne 0d -or [string]::IsNullOrWhiteSpace($label)) {
        throw "Inadmissible probability or outcome name: $key."
    }
    $probabilitySum += $weight

    $old = Get-ReviewCase $key $r $false $false
    $repriced = Get-ReviewCase $key $r $true $false
    $reviewed = Get-ReviewCase $key $r $true $true
    $low = Get-ReviewCase $key ($r - 0.01d) $true $true
    $high = Get-ReviewCase $key ($r + 0.01d) $true $true
    $noCredit = Get-ReviewCase $key $r $true $true $true
    $sensitivityRow = '| {0} | ${1} | ${2} | ${3} | ' -f $key,(Format-ReviewNumber $low.Fair),(Format-ReviewNumber $high.Fair),(Format-ReviewNumber $noCredit.Fair)
    if ($key -ne 'D') {
        $frozen = Get-ReviewCase $key $r $true $true $false $reviewed.Rows
        $sensitivityRow += '$' + (Format-ReviewNumber $frozen.Fair) + ' |'
    } else {
        $sensitivityRow += 'N/A |'
    }
    if (-not $refuteReport.Contains($sensitivityRow) -or -not $compareReport.Contains($sensitivityRow)) {
        throw "Prior sensitivity mismatch: $sensitivityRow"
    }

    [decimal]$printedFair = [Math]::Round($reviewed.Fair, 2, [MidpointRounding]::AwayFromZero)
    $weightText = Format-ReviewNumber $weight
    $amountText = Format-ReviewNumber $printedFair
    $oldText = Format-ReviewNumber $old.Fair
    $r1Text = Format-ReviewNumber $repriced.Fair
    $caseRollup[$key] = [pscustomobject]@{ Id = $key; Name = $label; Probability = $weight; Fair = $printedFair }

    $outcomePrefix = "| $key | $label | $weightText | "
    $dollar = '$'
    $tableLine = $outcomePrefix + $dollar + $amountText + ' |'
    if (-not $refuteReport.Contains($tableLine) -or -not $compareReport.Contains($tableLine)) {
        throw "Prior outcome-table mismatch: $tableLine"
    }
    $originalLine = $outcomePrefix + $dollar + $oldText + ' |'
    if (-not $modelReport.Contains($originalLine)) { throw "Original outcome-table mismatch: $originalLine" }
    $weighPattern = '(?m)^\| ' + $key + ' \| ' + [regex]::Escape($label) + ' \|[^\r\n]*\| ' + [regex]::Escape($weightText) + ' \|'
    if (-not [regex]::IsMatch($weighReport, $weighPattern)) { throw "Weigh outcome mismatch for $key." }

    $arrow = [char]0x2192
    $weightTransition = "$weightText $arrow $weightText"
    $comparedLog = '| C5 | ' + $key + ' | ' + $weightTransition + ' | ' + $dollar + $amountText + ' ' + $arrow + ' ' + $dollar + $amountText + ' |'
    if (-not $compareReport.Contains($comparedLog)) { throw "Compare change log mismatch: $comparedLog" }
    $pensionPrefix = '| R2 | ' + $key + ' | ' + $weightTransition + ' | ' + $dollar + $r1Text + ' ' + $arrow + ' ' + $dollar + $amountText
    if (-not $refuteReport.Contains($pensionPrefix)) { throw "Refute pension change log mismatch: $pensionPrefix" }
    if ($key -ne 'D') {
        $refiLog = '| R1 | ' + $key + ' | ' + $weightTransition + ' | ' + $dollar + $oldText + ' ' + $arrow + ' ' + $dollar + $r1Text + ' |'
        if (-not $refuteReport.Contains($refiLog)) { throw "Refute coupon change log mismatch: $refiLog" }
        '{0} P1: December={1:F6}; Jan-Nov={2:F6}; revenue={3:F6}; owner cash={4:F6}; PV={5:F6}; P2 coupon increase={6:F8}' -f $key,$reviewed.Rows[0].December,$reviewed.Rows[0].Stub,$reviewed.Rows[0].Sales,$reviewed.Rows[0].Cash,$reviewed.Rows[0].PV,($repriced.Rows[1].Interest - $old.Rows[1].Interest)
        '{0} FV: before={1:F8}; R1={2:F8}; R2={3:F8}; PV of explicit cash={4:F6}; terminal PV={5:F6}; terminal value={6:F6}' -f $key,$old.Fair,$repriced.Fair,$reviewed.Fair,$reviewed.ExplicitPv,$reviewed.TerminalPv,$reviewed.TV
        '{0} P11: NOPAT={1:F6}; net income={2:F6}; reinvestment={3:F6}; borrowing={4:F6}; owner cash={5:F6}; R1 PV effect={6:F6}' -f $key,$reviewed.P11Nopat,$reviewed.P11NI,$reviewed.P11Investment,$reviewed.P11Draw,$reviewed.P11Cash,($repriced.ExplicitPv - $old.ExplicitPv)
        '{0} owner cash by year: ' -f $key
        ($reviewed.Rows.Cash | ForEach-Object { Format-ReviewNumber $_ }) -join ' / '
    } else {
        $minus = [char]0x2212
        $distressChange = ', ' + $minus + $dollar + (Format-ReviewNumber ([Math]::Abs($old.Raw))) + ' ' + $arrow + ' ' + $minus + $dollar + (Format-ReviewNumber ([Math]::Abs($reviewed.Raw))) + ' unfloored |'
        if (-not $refuteReport.Contains($pensionPrefix + ' floored' + $distressChange)) { throw 'D unfloored change-log mismatch.' }
        'D: post-claim recovery residual={0:F6}; unfloored before={1:F8}; unfloored after={2:F8}; floor={3:F8}' -f $reviewed.Residual,$old.Raw,$reviewed.Raw,$reviewed.Fair
    }
    $originalWeightedValue += $weight * $old.Fair
    $r1WeightedValue += $weight * $repriced.Fair
    $correctedWeightedValue += $weight * $reviewed.Fair
    $printedWeightedValue += $weight * $printedFair
}
if ([Math]::Abs($probabilitySum - 1d) -gt 0.000000001d) { throw 'Weights do not sum to one.' }
if ($caseRollup.Count -ne 4) { throw 'Outcome count mismatch.' }
if ([Math]::Round($correctedWeightedValue, 2, [MidpointRounding]::AwayFromZero) -ne [Math]::Round($printedWeightedValue, 2, [MidpointRounding]::AwayFromZero)) {
    throw 'Weighted result differs at cent precision between raw and printed cases.'
}
'Weighted original={0:F10}; with R1={1:F10}; with R1 and R2={2:F10}; from printed values={3:F5}' -f $originalWeightedValue,$r1WeightedValue,$correctedWeightedValue,$printedWeightedValue
'R1 weighted effect={0:F10}; R2 weighted effect={1:F10}; R3 and C5 effect=0.00; probability sum={2:F10}' -f ($r1WeightedValue - $originalWeightedValue),($correctedWeightedValue - $r1WeightedValue),$probabilitySum

$jsonRows = foreach ($key in $reviewIds) {
    $row = $caseRollup[$key]
    $jsonName = ConvertTo-Json -InputObject $row.Name -Compress
    '  {"name": ' + $jsonName + ', "probability": ' + (Format-ReviewNumber $row.Probability) +
        ', "fair_value": ' + (Format-ReviewNumber $row.Fair) + '}'
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
$roundTrip = @($parsed)
if ($roundTrip.Count -ne $caseRollup.Count -or -not $json.StartsWith('[') -or -not $json.EndsWith(']')) {
    throw 'JSON array shape mismatch.'
}
for ($index = 0; $index -lt $roundTrip.Count; $index++) {
    $saved = $roundTrip[$index]
    $row = $caseRollup[$reviewIds[$index]]
    $keys = @($saved.PSObject.Properties.Name) -join ','
    if ($keys -cne 'name,probability,fair_value' -or $saved.name -cne $row.Name -or
        [decimal]$saved.probability -ne $row.Probability -or [decimal]$saved.fair_value -ne $row.Fair) {
        throw "JSON round-trip mismatch for $($row.Id)."
    }
}
'Verified final JSON payload:'
$json
