# YUMC Stage 02 (Weigh): probability and owner-cash-flow bridge checks
# Valuation date: 2026-11-15
# Units: percentages of revenue unless otherwise stated.

$ErrorActionPreference = 'Stop'

# Reproduction check requested by the analytical policy.
$known = [decimal]2 + [decimal]3
Write-Output ("DECIMAL TEST: 2 + 3 = {0}" -f $known)

# Research-stage TTM baseline, USD millions.
$ttmRevenue = [decimal]12709
$ttmNetIncome = [decimal]1004
$ttmDA = [decimal]473
$ttmCapex = [decimal]658
$ttmWorkingCapitalInvestment = [decimal]8
$ttmOtherReinvestment = [decimal]0
$ttmNetBorrowingNormalized = [decimal]0
$ttmOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + $ttmNetBorrowingNormalized
$ttmOwnerCashMargin = [decimal]100 * $ttmOwnerCash / $ttmRevenue

Write-Output ""
Write-Output "TTM NORMALIZED OPERATING OWNER CASH"
Write-Output ("NI {0} + D&A {1} - capex {2} - WC investment {3} - other reinvestment {4} + normalized net borrowing {5} = {6}" -f $ttmNetIncome,$ttmDA,$ttmCapex,$ttmWorkingCapitalInvestment,$ttmOtherReinvestment,$ttmNetBorrowingNormalized,$ttmOwnerCash)
Write-Output ("Owner-cash margin = {0:N4}%" -f $ttmOwnerCashMargin)

# Store-path calibration from management's current milestones.
$storesNow = [decimal]20000
$storesEnd2026Target = [decimal]20500
$stores2028Target = [decimal]25000
$stores2030Target = [decimal]30000
$averageAnnualNetAdds2027To2030 = ($stores2030Target - $storesNow) / [decimal]4
$cagr2027To2030 = [decimal]100 * [decimal]([math]::Pow([double]($stores2030Target / $storesNow), [double](1 / 4)) - 1)
$cagr2027To2028FromYearEnd2026 = [decimal]100 * [decimal]([math]::Pow([double]($stores2028Target / $storesEnd2026Target), [double](1 / 2)) - 1)
Write-Output ""
Write-Output "STORE-PATH CALIBRATION"
Write-Output ("20,000 to 30,000 over four years requires average net additions of {0:N0} stores/year and a {1:N4}% unit CAGR." -f $averageAnnualNetAdds2027To2030,$cagr2027To2030)
Write-Output ("20,500 year-end 2026 target to 25,000 year-end 2028 target requires a {0:N4}% two-year unit CAGR." -f $cagr2027To2028FromYearEnd2026)

# Unconditional probabilities are subjective judgments based only on primary
# evidence. They are not rescaled by the script.
$outcomes = @(
    [pscustomobject]@{ ID='W1'; Name='Brand platform'; Probability=[decimal]'0.12' },
    [pscustomobject]@{ ID='W2'; Name='White-space compounding'; Probability=[decimal]'0.38' },
    [pscustomobject]@{ ID='W3'; Name='Value-volume balance'; Probability=[decimal]'0.28' },
    [pscustomobject]@{ ID='W4'; Name='Network saturation'; Probability=[decimal]'0.17' },
    [pscustomobject]@{ ID='W5'; Name='Brand displacement'; Probability=[decimal]'0.05' }
)
$probabilitySum = [decimal]0
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }

Write-Output ""
Write-Output "PROBABILITY CHECK"
$outcomes | ForEach-Object { Write-Output ("{0} {1}: {2:P2}" -f $_.ID,$_.Name,$_.Probability) }
Write-Output ("Sum = {0:N10}" -f $probabilitySum)
if ($probabilitySum -ne [decimal]1) { throw "Outcome probabilities do not sum exactly to 1." }

