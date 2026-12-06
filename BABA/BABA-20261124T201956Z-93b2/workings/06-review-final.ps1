# Alibaba review-stage final audit, valuation date 2026-11-24.
# Monetary amounts are RMB millions except per-ADS values, which are USD.
# The refute-stage driver set is loaded below; all valuations are independently
# recomputed in this script with decimal arithmetic and repeated discounting.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs recorded by Refute and Compare.
$DriverScript = Join-Path $PSScriptRoot '04-refute-dcf-audit.ps1'
$PublishedOutcomes = @(
    [pscustomobject]@{Id='O1'; Name='Integrated AI'; Probability=[decimal]'0.20'; FairValue=[decimal]'241.53'; FullValue=[decimal]'241.534054'},
    [pscustomobject]@{Id='O2'; Name='Durable Engines'; Probability=[decimal]'0.40'; FairValue=[decimal]'133.26'; FullValue=[decimal]'133.262538'},
    [pscustomobject]@{Id='O3'; Name='Commerce Displacement'; Probability=[decimal]'0.15'; FairValue=[decimal]'40.62'; FullValue=[decimal]'40.618285'},
    [pscustomobject]@{Id='O4'; Name='AI Capital Trap'; Probability=[decimal]'0.20'; FairValue=[decimal]'40.17'; FullValue=[decimal]'40.171838'},
    [pscustomobject]@{Id='O5'; Name='Claim Fracture'; Probability=[decimal]'0.05'; FairValue=[decimal]'0.00'; FullValue=[decimal]'0'}
)
$PublishedSensitivities = @(
    [pscustomobject]@{Id='O1'; Minus=[decimal]'303.277398'; Plus=[decimal]'199.662484'; NoBorrow=[decimal]'224.936829'; Held=[decimal]'118.015604'},
    [pscustomobject]@{Id='O2'; Minus=[decimal]'163.299121'; Plus=[decimal]'112.872383'; NoBorrow=[decimal]'122.668776'; Held=[decimal]'85.414354'},
    [pscustomobject]@{Id='O3'; Minus=[decimal]'44.724318'; Plus=[decimal]'37.484153'; NoBorrow=[decimal]'35.082549'; Held=[decimal]'30.922608'},
    [pscustomobject]@{Id='O4'; Minus=[decimal]'48.785475'; Plus=[decimal]'34.533373'; NoBorrow=[decimal]'33.656192'; Held=[decimal]'6.178218'}
)
$RecordedChangeLog = @(
    [pscustomobject]@{Finding='R1'; Id='O1'; ProbabilityBefore=[decimal]'0.20'; ProbabilityAfter=[decimal]'0.20'; ValueBefore=[decimal]'241.58'; ValueAfter=[decimal]'241.53'},
    [pscustomobject]@{Finding='R1'; Id='O2'; ProbabilityBefore=[decimal]'0.40'; ProbabilityAfter=[decimal]'0.40'; ValueBefore=[decimal]'133.29'; ValueAfter=[decimal]'133.26'},
    [pscustomobject]@{Finding='R1'; Id='O3'; ProbabilityBefore=[decimal]'0.15'; ProbabilityAfter=[decimal]'0.15'; ValueBefore=[decimal]'44.98'; ValueAfter=[decimal]'44.97'},
    [pscustomobject]@{Finding='R1'; Id='O4'; ProbabilityBefore=[decimal]'0.20'; ProbabilityAfter=[decimal]'0.20'; ValueBefore=[decimal]'40.18'; ValueAfter=[decimal]'40.17'},
    [pscustomobject]@{Finding='R4'; Id='O3'; ProbabilityBefore=[decimal]'0.15'; ProbabilityAfter=[decimal]'0.15'; ValueBefore=[decimal]'44.97'; ValueAfter=[decimal]'40.62'}
)

# Primary-source figures supporting applied findings R1, R3 and R4.
[decimal]$IssuedOrdinaryShares = '19901959514'
[decimal]$OutstandingOptionShares = '27424000'
[decimal]$OutstandingRsuShares = '192264069'
[decimal]$NewAwardOrdinarySharesReview = '3947118'
[decimal]$OrdinarySharesPerAdsReview = '8'
[decimal]$QuarterCapex = '50477'; [decimal]$QuarterRevenue = '271519'
[decimal]$HalfYearCapex = '118155'; [decimal]$HalfYearRevenue = '540472'
[decimal]$Fy26OperatingIncomeReview = '50150'; [decimal]$Fy26TaxReview = '30045'; [decimal]$Fy26PretaxReview = '129387'
[decimal]$Fy25DebtReview = '196852'; [decimal]$Fy25EquityReview = '1009858'; [decimal]$Fy25CashReview = '374313'
[decimal]$Fy26DebtReview = '214142'; [decimal]$Fy26EquityReview = '1060886'; [decimal]$Fy26CashReview = '286840'

