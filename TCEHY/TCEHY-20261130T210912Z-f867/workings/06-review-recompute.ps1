$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Sources already recorded. Amounts are USD billions or RMB millions as named.
$ReviewDate = [datetime]'2026-11-30'
$ReviewFxRmb = 6.7080d
$ReviewTreasury = 0.0493d
$ReviewPremium = 0.0441d
$ReviewShares = 9.125d
$ReviewNoteFaceUsdBn = @(1.300d, 0.500d)
$ReviewNoteFaceRmbM = @(20000d, 6000d)
$ReviewNoteCashUsdBn = @(1.293617d, 0.496900d)
$ReviewNoteCashRmbM = @(19930d, 5964d)
$ReviewSeptemberTreasuryRmbM = 525727d
$ReviewSeptemberBorrowingsRmbM = 380101d
$ReviewSeptemberNotesRmbM = 159328d
$ReviewSeptemberLeasesRmbM = 20210d
$ReviewSeptemberEquityRmbM = 1297944d
$ReviewSalesNineMonthsRmbM = 608579d
$ReviewSalesPriorQ4RmbM = 194371d
# Equity, funded debt, current and long operating leases, less cash,
# marketable securities and nonmarketable equity investments.
$ReviewMeta2024CapitalItemsUsdM = @(182637d, 28826d, 1942d, 18292d, -43889d, -33926d, -6070d)
$ReviewMeta2025CapitalItemsUsdM = @(217243d, 58744d, 2213d, 22940d, -35873d, -45719d, -27524d)
$ReviewMetaLeaseUsdM = @(709d, 1184d)
$ReviewMetaEbitUsdM = 83276d
$ReviewMetaPretaxUsdM = 85932d
$ReviewMetaTaxUsdM = 25474d
$Tolerance = 0.000000001d
$RunCulture = [System.Globalization.CultureInfo]::InvariantCulture
$ExpectedIds = @('A', 'B', 'C', 'D', 'E')
$Arrow = [char]0x2192
$ModelFile = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$WeighFile = Join-Path $PSScriptRoot '..\02-weigh.md'
$RefuteFile = Join-Path $PSScriptRoot '..\04-refute.md'
$CompareFile = Join-Path $PSScriptRoot '..\05-compare.md'

$TestDiscountFactor = 1d
for ($i = 0; $i -lt 2; $i++) { $TestDiscountFactor *= 1.10d }
if (121d / $TestDiscountFactor -ne 100d) { throw 'Known discount calculation failed.' }

function Assert-Amount {
    param([string]$Label, [decimal]$Actual, [decimal]$Expected, [decimal]$Limit = $Tolerance)
    if ([math]::Abs($Actual - $Expected) -gt $Limit) {
        throw "$Label expected $Expected, obtained $Actual."
    }
}

# Stage 03 provides the driver engine in USD. Recalculate the owner cash
# lines, book balances, end-year timing, and terminal in separate arithmetic.
. $ModelFile > $null
$ReviewRate = $ReviewTreasury + $ReviewPremium
$FxScale = 1000d * $ReviewFxRmb
$SepFunded = ($ReviewSeptemberBorrowingsRmbM + $ReviewSeptemberNotesRmbM + $ReviewSeptemberLeasesRmbM) / $FxScale
$ReviewLeverage = $SepFunded / ($SepFunded + $ReviewSeptemberEquityRmbM / $FxScale)
$ReviewFace = (Sum-Decimal $ReviewNoteFaceUsdBn) + (Sum-Decimal $ReviewNoteFaceRmbM) / $FxScale
$ReviewProceeds = (Sum-Decimal $ReviewNoteCashUsdBn) + (Sum-Decimal $ReviewNoteCashRmbM) / $FxScale
$CashChange = $ReviewProceeds - $ReviewFace
$ReviewDebt = $SepFunded + $ReviewFace
$PriorTreasury = $ReviewSeptemberTreasuryRmbM / $FxScale + $ReviewFace + $StubCash - $OctNovDistributions
$ReviewTreasuryBalance = $PriorTreasury + $CashChange
$ReviewExcess = ($ReviewTreasuryBalance - $TrappedCash - $MinimumCash) * $ParentShare +
    $ListedNet + $PrivateNet - $OtherFinancingClaim

