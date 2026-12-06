$ErrorActionPreference = 'Stop'

# Synopsys research-stage calculations. All financial inputs are USD thousands
# except shares (millions), ratios, and per-share amounts. Filing inputs are
# stated explicitly so later stages can change and rerun them.

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$num, [decimal]$den) { return [math]::Round([double](($num / $den) * (D '100')), 2) }
function Fmt([decimal]$x) { return $x.ToString('N3', [Globalization.CultureInfo]::InvariantCulture) }

# Required known-value test of decimal arithmetic.
$decimalTest = (D '0.1') + (D '0.2')
if ($decimalTest -ne (D '0.3')) { throw "Decimal arithmetic test failed" }
Write-Output "Decimal test: 0.1 + 0.2 = $decimalTest"

# Latest annual filing (FY ended 2025-10-31), latest 9M filing (ended
# 2026-07-31), and corresponding prior-year 9M comparative.
$fy25 = [ordered]@{
    Revenue = D '7054178'; NetIncomeAttributable = D '1332220'; DA = D '660430'
    Capex = D '169454'; SBC = D '893294'; CFO = D '1518608'
    AR = D '-174140'; Inventory = D '-22517'; PrepaidCurrent = D '66918'
    OtherLongTermAssets = D '-481376'; APAccrued = D '-13487'; DeferredRevenue = D '235261'
    DebtProceeds = D '14329340'; DebtRepayment = D '863637'
}
$ytd26 = [ordered]@{
    Revenue = D '7161605'; NetIncomeAttributable = D '627863'; DA = D '1362021'
    Capex = D '156089'; SBC = D '712631'; CFO = D '2298603'
    AR = D '165337'; Inventory = D '-133944'; PrepaidCurrent = D '-70709'
    OtherLongTermAssets = D '-125304'; APAccrued = D '90610'; DeferredRevenue = D '116166'
    DebtProceeds = D '0'; DebtRepayment = D '3463726'
}
$ytd25 = [ordered]@{
    Revenue = D '4799318'; NetIncomeAttributable = D '883524'; DA = D '211307'
    Capex = D '134908'; SBC = D '655909'; CFO = D '878870'
    AR = D '-27989'; Inventory = D '-34068'; PrepaidCurrent = D '120348'
    OtherLongTermAssets = D '-427793'; APAccrued = D '31384'; DeferredRevenue = D '-19932'
    DebtProceeds = D '14329340'; DebtRepayment = D '2579'
}

function NarrowWcInvestment($p) {
    # Cash-flow statement signs: positive is a source of cash. Investment is
    # the negative of AR + inventory + other current + AP/accrued + deferred revenue.
    return -($p.AR + $p.Inventory + $p.PrepaidCurrent + $p.APAccrued + $p.DeferredRevenue)
}
function ExpandedOperatingInvestment($p) {
    # Sensitivity that also includes "other long-term assets," which contains
    # capitalized contract costs but is not limited to them.
    return -($p.AR + $p.Inventory + $p.PrepaidCurrent + $p.OtherLongTermAssets + $p.APAccrued + $p.DeferredRevenue)
}
function NetBorrowing($p) { return $p.DebtProceeds - $p.DebtRepayment }
function Ttm([decimal]$fy, [decimal]$cur, [decimal]$prior) { return $fy + $cur - $prior }

$ttm = [ordered]@{}
foreach ($line in @('Revenue','NetIncomeAttributable','DA','Capex','SBC','CFO')) {
    $ttm[$line] = Ttm $fy25[$line] $ytd26[$line] $ytd25[$line]
}
$fy25Narrow = NarrowWcInvestment $fy25
$ytd26Narrow = NarrowWcInvestment $ytd26
$ytd25Narrow = NarrowWcInvestment $ytd25
$ttm.NarrowWcInvestment = Ttm $fy25Narrow $ytd26Narrow $ytd25Narrow
$ttm.ExpandedOperatingInvestment = Ttm (ExpandedOperatingInvestment $fy25) (ExpandedOperatingInvestment $ytd26) (ExpandedOperatingInvestment $ytd25)
$ttm.NetBorrowing = Ttm (NetBorrowing $fy25) (NetBorrowing $ytd26) (NetBorrowing $ytd25)
$ttm.MechanicalOwnerCashBeforeOtherReinvestment = $ttm.NetIncomeAttributable + $ttm.DA - $ttm.Capex - $ttm.NarrowWcInvestment + $ttm.NetBorrowing
$ttm.MechanicalOwnerCashUsingExpandedOperatingInvestment = $ttm.NetIncomeAttributable + $ttm.DA - $ttm.Capex - $ttm.ExpandedOperatingInvestment + $ttm.NetBorrowing

