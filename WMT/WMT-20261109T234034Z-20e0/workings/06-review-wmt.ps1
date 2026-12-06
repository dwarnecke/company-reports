# Walmart Inc. (WMT) review-stage independent recomputation
# Valuation date: 2026-11-09. Monetary amounts are USD millions unless noted.
# The model-stage driver arrays are imported, but the forecast, timing,
# discounting, terminal-value, partition and JSON checks are reimplemented here.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Review-Abs([decimal]$x) {
    if ($x -lt 0) { return -$x }
    return $x
}

function Review-Growth([decimal]$transaction, [decimal]$ticket, [decimal]$footprintFx) {
    return (([decimal]1 + $transaction) * ([decimal]1 + $ticket) * ([decimal]1 + $footprintFx)) - [decimal]1
}

function Review-DiscountFactors([decimal]$rate) {
    $answer = @()
    [decimal]$factor = 1
    1..10 | ForEach-Object {
        $factor = $factor * ([decimal]1 + $rate)
        $answer += ([decimal]1 / $factor)
    }
    return ,$answer
}

function Review-RoundCent([decimal]$x) {
    return [math]::Round($x, 2, [MidpointRounding]::AwayFromZero)
}

[decimal]$known = [decimal]1.50 + [decimal]2.25
if ($known -ne [decimal]3.75) { throw 'Decimal arithmetic test failed.' }

# Import only the disclosed driver arrays, capital inputs and original model
# results. Capturing output prevents the earlier report from printing here.
$modelStageOutput = . (Join-Path $PSScriptRoot '03-model-wmt.ps1')

