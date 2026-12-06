$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Rocket Lab research-stage baseline. Monetary inputs are USD thousands unless noted.
# Filing sources:
#   FY2025 Form 10-K, financial statements and segment note.
#   Q3 2026 Form 10-Q, statements of operations/cash flows and notes.
#   FY2023 Form 10-K for 2021-2023 comparative history.

# Decimal arithmetic sanity check required by the analytical policy.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic sanity check failed.' }
Write-Output "Decimal test: 1 + 2 = $known (PASS)"
Write-Output "Valuation date from shell: $((Get-Date).ToString('yyyy-MM-ddTHH:mm:sszzz'))"

# TTM = latest fiscal year + current YTD - prior-year YTD.
$baseline = @(
    [pscustomobject]@{ Line='Revenue';          FY2025=[decimal]601799; YTD2026=[decimal]702248; YTD2025=[decimal]422147 },
    [pscustomobject]@{ Line='Net income (loss)';FY2025=[decimal]-198209;YTD2026=[decimal]-173957;YTD2025=[decimal]-145287 },
    [pscustomobject]@{ Line='D&A';              FY2025=[decimal]43935;  YTD2026=[decimal]57651; YTD2025=[decimal]29191 },
    [pscustomobject]@{ Line='Capex';            FY2025=[decimal]156285; YTD2026=[decimal]84185; YTD2025=[decimal]106631 },
    [pscustomobject]@{ Line='Working-capital investment';FY2025=[decimal]63327;YTD2026=[decimal]60638;YTD2025=[decimal]15947 },
    [pscustomobject]@{ Line='SBC';              FY2025=[decimal]71099;  YTD2026=[decimal]66001; YTD2025=[decimal]52894 },
    [pscustomobject]@{ Line='Gross profit';     FY2025=[decimal]207181; YTD2026=[decimal]251140;YTD2025=[decimal]138949 },
    [pscustomobject]@{ Line='Operating income (loss)';FY2025=[decimal]-228838;YTD2026=[decimal]-192672;YTD2025=[decimal]-177796 }
)

Write-Output "`nTTM bridge (USD thousands)"
foreach ($row in $baseline) {
    $ttm = $row.FY2025 + $row.YTD2026 - $row.YTD2025
    '{0,-29} FY25 {1,11:N0} + 9M26 {2,11:N0} - 9M25 {3,11:N0} = TTM {4,11:N0}' -f $row.Line,$row.FY2025,$row.YTD2026,$row.YTD2025,$ttm
}

# Working-capital investment is the negative of the signed cash-flow-statement
# changes in current operating assets and liabilities. Excludes cash, debt,
# income taxes, non-current assets/liabilities and lease liabilities.
$wcFY25 = @([decimal]667,2296,-39885,-15460,10220,-1931,1523,-21606,849)
$wc9M26 = @([decimal]-68468,-60769,-83731,-20501,6892,-280,11875,144485,9859)
$wc9M25 = @([decimal]-19442,12608,-25567,-17455,-1634,2671,43417,-9187,-1358)
$wcCashFY25 = ($wcFY25 | Measure-Object -Sum).Sum
$wcCash9M26 = ($wc9M26 | Measure-Object -Sum).Sum
$wcCash9M25 = ($wc9M25 | Measure-Object -Sum).Sum
$wcInvestFY25 = -[decimal]$wcCashFY25
$wcInvest9M26 = -[decimal]$wcCash9M26
$wcInvest9M25 = -[decimal]$wcCash9M25
$wcInvestTTM = $wcInvestFY25 + $wcInvest9M26 - $wcInvest9M25
Write-Output "`nWorking-capital check (USD thousands)"
Write-Output "FY25 signed cash changes $wcCashFY25 => investment $wcInvestFY25"
Write-Output "9M26 signed cash changes $wcCash9M26 => investment $wcInvest9M26"
Write-Output "9M25 signed cash changes $wcCash9M25 => investment $wcInvest9M25"
Write-Output "TTM working-capital investment = $wcInvestTTM"

