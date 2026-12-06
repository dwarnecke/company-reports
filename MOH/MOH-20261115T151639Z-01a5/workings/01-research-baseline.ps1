$ErrorActionPreference = 'Stop'

# Molina Healthcare (MOH) research-stage calculations.
# Units are USD millions except shares (millions), members (millions),
# per-member amounts (USD), and percentages.

# Decimal arithmetic smoke test required by the analytical policy.
$smoke = [decimal]2 + [decimal]3
if ($smoke -ne [decimal]5) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output "Decimal smoke test (2 + 3): $smoke"

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

function FmtPct([decimal]$Value) {
    return ('{0:N2}%' -f [double]$Value)
}

# Source inputs: Molina 2025 Form 10-K (FY2025 and FY2023-25 history),
# Molina 2022 Form 10-K (FY2021-22 history), and Q3 2026 Form 10-Q.
$fy2025 = [ordered]@{
    TotalRevenue = [decimal]45426
    PremiumRevenue = [decimal]43052
    NetIncome = [decimal]472
    DA = [decimal]195
    Capex = [decimal]101
    SBC = [decimal]47
    MedicalCost = [decimal]39488
    GAndA = [decimal]3009
    OperatingIncome = [decimal]781
    AcquisitionSpend = [decimal]245
    # Cash-flow statement changes in operating assets/liabilities.
    Receivables = [decimal]-145
    Prepaids = [decimal]52
    ClaimsPayable = [decimal]-132
    DueGovernment = [decimal]-591
    APAndOther = [decimal]-221
    DeferredRevenue = [decimal]-51
    IncomeTaxes = [decimal]-201
    # Principal basis: $1,100 credit/term proceeds + $850 senior notes,
    # less $1,100 credit/term repayments.
    NewDebtPrincipal = [decimal]1950
    DebtRepaymentsPrincipal = [decimal]1100
}

$ytd2026 = [ordered]@{
    TotalRevenue = [decimal]32752
    PremiumRevenue = [decimal]30873
    NetIncome = [decimal]112
    DA = [decimal]117
    Capex = [decimal]94
    SBC = [decimal]85
    Receivables = [decimal]174
    Prepaids = [decimal]11
    ClaimsPayable = [decimal]101
    DueGovernment = [decimal]-185
    APAndOther = [decimal]88
    DeferredRevenue = [decimal]16
    IncomeTaxes = [decimal]92
    NewDebtPrincipal = [decimal]0
    DebtRepaymentsPrincipal = [decimal]0
    AcquisitionSpend = [decimal]0
}

$ytd2025 = [ordered]@{
    TotalRevenue = [decimal]34051
    PremiumRevenue = [decimal]32337
    NetIncome = [decimal]632
    DA = [decimal]151
    Capex = [decimal]102
    SBC = [decimal]27
    Receivables = [decimal]-118
    Prepaids = [decimal]-25
    ClaimsPayable = [decimal]-157
    DueGovernment = [decimal]-467
    APAndOther = [decimal]-195
    DeferredRevenue = [decimal]-44
    IncomeTaxes = [decimal]-76
    NewDebtPrincipal = [decimal]1100
    DebtRepaymentsPrincipal = [decimal]360
    AcquisitionSpend = [decimal]245
}

$wcFields = @('Receivables','Prepaids','ClaimsPayable','DueGovernment','APAndOther','DeferredRevenue','IncomeTaxes')
function WCSource([System.Collections.IDictionary]$Row) {
    [decimal]$sum = 0
    foreach ($field in $wcFields) { $sum += [decimal]$Row[$field] }
    return $sum
}

$fy2025WcSource = WCSource $fy2025
$ytd2026WcSource = WCSource $ytd2026
$ytd2025WcSource = WCSource $ytd2025

