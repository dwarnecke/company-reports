$ErrorActionPreference = 'Stop'

# Fiserv (FISV) Stage Review. Currency is USD millions except per-share data.
# This script independently rebuilds the changed outcome values from the Model
# drivers and values the corrected terminal cash flows analytically rather than
# using Refute's 500-period numerical roll-forward.

[decimal]$reviewKnown = ([decimal]7 + [decimal]5) / [decimal]4
if ($reviewKnown -ne [decimal]3) { throw 'Decimal arithmetic test failed.' }

# Load only Model inputs and outcome configurations, suppressing their output.
$modelInputPath = Join-Path $PSScriptRoot '03-model-fisv-dcf.ps1'
$modelInputLines = Get-Content -LiteralPath $modelInputPath
$modelInputNoise = Invoke-Expression (($modelInputLines[0..182]) -join [Environment]::NewLine)

function Get-ReviewDiscountFactor {
    param([decimal]$Rate, [int]$Period)
    [decimal]$factor = 1
    foreach ($unused in 1..$Period) { $factor *= ([decimal]1 + $Rate) }
    return [decimal]1 / $factor
}

function Assert-ReviewClose {
    param([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label)
    [decimal]$difference = $Actual - $Expected
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt $Tolerance) {
        throw ("{0}: actual {1}; expected {2}; difference {3}" -f $Label,$Actual,$Expected,$difference)
    }
}

