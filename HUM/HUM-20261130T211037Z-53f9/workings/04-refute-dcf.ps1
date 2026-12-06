param([switch]$Json)

$ErrorActionPreference = 'Stop'

# The forecast assumptions below are transcribed from stage 03, before its calculation functions.
# Dollar inputs are USD millions, except PMPM, dividend per share, and output per share.
# Dates are as of the valuation date. Rate curves below are percentages, converted to decimals.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]'0.0493'
$erp = [decimal]'0.0441'
$shares = [decimal]'121.83725'
$basicShares = [decimal]'120.10325'
$taxRate = [decimal]'0.25'
$annualNci = [decimal]12
$shareCompensationRatio = [decimal]'0.0015'
$sbcIncludedInAdminCurves = [decimal]'0.0015'
$reported = @{
    Assets = 57285; Cash = 6935; CurrentInvestments = 18174; LongInvestments = 606
    Receivables = 2865; OtherCurrent = 11635; PPE = 2070; Goodwill = 10547
    EquityMethod = 621; OtherLongAssets = 3832; Claims = 13127; Accounts = 9390
    Overdraft = 316; Unearned = 270; Notes = 12504; OtherLongLiabilities = 2790
    Common = 18825; Noncontrolling = 63; SwapLiability = 555; FhlbAdvance = 100
    BridgeCash = 2000; BridgeReceivable = 700; BridgeDue = 2700; SecuritiesLendingCollateral = 818
}
$gentiva = @{ Gross = 900; BookTaxBasis = 450; ClosingAndTiming = [decimal]'12.5' }
$tender = @{ Principal = [decimal]'1566.482'; Cash = [decimal]'1499.99392731'; Revolver = [decimal]'1499.99392731' }
$dividendPerShare = [decimal]'0.885'
$oldJVGuarantee = [decimal]1200
$newJVChargePerShare = [decimal]'2.14'
$q4GuidanceFullYearCfo = [decimal]2700
$operatingDays = [decimal]33
$rateSensitivity = [decimal]'0.01'
$capacityRampStart = 8
$operatingLiquidYield = @(4.40, 4.35, 4.30, 4.25, 4.20, 4.20)
$yearAnchors = @(1, 2, 3, 5, 7, 10)

# Sep 2026 filing, nine-month segment schedule and earnings statistical supplement.
# Insurance product order: individual MA, group MA, standalone PDP, state/other, specialty/supplement.
# CenterWell gross order: pharmacy, primary care, home. The external Q4 split is a judgment.
$nineMonths = [ordered]@{
    IMA = 85746; Group = 8555; PDP = 8626; State = 10474; Other = 1843; Fees = 702
    Pharmacy = 11076; Primary = 6076; Home = 2895; ExtPharmacy = 1243; ExtPrimary = 2575; ExtHome = 1062
    Benefits = 105371; Admin = 8541; InsDA = 418; CenterEBIT = 998; CorporateCost = 269
    Investment = 844; NetDA = 569; Capex = 390; CFO = 5383; Revenue = 121670; EBIT = 3189
}
# Sourced nine-month PMPM for Medicare products. Q4 revenue, PMPM and expenses are model judgments.
$ninePmpm = @{ IMA = 1485; Group = 1305; PDP = 244 }
$fourth = [ordered]@{
    IMA = 29000; Group = 2780; PDP = 3000; State = 3660; Other = 650; Fees = 290
    Pharmacy = 4240; Primary = 2190; Home = 915; ExtPharmacy = 600; ExtPrimary = 1010; ExtHome = 400
    Investment = 285; MedicalRatio = [decimal]'0.9565'; AdminRatio = [decimal]'0.0890'
    InsDA = 133; CenterMargin = [decimal]'0.055'; CorporateCost = 110
    NetDA = 198; Capex = 245; OtherInvestment = 80; Interest = 216; EquityMethodIncome = -24
}
$fourthPmpm = @{ IMA = 1485; Group = 1290; PDP = 249 }
$fiscal26StateAverage = [decimal]'1.62'