$ttm = [ordered]@{}
foreach ($field in @('TotalRevenue','PremiumRevenue','NetIncome','DA','Capex','SBC','AcquisitionSpend')) {
    $ttm[$field] = [decimal]$fy2025[$field] + [decimal]$ytd2026[$field] - [decimal]$ytd2025[$field]
}
$ttm.WCSource = $fy2025WcSource + $ytd2026WcSource - $ytd2025WcSource
$ttm.WCInvestment = -$ttm.WCSource
$ttm.NetBorrowing = ($fy2025.NewDebtPrincipal - $fy2025.DebtRepaymentsPrincipal) +
    ($ytd2026.NewDebtPrincipal - $ytd2026.DebtRepaymentsPrincipal) -
    ($ytd2025.NewDebtPrincipal - $ytd2025.DebtRepaymentsPrincipal)

# Owner cash flow follows the specified policy. SBC is already expensed in net
# income and is not added back. Business-combination cash is separately treated
# as identified reinvestment; TTM acquisition spend happens to be zero.
$ttm.OwnerCashFlow = $ttm.NetIncome + $ttm.DA - $ttm.Capex -
    $ttm.WCInvestment - $ttm.AcquisitionSpend + $ttm.NetBorrowing

function PeriodOwnerCashFlow(
    [System.Collections.IDictionary]$Row,
    [decimal]$WorkingCapitalInvestment
) {
    $netBorrowing = ([decimal]$Row.NewDebtPrincipal - [decimal]$Row.DebtRepaymentsPrincipal)
    return [decimal]$Row.NetIncome + [decimal]$Row.DA - [decimal]$Row.Capex -
        $WorkingCapitalInvestment - [decimal]$Row.AcquisitionSpend + $netBorrowing
}
$fy2025WcInvestment = -$fy2025WcSource
$ytd2026WcInvestment = -$ytd2026WcSource
$ytd2025WcInvestment = -$ytd2025WcSource
$fy2025OwnerCashFlow = PeriodOwnerCashFlow $fy2025 $fy2025WcInvestment
$ytd2026OwnerCashFlow = PeriodOwnerCashFlow $ytd2026 $ytd2026WcInvestment
$ytd2025OwnerCashFlow = PeriodOwnerCashFlow $ytd2025 $ytd2025WcInvestment

Write-Output "`nTTM bridge (FY2025 + 9M26 - 9M25)"
foreach ($field in @('TotalRevenue','PremiumRevenue','NetIncome','DA','Capex','SBC','WCSource','WCInvestment','AcquisitionSpend','NetBorrowing','OwnerCashFlow')) {
    Write-Output ('{0,-22} {1,12:N0}' -f $field, [double]$ttm[$field])
}
Write-Output ('WC source components: FY2025 {0:N0}; 9M26 {1:N0}; 9M25 {2:N0}' -f [double]$fy2025WcSource, [double]$ytd2026WcSource, [double]$ytd2025WcSource)
Write-Output ('Period owner cash flow: FY2025 {0:N0}; 9M26 {1:N0}; 9M25 {2:N0}; check {3:N0}' -f
    [double]$fy2025OwnerCashFlow, [double]$ytd2026OwnerCashFlow,
    [double]$ytd2025OwnerCashFlow,
    [double]($fy2025OwnerCashFlow + $ytd2026OwnerCashFlow - $ytd2025OwnerCashFlow))