function Build-ReviewModel(
    $a,
    [bool]$correctPeriodOne,
    [decimal]$reviewExcessAssets
) {
    $rows = @()
    [decimal]$usSales = $openingSegmentSales.US
    [decimal]$intlSales = $openingSegmentSales.Intl
    [decimal]$samSales = $openingSegmentSales.Sam
    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNwc
    [decimal]$netPpe = $openingNetPpe
    [decimal]$otherNoa = $openingOtherNetOperatingAssets
    [decimal]$priorSales = $openingSales
    [decimal]$priorOi = $openingNormalizedOi
    [decimal]$pvExplicit = 0
    $dfs = Review-DiscountFactors $r

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$usGrowth = Review-Growth $a.USTxn[$i] $a.USTicket[$i] $a.USFoot[$i]
        [decimal]$intlGrowth = Review-Growth $a.IntlTxn[$i] $a.IntlTicket[$i] $a.IntlFoot[$i]
        [decimal]$samGrowth = Review-Growth $a.SamTxn[$i] $a.SamTicket[$i] $a.SamFoot[$i]

        [decimal]$nextUs = $usSales * ([decimal]1 + $usGrowth)
        [decimal]$nextIntl = $intlSales * ([decimal]1 + $intlGrowth)
        [decimal]$nextSam = $samSales * ([decimal]1 + $samGrowth)

        if ($correctPeriodOne -and $i -eq 0) {
            # November 10, 2026 through January 31, 2027 is 83 days. The
            # remaining nine days are the November 1-9, 2027 stub.
            [decimal]$rawTotal = $nextUs + $nextIntl + $nextSam
            [decimal]$outcomeFactor = $rawTotal / $openingSales
            [decimal]$currentQ4Remainder = $impliedFy27Q4Sales * ([decimal]83 / [decimal]92)
            [decimal]$nextYearBase = [decimal]175684 + [decimal]186100 + $q3GuideSalesMid +
                ($impliedFy27Q4Sales * ([decimal]9 / [decimal]92))
            [decimal]$periodOneSales = $currentQ4Remainder + ($nextYearBase * $outcomeFactor)
            [decimal]$scale = $periodOneSales / $rawTotal
            $nextUs = $nextUs * $scale
            $nextIntl = $nextIntl * $scale
            $nextSam = $nextSam * $scale
        }

        $usSales = $nextUs
        $intlSales = $nextIntl
        $samSales = $nextSam
        [decimal]$sales = $usSales + $intlSales + $samSales
        [decimal]$salesGrowth = ($sales / $priorSales) - [decimal]1
        [decimal]$oi = ($usSales * $a.USMargin[$i]) + ($intlSales * $a.IntlMargin[$i]) +
            ($samSales * $a.SamMargin[$i]) - ($sales * $a.CorpDrag[$i])
        [decimal]$oiGrowth = ($oi / $priorOi) - [decimal]1
        [decimal]$interest = $debt * $debtRate[$i]
        [decimal]$pretax = $oi - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $a.TaxPct[$i] } else { [decimal]0 }
        [decimal]$nci = $sales * $a.NCIPct[$i]
        [decimal]$netIncome = $pretax - $tax - $nci
        [decimal]$da = $sales * $a.DAPct[$i]
        [decimal]$capex = $sales * $a.CapexPct[$i]
        [decimal]$wcInvestment = $sales * $a.WCPct[$i]
        [decimal]$otherReinvestment = 0
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCashPreBorrow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        [decimal]$ownerCash = $ownerCashPreBorrow + $netBorrowing
        [decimal]$pv = $ownerCash * $dfs[$i]
        $pvExplicit = $pvExplicit + $pv

        $nwc = $nwc + $wcInvestment
        $netPpe = $netPpe + $capex - $da
        $otherNoa = $otherNoa + $otherReinvestment
        [decimal]$investedCapital = $openingOperatingCash + $nwc + $netPpe + $otherNoa
        $debt = $debt + $netBorrowing
        [decimal]$commonCapital = $investedCapital - $debt

        $rows += [pscustomobject]@{
            Period = $i + 1
            Sales = $sales
            SalesGrowth = $salesGrowth
            OI = $oi
            OIGrowth = $oiGrowth
            OIMargin = $oi / $sales
            OILeverage = ($oiGrowth -gt $salesGrowth)
            Interest = $interest
            Pretax = $pretax
            Tax = $tax
            TaxRate = $a.TaxPct[$i]
            NCI = $nci
            NetIncome = $netIncome
            DA = $da
            Capex = $capex
            WC = $wcInvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCashPreBorrow = $ownerCashPreBorrow
            OwnerCashPreBorrowMargin = $ownerCashPreBorrow / $sales
            OwnerCash = $ownerCash
            DF = $dfs[$i]
            PV = $pv
            OperatingCash = $openingOperatingCash
            NWC = $nwc
            NetPPE = $netPpe
            OtherNOA = $otherNoa
            InvestedCapital = $investedCapital
            Debt = $debt
            CommonCapital = $commonCapital
            PlatformGapBps = $a.PlatformGapBps[$i]
            PlatformContributionPct = $a.PlatformContributionPct[$i]
            AutomationNetSavingsPct = $a.AutomationNetSavingsPct[$i]
        }
        $priorSales = $sales
        $priorOi = $oi
    }

    $last = $rows[9]
    [decimal]$terminalSales = $last.Sales * ([decimal]1 + $a.G)
    [decimal]$terminalOi = $terminalSales * $last.OIMargin
    [decimal]$terminalInterest = $last.Debt * $debtRate[9]
    [decimal]$terminalPretax = $terminalOi - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $last.TaxRate } else { [decimal]0 }
    [decimal]$terminalNci = $terminalSales * ($last.NCI / $last.Sales)
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax - $terminalNci
    [decimal]$terminalDa = $terminalSales * ($last.DA / $last.Sales)
    [decimal]$terminalCapex = $terminalSales * ($last.Capex / $last.Sales)
    [decimal]$terminalWc = $terminalSales * ($last.WC / $last.Sales)
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc
    [decimal]$terminalNetBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex -
        $terminalWc + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($r - $a.G)
    [decimal]$pvTerminal = $terminalValue * $dfs[9]
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $reviewExcessAssets

    return [pscustomobject]@{
        Rows = $rows
        PVExplicit = $pvExplicit
        TerminalSales = $terminalSales
        TerminalOI = $terminalOi
        TerminalNetIncome = $terminalNetIncome
        TerminalDA = $terminalDa
        TerminalCapex = $terminalCapex
        TerminalWC = $terminalWc
        TerminalNetInvestment = $terminalNetInvestment
        TerminalNetBorrowing = $terminalNetBorrowing
        TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue
        PVTerminal = $pvTerminal
        ExcessAssets = $reviewExcessAssets
        EquityValue = $equityValue
        PerShare = $equityValue / $shares
    }
}

