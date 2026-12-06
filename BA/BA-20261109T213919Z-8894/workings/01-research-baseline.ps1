# Boeing research-stage baseline calculations
# All currency inputs are USD millions; shares are millions.

# Sanity test required by the analytical policy.
$test = [decimal]2 + [decimal]3
if ($test -ne [decimal]5) { throw "Decimal arithmetic sanity test failed" }

# TTM = FY 2025 + 9M 2026 - 9M 2025.
$baseline = @(
    [pscustomobject]@{ Line='Revenue'; FY2025=[decimal]89463; YTD2026=[decimal]70965; YTD2025=[decimal]65515 },
    [pscustomobject]@{ Line='Net income (consolidated)'; FY2025=[decimal]2238; YTD2026=[decimal]-551; YTD2025=[decimal]-5982 },
    [pscustomobject]@{ Line='Net income attributable to common'; FY2025=[decimal]1889; YTD2026=[decimal]-823; YTD2025=[decimal]-6244 },
    [pscustomobject]@{ Line='D&A'; FY2025=[decimal]1953; YTD2026=[decimal]1753; YTD2025=[decimal]1417 },
    [pscustomobject]@{ Line='Capex'; FY2025=[decimal]2942; YTD2026=[decimal]3040; YTD2025=[decimal]1986 }
)

# Cash-flow-statement "changes in assets and liabilities." Positive is a cash source;
# working-capital investment is the sign reverse (positive = investment/use of cash).
$fy2025Changes = @(-95,-677,-723,-1501,155,724,1341,115,-346,-593,274,324)
$fy2025WcCashEffect = [decimal]0
$fy2025Changes | ForEach-Object { $fy2025WcCashEffect += [decimal]$_ }
$ytd2026WcCashEffect = [decimal]-285
$ytd2025WcCashEffect = [decimal]-2543
$ttmWcCashEffect = $fy2025WcCashEffect + $ytd2026WcCashEffect - $ytd2025WcCashEffect
$ttmWcInvestment = -$ttmWcCashEffect

# Net borrowing = new debt less repayments, on the same FY + current YTD - prior YTD basis.
$fy2025NetBorrowing = [decimal]165 - [decimal]3621
$ytd2026NetBorrowing = [decimal]46 - [decimal]8415
$ytd2025NetBorrowing = [decimal]138 - [decimal]721
$ttmNetBorrowing = $fy2025NetBorrowing + $ytd2026NetBorrowing - $ytd2025NetBorrowing

# Fully diluted share count: latest cover shares plus potential common shares disclosed
# as excluded from diluted EPS because the period was loss-making.
$coverShares = [decimal]792.449940
$excludedPotentialCommon = [decimal]36.9
$fullyDilutedShares = $coverShares + $excludedPotentialCommon

# Excess financial assets judgment: retain $8bn operating cash; count unrestricted cash
# above that, time deposits and AFS debt investments; exclude restricted cash and
# operating/equity-method investments.
$cash = [decimal]9498
$minimumOperatingCash = [decimal]8000
$timeDeposits = [decimal]10660
$afsDebt = [decimal]530
$restrictedCash = [decimal]43
$excessAssets = ($cash - $minimumOperatingCash) + $timeDeposits + $afsDebt

# Latest debt and net debt after only the identified excess financial assets.
$shortTermDebt = [decimal]4569
$longTermDebt = [decimal]41351
$totalDebt = $shortTermDebt + $longTermDebt
$netDebtAfterExcess = $totalDebt - $excessAssets

"DECIMAL TEST: 2 + 3 = $test"
""
"TTM BASELINE"
$baseline | ForEach-Object {
    $ttm = $_.FY2025 + $_.YTD2026 - $_.YTD2025
    "{0}: {1} + ({2}) - ({3}) = {4}" -f $_.Line,$_.FY2025,$_.YTD2026,$_.YTD2025,$ttm
}
"Cash-flow changes in assets/liabilities FY2025: $fy2025WcCashEffect"
"Cash-flow changes in assets/liabilities TTM: $fy2025WcCashEffect + ($ytd2026WcCashEffect) - ($ytd2025WcCashEffect) = $ttmWcCashEffect"
"Working-capital investment TTM (sign-reversed): $ttmWcInvestment"
"Net borrowing TTM: $fy2025NetBorrowing + ($ytd2026NetBorrowing) - ($ytd2025NetBorrowing) = $ttmNetBorrowing"

# Mechanical owner-cash bridge using reported common-attributable earnings. This is not
# normalized: the $9.566bn Digital Aviation sale gain remains in net income.
$ttmCommonNI = [decimal]1889 + [decimal]-823 - [decimal]-6244
$ttmDA = [decimal]1953 + [decimal]1753 - [decimal]1417
$ttmCapex = [decimal]2942 + [decimal]3040 - [decimal]1986
$ttmOwnerCashReported = $ttmCommonNI + $ttmDA - $ttmCapex - $ttmWcInvestment + $ttmNetBorrowing
"Reported, unnormalized owner cash: $ttmCommonNI + $ttmDA - $ttmCapex - ($ttmWcInvestment) + ($ttmNetBorrowing) = $ttmOwnerCashReported"
""
"SHARES"
"$coverShares + $excludedPotentialCommon = $fullyDilutedShares fully diluted shares"
""
"BALANCE SHEET"
"Excess assets: ($cash - $minimumOperatingCash) + $timeDeposits + $afsDebt = $excessAssets"
"Restricted cash excluded: $restrictedCash"
"Debt: $shortTermDebt + $longTermDebt = $totalDebt"
"Net debt after identified excess assets: $totalDebt - $excessAssets = $netDebtAfterExcess"