# Anchor values correspond to periods 1, 2, 3, 5, 7 and 10. Intervening years are linear.
# Growth, cost, investment and funding curves are stated in percentage points.
$cases = [ordered]@{
    A = @{
        Name = 'Underwriting Repair'; Probability = [decimal]'0.55'; G = [decimal]'0.035'; RSpread = [decimal]'0.010'; PreFade = 3
        IMAV = @(2,2.5,2,1.5,1.1,0.7); IMAP = @(3,5,3.3,3,2.9,2.75)
        GroupV = @(1,1,1,1,0.7,0.5); PDPV = @(2,1,0,0.5,0.4,0.2); GroupPDPP = @(2.9,3.4,3,2.9,2.8,2.7)
        StateV = @(4,3,2,2,1.5,1); StateP = @(3,3,3,3,2.8,2.7); OtherGrowth = @(3,3.5,3.5,3.3,3.2,3.1)
        RxV = @(8,7,6,4.5,3,1.7); ClinicV = @(11,11,9,6,4,2.6); HomeV = @(4,4,3.5,3,2.2,1.6)
        ExtP = @(2.5,2.7,2.7,2.5,2.3,2.2); InternalP = @(3,3.5,3,2.8,2.5,2.5)
        Benefits = @(91.15,90.55,90.60,90.65,90.73,90.78); Admin = @(7.46,7.35,7.28,7.26,7.24,7.22)
        CenterMargin = @(5.4,5.75,6,6.1,6.15,6.1); Corp = @(0.23,0.22,0.21,0.20,0.19,0.19)
        WC = @(10.15,10.1,10,9.8,9.7,9.6); Capex = @(0.40,0.43,0.43,0.42,0.41,0.41)
        DA = @(0.46,0.45,0.44,0.43,0.42,0.41); OtherCap = @(0.22,0.22,0.20,0.175,0.16,0.15)
        DebtRate = @(6.2,6.15,6.1,6.05,6.0,6.0); JV = @(-50,-40,-30,-20,-10,0)
    }
    B = @{
        Name = 'Integrated Advantage'; Probability = [decimal]'0.20'; G = [decimal]'0.038'; RSpread = [decimal]'0.020'; PreFade = 7
        IMAV = @(2.7,3.1,3,2.7,2,1.1); IMAP = @(3,5.1,3.55,3.2,3,2.8)
        GroupV = @(1.6,2.2,2,1.6,1.4,0.9); PDPV = @(2,1,1,1,0.8,0.5); GroupPDPP = @(2.9,3.4,3.1,3,2.9,2.8)
        StateV = @(5,4,4,3,2.3,1.3); StateP = @(3,3.2,3.1,3,2.8,2.7); OtherGrowth = @(3.5,4,4,3.7,3.4,3.3)
        RxV = @(10,10,9,7.5,5,2.4); ClinicV = @(16,15,13,10,7,3.2); HomeV = @(5,5,4.5,4,3,2)
        ExtP = @(2.6,2.7,2.7,2.6,2.5,2.3); InternalP = @(4,4.5,4.8,4.35,3.3,3)
        Benefits = @(91.06,90.30,90.1,89.95,89.9,90.0); Admin = @(7.42,7.32,7.24,7.15,7.1,7.12)
        CenterMargin = @(5.55,6.05,6.45,7.1,7.6,7.5); Corp = @(0.25,0.24,0.23,0.22,0.21,0.21)
        WC = @(10.3,10.4,10.3,10.15,9.95,9.8); Capex = @(0.50,0.52,0.53,0.51,0.49,0.47)
        DA = @(0.48,0.48,0.48,0.49,0.49,0.48); OtherCap = @(0.48,0.45,0.42,0.36,0.31,0.27)
        DebtRate = @(6.15,6.10,6.05,6.0,5.95,5.9); JV = @(-50,-35,-20,20,65,130)
    }
    C = @{
        Name = 'Network Erosion'; Probability = [decimal]'0.15'; G = [decimal]'0.020'; RSpread = [decimal]0; PreFade = 5
        IMAV = @(-1.5,-3,-3.5,-1.5,0,0); IMAP = @(2.75,3.75,2.50,2.3,2.1,2.15)
        GroupV = @(-0.5,-1,-1,0,0.25,0.25); PDPV = @(0,-0.5,-1,-0.2,0.3,0.35); GroupPDPP = @(2.7,3,2.7,2.5,2.3,2.25)
        StateV = @(3,2.5,2,1.25,1,0.85); StateP = @(2.8,3,2.8,2.7,2.6,2.5); OtherGrowth = @(2.6,2.7,2.3,2.2,2.2,2.2)
        RxV = @(4,2,1,0,0.6,0.9); ClinicV = @(5,2,-2,-1,1,1.5); HomeV = @(2,1,0,0.5,0.7,1)
        ExtP = @(2.5,2.5,2.2,2.1,2,2); InternalP = @(1.5,1,0.5,1.5,2,2.4)
        Benefits = @(91.8,91.35,92.12,92.15,92.05,91.95); Admin = @(7.72,7.75,7.81,7.82,7.72,7.60)
        CenterMargin = @(5.05,4.75,4.25,4,4.25,4.5); Corp = @(0.28,0.30,0.34,0.33,0.27,0.24)
        WC = @(10.5,10.7,11,10.9,10.65,10.2); Capex = @(0.36,0.33,0.31,0.32,0.35,0.36)
        DA = @(0.46,0.45,0.43,0.40,0.38,0.37); OtherCap = @(0.16,0.08,0.05,0.05,0.08,0.10)
        DebtRate = @(6.75,6.90,7.1,7.15,7,6.9); JV = @(-55,-65,-80,-75,-60,-40)
    }
    D = @{
        Name = 'Payment Reset'; Probability = [decimal]'0.08'; G = [decimal]'0.025'; RSpread = [decimal]'0.005'; PreFade = 5
        IMAV = @(1.75,2,-0.6,-0.5,0.35,0.5); IMAP = @(3,4.8,-1,1.15,2.1,2)
        GroupV = @(1,1,0.5,0.4,0.5,0.5); PDPV = @(1,1,0,0.25,0.5,0.45); GroupPDPP = @(2.9,3.2,0.7,1.4,2,2.1)
        StateV = @(4,3,2,1.7,1.35,1); StateP = @(3,3,2.5,2.65,2.7,2.5); OtherGrowth = @(3,3.3,2,2.3,2.5,2.5)
        RxV = @(7,6,3,1,1.4,1.4); ClinicV = @(10,8,2,1.5,2,2); HomeV = @(4,3,2,1,1.5,1.5)
        ExtP = @(2.5,2.6,1,1.5,2,2); InternalP = @(2.5,3,0,1.25,2,2.25)
        Benefits = @(91.2,90.61,92.1,92.05,92.0,91.9); Admin = @(7.49,7.35,7.65,7.63,7.60,7.53)
        CenterMargin = @(5.3,5.6,5.1,4.95,5.0,5.2); Corp = @(0.24,0.23,0.32,0.32,0.30,0.28)
        WC = @(10.5,10.5,10.9,11.2,11.1,11); Capex = @(0.42,0.43,0.38,0.36,0.37,0.38)
        DA = @(0.46,0.46,0.45,0.42,0.40,0.39); OtherCap = @(0.20,0.20,0.075,0.10,0.11,0.12)
        DebtRate = @(6.45,6.45,6.75,6.9,6.75,6.6); JV = @(-55,-45,-55,-55,-50,-35)
    }
}
$recovery = @{
    Probability = [decimal]'0.02'; Period = 3; Liquid = [decimal]'0.975'; Receivables = [decimal]'0.92'
    OtherCurrent = [decimal]'0.75'; PPE = [decimal]'0.40'; OtherLong = [decimal]'0.25'
    RemainingJV = [decimal]'0.50'; Goodwill = [decimal]0; ClaimsMultiple = [decimal]'1.12'
    IncrementalAuditAndRunoffCosts = 2500
}
$history = @{
    EBIT2023 = 4013; EBIT2024 = 2562; EBIT2025 = 2704; EBITTrailing = 2381
    Debt2022 = 11126; Eq2022 = 15370; Debt2023 = 11656; Eq2023 = 16318
    Debt2024 = 11721; Eq2024 = 16445; Debt2025 = 12369; Eq2025 = 17737
    DebtSep2025 = 12607; EqSep2025 = 18582
    MolinaEBIT2024 = 1707; MolinaDebt2024 = 2923; MolinaEquity2024 = 4496
    MolinaDebt2023 = 2180; MolinaEquity2023 = 4215
}
# Filed history in order: FY25, FY24, FY23, 9M26, 9M25.
$filing = [ordered]@{
    Revenue=@(129664,117761,106374,121670,97149)
    Premiums=@(122825,112104,101272,115244,91941)
    Services=@(5833,4431,4033,5582,4334)
    InvestmentIncome=@(1006,1226,1069,844,874)
    Benefits=@(110812,100664,88394,105401,82091)
    Interest=@(631,660,493,607,485)
    EBIT=@(2704,2562,4013,3189,3512)
    ConsolidatedNI=@(1203,1214,2484,2038,1979)
    CommonNI=@(1188,1207,2489,2042,1984)
    IncomeDA=@(698,839,779,480,534)
    CashDepreciation=@(773,908,850,540,587)
    CashAmortization=@(51,60,67,29,43)
    SBC=@(241,207,175,183,193)
    NetCapex=@(523,568,794,390,344)
    AcquisitionCash=@(81,89,233,1007,5)
    DivestitureCash=@(115,0,0,40,115)
    NetContractDeposits=@(-1076,-1933,828,1787,-1164)
    CFO=@(921,2966,3981,5383,2573)
}
$cashEffects = @(
    @(-570,-2173,-472,1322,96),
    @(-669,1003,199,-373,-6),
    @(-337,-1318,915,841,-20),
    @(439,-1274,3160,221,-86),
    @(16,-1374,-351,1317,5)
)
# November 16 final tender, original indentures and November 18 settlement.
$couponPeriods = @(
    @{Principal=248.416; Rate='0.0215'; Last='2026-08-03'; Offer='0.85268'}
    @{Principal=172.052; Rate='0.03125'; Last='2026-08-15'; Offer='0.94578'}
    @{Principal=388.310; Rate='0.037'; Last='2026-09-23'; Offer='0.96564'}
    @{Principal=210.634; Rate='0.04875'; Last='2026-10-01'; Offer='0.98291'}
    @{Principal=238.532; Rate='0.0135'; Last='2026-08-03'; Offer='0.99393'}
    @{Principal=109.877; Rate='0.0395'; Last='2026-09-15'; Offer='0.99845'}
    @{Principal=198.661; Rate='0.05375'; Last='2026-10-15'; Offer='0.98992'}
)
$settlement = [datetime]'2026-11-18'
$published2025FourthQuarterRevenue = [decimal]32515
$lateInvestmentStart = 8
$pharmacyPremiumRemoval = [decimal]'0.005'
$baselineExpected = @{ A='467.71691482311337'; B='694.0202329037699'; C='123.38328076641562'; D='178.08997683575885'; E='0' }