Assert-Amount 'September trailing revenue' $SepLTM (($ReviewSalesNineMonthsRmbM + $ReviewSalesPriorQ4RmbM) / $FxScale)
Assert-Amount 'September treasury cash' (To-Usd $SeptemberTreasury) ($ReviewSeptemberTreasuryRmbM / $FxScale)
Assert-Amount 'Old November treasury cash' $PriorTreasury $OpeningTreasury
Assert-Amount 'Funded debt at valuation' $ReviewDebt $OpeningDebt
Assert-Amount 'Debt share' $ReviewLeverage $L
Assert-Amount 'Discount rate' $ReviewRate $Rate
Assert-Amount 'ADR shares' $ReviewShares $Shares
Assert-Amount 'Excess assets after net proceeds' $ReviewExcess ($Excess + $CashChange * $ParentShare)

function Revalue-Case {
    param(
        [hashtable]$Driver,
        [decimal]$Discount,
        [decimal]$ExcessAssets,
        [decimal]$FundingShare,
        [int]$FreezeYear = 0
    )
    $Engine = Run-Case $Driver $Discount -Frozen $null
    $YearEndDebt = $ReviewDebt
    $YearEndFixed = $OpeningFixed
    $YearEndWc = $OpeningWC
    $YearEndEquity = $OpeningCapital - $YearEndDebt
    $DiscountFactor = 1d
    $ExplicitPv = 0d
    $PreviousDate = $ReviewDate
    $PriorQuarter = Sum-Decimal $FourthQuarter26
    $FirstRevenue = $PriorQuarter / (3d * $FxScale)
    for ($j = 0; $j -lt $Products.Count; $j++) {
        $FiscalSales = $FY26[$j] * (Product-Growth $Driver.Growth[$j] 1)
        $FirstRevenue += $FiscalSales - $Dec26[$j] * (Product-Growth $Driver.Growth[$j] 1)
    }
    Assert-Amount 'P1 calendar revenue' $Engine.Periods[0].Revenue $FirstRevenue

    foreach ($Row in $Engine.Periods) {
        $PeriodDate = $PreviousDate.AddYears(1)
        if ($PeriodDate.ToString('yyyy-MM-dd', $RunCulture) -ne $Row.Date) { throw 'Cash timing does not match the valuation date.' }
        $PreviousDate = $PeriodDate

        $Ebit = $Row.Gross - ($Row.Sales + $Row.RD + $Row.OH)
        $CapitalAdd = $Row.Capex
        $Depreciation = $Row.DA
        $WorkingCapital = $Row.WC
        if ($FreezeYear -gt 0 -and $Row.Period -gt $FreezeYear) {
            $Anchor = $Engine.Periods[$FreezeYear - 1]
            $Ebit = $Row.Revenue * $Anchor.Margin
            $CapitalAdd = $Row.Revenue * $Anchor.CapexRate
            $Depreciation = $Row.Revenue * $Anchor.DARate
            $WorkingCapital = $Row.Revenue * $Anchor.WCRate
        }
        $Earnings = ($Ebit - $YearEndDebt * [decimal]$Driver.Interest) * (1d - $Row.TaxRate)
        $Investment = $CapitalAdd + $Row.OtherInvestment - $Depreciation + $WorkingCapital - $YearEndWc
        $Borrowing = $FundingShare * $Investment
        $OwnerFlow = ($Earnings - $Investment + $Borrowing) * $ParentShare
        $YearEndDebt += $Borrowing
        $YearEndFixed += $CapitalAdd + $Row.OtherInvestment - $Depreciation
        $YearEndWc = $WorkingCapital
        $YearEndEquity += $Investment - $Borrowing
        Assert-Amount "P$($Row.Period) operating balance sheet" ($YearEndFixed + $YearEndWc + $OpeningOther) ($YearEndDebt + $YearEndEquity)
        $DiscountFactor *= 1d + $Discount
        $ExplicitPv += $OwnerFlow / $DiscountFactor
        if ($FreezeYear -eq 0 -and $FundingShare -eq $ReviewLeverage) {
            Assert-Amount "P$($Row.Period) common owner cash flow" $OwnerFlow $Row.OwnerCommon
        }
    }
    $Growth = [decimal]$Driver.G
    $NewCapitalReturn = [decimal]$Driver.R
    if ($NewCapitalReturn -eq 0d) { $NewCapitalReturn = $Discount }
    $TerminalEbit = $Ebit * (1d + $Growth)
    $TerminalNopat = $TerminalEbit * (1d - $Row.TaxRate)
    $TerminalInvestment = $Growth / $NewCapitalReturn * $TerminalNopat
    $TerminalNetIncome = ($TerminalEbit - $YearEndDebt * [decimal]$Driver.Interest) * (1d - $Row.TaxRate)
    $TerminalFlow = ($TerminalNetIncome - $TerminalInvestment * (1d - $FundingShare)) * $ParentShare
    $TerminalPv = $TerminalFlow / (($Discount - $Growth) * $DiscountFactor)
    $RawValue = ($ExplicitPv + $TerminalPv + $ExcessAssets) / $ReviewShares
    return [pscustomobject]@{
        ExplicitPv = $ExplicitPv
        TerminalInvestment = $TerminalInvestment
        TerminalFlow = $TerminalFlow
        TerminalPv = $TerminalPv
        Factor = $DiscountFactor
        Value = [math]::Max(0d, $RawValue)
        P1CapexRate = $Engine.Periods[0].CapexRate
        P2CapexRate = $Engine.Periods[1].CapexRate
    }
}

