$ErrorActionPreference = 'Stop'

# Share numbers in individual shares, monetary inputs in USD millions unless per share.
# Nebius Q3 2026 6-K ex. 99.2, F-2, F-9, and Notes 4, 12, 13 and 14.
$classA = [decimal]259597352
$classB = [decimal]33305053
$prefunded = [decimal]21065936
$rsus = [decimal]5493478
$options = [decimal]6735333
$weightedStrike = [decimal]90.18
$debtPrincipal = [decimal]16478.0
$debtCarrying = [decimal]14190.8
$unrestrictedCash = [decimal]7425.6
$cashIncludingRestricted = [decimal]8641.1
$shares2024 = [decimal]235753600
$shares2025 = [decimal]253016971
$q3ReportedEbit = [decimal]50.4
$q3DepreciationBenefit = [decimal]43.1
$q3ReportedInterest = [decimal]112.5
$q3CapitalizedInterest = [decimal]91.9
$deemedRepurchase = [decimal]14.1
$deemedShares = [decimal]67632122 + [decimal]94853603
$ltmOCF = [decimal]5065.4
$ltmCapex = [decimal]17486.7
$reportDebt2029 = [decimal]105.0
$reportDebt2030 = [decimal]3795.0 + [decimal]1818.4
$reportDebt2031 = [decimal]3105.0 + [decimal]109.4
$reportDebt2032 = [decimal]1818.4
$reportDebt2033 = [decimal]2100.0
$reportDebt2034 = [decimal]2875.0
$securedTerm = [decimal]751.8

if ([decimal]100 * [decimal]1.1 * [decimal]1.1 -ne [decimal]121) { throw 'Decimal arithmetic check failed.' }
if ($reportDebt2029 + $reportDebt2030 + $reportDebt2031 + $reportDebt2032 + $reportDebt2033 + $reportDebt2034 + $securedTerm -ne $debtPrincipal) { throw 'Debt principal does not reconcile.' }
$basic = $classA + $classB
$economicBasic = $basic + $prefunded
$dilutedGross = $economicBasic + $rsus + $options
'Basic legal / economic / gross diluted count: {0:N0} / {1:N0} / {2:N0}' -f $basic, $economicBasic, $dilutedGross
'Gross option proceeds ($m): {0:N1}' -f ($options * $weightedStrike / 1000000)
'Share count change, December 2024 to September 2026, legal / economic: {0:P1} / {1:P1}' -f ($basic / $shares2024 - 1), ($economicBasic / $shares2024 - 1)
'Share count change since December 2025, legal / economic: {0:P1} / {1:P1}' -f ($basic / $shares2025 - 1), ($economicBasic / $shares2025 - 1)
'Deemed repurchase value ($m): {0:N1}' -f ($deemedRepurchase * $deemedShares / 1000000)
'Net principal / net carrying debt / restricted cash ($m): {0:N1} / {1:N1} / {2:N1}' -f ($debtPrincipal - $unrestrictedCash), ($debtCarrying - $unrestrictedCash), ($cashIncludingRestricted - $unrestrictedCash)
'Convertible principal by legal maturity 2029 to 2034 ($m): {0:N1}, {1:N1}, {2:N1}, {3:N1}, {4:N1}, {5:N1}' -f $reportDebt2029, $reportDebt2030, $reportDebt2031, $reportDebt2032, $reportDebt2033, $reportDebt2034
'Q3 EBIT on prior year life ($m): {0:N1}' -f ($q3ReportedEbit - $q3DepreciationBenefit)
'Q3 EBIT / interest including capitalized: {0:N2}x' -f ($q3ReportedEbit / ($q3ReportedInterest + $q3CapitalizedInterest))
'Trailing OCF less cash capex ($m): {0:N1}' -f ($ltmOCF - $ltmCapex)