$history = @(
    [ordered]@{ Year=2021; Premium=[decimal]26855; Revenue=[decimal]27771; Medical=[decimal]23704; GAndA=[decimal]2068; DA=[decimal]131; Capex=[decimal]77; SBC=[decimal]72; OpIncome=[decimal]1020; NetIncome=[decimal]659; WCSource=[decimal]1223; Acq=[decimal]129; EndingEquity=[decimal]2630; BeginningEquity=[decimal]2096; Buybacks=[decimal]128 },
    [ordered]@{ Year=2022; Premium=[decimal]30883; Revenue=[decimal]31974; Medical=[decimal]27175; GAndA=[decimal]2311; DA=[decimal]176; Capex=[decimal]91; SBC=[decimal]103; OpIncome=[decimal]1173; NetIncome=[decimal]792; WCSource=[decimal]-448; Acq=[decimal]134; EndingEquity=[decimal]2964; BeginningEquity=[decimal]2630; Buybacks=[decimal]400 },
    [ordered]@{ Year=2023; Premium=[decimal]32529; Revenue=[decimal]34072; Medical=[decimal]28669; GAndA=[decimal]2462; DA=[decimal]171; Capex=[decimal]84; SBC=[decimal]115; OpIncome=[decimal]1573; NetIncome=[decimal]1091; WCSource=[decimal]314; Acq=[decimal]3; EndingEquity=[decimal]4215; BeginningEquity=[decimal]2964; Buybacks=[decimal]0 },
    [ordered]@{ Year=2024; Premium=[decimal]38627; Revenue=[decimal]40650; Medical=[decimal]34428; GAndA=[decimal]2743; DA=[decimal]186; Capex=[decimal]100; SBC=[decimal]116; OpIncome=[decimal]1707; NetIncome=[decimal]1179; WCSource=[decimal]-898; Acq=[decimal]344; EndingEquity=[decimal]4496; BeginningEquity=[decimal]4215; Buybacks=[decimal]1000 },
    [ordered]@{ Year=2025; Premium=[decimal]43052; Revenue=[decimal]45426; Medical=[decimal]39488; GAndA=[decimal]3009; DA=[decimal]195; Capex=[decimal]101; SBC=[decimal]47; OpIncome=[decimal]781; NetIncome=[decimal]472; WCSource=$fy2025WcSource; Acq=[decimal]245; EndingEquity=[decimal]4069; BeginningEquity=[decimal]4496; Buybacks=[decimal]1000 }
)

Write-Output "`nFive-year operating and reinvestment ratios"
Write-Output 'Year  MCR     OpMar   NetMar  Capex/Rev  D&A/Rev  WCInv/Rev  SBC/Rev  ROE'
foreach ($row in $history) {
    $wcInvestment = -[decimal]$row.WCSource
    $avgEquity = ([decimal]$row.BeginningEquity + [decimal]$row.EndingEquity) / [decimal]2
    Write-Output ('{0}  {1,7} {2,7} {3,7} {4,10} {5,8} {6,10} {7,8} {8,7}' -f
        $row.Year,
        (FmtPct (Pct $row.Medical $row.Premium)),
        (FmtPct (Pct $row.OpIncome $row.Revenue)),
        (FmtPct (Pct $row.NetIncome $row.Revenue)),
        (FmtPct (Pct $row.Capex $row.Revenue)),
        (FmtPct (Pct $row.DA $row.Revenue)),
        (FmtPct (Pct $wcInvestment $row.Revenue)),
        (FmtPct (Pct $row.SBC $row.Revenue)),
        (FmtPct (Pct $row.NetIncome $avgEquity)))
}

$totalAcq = [decimal]0
$totalBuybacks = [decimal]0
foreach ($row in $history) {
    $totalAcq += [decimal]$row.Acq
    $totalBuybacks += [decimal]$row.Buybacks
}
Write-Output "`nFive-year cash deployment"
Write-Output ('Business combinations: {0:N0}' -f [double]$totalAcq)
Write-Output ('Share repurchases:    {0:N0}' -f [double]$totalBuybacks)