function Sum-Amounts([object[]]$values) {
    $sum = [decimal]0
    foreach ($v in $values) { $sum += [decimal]$v }
    $sum
}
function Blend([decimal]$before, [decimal]$after, [decimal]$priorWeight) {
    $after + ($before - $after) * $priorWeight
}
function Year-Value([object[]]$points, [int]$period) {
    $anchor = 0
    while ($yearAnchors[$anchor] -lt $period) { $anchor++ }
    if ($yearAnchors[$anchor] -eq $period) { return [decimal]$points[$anchor] }
    $left = $anchor - 1
    $weight = [decimal]($yearAnchors[$anchor] - $period) / ($yearAnchors[$anchor] - $yearAnchors[$left])
    Blend $points[$left] $points[$anchor] $weight
}
function Curve($case, [string]$field, [int]$period) {
    (Year-Value $case[$field] $period) / 100
}
function Get-Capital($balance) {
    (Sum-Amounts @($balance.Liquidity,$balance.Receivables,$balance.CurrentAssets,$balance.LongAssets)) -
        (Sum-Amounts @($balance.Claims,$balance.CurrentLiabilities,$balance.LongLiabilities))
}
function Validate-Balance($balance) {
    $mismatch = (Get-Capital $balance) - ($balance.Debt + $balance.CommonEquity + $reported.Noncontrolling)
    if ([math]::Abs([decimal]$mismatch) -gt [decimal]'0.00000001') { throw "Balance mismatch: $mismatch" }
    $mismatch
}
function Net-Earnings([decimal]$pretax, [decimal]$noncontrolling) {
    $taxable = [math]::Max($pretax, [decimal]0)
    $pretax - $taxable * $taxRate - $noncontrolling
}

