# CoreWeave weigh-stage outcome checks
# All bridge inputs are percentages of revenue and are judgmental stabilized
# outcome anchors for the later model stage, not DCF schedules or fair values.

[decimal]$test = [decimal]1 + [decimal]2
if ($test -ne [decimal]3) { throw "Decimal arithmetic test failed" }

$outcomes = @(
    [pscustomobject]@{
        Id = 'O1'; Name = 'Scarcity flywheel'; Probability = [decimal]0.27
        NetIncome = [decimal]18; DandA = [decimal]22; Capex = [decimal]20
        WcInvestment = [decimal]0; OtherReinvestment = [decimal]1; NetBorrowing = [decimal]-2
        MarginLow = [decimal]12; MarginHigh = [decimal]20
    },
    [pscustomobject]@{
        Id = 'O2'; Name = 'Contracted buildout'; Probability = [decimal]0.38
        NetIncome = [decimal]10; DandA = [decimal]28; Capex = [decimal]27
        WcInvestment = [decimal]0; OtherReinvestment = [decimal]1; NetBorrowing = [decimal]-2
        MarginLow = [decimal]4; MarginHigh = [decimal]12
    },
    [pscustomobject]@{
        Id = 'O3'; Name = 'Delivery impairment'; Probability = [decimal]0.12
        NetIncome = [decimal]-6; DandA = [decimal]35; Capex = [decimal]38
        WcInvestment = [decimal]3; OtherReinvestment = [decimal]1; NetBorrowing = [decimal]7
        MarginLow = [decimal]-12; MarginHigh = [decimal]0
    },
    [pscustomobject]@{
        Id = 'O4'; Name = 'Demand reset'; Probability = [decimal]0.14
        NetIncome = [decimal]-4; DandA = [decimal]28; Capex = [decimal]24
        WcInvestment = [decimal]1; OtherReinvestment = [decimal]0; NetBorrowing = [decimal]-4
        MarginLow = [decimal]-10; MarginHigh = [decimal]2
    },
    [pscustomobject]@{
        Id = 'O5'; Name = 'Capital restructuring'; Probability = [decimal]0.09
        NetIncome = $null; DandA = $null; Capex = $null
        WcInvestment = $null; OtherReinvestment = $null; NetBorrowing = $null
        MarginLow = $null; MarginHigh = $null
    }
)

[decimal]$probabilitySum = 0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ($probabilitySum -ne [decimal]1) { throw "Probabilities do not sum exactly to one: $probabilitySum" }

Write-Output "DECIMAL TEST: 1 + 2 = $test"
Write-Output "OUTCOME PROBABILITIES"
foreach ($outcome in $outcomes) {
    Write-Output ("{0} {1}: {2:P0}" -f $outcome.Id,$outcome.Name,$outcome.Probability)
}
Write-Output "Probability sum: $probabilitySum"

Write-Output "STABILIZED OWNER-CASH MARGIN ANCHORS"
foreach ($outcome in $outcomes | Where-Object { $null -ne $_.NetIncome }) {
    # Required bridge: normalized NI + D&A - capex - WC investment - other
    # identified reinvestment + net borrowing.
    [decimal]$ownerCashMargin = $outcome.NetIncome + $outcome.DandA - $outcome.Capex - $outcome.WcInvestment - $outcome.OtherReinvestment + $outcome.NetBorrowing
    Write-Output ("{0}: {1} + {2} - {3} - {4} - {5} + ({6}) = {7}% (range {8}% to {9}%)" -f `
        $outcome.Id,$outcome.NetIncome,$outcome.DandA,$outcome.Capex,$outcome.WcInvestment,$outcome.OtherReinvestment,$outcome.NetBorrowing,$ownerCashMargin,$outcome.MarginLow,$outcome.MarginHigh)
    if ($ownerCashMargin -lt $outcome.MarginLow -or $ownerCashMargin -gt $outcome.MarginHigh) {
        throw "Owner-cash anchor for $($outcome.Id) is outside stated range"
    }
}

# Research-stage TTM reference, to prevent accidental loss of sign convention.
[decimal]$ttmRevenue = 9886
[decimal]$ttmOwnerCashBeforeBorrowing = -23635
[decimal]$ttmNetBorrowing = 23377
[decimal]$ttmOwnerCashAfterBorrowing = $ttmOwnerCashBeforeBorrowing + $ttmNetBorrowing
[decimal]$ttmBeforeMargin = ($ttmOwnerCashBeforeBorrowing / $ttmRevenue) * 100
[decimal]$ttmAfterMargin = ($ttmOwnerCashAfterBorrowing / $ttmRevenue) * 100
Write-Output ("TTM reference: before-borrowing owner-cash margin={0:N1}%; after-borrowing margin={1:N1}%" -f $ttmBeforeMargin,$ttmAfterMargin)