Write-Output "`nTTM bridge (FY25 + 9M26 - 9M25):"
foreach ($line in $ttm.Keys) { Write-Output ("{0}: {1}" -f $line, (Fmt $ttm[$line])) }
Write-Output ("Narrow WC components: FY25 {0}; 9M26 {1}; 9M25 {2}" -f (Fmt $fy25Narrow),(Fmt $ytd26Narrow),(Fmt $ytd25Narrow))
Write-Output ("Expanded operating-investment sensitivity: FY25 {0}; 9M26 {1}; 9M25 {2}" -f (Fmt (ExpandedOperatingInvestment $fy25)),(Fmt (ExpandedOperatingInvestment $ytd26)),(Fmt (ExpandedOperatingInvestment $ytd25)))

# Five filed fiscal years. FY21-FY22 include the later-divested Software
# Integrity business. FY23-FY25 revenue and operating income are recast to
# continuing operations. D&A and capex for FY23-FY24 remove disclosed Software
# Integrity amounts; working-capital movements cannot be similarly separated.
$history = @(
    [ordered]@{Year=2021; Revenue=D '4204193'; GrossProfit=D '3342416'; OperatingIncome=D '734790'; DA=D '203676'; Capex=D '93764'; SBC=D '345272'; AR=D '201706'; Inventory=D '-48046'; PrepaidCurrent=D '-102174'; APAccrued=D '125133'; DeferredRevenue=D '160325'},
    [ordered]@{Year=2022; Revenue=D '5081542'; GrossProfit=D '4017845'; OperatingIncome=D '1162038'; DA=D '228405'; Capex=D '136589'; SBC=D '459029'; AR=D '-251390'; Inventory=D '1320'; PrepaidCurrent=D '-89983'; APAccrued=D '-34066'; DeferredRevenue=D '414251'},
    [ordered]@{Year=2023; Revenue=D '5318014'; GrossProfit=D '4287171'; OperatingIncome=D '1273239'; DA=D '195149'; Capex=D '186386'; SBC=D '513094'; AR=D '-178432'; Inventory=D '-123752'; PrepaidCurrent=D '-106396'; APAccrued=D '170496'; DeferredRevenue=D '-113435'},
    [ordered]@{Year=2024; Revenue=D '6127436'; GrossProfit=D '4882147'; OperatingIncome=D '1355711'; DA=D '278748'; Capex=D '138013'; SBC=D '657935'; AR=D '-103460'; Inventory=D '-51449'; PrepaidCurrent=D '-410432'; APAccrued=D '187564'; DeferredRevenue=D '8641'},
    [ordered]@{Year=2025; Revenue=D '7054178'; GrossProfit=D '5430629'; OperatingIncome=D '914927'; DA=D '660430'; Capex=D '169454'; SBC=D '893294'; AR=D '-174140'; Inventory=D '-22517'; PrepaidCurrent=D '66918'; APAccrued=D '-13487'; DeferredRevenue=D '235261'}
)

Write-Output "`nFive-year ratios:"
Write-Output "Year | Gross margin | Operating margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue"
foreach ($h in $history) {
    $wc = NarrowWcInvestment $h
    Write-Output ("{0} | {1}% | {2}% | {3}% | {4}% | {5}% | {6}%" -f $h.Year,(Pct $h.GrossProfit $h.Revenue),(Pct $h.OperatingIncome $h.Revenue),(Pct $h.DA $h.Revenue),(Pct $h.Capex $h.Revenue),(Pct $wc $h.Revenue),(Pct $h.SBC $h.Revenue))
}

# Annual segment table and unallocated reconciliation.
$segments = @(
    [ordered]@{Name='Design Automation'; Rev25=D '5302340'; Rev24=D '4221122'; OI25=D '2213526'; OI24=D '1631885'},
    [ordered]@{Name='Design IP'; Rev25=D '1751838'; Rev24=D '1906314'; OI25=D '419325'; OI24=D '730174'},
    [ordered]@{Name='Unallocated reconciling costs'; Rev25=D '0'; Rev24=D '0'; OI25=D '-1717924'; OI24=D '-1006348'}
)
Write-Output "`nAnnual segments:"
foreach ($s in $segments) { Write-Output ("{0}: revenue FY25 {1}, FY24 {2}; profit FY25 {3}, FY24 {4}" -f $s.Name,(Fmt $s.Rev25),(Fmt $s.Rev24),(Fmt $s.OI25),(Fmt $s.OI24)) }
Write-Output ("Consolidated operating income check: FY25 {0}; FY24 {1}" -f (Fmt (($segments | ForEach-Object {$_.OI25} | Measure-Object -Sum).Sum)),(Fmt (($segments | ForEach-Object {$_.OI24} | Measure-Object -Sum).Sum)))

