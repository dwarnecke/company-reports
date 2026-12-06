$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Stage 5 comparison inputs. USD millions except per-share data.
. .\04-refute-recompute.ps1 | Out-Null

[decimal]$ConsensusFy2026Revenue = 13474d
[decimal]$ConsensusFy2027Revenue = 13545d
[decimal]$ConsensusFy2028Revenue = 13989d
[decimal]$ConsensusFy2026AdjustedEps = 5.87d
[decimal]$ConsensusFy2027AdjustedEps = 5.41d
[decimal]$ConsensusFy2028AdjustedEps = 5.94d
[decimal]$PeriodFy2026Weight = 37d / 365d
[decimal]$PeriodFy2027Weight = 328d / 365d

# FinanceCharts' dated 15 May 2026 automated DCF conventions.
[decimal]$FinanceChartsDiscountRate = 0.07d
[decimal]$FinanceChartsExplicitGrowth = 0.03d
[int]$FinanceChartsGrowthYears = 10
[decimal]$FinanceChartsExitMultiple = 14.57d
[decimal]$FinanceChartsStartingFcfPerShare = 3.86d
[decimal]$FinanceChartsPublishedFairValue = 69.89d

function Assert-Close([string]$Label, [decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance) {
    [decimal]$difference = $Actual - $Expected
    if ($difference -lt 0d) { $difference = -$difference }
    if ($difference -gt $Tolerance) { throw "$Label failed: actual=$Actual expected=$Expected" }
}

# Small known check: two end-year cash flows of 1 at 10%.
[decimal]$KnownPv = (1d / 1.1d) + (1d / 1.1d / 1.1d)
Assert-Close 'Known two-cash-flow PV' $KnownPv 1.7355371900826446280991735537d 0.0000000000000000000000000001d

function Rebase-Annual([decimal]$FirstFiscal, [decimal]$SecondFiscal) {
    return ($FirstFiscal * $PeriodFy2026Weight) + ($SecondFiscal * $PeriodFy2027Weight)
}

$Consensus = @(
    [pscustomobject]@{
        Period = 1
        Revenue = Rebase-Annual $ConsensusFy2026Revenue $ConsensusFy2027Revenue
        Eps = Rebase-Annual $ConsensusFy2026AdjustedEps $ConsensusFy2027AdjustedEps
    },
    [pscustomobject]@{
        Period = 2
        Revenue = Rebase-Annual $ConsensusFy2027Revenue $ConsensusFy2028Revenue
        Eps = Rebase-Annual $ConsensusFy2027AdjustedEps $ConsensusFy2028AdjustedEps
    }
)
foreach ($row in $Consensus) { $row | Add-Member -NotePropertyName NetIncome -NotePropertyValue ($row.Eps * $Shares) }

$ProbabilityWeighted = @()
$ProbabilityWeightedAdjusted = @()
$MostLikely = @()
foreach ($periodIndex in 0..1) {
    [decimal]$weightedRevenue = 0d
    [decimal]$weightedNetIncome = 0d
    [decimal]$weightedAdjustedNetIncome = 0d
    foreach ($config in $Configs) {
        $modeledRow = $FinalResults[$config.Id].Rows[$periodIndex]
        $weightedRevenue += $config.Probability * $modeledRow.Revenue
        $weightedNetIncome += $config.Probability * $modeledRow.NetIncome
        $weightedAdjustedNetIncome += $config.Probability * ($modeledRow.NetIncome + $modeledRow.PurchaseAccountingAmortization)
    }
    # O5 is a recovery-only outcome. Its operating forecast is not modeled, so
    # the unconditional operational comparison assigns its 5% state zero.
    $ProbabilityWeighted += [pscustomobject]@{
        Period = $periodIndex + 1
        Revenue = $weightedRevenue
        NetIncome = $weightedNetIncome
        Eps = $weightedNetIncome / $Shares
    }
    $ProbabilityWeightedAdjusted += [pscustomobject]@{
        Period = $periodIndex + 1
        Revenue = $weightedRevenue
        NetIncome = $weightedAdjustedNetIncome
        Eps = $weightedAdjustedNetIncome / $Shares
    }
    $o2Row = $FinalResults['O2'].Rows[$periodIndex]
    $MostLikely += [pscustomobject]@{
        Period = $periodIndex + 1
        Revenue = $o2Row.Revenue
        NetIncome = $o2Row.NetIncome
        Eps = $o2Row.NetIncome / $Shares
        PurchaseAccountingAmortization = $o2Row.PurchaseAccountingAmortization
        NetMargin = $o2Row.NetIncome / $o2Row.Revenue
        ComparableAdjustedNetIncome = $o2Row.NetIncome + $o2Row.PurchaseAccountingAmortization
        ComparableAdjustedEps = ($o2Row.NetIncome + $o2Row.PurchaseAccountingAmortization) / $Shares
    }
}

$Gaps = @()
foreach ($periodIndex in 0..1) {
    $consensusRow = $Consensus[$periodIndex]
    $o2 = $MostLikely[$periodIndex]
    [decimal]$gap = $consensusRow.NetIncome - $o2.NetIncome
    # FIS adjusted earnings exclude purchase-accounting amortization. The
    # corrected model's cash tax is already charged on pretax earnings before
    # that amortization, so adding the modeled amortization (not an after-tax
    # amount) moves model net income to that one adjusted convention.
    [decimal]$basis = $o2.PurchaseAccountingAmortization
    [decimal]$scale = ($consensusRow.Revenue - $o2.Revenue) * $o2.NetMargin
    [decimal]$margin = $gap - $basis - $scale
    Assert-Close "Gap decomposition P$($periodIndex + 1)" ($basis + $scale + $margin) $gap 0.00000000000000000001d
    $Gaps += [pscustomobject]@{
        Period = $periodIndex + 1
        Gap = $gap
        Basis = $basis
        Scale = $scale
        Margin = $margin
    }
}

# Bridge the corrected model toward FinanceCharts one convention at a time.
[decimal]$BaseWeightedValue = 0d
foreach ($config in $Configs) { $BaseWeightedValue += $config.Probability * $FinalResults[$config.Id].PerShare }

$AtSevenPercent = @{}
[decimal]$WeightedAtSevenPercent = 0d
foreach ($config in $Configs) {
    $AtSevenPercent[$config.Id] = Audit-Dcf -Config $config -DiscountRate $FinanceChartsDiscountRate -GrossContractReinvestment $true -ApplyTaxCorrection $true -RemoveCvrDeduction $true
    $WeightedAtSevenPercent += $config.Probability * $AtSevenPercent[$config.Id].PerShare
}

[decimal]$TenYearDiscountFactorAtSevenPercent = 1d
for ($period = 1; $period -le $FinanceChartsGrowthYears; $period++) { $TenYearDiscountFactorAtSevenPercent /= 1d + $FinanceChartsDiscountRate }

[decimal]$WeightedAtSevenPercentExitMultiple = 0d
foreach ($config in $Configs) {
    $result = $AtSevenPercent[$config.Id]
    [decimal]$exitTerminal = $result.Rows[-1].OwnerCashFlow * $FinanceChartsExitMultiple
    [decimal]$equity = $result.PvCashFlow + ($exitTerminal * $TenYearDiscountFactorAtSevenPercent) + $result.ExcessAssets
    [decimal]$perShare = $equity / $Shares
    if ($perShare -lt 0d) { $perShare = 0d }
    $WeightedAtSevenPercentExitMultiple += $config.Probability * $perShare
}

Write-Output ('KNOWN_CHECK pv_two_cash_flows={0:N12}' -f $KnownPv)
Write-Output ('BASE weighted_value={0:N6}; shares={1:N3}' -f $BaseWeightedValue,$Shares)
foreach ($row in $Consensus) {
    Write-Output ('CONSENSUS P{0}; revenue={1:N6}; adjusted_net_income_rebased={2:N6}; adjusted_eps={3:N6}' -f $row.Period,$row.Revenue,$row.NetIncome,$row.Eps)
}
foreach ($row in $ProbabilityWeighted) {
    Write-Output ('WEIGHTED_MODEL P{0}; revenue={1:N6}; net_income={2:N6}; eps={3:N6}' -f $row.Period,$row.Revenue,$row.NetIncome,$row.Eps)
}
foreach ($row in $ProbabilityWeightedAdjusted) {
    Write-Output ('WEIGHTED_ADJUSTED_DIAGNOSTIC P{0}; revenue={1:N6}; net_income={2:N6}; eps={3:N6}' -f $row.Period,$row.Revenue,$row.NetIncome,$row.Eps)
}
foreach ($row in $MostLikely) {
    Write-Output ('O2 P{0}; revenue={1:N6}; net_income={2:N6}; eps={3:N6}; PAA={4:N6}; adjusted_comparable_NI={5:N6}; adjusted_comparable_EPS={6:N6}; net_margin={7:P6}' -f `
        $row.Period,$row.Revenue,$row.NetIncome,$row.Eps,$row.PurchaseAccountingAmortization,$row.ComparableAdjustedNetIncome,$row.ComparableAdjustedEps,$row.NetMargin)
}
foreach ($row in $Gaps) {
    Write-Output ('GAP P{0}; total={1:N6}; basis={2:N6}; scale={3:N6}; margin={4:N6}; check={5:N6}' -f `
        $row.Period,$row.Gap,$row.Basis,$row.Scale,$row.Margin,($row.Basis+$row.Scale+$row.Margin))
}
Write-Output ('FINANCECHARTS dated_fair_value={0:N2}; start_FCF_ps={1:N2}; growth={2:P2}; years={3}; discount={4:P2}; exit_multiple={5:N2}' -f `
    $FinanceChartsPublishedFairValue,$FinanceChartsStartingFcfPerShare,$FinanceChartsExplicitGrowth,$FinanceChartsGrowthYears,$FinanceChartsDiscountRate,$FinanceChartsExitMultiple)
Write-Output ('BRIDGE base={0:N6}; r_7pct={1:N6}; r_effect={2:N6}; exit_multiple_step={3:N6}; exit_effect={4:N6}; total_bridge_effect={5:N6}' -f `
    $BaseWeightedValue,$WeightedAtSevenPercent,($WeightedAtSevenPercent-$BaseWeightedValue),$WeightedAtSevenPercentExitMultiple,($WeightedAtSevenPercentExitMultiple-$WeightedAtSevenPercent),($WeightedAtSevenPercentExitMultiple-$BaseWeightedValue))