function Get-ReviewOutcome {
    param([pscustomobject]$Config, [decimal]$FinancingShare)

    [decimal]$merchantRevenue = 0
    [decimal]$financialRevenue = 0
    [decimal]$corporateRevenue = 0
    [decimal]$priorRevenue = 20799
    [decimal]$ordinaryNwc = $valuationOpeningOrdinaryNwc
    [decimal]$ownerAdvance = $valuationOpeningOwnerAdvance
    [decimal]$longOther = $valuationOpeningLongOther
    [decimal]$debt = $valuationOpeningDebt
    [decimal]$explicitPv = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        if ($Config.Id -eq 'E5' -and $period -ge 3) { break }

        if ($period -eq 1) {
            [decimal]$remaining2026 = [decimal]53 / [decimal]92
            [decimal]$throughNov2027 = [decimal]'0.75' + ([decimal]39 / [decimal]368)
            [decimal]$merchant2027 = ([decimal]2521 * [decimal]4) * ([decimal]1 + $Config.MVolume[$i] + $Config.MPrice[$i])
            [decimal]$financial2027 = ([decimal]2331 * [decimal]4) * ([decimal]1 + $Config.FVolume[$i] + $Config.FPrice[$i] - $Config.Attrition[$i])
            [decimal]$corporate2027 = ([decimal]344 * [decimal]4) * ([decimal]1 + $Config.CorpGrowth[$i])
            $merchantRevenue = ([decimal]2550 * $remaining2026) + ($merchant2027 * $throughNov2027)
            $financialRevenue = ([decimal]2360 * $remaining2026) + ($financial2027 * $throughNov2027)
            $corporateRevenue = ([decimal]344 * $remaining2026) + ($corporate2027 * $throughNov2027)
        } else {
            $merchantRevenue *= ([decimal]1 + $Config.MVolume[$i] + $Config.MPrice[$i])
            $financialRevenue *= ([decimal]1 + $Config.FVolume[$i] + $Config.FPrice[$i] - $Config.Attrition[$i])
            $corporateRevenue *= ([decimal]1 + $Config.CorpGrowth[$i])
        }

        [decimal]$revenue = $merchantRevenue + $financialRevenue + $corporateRevenue
        [decimal]$openingIc = $ordinaryNwc + $ownerAdvance + $longOther
        [decimal]$openingDebt = $debt
        [decimal]$fundingCost = ($ownerAdvance * $advanceFundingToOwnerRatio) * $advanceFundingCostRate
        [decimal]$operatingIncome = ($merchantRevenue * $Config.MMargin[$i]) + ($financialRevenue * $Config.FMargin[$i]) - (($merchantRevenue + $financialRevenue) * $Config.CorpBurden[$i]) - $fundingCost
        [decimal]$pretax = $operatingIncome - ($debt * $Config.DebtRate[$i])
        [decimal]$tax = $(if ($pretax -gt 0) { $pretax * $Config.TaxRate[$i] } else { 0 })
        [decimal]$netIncome = $pretax - $tax - ($revenue * [decimal]'0.0004')
        [decimal]$da = $revenue * $Config.DARatio[$i]
        [decimal]$capex = $revenue * $Config.CapexRatio[$i]
        [decimal]$wc = $revenue * $Config.WCRatio[$i]
        [decimal]$advanceInvestment = $revenue * $Config.AdvanceRatio[$i]
        [decimal]$remediation = $revenue * $Config.RemediationRatio[$i]
        [decimal]$netInvestment = $capex - $da + $wc + $advanceInvestment + $remediation
        [decimal]$netBorrowing = $FinancingShare * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $advanceInvestment - $remediation + $netBorrowing

        $ordinaryNwc += $wc
        $ownerAdvance += $advanceInvestment
        $longOther += ($capex - $da + $remediation)
        $debt += $netBorrowing
        [decimal]$endingIc = $ordinaryNwc + $ownerAdvance + $longOther
        [decimal]$operatingEquity = $endingIc - $debt
        $explicitPv += $ownerCash * (Get-ReviewDiscountFactor -Rate $r -Period $period)

        Assert-ReviewClose -Actual ($endingIc-$openingIc) -Expected $netInvestment -Tolerance ([decimal]'0.0000000001') -Label "$($Config.Id) P$period IC roll"
        Assert-ReviewClose -Actual ($debt-$openingDebt) -Expected $netBorrowing -Tolerance ([decimal]'0.0000000001') -Label "$($Config.Id) P$period debt roll"
        Assert-ReviewClose -Actual ($debt+$operatingEquity) -Expected $endingIc -Tolerance ([decimal]'0.0000000001') -Label "$($Config.Id) P$period balance"

        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; RevenueGrowth=(($revenue/$priorRevenue)-[decimal]1)
            MRevenue=$merchantRevenue; FRevenue=$financialRevenue; CRevenue=$corporateRevenue
            OperatingIncome=$operatingIncome; NetIncome=$netIncome; DA=$da; Capex=$capex; WC=$wc
            AdvanceInvestment=$advanceInvestment; Remediation=$remediation; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OrdinaryNwc=$ordinaryNwc
            OwnerAdvance=$ownerAdvance; LongOther=$longOther; Debt=$debt; InvestedCapital=$endingIc
            Attrition=$Config.Attrition[$i]; CloverGrowth=$Config.CloverGrowth[$i]
            AgentShare=$Config.AgentShare[$i]; StableShare=$Config.StableShare[$i]
            EmbeddedShare=$Config.EmbeddedShare[$i]; CumulativeErosion=$Config.CumulativeErosion[$i]
        }
        $priorRevenue = $revenue
    }

    if ($Config.Id -eq 'E5') {
        [decimal]$unfloored = $explicitPv + $excessAssets
        return [pscustomobject]@{
            Id=$Config.Id; Rows=$rows; ExplicitPv=$explicitPv; TerminalPv=[decimal]0
            Unfloored=$unfloored; Equity=$(if($unfloored -gt 0){$unfloored}else{[decimal]0})
            Value=[decimal]0; P11OwnerCash=[decimal]0; TailAtP10=[decimal]0
        }
    }

    # Exact analytical value of the infinite terminal sequence. Revenue-driven
    # flows grow at g. Advance and debt balances accumulate geometric flows,
    # creating both a revenue-proportional and a level component in owner cash.
    $last = $rows[-1]
    [decimal]$g = $Config.TerminalGrowth
    [decimal]$terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    [int]$j = 9
    [decimal]$baseMargin = (($last.MRevenue*$Config.MMargin[$j]) + ($last.FRevenue*$Config.FMargin[$j]) - (($last.MRevenue+$last.FRevenue)*$Config.CorpBurden[$j])) / $last.Revenue
    [decimal]$advanceRatio = $Config.AdvanceRatio[$j]
    [decimal]$netInvestmentRatio = $Config.CapexRatio[$j] - $Config.DARatio[$j] + $Config.WCRatio[$j] + $Config.AdvanceRatio[$j] + $Config.RemediationRatio[$j]
    [decimal]$fundingRateOnOwnerAdvance = $advanceFundingToOwnerRatio * $advanceFundingCostRate
    [decimal]$debtRate = $Config.DebtRate[$j]
    [decimal]$terminalPretaxP11 = ($terminalRevenue*$baseMargin) - ($last.OwnerAdvance*$fundingRateOnOwnerAdvance) - ($last.Debt*$debtRate)
    [decimal]$afterTaxFactor = $(if($terminalPretaxP11 -gt 0){[decimal]1-$Config.TaxRate[$j]}else{[decimal]1})
    [decimal]$p11NetIncome = ($terminalPretaxP11*$afterTaxFactor) - ($terminalRevenue*[decimal]'0.0004')
    [decimal]$p11OwnerCash = $p11NetIncome - (([decimal]1-$FinancingShare)*$netInvestmentRatio*$terminalRevenue)

    if ($g -gt 0) {
        [decimal]$advanceLevel = $last.OwnerAdvance - (($advanceRatio*$terminalRevenue)/$g)
        [decimal]$debtLevel = $last.Debt - (($FinancingShare*$netInvestmentRatio*$terminalRevenue)/$g)
        [decimal]$pretaxRevenueCoefficient = $baseMargin - (($fundingRateOnOwnerAdvance*$advanceRatio)/$g) - (($debtRate*$FinancingShare*$netInvestmentRatio)/$g)
        [decimal]$pretaxLevel = -($fundingRateOnOwnerAdvance*$advanceLevel) - ($debtRate*$debtLevel)
        [decimal]$ownerCashRevenueCoefficient = ($afterTaxFactor*$pretaxRevenueCoefficient) - [decimal]'0.0004' - (([decimal]1-$FinancingShare)*$netInvestmentRatio)
        [decimal]$ownerCashLevel = $afterTaxFactor*$pretaxLevel
        [decimal]$tailAtP10 = ($ownerCashRevenueCoefficient*$terminalRevenue/($r-$g)) + ($ownerCashLevel/$r)
    } else {
        [decimal]$annualBalanceCostIncrease = ($fundingRateOnOwnerAdvance*$advanceRatio*$terminalRevenue) + ($debtRate*$FinancingShare*$netInvestmentRatio*$terminalRevenue)
        [decimal]$ownerCashAnnualDecline = $afterTaxFactor*$annualBalanceCostIncrease
        [decimal]$tailAtP10 = ($p11OwnerCash/$r) - ($ownerCashAnnualDecline/($r*$r))
    }

    # Confirm the analytical expression hands off exactly to direct P11 cash.
    if ($g -gt 0) {
        [decimal]$analyticalP11 = ($ownerCashRevenueCoefficient*$terminalRevenue) + $ownerCashLevel
        Assert-ReviewClose -Actual $analyticalP11 -Expected $p11OwnerCash -Tolerance ([decimal]'0.00000001') -Label "$($Config.Id) analytical P11"
    }

    [decimal]$terminalPv = $tailAtP10 * (Get-ReviewDiscountFactor -Rate $r -Period 10)
    [decimal]$equity = $explicitPv + $terminalPv + $excessAssets
    [decimal]$unflooredEquity = $equity
    if ($equity -lt 0) { $equity = 0 }
    return [pscustomobject]@{
        Id=$Config.Id; Rows=$rows; ExplicitPv=$explicitPv; TerminalPv=$terminalPv
        TailAtP10=$tailAtP10; P11OwnerCash=$p11OwnerCash; Unfloored=$unflooredEquity
        Equity=$equity; Value=$equity/$shares
    }
}