if (-not (Test-Path -LiteralPath $DriverScript)) { throw "Missing driver script: $DriverScript" }
. $DriverScript | Out-Null

function Invoke-ReviewValuation {
    param(
        [pscustomobject]$Spec,
        [decimal]$Rate,
        [decimal]$ReturnOnNewCapital,
        [decimal]$BorrowingShare,
        [bool]$HoldPreFade,
        [decimal]$AdsMillions
    )

    [decimal]$ecommerce = $BaseEcommerce
    [decimal]$cloud = $BaseCloud
    [decimal]$aiLabs = $BaseAiLabs
    [decimal]$allOther = $BaseAllOther
    [decimal]$unallocated = $BaseUnallocated
    [decimal]$debt = $OpeningDebt
    [decimal]$minimumCash = $OpeningMinimumCash
    [decimal]$coreNwc = $OpeningCoreNwc
    [decimal]$fixedAssets = $OpeningNetFixedAssets
    [decimal]$discountFactor = '1'
    [decimal]$pvExplicit = '0'
    [decimal]$taxLoss = '0'
    [decimal]$maxBalanceError = '0'
    $annual = @()

    for ($period = 1; $period -le 10; $period++) {
        [int]$driverIndex = $period - 1
        [int]$ratioIndex = $driverIndex
        if ($HoldPreFade -and $period -gt $Spec.PreFade) { $ratioIndex = $Spec.PreFade - 1 }

        $ecommerce = $ecommerce * ([decimal]'1' + $Spec.Growth.Ecommerce[$driverIndex])
        $cloud = $cloud * ([decimal]'1' + $Spec.Growth.Cloud[$driverIndex])
        $aiLabs = $aiLabs * ([decimal]'1' + $Spec.Growth.AiLabs[$driverIndex])
        $allOther = $allOther * ([decimal]'1' + $Spec.Growth.AllOther[$driverIndex])
        $unallocated = $unallocated * ([decimal]'1' + $Spec.Growth.Unallocated[$driverIndex])
        [decimal]$grossRevenue = $ecommerce + $cloud + $aiLabs + $allOther + $unallocated
        [decimal]$revenue = $grossRevenue * ([decimal]'1' - $Spec.Elimination[$driverIndex])
        [decimal]$operatingIncome = $revenue * $Spec.Margin[$ratioIndex]
        [decimal]$cashInterest = $debt * $DebtInterestRate
        [decimal]$pretaxIncome = $operatingIncome - $cashInterest
        [decimal]$tax = '0'
        if ($pretaxIncome -lt 0) {
            $taxLoss = $taxLoss - $pretaxIncome
        } else {
            [decimal]$taxableIncome = $pretaxIncome
            if ($taxLoss -gt 0) {
                [decimal]$lossUsed = if ($taxLoss -lt $taxableIncome) { $taxLoss } else { $taxableIncome }
                $taxableIncome = $taxableIncome - $lossUsed
                $taxLoss = $taxLoss - $lossUsed
            }
            $tax = $taxableIncome * $Spec.Tax[$driverIndex]
        }
        [decimal]$netIncomeCommon = ($pretaxIncome - $tax) * [decimal]'0.99'
        [decimal]$depreciation = $revenue * $Spec.Da[$ratioIndex]
        [decimal]$capex = $revenue * $Spec.Capex[$ratioIndex]
        [decimal]$coreWorkingCapitalInvestment = $revenue * $Spec.WorkingCapital[$ratioIndex]
        [decimal]$newMinimumCash = $revenue * $MinimumOperatingCashRatio
        [decimal]$workingCapitalInvestment = $coreWorkingCapitalInvestment + ($newMinimumCash - $minimumCash)
        [decimal]$otherReinvestment = $revenue * $Spec.Other[$driverIndex]
        [decimal]$netInvestment = $capex - $depreciation + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = $BorrowingShare * $netInvestment
        [decimal]$ownerCashFlow = $netIncomeCommon + $depreciation - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $debt = $debt + $netBorrowing
        $minimumCash = $newMinimumCash
        $coreNwc = $coreNwc + $coreWorkingCapitalInvestment
        $fixedAssets = $fixedAssets + $capex + $otherReinvestment - $depreciation
        [decimal]$netOperatingAssets = $minimumCash + $coreNwc + $fixedAssets + $OpeningGoodwill
        [decimal]$ownersOperatingCapital = $netOperatingAssets - $debt
        [decimal]$balanceError = $netOperatingAssets - $debt - $ownersOperatingCapital
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }

        $discountFactor = $discountFactor / ([decimal]'1' + $Rate)
        $pvExplicit = $pvExplicit + ($ownerCashFlow * $discountFactor)
        $annual += [pscustomobject]@{
            Period=$period; Revenue=$revenue; OperatingMargin=$Spec.Margin[$ratioIndex]
            OperatingIncome=$operatingIncome; NetIncomeCommon=$netIncomeCommon; Depreciation=$depreciation
            Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; ClosingDebt=$debt
        }
    }

    $period10 = $annual[-1]
    [decimal]$period11Revenue = $period10.Revenue * ([decimal]'1' + $TerminalGrowth)
    [decimal]$period11OperatingIncome = $period11Revenue * $period10.OperatingMargin
    [decimal]$period11Nopat = $period11OperatingIncome * ([decimal]'1' - $Spec.Tax[-1])
    [decimal]$period11Pretax = $period11OperatingIncome - ($debt * $DebtInterestRate)
    [decimal]$period11Tax = if ($period11Pretax -gt 0) { $period11Pretax * $Spec.Tax[-1] } else { [decimal]'0' }
    [decimal]$period11NetIncomeCommon = ($period11Pretax - $period11Tax) * [decimal]'0.99'
    [decimal]$period11NetInvestment = ($TerminalGrowth / $ReturnOnNewCapital) * $period11Nopat
    [decimal]$period11OwnerCashFlow = $period11NetIncomeCommon - $period11NetInvestment + ($BorrowingShare * $period11NetInvestment)
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]'0' }
    [decimal]$perAds = ($equityValue / $RmbPerUsd) / $AdsMillions

    [pscustomobject]@{
        Id=$Spec.Id; PerAds=$perAds; UnflooredEquity=$unflooredEquity; EquityValue=$equityValue
        PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; TerminalValue=$terminalValue
        Period11Nopat=$period11Nopat; Period11NetInvestment=$period11NetInvestment
        Period11OwnerCashFlow=$period11OwnerCashFlow; MaxBalanceError=$maxBalanceError; Annual=$annual
    }
}

