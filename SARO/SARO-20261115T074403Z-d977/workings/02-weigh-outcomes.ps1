# StandardAero (SARO) weigh-stage outcome sizing
# All monetary inputs are USD millions. Percent inputs are percentages of revenue.
# The outcome anchors are research judgments for the later model stage, not forecasts or fair values.

$ErrorActionPreference = 'Stop'

# Required decimal arithmetic smoke test.
$arithmeticTest = (([decimal]100 + [decimal]20) / [decimal]2)
if ($arithmeticTest -ne [decimal]60) { throw 'Decimal arithmetic smoke test failed.' }

# Research-stage TTM baseline through 2026-09-30.
$baselineRevenue = [decimal]6384.019
$baselineOwnerCashPreFinancing = [decimal]112.209
$baselineNetBorrowing = [decimal]134.616
$baselineOwnerCashAfterBorrowing = [decimal]246.825

# Q3 2026 call disclosure on the $180 million OEM-license expansion.
# Management said the new engine variants should contribute about $25 million
# of earnings next year, rising to about $30 million, at normal Engine Services margins.
$licenseFee = [decimal]180
$licenseEarningsNextYear = [decimal]25
$licenseEarningsRunRate = [decimal]30
$normalEngineMarginProxyPct = [decimal]14

# Owner cash = normalized net income common + D&A - capex - working-capital
# investment - other reinvestment + net borrowing.
# A negative NetBorrowingPct represents debt repayment.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Platform flywheel'; Probability=[decimal]0.28; Year=2031; Revenue=[decimal]9500; NetIncomePct=[decimal]7.8; DAPct=[decimal]2.7; CapexPct=[decimal]1.7; WCPct=[decimal]1.5; OtherReinvestmentPct=[decimal]0.7; NetBorrowingPct=[decimal]-0.7 },
    [pscustomobject]@{ ID='O1'; Name='Platform flywheel'; Probability=[decimal]0.28; Year=2036; Revenue=[decimal]13000; NetIncomePct=[decimal]8.5; DAPct=[decimal]2.3; CapexPct=[decimal]1.5; WCPct=[decimal]1.0; OtherReinvestmentPct=[decimal]0.5; NetBorrowingPct=[decimal]-0.8 },

    [pscustomobject]@{ ID='O2'; Name='Diversified conversion'; Probability=[decimal]0.40; Year=2031; Revenue=[decimal]8500; NetIncomePct=[decimal]6.8; DAPct=[decimal]2.8; CapexPct=[decimal]1.6; WCPct=[decimal]1.8; OtherReinvestmentPct=[decimal]0.8; NetBorrowingPct=[decimal]-0.4 },
    [pscustomobject]@{ ID='O2'; Name='Diversified conversion'; Probability=[decimal]0.40; Year=2036; Revenue=[decimal]10500; NetIncomePct=[decimal]7.2; DAPct=[decimal]2.5; CapexPct=[decimal]1.5; WCPct=[decimal]1.4; OtherReinvestmentPct=[decimal]0.6; NetBorrowingPct=[decimal]-0.5 },

    [pscustomobject]@{ ID='O3'; Name='Reinvestment treadmill'; Probability=[decimal]0.21; Year=2031; Revenue=[decimal]8800; NetIncomePct=[decimal]6.5; DAPct=[decimal]2.9; CapexPct=[decimal]1.8; WCPct=[decimal]2.5; OtherReinvestmentPct=[decimal]1.7; NetBorrowingPct=[decimal]0.6 },
    [pscustomobject]@{ ID='O3'; Name='Reinvestment treadmill'; Probability=[decimal]0.21; Year=2036; Revenue=[decimal]11000; NetIncomePct=[decimal]6.8; DAPct=[decimal]2.7; CapexPct=[decimal]1.7; WCPct=[decimal]2.2; OtherReinvestmentPct=[decimal]1.4; NetBorrowingPct=[decimal]0.3 },

    [pscustomobject]@{ ID='O4'; Name='OEM squeeze'; Probability=[decimal]0.09; Year=2031; Revenue=[decimal]6200; NetIncomePct=[decimal]3.0; DAPct=[decimal]3.2; CapexPct=[decimal]1.4; WCPct=[decimal]1.5; OtherReinvestmentPct=[decimal]0.8; NetBorrowingPct=[decimal]0.5 },
    [pscustomobject]@{ ID='O4'; Name='OEM squeeze'; Probability=[decimal]0.09; Year=2036; Revenue=[decimal]6800; NetIncomePct=[decimal]3.5; DAPct=[decimal]3.0; CapexPct=[decimal]1.4; WCPct=[decimal]1.2; OtherReinvestmentPct=[decimal]0.6; NetBorrowingPct=[decimal]0.0 },

    [pscustomobject]@{ ID='O5'; Name='Debt restructuring'; Probability=[decimal]0.02; Year=2031; Revenue=[decimal]5200; NetIncomePct=[decimal]-4.0; DAPct=[decimal]3.2; CapexPct=[decimal]0.8; WCPct=[decimal]-1.0; OtherReinvestmentPct=[decimal]0.2; NetBorrowingPct=[decimal]0.0 }
)