# Rebuild central and zero-borrow schedules independently.
$reviewResults = @()
$reviewZeroBorrow = @()
foreach ($config in $outcomes) {
    $reviewResults += Get-ReviewOutcome -Config $config -FinancingShare $L
    $reviewZeroBorrow += Get-ReviewOutcome -Config $config -FinancingShare ([decimal]0)
}

# Import Refute results only after the independent rebuild, then compare them.
$refuteNoise = . (Join-Path $PSScriptRoot '04-refute-independent-dcf.ps1')
$reportedRounded = [ordered]@{E1=[decimal]'178.29';E2=[decimal]'130.93';E3=[decimal]'82.63';E4=[decimal]'7.22';E5=[decimal]'0.00'}
$reportedR1Effects = [ordered]@{E1=[decimal]'-0.92';E2=[decimal]'-1.50';E3=[decimal]'-0.18';E4=[decimal]'-0.40';E5=[decimal]'0.00'}
$reviewComparison = @()
foreach ($reviewResult in $reviewResults) {
    $refuteResult = $auditResults | Where-Object {$_.Id -eq $reviewResult.Id}
    Assert-ReviewClose -Actual $reviewResult.Value -Expected $refuteResult.CorrectedValue -Tolerance ([decimal]'0.000001') -Label "$($reviewResult.Id) analytical vs Refute"
    [decimal]$rounded = [decimal]::Round($reviewResult.Value,2,[MidpointRounding]::AwayFromZero)
    Assert-ReviewClose -Actual $rounded -Expected $reportedRounded[$reviewResult.Id] -Tolerance ([decimal]0) -Label "$($reviewResult.Id) rounded table"
    [decimal]$r1Effect = $reviewResult.Value-$refuteResult.OriginalValue
    [decimal]$roundedR1Effect = [decimal]::Round($r1Effect,2,[MidpointRounding]::AwayFromZero)
    Assert-ReviewClose -Actual $roundedR1Effect -Expected $reportedR1Effects[$reviewResult.Id] -Tolerance ([decimal]0) -Label "$($reviewResult.Id) R1 effect"
    $reviewComparison += [pscustomobject]@{
        Id=$reviewResult.Id; ExplicitPv=$reviewResult.ExplicitPv; TerminalPv=$reviewResult.TerminalPv
        Equity=$reviewResult.Equity; Value=$reviewResult.Value; Rounded=$rounded
        OriginalValue=$refuteResult.OriginalValue; R1Effect=$r1Effect
        RefuteValue=$refuteResult.CorrectedValue; Difference=$reviewResult.Value-$refuteResult.CorrectedValue
    }
}