$RefuteText = Get-Content -LiteralPath $RefuteFile -Encoding utf8 -Raw
$CompareText = Get-Content -LiteralPath $CompareFile -Encoding utf8 -Raw
$WeighText = Get-Content -LiteralPath $WeighFile -Encoding utf8 -Raw
$Pattern = '(?m)^\| ([A-E]) \| ([^|]+?) \| (0\.\d+) \| \$(\d+\.\d+) \|\r?$'
$CompareRows = [regex]::Matches($CompareText, $Pattern)
$RefuteRows = [regex]::Matches($RefuteText, $Pattern)
if ($CompareRows.Count -ne 5 -or $RefuteRows.Count -ne 5) { throw 'An outcome table is incomplete.' }
if ($CompareText -notmatch '(?m)^\| No adopted discrepancy \|') { throw 'Compare has a change to verify.' }

$BaseWeighted = 0d
$CorrectedWeighted = 0d
$PrintedWeighted = 0d
$ReviewProbabilitySum = 0d
$OutputRows = @()

'October notes face {0:F9} | net {1:F9} | November treasury {2:F9} -> {3:F9} | excess {4:F9} -> {5:F9} | debt {6:F9}' -f
    $ReviewFace, $ReviewProceeds, $PriorTreasury, $ReviewTreasuryBalance, $Excess, $ReviewExcess, $ReviewDebt