if ((Sum-Amounts @('0.10','0.20')) -ne [decimal]'0.30') { throw 'Known decimal check failed' }
if ((Year-Value @(1,2,3,5,7,10) 4) -ne [decimal]4) { throw 'Known interpolation check failed' }
$testDiscount = [decimal]1
foreach ($n in 1..2) { $testDiscount /= [decimal]'1.25' }
if ($testDiscount -ne [decimal]'0.64') { throw 'Known discount check failed' }

$r = $treasury + $erp
$filing.CashDA = @(for ($j = 0; $j -lt 5; $j++) { $filing.CashDepreciation[$j] + $filing.CashAmortization[$j] })
$filing.WorkingCapitalInvestment = @(foreach ($row in $cashEffects) { -(Sum-Amounts $row) })
$baseline = [ordered]@{}
foreach ($entry in $filing.GetEnumerator()) {
    $v = $entry.Value
    $baseline[$entry.Key] = [decimal]$v[0] - [decimal]$v[4] + [decimal]$v[3]
}
if ($baseline.Revenue -ne ($baseline.Premiums + $baseline.Services + $baseline.InvestmentIncome)) { throw 'Trailing revenue failed to tie' }
if ($shares -ne ([decimal]'120.103250' + [decimal]'121.828' - [decimal]'120.094')) { throw 'Share calculation fails' }

$tenderPrincipal = [decimal]0
$tenderCleanCash = [decimal]0
$accruedCoupon = [decimal]0
$tenderCashBySeries = foreach ($series in $couponPeriods) {
    $last = [datetime]$series.Last
    # Coupon dates and settlement are before day 30, making 30/360 variants identical here.
    $days = 360 * ($settlement.Year - $last.Year) + 30 * ($settlement.Month - $last.Month) + $settlement.Day - $last.Day
    $cash = [decimal]$series.Principal * [decimal]$series.Offer
    $coupon = [decimal]$series.Principal * [decimal]$series.Rate * $days / 360
    $tenderPrincipal += [decimal]$series.Principal
    $tenderCleanCash += $cash
    $accruedCoupon += $coupon
    [pscustomobject]@{ Principal=$series.Principal; Days=$days; Clean=$cash; Accrued=$coupon }
}
if ($tenderPrincipal -ne $tender.Principal -or $tenderCleanCash -ne $tender.Cash) { throw 'Tender table does not reconstruct' }

$book = @{
    Liquidity=(Sum-Amounts @($reported.Cash,$reported.CurrentInvestments,$reported.LongInvestments,-$reported.BridgeCash,-$reported.FhlbAdvance))
    Receivables=[decimal]$reported.Receivables
    CurrentAssets=(Sum-Amounts @($reported.OtherCurrent,-$reported.BridgeReceivable,-$reported.SecuritiesLendingCollateral))
    Claims=[decimal]$reported.Claims
    CurrentLiabilities=(Sum-Amounts @($reported.Accounts,$reported.Overdraft,$reported.Unearned,-$reported.BridgeDue,-$reported.FhlbAdvance,-$reported.SecuritiesLendingCollateral))
    LongAssets=(Sum-Amounts @($reported.PPE,$reported.Goodwill,$reported.EquityMethod,$reported.OtherLongAssets,-$gentiva.BookTaxBasis))
    LongLiabilities=[decimal]($reported.OtherLongLiabilities-$reported.SwapLiability)
    Debt=[decimal]($reported.Notes+$reported.SwapLiability)
    CommonEquity=[decimal]($reported.Common-$gentiva.BookTaxBasis)
}
$initialMismatch = Validate-Balance $book
$investedCapital = Get-Capital $book
$bookLeverage = $book.Debt / $investedCapital
$saleGain = [decimal]($gentiva.Gross - $gentiva.BookTaxBasis)
$excess = [decimal]$gentiva.Gross - $saleGain * $taxRate - [decimal]$gentiva.ClosingAndTiming

$premiumLines = @('IMA','Group','PDP','State','Other')
$serviceLines = @('Pharmacy','Primary','Home')
$flowLines = @($premiumLines + @('Fees','Pharmacy','Primary','Home','ExtPharmacy','ExtPrimary','ExtHome',
        'Benefits','Admin','InsDA','CenterEBIT','CorporateCost'))