# FY2025 segment unit approximations. Average membership uses only year-end
# points because member-months are not disclosed; Marketplace seasonality and
# intra-year acquisitions make these explicitly rough indicators.
$segments = @(
    [ordered]@{ Name='Medicaid'; Premium=[decimal]32240; Margin=[decimal]2652; Members2024=[decimal]4.890; Members2025=[decimal]4.568 },
    [ordered]@{ Name='Medicare'; Premium=[decimal]6235; Margin=[decimal]475; Members2024=[decimal]0.242; Members2025=[decimal]0.262 },
    [ordered]@{ Name='Marketplace'; Premium=[decimal]4487; Margin=[decimal]423; Members2024=[decimal]0.403; Members2025=[decimal]0.655 }
)
Write-Output "`nFY2025 segment unit approximations (endpoint-average membership)"
Write-Output 'Segment       Avg members(m)  Premium PMPM  Margin PMPM  Margin %'
foreach ($segment in $segments) {
    $avgMembers = ($segment.Members2024 + $segment.Members2025) / [decimal]2
    $premiumPmpm = $segment.Premium * [decimal]1000000 / ($avgMembers * [decimal]1000000 * [decimal]12)
    $marginPmpm = $segment.Margin * [decimal]1000000 / ($avgMembers * [decimal]1000000 * [decimal]12)
    Write-Output ('{0,-13} {1,14:N3} {2,13:N2} {3,12:N2} {4,9}' -f $segment.Name, [double]$avgMembers, [double]$premiumPmpm, [double]$marginPmpm, (FmtPct (Pct $segment.Margin $segment.Premium)))
}

# Peer-scale context. Membership dates are FY2025 year-end; the CMS denominator
# is July 1, 2024, so the denominator comparison is directional, not a true
# contemporaneous market share.
$peerMembers = [ordered]@{
    Centene = [decimal]12.5184
    Elevance = [decimal]8.5000
    UnitedHealth = [decimal]7.4000
    Molina = [decimal]4.5680
    CVS = [decimal]2.3250
}
[decimal]$peerTotal = 0
foreach ($name in $peerMembers.Keys) { $peerTotal += $peerMembers[$name] }
$cmsComprehensive2024 = [decimal]66.418633
Write-Output "`nFY2025 Medicaid membership scale"
Write-Output ('Five-public-company total: {0:N4}m' -f [double]$peerTotal)
foreach ($name in $peerMembers.Keys) {
    Write-Output ('{0,-13} {1,8:N4}m; {2,7} of five-company total; {3,7} of CMS Jul-2024 comprehensive-MCO denominator' -f
        $name, [double]$peerMembers[$name], (FmtPct (Pct $peerMembers[$name] $peerTotal)), (FmtPct (Pct $peerMembers[$name] $cmsComprehensive2024)))
}

# Balance-sheet and share-count judgments.
$parentCashInvestments = [decimal]608
$minimumParentLiquidity = [decimal]400
$excessParentAssets = $parentCashInvestments - $minimumParentLiquidity
$coverShares = [decimal]52.2
$q3IncrementalDilution = [decimal]0.3
$valuationShares = $coverShares + $q3IncrementalDilution
Write-Output "`nBalance sheet and shares"
Write-Output ('Parent cash/investments: {0:N0}' -f [double]$parentCashInvestments)
Write-Output ('Minimum parent liquidity judgment: {0:N0}' -f [double]$minimumParentLiquidity)
Write-Output ('Excess parent assets: {0:N0} ({1:N2}/share)' -f [double]$excessParentAssets, [double]($excessParentAssets / $valuationShares))
Write-Output ('Valuation diluted shares: {0:N1} = {1:N1} cover shares + {2:N1} Q3 incremental dilution' -f [double]$valuationShares, [double]$coverShares, [double]$q3IncrementalDilution)

