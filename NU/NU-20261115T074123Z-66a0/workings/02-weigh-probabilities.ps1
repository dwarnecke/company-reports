# Nu Holdings weigh-stage checks
# Currency inputs are US$ millions unless stated otherwise.

$decimalTest = [decimal]'1.2' + [decimal]'3.4'
if ($decimalTest -ne [decimal]'4.6') { throw "Decimal arithmetic test failed." }

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

# Research-stage TTM baseline, twelve months ended September 30, 2026.
$ttmRevenue = [decimal]'20987.405'
$ttmNetIncomeCommon = [decimal]'3915.469'
$ttmDA = [decimal]'148.559'
$ttmCapex = [decimal]'407.335'

$preCapitalOwnerCash = $ttmNetIncomeCommon + $ttmDA - $ttmCapex
$preCapitalOwnerCashMargin = Pct $preCapitalOwnerCash $ttmRevenue

# Company Q3 2026 non-IFRS capital and credit disclosures, US$ billions.
$regulatoryRequirement = [decimal]'4.2'
$regulatedExcess = [decimal]'3.6'
$holdcoCashSecurities = [decimal]'2.1'
$netCredit = [decimal]'24.7'
$grossCreditPortfolio = [decimal]'41.6'
$capitalAvailableAboveRequirement = $regulatedExcess + $holdcoCashSecurities

# Unconditional subjective probabilities fixed only after candidate investigation.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Global platform'; Probability=[decimal]'0.08' },
    [pscustomobject]@{ ID='O2'; Name='LatAm replication'; Probability=[decimal]'0.27' },
    [pscustomobject]@{ ID='O3'; Name='Brazil compounder'; Probability=[decimal]'0.42' },
    [pscustomobject]@{ ID='O4'; Name='Credit retrenchment'; Probability=[decimal]'0.14' },
    [pscustomobject]@{ ID='O5'; Name='Competitive erosion'; Probability=[decimal]'0.08' },
    [pscustomobject]@{ ID='O6'; Name='Capital failure'; Probability=[decimal]'0.01' }
)
$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum
if ($probabilitySum -ne [decimal]'1.00') { throw "Probabilities do not sum to 1.00: $probabilitySum" }

# Owner-cash margin uses the policy bridge adapted for a bank:
# NI margin + D&A margin - capex margin - incremental required-equity retention
# + net parent borrowing margin. Net parent borrowing is zero in all solvent paths.
# The filed aggregate working-capital line is not used as an economic bank input.
$economics = @(
    [pscustomobject]@{ ID='O1'; Phase='Years 1-5'; NIMarginLow=17; NIMarginHigh=21; DAMargin=[decimal]'0.7'; CapexMargin=[decimal]'2.5'; CapitalRetentionLow=5; CapitalRetentionHigh=7 },
    [pscustomobject]@{ ID='O1'; Phase='Years 6-10'; NIMarginLow=21; NIMarginHigh=24; DAMargin=[decimal]'0.7'; CapexMargin=[decimal]'2.0'; CapitalRetentionLow=4; CapitalRetentionHigh=6 },
    [pscustomobject]@{ ID='O2'; Phase='Years 1-5'; NIMarginLow=19; NIMarginHigh=22; DAMargin=[decimal]'0.7'; CapexMargin=[decimal]'2.2'; CapitalRetentionLow=4; CapitalRetentionHigh=6 },
    [pscustomobject]@{ ID='O2'; Phase='Years 6-10'; NIMarginLow=20; NIMarginHigh=23; DAMargin=[decimal]'0.7'; CapexMargin=[decimal]'1.8'; CapitalRetentionLow=3; CapitalRetentionHigh=5 },
    [pscustomobject]@{ ID='O3'; Phase='Years 1-5'; NIMarginLow=17; NIMarginHigh=20; DAMargin=[decimal]'0.7'; CapexMargin=[decimal]'1.8'; CapitalRetentionLow=2; CapitalRetentionHigh=4 },
    [pscustomobject]@{ ID='O3'; Phase='Years 6-10'; NIMarginLow=17; NIMarginHigh=20; DAMargin=[decimal]'0.7'; CapexMargin=[decimal]'1.5'; CapitalRetentionLow=[decimal]'1.5'; CapitalRetentionHigh=3 },
    [pscustomobject]@{ ID='O4'; Phase='Years 1-3'; NIMarginLow=0; NIMarginHigh=8; DAMargin=[decimal]'0.7'; CapexMargin=[decimal]'1.5'; CapitalRetentionLow=0; CapitalRetentionHigh=1 },
    [pscustomobject]@{ ID='O4'; Phase='Years 4-10'; NIMarginLow=10; NIMarginHigh=15; DAMargin=[decimal]'0.7'; CapexMargin=[decimal]'1.5'; CapitalRetentionLow=1; CapitalRetentionHigh=2 },
    [pscustomobject]@{ ID='O5'; Phase='Years 1-5'; NIMarginLow=8; NIMarginHigh=14; DAMargin=[decimal]'0.7'; CapexMargin=[decimal]'1.8'; CapitalRetentionLow=1; CapitalRetentionHigh=3 },
    [pscustomobject]@{ ID='O5'; Phase='Years 6-10'; NIMarginLow=7; NIMarginHigh=12; DAMargin=[decimal]'0.7'; CapexMargin=[decimal]'1.5'; CapitalRetentionLow=[decimal]'0.5'; CapitalRetentionHigh=2 }
)