$fourthPremiums = Sum-Amounts @($premiumLines | ForEach-Object { $fourth[$_] })
$fourthExternal = Sum-Amounts @($serviceLines | ForEach-Object { $fourth['Ext'+$_] })
$fourthCenter = Sum-Amounts @($serviceLines | ForEach-Object { $fourth[$_] })
$fourth.Benefits = $fourthPremiums * $fourth.MedicalRatio
$fourth.Admin = ($fourthPremiums + $fourth.Fees) * $fourth.AdminRatio
$fourth.CenterEBIT = $fourthCenter * $fourth.CenterMargin
$fourthCore = $fourthPremiums + [decimal]$fourth.Fees + $fourthExternal
$fourthRevenue = $fourthCore + $fourth.Investment
$fourthEbit = $fourthPremiums + [decimal]$fourth.Fees - $fourth.Benefits - $fourth.Admin - $fourth.InsDA + $fourth.CenterEBIT - $fourth.CorporateCost + $fourth.Investment
$fourthCommon = ($fourthEbit - $fourth.Interest + $fourth.EquityMethodIncome) * (1 - $taxRate) - $annualNci / 4
$openingCfo = $q4GuidanceFullYearCfo - [decimal]$baseline.CFO + [decimal]$filing.CFO[0] - [decimal]$filing.CFO[4]
if ($openingCfo -ne ($q4GuidanceFullYearCfo - $nineMonths.CFO)) { throw 'Cash guidance bridge fails' }
$shareDividend = $dividendPerShare * $basicShares
$tempRelease = $oldJVGuarantee - $newJVChargePerShare * $shares
$augmentedBook = $book.Clone()
$augmentedBook.Liquidity += (2 * ($openingCfo - $fourth.Capex - $fourth.OtherInvestment) / 3) - $shareDividend + $tender.Revolver - $tenderCleanCash
$augmentedBook.CurrentAssets += 2 * ($fourthCommon + $fourth.NetDA - $openingCfo) / 3
$augmentedBook.LongAssets += 2 * ([decimal]$fourth.Capex + $fourth.OtherInvestment - $fourth.NetDA) / 3
$augmentedBook.LongLiabilities -= $tempRelease
$augmentedBook.Debt += $tender.Revolver - $tenderPrincipal
$augmentedBook.CommonEquity += 2 * $fourthCommon / 3 - $shareDividend + $tenderPrincipal - $tenderCleanCash + $tempRelease
$initialMismatch = Validate-Balance $augmentedBook

$annualSeed = @{}
$season = @{}
foreach ($key in $flowLines) {
    $annualSeed[$key] = [decimal]$fourth[$key] + [decimal]$nineMonths[$key]
    $season[$key] = [decimal]$fourth[$key] / $annualSeed[$key] / 3
}
$annualSeed.Capex = [decimal]($fourth.Capex + $nineMonths.Capex)
$annualSeed.DA = [decimal]($fourth.NetDA + $nineMonths.NetDA)
$annualSeed.OtherCapital = [decimal]($fourth.OtherInvestment * 4)
$annualSeed.JV = [decimal]($fourth.EquityMethodIncome * 4)
$season.Capex = [decimal]$fourth.Capex / $annualSeed.Capex / 3
$season.DA = [decimal]$fourth.NetDA / $annualSeed.DA / 3
$season.OtherCapital = [decimal]1 / 12
$season.JV = $season.OtherCapital
$flowsToRoll = @($flowLines + @('Capex','DA','OtherCapital','JV'))
$fy26Sales = $fourthRevenue + [decimal]$filing.Revenue[3]
$openingNovemberSales = $fy26Sales + ($published2025FourthQuarterRevenue - $fourthRevenue) / 3
$seedCore = $fy26Sales - [decimal]$nineMonths.Investment - [decimal]$fourth.Investment
$seedVolumes = @{}
$seedRates = @{}
foreach ($product in @('IMA','Group','PDP')) {
    $seeds = [decimal]$nineMonths[$product]/[decimal]$ninePmpm[$product] + [decimal]$fourth[$product]/[decimal]$fourthPmpm[$product]
    $seedVolumes[$product] = $seeds / 12
    $seedRates[$product] = $annualSeed[$product]/$seeds
}
$seedVolumes.State = $fiscal26StateAverage
$seedRates.State = $annualSeed.State / (12 * $fiscal26StateAverage)

function Build-OperatingYears($case) {
    $historyYear = $annualSeed
    $units = $seedVolumes.Clone()
    $prices = $seedRates.Clone()
    foreach ($period in 1..10) {
        $productMap = @(
            @('IMA','IMAV','IMAP'), @('Group','GroupV','GroupPDPP'), @('PDP','PDPV','GroupPDPP'), @('State','StateV','StateP')
        )
        $oldMembers = $units.IMA + $units.Group + $units.PDP
        $row = @{}
        foreach ($line in $productMap) {
            $product = $line[0]
            $units[$product] += $units[$product] * (Curve $case $line[1] $period)
            $prices[$product] += $prices[$product] * (Curve $case $line[2] $period)
            $row[$product] = $prices[$product] * $units[$product] * 12
        }
        $memberGrowth = ($units.IMA+$units.Group+$units.PDP)/$oldMembers
        $row.Other = $historyYear.Other * (1 + (Curve $case 'OtherGrowth' $period))
        $row.Fees = $historyYear.Fees * (1 + (Curve $case 'OtherGrowth' $period))
        $insPremium = Sum-Amounts @($premiumLines | ForEach-Object { $row[$_] })
        $insSales = $insPremium + $row.Fees
        $serviceMap = @(@('Pharmacy','RxV'),@('Primary','ClinicV'),@('Home','HomeV'))
        foreach ($line in $serviceMap) {
            $service = $line[0]
            $externalLine = 'Ext' + $service
            $internal = ($historyYear[$service] - $historyYear[$externalLine]) * $memberGrowth
            $row[$externalLine] = $historyYear[$externalLine] * (1 + (Curve $case $line[1] $period)) * (1 + (Curve $case 'ExtP' $period))
            $row[$service] = $row[$externalLine] + $internal * (1 + (Curve $case 'InternalP' $period))
        }
        $row.Core = $insSales + (Sum-Amounts @($serviceLines | ForEach-Object { $row['Ext'+$_] }))
        $row.Benefits = $insPremium * (Curve $case 'Benefits' $period)
        $row.Admin = $insSales * (Curve $case 'Admin' $period) + $row.Core * ($shareCompensationRatio - $sbcIncludedInAdminCurves)
        $row.InsDA = $insSales * [decimal]'0.0035'
        $row.CenterEBIT = (Sum-Amounts @($serviceLines | ForEach-Object { $row[$_] })) * (Curve $case 'CenterMargin' $period)
        $row.CorporateCost = $row.Core * (Curve $case 'Corp' $period)
        $row.Capex = $row.Core * (Curve $case 'Capex' $period)
        $row.DA = $row.Core * (Curve $case 'DA' $period)
        $row.OtherCapital = $row.Core * (Curve $case 'OtherCap' $period)
        $row.JV = Year-Value $case.JV $period
        $row
        $historyYear = $row
    }
}