# TTM unusual-item roll-forward. Acquisition and other litigation/termination
# charges are within G&A; impairment is a separate operating line. Amortization
# is shown for completeness but is not treated as non-recurring in owner cash
# flow because the D&A bridge already adds it back.
$ttmAcquisitionCosts = [decimal]55 + [decimal]33 - [decimal]46
$ttmImpairment = [decimal]0 + [decimal]93 - [decimal]0
$ttmOtherCharges = [decimal]1 + [decimal]21 - [decimal]1
$ttmAmortization = [decimal]91 + [decimal]29 - [decimal]73
$ttmUnusualPretaxExAmortization = $ttmAcquisitionCosts + $ttmImpairment + $ttmOtherCharges
Write-Output "`nTTM unusual items (FY2025 + 9M26 - 9M25)"
Write-Output ('Acquisition costs:                 {0:N0}' -f [double]$ttmAcquisitionCosts)
Write-Output ('MAPD-exit impairment:              {0:N0}' -f [double]$ttmImpairment)
Write-Output ('Other litigation/termination:      {0:N0}' -f [double]$ttmOtherCharges)
Write-Output ('Unusual pre-tax total ex-amort.:    {0:N0}' -f [double]$ttmUnusualPretaxExAmortization)
Write-Output ('Acquired-intangible amortization:   {0:N0}' -f [double]$ttmAmortization)

# FY2025 regulated-subsidiary capitalization per year-end member. This capital
# is not a parent excess asset because transfers are subject to state approval.
$fy2025StatutorySurplus = [decimal]4600
$fy2025RequiredStatutoryCapital = [decimal]3100
$fy2025Members = [decimal]5.491
$statutorySurplusPerMember = $fy2025StatutorySurplus * [decimal]1000000 / ($fy2025Members * [decimal]1000000)
$requiredCapitalPerMember = $fy2025RequiredStatutoryCapital * [decimal]1000000 / ($fy2025Members * [decimal]1000000)
$surplusAboveRequirementPerMember = ($fy2025StatutorySurplus - $fy2025RequiredStatutoryCapital) * [decimal]1000000 / ($fy2025Members * [decimal]1000000)
Write-Output "`nFY2025 regulated capital per member"
Write-Output ('Statutory surplus:            {0:N2}' -f [double]$statutorySurplusPerMember)
Write-Output ('Required statutory capital:   {0:N2}' -f [double]$requiredCapitalPerMember)
Write-Output ('Surplus above requirement:     {0:N2}' -f [double]$surplusAboveRequirementPerMember)

# Contractual annual coupon on the five senior-note tranches outstanding at
# September 30, 2026 (principal basis, before issuance-cost amortization).
$annualNoteCoupon = [decimal]800 * [decimal]0.04375 +
    [decimal]650 * [decimal]0.03875 +
    [decimal]850 * [decimal]0.065 +
    [decimal]750 * [decimal]0.03875 +
    [decimal]750 * [decimal]0.0625
Write-Output "`nDebt service"
Write-Output ('Contractual annual senior-note coupon: {0:N3}' -f [double]$annualNoteCoupon)

# Reconciliation assertions: fail loudly if any key published/derived result changes.
if ($ttm.TotalRevenue -ne [decimal]44127) { throw 'TTM total revenue mismatch.' }
if ($ttm.PremiumRevenue -ne [decimal]41588) { throw 'TTM premium revenue mismatch.' }
if ($ttm.NetIncome -ne [decimal]-48) { throw 'TTM net income mismatch.' }
if ($ttm.DA -ne [decimal]161) { throw 'TTM D&A mismatch.' }
if ($ttm.Capex -ne [decimal]93) { throw 'TTM capex mismatch.' }
if ($ttm.WCInvestment -ne [decimal]-90) { throw 'TTM working-capital investment mismatch.' }
if ($ttm.NetBorrowing -ne [decimal]110) { throw 'TTM net borrowing mismatch.' }
if ($ttm.OwnerCashFlow -ne [decimal]220) { throw 'TTM owner cash flow mismatch.' }
if (($fy2025OwnerCashFlow + $ytd2026OwnerCashFlow - $ytd2025OwnerCashFlow) -ne $ttm.OwnerCashFlow) { throw 'Period owner-cash-flow roll-forward mismatch.' }
if ($ttmUnusualPretaxExAmortization -ne [decimal]156) { throw 'TTM unusual-item mismatch.' }
if ($annualNoteCoupon -ne [decimal]191.375) { throw 'Annual note-coupon mismatch.' }

Write-Output "`nAll reconciliation assertions passed."
