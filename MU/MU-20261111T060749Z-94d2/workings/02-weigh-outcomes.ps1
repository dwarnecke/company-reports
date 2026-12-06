# Micron Technology (MU) weigh-stage consistency calculations
# Dollar ratios are proportions of revenue; growth and probabilities are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }
Write-Output "Known decimal test: 2 + 3 = $known"

# Audited FY2026 baseline from Micron's 2026 Form 10-K (USD millions).
$baseline = [pscustomobject]@{
    Revenue=[decimal]133188
    NetIncome=[decimal]84969
    DA=[decimal]9503
    Capex=[decimal]30712
    WCInvestment=[decimal]15375
    NetBorrowing=[decimal]-10043
}
$baselineOwnerCash = $baseline.NetIncome + $baseline.DA - $baseline.Capex - $baseline.WCInvestment + $baseline.NetBorrowing
$baselineOwnerCashMargin = $baselineOwnerCash / $baseline.Revenue
Write-Output ("FY2026 owner cash = {0}; margin = {1:P2}" -f $baselineOwnerCash, $baselineOwnerCashMargin)

# Unconditional subjective probabilities set from the evidence, not market prices.
$probabilities = [ordered]@{
    O1_PlatformLockIn      = [decimal]0.18
    O2_ContractedScarcity  = [decimal]0.30
    O3_ManagedReversion    = [decimal]0.38
    O4_CompetitiveErosion  = [decimal]0.12
    O5_SolvencyFailure     = [decimal]0.02
}
$probabilitySum = [decimal]0
$probabilities.GetEnumerator() | ForEach-Object { $probabilitySum += $_.Value }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities do not sum to one: $probabilitySum"
}
Write-Output "Probability sum = $probabilitySum"
$probabilities.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{Outcome=$_.Key; Probability=$_.Value}
} | Format-Table -AutoSize | Out-String | Write-Output

# Phase economics are midpoint judgments for the later model stage, not DCF schedules.
# Owner cash margin = NI margin + D&A margin - capex margin - WC investment margin + net borrowing margin.
$phases = @(
    [pscustomobject]@{ID='O1'; Period='P1';    RevenueGrowth=[decimal]0.95; NIMargin=[decimal]0.60; DA=[decimal]0.05; Capex=[decimal]0.21; WC=[decimal]0.06; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O1'; Period='P2-P3'; RevenueGrowth=[decimal]0.20; NIMargin=[decimal]0.50; DA=[decimal]0.06; Capex=[decimal]0.25; WC=[decimal]0.03; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O1'; Period='P4-P6'; RevenueGrowth=[decimal]0.12; NIMargin=[decimal]0.40; DA=[decimal]0.08; Capex=[decimal]0.24; WC=[decimal]0.02; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O1'; Period='P7-P10';RevenueGrowth=[decimal]0.08; NIMargin=[decimal]0.32; DA=[decimal]0.10; Capex=[decimal]0.22; WC=[decimal]0.02; NetBorrowing=[decimal]0.00},

    [pscustomobject]@{ID='O2'; Period='P1';    RevenueGrowth=[decimal]0.90; NIMargin=[decimal]0.60; DA=[decimal]0.05; Capex=[decimal]0.22; WC=[decimal]0.06; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O2'; Period='P2-P3'; RevenueGrowth=[decimal]0.12; NIMargin=[decimal]0.45; DA=[decimal]0.07; Capex=[decimal]0.27; WC=[decimal]0.03; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O2'; Period='P4-P6'; RevenueGrowth=[decimal]0.05; NIMargin=[decimal]0.30; DA=[decimal]0.09; Capex=[decimal]0.24; WC=[decimal]0.02; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O2'; Period='P7-P10';RevenueGrowth=[decimal]0.04; NIMargin=[decimal]0.25; DA=[decimal]0.10; Capex=[decimal]0.23; WC=[decimal]0.01; NetBorrowing=[decimal]0.00},

    [pscustomobject]@{ID='O3'; Period='P1';    RevenueGrowth=[decimal]0.80; NIMargin=[decimal]0.55; DA=[decimal]0.06; Capex=[decimal]0.24; WC=[decimal]0.06; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O3'; Period='P2';    RevenueGrowth=[decimal]0.05; NIMargin=[decimal]0.35; DA=[decimal]0.07; Capex=[decimal]0.28; WC=[decimal]0.02; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O3'; Period='P3-P4'; RevenueGrowth=[decimal]-0.25;NIMargin=[decimal]0.00; DA=[decimal]0.15; Capex=[decimal]0.25; WC=[decimal]-0.04;NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O3'; Period='P5-P6'; RevenueGrowth=[decimal]0.15; NIMargin=[decimal]0.20; DA=[decimal]0.12; Capex=[decimal]0.22; WC=[decimal]0.02; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O3'; Period='P7-P10';RevenueGrowth=[decimal]0.04; NIMargin=[decimal]0.18; DA=[decimal]0.11; Capex=[decimal]0.20; WC=[decimal]0.01; NetBorrowing=[decimal]0.00},

    [pscustomobject]@{ID='O4'; Period='P1';    RevenueGrowth=[decimal]0.65; NIMargin=[decimal]0.45; DA=[decimal]0.07; Capex=[decimal]0.26; WC=[decimal]0.07; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O4'; Period='P2-P3'; RevenueGrowth=[decimal]-0.25;NIMargin=[decimal]-0.05;DA=[decimal]0.15; Capex=[decimal]0.25; WC=[decimal]-0.03;NetBorrowing=[decimal]0.05},
    [pscustomobject]@{ID='O4'; Period='P4-P6'; RevenueGrowth=[decimal]0.00; NIMargin=[decimal]0.05; DA=[decimal]0.15; Capex=[decimal]0.20; WC=[decimal]0.00; NetBorrowing=[decimal]0.02},
    [pscustomobject]@{ID='O4'; Period='P7-P10';RevenueGrowth=[decimal]0.02; NIMargin=[decimal]0.10; DA=[decimal]0.13; Capex=[decimal]0.18; WC=[decimal]0.01; NetBorrowing=[decimal]0.00},

    [pscustomobject]@{ID='O5'; Period='P1';    RevenueGrowth=[decimal]0.50; NIMargin=[decimal]0.35; DA=[decimal]0.08; Capex=[decimal]0.30; WC=[decimal]0.05; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O5'; Period='Pre-filing P2-P3';RevenueGrowth=[decimal]-0.50;NIMargin=[decimal]-0.25;DA=[decimal]0.18;Capex=[decimal]0.30;WC=[decimal]-0.05;NetBorrowing=[decimal]0.10}
)

Write-Output 'Outcome phase economics and owner-cash margins'
$phases | ForEach-Object {
    $ownerCashMargin = $_.NIMargin + $_.DA - $_.Capex - $_.WC + $_.NetBorrowing
    [pscustomobject]@{
        ID=$_.ID
        Period=$_.Period
        RevenueGrowthPct=[math]::Round([double]($_.RevenueGrowth * 100),2)
        NIMarginPct=[math]::Round([double]($_.NIMargin * 100),2)
        DAPct=[math]::Round([double]($_.DA * 100),2)
        CapexPct=[math]::Round([double]($_.Capex * 100),2)
        WCPct=[math]::Round([double]($_.WC * 100),2)
        NetBorrowingPct=[math]::Round([double]($_.NetBorrowing * 100),2)
        OwnerCashMarginPct=[math]::Round([double]($ownerCashMargin * 100),2)
    }
} | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