$zeroBorrowComparison = @()
$reportedR2Effects = [ordered]@{E1=[decimal]'3.66';E2=[decimal]'1.06';E3=[decimal]'0.36';E4=[decimal]'-3.24';E5=[decimal]'0.00'}
foreach ($zeroResult in $reviewZeroBorrow) {
    $refuteZero = $zeroBorrowResults[$zeroResult.Id]
    Assert-ReviewClose -Actual $zeroResult.Value -Expected $refuteZero.CorrectedValue -Tolerance ([decimal]'0.000001') -Label "$($zeroResult.Id) zero borrow"
    [decimal]$r2Effect = $zeroResult.Value-$reportedNoBorrow[$zeroResult.Id]
    [decimal]$roundedR2Effect = [decimal]::Round($r2Effect,2,[MidpointRounding]::AwayFromZero)
    Assert-ReviewClose -Actual $roundedR2Effect -Expected $reportedR2Effects[$zeroResult.Id] -Tolerance ([decimal]0) -Label "$($zeroResult.Id) R2 effect"
    $zeroBorrowComparison += [pscustomobject]@{
        Id=$zeroResult.Id; OriginalValue=$reportedNoBorrow[$zeroResult.Id]
        CorrectedValue=$zeroResult.Value; Effect=$r2Effect
    }
}

# Recompute the TTM baseline and R3 normalization from recorded filing inputs.
[decimal]$reviewTtmRevenue = [decimal]21193 + [decimal]15515 - [decimal]15909
[decimal]$reviewTtmNetIncome = [decimal]3480 - [decimal]4743 - [decimal]2669
[decimal]$reviewTtmDa = [decimal]3207 + [decimal]2554 - [decimal]2392
[decimal]$reviewTtmCapex = [decimal]1763 + [decimal]1438 - [decimal]1321
[decimal]$reviewTtmWc = -([decimal]-22 + [decimal]-968 - [decimal]-720)
[decimal]$reviewTtmNetBorrowing = [decimal]2179 + [decimal]-2066 - [decimal]3570
[decimal]$reviewTtmOwnerCash = $reviewTtmNetIncome + $reviewTtmDa - $reviewTtmCapex - $reviewTtmWc + $reviewTtmNetBorrowing
[decimal]$reviewInvestmentGainsAfterTax = ([decimal]74 + [decimal]51) - [decimal]30
[decimal]$reviewDispositionCorrection = ([decimal]194 - [decimal]191) * ([decimal]1-[decimal]'0.21')
[decimal]$reviewNormalizedNi = [decimal]'2228.26' - $reviewInvestmentGainsAfterTax - $reviewDispositionCorrection
[decimal]$reviewNormalizedOwnerCashPre = $reviewNormalizedNi + $reviewTtmDa - $reviewTtmCapex - $reviewTtmWc
[decimal]$reviewNormalizationBp = (($reviewNormalizedOwnerCashPre - [decimal]'3447.26')/$reviewTtmRevenue)*[decimal]10000
Assert-ReviewClose -Actual $reviewNormalizedOwnerCashPre -Expected ([decimal]'3349.89') -Tolerance ([decimal]'0.0000001') -Label 'R3 normalized owner cash'