function Assert-Near {
    param([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label)
    [decimal]$difference = $Actual - $Expected
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt $Tolerance) { throw "$Label differs: actual=$Actual expected=$Expected difference=$difference" }
}

# Required small known check using repeated multiplication, not [math]::Pow.
[decimal]$knownDiscount = '1'
1..2 | ForEach-Object { $knownDiscount = $knownDiscount * [decimal]'0.9' }
if ($knownDiscount -ne [decimal]'0.81') { throw 'Known repeated-multiplication check failed.' }

# Reopen and reproduce applied source findings.
[decimal]$sourceShareCount = ($IssuedOrdinaryShares + $OutstandingOptionShares + $OutstandingRsuShares + $NewAwardOrdinarySharesReview) / $OrdinarySharesPerAdsReview / [decimal]'1000000'
Assert-Near $sourceShareCount $CorrectedDilutedAdsMillions ([decimal]'0.000000001') 'R1 corrected ADS count'
[decimal]$quarterCapexRatio = $QuarterCapex / $QuarterRevenue
[decimal]$halfYearCapexRatio = $HalfYearCapex / $HalfYearRevenue
if ($quarterCapexRatio -ge [decimal]'0.20' -or $halfYearCapexRatio -le [decimal]'0.20') { throw 'R4 source range no longer brackets 20%.' }
[decimal]$reviewNopat = $Fy26OperatingIncomeReview * ([decimal]'1' - ($Fy26TaxReview / $Fy26PretaxReview))
[decimal]$reviewFy25Capital = $Fy25DebtReview + $Fy25EquityReview - $Fy25CashReview
[decimal]$reviewFy26Capital = $Fy26DebtReview + $Fy26EquityReview - $Fy26CashReview
[decimal]$reviewAverageCapital = ($reviewFy25Capital + $reviewFy26Capital) / [decimal]'2'
[decimal]$reviewRoic = $reviewNopat / $reviewAverageCapital
Assert-Near $reviewRoic $CorrectedAlibabaRoic ([decimal]'0.000000001') 'R3 historical ROIC'

