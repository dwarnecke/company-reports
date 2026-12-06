# Tesla weigh-stage probability and owner-cash-margin checks.
# Monetary forecasts are intentionally omitted; this stage defines mechanisms,
# probabilities and period-10 owner-cash-margin anchors only.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$smoke = [decimal]1 / [decimal]4
if ($smoke -ne [decimal]0.25) { throw "Decimal arithmetic smoke test failed" }
Write-Output "Decimal smoke test: 1 / 4 = $smoke"

$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Autonomous Network'; Probability=[decimal]0.30; NetIncome=[decimal]22.0; DA=[decimal]9.0; Capex=[decimal]14.0; WC=[decimal]1.0; Other=[decimal]1.0; NetBorrowing=[decimal]0.0; Low=[decimal]12.0; High=[decimal]20.0 }
    [pscustomobject]@{ ID='O2'; Name='Robotics Scale'; Probability=[decimal]0.08; NetIncome=[decimal]17.0; DA=[decimal]8.0; Capex=[decimal]12.0; WC=[decimal]1.0; Other=[decimal]1.0; NetBorrowing=[decimal]0.0; Low=[decimal]8.0; High=[decimal]15.0 }
    [pscustomobject]@{ ID='O3'; Name='Industrial Expansion'; Probability=[decimal]0.37; NetIncome=[decimal]9.0; DA=[decimal]7.0; Capex=[decimal]8.0; WC=[decimal]0.5; Other=[decimal]0.5; NetBorrowing=[decimal]0.0; Low=[decimal]5.0; High=[decimal]10.0 }
    [pscustomobject]@{ ID='O4'; Name='Energy Pivot'; Probability=[decimal]0.13; NetIncome=[decimal]7.0; DA=[decimal]7.0; Capex=[decimal]9.0; WC=[decimal]1.0; Other=[decimal]0.5; NetBorrowing=[decimal]0.5; Low=[decimal]2.0; High=[decimal]8.0 }
    [pscustomobject]@{ ID='O5'; Name='Capital Impairment'; Probability=[decimal]0.10; NetIncome=[decimal]1.0; DA=[decimal]7.0; Capex=[decimal]9.0; WC=[decimal]0.5; Other=[decimal]0.5; NetBorrowing=[decimal]1.0; Low=[decimal]-3.0; High=[decimal]2.0 }
    [pscustomobject]@{ ID='O6'; Name='Funding Failure'; Probability=[decimal]0.02; NetIncome=[decimal]-4.0; DA=[decimal]7.0; Capex=[decimal]10.0; WC=[decimal]0.5; Other=[decimal]0.5; NetBorrowing=[decimal]-1.0; Low=[decimal]-12.0; High=[decimal]-5.0 }
)

$probabilityTotal = ($outcomes | Measure-Object -Property Probability -Sum).Sum
if ([math]::Abs([double]($probabilityTotal - [decimal]1)) -gt 1e-9) {
    throw "Outcome probabilities do not sum to 1: $probabilityTotal"
}

Write-Output "`nOutcome probability check"
$outcomes | Select-Object ID,Name,Probability | Format-Table -AutoSize
Write-Output "Probability total = $probabilityTotal"

Write-Output "`nPeriod-10 owner-cash-margin anchors (% of revenue)"
$outcomes | ForEach-Object {
    $ownerMargin = $_.NetIncome + $_.DA - $_.Capex - $_.WC - $_.Other + $_.NetBorrowing
    [pscustomobject]@{
        ID=$_.ID
        NetIncome=$_.NetIncome
        PlusDA=$_.DA
        LessCapex=$_.Capex
        LessWCInvestment=$_.WC
        LessOtherReinvestment=$_.Other
        PlusNetBorrowing=$_.NetBorrowing
        OwnerCashMargin=$ownerMargin
        EvidenceBand="$($_.Low)% to $($_.High)%"
    }
} | Format-Table -AutoSize

# Research-stage TTM comparison: 155 / 103,570.
$ttmRevenue = [decimal]103570
Write-Output "`nResearch-stage TTM owner-cash bridge (% of revenue)"
[pscustomobject]@{
    NetIncome=[math]::Round([decimal]100 * [decimal]3218 / $ttmRevenue, 4)
    PlusDA=[math]::Round([decimal]100 * [decimal]6704 / $ttmRevenue, 4)
    LessCapex=[math]::Round([decimal]100 * [decimal]15407 / $ttmRevenue, 4)
    LessWCInvestment=[math]::Round([decimal]100 * [decimal]-4154 / $ttmRevenue, 4)
    LessOtherReinvestment=[decimal]0
    PlusNetBorrowing=[math]::Round([decimal]100 * [decimal]1486 / $ttmRevenue, 4)
    OwnerCashMargin=[math]::Round([decimal]100 * [decimal]155 / $ttmRevenue, 4)
} | Format-List