for ($i = 0; $i -lt $CompareRows.Count; $i++) {
    $Saved = $CompareRows[$i].Groups
    $Audit = $RefuteRows[$i].Groups
    $OutcomeId = $Saved[1].Value
    $Name = $Saved[2].Value
    $Probability = [decimal]::Parse($Saved[3].Value, $RunCulture)
    $CompareValue = [decimal]::Parse($Saved[4].Value, $RunCulture)
    $RefuteValue = [decimal]::Parse($Audit[4].Value, $RunCulture)
    if ($OutcomeId -ne $ExpectedIds[$i] -or $OutcomeId -ne $Audit[1].Value -or $Name -cne $Audit[2].Value) {
        throw "Inconsistent outcome identity for $OutcomeId."
    }
    $WeighPattern = '(?m)^\| ' + $OutcomeId + ' \| ' + [regex]::Escape($Name) + ' \| [^|]+ \| \*\*' +
        $Saved[3].Value.Replace('.', '\.') + '\*\* \|'
    if ($WeighText -notmatch $WeighPattern -or $Saved[3].Value -ne $Audit[3].Value) { throw "Probability changed for $OutcomeId." }
    $ProbabilityStep = 0.05d
    if ($Probability -lt 0.10d) { $ProbabilityStep = 0.01d }
    if ($Probability -le 0d -or $Probability % $ProbabilityStep -ne 0d) { throw "Invalid probability for $OutcomeId." }

    if ($OutcomeId -eq 'E') {
        $Previous = [math]::Max(0d, ($EAssets - $EPriorClaims) / $ReviewShares)
        $RecoveryAssets = $EAssets + $CashChange
        $UnflooredRecovery = ($RecoveryAssets - $EPriorClaims) / $ReviewShares
        $Corrected = [math]::Max(0d, $UnflooredRecovery)
        'E assets {0:F9} | prior claims {1:F9} | unfloored {2:F9} -> {3:F9} | recovery {4:F9}' -f
            $RecoveryAssets, $EPriorClaims, (($EAssets - $EPriorClaims) / $ReviewShares), $UnflooredRecovery, $Corrected
    } else {
        $Driver = $Cases[$OutcomeId]
        if ($Name -cne $Driver.Name) { throw "Driver name changed for $OutcomeId." }
        $Before = Revalue-Case $Driver $ReviewRate $Excess $ReviewLeverage
        $After = Revalue-Case $Driver $ReviewRate $ReviewExcess $ReviewLeverage
        $Previous = $Before.Value
        $Corrected = $After.Value
        Assert-Amount "$OutcomeId R1 per-share effect" ($Corrected - $Previous) ($CashChange * $ParentShare / $ReviewShares)
        if ($After.P2CapexRate -ge $After.P1CapexRate) { throw "P2 has no fade in $OutcomeId." }
        $OldFreeze = Revalue-Case $Driver $ReviewRate $ReviewExcess $ReviewLeverage -FreezeYear 2
        $NewFreeze = Revalue-Case $Driver $ReviewRate $ReviewExcess $ReviewLeverage -FreezeYear 1
        $LowerRate = Revalue-Case $Driver ($ReviewRate - 0.01d) $ReviewExcess $ReviewLeverage
        $HigherRate = Revalue-Case $Driver ($ReviewRate + 0.01d) $ReviewExcess $ReviewLeverage
        $WithoutBorrowing = Revalue-Case $Driver $ReviewRate $ReviewExcess 0d

        $ValuationPair = '$' + $Previous.ToString('F2', $RunCulture) + " $Arrow " + '$' + $Corrected.ToString('F2', $RunCulture)
        $LogText = [regex]::Escape("| R1 | $OutcomeId | $($Audit[3].Value) $Arrow $($Saved[3].Value) | ")
        if ($RefuteText -notmatch ($LogText + [regex]::Escape($ValuationPair))) { throw "Refute change log mismatch for $OutcomeId." }
        $FreezePair = '$' + $OldFreeze.Value.ToString('F2', $RunCulture) + " $Arrow " + '$' + $NewFreeze.Value.ToString('F2', $RunCulture)
        $FreezeLog = [regex]::Escape("| R2 | $OutcomeId, pre-fade sensitivity | $($Audit[3].Value) $Arrow $($Saved[3].Value) | $FreezePair")
        if ($RefuteText -notmatch $FreezeLog) { throw "Refute freeze change log mismatch for $OutcomeId." }
        $SensitivityValues = @($LowerRate.Value, $HigherRate.Value, $WithoutBorrowing.Value, $NewFreeze.Value)
        $SensitivityCells = ($SensitivityValues | ForEach-Object { '$' + $_.ToString('F2', $RunCulture) }) -join ' | '
        if (-not $RefuteText.Contains("| $OutcomeId | $SensitivityCells |")) { throw "Refute sensitivity mismatch for $OutcomeId." }
        '{0} base {1:F9} -> {2:F9} | explicit PV {3:F9} | TV cash {4:F9} | net investment {5:F9} | TV PV {6:F9} | freeze {7:F9} -> {8:F9}' -f
            $OutcomeId, $Previous, $Corrected, $After.ExplicitPv, $After.TerminalFlow,
            $After.TerminalInvestment, $After.TerminalPv, $OldFreeze.Value, $NewFreeze.Value
    }
    Assert-Amount "$OutcomeId comparison value" ([decimal]::Round($Corrected, 6)) $CompareValue
    $RoundedValue = [decimal]::Round($Corrected, 2)
    Assert-Amount "$OutcomeId refute value" $RoundedValue $RefuteValue
    $BaseWeighted += $Probability * $Previous
    $CorrectedWeighted += $Probability * $Corrected
    $PrintedWeighted += $Probability * $RoundedValue
    $ReviewProbabilitySum += $Probability
    $OutputRows += [pscustomobject]@{ Name = $Name; Probability = $Probability; FairValue = $RoundedValue }
}