# Final table, weighted value, and partition checks.
[decimal]$probabilityTotal = 0
[decimal]$weightedBeforeR1 = 0
[decimal]$weightedUnrounded = 0
[decimal]$weightedRoundedTable = 0
$seenIds = @{}
foreach ($result in $reviewComparison) {
    if ($seenIds.ContainsKey($result.Id)) { throw "Duplicate outcome ID $($result.Id)" }
    $seenIds[$result.Id] = $true
    [decimal]$probability = $probabilities[$result.Id]
    $probabilityTotal += $probability
    $weightedBeforeR1 += $probability*$result.OriginalValue
    $weightedUnrounded += $probability*$result.Value
    $weightedRoundedTable += $probability*$result.Rounded
}
Assert-ReviewClose -Actual $probabilityTotal -Expected ([decimal]1) -Tolerance ([decimal]'0.000000001') -Label 'probability total'
[decimal]$weightedToCent = [decimal]::Round($weightedUnrounded,2,[MidpointRounding]::AwayFromZero)
[decimal]$weightedTableToCent = [decimal]::Round($weightedRoundedTable,2,[MidpointRounding]::AwayFromZero)
Assert-ReviewClose -Actual $weightedTableToCent -Expected $weightedToCent -Tolerance ([decimal]0) -Label 'weighted rounded table'

# Representative-path assignment under the ordered E5 -> E1 -> E2 -> E4 -> E3 rule.
$partitionAssignments = @{}
foreach ($config in $outcomes) {
    $result = $reviewResults | Where-Object {$_.Id -eq $config.Id}
    if ($config.Id -eq 'E5') { $partitionAssignments[$config.Id] = 'E5'; continue }
    $p8=$result.Rows[7]; $p9=$result.Rows[8]; $p10=$result.Rows[9]
    [int]$families=@($p10.AgentShare,$p10.StableShare,$p10.EmbeddedShare).Where({$_ -ge [decimal]'0.02'}).Count
    [bool]$testE1=$families -ge 2 -and ($p10.AgentShare+$p10.StableShare+$p10.EmbeddedShare) -ge [decimal]'0.10' -and $config.EmergingRepeat -and $p8.RevenueGrowth -ge [decimal]'0.05' -and $p9.RevenueGrowth -ge [decimal]'0.05' -and $p10.RevenueGrowth -ge [decimal]'0.05'
    [bool]$testE2=$p9.Attrition -le [decimal]'0.009' -and $p10.Attrition -le [decimal]'0.009' -and (($p9.FRevenue/$p8.FRevenue)-[decimal]1) -ge [decimal]'0.02' -and (($p10.FRevenue/$p9.FRevenue)-[decimal]1) -ge [decimal]'0.02' -and $p9.CloverGrowth -ge [decimal]'0.10' -and $p10.CloverGrowth -ge [decimal]'0.10'
    [bool]$testE4=(($p8.Attrition -ge [decimal]'0.015' -and $p9.Attrition -ge [decimal]'0.015' -and $p10.Attrition -ge [decimal]'0.015') -or $p10.CumulativeErosion -ge [decimal]'0.10') -and $p9.RevenueGrowth -le [decimal]'-0.02' -and $p10.RevenueGrowth -le [decimal]'-0.02' -and $config.Unrecovered
    $partitionAssignments[$config.Id]=$(if($testE1){'E1'}elseif($testE2 -and -not $testE4){'E2'}elseif($testE4){'E4'}else{'E3'})
    if ($partitionAssignments[$config.Id] -ne $config.Id) { throw "$($config.Id) partition assignment failed" }
}