$economicsOutput = $economics | ForEach-Object {
    # The lowest owner-cash margin combines low NI with high capital retention.
    $ownerCashLow = [decimal]$_.NIMarginLow + $_.DAMargin - $_.CapexMargin - [decimal]$_.CapitalRetentionHigh
    # The highest owner-cash margin combines high NI with low capital retention.
    $ownerCashHigh = [decimal]$_.NIMarginHigh + $_.DAMargin - $_.CapexMargin - [decimal]$_.CapitalRetentionLow
    [pscustomobject]@{
        ID=$_.ID
        Phase=$_.Phase
        NIMarginRange=("{0}% to {1}%" -f $_.NIMarginLow,$_.NIMarginHigh)
        DAMargin=$_.DAMargin
        CapexMargin=$_.CapexMargin
        CapitalRetentionRange=("{0}% to {1}%" -f $_.CapitalRetentionLow,$_.CapitalRetentionHigh)
        OwnerCashMarginRange=("{0}% to {1}%" -f $ownerCashLow,$ownerCashHigh)
    }
}

"DECIMAL TEST: 1.2 + 3.4 = $decimalTest"
"TTM PRE-CAPITAL OWNER CASH (NI + D&A - capex; US`$mm)"
[pscustomobject]@{
    Revenue=$ttmRevenue
    NetIncomeCommon=$ttmNetIncomeCommon
    DA=$ttmDA
    Capex=$ttmCapex
    PreCapitalOwnerCash=$preCapitalOwnerCash
    PreCapitalOwnerCashMarginPct=[math]::Round([double]$preCapitalOwnerCashMargin,2)
} | Format-List

"CAPITAL BUFFER CHECKS (company non-IFRS inputs)"
[pscustomobject]@{
    RegulatoryRequirementToNetCreditPct=[math]::Round([double](Pct $regulatoryRequirement $netCredit),2)
    RegulatedExcessToGrossCreditPct=[math]::Round([double](Pct $regulatedExcess $grossCreditPortfolio),2)
    ExcessPlusHoldcoToGrossCreditPct=[math]::Round([double](Pct $capitalAvailableAboveRequirement $grossCreditPortfolio),2)
} | Format-List

"OUTCOME PROBABILITIES"
$outcomes | Format-Table -AutoSize
"Probability sum: $probabilitySum"

"OWNER-CASH MARGIN ASSUMPTION CHECKS"
$economicsOutput | Format-Table -AutoSize