$probabilitySum = ($outcomes | Group-Object ID | ForEach-Object { $_.Group[0].Probability } | Measure-Object -Sum).Sum
if ([math]::Abs([double]($probabilitySum - [decimal]1.0)) -gt 0.000000001) {
    throw "Outcome probabilities do not sum to 1. Sum=$probabilitySum"
}

$results = foreach ($row in $outcomes) {
    $preFinancingMarginPct = $row.NetIncomePct + $row.DAPct - $row.CapexPct - $row.WCPct - $row.OtherReinvestmentPct
    $ownerCashMarginPct = $preFinancingMarginPct + $row.NetBorrowingPct
    [pscustomobject]@{
        ID = $row.ID
        Name = $row.Name
        Probability = $row.Probability
        Year = $row.Year
        Revenue = $row.Revenue
        NetIncomePct = $row.NetIncomePct
        DAPct = $row.DAPct
        CapexPct = $row.CapexPct
        WCInvestmentPct = $row.WCPct
        OtherReinvestmentPct = $row.OtherReinvestmentPct
        PreFinancingOwnerCashMarginPct = $preFinancingMarginPct
        NetBorrowingPct = $row.NetBorrowingPct
        OwnerCashMarginPct = $ownerCashMarginPct
        OwnerCash = $row.Revenue * $ownerCashMarginPct / [decimal]100
    }
}

Write-Output ("Arithmetic test: (100 + 20) / 2 = {0:N3}" -f $arithmeticTest)
Write-Output ("Probability sum: {0:N9}" -f $probabilitySum)
Write-Output ("Baseline TTM pre-financing owner-cash margin: {0:N3}%" -f ($baselineOwnerCashPreFinancing / $baselineRevenue * [decimal]100))
Write-Output ("Baseline TTM after-borrowing owner-cash margin: {0:N3}%" -f ($baselineOwnerCashAfterBorrowing / $baselineRevenue * [decimal]100))
Write-Output ("Baseline TTM net borrowing: {0:N3}; margin: {1:N3}%" -f $baselineNetBorrowing, ($baselineNetBorrowing / $baselineRevenue * [decimal]100))
Write-Output ("License disclosed earnings yield on fee: next-year {0:N3}%; run-rate {1:N3}%" -f ($licenseEarningsNextYear / $licenseFee * [decimal]100), ($licenseEarningsRunRate / $licenseFee * [decimal]100))
Write-Output ("License implied revenue at a {0:N1}% Engine-margin proxy: next-year {1:N3}; run-rate {2:N3}" -f $normalEngineMarginProxyPct, ($licenseEarningsNextYear / ($normalEngineMarginProxyPct / [decimal]100)), ($licenseEarningsRunRate / ($normalEngineMarginProxyPct / [decimal]100)))
Write-Output ''
$results | Format-Table ID,Name,Probability,Year,Revenue,NetIncomePct,DAPct,CapexPct,WCInvestmentPct,OtherReinvestmentPct,PreFinancingOwnerCashMarginPct,NetBorrowingPct,OwnerCashMarginPct,OwnerCash -AutoSize