function Value-Operating($case, $years, [decimal]$requiredReturn, $initial, [string]$mode, $reference) {
    $balance = $initial.Clone()
    $priorFiscal = $annualSeed
    $previousSales = $openingNovemberSales
    $df = [decimal]1
    $discountedFlows = [decimal]0
    $nci = [decimal]$annualNci
    $debtFraction = $bookLeverage
    if ($mode -eq 'unlevered-new') { $debtFraction = [decimal]0 }
    $fixedRatioPeriod = $case.PreFade
    $maxGap = [decimal]0
    $flows = @(for ($i = 1; $i -le 10; $i++) {
        $fy = $years[$i-1]
        $periodFlow = @{}
        foreach ($key in $flowsToRoll) {
            $periodFlow[$key] = Blend $priorFiscal[$key] $fy[$key] $season[$key]
        }
        $insurancePremium = Sum-Amounts @($premiumLines | ForEach-Object { $periodFlow[$_] })
        $externalWell = Sum-Amounts @($serviceLines | ForEach-Object { $periodFlow['Ext'+$_] })
        $overallCore = $insurancePremium + $periodFlow.Fees + $externalWell
        $incomeOnAssets = $balance.Liquidity * (Year-Value $operatingLiquidYield $i) / 100
        $sales = $overallCore + $incomeOnAssets
        $operatingIncome = $insurancePremium + $periodFlow.Fees - $periodFlow.Benefits - $periodFlow.Admin -
            $periodFlow.InsDA + $periodFlow.CenterEBIT - $periodFlow.CorporateCost + $incomeOnAssets
        $depreciation = $periodFlow.DA
        $assetPurchases = $periodFlow.Capex
        $otherCapital = $periodFlow.OtherCapital
        $netCurrentAssets = $fy.Core * (Curve $case 'WC' $i)
        if ($mode -eq 'held' -and $i -gt $fixedRatioPeriod) {
            $snapshot = $reference.Rows[$fixedRatioPeriod-1]
            $operatingIncome = $sales * $snapshot.EBIT / $snapshot.Sales
            $depreciation = $overallCore * $snapshot.DA / $snapshot.Core
            $assetPurchases = $overallCore * $snapshot.Capex / $snapshot.Core
            $netCurrentAssets = $fy.Core * $snapshot.ClosingWC / $snapshot.FYCore
        }
        $borrowingCost = Curve $case 'DebtRate' $i
        $interestExpense = $balance.Debt * $borrowingCost
        $pretax = $operatingIncome - $interestExpense + $periodFlow.JV
        $earnings = Net-Earnings $pretax $nci

        $priorCurrent = Get-Capital $balance
        $priorCurrent -= $balance.LongAssets - $balance.LongLiabilities
        $incrementalWC = $netCurrentAssets - $priorCurrent
        $baseInvestment = $incrementalWC + $assetPurchases + $otherCapital - $depreciation
        $capacity = [decimal]0
        if ($i -ge $lateInvestmentStart) {
            if ($mode -eq 'held') {
                $capacity = $reference.Rows[$i-1].Capacity
            } else {
                $requiredCapacity = $operatingIncome * (1-$taxRate) * [decimal]$case.G / ($r+[decimal]$case.RSpread)
                $capacity = [math]::Max([decimal]0, ($requiredCapacity-$baseInvestment)) * ($i-7)/3
            }
        }
        $invest = $baseInvestment + $capacity
        $debtChange = $invest * $debtFraction
        $ownerCash = $earnings + $depreciation - $assetPurchases - $incrementalWC - $otherCapital - $capacity + $debtChange

        $growthCapitalBase = $fy.Core / $seedCore
        $balance.Receivables = $book.Receivables * $growthCapitalBase
        $balance.Claims = $fy.Benefits * $operatingDays / 365
        $balance.CurrentAssets = $augmentedBook.CurrentAssets * $growthCapitalBase
        $balance.CurrentLiabilities = $book.CurrentLiabilities * $growthCapitalBase
        $balance.Liquidity = $netCurrentAssets + $balance.Claims + $balance.CurrentLiabilities - $balance.Receivables - $balance.CurrentAssets
        $balance.LongAssets += $assetPurchases + $otherCapital + $capacity - $depreciation
        $balance.Debt += $debtChange
        $balance.CommonEquity += $earnings - $ownerCash
        $errorInBalance = [math]::Abs([decimal](Validate-Balance $balance))
        $maxGap = [math]::Max($maxGap, $errorInBalance)
        $df /= 1+$requiredReturn
        $discountedFlows += $ownerCash * $df

        [pscustomobject][ordered]@{
            Period=$i; Year=$valuationDate.Year+$i; Sales=$sales; Growth=$sales/$previousSales-1; Core=$overallCore; FYCore=$fy.Core
            EBIT=$operatingIncome; Interest=$interestExpense; BorrowRate=$borrowingCost; JV=$periodFlow.JV; NI=$earnings
            DA=$depreciation; Capex=$assetPurchases; WCInvest=$incrementalWC; Other=$otherCapital+$capacity
            Capacity=$capacity; Investment=$invest; NetBorrow=$debtChange; OwnerCash=$ownerCash; ClosingWC=$netCurrentAssets
            CloseDebt=$balance.Debt; CloseCapital=(Get-Capital $balance); Factor=$df
        }
        $priorFiscal = $fy
        $previousSales = $sales
    })
    $last = $flows[-1]
    $g = [decimal]$case.G
    $Rnew = $requiredReturn + [decimal]$case.RSpread
    $growth = 1 + $g
    $EBIT11 = $last.EBIT * $growth
    $nopat = $EBIT11 * (1-$taxRate)
    $investment11 = $nopat * $g / $Rnew
    $newCredit = $debtFraction * $investment11
    $ni11 = Net-Earnings ($EBIT11 + $last.JV * $growth - $last.CloseDebt * $last.BorrowRate) ($nci * $growth)
    $cash11 = $ni11 + $newCredit - $investment11
    $tv = $cash11 / ($requiredReturn-$g)
    $pvTV = $df * $tv
    $rawPerShare = ($discountedFlows + $pvTV + $excess)/$shares
    # Diagnostic only: error in using an indefinitely constant-growth interest ratio as
    # a literal post-terminal debt schedule. Report the requested Gordon result as value.
    $perpetualDebtAt10 = $newCredit / $g
    $debtTransitionPV = (1-$taxRate)*$last.BorrowRate*($last.CloseDebt-$perpetualDebtAt10)*
        (1/($requiredReturn-$g)-1/$requiredReturn)*$df
    [pscustomobject][ordered]@{
        Rows=$flows; PVExplicit=$discountedFlows; PVTerminal=$pvTV; TV=$tv; TerminalNI=$ni11; TerminalNOPAT=$nopat
        TerminalInvest=$investment11; TerminalBorrow=$newCredit; TerminalCash=$cash11; R=$Rnew
        PerpetualDebtAt10=$perpetualDebtAt10; DebtTransitionPerShare=$debtTransitionPV/$shares
        BalanceMaximum=$maxGap; Raw=$rawPerShare; Value=[math]::Max([decimal]0,$rawPerShare)
    }
}