$history = @(
    [pscustomobject]@{Year=2021;Revenue=[decimal]62237; GrossProfit=[decimal]-1893;OperatingIncome=[decimal]-102053;NetIncome=[decimal]-117320;DA=[decimal]10851;Capex=[decimal]25699;WCInvestment=[decimal]1423;SBC=[decimal]32557},
    [pscustomobject]@{Year=2022;Revenue=[decimal]210996;GrossProfit=[decimal]18990;OperatingIncome=[decimal]-135204;NetIncome=[decimal]-135944;DA=[decimal]29947;Capex=[decimal]42412;WCInvestment=[decimal]37596;SBC=[decimal]55649},
    [pscustomobject]@{Year=2023;Revenue=[decimal]244592;GrossProfit=[decimal]51409;OperatingIncome=[decimal]-177918;NetIncome=[decimal]-182571;DA=[decimal]29744;Capex=[decimal]54707;WCInvestment=[decimal]-9026;SBC=[decimal]53461},
    [pscustomobject]@{Year=2024;Revenue=[decimal]436214;GrossProfit=[decimal]116149;OperatingIncome=[decimal]-189801;NetIncome=[decimal]-190175;DA=[decimal]33655;Capex=[decimal]67093;WCInvestment=[decimal]-62908;SBC=[decimal]56816},
    [pscustomobject]@{Year=2025;Revenue=[decimal]601799;GrossProfit=[decimal]207181;OperatingIncome=[decimal]-228838;NetIncome=[decimal]-198209;DA=[decimal]43935;Capex=[decimal]156285;WCInvestment=[decimal]63327;SBC=[decimal]71099}
)
Write-Output "`nFive-year history and ratios"
Write-Output 'Year Revenue  GrossM%    OpM%   NetM% Capex/Rev% D&A/Rev% WCInv/Rev% SBC/Rev%'
foreach ($h in $history) {
    $gm = [decimal]100*$h.GrossProfit/$h.Revenue
    $om = [decimal]100*$h.OperatingIncome/$h.Revenue
    $nm = [decimal]100*$h.NetIncome/$h.Revenue
    $cap = [decimal]100*$h.Capex/$h.Revenue
    $da = [decimal]100*$h.DA/$h.Revenue
    $wc = [decimal]100*$h.WCInvestment/$h.Revenue
    $sbc = [decimal]100*$h.SBC/$h.Revenue
    '{0} {1,7:N0} {2,8:N2} {3,7:N2} {4,7:N2} {5,10:N2} {6,8:N2} {7,10:N2} {8,8:N2}' -f $h.Year,$h.Revenue,$gm,$om,$nm,$cap,$da,$wc,$sbc
}

# Latest annual segment measure is gross profit; corporate operating expenses
# are not allocated to segments by the CODM.
$launchRevenue25=[decimal]199042; $launchRevenue24=[decimal]125376
$launchGP25=[decimal]81270; $launchGP24=[decimal]34590
$spaceRevenue25=[decimal]402757; $spaceRevenue24=[decimal]310838
$spaceGP25=[decimal]125911; $spaceGP24=[decimal]81559
$unallocated25=[decimal]-436019; $unallocated24=[decimal]-305950
Write-Output "`nSegments (USD thousands; filing's segment profit measure is gross profit)"
Write-Output "Launch Services: revenue $launchRevenue25 / $launchRevenue24; gross profit $launchGP25 / $launchGP24"
Write-Output "Space Systems: revenue $spaceRevenue25 / $spaceRevenue24; gross profit $spaceGP25 / $spaceGP24"
Write-Output "Unallocated operating expenses: $unallocated25 / $unallocated24"
Write-Output "Consolidated operating loss check: $($launchGP25+$spaceGP25+$unallocated25) / $($launchGP24+$spaceGP24+$unallocated24)"
Write-Output ("Launch gross margin: FY25 {0:N2}% / FY24 {1:N2}%" -f ([decimal]100*$launchGP25/$launchRevenue25),([decimal]100*$launchGP24/$launchRevenue24))
Write-Output ("Space Systems gross margin: FY25 {0:N2}% / FY24 {1:N2}%" -f ([decimal]100*$spaceGP25/$spaceRevenue25),([decimal]100*$spaceGP24/$spaceRevenue24))

