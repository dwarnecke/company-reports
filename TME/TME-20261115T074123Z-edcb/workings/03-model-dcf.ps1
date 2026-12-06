# Tencent Music Entertainment Group (TME) model-stage DCF
# Valuation date: 2026-11-15
# Units: RMB millions except ratios and per-ADS values.
# Source locators and assumption rationale are documented in the model-stage report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic check required by the analytical policy.
[decimal]$known = ([decimal]125 + [decimal]25) / [decimal]6
if ($known -ne [decimal]25) { throw 'Decimal arithmetic sanity check failed' }

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$value) { return [math]::Round([double]($value * (D '100')), 2) }
function R2([decimal]$value) { return [math]::Round($value, 2) }

# Common constants. The hurdle is the exact sum of the two required inputs.
[decimal]$treasury10y = D '0.0515'
[decimal]$impliedErp = D '0.0441'
[decimal]$r = $treasury10y + $impliedErp
[decimal]$fxRmbPerUsd = D '6.6760'
[decimal]$adsMillions = D '1566.196198'
[decimal]$excessLiquidity = D '36222'
[decimal]$separateInvestments = D '22844'
[decimal]$excessAssets = $excessLiquidity + $separateInvestments

# June 30, 2026 operating invested capital and financing share.
# Invested capital = common equity + NCI + debt - excess assets.
[decimal]$commonEquity = D '78272'
[decimal]$nciEquity = D '2801'
[decimal]$latestBalanceSheetDebt = D '16529'
[decimal]$openingInvestedCapital = $commonEquity + $nciEquity + $latestBalanceSheetDebt - $excessAssets
[decimal]$L = $latestBalanceSheetDebt / $openingInvestedCapital

# Opening operating-balance-sheet components.
[decimal]$openingOperatingCash = D '8000'
[decimal]$openingNetWorkingCapital = D '-6587'
[decimal]$openingLongTermOperatingCapital = $openingInvestedCapital - $openingOperatingCash - $openingNetWorkingCapital

# September 2026 notes are known after the latest balance sheet. The prospectus's
# as-adjusted carrying values are used for opening interest, while L remains the
# financing share from the latest filed balance sheet as required by policy.
[decimal]$openingDebtForInterest = D '23259'

# Latest-quarter annualized revenue run rate by disclosed revenue category.
[decimal]$runMembership = (D '4792') * (D '4')
[decimal]$runMarketing = (D '2813') * (D '4')
[decimal]$runSocial = ((D '8930') - (D '7605')) * (D '4')
[decimal]$runRevenue = $runMembership + $runMarketing + $runSocial

# Period 1 is built as the future half of Q4 2026, Q1-Q3 2027, and the
# first half of Q4 2027. The allocation uses TME's filed 2025 quarterly
# revenue seasonality and assumes even recognition within each Q4 stub.
[decimal]$fy2025Revenue = D '32902'
$seasonality = [ordered]@{
    CurrentQ4Stub = ((D '8644') / $fy2025Revenue) / (D '2')
    Q1 = (D '7358') / $fy2025Revenue
    Q2 = (D '8440') / $fy2025Revenue
    Q3 = (D '8460') / $fy2025Revenue
    NextQ4Stub = ((D '8644') / $fy2025Revenue) / (D '2')
}

$periodEnds = 1..10 | ForEach-Object { (Get-Date '2026-11-15').AddYears($_).ToString('yyyy-MM-dd') }
$interestRates = @('0.030','0.032','0.034','0.036','0.038','0.040','0.042','0.044','0.045','0.045') | ForEach-Object { D $_ }

function DecimalArray([string[]]$values) { return @($values | ForEach-Object { D $_ }) }