function Test-ReviewPartition($model) {
    $platformRaw = @()
    $platformConfirmed = @()
    $automationRaw = @()
    $automationConfirmed = @()
    $impairmentRaw = @()
    $impairmentConfirmed = @()

    foreach ($row in $model.Rows) {
        $platformRaw += (($row.PlatformGapBps -ge 0) -and
            ($row.PlatformContributionPct -gt 0) -and $row.OILeverage -and
            ($row.OwnerCashPreBorrowMargin -ge [decimal]0.016))
        $automationRaw += (($row.AutomationNetSavingsPct -gt 0) -and
            $row.OILeverage -and ($row.OwnerCashPreBorrowMargin -ge [decimal]0.015))
        $impairmentRaw += (($row.OwnerCashPreBorrowMargin -le [decimal]0.007) -and
            ($row.OIMargin -le [decimal]0.035))
    }

    for ($i = 0; $i -lt 10; $i++) {
        $platformConfirmed += (($i -ge 1) -and $platformRaw[$i] -and $platformRaw[$i - 1])
        $automationConfirmed += (($i -ge 6) -and $automationRaw[$i] -and
            $automationRaw[$i - 1] -and -not $platformConfirmed[$i])
        $impairmentConfirmed += (($i -ge 5) -and $impairmentRaw[$i] -and
            $impairmentRaw[$i - 1] -and -not $platformConfirmed[$i] -and
            -not $automationConfirmed[$i])
    }

    return [pscustomobject]@{
        O1Count = @($platformConfirmed | Where-Object { $_ }).Count
        O2Count = @($automationConfirmed | Where-Object { $_ }).Count
        O4Count = @($impairmentConfirmed | Where-Object { $_ }).Count
        O1Last = [bool]$platformConfirmed[9]
        O2Last = [bool]$automationConfirmed[9]
        O4Last = [bool]$impairmentConfirmed[9]
    }
}

# Recompute all four operating outcomes as originally modeled, with R2 timing,
# and with the post-R3 gross investment addition. O5 is recomputed separately.
$originalReview = [ordered]@{}
$timingReview = [ordered]@{}
$finalReview = [ordered]@{}
$partitionReview = [ordered]@{}
foreach ($a in $operatingOutcomes) {
    $originalReview[$a.ID] = Build-ReviewModel $a $false ([decimal]0)
    $timingReview[$a.ID] = Build-ReviewModel $a $true ([decimal]0)
    $finalReview[$a.ID] = Build-ReviewModel $a $true ([decimal]4867)
    $partitionReview[$a.ID] = Test-ReviewPartition $finalReview[$a.ID]
}

# R3's gross disclosed investment amount: Level 1 equity + Level 2 equity +
# Level 3 debt. This arithmetic confirms the amount, not whether gross fair
# value is the correct value attributable to common shareholders.
[decimal]$levelOneEquity = 860
[decimal]$levelTwoEquity = 2781
[decimal]$levelThreeDebt = 1226
[decimal]$grossInvestments = $levelOneEquity + $levelTwoEquity + $levelThreeDebt
if ($grossInvestments -ne [decimal]4867) { throw 'Investment total failed.' }