# Balance sheet and valuation-date share bridge.
$cash = D '3606286'; $shortInvestments = D '1383'; $minimumOperatingCash = D '1500000'
$debtCarrying = D '10037360'; $restrictedCash = D '4490'
$excessCash = $cash + $shortInvestments - $minimumOperatingCash
$netDebtAfterExcess = $debtCarrying - $excessCash
$coverShares = D '191.636646'; $octoberAsrInitial = D '1.735'; $latestQuarterDilutive = D '0.783'
$valuationDilutedShares = $coverShares - $octoberAsrInitial + $latestQuarterDilutive
Write-Output "`nBalance sheet/share judgments:"
Write-Output ("Cash + short investments {0}; restricted cash excluded {1}; operating-cash judgment {2}; excess cash {3}; debt less excess cash {4}" -f (Fmt ($cash+$shortInvestments)),(Fmt $restrictedCash),(Fmt $minimumOperatingCash),(Fmt $excessCash),(Fmt $netDebtAfterExcess))
Write-Output ("Valuation diluted shares = cover {0} - Oct ASR initial {1} + latest-quarter dilution {2} = {3} million" -f (Fmt $coverShares),(Fmt $octoberAsrInitial),(Fmt $latestQuarterDilutive),(Fmt $valuationDilutedShares))

# Acquisition capital check (purchase consideration versus Ansys FY24 revenue).
$ansysPurchaseConsideration = D '34858480'
$ansysFy24Revenue = D '2544809'
Write-Output "`nAnsys purchase consideration / FY24 Ansys revenue: $([math]::Round([double]($ansysPurchaseConsideration/$ansysFy24Revenue),2))x"

# One-off arithmetic used in the normalization inventory.
$ttmDivestitureGainNetTransactionCosts = Ttm (D '508044') (D '380527') (D '-8299')
$ttmAcqDivestOperatingCosts = Ttm (D '254755') (D '62091') (D '218680')
$ttmAcquiredIntangibleAmortization = Ttm (D '504383') (D '1210292') (D '99193')
Write-Output "`nTTM normalization inventory:"
Write-Output ("Net divestiture-gain cash-flow adjustment: {0}" -f (Fmt $ttmDivestitureGainNetTransactionCosts))
Write-Output ("Acquisition/divestiture-related operating costs: {0}" -f (Fmt $ttmAcqDivestOperatingCosts))
Write-Output ("Acquired-intangible amortization (not automatically a one-off): {0}" -f (Fmt $ttmAcquiredIntangibleAmortization))
Write-Output "Restructuring charge: 236,340.000"

# Additional cross-checks for industry economics, geographic exposure, and
# capital allocation. These are derived from the primary-source inputs named
# in the research document.
$ttmGrossDivestitureGain = (D '548900') + (D '425400')
$ttmRelatedDivestitureCosts = (D '32600') + (D '44900')
$cadenceOperatingMarginPct = ((D '1492042') / (D '5296759')) * (D '100')
$cadenceResearchDevelopmentPct = ((D '1768772') / (D '5296759')) * (D '100')
$ansysFY24OperatingMarginPct = ((D '717888') / (D '2544809')) * (D '100')
$chinaRevenueShare9M26Pct = ((D '706951') / (D '7161605')) * (D '100')
$chinaRevenueShare9M25Pct = ((D '578742') / (D '4799318')) * (D '100')
$repurchasesFY21toFY23 = (D '753081') + (D '1135000') + (D '1160724')

Write-Output "`nAdditional derived cross-checks:"
Write-Output ("TTM gross regulatory/Processor-IP divestiture gains: {0}" -f (Fmt $ttmGrossDivestitureGain))
Write-Output ("TTM related divestiture operating costs: {0}" -f (Fmt $ttmRelatedDivestitureCosts))
Write-Output ("TTM net gain after those costs: {0}" -f (Fmt ($ttmGrossDivestitureGain - $ttmRelatedDivestitureCosts)))
Write-Output ("Cadence FY2025 operating margin: {0}%" -f ([math]::Round([double]$cadenceOperatingMarginPct,2)))
Write-Output ("Cadence FY2025 R&D/revenue: {0}%" -f ([math]::Round([double]$cadenceResearchDevelopmentPct,2)))
Write-Output ("Ansys FY2024 standalone operating margin: {0}%" -f ([math]::Round([double]$ansysFY24OperatingMarginPct,2)))
Write-Output ("China revenue share 9M FY2026: {0}%" -f ([math]::Round([double]$chinaRevenueShare9M26Pct,2)))
Write-Output ("China revenue share 9M FY2025: {0}%" -f ([math]::Round([double]$chinaRevenueShare9M25Pct,2)))
Write-Output ("Synopsys repurchases FY2021-FY2023: {0}" -f (Fmt $repurchasesFY21toFY23))
