[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Rebuild Model and every Refute layer from the editable drivers and source inputs.
# No files are rewritten. The sequential CSV/Markdown comparisons happen after recalculation.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

$reviewRoot = Split-Path $PSScriptRoot -Parent
$reviewCulture = [cultureinfo]::InvariantCulture
$reviewTolerance = [decimal]0.00000001
$reviewAsOf = [datetime]'2026-11-30'
$reviewRate = [decimal]0.0493+[decimal]0.0441
$reviewIDs = @('A','B','C','D','E','F','G')
$reviewOperating = @('A','B','C','D','E','F')
$reviewOpsAndTesla = $reviewOperating+@('T')
$reviewProbSteps = [decimal]0.05

function Check-Number([decimal]$actual,[decimal]$expected,[string]$label) {
    if ([math]::Abs($actual-$expected) -gt $reviewTolerance) {
        throw "Review difference in ${label}: $actual versus $expected."
    }
}
function Text-Decimal([decimal]$number, [int]$digits=2) {
    $number.ToString("F$digits",$reviewCulture)
}
function Review-Positive([decimal]$amount) {
    [math]::Max([decimal]0,$amount)
}
function Read-DisplayTable([string]$path,[string]$pattern,[string[]]$fields) {
    $lines = Get-Content -LiteralPath $path -Encoding UTF8
    foreach ($line in $lines) {
        $matched = [regex]::Match($line,$pattern)
        if ($matched.Success) {
            $record = [ordered]@{}
            for ($i=0; $i -lt $fields.Count; $i++) { $record[$fields[$i]] = $matched.Groups[$i+1].Value }
            [pscustomobject]$record
        }
    }
}

$knownFactor = [decimal]1
foreach ($year in 1..2) { $knownFactor *= ([decimal]1+[decimal]0.10) }
Check-Number ([decimal]121/$knownFactor) 100 'known discount calculation'
Check-Number $auditRate $reviewRate 'Treasury plus implied ERP'
if ($valuationDate -ne $reviewAsOf -or $reviewAsOf.AddYears(1).ToString('yyyy-MM-dd') -ne '2027-11-30' -or
    $reviewAsOf.AddYears(10).ToString('yyyy-MM-dd') -ne '2036-11-30') { throw 'Incorrect period-end dates.' }
Check-Number $auditShares (([decimal]8246541218+5334522491)/1000000000+[decimal]0.650) 'issued and diluted shares'
Check-Number $auditL ([decimal]38.844/[decimal]131.887) 'opening debt share'
Check-Number $spaceLiquid ([decimal]67.79202165888) 'SpaceX opening excess assets'
Check-Number $originalAudit.Runs.Base.A.Rows[0].Sales ([decimal]116.1181) 'SpaceX December-November period 1'
Check-Number $auditFirstYear.A.Blocks[0] ([decimal]8.5275) 'December 2026 revenue'
Check-Number $auditFirstYear.A.Blocks[1] ([decimal]30.4620) 'January-March 2027 revenue'

# Select baseline components reopened in the filings. Compare with the rebuild.
$historyTTM = $historicalChecks | Where-Object Period -eq TTM
Check-Number $historyTTM.Revenue ([decimal]18.674+[decimal]27.083-[decimal]13.714) 'SpaceX trailing sales'
Check-Number $historyTTM.NICommon (([decimal]-4.937-[decimal]0.413+[decimal]2.590)-[decimal]0.671) 'SpaceX trailing common income'
Check-Number $historyTTM.Capex ([decimal]20.737+[decimal]48.069-[decimal]13.846) 'SpaceX trailing cash capex'
Check-Number $teslaHistoricalCheck.Revenue ([decimal]94.827+[decimal]78.669-[decimal]69.926) 'Tesla trailing sales'
Check-Number $teslaHistoricalCheck.NetCashCapex ([decimal]8.527+[decimal]13.014-[decimal]6.134) 'Tesla trailing cash capex'
Check-Number $teslaHistoricalCheck.NICommon ([decimal]3.794+[decimal]2.378-[decimal]2.954) 'Tesla trailing common income'
Check-Number $final.Runs.Base.T.Excess ($teslaLiquid-[decimal]0.231) 'R4 restricted Tesla securities'

# Recombine the previously exported operating drivers for the entire explicit horizon.
$reviewDriverRows = Import-Csv (Join-Path $PSScriptRoot '03-model-revenue-drivers.csv')
foreach ($d in $reviewDriverRows) {
    $row = $final.Runs.Base[$d.ID].Rows[[int]$d.Year-1]
    $sp = [decimal]$d.Launches*[decimal]$d.LaunchPrice+[decimal]$d.Development
    $conn = [decimal]$d.Lines*[decimal]$d.ARPU*12/1000+[decimal]$d.ConnOther
    $cloud = [decimal]$d.CloudGW*[decimal]$d.CloudPrice
    $apps = [decimal]$d.Seats*[decimal]$d.SeatPrice/1000
    $orb = [decimal]$d.OrbitalGW*[decimal]$d.OrbitalPrice
    $teslaRebuilt = [decimal]0
    if ($d.ID -eq 'F') {
        $teslaRebuilt = [decimal]$d.TeslaDeliveries*[decimal]$d.TeslaASP +
            [decimal]$d.TeslaStorageGWh*[decimal]$d.TeslaStoragePrice+[decimal]$d.TeslaServices
        if ([int]$d.Year -gt 1) { $teslaRebuilt *= 1-$intercompanySales }
    }
    Check-Number ($sp+$conn+$cloud+$apps+$orb+[decimal]$d.Ads+$teslaRebuilt) $row.Sales "$($d.ID) P$($d.Year) driver sales"
}

$reviewCash = [decimal]89.855+[decimal]0.297-[decimal]8-[decimal]15.357 +
    [decimal]58056*18712/1000000000*([decimal]1-[decimal]0.21)+[decimal]0.661*[decimal]0.21
Check-Number $reviewCash $spaceLiquid 'cash and after-tax BTC'
$reviewTeslaCash = [decimal]45.447-[decimal]8-[decimal]2.50-[decimal]0.231+
    [decimal]58056*11509/1000000000*([decimal]1-[decimal]0.21)+[decimal]0.386*[decimal]0.21
Check-Number $reviewTeslaCash $final.Runs.Base.T.Excess 'Tesla restricted cash and BTC bridge'

$reviewQuarterRate = [decimal]0.0825/4
$reviewApolloInterest = @(
    114*$reviewQuarterRate
    124*$reviewQuarterRate
    92*$reviewQuarterRate
    60*$reviewQuarterRate
    28*$reviewQuarterRate
    2*$reviewQuarterRate
)
# P1 has three installments before its year-end, with outstanding balances of 40, 38 and 36.
for ($i=0; $i -lt $reviewApolloInterest.Count; $i++) {
    Check-Number $final.Runs.Base.A.Rows[$i].ApolloInterest $reviewApolloInterest[$i] "R3 advance interest P$($i+1)"
}
$reviewTeslaMarginEffect = [decimal]0.260/[decimal]57.310*$teslaAutoSales +
    [decimal]0.526/[decimal]8.428*$teslaStorageSales
Check-Number ($originalAudit.Runs.Base.F.Rows[0].EBIT-$final.Runs.Base.F.Rows[0].EBIT) $reviewTeslaMarginEffect 'R5 tariff normalization'
Check-Number $final.Runs.Base.C.R ([decimal]0.1064) 'R6 software group return'
Check-Number $final.Runs.Base.D.R ([decimal]0.105) 'R7 orbital group return'
Check-Number ($originalAudit.Runs.Base.A.Rows[0].OtherNetAssets-$final.Runs.Base.A.Rows[0].OtherNetAssets) ([decimal]0.856) 'R8 removal from the existing prepaid assets'
Check-Number ($final.Runs.Base.A.Rows[0].Other-$originalAudit.Runs.Base.A.Rows[0].Other) ([decimal]3.600) 'R2 P1 Grain outlay'

$reviewDebt = [decimal]38.844
$reviewTeslaDebt = [decimal]9.523-[decimal]2.655-[decimal]0.644
$reviewFR = ($reviewDebt*[decimal]0.0715+$reviewTeslaDebt*[decimal]0.055)/($reviewDebt+$reviewTeslaDebt)
$reviewHoldings = [decimal]0.008
$reviewEcho = [decimal]0.2618
$reviewParentShare = $auditShares/($auditShares+$reviewHoldings)
$reviewEchoClaim = $reviewEcho/($auditShares+$reviewHoldings+$reviewEcho)
$reviewResidual = [decimal](7+24+35+7+7-70-18-4)
$reviewRateNames = @('Base','Low','High','NoBorrow','FixedRatios')
$reviewOutput = @{}
$reviewBalanceCount = 0
$reviewLegacy = [decimal]0

# Reprice each annual schedule using cash-flow and terminal identities separately.
foreach ($test in $reviewRateNames) {
    $reviewDiscountRate = $scenarios[$test].Rate
    $reviewAccount = @{}
    foreach ($id in $reviewOpsAndTesla) {
        $run = $final.Runs[$test][$id]
        $rows = $run.Rows
        $factor = [decimal]1
        $p1pv = $periodPV = [decimal]0
        foreach ($row in $rows) {
            $factor *= 1+$reviewDiscountRate
            $investment = $row.Capex-$row.DA+$row.WCUse+$row.Other
            $cashFlow = $row.NI-$investment+$row.Borrowing
            Check-Number $cashFlow $row.FCFE "$id $test P$($row.Period) FCFE"
            Check-Number ($cashFlow/$factor) $row.PV "$id $test P$($row.Period) present value"
            Check-Number ($row.Cash+$row.WC+$row.K+$row.OtherNetAssets) ($row.Debt+$row.Equity) "$id $test P$($row.Period) balance sheet"
            if ($row.Period -eq 1) { $p1pv = $cashFlow/$factor }
            $periodPV += $cashFlow/$factor
            if ($id -ne 'T') { $reviewBalanceCount++ }
        }
        $end = $rows[9]
        $g = $run.Growth
        $taxRate = [decimal]0.23
        $interestRate = switch ($id) {
            'F' { $reviewFR }
            'T' { [decimal]0.055 }
            default { $caseInputs[$id].DebtCost }
        }
        $endOperatingProfit = $end.EBIT*(1+$g)
        $nextNOPAT = $endOperatingProfit*(1-$taxRate)
        $nextNI = ($endOperatingProfit-$end.Debt*$interestRate)*(1-$taxRate)
        if ($id -in 'F','T') { $nextNI -= [decimal]0.10*(1+$g) }
        $nextInvestment = $nextNOPAT*$g/$run.R
        if ($test -eq 'FixedRatios') {
            $min = if ($id -eq 'F') { [decimal]16 } else { [decimal]8 }
            $nextCash = [math]::Max($min,$end.Sales*(1+$g)*[decimal]0.055)
            $nextInvestment = ($end.Capex-$end.DA+$end.Other)*(1+$g)+$end.WC*$g+$nextCash-$end.Cash
        }
        $nextBorrowing = if ($test -eq 'NoBorrow') { [decimal]0 } else { $auditL*$nextInvestment }
        $nextFCFE = $nextNI-$nextInvestment+$nextBorrowing
        $tv = $nextFCFE/($reviewDiscountRate-$g)
        Check-Number $nextNOPAT $run.P11NOPAT "$id $test terminal NOPAT"
        Check-Number $nextInvestment $run.P11Investment "$id $test terminal investment"
        Check-Number $nextFCFE $run.P11FCFE "$id $test terminal owner cash"
        Check-Number $tv $run.Terminal "$id $test terminal value"
        $excess = if ($id -eq 'T') { $reviewTeslaCash } elseif ($id -eq 'F') { $reviewCash+$reviewTeslaCash } else { $reviewCash }
        $commonBeforeClaim = $periodPV+$tv/$factor+$excess
        $continuingOps = $periodPV-$p1pv+$tv/$factor
        $continuingEquity = $continuingOps+$excess/(1+$reviewDiscountRate)
        $reviewAccount[$id] = @{
            P1=$p1pv; OngoingOps=$continuingOps; Continuing=$continuingEquity
            StandaloneRaw=($commonBeforeClaim-(Review-Positive $continuingEquity)*$reviewEchoClaim)*$reviewParentShare
        }
    }
    if ($test -eq 'Base') {
        $parentClose = $reviewAccount.A.OngoingOps*(1+$reviewRate)+$reviewCash
        $teslaClose = $reviewAccount.T.OngoingOps*(1+$reviewRate)+$reviewTeslaCash
        $reviewLegacy = $parentClose/($parentClose+$teslaClose)*(1-$reviewEchoClaim)*$reviewParentShare
        Check-Number $reviewLegacy $final.LegacyShare 'F negotiated legacy ownership'
    }
    $reviewOutput[$test] = @{}
    foreach ($id in $reviewIDs) {
        $raw = switch ($id) {
            'F' { $reviewAccount.A.P1*$reviewParentShare+$reviewAccount.F.Continuing*$reviewLegacy }
            'G' { $reviewResidual/(1+$reviewDiscountRate)/(1+$reviewDiscountRate) }
            default { $reviewAccount[$id].StandaloneRaw }
        }
        $reviewOutput[$test][$id] = (Review-Positive $raw)/$auditShares
        if ($test -eq 'Base') {
            Check-Number ($raw/$auditShares) ($final.Values | Where-Object ID -eq $id).Unfloored "$id unfloored value"
        }
    }
}

$reviewRefute = @(Import-Csv (Join-Path $PSScriptRoot '04-refute-valuations.csv'))
$reviewSavedLog = @(Import-Csv (Join-Path $PSScriptRoot '04-refute-change-log.csv'))
$reviewComparePath = Join-Path $reviewRoot '05-compare.md'
$reviewRefutePath = Join-Path $reviewRoot '04-refute.md'
$reviewLogRE = '^\| ([RC]\d+) \| ([A-G]) \| ([\d.]+) \u2192 ([\d.]+) \| \$([\d.]+) \u2192 \$([\d.]+) \|'
$reviewLogFields = @('Finding','ID','BeforeP','AfterP','BeforeV','AfterV')
$reviewPrintedRefuteLog = @(Read-DisplayTable $reviewRefutePath $reviewLogRE $reviewLogFields)
$reviewPrintedCompareLog = @(Read-DisplayTable $reviewComparePath $reviewLogRE $reviewLogFields)
if ($changeLog.Count -ne $reviewSavedLog.Count -or $changeLog.Count -ne $reviewPrintedRefuteLog.Count) {
    throw 'Refute change log row counts differ.'
}
foreach ($step in $changeLog) {
    $savedRow = $reviewSavedLog | Where-Object { $_.Finding -eq $step.Finding -and $_.ID -eq $step.ID }
    $displayRow = $reviewPrintedRefuteLog | Where-Object { $_.Finding -eq $step.Finding -and $_.ID -eq $step.ID }
    foreach ($property in @('BeforeProbability','AfterProbability','BeforeValue','AfterValue')) {
        Check-Number $step.$property ([decimal]$savedRow.$property) "$($step.Finding)/$($step.ID) $property"
    }
    if ($displayRow.BeforeP -ne (Text-Decimal $step.BeforeProbability) -or
        $displayRow.AfterP -ne (Text-Decimal $step.AfterProbability) -or
        $displayRow.BeforeV -ne (Text-Decimal $step.BeforeValue) -or
        $displayRow.AfterV -ne (Text-Decimal $step.AfterValue)) { throw 'Refute printed change log mismatch.' }
}
$reviewEffects = @{
    R1=[decimal]-0.011068; R2=[decimal]-0.207990; R3=[decimal]-0.071555; R4=[decimal]0.000001
    R5=[decimal]0.000800; R6=[decimal]-0.047971; R7=[decimal]-0.076861; R8=[decimal]0
}
$reviewEffectSum = [decimal]0
foreach ($effect in $weightedEffects) {
    Check-Number ([math]::Round($effect.Change,6)) $reviewEffects[$effect.Finding] "$($effect.Finding) printed weighted effect"
    $reviewEffectSum += $effect.Change
}
Check-Number ($originalAudit.Weighted+$reviewEffectSum) $final.Weighted 'sum of Refute effects'

$reviewOutcomeRE = '^\| ([A-G]) \| ([^|]+?) \| ([\d.]+) \| \$([\d.]+) \|'
$reviewOutcomeFields = @('ID','Name','Probability','FairValue')
$reviewDisplayed = @(Read-DisplayTable $reviewComparePath $reviewOutcomeRE $reviewOutcomeFields)
$reviewRefuteDisplayed = @(Read-DisplayTable $reviewRefutePath $reviewOutcomeRE $reviewOutcomeFields)
$reviewSensitivityRE = '^\| ([A-G]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|'
$reviewSensitivityFields = @('ID','Low','High','NoBorrow','FixedRatios')
$reviewEarlierTables = @{}
foreach ($doc in @($reviewRefutePath,$reviewComparePath)) {
    $reviewEarlierTables[$doc] = @(Read-DisplayTable $doc $reviewSensitivityRE $reviewSensitivityFields)
    if ($reviewEarlierTables[$doc].Count -ne 7) { throw "Missing sensitivity rows in $doc." }
}
if ($reviewDisplayed.Count -ne 7 -or ($reviewDisplayed.ID | Sort-Object -Unique).Count -ne 7) {
    throw 'Outcome table IDs and rows are incomplete.'
}
$reviewWeightTotal = $reviewFullWeighted = $reviewPrintedWeighted = [decimal]0
foreach ($record in $reviewDisplayed) {
    $savedRow = $reviewRefute | Where-Object ID -eq $record.ID
    $refutePrinted = $reviewRefuteDisplayed | Where-Object ID -eq $record.ID
    if ([string]::IsNullOrWhiteSpace($record.Name) -or $record.Name -ne $savedRow.Name) { throw 'Outcome names differ.' }
    foreach ($field in @('Name','Probability','FairValue')) {
        if ($refutePrinted.$field -ne $record.$field) { throw "Earlier printed outcome tables differ for $($record.ID)." }
    }
    $p = [decimal]$record.Probability
    if ($p -lt 0 -or $p -gt 1 -or $p*100 -ne [math]::Truncate($p*100) -or
        ($p -ge [decimal]0.10 -and $p % $reviewProbSteps -ne 0)) { throw 'Probability step is invalid.' }
    Check-Number $p ([decimal]$savedRow.Probability) "$($record.ID) probability"
    foreach ($test in $reviewRateNames) {
        Check-Number $reviewOutput[$test][$record.ID] ([decimal]$savedRow.$test) "$($record.ID) $test per share"
        if ($test -eq 'Base') { continue }
        foreach ($printedTable in $reviewEarlierTables.Values) {
            $sensitivityRow = $printedTable | Where-Object ID -eq $record.ID
            if ($sensitivityRow.$test -ne (Text-Decimal $reviewOutput[$test][$record.ID])) {
                throw "Earlier printed sensitivity differs for $($record.ID) $test."
            }
        }
    }
    if ($record.FairValue -ne (Text-Decimal $reviewOutput.Base[$record.ID])) { throw 'Printed Compare value differs.' }
    $reviewWeightTotal += $p
    $reviewFullWeighted += $p*$reviewOutput.Base[$record.ID]
    $reviewPrintedWeighted += $p*[decimal]$record.FairValue
}
if ([math]::Abs($reviewWeightTotal-[decimal]1) -gt [decimal]0.000000001) { throw 'Printed probabilities do not add to one.' }
if ((Text-Decimal $reviewFullWeighted) -ne (Text-Decimal $reviewPrintedWeighted)) {
    throw 'Printed and unrounded weighted values diverge to the cent.'
}
Check-Number $reviewFullWeighted $final.Weighted 'final weighted value'

$reviewCompareExpected = @('C9/B','C9/D','C10/B','C10/D','C10/F')
if ((($reviewPrintedCompareLog | ForEach-Object { "$($_.Finding)/$($_.ID)" }) -join ',') -ne ($reviewCompareExpected -join ',')) {
    throw 'Compare condition change log is incomplete.'
}
foreach ($row in $reviewPrintedCompareLog) {
    $wanted = $reviewDisplayed | Where-Object ID -eq $row.ID
    if ($row.BeforeP -ne $wanted.Probability -or $row.AfterP -ne $wanted.Probability -or
        $row.BeforeV -ne $wanted.FairValue -or $row.AfterV -ne $wanted.FairValue) {
        throw 'An applied Compare condition alters the printed numeric bridge.'
    }
}

$reviewJSONRows = foreach ($record in $reviewDisplayed) {
    $encoded = ConvertTo-Json -InputObject $record.Name -Compress
    '  {"name": '+$encoded+', "probability": '+$record.Probability+', "fair_value": '+$record.FairValue+'}'
}
$reviewJSON = "[`n"+($reviewJSONRows -join ",`n")+"`n]"
$reviewParsed = ConvertFrom-Json -InputObject $reviewJSON
if ($reviewParsed.Count -ne $reviewDisplayed.Count) { throw 'JSON row count differs.' }
for ($i=0; $i -lt $reviewParsed.Count; $i++) {
    $actual = $reviewParsed[$i]
    $wanted = $reviewDisplayed[$i]
    if (($actual.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $actual.name -ne $wanted.Name -or (Text-Decimal ([decimal]$actual.probability)) -ne $wanted.Probability -or
        (Text-Decimal ([decimal]$actual.fair_value)) -ne $wanted.FairValue) { throw 'JSON and outcome table disagree.' }
}

"Rebuilt $($reviewDriverRows.Count) annual revenue rows, checked $reviewBalanceCount base and sensitivity operating balance sheets, all seven values, all scenario sensitivities, and the earlier logs."
"Probability sum $reviewWeightTotal. Weighted from unrounded values $reviewFullWeighted. Weighted from displayed values $reviewPrintedWeighted, or $(Text-Decimal $reviewPrintedWeighted) to the cent."
$reviewJSON