$outcomes = [ordered]@{
    O1 = [ordered]@{
        Name='Ecosystem flywheel'; Probability=D '0.24'
        Y1Membership=D '20600'; Y1Marketing=D '12500'; Y1Social=D '5000'
        P1MembershipVolumeGrowth=D '0.040'; MembershipVolumeGrowth=DecimalArray @('0.050','0.045','0.040','0.030','0.025','0.020','0.015','0.010','0.008')
        MembershipGrowth=DecimalArray @('0.09','0.08','0.07','0.06','0.055','0.05','0.045','0.035','0.030')
        MarketingGrowth=DecimalArray @('0.12','0.11','0.10','0.08','0.07','0.06','0.05','0.04','0.03')
        SocialGrowth=DecimalArray @('-0.04','-0.03','-0.02','-0.01','0.00','0.01','0.015','0.02','0.025')
        GrossMargin=DecimalArray @('0.445','0.450','0.455','0.460','0.465','0.465','0.460','0.455','0.450','0.445')
        OpexRatio=DecimalArray @('0.145','0.142','0.140','0.138','0.135','0.135','0.138','0.140','0.142','0.145')
        DARatio=DecimalArray @('0.048','0.047','0.045','0.043','0.041','0.040','0.039','0.038','0.036','0.035')
        CapexRatio=DecimalArray @('0.042','0.043','0.045','0.046','0.048','0.050','0.052','0.055','0.058','0.060')
        TaxRate=DecimalArray @('0.170','0.175','0.180','0.185','0.190','0.192','0.194','0.196','0.198','0.200')
        InitialOtherRates=DecimalArray @('0.005','0.006','0.008','0.010','0.012')
        WCFactor=D '0.10'; TerminalGrowth=D '0.025'; TerminalRONIC=D '0.090'
    }
    O2 = [ordered]@{
        Name='Premium defense'; Probability=D '0.50'
        Y1Membership=D '20000'; Y1Marketing=D '11600'; Y1Social=D '4800'
        P1MembershipVolumeGrowth=D '0.010'; MembershipVolumeGrowth=DecimalArray @('0.015','0.012','0.010','0.008','0.005','0.005','0.005','0.003','0.002')
        MembershipGrowth=DecimalArray @('0.05','0.045','0.04','0.035','0.030','0.028','0.025','0.023','0.021')
        MarketingGrowth=DecimalArray @('0.04','0.035','0.03','0.025','0.020','0.020','0.020','0.020','0.020')
        SocialGrowth=DecimalArray @('-0.08','-0.06','-0.04','-0.02','0.00','0.01','0.015','0.02','0.02')
        GrossMargin=DecimalArray @('0.440','0.440','0.438','0.435','0.432','0.430','0.428','0.425','0.423','0.420')
        OpexRatio=DecimalArray @('0.148','0.150','0.150','0.150','0.150','0.150','0.150','0.150','0.150','0.150')
        DARatio=DecimalArray @('0.048','0.047','0.045','0.043','0.041','0.040','0.039','0.038','0.036','0.035')
        CapexRatio=DecimalArray @('0.038','0.040','0.042','0.044','0.047','0.050','0.052','0.055','0.058','0.060')
        TaxRate=DecimalArray @('0.170','0.175','0.180','0.185','0.190','0.192','0.194','0.196','0.198','0.200')
        InitialOtherRates=DecimalArray @('0.003','0.004','0.005','0.007','0.010')
        WCFactor=D '0.10'; TerminalGrowth=D '0.020'; TerminalRONIC=D '0.080'
    }
    O3 = [ordered]@{
        Name='Traffic displacement'; Probability=D '0.22'
        Y1Membership=D '19000'; Y1Marketing=D '10900'; Y1Social=D '4750'
        P1MembershipVolumeGrowth=D '-0.040'; MembershipVolumeGrowth=DecimalArray @('-0.040','-0.020','-0.010','0.000','0.005','0.008','0.008','0.006','0.005')
        MembershipGrowth=DecimalArray @('-0.01','0.00','0.01','0.015','0.020','0.020','0.018','0.016','0.015')
        MarketingGrowth=DecimalArray @('-0.02','-0.01','0.00','0.01','0.015','0.020','0.018','0.016','0.015')
        SocialGrowth=DecimalArray @('-0.10','-0.08','-0.05','-0.03','-0.01','0.00','0.005','0.01','0.015')
        GrossMargin=DecimalArray @('0.425','0.400','0.390','0.385','0.380','0.378','0.375','0.373','0.370','0.368')
        OpexRatio=DecimalArray @('0.170','0.180','0.185','0.185','0.180','0.175','0.170','0.165','0.160','0.158')
        DARatio=DecimalArray @('0.048','0.047','0.045','0.042','0.038','0.035','0.033','0.032','0.031','0.030')
        CapexRatio=DecimalArray @('0.030','0.028','0.030','0.032','0.035','0.040','0.045','0.048','0.052','0.055')
        TaxRate=DecimalArray @('0.170','0.180','0.190','0.200','0.210','0.220','0.220','0.220','0.220','0.220')
        InitialOtherRates=DecimalArray @('0.002','0.002','0.003','0.005','0.008')
        WCFactor=D '0.10'; TerminalGrowth=D '0.015'; TerminalRONIC=D '0.060'
    }
    O4 = [ordered]@{
        Name='Operating restriction'; Probability=D '0.04'
        Y1Membership=D '19900'; Y1Marketing=D '11600'; Y1Social=D '4800'
        P1MembershipVolumeGrowth=D '0.005'; MembershipVolumeGrowth=DecimalArray @('-0.100','-0.040','0.005','0.010','0.010','0.010','0.008','0.005','0.002')
        MembershipGrowth=DecimalArray @('-0.12','-0.05','0.02','0.03','0.035','0.03','0.025','0.02','0.015')
        MarketingGrowth=DecimalArray @('-0.20','-0.10','0.02','0.03','0.04','0.035','0.03','0.02','0.015')
        SocialGrowth=DecimalArray @('-0.18','-0.08','0.02','0.03','0.03','0.03','0.025','0.02','0.015')
        GrossMargin=DecimalArray @('0.440','0.300','0.320','0.340','0.350','0.360','0.370','0.380','0.385','0.390')
        OpexRatio=DecimalArray @('0.150','0.300','0.250','0.220','0.200','0.185','0.175','0.170','0.165','0.160')
        DARatio=DecimalArray @('0.048','0.048','0.046','0.044','0.042','0.040','0.038','0.037','0.036','0.035')
        CapexRatio=DecimalArray @('0.038','0.020','0.025','0.035','0.040','0.045','0.050','0.053','0.057','0.060')
        TaxRate=DecimalArray @('0.170','0.180','0.190','0.200','0.210','0.220','0.220','0.220','0.220','0.220')
        InitialOtherRates=DecimalArray @('0.003','0.040','0.025','0.015','0.010')
        WCFactor=D '0.10'; TerminalGrowth=D '0.015'; TerminalRONIC=D '0.050'
    }
}