# Build, parse, and validate the exact final JSON artifact.
$descriptions = [ordered]@{
    E1='At least two emerging product families become repeat, material revenue businesses and use Fiserv''s installed distribution and integration to establish retained demand.'
    E2='Core service repair, named client wins, Clover monetization and platform modernization restore broad-based growth without emerging products becoming a separate material business.'
    E3='Switching costs, networks and scale retain the installed base, but service repair, cross-selling and new products achieve only partial success.'
    E4='Service failures, legacy-platform exits, pricing conflict, alliance losses or competitor substitution progressively overcome part of customer captivity without causing a financing restructuring.'
    E5='Operating deterioration or an external shock causes default, covenant-driven distress, a distressed exchange, court restructuring or an equivalent permanent financing failure.'
}
$names = [ordered]@{E1='Ecosystem breakout';E2='Integrated renewal';E3='Processing utility';E4='Client erosion';E5='Financial restructuring'}
$jsonObjects = @()
foreach ($id in @('E1','E2','E3','E4','E5')) {
    $valueRow = $reviewComparison | Where-Object {$_.Id -eq $id}
    $jsonObjects += [ordered]@{
        id=$id
        name=$names[$id]
        description=$descriptions[$id]
        probability=[decimal]$probabilities[$id]
        fair_value=[decimal]$valueRow.Rounded
    }
}
$finalJson = $jsonObjects | ConvertTo-Json -Depth 4
$parsedJson = $finalJson | ConvertFrom-Json
if ($parsedJson.Count -ne 5) { throw 'JSON outcome count failed.' }
if (($parsedJson.id | Sort-Object -Unique).Count -ne 5) { throw 'JSON IDs are not unique.' }
[decimal]$jsonProbability = 0
foreach ($entry in $parsedJson) {
    if ($entry.probability -is [string] -or $entry.fair_value -is [string]) { throw "JSON numeric type failed for $($entry.id)" }
    $jsonProbability += [decimal]$entry.probability
    $tableRow = $reviewComparison | Where-Object {$_.Id -eq $entry.id}
    Assert-ReviewClose -Actual ([decimal]$entry.probability) -Expected $probabilities[$entry.id] -Tolerance ([decimal]0) -Label "$($entry.id) JSON probability"
    Assert-ReviewClose -Actual ([decimal]$entry.fair_value) -Expected $tableRow.Rounded -Tolerance ([decimal]0) -Label "$($entry.id) JSON fair value"
}
Assert-ReviewClose -Actual $jsonProbability -Expected ([decimal]1) -Tolerance ([decimal]'0.000000001') -Label 'JSON probability total'

Write-Output ('DECIMAL_TEST={0}' -f $reviewKnown)
Write-Output ('BASELINE revenue={0}; NI={1}; DA={2}; capex={3}; WC={4}; netBorrowing={5}; ownerCash={6}' -f $reviewTtmRevenue,$reviewTtmNetIncome,$reviewTtmDa,$reviewTtmCapex,$reviewTtmWc,$reviewTtmNetBorrowing,$reviewTtmOwnerCash)
Write-Output ('NORMALIZATION investmentGainsAfterTax={0}; dispositionCorrection={1}; normalizedNI={2}; normalizedOCFpre={3}; effectBp={4}' -f $reviewInvestmentGainsAfterTax,$reviewDispositionCorrection,$reviewNormalizedNi,$reviewNormalizedOwnerCashPre,$reviewNormalizationBp)
Write-Output 'OUTCOME|EXPLICIT_PV|ANALYTIC_TERMINAL_PV|EQUITY|ANALYTIC_VALUE|REFUTE_VALUE|DIFFERENCE|R1_EFFECT|ROUNDED'
foreach ($row in $reviewComparison) { Write-Output ('{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}' -f $row.Id,$row.ExplicitPv,$row.TerminalPv,$row.Equity,$row.Value,$row.RefuteValue,$row.Difference,$row.R1Effect,$row.Rounded) }
Write-Output 'ZERO_BORROW|ORIGINAL|CORRECTED|EFFECT'
foreach ($row in $zeroBorrowComparison) { Write-Output ('{0}|{1}|{2}|{3}' -f $row.Id,$row.OriginalValue,$row.CorrectedValue,$row.Effect) }
Write-Output ('FINAL probability={0}; weightedBeforeR1={1}; weightedUnrounded={2}; weightedR1Effect={3}; weightedRoundedInputs={4}; weightedToCent={5}; weightedTableToCent={6}' -f $probabilityTotal,$weightedBeforeR1,$weightedUnrounded,($weightedUnrounded-$weightedBeforeR1),$weightedRoundedTable,$weightedToCent,$weightedTableToCent)
Write-Output ('PARTITION {0}' -f (($partitionAssignments.GetEnumerator() | Sort-Object Name | ForEach-Object {"$($_.Name)=$($_.Value)"}) -join ';'))
Write-Output 'JSON_BEGIN'
Write-Output $finalJson
Write-Output 'JSON_END'