function Value-Runoff($initial, [decimal]$requiredReturn) {
    $longRemainder = [decimal]$reported.OtherLongAssets + ($initial.LongAssets-$book.LongAssets)
    $assets = Sum-Amounts @(
        ($initial.Liquidity*[decimal]$recovery.Liquid), ($initial.Receivables*[decimal]$recovery.Receivables),
        ($initial.CurrentAssets*[decimal]$recovery.OtherCurrent), ([decimal]$reported.PPE*[decimal]$recovery.PPE),
        ($longRemainder*[decimal]$recovery.OtherLong), (([decimal]$reported.EquityMethod-$gentiva.BookTaxBasis)*[decimal]$recovery.RemainingJV),
        ([decimal]$reported.Goodwill*[decimal]$recovery.Goodwill), $excess
    )
    $priority = Sum-Amounts @(
        ($initial.Claims*[decimal]$recovery.ClaimsMultiple), $initial.CurrentLiabilities,$initial.LongLiabilities,
        $initial.Debt, $reported.Noncontrolling, $recovery.IncrementalAuditAndRunoffCosts
    )
    $factor = [decimal]1
    for ($i = 1; $i -le $recovery.Period; $i++) { $factor /= 1+$requiredReturn }
    $raw = ($assets-$priority)*$factor/$shares
    [pscustomobject]@{ Assets=$assets; Priority=$priority; Raw=$raw; Value=[math]::Max([decimal]0,$raw) }
}