function ValueCashFlows($rows, $terminal, [decimal]$discountRate, [bool]$zeroNetBorrowing) {
    [decimal]$factor = D '1'
    [decimal]$pv = D '0'
    foreach ($row in $rows) {
        $factor = $factor * ((D '1') + $discountRate)
        [decimal]$cash = if ($zeroNetBorrowing) { $row.OwnerCash - $row.NetBorrowing } else { $row.OwnerCash }
        $pv += $cash / $factor
    }
    [decimal]$terminalCash = if ($zeroNetBorrowing) { $terminal.OwnerCash - $terminal.NetBorrowing } else { $terminal.OwnerCash }
    [decimal]$tv = $terminalCash / ($discountRate - $terminal.Growth)
    [decimal]$pvTv = $tv / $factor
    [decimal]$equity = $pv + $pvTv + $excessAssets
    return [pscustomobject]@{ PVExplicit=$pv; TerminalValue=$tv; PVTerminal=$pvTv; EquityValue=$equity; RmbPerAds=$equity/$adsMillions; UsdPerAds=($equity/$adsMillions)/$fxRmbPerUsd }
}

function BuildOutcome([string]$id, $a) {
    [decimal[]]$membership = @($a.Y1Membership)
    [decimal[]]$marketing = @($a.Y1Marketing)
    [decimal[]]$social = @($a.Y1Social)
    for ($i=1; $i -lt 10; $i++) {
        $membership += $membership[$i-1] * ((D '1') + $a.MembershipGrowth[$i-1])
        $marketing += $marketing[$i-1] * ((D '1') + $a.MarketingGrowth[$i-1])
        $social += $social[$i-1] * ((D '1') + $a.SocialGrowth[$i-1])
    }
    [decimal[]]$revenue = 0..9 | ForEach-Object { $membership[$_] + $marketing[$_] + $social[$_] }

    # Membership revenue driver decomposition. TME stopped publishing comparable
    # payer/ARPPU counts after Ximalaya, so these are volume and price/mix indices
    # rather than unsupported absolute user counts. Their product reproduces the
    # membership-revenue schedule exactly.
    [decimal[]]$memberVolumeIndex = @((D '100') * ((D '1') + $a.P1MembershipVolumeGrowth))
    [decimal]$p1MembershipRevenueGrowth = ($membership[0] / $runMembership) - (D '1')
    [decimal[]]$memberPriceIndex = @((D '100') * (((D '1') + $p1MembershipRevenueGrowth) / ((D '1') + $a.P1MembershipVolumeGrowth)))
    for ($i=1; $i -lt 10; $i++) {
        $memberVolumeIndex += $memberVolumeIndex[$i-1] * ((D '1') + $a.MembershipVolumeGrowth[$i-1])
        [decimal]$memberPriceGrowth = (((D '1') + $a.MembershipGrowth[$i-1]) / ((D '1') + $a.MembershipVolumeGrowth[$i-1])) - (D '1')
        $memberPriceIndex += $memberPriceIndex[$i-1] * ((D '1') + $memberPriceGrowth)
    }

    # Compute terminal balancing reinvestment first. No research-stage moat is
    # structural beyond year 10, so terminal RONIC is explicitly below r.
    [decimal]$terminalRevenue = $revenue[9] * ((D '1') + $a.TerminalGrowth)
    [decimal]$terminalEbitMargin = $a.GrossMargin[9] - $a.OpexRatio[9]
    [decimal]$terminalEbit = $terminalRevenue * $terminalEbitMargin
    [decimal]$terminalNopat = $terminalEbit * ((D '1') - $a.TaxRate[9])
    [decimal]$terminalReinvestmentRate = $a.TerminalGrowth / $a.TerminalRONIC
    [decimal]$terminalNetInvestmentTarget = $terminalNopat * $terminalReinvestmentRate
    [decimal]$terminalDA = $terminalRevenue * $a.DARatio[9]
    [decimal]$terminalCapex = $terminalRevenue * $a.CapexRatio[9]
    [decimal]$terminalWC = ($terminalRevenue - $revenue[9]) * $a.WCFactor
    [decimal]$terminalOther = $terminalNetInvestmentTarget - ($terminalCapex - $terminalDA + $terminalWC)
    [decimal]$terminalOtherRate = $terminalOther / $terminalRevenue
    if ($terminalOtherRate -lt 0) { throw "$id terminal other reinvestment became negative" }

    [decimal[]]$otherRates = @($a.InitialOtherRates)
    [decimal]$step = ($terminalOtherRate - $a.InitialOtherRates[4]) / (D '5')
    for ($i=1; $i -le 5; $i++) { $otherRates += $a.InitialOtherRates[4] + ($step * $i) }

    [decimal]$longTermCapital = $openingLongTermOperatingCapital
    [decimal]$netWorkingCapital = $openingNetWorkingCapital
    [decimal]$debt = $openingDebtForInterest
    [decimal]$priorRevenue = $runRevenue
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$grossProfit = $revenue[$i] * $a.GrossMargin[$i]
        [decimal]$opex = $revenue[$i] * $a.OpexRatio[$i]
        [decimal]$ebit = $grossProfit - $opex
        [decimal]$interest = $debt * $interestRates[$i]
        [decimal]$pbt = $ebit - $interest
        [decimal]$tax = if ($pbt -gt 0) { $pbt * $a.TaxRate[$i] } else { D '0' }
        [decimal]$netIncome = $pbt - $tax
        [decimal]$commonNetIncome = $netIncome * (D '0.973')
        [decimal]$da = $revenue[$i] * $a.DARatio[$i]
        [decimal]$capex = $revenue[$i] * $a.CapexRatio[$i]
        [decimal]$wc = ($revenue[$i] - $priorRevenue) * $a.WCFactor
        [decimal]$other = $revenue[$i] * $otherRates[$i]
        [decimal]$netInvestment = $capex - $da + $wc + $other
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $commonNetIncome + $da - $capex - $wc - $other + $netBorrowing
        [decimal]$openingLt = $longTermCapital
        [decimal]$openingNwc = $netWorkingCapital
        [decimal]$openingDebt = $debt
        $longTermCapital += $capex - $da + $other
        $netWorkingCapital += $wc
        [decimal]$investedCapital = $longTermCapital + $netWorkingCapital + $openingOperatingCash
        $debt += $netBorrowing

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]; Membership=$membership[$i]; MemberVolumeIndex=$memberVolumeIndex[$i]; MemberPriceIndex=$memberPriceIndex[$i]; Marketing=$marketing[$i]; Social=$social[$i]; Revenue=$revenue[$i]
            GrossMargin=$a.GrossMargin[$i]; OpexRatio=$a.OpexRatio[$i]; Ebit=$ebit; Interest=$interest; PBT=$pbt; Tax=$tax
            TaxRate=$a.TaxRate[$i]; NetIncome=$netIncome; CommonNetIncome=$commonNetIncome; SBC=$revenue[$i]*(D '0.020')
            DA=$da; Capex=$capex; WCInvestment=$wc; OtherReinvestment=$other; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OpeningLongTermCapital=$openingLt; EndingLongTermCapital=$longTermCapital; OpeningNWC=$openingNwc; EndingNWC=$netWorkingCapital
            OperatingCash=$openingOperatingCash; InvestedCapital=$investedCapital; OpeningDebt=$openingDebt; EndingDebt=$debt; OperatingEquity=$investedCapital-$debt
            InterestRate=$interestRates[$i]; OtherRate=$otherRates[$i]
        }
        $priorRevenue = $revenue[$i]
    }

    # Terminal year is period 10 grown once at g, with the same terminal ratios.
    [decimal]$terminalInterest = $debt * $interestRates[9]
    [decimal]$terminalPbt = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = if ($terminalPbt -gt 0) { $terminalPbt * $a.TaxRate[9] } else { D '0' }
    [decimal]$terminalNetIncome = $terminalPbt - $terminalTax
    [decimal]$terminalCommonNI = $terminalNetIncome * (D '0.973')
    [decimal]$terminalNetBorrowing = $L * $terminalNetInvestmentTarget
    [decimal]$terminalOwnerCash = $terminalCommonNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalInvestedCapital = $rows[9].InvestedCapital + $terminalNetInvestmentTarget
    [decimal]$terminalDebt = $debt + $terminalNetBorrowing
    $terminal = [pscustomobject]@{
        EndDate='2037-11-15'; Growth=$a.TerminalGrowth; Revenue=$terminalRevenue; GrossMargin=$a.GrossMargin[9]; OpexRatio=$a.OpexRatio[9]
        EBIT=$terminalEbit; NOPAT=$terminalNopat; Interest=$terminalInterest; Tax=$terminalTax; CommonNetIncome=$terminalCommonNI
        DA=$terminalDA; Capex=$terminalCapex; WCInvestment=$terminalWC; OtherReinvestment=$terminalOther; NetInvestment=$terminalNetInvestmentTarget
        ReinvestmentRate=$terminalReinvestmentRate; TargetRONIC=$a.TerminalRONIC; NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash
        InvestedCapital=$terminalInvestedCapital; Debt=$terminalDebt
    }
    [decimal]$balanceSheetRONIC = (($terminalNopat - ($rows[9].Ebit * ((D '1') - $rows[9].TaxRate))) / $terminalNetInvestmentTarget)
    $terminal | Add-Member -NotePropertyName BalanceSheetRONIC -NotePropertyValue $balanceSheetRONIC

    $value = ValueCashFlows $rows $terminal $r $false
    $valueNoBorrow = ValueCashFlows $rows $terminal $r $true
    $valueMinus100 = ValueCashFlows $rows $terminal ($r - (D '0.01')) $false
    $valuePlus100 = ValueCashFlows $rows $terminal ($r + (D '0.01')) $false

    # Pre-fade sensitivity: retain P5 total growth and P5 owner-cash margin through
    # P10 and the terminal rather than fading the detailed ratios.
    [decimal]$factor = D '1'
    [decimal]$holdPv = D '0'
    for ($i=0; $i -lt 5; $i++) {
        $factor *= ((D '1') + $r)
        $holdPv += $rows[$i].OwnerCash / $factor
    }
    [decimal]$holdGrowth = ($rows[4].Revenue / $rows[3].Revenue) - (D '1')
    [decimal]$holdOwnerMargin = $rows[4].OwnerCash / $rows[4].Revenue
    [decimal]$holdRevenue = $rows[4].Revenue
    for ($i=5; $i -lt 10; $i++) {
        $holdRevenue *= ((D '1') + $holdGrowth)
        [decimal]$holdCash = $holdRevenue * $holdOwnerMargin
        $factor *= ((D '1') + $r)
        $holdPv += $holdCash / $factor
    }
    [decimal]$holdTerminalCash = $holdRevenue * ((D '1') + $holdGrowth) * $holdOwnerMargin
    [decimal]$holdTv = $holdTerminalCash / ($r - $holdGrowth)
    [decimal]$holdEquity = $holdPv + ($holdTv / $factor) + $excessAssets
    $holdValue = [pscustomobject]@{ Growth=$holdGrowth; OwnerCashMargin=$holdOwnerMargin; EquityValue=$holdEquity; RmbPerAds=$holdEquity/$adsMillions; UsdPerAds=($holdEquity/$adsMillions)/$fxRmbPerUsd }

    $period1Components = [ordered]@{}
    foreach ($key in $seasonality.Keys) { $period1Components[$key] = $rows[0].Revenue * $seasonality[$key] }
    return [pscustomobject]@{ ID=$id; Name=$a.Name; Probability=$a.Probability; Rows=$rows; Terminal=$terminal; Value=$value; ValueNoBorrow=$valueNoBorrow; ValueMinus100=$valueMinus100; ValuePlus100=$valuePlus100; HoldValue=$holdValue; Period1Components=$period1Components }
}