# Disclosed non-GAAP operating metric; spread is not segment profit because it
# excludes launch R&D, SG&A and other corporate costs.
$launchUnit = @(
    [pscustomobject]@{Year=2023;RevenuePerLaunch=[decimal]7.1;CostPerLaunch=[decimal]7.0},
    [pscustomobject]@{Year=2024;RevenuePerLaunch=[decimal]7.8;CostPerLaunch=[decimal]5.7},
    [pscustomobject]@{Year=2025;RevenuePerLaunch=[decimal]8.5;CostPerLaunch=[decimal]4.8}
)
Write-Output "`nLaunch unit economics (USD millions per launch)"
foreach ($u in $launchUnit) {
    $spread = $u.RevenuePerLaunch - $u.CostPerLaunch
    $margin = [decimal]100*$spread/$u.RevenuePerLaunch
    Write-Output ("{0}: revenue {1:N1}; cost {2:N1}; spread {3:N1}; spread/revenue {4:N2}%" -f $u.Year,$u.RevenuePerLaunch,$u.CostPerLaunch,$spread,$margin)
}

# Balance-sheet liquidity and excess-cash judgment.
$cash=[decimal]4447665
$marketableCurrent=[decimal]160290
$marketableNonCurrent=[decimal]95894
$liquid=$cash+$marketableCurrent+$marketableNonCurrent
$restrictedCash=[decimal]8414
$minimumOperatingCash=[decimal]750000
$standaloneExcess=$liquid-$minimumOperatingCash
$iridiumCashEarmark=[decimal]3000000 # lower-bound judgment from disclosed >$3bn cash funding need
$uncommittedExcessUpper=$standaloneExcess-$iridiumCashEarmark
$cfoFY25=[decimal]-165521
$cfo9M26=[decimal]-127254
$cfo9M25=[decimal]-100990
$cfoTTM=$cfoFY25+$cfo9M26-$cfo9M25
$cashReinvestmentTTM=-$cfoTTM+[decimal]133839
Write-Output "`nLiquidity (USD thousands)"
Write-Output "Cash + unrestricted marketable securities = $liquid"
Write-Output "Restricted cash excluded = $restrictedCash"
Write-Output "Minimum operating cash judgment = $minimumOperatingCash"
Write-Output "Standalone excess cash = $standaloneExcess"
Write-Output "After >USD 3bn Iridium cash earmark, uncommitted excess is less than $uncommittedExcessUpper"
Write-Output "TTM CFO = $cfoFY25 + $cfo9M26 - ($cfo9M25) = $cfoTTM"
Write-Output "TTM cash operating burn plus capex = $cashReinvestmentTTM"

# Share-count bridge. Cover count excludes the pledged forward shares.
$coverCommon=[decimal]632020915
$preferred=[decimal]40951250
$pledgedForward=[decimal]7451200
$optionsRSUs=[decimal]11169834
$convertibleShares=[decimal]255585
$economicBasic=$coverCommon+$preferred+$pledgedForward
$conservativeDiluted=$economicBasic+$optionsRSUs+$convertibleShares
Write-Output "`nShares"
Write-Output "Cover common (2026-11-04) = $coverCommon"
Write-Output "Preferred as-converted (2026-09-30) = $preferred"
Write-Output "Prepaid-forward shares excluded from cover = $pledgedForward"
Write-Output "Economic basic = $economicBasic"
Write-Output "Options/RSUs potentially dilutive = $optionsRSUs"
Write-Output "Convertible-note shares = $convertibleShares"
Write-Output "Conservative fully diluted count = $conservativeDiluted"