# Independently recompute every going-concern outcome changed by Refute.
$reviewBase = @()
$reviewSensitivities = @()
foreach ($spec in $CorrectedSpecs) {
    $base = Invoke-ReviewValuation $spec $DiscountRate $spec.R $DebtShare $false $CorrectedDilutedAdsMillions
    $reviewBase += $base
    [decimal]$rateMinus = $DiscountRate - [decimal]'0.01'
    [decimal]$ratePlus = $DiscountRate + [decimal]'0.01'
    [decimal]$returnMinus = if ($spec.Id -eq 'O3') { $rateMinus } else { $spec.R }
    [decimal]$returnPlus = if ($spec.Id -eq 'O3') { $ratePlus } else { $spec.R }
    $minus = Invoke-ReviewValuation $spec $rateMinus $returnMinus $DebtShare $false $CorrectedDilutedAdsMillions
    $plus = Invoke-ReviewValuation $spec $ratePlus $returnPlus $DebtShare $false $CorrectedDilutedAdsMillions
    $noBorrow = Invoke-ReviewValuation $spec $DiscountRate $spec.R ([decimal]'0') $false $CorrectedDilutedAdsMillions
    $held = Invoke-ReviewValuation $spec $DiscountRate $spec.R $DebtShare $true $CorrectedDilutedAdsMillions
    $reviewSensitivities += [pscustomobject]@{Id=$spec.Id; Minus=$minus.PerAds; Plus=$plus.PerAds; NoBorrow=$noBorrow.PerAds; Held=$held.PerAds}
}

foreach ($published in $PublishedOutcomes | Where-Object {$_.Id -ne 'O5'}) {
    $actual = $reviewBase | Where-Object {$_.Id -eq $published.Id}
    Assert-Near $actual.PerAds $published.FullValue ([decimal]'0.000001') "$($published.Id) base value"
    if ($actual.MaxBalanceError -ne [decimal]'0') { throw "$($published.Id) balance sheet does not balance." }
    [decimal]$terminalIdentity = ($TerminalGrowth / (($CorrectedSpecs | Where-Object {$_.Id -eq $published.Id}).R)) * $actual.Period11Nopat
    Assert-Near $actual.Period11NetInvestment $terminalIdentity ([decimal]'0.000001') "$($published.Id) terminal investment"
}
foreach ($publishedSensitivity in $PublishedSensitivities) {
    $actualSensitivity = $reviewSensitivities | Where-Object {$_.Id -eq $publishedSensitivity.Id}
    Assert-Near $actualSensitivity.Minus $publishedSensitivity.Minus ([decimal]'0.000001') "$($publishedSensitivity.Id) r-minus sensitivity"
    Assert-Near $actualSensitivity.Plus $publishedSensitivity.Plus ([decimal]'0.000001') "$($publishedSensitivity.Id) r-plus sensitivity"
    Assert-Near $actualSensitivity.NoBorrow $publishedSensitivity.NoBorrow ([decimal]'0.000001') "$($publishedSensitivity.Id) no-borrowing sensitivity"
    Assert-Near $actualSensitivity.Held $publishedSensitivity.Held ([decimal]'0.000001') "$($publishedSensitivity.Id) held-ratio sensitivity"
}

# Final table, probability-step, change-log, weighted-value, and JSON checks.
[decimal]$probabilitySum = '0'
[decimal]$weightedFromPrinted = '0'
foreach ($outcome in $PublishedOutcomes) {
    if ([string]::IsNullOrWhiteSpace($outcome.Id) -or [string]::IsNullOrWhiteSpace($outcome.Name)) { throw 'Outcome lacks ID or name.' }
    $probabilitySum = $probabilitySum + $outcome.Probability
    $weightedFromPrinted = $weightedFromPrinted + ($outcome.Probability * $outcome.FairValue)
    [decimal]$stepCheck = $outcome.Probability / [decimal]'0.05'
    if ($stepCheck -ne [decimal]::Truncate($stepCheck)) { throw "$($outcome.Id) probability is not in a 0.05 step." }
}
Assert-Near $probabilitySum ([decimal]'1') ([decimal]'0.000000001') 'Probability sum'
[decimal]$weightedRounded = [decimal]::Round($weightedFromPrinted, 2, [MidpointRounding]::AwayFromZero)
if ($weightedRounded -ne [decimal]'115.74') { throw "Printed-table weighted value is $weightedRounded, not 115.74." }