Assert-Amount 'Probability sum' $ReviewProbabilitySum 1d
Assert-Amount 'Exact and printed weighted value to the cent' ([decimal]::Round($CorrectedWeighted, 2)) ([decimal]::Round($PrintedWeighted, 2))
Assert-Amount 'R1 weighted effect' ($CorrectedWeighted - $BaseWeighted) ($CashChange * $ParentShare / $ReviewShares * (1d - $Probabilities.E))
$WeightedReport = [regex]::Match($CompareText, '(?m)^\| \*\*Total\*\* \| \*\*Probability-weighted fair value\*\* \| \*\*1\.00\*\* \| \*\*\$(\d+\.\d+)\*\* \|').Groups[1].Value
Assert-Amount 'Compare weighted total' ([decimal]::Round($CorrectedWeighted, 6)) ([decimal]::Parse($WeightedReport, $RunCulture))

$MetaNopatReview = $ReviewMetaEbitUsdM * (1d - $ReviewMetaTaxUsdM / $ReviewMetaPretaxUsdM)
$MetaBaseCapitalReview = ((Sum-Decimal $ReviewMeta2024CapitalItemsUsdM) + (Sum-Decimal $ReviewMeta2025CapitalItemsUsdM)) / 2d
$MetaCapitalReview = $MetaBaseCapitalReview + (Sum-Decimal $ReviewMetaLeaseUsdM) / 2d
Assert-Amount 'Original Meta return proxy' ($MetaNopatReview / $MetaBaseCapitalReview) ($MetaNopat / (($Meta24 + $Meta25) / 2d))
'Meta proxy before {0:P9}, after {1:P9}, capital USDm {2:F4} -> {3:F4}' -f
    ($MetaNopatReview / $MetaBaseCapitalReview), ($MetaNopatReview / $MetaCapitalReview), $MetaBaseCapitalReview, $MetaCapitalReview
'Weighted exact {0:F12} -> {1:F12}, effect {2:F12}; printed inputs weighted {3:F6}; odds {4:F10}' -f
    $BaseWeighted, $CorrectedWeighted, ($CorrectedWeighted - $BaseWeighted), $PrintedWeighted, $ReviewProbabilitySum

$JsonRows = foreach ($Out in $OutputRows) {
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
        (ConvertTo-Json -InputObject $Out.Name -Compress),
        $Out.Probability.ToString('F2', $RunCulture),
        $Out.FairValue.ToString('F2', $RunCulture)
}
$Json = "[`n" + ($JsonRows -join ",`n") + "`n]"
$Parsed = ConvertFrom-Json -InputObject $Json
if ($Parsed -isnot [array] -or $Parsed.Count -ne $OutputRows.Count) { throw 'JSON outcome count mismatch.' }
for ($i = 0; $i -lt $Parsed.Count; $i++) {
    $Item = $Parsed[$i]
    $Out = $OutputRows[$i]
    $Fields = $Item.PSObject.Properties.Name -join ','
    if ($Fields -cne 'name,probability,fair_value' -or $Item.name -cne $Out.Name -or
        $Item.probability -is [string] -or $Item.fair_value -is [string] -or
        [decimal]$Item.probability -ne $Out.Probability -or [decimal]$Item.fair_value -ne $Out.FairValue) {
        throw "JSON schema or table mismatch for $($Out.Name)."
    }
}
$Json