# Recompute the old O5 unfloored contribution and the R5 removal. The reported
# value remains at the limited-liability floor of zero.
$o5DfsReview = Review-DiscountFactors $r
$oldO5Flows = @([decimal]-5000,[decimal]-10000,[decimal]-15000,[decimal]0,[decimal]0,
    [decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
[decimal]$oldO5Equity = 0
for ($i = 0; $i -lt 10; $i++) {
    $oldO5Equity = $oldO5Equity + ($oldO5Flows[$i] * $o5DfsReview[$i])
}
[decimal]$oldO5UnflooredPerShare = $oldO5Equity / $shares
[decimal]$finalO5UnflooredPerShare = 0
[decimal]$finalO5PerShare = 0

$publishedExact = [ordered]@{
    O1 = [decimal]46.844871118
    O2 = [decimal]38.536919821
    O3 = [decimal]29.884446076
    O4 = [decimal]10.354939052
    O5 = [decimal]0
}

$probability = [ordered]@{
    O1 = [decimal]0.350
    O2 = [decimal]0.240
    O3 = [decimal]0.310
    O4 = [decimal]0.095
    O5 = [decimal]0.005
}

$name = [ordered]@{
    O1 = 'Platform compounding'
    O2 = 'Automation payoff'
    O3 = 'Retail resilience'
    O4 = 'Price-cost squeeze'
    O5 = 'Funding failure'
}

$description = [ordered]@{
    O1 = 'Advertising, marketplace, fulfillment, data and membership scale with delivery density until fully loaded digital transactions are at least as profitable as store shopping.'
    O2 = 'Platform economics do not pass O1, but automation savings in freight, inventory placement and fulfillment exceed depreciation, maintenance and implementation costs.'
    O3 = 'Neither transformation earns a decisive return, but procurement and distribution advantages preserve a large, low-margin omnichannel retailer.'
    O4 = 'Low-price traffic persists while fulfillment, labor, claims, depreciation, regulation and competition prevent adequate returns on elevated reinvestment.'
    O5 = 'A compound operational, legal, regulatory, cyber or financing shock causes default, coercive exchange, restructuring or liquidation.'
}

[decimal]$probabilitySum = 0
[decimal]$weightedExact = 0
[decimal]$weightedDisplayedInputs = 0
$table = @()
foreach ($id in @('O1','O2','O3','O4','O5')) {
    [decimal]$recomputed = if ($id -eq 'O5') { $finalO5PerShare } else { $finalReview[$id].PerShare }
    if ((Review-Abs ($recomputed - $publishedExact[$id])) -gt [decimal]0.000000001) {
        throw "Published exact value failed to reproduce for $id."
    }
    [decimal]$displayValue = Review-RoundCent $recomputed
    $probabilitySum = $probabilitySum + $probability[$id]
    $weightedExact = $weightedExact + ($probability[$id] * $recomputed)
    $weightedDisplayedInputs = $weightedDisplayedInputs + ($probability[$id] * $displayValue)
    $table += [pscustomobject]@{
        ID = $id
        Name = $name[$id]
        Description = $description[$id]
        Probability = $probability[$id]
        ExactValue = $recomputed
        FairValue = $displayValue
    }
}

if ((Review-Abs ($probabilitySum - [decimal]1)) -gt [decimal]0.000000001) {
    throw 'Final probabilities do not sum to one.'
}
if ((Review-RoundCent $weightedExact) -ne [decimal]35.89) {
    throw 'Exact weighted value does not round to $35.89.'
}
if ((Review-RoundCent $weightedDisplayedInputs) -ne [decimal]35.89) {
    throw 'Displayed table values do not reproduce $35.89.'
}

# Validate each applied numerical change and the post-change table coverage.
$changeLog = @(
    [pscustomobject]@{ Finding='R2'; ID='O1'; Before=$originalReview.O1.PerShare; After=$timingReview.O1.PerShare },
    [pscustomobject]@{ Finding='R2'; ID='O2'; Before=$originalReview.O2.PerShare; After=$timingReview.O2.PerShare },
    [pscustomobject]@{ Finding='R2'; ID='O3'; Before=$originalReview.O3.PerShare; After=$timingReview.O3.PerShare },
    [pscustomobject]@{ Finding='R2'; ID='O4'; Before=$originalReview.O4.PerShare; After=$timingReview.O4.PerShare },
    [pscustomobject]@{ Finding='R3'; ID='O1'; Before=$timingReview.O1.PerShare; After=$finalReview.O1.PerShare },
    [pscustomobject]@{ Finding='R3'; ID='O2'; Before=$timingReview.O2.PerShare; After=$finalReview.O2.PerShare },
    [pscustomobject]@{ Finding='R3'; ID='O3'; Before=$timingReview.O3.PerShare; After=$finalReview.O3.PerShare },
    [pscustomobject]@{ Finding='R3'; ID='O4'; Before=$timingReview.O4.PerShare; After=$finalReview.O4.PerShare },
    [pscustomobject]@{ Finding='R5'; ID='O5'; Before=$oldO5UnflooredPerShare; After=$finalO5UnflooredPerShare },
    [pscustomobject]@{ Finding='C6'; ID='O1'; Before=$finalReview.O1.PerShare; After=$finalReview.O1.PerShare },
    [pscustomobject]@{ Finding='C6'; ID='O3'; Before=$finalReview.O3.PerShare; After=$finalReview.O3.PerShare }
)

foreach ($id in @('O1','O2','O3','O4','O5')) {
    if (@($changeLog | Where-Object { $_.ID -eq $id }).Count -eq 0) {
        throw "Changed outcome $id is missing from the change log."
    }
}

# R2 should have the displayed effects recorded by Refute; R3 should be the
# same per-share gross-asset increment for every operating outcome.
$expectedR2 = [ordered]@{ O1=[decimal]0.12; O2=[decimal]0.15; O3=[decimal]0.19; O4=[decimal]0.12 }
foreach ($id in @('O1','O2','O3','O4')) {
    $row = $changeLog | Where-Object { $_.Finding -eq 'R2' -and $_.ID -eq $id }
    if ((Review-RoundCent ($row.After - $row.Before)) -ne $expectedR2[$id]) {
        throw "R2 effect failed for $id."
    }
    $assetRow = $changeLog | Where-Object { $_.Finding -eq 'R3' -and $_.ID -eq $id }
    if ((Review-Abs (($assetRow.After - $assetRow.Before) - ($grossInvestments / $shares))) -gt [decimal]0.000000001) {
        throw "R3 effect failed for $id."
    }
}

# Validate that every modeled representative path reaches its named operating
# branch under the ordered tests.
if (-not $partitionReview.O1.O1Last) { throw 'O1 schedule does not pass O1 at P10.' }
if ($partitionReview.O2.O1Last -or -not $partitionReview.O2.O2Last) { throw 'O2 schedule partition test failed.' }
if ($partitionReview.O3.O1Last -or $partitionReview.O3.O2Last -or $partitionReview.O3.O4Last) { throw 'O3 residual schedule partition test failed.' }
if ($partitionReview.O4.O1Last -or $partitionReview.O4.O2Last -or -not $partitionReview.O4.O4Last) { throw 'O4 schedule partition test failed.' }

# Exhaust all Boolean test combinations. Ordered assignment always returns one
# and only one outcome, so the rule remains exclusive and exhaustive.
$assignmentChecks = @()
foreach ($funding in @($false,$true)) {
    foreach ($platform in @($false,$true)) {
        foreach ($automation in @($false,$true)) {
            foreach ($impairment in @($false,$true)) {
                $assigned = if ($funding) { 'O5' }
                    elseif ($platform) { 'O1' }
                    elseif ($automation) { 'O2' }
                    elseif ($impairment) { 'O4' }
                    else { 'O3' }
                $assignmentChecks += [pscustomobject]@{
                    Funding=$funding; Platform=$platform; Automation=$automation
                    Impairment=$impairment; Assigned=$assigned
                }
            }
        }
    }
}
if ($assignmentChecks.Count -ne 16 -or @($assignmentChecks | Where-Object { [string]::IsNullOrEmpty($_.Assigned) }).Count -ne 0) {
    throw 'Partition coverage check failed.'
}

# Construct the runner's exact final JSON from the same table objects, parse it
# back, and test uniqueness, number types and table agreement.
$jsonObjects = @()
foreach ($row in $table) {
    $jsonObjects += [ordered]@{
        id = $row.ID
        name = $row.Name
        description = $row.Description
        probability = $row.Probability
        fair_value = $row.FairValue
    }
}
$jsonText = ConvertTo-Json -InputObject $jsonObjects -Depth 4 -Compress
$parsedJson = $jsonText | ConvertFrom-Json
if (@($parsedJson).Count -ne $table.Count) { throw 'JSON outcome count mismatch.' }
if (@($parsedJson.id | Sort-Object -Unique).Count -ne $table.Count) { throw 'JSON IDs are not unique.' }
for ($i = 0; $i -lt $table.Count; $i++) {
    $j = $parsedJson[$i]
    $t = $table[$i]
    if (($j.id -ne $t.ID) -or ($j.name -ne $t.Name) -or ($j.description -ne $t.Description)) {
        throw "JSON text field mismatch at index $i."
    }
    if (($j.probability -isnot [ValueType]) -or ($j.fair_value -isnot [ValueType])) {
        throw "JSON numeric field parsed as nonnumeric at index $i."
    }
    if (([decimal]$j.probability -ne $t.Probability) -or ([decimal]$j.fair_value -ne $t.FairValue)) {
        throw "JSON numeric mismatch at index $i."
    }
}

'DECIMAL TEST'
'1.50 + 2.25 = {0:N2}' -f $known
''
'RECOMPUTED CHANGED OUTCOMES'
'ID | original exact | after R2 exact | after R3/final exact | published exact | residual'
foreach ($id in @('O1','O2','O3','O4')) {
    '{0} | {1:N12} | {2:N12} | {3:N12} | {4:N12} | {5:N12}' -f $id,
        $originalReview[$id].PerShare,$timingReview[$id].PerShare,$finalReview[$id].PerShare,
        $publishedExact[$id],($finalReview[$id].PerShare-$publishedExact[$id])
}
'O5 old unfloored {0:N12}; final unfloored {1:N12}; final reported {2:N12}' -f $oldO5UnflooredPerShare,$finalO5UnflooredPerShare,$finalO5PerShare
''
'R2 PERIOD-1 AND R3 ASSET CHECKS'
'ID | corrected P1 sales | R2/share | R3/share'
foreach ($id in @('O1','O2','O3','O4')) {
    '{0} | {1:N6} | {2:N12} | {3:N12}' -f $id,$timingReview[$id].Rows[0].Sales,
        ($timingReview[$id].PerShare-$originalReview[$id].PerShare),
        ($finalReview[$id].PerShare-$timingReview[$id].PerShare)
}
'Investment sum: {0:N0} + {1:N0} + {2:N0} = {3:N0}; per share {4:N12}' -f $levelOneEquity,$levelTwoEquity,$levelThreeDebt,$grossInvestments,($grossInvestments/$shares)
''
'DCF COMPONENTS'
'ID | PV explicit | PV terminal | excess assets | equity value | per share'
foreach ($id in @('O1','O2','O3','O4')) {
    $m = $finalReview[$id]
    '{0} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N12}' -f $id,$m.PVExplicit,$m.PVTerminal,$m.ExcessAssets,$m.EquityValue,$m.PerShare
}
''
'PARTITION CHECKS'
'ID | O1 pass count/last | O2 pass count/last | O4 pass count/last'
foreach ($id in @('O1','O2','O3','O4')) {
    $p = $partitionReview[$id]
    '{0} | {1}/{2} | {3}/{4} | {5}/{6}' -f $id,$p.O1Count,[int]$p.O1Last,$p.O2Count,[int]$p.O2Last,$p.O4Count,[int]$p.O4Last
}
'Ordered Boolean combinations assigned exactly once: {0}' -f $assignmentChecks.Count
''
'FINAL TABLE AND JSON CHECKS'
'Probability sum {0:N12}; weighted exact {1:N12}; weighted from displayed values {2:N12}; displayed weighted {3:N2}' -f $probabilitySum,$weightedExact,$weightedDisplayedInputs,(Review-RoundCent $weightedExact)
'Unique JSON IDs {0}; JSON objects {1}; JSON parsed and matched: yes' -f @($parsedJson.id | Sort-Object -Unique).Count,@($parsedJson).Count
'JSON: {0}' -f $jsonText