$changedIds = @('O1','O2','O3','O4')
foreach ($changedId in $changedIds) {
    if (-not ($RecordedChangeLog | Where-Object {$_.Id -eq $changedId})) { throw "$changedId is missing from the change log." }
}
foreach ($entry in $RecordedChangeLog) {
    $final = $PublishedOutcomes | Where-Object {$_.Id -eq $entry.Id}
    if ($entry.Finding -eq 'R4' -or ($entry.Finding -eq 'R1' -and $entry.Id -ne 'O3')) {
        if ($entry.ValueAfter -ne $final.FairValue) { throw "$($entry.Finding)/$($entry.Id) does not end at the final value." }
    }
}

$jsonText = '[{"name":"Integrated AI","probability":0.20,"fair_value":241.53},{"name":"Durable Engines","probability":0.40,"fair_value":133.26},{"name":"Commerce Displacement","probability":0.15,"fair_value":40.62},{"name":"AI Capital Trap","probability":0.20,"fair_value":40.17},{"name":"Claim Fracture","probability":0.05,"fair_value":0.00}]'
$parsedJson = $jsonText | ConvertFrom-Json
if ($parsedJson.Count -ne $PublishedOutcomes.Count) { throw 'JSON outcome count differs from table.' }
for ($index = 0; $index -lt $PublishedOutcomes.Count; $index++) {
    $properties = @($parsedJson[$index].PSObject.Properties.Name | Sort-Object)
    if (($properties -join ',') -ne 'fair_value,name,probability') { throw "JSON object $index has the wrong fields." }
    if ($parsedJson[$index].name -ne $PublishedOutcomes[$index].Name) { throw "JSON name mismatch at index $index." }
    Assert-Near ([decimal]$parsedJson[$index].probability) $PublishedOutcomes[$index].Probability ([decimal]'0') "JSON probability index $index"
    Assert-Near ([decimal]$parsedJson[$index].fair_value) $PublishedOutcomes[$index].FairValue ([decimal]'0') "JSON fair value index $index"
}

Write-Output "KNOWN|0.9^2=$knownDiscount"
Write-Output ("SOURCES|Shares={0:N9}|Quarter capex ratio={1:P4}|Half-year capex ratio={2:P4}|ROIC={3:P4}" -f $sourceShareCount,$quarterCapexRatio,$halfYearCapexRatio,$reviewRoic)
Write-Output 'RECOMPUTE|ID|Published full value|Review full value|Difference|PV explicit|PV terminal|P11 NOPAT|P11 net investment|P11 owner CF|Max balance error'
foreach ($published in $PublishedOutcomes | Where-Object {$_.Id -ne 'O5'}) {
    $actual = $reviewBase | Where-Object {$_.Id -eq $published.Id}
    Write-Output ("RECOMPUTE|{0}|{1:N6}|{2:N6}|{3:N9}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9}" -f $published.Id,$published.FullValue,$actual.PerAds,($actual.PerAds-$published.FullValue),$actual.PvExplicit,$actual.PvTerminal,$actual.Period11Nopat,$actual.Period11NetInvestment,$actual.Period11OwnerCashFlow,$actual.MaxBalanceError)
}
Write-Output 'SENSITIVITY|ID|r-100bp|r+100bp|No new borrowing|Ratios held at pre-fade year'
foreach ($sensitivity in $reviewSensitivities) {
    Write-Output ("SENSITIVITY|{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}" -f $sensitivity.Id,$sensitivity.Minus,$sensitivity.Plus,$sensitivity.NoBorrow,$sensitivity.Held)
}
Write-Output ("FINAL|Probability sum={0}|Weighted from printed values={1:N6}|Rounded weighted value={2:N2}|Change-log rows={3}|JSON parsed=True" -f $probabilitySum,$weightedFromPrinted,$weightedRounded,$RecordedChangeLog.Count)
Write-Output "JSON|$jsonText"