# R1 starts with the coupon cash and accrued-liability clearing, preserving net working capital.
$afterTenderCoupon = $augmentedBook.Clone()
$afterTenderCoupon.Liquidity -= $accruedCoupon
$afterTenderCoupon.CurrentLiabilities -= $accruedCoupon
$initialMismatch = Validate-Balance $afterTenderCoupon
$unadjusted = [ordered]@{}
$couponOnly = [ordered]@{}
$corrected = [ordered]@{}
$sensitivities = [ordered]@{}
$originalHold = [ordered]@{}
$diagnostics = [ordered]@{}
$baselineWeighted = [decimal]0
$couponWeighted = [decimal]0
$correctedWeighted = [decimal]0
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $operatingYears = @(Build-OperatingYears $case)
    $unadjusted[$id] = Value-Operating $case $operatingYears $r $augmentedBook 'standard'
    $originalHold[$id] = (Value-Operating $case $operatingYears $r $augmentedBook 'held' $unadjusted[$id]).Value
    $couponOnly[$id] = Value-Operating $case $operatingYears $r $afterTenderCoupon 'standard'
    if ($id -eq 'B') {
        $case = $case.Clone()
        $case.RSpread -= $pharmacyPremiumRemoval
    }
    $corrected[$id] = Value-Operating $case $operatingYears $r $afterTenderCoupon 'standard'
    $sensitivities[$id] = [pscustomobject][ordered]@{
        Minus100=(Value-Operating $case $operatingYears ($r-$rateSensitivity) $afterTenderCoupon 'standard').Value
        Plus100=(Value-Operating $case $operatingYears ($r+$rateSensitivity) $afterTenderCoupon 'standard').Value
        NoNewBorrow=(Value-Operating $case $operatingYears $r $afterTenderCoupon 'unlevered-new').Value
        HoldRatios=(Value-Operating $case $operatingYears $r $afterTenderCoupon 'held' $corrected[$id]).Value
    }
    $first = $corrected[$id].Rows[0]
    $second = $corrected[$id].Rows[1]
    $third = $corrected[$id].Rows[2]
    $tenth = $corrected[$id].Rows[9]
    $diagnostics[$id] = [pscustomobject][ordered]@{
        P1OldGrowth=$unadjusted[$id].Rows[0].Sales/$fy26Sales-1
        P1Growth=$first.Growth
        P2IncrementalMargin=($second.EBIT-$first.EBIT)/($second.Sales-$first.Sales)
        P3IncrementalMargin=($third.EBIT-$second.EBIT)/($third.Sales-$second.Sales)
        P1ToP10IncrementalMargin=($tenth.EBIT-$first.EBIT)/($tenth.Sales-$first.Sales)
        P10Investment=$tenth.Investment
        TerminalShare=[decimal]$case.G/$corrected[$id].R
        InterestCoverageMinimum=($corrected[$id].Rows | ForEach-Object { $_.EBIT/$_.Interest } | Sort-Object | Select-Object -First 1)
    }
    if ([math]::Abs([decimal]($unadjusted[$id].Value - [decimal]$baselineExpected[$id])) -gt [decimal]'0.00000001') { throw "Independent model mismatch in $id" }
    $baselineWeighted += $case.Probability*$unadjusted[$id].Value
    $couponWeighted += $case.Probability*$couponOnly[$id].Value
    $correctedWeighted += $case.Probability*$corrected[$id].Value
}
$unadjusted.E = Value-Runoff $augmentedBook $r
$couponOnly.E = Value-Runoff $afterTenderCoupon $r
$corrected.E = Value-Runoff $afterTenderCoupon $r
$sensitivities.E = [pscustomobject][ordered]@{
    Minus100=(Value-Runoff $afterTenderCoupon ($r-$rateSensitivity)).Value
    Plus100=(Value-Runoff $afterTenderCoupon ($r+$rateSensitivity)).Value
    NoNewBorrow=$corrected.E.Value; HoldRatios=$null
}
$probabilitySum = (Sum-Amounts @($cases.Values | ForEach-Object { $_.Probability })) + $recovery.Probability
if ($probabilitySum -ne 1) { throw 'Weights must sum to one' }
$baselineWeighted += $recovery.Probability*$unadjusted.E.Value
$couponWeighted += $recovery.Probability*$couponOnly.E.Value
$correctedWeighted += $recovery.Probability*$corrected.E.Value

$result = [pscustomobject][ordered]@{
    Rate=$r; L=$bookLeverage; TTM=$baseline; Probabilities=$probabilitySum
    Q4Sales=$fourthRevenue; Q4EBIT=$fourthEbit; Q4NI=$fourthCommon; Q4CFO=$openingCfo
    Q4AdjustedIncomeAtGuidanceFloor=([decimal]'9.50'-[decimal]'17.17')*121
    PharmacyGrossMix=[decimal]$nineMonths.Pharmacy/(Sum-Amounts @($nineMonths.Pharmacy,$nineMonths.Primary,$nineMonths.Home))
    TrailingNovemberSales=$openingNovemberSales; Tender=$tenderCashBySeries; TenderCoupon=$accruedCoupon
    Original=$unadjusted; CouponOnly=$couponOnly; Corrected=$corrected; Sensitivities=$sensitivities; OriginalHold=$originalHold
    Diagnostics=$diagnostics
    OriginalWeighted=$baselineWeighted; CouponWeighted=$couponWeighted; CorrectedWeighted=$correctedWeighted
    CouponImpact=$couponWeighted-$baselineWeighted; PharmacyImpact=$correctedWeighted-$couponWeighted
    WeightedImpact=$correctedWeighted-$baselineWeighted
}
if ($Json) { $result | ConvertTo-Json -Depth 7 -Compress; return }
$result | Select-Object Rate,L,Probabilities,Q4Sales,Q4EBIT,Q4NI,Q4CFO,TrailingNovemberSales,TenderCoupon,OriginalWeighted,CorrectedWeighted,WeightedImpact | Format-List
[pscustomobject]$baseline | Format-List
$tenderCashBySeries | Format-Table -AutoSize
foreach ($id in $corrected.Keys) {
    $b = $unadjusted[$id]
    $c = $corrected[$id]
    [pscustomobject]@{ID=$id;Original=$b.Value;Corrected=$c.Value;OriginalRaw=$b.Raw;CorrectedRaw=$c.Raw;TerminalInvestment=$c.TerminalInvest;BalanceMaximum=$c.BalanceMaximum} | Format-List
}
[pscustomobject]$sensitivities | Format-List
[pscustomobject]$diagnostics | Format-List