# Representative owner-cash margins at forecast year 5 and year 10.
# Bridge follows: net income attributable to common + D&A - capex - working-
# capital investment - other identified reinvestment + net borrowing.
# Current debt is intended to be counted once in the later equity bridge, so a
# principal-for-principal refinancing is zero net borrowing here. Interest is
# already reflected in the net-income margin.
$bridges = @(
    [pscustomobject]@{ ID='W1'; Year=5;  NI=[decimal]'9.00'; DA=[decimal]'3.40'; Capex=[decimal]'4.20'; WC=[decimal]'0.20'; Other=[decimal]'0.10'; NetBorrowing=[decimal]'0.00' },
    [pscustomobject]@{ ID='W1'; Year=10; NI=[decimal]'9.30'; DA=[decimal]'3.20'; Capex=[decimal]'3.80'; WC=[decimal]'0.15'; Other=[decimal]'0.10'; NetBorrowing=[decimal]'0.00' },
    [pscustomobject]@{ ID='W2'; Year=5;  NI=[decimal]'8.30'; DA=[decimal]'3.50'; Capex=[decimal]'4.50'; WC=[decimal]'0.15'; Other=[decimal]'0.05'; NetBorrowing=[decimal]'0.00' },
    [pscustomobject]@{ ID='W2'; Year=10; NI=[decimal]'8.50'; DA=[decimal]'3.30'; Capex=[decimal]'4.15'; WC=[decimal]'0.15'; Other=[decimal]'0.05'; NetBorrowing=[decimal]'0.00' },
    [pscustomobject]@{ ID='W3'; Year=5;  NI=[decimal]'7.30'; DA=[decimal]'3.70'; Capex=[decimal]'4.80'; WC=[decimal]'0.15'; Other=[decimal]'0.10'; NetBorrowing=[decimal]'0.00' },
    [pscustomobject]@{ ID='W3'; Year=10; NI=[decimal]'7.50'; DA=[decimal]'3.50'; Capex=[decimal]'4.50'; WC=[decimal]'0.15'; Other=[decimal]'0.10'; NetBorrowing=[decimal]'0.00' },
    [pscustomobject]@{ ID='W4'; Year=5;  NI=[decimal]'5.50'; DA=[decimal]'4.00'; Capex=[decimal]'4.50'; WC=[decimal]'0.00'; Other=[decimal]'0.40'; NetBorrowing=[decimal]'0.00' },
    [pscustomobject]@{ ID='W4'; Year=10; NI=[decimal]'5.80'; DA=[decimal]'3.80'; Capex=[decimal]'4.00'; WC=[decimal]'0.00'; Other=[decimal]'0.20'; NetBorrowing=[decimal]'0.00' },
    [pscustomobject]@{ ID='W5'; Year=5;  NI=[decimal]'3.00'; DA=[decimal]'4.20'; Capex=[decimal]'3.80'; WC=[decimal]'-0.20'; Other=[decimal]'0.60'; NetBorrowing=[decimal]'0.00' },
    [pscustomobject]@{ ID='W5'; Year=10; NI=[decimal]'2.50'; DA=[decimal]'3.80'; Capex=[decimal]'3.20'; WC=[decimal]'-0.10'; Other=[decimal]'0.40'; NetBorrowing=[decimal]'0.00' }
)

Write-Output ""
Write-Output "REPRESENTATIVE OWNER-CASH MARGIN BRIDGES"
foreach ($b in $bridges) {
    $ownerCashMargin = $b.NI + $b.DA - $b.Capex - $b.WC - $b.Other + $b.NetBorrowing
    Write-Output ("{0} Y{1}: NI {2:N2}% + D&A {3:N2}% - capex {4:N2}% - WC investment {5:N2}% - other reinvestment {6:N2}% + net borrowing {7:N2}% = {8:N2}%" -f $b.ID,$b.Year,$b.NI,$b.DA,$b.Capex,$b.WC,$b.Other,$b.NetBorrowing,$ownerCashMargin)
}

# A useful target calibration: management's $1.1bn 2028 FCF target expressed
# only against the current TTM revenue base. This is not used as a forecast
# margin because 2028 revenue will differ and management's FCF definition is
# CFO less capex, not the policy owner-cash bridge.
$management2028Fcf = [decimal]1100
$targetAgainstCurrentRevenue = [decimal]100 * $management2028Fcf / $ttmRevenue
Write-Output ""
Write-Output ("Calibration only: USD 1.1bn / current TTM revenue = {0:N4}% (not an outcome input)." -f $targetAgainstCurrentRevenue)
