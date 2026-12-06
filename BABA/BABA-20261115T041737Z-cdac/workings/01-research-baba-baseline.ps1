# Alibaba Group Holding Limited (BABA) research-stage baseline calculations.
# All currency inputs are RMB millions unless explicitly stated otherwise.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [math]::Round([double](100 * $Numerator / $Denominator), 2)
}

function Ttm([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return $FiscalYear + $CurrentYtd - $PriorYtd
}

# Required arithmetic sanity check.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }
"Sanity check: 2 + 3 = $known"

# TTM bridge: FY ended March 31, 2026 plus June 2026 quarter less June 2025 quarter.
$ttmInputs = [ordered]@{
    Revenue = [ordered]@{ FY = [decimal]1023670; Current = [decimal]268953; Prior = [decimal]247652 }
    NetIncomeAttributable = [ordered]@{ FY = [decimal]105904; Current = [decimal]10537; Prior = [decimal]43116 }
    DAProxy = [ordered]@{ FY = [decimal](37067 + 10051); Current = [decimal](11814 + 665); Prior = [decimal](6891 + 807) }
    Capex = [ordered]@{ FY = [decimal](126063 + 874); Current = [decimal]67678; Prior = [decimal]38676 }
    CFO = [ordered]@{ FY = [decimal]76213; Current = [decimal]22945; Prior = [decimal]20672 }
    SBCExpense = [ordered]@{ FY = [decimal]14821; Current = [decimal]3304; Prior = [decimal]3545 }
    OperatingIncome = [ordered]@{ FY = [decimal]50150; Current = [decimal]15161; Prior = [decimal]34988 }
    FreeCashFlowCompany = [ordered]@{ FY = [decimal]-46609; Current = [decimal]-44670; Prior = [decimal]-18815 }
}

"`nTTM bridge"
"Line|FY2026|June-2026 YTD|June-2025 YTD|TTM"
foreach ($line in $ttmInputs.Keys) {
    $x = $ttmInputs[$line]
    $ttm = Ttm $x.FY $x.Current $x.Prior
    "$line|$($x.FY)|$($x.Current)|$($x.Prior)|$ttm"
}

# Annual working-capital investment is the negative of the filing's aggregate
# cash-flow changes in the five disclosed operating asset/liability lines.
$history = @(
    [ordered]@{ FY = 2022; Revenue = [decimal]853062; OperatingIncome = [decimal]69638; NetIncome = [decimal]61959; Dep = [decimal]27808; Amort = [decimal]20257; CapexPPE = [decimal]53309; CapexInt = [decimal]15; WCPrepay = [decimal]-32496; WCTax = [decimal]-3526; WCPayables = [decimal]13327; WCMerchant = [decimal]-270; WCDeferred = [decimal]4815; SBC = [decimal]23971 },
    [ordered]@{ FY = 2023; Revenue = [decimal]868687; OperatingIncome = [decimal]100351; NetIncome = [decimal]72509; Dep = [decimal]27799; Amort = [decimal]19139; CapexPPE = [decimal]34330; CapexInt = [decimal]22; WCPrepay = [decimal]8605; WCTax = [decimal]-9214; WCPayables = [decimal]11159; WCMerchant = [decimal]-1450; WCDeferred = [decimal]4382; SBC = [decimal]30831 },
    [ordered]@{ FY = 2024; Revenue = [decimal]941168; OperatingIncome = [decimal]113350; NetIncome = [decimal]79741; Dep = [decimal]26640; Amort = [decimal]17864; CapexPPE = [decimal]32087; CapexInt = [decimal]842; WCPrepay = [decimal]-37621; WCTax = [decimal]-4764; WCPayables = [decimal]27126; WCMerchant = [decimal]-560; WCDeferred = [decimal]2070; SBC = [decimal]18546 },
    [ordered]@{ FY = 2025; Revenue = [decimal]996347; OperatingIncome = [decimal]140905; NetIncome = [decimal]129470; Dep = [decimal]29260; Amort = [decimal]13199; CapexPPE = [decimal]85972; CapexInt = [decimal]0; WCPrepay = [decimal]-50590; WCTax = [decimal]1968; WCPayables = [decimal]25873; WCMerchant = [decimal]-12463; WCDeferred = [decimal]11224; SBC = [decimal]15577 },
    [ordered]@{ FY = 2026; Revenue = [decimal]1023670; OperatingIncome = [decimal]50150; NetIncome = [decimal]105904; Dep = [decimal]37067; Amort = [decimal]10051; CapexPPE = [decimal]126063; CapexInt = [decimal]874; WCPrepay = [decimal]-67931; WCTax = [decimal]-1973; WCPayables = [decimal]37933; WCMerchant = [decimal]-38; WCDeferred = [decimal]9462; SBC = [decimal]14821 }
)

"`nFive-year history and ratios"
"FY|Revenue|Operating income|Operating margin %|Net income|Net margin %|D&A proxy|D&A %|Capex|Capex %|WC investment|WC investment %|SBC expense|SBC %"
foreach ($x in $history) {
    $da = $x.Dep + $x.Amort
    $capex = $x.CapexPPE + $x.CapexInt
    $wcCashEffect = $x.WCPrepay + $x.WCTax + $x.WCPayables + $x.WCMerchant + $x.WCDeferred
    $wcInvestment = -$wcCashEffect
    "$($x.FY)|$($x.Revenue)|$($x.OperatingIncome)|$(Pct $x.OperatingIncome $x.Revenue)|$($x.NetIncome)|$(Pct $x.NetIncome $x.Revenue)|$da|$(Pct $da $x.Revenue)|$capex|$(Pct $capex $x.Revenue)|$wcInvestment|$(Pct $wcInvestment $x.Revenue)|$($x.SBC)|$(Pct $x.SBC $x.Revenue)"
}

# Latest annual reportable segments. Adjusted EBITA is Alibaba's filed segment-profit measure.
$segments = @(
    [ordered]@{ Name = 'China E-commerce'; Rev26 = [decimal]554217; Rev25 = [decimal]508380; Ebita26 = [decimal]107509; Ebita25 = [decimal]193223 },
    [ordered]@{ Name = 'International Digital Commerce'; Rev26 = [decimal]144170; Rev25 = [decimal]132300; Ebita26 = [decimal]-2051; Ebita25 = [decimal]-15137 },
    [ordered]@{ Name = 'Cloud Intelligence'; Rev26 = [decimal]158132; Rev25 = [decimal]118028; Ebita26 = [decimal]14265; Ebita25 = [decimal]10556 },
    [ordered]@{ Name = 'All others'; Rev26 = [decimal]254367; Rev25 = [decimal]338347; Ebita26 = [decimal]-35737; Ebita25 = [decimal]-9499 },
    [ordered]@{ Name = 'Unallocated'; Rev26 = [decimal]2340; Rev25 = [decimal]1924; Ebita26 = [decimal]-5150; Ebita25 = [decimal]-4337 },
    [ordered]@{ Name = 'Inter-segment elimination'; Rev26 = [decimal]-89556; Rev25 = [decimal]-102632; Ebita26 = [decimal]-2420; Ebita25 = [decimal]-1741 }
)

"`nAnnual segments"
"Segment|Revenue FY2026|Revenue FY2025|Adjusted EBITA FY2026|Adjusted EBITA FY2025|FY2026 margin %|FY2025 margin %"
foreach ($s in $segments) {
    $m26 = if ($s.Rev26 -ne 0) { Pct $s.Ebita26 $s.Rev26 } else { 'n/a' }
    $m25 = if ($s.Rev25 -ne 0) { Pct $s.Ebita25 $s.Rev25 } else { 'n/a' }
    "$($s.Name)|$($s.Rev26)|$($s.Rev25)|$($s.Ebita26)|$($s.Ebita25)|$m26|$m25"
}
$segmentRev26 = [decimal]0; $segmentRev25 = [decimal]0
foreach ($s in $segments) { $segmentRev26 += $s.Rev26; $segmentRev25 += $s.Rev25 }
"Segment revenue check FY2026=$segmentRev26; FY2025=$segmentRev25"

# June-quarter segments use the new post-year-end structure and therefore are
# presented separately rather than spliced into the annual segment series.
$juneSegments = @(
    [ordered]@{ Name = 'Alibaba E-commerce'; Rev26 = [decimal]205862; Rev25 = [decimal]198812; Ebita26 = [decimal]39749; Ebita25 = [decimal]39988 },
    [ordered]@{ Name = 'AI Cloud and Compute Services'; Rev26 = [decimal]48437; Rev25 = [decimal]33418; Ebita26 = [decimal]5628; Ebita25 = [decimal]2419 },
    [ordered]@{ Name = 'AI Labs and Applications'; Rev26 = [decimal]3338; Rev25 = [decimal]2882; Ebita26 = [decimal]-13861; Ebita25 = [decimal]-3224 },
    [ordered]@{ Name = 'All others'; Rev26 = [decimal]28803; Rev25 = [decimal]28629; Ebita26 = [decimal]-3343; Ebita25 = [decimal]687 },
    [ordered]@{ Name = 'Unallocated'; Rev26 = [decimal]783; Rev25 = [decimal]519; Ebita26 = [decimal]-163; Ebita25 = [decimal]-419 },
    [ordered]@{ Name = 'Inter-segment elimination'; Rev26 = [decimal]-18270; Rev25 = [decimal]-16608; Ebita26 = [decimal]-681; Ebita25 = [decimal]-607 }
)
"`nJune-quarter segments under new structure"
"Segment|Revenue June 2026|Revenue June 2025|Adjusted EBITA June 2026|Adjusted EBITA June 2025|June 2026 margin %|June 2025 margin %"
foreach ($s in $juneSegments) {
    "$($s.Name)|$($s.Rev26)|$($s.Rev25)|$($s.Ebita26)|$($s.Ebita25)|$(Pct $s.Ebita26 $s.Rev26)|$(Pct $s.Ebita25 $s.Rev25)"
}
$cloudIncrementalMargin = Pct ([decimal]14265 - [decimal]10556) ([decimal]158132 - [decimal]118028)
"Cloud FY2026 incremental adjusted-EBITA/revenue %|$cloudIncrementalMargin"

# TTM non-recurring reconciliation categories (reported on net-income basis).
$ttmInvestmentGain = Ttm ([decimal]-74416) ([decimal]-5364) ([decimal]-13128)
$ttmImpairmentAndOther = Ttm ([decimal]17746) ([decimal]9202) ([decimal]1013)
$ttmAmortAndImpairmentIntangibles = Ttm ([decimal]5079) ([decimal]665) ([decimal]807)
"`nTTM non-GAAP reconciliation categories"
"Investment disposal/revaluation gain (negative adjustment)|$ttmInvestmentGain"
"Impairment of goodwill/investments and others|$ttmImpairmentAndOther"
"Amortization and impairment of intangibles|$ttmAmortAndImpairmentIntangibles"

# Balance sheet and valuation-date share count.
$unrestrictedLiquidity = [decimal]474505
$minimumOperatingLiquidity = [decimal]150000
$excessLiquidity = $unrestrictedLiquidity - $minimumOperatingLiquidity
$restrictedCash = [decimal]42585
$equityAndOtherInvestments = [decimal]88130 + [decimal]343018
$otherTreasuryInvestments = $unrestrictedLiquidity - [decimal]142914 - [decimal]154653
$investmentsOutsideUnrestrictedLiquidity = $equityAndOtherInvestments - $otherTreasuryInvestments
$equityMethodInvestees = [decimal]203207
$debtCarrying = [decimal]30614 + [decimal]56007 + [decimal]115716 + [decimal]54905 + [decimal]9288

$issuedOrdinary = [decimal]19901959514
$optionsOrdinary = [decimal]27424000
$rsu2014Ordinary = [decimal]84019208
$rsu2024Ordinary = [decimal]108244861
$dilutedOrdinaryExConvertibles = $issuedOrdinary + $optionsOrdinary + $rsu2014Ordinary + $rsu2024Ordinary
$adsEquivalent = $dilutedOrdinaryExConvertibles / [decimal]8
$convertibleMaximumOrdinary = [decimal]519056000 + [decimal]173801552

"`nBalance sheet and shares"
"Unrestricted liquidity|$unrestrictedLiquidity"
"Minimum operating liquidity (judgment)|$minimumOperatingLiquidity"
"Excess liquidity before post-quarter placement|$excessLiquidity"
"Restricted cash excluded|$restrictedCash"
"Equity and other investments|$equityAndOtherInvestments"
"Other treasury investments included in unrestricted liquidity|$otherTreasuryInvestments"
"Equity/other investments outside unrestricted liquidity (restriction status not fully disclosed)|$investmentsOutsideUnrestrictedLiquidity"
"Equity-method investees|$equityMethodInvestees"
"Debt carrying value|$debtCarrying"
"Issued ordinary shares at 2026-10-31|$issuedOrdinary"
"Employee options and RSUs|$($optionsOrdinary + $rsu2014Ordinary + $rsu2024Ordinary)"
"Diluted ordinary shares excluding convertibles|$dilutedOrdinaryExConvertibles"
"ADS-equivalent diluted shares excluding convertibles|$adsEquivalent"
"Maximum ordinary shares from convertibles (excluded when debt is counted)|$convertibleMaximumOrdinary"
$march2023Ordinary = [decimal]20526017712
$march2026Ordinary = [decimal]18580374278
"Issued-share change March 2023 to March 2026 %|$(Pct ($march2026Ordinary - $march2023Ordinary) $march2023Ordinary)"
"Issued-share change March 2023 to October 2026 %|$(Pct ($issuedOrdinary - $march2023Ordinary) $march2023Ordinary)"

# Operating-liquidity judgment cross-check: months of TTM accrual operating costs.
$ttmRevenue = Ttm $ttmInputs.Revenue.FY $ttmInputs.Revenue.Current $ttmInputs.Revenue.Prior
$ttmOperatingIncome = Ttm $ttmInputs.OperatingIncome.FY $ttmInputs.OperatingIncome.Current $ttmInputs.OperatingIncome.Prior
$ttmAccrualOperatingCosts = $ttmRevenue - $ttmOperatingIncome
$monthsOfAccrualCosts = $minimumOperatingLiquidity / ($ttmAccrualOperatingCosts / [decimal]12)
"Minimum liquidity as months of TTM accrual operating costs|$([math]::Round([double]$monthsOfAccrualCosts, 2))"

# Selected owner-cash bridge availability checks. The June release does not disclose
# detailed WC movements or prior-quarter debt proceeds/repayments, so a full TTM
# owner-cash figure is deliberately not fabricated.
$fy2026WcInvestment = -([decimal]-67931 + [decimal]-1973 + [decimal]37933 + [decimal]-38 + [decimal]9462)
$fy2026NetBorrowing = [decimal]84228 - [decimal]78458 + [decimal]22276 + [decimal]10986
$ttmNetIncome = Ttm $ttmInputs.NetIncomeAttributable.FY $ttmInputs.NetIncomeAttributable.Current $ttmInputs.NetIncomeAttributable.Prior
$ttmDaProxy = Ttm $ttmInputs.DAProxy.FY $ttmInputs.DAProxy.Current $ttmInputs.DAProxy.Prior
$ttmCapex = Ttm $ttmInputs.Capex.FY $ttmInputs.Capex.Current $ttmInputs.Capex.Prior
$ttmOwnerCashPartial = $ttmNetIncome + $ttmDaProxy - $ttmCapex
"`nOwner-cash input availability"
"TTM owner-cash partial before working capital, other reinvestment, and net borrowing|$ttmOwnerCashPartial"
"FY2026 working-capital investment|$fy2026WcInvestment"
"FY2026 net borrowing|$fy2026NetBorrowing"
"June-2026 net bank borrowing|11005"
"TTM working-capital investment|not disclosed in quarterly release"
"TTM net borrowing|not reproducible because prior-year quarter debt flows are not disclosed"
