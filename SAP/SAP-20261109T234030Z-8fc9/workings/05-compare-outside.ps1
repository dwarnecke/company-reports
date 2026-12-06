# SAP compare-stage calculations
# Valuation date: 2026-11-09. Amounts are EUR millions except EUR/ADS.
# Re-bases calendar-year consensus to the model's November 9-November 8 periods
# and recomputes one outside-method convention at a time.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]1 + [decimal]2 * [decimal]3
if ($known -ne [decimal]7) { throw 'Decimal arithmetic test failed' }

function CDec([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function CFmt([decimal]$x,[int]$n=6) { $x.ToString("N$n") }

# Load the refute-stage independent calculation engine and corrected inputs.
. .\04-refute-recompute.ps1 > $null

function Weighted-Value($set) {
    [decimal]$value = 0
    foreach ($cfg in $configs) {
        $item = @($set | Where-Object Id -eq $cfg.Id)[0]
        $value += [decimal]$cfg.Probability * [decimal]$item.PerShare
    }
    return $value
}

function Weighted-Period($set,[int]$period,[string]$field) {
    [decimal]$value = 0
    foreach ($cfg in $configs) {
        $item = @($set | Where-Object Id -eq $cfg.Id)[0]
        $row = $item.Rows[$period-1]
        $value += [decimal]$cfg.Probability * [decimal]$row.$field
    }
    return $value
}

# Restore and retain the refute-corrected base case.
$baseSet = @(Run-All $auditRCorrect $auditLCorrect)
$baseWeighted = Weighted-Value $baseSet
$o2 = @($baseSet | Where-Object Id -eq 'O2')[0]

# SAP-hosted Visible Alpha median consensus, last updated 2026-10-19.
# All earnings figures are non-IFRS basic EPS. Net income below is a diagnostic
# rebase: consensus EPS multiplied by this run's constant diluted share count.
$fy26Revenue = CDec '40324'; $fy27Revenue = CDec '45048'; $fy28Revenue = CDec '50392'
$fy26Eps = CDec '7.06'; $fy27Eps = CDec '8.37'; $fy28Eps = CDec '9.52'
$p1Days26 = CDec '53'; $p1Days27 = CDec '312'; $days365 = CDec '365'
$p2Days27 = CDec '53'; $p2Days28 = CDec '313'; $days366 = CDec '366'

$consP1Revenue = $fy26Revenue*$p1Days26/$days365 + $fy27Revenue*$p1Days27/$days365
$consP2Revenue = $fy27Revenue*$p2Days27/$days365 + $fy28Revenue*$p2Days28/$days366
$consP1Eps = $fy26Eps*$p1Days26/$days365 + $fy27Eps*$p1Days27/$days365
$consP2Eps = $fy27Eps*$p2Days27/$days365 + $fy28Eps*$p2Days28/$days366
$consP1Ni = $consP1Eps*$auditShares
$consP2Ni = $consP2Eps*$auditShares

$weightedP1Revenue = Weighted-Period $baseSet 1 'Revenue'
$weightedP2Revenue = Weighted-Period $baseSet 2 'Revenue'
$weightedP1Ni = Weighted-Period $baseSet 1 'NetIncome'
$weightedP2Ni = Weighted-Period $baseSet 2 'NetIncome'
$weightedP1Eps = $weightedP1Ni/$auditShares
$weightedP2Eps = $weightedP2Ni/$auditShares

$o2P1 = $o2.Rows[0]; $o2P2 = $o2.Rows[1]
$o2P1Eps = $o2P1.NetIncome/$auditShares
$o2P2Eps = $o2P2.NetIncome/$auditShares
$gapP1 = $consP1Ni-$o2P1.NetIncome
$gapP2 = $consP2Ni-$o2P2.NetIncome

# Basis diagnostic: SAP's FY2026 acquisition-related-charge estimate midpoint,
# after O2's period tax and NCI. SAP provides no FY2027/28 estimate, so carrying
# EUR380m forward is explicitly a judgment, not a sourced forecast.
$acqChargeMid = ((CDec '340')+(CDec '420'))/(CDec '2')
$basisP1 = $acqChargeMid*((CDec '1')-[decimal]$o2P1.Tax/[decimal]($o2P1.EBIT-($o2.Rows[0].Debt-$o2.Rows[0].NetBorrowing)*$auditInterestRates[0]))*((CDec '1')-$auditNci)
$basisP2 = $acqChargeMid*((CDec '1')-[decimal]$o2P2.Tax/[decimal]($o2P2.EBIT-($o2.Rows[1].Debt-$o2.Rows[1].NetBorrowing)*$auditInterestRates[1]))*((CDec '1')-$auditNci)
$scaleP1 = ($consP1Revenue-$o2P1.Revenue)*($o2P1.NetIncome/$o2P1.Revenue)
$scaleP2 = ($consP2Revenue-$o2P2.Revenue)*($o2P2.NetIncome/$o2P2.Revenue)
$marginP1 = $gapP1-$basisP1-$scaleP1
$marginP2 = $gapP2-$basisP2-$scaleP2

# Hated Moats convention diagnostics. These are one-at-a-time changes to this
# run, not an attempt to reproduce its different FCFF model or June valuation.
$hmRateSet = @(Run-All (CDec '0.0749') $auditLCorrect)
$hmRateWeighted = Weighted-Value $hmRateSet

$originalGrowth = @{}
foreach ($cfg in $configs) { $originalGrowth[$cfg.Id] = [decimal]$cfg.TerminalGrowth }
foreach ($cfg in $configs | Where-Object Id -ne 'O5') { $cfg.TerminalGrowth = CDec '0.025' }
$hmGrowthSet = @(Run-All $auditRCorrect $auditLCorrect)
$hmGrowthWeighted = Weighted-Value $hmGrowthSet
foreach ($cfg in $configs) { $cfg.TerminalGrowth = [decimal]$originalGrowth[$cfg.Id] }

$originalMargins = @{}
foreach ($cfg in $configs) { $originalMargins[$cfg.Id] = [decimal]$cfg.OperatingMargin[9] }
foreach ($cfg in $configs | Where-Object Id -ne 'O5') { $cfg.OperatingMargin[9] = CDec '0.33' }
$hmMarginSet = @(Run-All $auditRCorrect $auditLCorrect)
$hmMarginWeighted = Weighted-Value $hmMarginSet
foreach ($cfg in $configs) { $cfg.OperatingMargin[9] = [decimal]$originalMargins[$cfg.Id] }

$hmShares = CDec '1158'
$hmShareWeighted = $baseWeighted*$auditShares/$hmShares
$equityPortfolio = CDec '6574'
$hmPortfolioHaircutWeighted = -((CDec '0.99')*(CDec '0.20')*$equityPortfolio/$auditShares)

# Outside DCF assumes lease reinvestment equal to 1% of revenue. Add that ratio
# on top of the run's disclosed other-reinvestment schedules for the diagnostic.
$originalOther = @{}
foreach ($cfg in $configs) { $originalOther[$cfg.Id] = @($cfg.OtherReinvestRatio | ForEach-Object { [decimal]$_ }) }
foreach ($cfg in $configs) {
    for ($i=0; $i -lt 10; $i++) { $cfg.OtherReinvestRatio[$i] = [decimal]$cfg.OtherReinvestRatio[$i] + (CDec '0.01') }
}
$hmLeaseSet = @(Run-All $auditRCorrect $auditLCorrect)
$hmLeaseWeighted = Weighted-Value $hmLeaseSet
foreach ($cfg in $configs) {
    for ($i=0; $i -lt 10; $i++) { $cfg.OtherReinvestRatio[$i] = [decimal]$originalOther[$cfg.Id][$i] }
}

# Primary-evidence lease sensitivity: TTM lease payments = FY2025 + 9M26 - 9M25.
$ttmLeasePayments = (CDec '299')+(CDec '182')-(CDec '204')
$ttmRevenue = CDec '39387'
$ttmLeaseRatio = $ttmLeasePayments/$ttmRevenue
foreach ($cfg in $configs) {
    for ($i=0; $i -lt 10; $i++) { $cfg.OtherReinvestRatio[$i] = [decimal]$cfg.OtherReinvestRatio[$i] + $ttmLeaseRatio }
}
$ttmLeaseSet = @(Run-All $auditRCorrect $auditLCorrect)
$ttmLeaseWeighted = Weighted-Value $ttmLeaseSet
foreach ($cfg in $configs) {
    for ($i=0; $i -lt 10; $i++) { $cfg.OtherReinvestRatio[$i] = [decimal]$originalOther[$cfg.Id][$i] }
}

# Reset engine globals and verify no accidental input mutation remains.
$checkSet = @(Run-All $auditRCorrect $auditLCorrect)
$checkWeighted = Weighted-Value $checkSet
if ([math]::Abs([double]($checkWeighted-$baseWeighted)) -gt 0.000000001) { throw 'Base inputs were not restored' }

Write-Output "KNOWN | $known"
Write-Output ("BASE | weighted {0}" -f (CFmt $baseWeighted))
Write-Output ("CONSENSUS_P1 | revenue {0} | NI {1} | EPS {2}" -f (CFmt $consP1Revenue),(CFmt $consP1Ni),(CFmt $consP1Eps))
Write-Output ("CONSENSUS_P2 | revenue {0} | NI {1} | EPS {2}" -f (CFmt $consP2Revenue),(CFmt $consP2Ni),(CFmt $consP2Eps))
Write-Output ("WEIGHTED_P1 | revenue {0} | NI {1} | EPS {2}" -f (CFmt $weightedP1Revenue),(CFmt $weightedP1Ni),(CFmt $weightedP1Eps))
Write-Output ("WEIGHTED_P2 | revenue {0} | NI {1} | EPS {2}" -f (CFmt $weightedP2Revenue),(CFmt $weightedP2Ni),(CFmt $weightedP2Eps))
Write-Output ("O2_P1 | revenue {0} | NI {1} | EPS {2}" -f (CFmt $o2P1.Revenue),(CFmt $o2P1.NetIncome),(CFmt $o2P1Eps))
Write-Output ("O2_P2 | revenue {0} | NI {1} | EPS {2}" -f (CFmt $o2P2.Revenue),(CFmt $o2P2.NetIncome),(CFmt $o2P2Eps))
Write-Output ("GAP_P1 | total {0} | basis {1} | scale {2} | margin {3} | sum {4}" -f (CFmt $gapP1),(CFmt $basisP1),(CFmt $scaleP1),(CFmt $marginP1),(CFmt ($basisP1+$scaleP1+$marginP1)))
Write-Output ("GAP_P2 | total {0} | basis {1} | scale {2} | margin {3} | sum {4}" -f (CFmt $gapP2),(CFmt $basisP2),(CFmt $scaleP2),(CFmt $marginP2),(CFmt ($basisP2+$scaleP2+$marginP2)))
Write-Output ("BRIDGE_RATE_7.49 | value {0} | effect {1}" -f (CFmt $hmRateWeighted),(CFmt ($hmRateWeighted-$baseWeighted)))
Write-Output ("BRIDGE_G_2.5_ALL_OPERATING | value {0} | effect {1}" -f (CFmt $hmGrowthWeighted),(CFmt ($hmGrowthWeighted-$baseWeighted)))
Write-Output ("BRIDGE_MARGIN_33_ALL_OPERATING | value {0} | effect {1}" -f (CFmt $hmMarginWeighted),(CFmt ($hmMarginWeighted-$baseWeighted)))
Write-Output ("BRIDGE_SHARES_1158 | value {0} | effect {1}" -f (CFmt $hmShareWeighted),(CFmt ($hmShareWeighted-$baseWeighted)))
Write-Output ("BRIDGE_EQUITY_PORTFOLIO_80PCT | effect {0}" -f (CFmt $hmPortfolioHaircutWeighted))
Write-Output ("BRIDGE_LEASE_1PCT | value {0} | effect {1}" -f (CFmt $hmLeaseWeighted),(CFmt ($hmLeaseWeighted-$baseWeighted)))
Write-Output ("LEASE_TTM | {0}+{1}-{2}={3} | ratio {4} | weighted value {5} | effect {6}" -f 299,182,204,(CFmt $ttmLeasePayments),(CFmt $ttmLeaseRatio 10),(CFmt $ttmLeaseWeighted),(CFmt ($ttmLeaseWeighted-$baseWeighted)))
foreach ($cfg in $configs) {
    $baseItem = @($baseSet | Where-Object Id -eq $cfg.Id)[0]
    $leaseItem = @($ttmLeaseSet | Where-Object Id -eq $cfg.Id)[0]
    Write-Output ("LEASE_TTM_{0} | base {1} | value {2} | effect {3}" -f $cfg.Id,(CFmt $baseItem.PerShare),(CFmt $leaseItem.PerShare),(CFmt ($leaseItem.PerShare-$baseItem.PerShare)))
}