# Owner-cash-flow bridge memo inputs ($000). Net borrowing includes cash debt
# proceeds less cash repayments and finance-lease principal payments. It excludes
# noncash note conversions and financing issuance costs.
$fy25DebtProceeds = [decimal]26716
$fy25DebtRepayments = [decimal]87920
$nine26DebtProceeds = [decimal]0
$nine26DebtRepayments = [decimal]0
$nine25DebtProceeds = [decimal]26716
$nine25DebtRepayments = [decimal]15103
$fy25FinanceLeasePrincipal = [decimal]268
$nine26FinanceLeasePrincipal = [decimal]232
$nine25FinanceLeasePrincipal = [decimal]197
$ttmNetBorrowing = ($fy25DebtProceeds - $fy25DebtRepayments - $fy25FinanceLeasePrincipal) +
    ($nine26DebtProceeds - $nine26DebtRepayments - $nine26FinanceLeasePrincipal) -
    ($nine25DebtProceeds - $nine25DebtRepayments - $nine25FinanceLeasePrincipal)

$fy25AcquisitionCash = [decimal]132441
$nine26AcquisitionCash = [decimal]44271
$nine25AcquisitionCash = [decimal]132441
$ttmAcquisitionCash = $fy25AcquisitionCash + $nine26AcquisitionCash - $nine25AcquisitionCash

$ttmNetIncome = [decimal]-226879
$ttmDA = [decimal]72395
$ttmCapex = [decimal]133839
$ttmWcInvestment = [decimal]108018
$rawOwnerCashBeforeOther = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWcInvestment + $ttmNetBorrowing
$rawOwnerCashAfterAcquisitions = $rawOwnerCashBeforeOther - $ttmAcquisitionCash

Write-Output "`nOWNER-CASH-FLOW MEMO (USD thousands; not normalized)"
Write-Output ("TTM net borrowing (new debt less repayments, incl. finance leases) = {0:N0}" -f $ttmNetBorrowing)
Write-Output ("TTM acquisition cash (other identified reinvestment memo) = {0:N0}" -f $ttmAcquisitionCash)
Write-Output ("Raw OCF before other reinvestment = NI {0:N0} + D&A {1:N0} - capex {2:N0} - WC {3:N0} + net borrowing {4:N0} = {5:N0}" -f $ttmNetIncome, $ttmDA, $ttmCapex, $ttmWcInvestment, $ttmNetBorrowing, $rawOwnerCashBeforeOther)
Write-Output ("Raw OCF after acquisition cash = {0:N0}" -f $rawOwnerCashAfterAcquisitions)

# TTM non-recurring/catch-up memo ($000). A positive signed amount denotes
# income/benefit; negative denotes expense/loss. Transaction costs are the
# company's non-GAAP reconciliation amounts, not a separately captioned GAAP line.
$ttmTransactionCosts = [decimal]12271 + [decimal]31584 - [decimal]11504
$ttmDebtExtinguishment = [decimal]5926 + [decimal]27259 - [decimal]0
$ttmContingentGain = [decimal]10624 + [decimal]2058 - [decimal]0
$ttmDisposalGain = [decimal]-2613 + [decimal]369 - [decimal]-2356
$ttmRevenueCatchup = [decimal]-7915 + [decimal]7279 - [decimal]-4712
$ttmTaxBenefit = [decimal]27688 + [decimal]-7038 - [decimal]38966
Write-Output "`nTTM ONE-OFF/CATCH-UP MEMO (USD thousands; signed)"
Write-Output ("Transaction costs (expense) = {0:N0}" -f (-$ttmTransactionCosts))
Write-Output ("Debt extinguishment (loss) = {0:N0}" -f (-$ttmDebtExtinguishment))
Write-Output ("Contingent consideration remeasurement (gain) = {0:N0}" -f $ttmContingentGain)
Write-Output ("Asset disposal (gain) = {0:N0}" -f $ttmDisposalGain)
Write-Output ("Prior-period revenue estimate catch-up (net increase) = {0:N0}" -f $ttmRevenueCatchup)
Write-Output ("Income-tax effect (net provision) = {0:N0}" -f $ttmTaxBenefit)