$models = [ordered]@{}
foreach ($id in $outcomes.Keys) { $models[$id] = BuildOutcome $id $outcomes[$id] }

[decimal]$probabilitySum = D '0'
[decimal]$weightedRmb = D '0'
[decimal]$weightedUsd = D '0'
foreach ($id in $models.Keys) {
    $probabilitySum += $models[$id].Probability
    $weightedRmb += $models[$id].Probability * $models[$id].Value.RmbPerAds
    $weightedUsd += $models[$id].Probability * $models[$id].Value.UsdPerAds
}
if ([math]::Abs([double]($probabilitySum - (D '1'))) -gt 0.000000001) { throw "Probabilities do not sum to one: $probabilitySum" }

"Known decimal test: (125 + 25) / 6 = $known"
"Rate: $treasury10y + $impliedErp = $r"
"Opening invested capital: $openingInvestedCapital"
"L: $latestBalanceSheetDebt / $openingInvestedCapital = $L ($(Pct $L)%)"
"Excess assets: $excessAssets"
"Run-rate revenue: $runRevenue"

foreach ($id in $models.Keys) {
    $m = $models[$id]
    ""
    "$id $($m.Name)"
    "Period 1 components: Nov16-Dec31 2026 $(R2 $m.Period1Components.CurrentQ4Stub); Q1 2027 $(R2 $m.Period1Components.Q1); Q2 2027 $(R2 $m.Period1Components.Q2); Q3 2027 $(R2 $m.Period1Components.Q3); Oct1-Nov15 2027 $(R2 $m.Period1Components.NextQ4Stub); total $(R2 $m.Rows[0].Revenue)"
    "Period | End | Membership | Volume index | Price/mix index | Marketing/consumption | Social/other | Revenue | Gross margin | Core EBIT | Interest | Tax | Common NI | D&A | Capex | WC invest | Other reinvest | Net borrowing | Owner cash | Invested capital | Debt"
    foreach ($x in $m.Rows) {
        "{0} | {1} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2}% | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:N2} | {14:N2} | {15:N2} | {16:N2} | {17:N2} | {18:N2} | {19:N2} | {20:N2}" -f $x.Period,$x.EndDate,$x.Membership,$x.MemberVolumeIndex,$x.MemberPriceIndex,$x.Marketing,$x.Social,$x.Revenue,(Pct $x.GrossMargin),$x.Ebit,$x.Interest,$x.Tax,$x.CommonNetIncome,$x.DA,$x.Capex,$x.WCInvestment,$x.OtherReinvestment,$x.NetBorrowing,$x.OwnerCash,$x.InvestedCapital,$x.EndingDebt
    }
    $t = $m.Terminal
    "Terminal $($t.EndDate): revenue $(R2 $t.Revenue); growth $(Pct $t.Growth)%; EBIT $(R2 $t.EBIT); NOPAT $(R2 $t.NOPAT); D&A $(R2 $t.DA); capex $(R2 $t.Capex); WC $(R2 $t.WCInvestment); other $(R2 $t.OtherReinvestment); net investment $(R2 $t.NetInvestment); reinvestment rate $(Pct $t.ReinvestmentRate)%; g/reinvestment $(Pct $t.TargetRONIC)%; balance-sheet RONIC $(Pct $t.BalanceSheetRONIC)%; owner cash $(R2 $t.OwnerCash)"
    "Value: RMB/ADS $(R2 $m.Value.RmbPerAds); USD/ADS $(R2 $m.Value.UsdPerAds); no-net-borrowing USD/ADS $(R2 $m.ValueNoBorrow.UsdPerAds); r-100bp $(R2 $m.ValueMinus100.UsdPerAds); r+100bp $(R2 $m.ValuePlus100.UsdPerAds); hold-P5 $(R2 $m.HoldValue.UsdPerAds)"
}

""
"Probability sum: $probabilitySum"
"Weighted value: RMB/ADS $(R2 $weightedRmb); USD/ADS $(R2 $weightedUsd)"
