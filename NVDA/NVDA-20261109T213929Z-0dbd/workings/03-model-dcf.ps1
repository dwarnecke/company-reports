# NVIDIA stage 03 model. All monetary inputs and outputs are USD millions except per-share amounts.
# Every calculation uses [decimal]. [math]::Pow is deliberately not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Common sourced inputs
# -----------------------------
[decimal]$Treasury10Y = 0.0488                         # U.S. Treasury, 2026-11-09
[decimal]$ImpliedERP = 0.0441                          # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$Hurdle = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 24242                               # diluted shares, millions
[decimal]$ExcessAssets = 133783                        # research-stage amount: 34,886 + 47,740 + 51,157
[decimal]$OpeningDebtFiled = 33366                     # carrying amount, 2026-07-26
[decimal]$DebtPrincipal = 33500

# Latest operating balance sheet, 2026-07-26.
[decimal]$FiledNwc = 63059 + 31575 + 3409 - 15059 - 26960
[decimal]$FiledNetFixed = 14285 + 2998
[decimal]$FiledOtherOperating = 21125 + 5390 - 4985
[decimal]$FiledInvestedCapital = $FiledNwc + $FiledNetFixed + $FiledOtherOperating
[decimal]$L = $OpeningDebtFiled / $FiledInvestedCapital

# Estimated operating investment from 2026-07-27 through the 2026-11-09 valuation date.
# Q3 revenue uses the $108bn guidance midpoint; capex, D&A and target NWC are judgments.
[decimal]$StubRevenue = 108000
[decimal]$StubCapex = $StubRevenue * 0.025
[decimal]$StubDA = $StubRevenue * 0.012
[decimal]$StubNwcInvestment = 8640
[decimal]$OpeningNwc = $FiledNwc + $StubNwcInvestment
[decimal]$OpeningNetFixed = $FiledNetFixed + $StubCapex - $StubDA
[decimal]$OpeningOtherOperating = $FiledOtherOperating
[decimal]$OpeningInvestedCapital = $OpeningNwc + $OpeningNetFixed + $OpeningOtherOperating
[decimal]$OpeningDebt = $OpeningDebtFiled

# Weighted effective rate on the $33.5bn face amount in the July debt table.
$DebtTranches = @(
    @([decimal]1000, [decimal]0.0331), @([decimal]3500, [decimal]0.0439),
    @([decimal]1250, [decimal]0.0164), @([decimal]3500, [decimal]0.0445),
    @([decimal]1500, [decimal]0.0293), @([decimal]4000, [decimal]0.0460),
    @([decimal]1250, [decimal]0.0209), @([decimal]3500, [decimal]0.0482),
    @([decimal]4000, [decimal]0.0501), @([decimal]1000, [decimal]0.0354),
    @([decimal]3000, [decimal]0.0561), @([decimal]2000, [decimal]0.0354),
    @([decimal]3500, [decimal]0.0566), @([decimal]500, [decimal]0.0373)
)
[decimal]$WeightedInterestNumerator = 0
foreach ($tranche in $DebtTranches) {
    $WeightedInterestNumerator += [decimal]$tranche[0] * [decimal]$tranche[1]
}
[decimal]$FiledEffectiveInterestRate = $WeightedInterestNumerator / $DebtPrincipal
$InterestRates = @($FiledEffectiveInterestRate, [decimal]0.0450, [decimal]0.0460, [decimal]0.0470,
    [decimal]0.0480, [decimal]0.0490, [decimal]0.0490, [decimal]0.0490, [decimal]0.0490, [decimal]0.0490)

$PeriodEnds = @('2027-11-09','2028-11-09','2029-11-09','2030-11-09','2031-11-09',
    '2032-11-09','2033-11-09','2034-11-09','2035-11-09','2036-11-09')
$Probabilities = @{ O1=[decimal]0.320; O2=[decimal]0.410; O3=[decimal]0.160; O4=[decimal]0.105; O5=[decimal]0.005 }

# P1 is exactly 365 future days: 83/98 of FY27 Q4, three full 91-day quarters,
# and 9/91 of FY28 Q4. Q3 FY27 ended before valuation and is only in the opening-balance stub above.
[decimal]$P1Q4FY27Weight = [decimal]83 / [decimal]98
[decimal]$P1Q4FY28Weight = [decimal]9 / [decimal]91

function DArray([string[]]$Values) {
    $result = @()
    foreach ($value in $Values) { $result += [decimal]$value }
    return ,$result
}

function P1-Revenue([decimal[]]$QuarterRevenue) {
    return $P1Q4FY27Weight * $QuarterRevenue[0] + $QuarterRevenue[1] + $QuarterRevenue[2] +
        $QuarterRevenue[3] + $P1Q4FY28Weight * $QuarterRevenue[4]
}

# A known-answer decimal arithmetic test required by the analytical policy.
[decimal]$KnownAnswer = [decimal]100 / [decimal]1.10
[decimal]$KnownDifference = $KnownAnswer - [decimal]'90.90909090909090909090909091'
if ($KnownDifference -lt 0) { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]'0.00000000000000000000000001') {
    throw 'Decimal arithmetic test failed.'
}

# Scenario inputs. Segment driver arrays contain P1 placeholders at index 0 and annual volume / price-mix
# changes for P2-P10. Gross margin, opex, capex, D&A, target NWC and SBC are ratios of revenue.
$Scenarios = @{}

$Scenarios.O1 = @{
    Name='Platform compounds'; Probability=$Probabilities.O1; G=[decimal]0.030
    Quarters=(DArray @('124000','145000','165000','182000','200000')); Mix=(DArray @('0.49','0.44','0.07'))
    HVol=(DArray @('0','0.30','0.22','0.18','0.14','0.11','0.09','0.07','0.05','0.03'))
    HPrice=(DArray @('0','0.04','0.03','0.02','0.02','0.015','0.01','0.01','0.01','0.01'))
    AVol=(DArray @('0','0.35','0.26','0.20','0.15','0.12','0.09','0.07','0.05','0.03'))
    APrice=(DArray @('0','0.04','0.03','0.02','0.02','0.015','0.01','0.01','0.01','0.01'))
    EVol=(DArray @('0','0.15','0.12','0.10','0.08','0.06','0.05','0.04','0.03','0.02'))
    EPrice=(DArray @('0','0.02','0.02','0.02','0.01','0.01','0.01','0.01','0.01','0.01'))
    GM=(DArray @('0.725','0.730','0.735','0.740','0.740','0.735','0.730','0.725','0.720','0.715'))
    Opex=(DArray @('0.085','0.080','0.078','0.078','0.080','0.082','0.085','0.088','0.090','0.092'))
    Tax=(DArray @('0.17','0.17','0.18','0.18','0.19','0.19','0.20','0.20','0.20','0.20'))
    Capex=(DArray @('0.035','0.040','0.040','0.038','0.035','0.033','0.031','0.030','0.029','0.028'))
    DA=(DArray @('0.013','0.015','0.018','0.020','0.021','0.021','0.021','0.020','0.020','0.020'))
    Nwc=(DArray @('0.160','0.150','0.140','0.130','0.120','0.115','0.110','0.105','0.102','0.100'))
    Other=(DArray @('0.020','0.015','0.012','0.010','0.008','0.007','0.006','0.005','0.005','0.005'))
    SBC=(DArray @('0.028','0.027','0.026','0.025','0.024','0.023','0.022','0.021','0.020','0.020'))
    EcosystemLoss=(DArray @('0','0','0','0','0','0','0','0','0','0'))
    NonNvidia=(DArray @('0','0','0','0','0','0','0','0','0','0')); Nvidia=(DArray @('3','4','4','5','5','5','5','5','5','5'))
    PlatformShare=(DArray @('0.08','0.10','0.12','0.14','0.16','0.18','0.20','0.21','0.22','0.23')); CnPremium=[decimal]0.05
}

$Scenarios.O2 = @{
    Name='Contested standard'; Probability=$Probabilities.O2; G=[decimal]0.025
    Quarters=(DArray @('120000','130000','138000','145000','150000')); Mix=(DArray @('0.50','0.43','0.07'))
    HVol=(DArray @('0','0.20','0.14','0.10','0.08','0.06','0.04','0.03','0.02','0.015'))
    HPrice=(DArray @('0','0.02','0.01','0','0','-0.01','-0.01','0','0','0'))
    AVol=(DArray @('0','0.25','0.18','0.12','0.09','0.06','0.04','0.03','0.02','0.015'))
    APrice=(DArray @('0','0.02','0.01','0','-0.01','-0.01','-0.01','0','0','0'))
    EVol=(DArray @('0','0.10','0.08','0.07','0.05','0.04','0.03','0.03','0.02','0.02'))
    EPrice=(DArray @('0','0.01','0.01','0.01','0','0','0','0','0','0'))
    GM=(DArray @('0.720','0.705','0.690','0.680','0.670','0.660','0.655','0.650','0.645','0.640'))
    Opex=(DArray @('0.090','0.095','0.100','0.105','0.110','0.115','0.120','0.120','0.125','0.130'))
    Tax=(DArray @('0.17','0.17','0.18','0.18','0.19','0.19','0.20','0.20','0.20','0.20'))
    Capex=(DArray @('0.035','0.038','0.038','0.036','0.034','0.032','0.030','0.029','0.028','0.028'))
    DA=(DArray @('0.013','0.015','0.018','0.020','0.021','0.021','0.021','0.020','0.020','0.020'))
    Nwc=(DArray @('0.160','0.155','0.150','0.145','0.140','0.135','0.130','0.125','0.120','0.115'))
    Other=(DArray @('0.020','0.018','0.015','0.012','0.010','0.008','0.007','0.006','0.005','0.005'))
    SBC=(DArray @('0.028','0.028','0.027','0.026','0.025','0.024','0.023','0.023','0.022','0.022'))
    EcosystemLoss=(DArray @('0','0','0','0','0','0','0','0','0','0'))
    NonNvidia=(DArray @('1','1','2','2','2','2','2','2','2','2')); Nvidia=(DArray @('3','3','3','3','3','3','3','3','3','3'))
    PlatformShare=(DArray @('0.06','0.07','0.08','0.09','0.10','0.11','0.12','0.13','0.14','0.15')); CnPremium=[decimal]0.04
}

$Scenarios.O3 = @{
    Name='Open-stack displacement'; Probability=$Probabilities.O3; G=[decimal]0.000
    Quarters=(DArray @('116000','120000','122000','120000','118000')); Mix=(DArray @('0.52','0.41','0.07'))
    HVol=(DArray @('0','0.08','-0.05','-0.10','-0.08','-0.05','-0.02','0','0.01','0.01'))
    HPrice=(DArray @('0','-0.05','-0.08','-0.10','-0.08','-0.05','-0.02','0','0','0'))
    AVol=(DArray @('0','0.10','0','-0.08','-0.10','-0.07','-0.03','0','0.01','0.01'))
    APrice=(DArray @('0','-0.05','-0.10','-0.12','-0.10','-0.06','-0.03','0','0','0'))
    EVol=(DArray @('0','0.05','0.03','0.02','0.02','0.02','0.02','0.02','0.02','0.02'))
    EPrice=(DArray @('0','0','0','-0.01','-0.01','0','0','0','0','0'))
    GM=(DArray @('0.700','0.650','0.600','0.550','0.520','0.500','0.490','0.480','0.480','0.480'))
    Opex=(DArray @('0.100','0.120','0.140','0.150','0.160','0.170','0.170','0.175','0.180','0.180'))
    Tax=(DArray @('0.17','0.17','0.18','0.18','0.19','0.19','0.20','0.20','0.20','0.20'))
    Capex=(DArray @('0.035','0.030','0.025','0.020','0.018','0.018','0.019','0.020','0.020','0.020'))
    DA=(DArray @('0.013','0.017','0.021','0.023','0.023','0.022','0.021','0.020','0.020','0.020'))
    Nwc=(DArray @('0.160','0.150','0.130','0.110','0.100','0.095','0.090','0.090','0.090','0.090'))
    Other=(DArray @('0.030','0.030','0.020','0.010','0.005','0.005','0.005','0.005','0.005','0.005'))
    SBC=(DArray @('0.030','0.030','0.028','0.026','0.024','0.022','0.021','0.020','0.020','0.020'))
    EcosystemLoss=(DArray @('0','0','0','0','0','0','0','0','0','0'))
    NonNvidia=(DArray @('1','2','3','4','4','4','4','4','4','4')); Nvidia=(DArray @('3','3','2','2','2','2','2','2','2','2'))
    PlatformShare=(DArray @('0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05')); CnPremium=[decimal]0.03
}

$Scenarios.O4 = @{
    Name='Financed overbuild'; Probability=$Probabilities.O4; G=[decimal]0.000
    Quarters=(DArray @('118000','122000','118000','105000','90000')); Mix=(DArray @('0.54','0.39','0.07'))
    HVol=(DArray @('0','0','-0.25','-0.35','-0.20','-0.05','0.05','0.06','0.05','0.01'))
    HPrice=(DArray @('0','-0.05','-0.15','-0.20','-0.10','0','0','0','0','0'))
    AVol=(DArray @('0','0','-0.30','-0.40','-0.20','0','0.08','0.08','0.06','0.01'))
    APrice=(DArray @('0','-0.05','-0.18','-0.20','-0.10','0','0','0','0','0'))
    EVol=(DArray @('0','0','-0.10','-0.15','-0.10','0','0.03','0.04','0.03','0.01'))
    EPrice=(DArray @('0','0','-0.05','-0.05','-0.05','0','0','0','0','0'))
    GM=(DArray @('0.690','0.550','0.450','0.480','0.520','0.550','0.570','0.580','0.585','0.590'))
    Opex=(DArray @('0.110','0.180','0.200','0.190','0.170','0.160','0.150','0.150','0.150','0.150'))
    Tax=(DArray @('0.17','0.17','0.18','0.18','0.19','0.19','0.20','0.20','0.20','0.20'))
    Capex=(DArray @('0.050','0.050','0.020','0.010','0.015','0.020','0.022','0.024','0.025','0.025'))
    DA=(DArray @('0.013','0.020','0.030','0.040','0.040','0.035','0.030','0.028','0.027','0.027'))
    Nwc=(DArray @('0.160','0.180','0.220','0.200','0.160','0.130','0.120','0.110','0.105','0.100'))
    Other=(DArray @('0.022035','0.060','0.150','0.100','0.050','0.020','0.010','0.007','0.005','0.005'))
    SBC=(DArray @('0.030','0.030','0.028','0.025','0.022','0.020','0.018','0.017','0.016','0.015'))
    EcosystemLoss=(DArray @('10000','25000','40000','20000','10000','2000','1000','500','0','0'))
    NonNvidia=(DArray @('1','1','2','2','2','2','2','2','2','2')); Nvidia=(DArray @('3','3','3','3','3','3','3','3','3','3'))
    PlatformShare=(DArray @('0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04')); CnPremium=[decimal]0.02
}

function Discount-Factor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    for ($i = 1; $i -le $Period; $i++) { $factor *= (1 + $Rate) }
    return $factor
}

function Build-OperatingScenario([string]$Id, [decimal]$DiscountRate, [bool]$UseBorrowing, [bool]$HoldP5Ratios) {
    $s = $Scenarios[$Id]
    [decimal]$p1 = P1-Revenue $s.Quarters
    [decimal[]]$h = @(); [decimal[]]$a = @(); [decimal[]]$e = @()
    $h += $p1 * $s.Mix[0]; $a += $p1 * $s.Mix[1]; $e += $p1 * $s.Mix[2]
    for ($t = 1; $t -lt 10; $t++) {
        $h += $h[$t-1] * (1 + $s.HVol[$t]) * (1 + $s.HPrice[$t])
        $a += $a[$t-1] * (1 + $s.AVol[$t]) * (1 + $s.APrice[$t])
        $e += $e[$t-1] * (1 + $s.EVol[$t]) * (1 + $s.EPrice[$t])
    }

    [decimal]$debt = $OpeningDebt; [decimal]$nwc = $OpeningNwc
    [decimal]$netFixed = $OpeningNetFixed; [decimal]$otherOperating = $OpeningOtherOperating
    [decimal]$pvCash = 0; [decimal]$cumulativeLoss = 0; [decimal]$peakDc = 0
    $rows = @()
    for ($t = 0; $t -lt 10; $t++) {
        [int]$ratioIndex = if ($HoldP5Ratios -and $t -ge 5) { 4 } else { $t }
        [decimal]$revenue = $h[$t] + $a[$t] + $e[$t]
        [decimal]$dcRevenue = $h[$t] + $a[$t]
        if ($dcRevenue -gt $peakDc) { $peakDc = $dcRevenue }
        [decimal]$gross = $revenue * $s.GM[$ratioIndex]
        [decimal]$opex = $revenue * $s.Opex[$ratioIndex]
        [decimal]$ebit = $gross - $opex
        [decimal]$interest = $debt * $InterestRates[$t]
        [decimal]$pbt = $ebit - $interest
        [decimal]$tax = if ($pbt -gt 0) { $pbt * $s.Tax[$ratioIndex] } else { 0 }
        [decimal]$netIncome = $pbt - $tax
        [decimal]$capex = $revenue * $s.Capex[$ratioIndex]
        [decimal]$da = $revenue * $s.DA[$ratioIndex]
        [decimal]$targetNwc = $revenue * $s.Nwc[$ratioIndex]
        [decimal]$wcInvestment = $targetNwc - $nwc
        [decimal]$otherInvestment = $revenue * $s.Other[$ratioIndex]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$netBorrowing = if ($UseBorrowing) { $L * $netInvestment } else { 0 }
        if ($debt + $netBorrowing -lt 0) { $netBorrowing = -$debt }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing
        [decimal]$nopat = $ebit * (1 - $s.Tax[$ratioIndex])
        [decimal]$debtNeutralCash = $nopat + $da - $capex - $wcInvestment - $otherInvestment
        [decimal]$discountFactor = Discount-Factor $DiscountRate ($t + 1)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvCash += $pv

        $nwc = $targetNwc
        $netFixed += $capex - $da
        $otherOperating += $otherInvestment
        [decimal]$investedCapital = $nwc + $netFixed + $otherOperating
        $debt += $netBorrowing
        [decimal]$operatingEquity = $investedCapital - $debt
        $cumulativeLoss += $s.EcosystemLoss[$t]
        [decimal]$dcDecline = if ($peakDc -gt 0) { 1 - $dcRevenue / $peakDc } else { 0 }
        [decimal]$opMargin = $ebit / $revenue
        [decimal]$cnMargin = $opMargin + $s.CnPremium
        [decimal]$platformRevenue = $revenue * $s.PlatformShare[$t]
        [decimal]$platformDcShare = $platformRevenue / $dcRevenue

        [int]$o4Pass = if ($cumulativeLoss -ge [decimal]15148.5 -and $dcDecline -ge [decimal]0.20) { 1 } else { 0 }
        [int]$o3Pass = if ($s.NonNvidia[$t] -ge 3 -and (($dcRevenue -le $peakDc * [decimal]0.90) -or ($cnMargin -lt [decimal]0.50))) { 1 } else { 0 }
        [int]$o1Pass = if (($t + 1) -ge 2 -and $s.Nvidia[$t] -ge 4 -and
            ($platformRevenue -ge [decimal]30297 -or $platformDcShare -ge [decimal]0.10) -and
            ($debtNeutralCash / $revenue) -ge [decimal]0.35) { 1 } else { 0 }

        $rows += [pscustomobject]@{
            Period=$t+1; End=$PeriodEnds[$t]; Hyperscale=$h[$t]; ACIE=$a[$t]; Edge=$e[$t]; Revenue=$revenue
            HVolume=$s.HVol[$t]; HPrice=$s.HPrice[$t]; AVolume=$s.AVol[$t]; APrice=$s.APrice[$t]
            GrossMargin=$s.GM[$ratioIndex]; OpexRatio=$s.Opex[$ratioIndex]; OperatingIncome=$ebit; OperatingMargin=$opMargin
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; SBC=$revenue*$s.SBC[$ratioIndex]
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherInvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; DebtNeutralCash=$debtNeutralCash; PV=$pv
            NWC=$nwc; NetFixed=$netFixed; OtherOperating=$otherOperating; InvestedCapital=$investedCapital; Debt=$debt; OperatingEquity=$operatingEquity
            CumulativeLoss=$cumulativeLoss; DCRevenue=$dcRevenue; DCDecline=$dcDecline; NonNvidia=$s.NonNvidia[$t]
            CnMargin=$cnMargin; Nvidia=$s.Nvidia[$t]; PlatformRevenue=$platformRevenue; PlatformDcShare=$platformDcShare
            DebtNeutralMargin=$debtNeutralCash/$revenue; O1Pass=$o1Pass; O3Pass=$o3Pass; O4Pass=$o4Pass
        }
    }

    $last = $rows[9]
    [int]$terminalRatioIndex = if ($HoldP5Ratios) { 4 } else { 9 }
    [decimal]$terminalRevenue = $last.Revenue * (1 + $s.G)
    [decimal]$terminalGross = $terminalRevenue * $s.GM[$terminalRatioIndex]
    [decimal]$terminalOpex = $terminalRevenue * $s.Opex[$terminalRatioIndex]
    [decimal]$terminalEbit = $terminalGross - $terminalOpex
    [decimal]$terminalInterest = $last.Debt * [decimal]0.0490
    [decimal]$terminalPbt = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = if ($terminalPbt -gt 0) { $terminalPbt * $s.Tax[$terminalRatioIndex] } else { 0 }
    [decimal]$terminalNetIncome = $terminalPbt - $terminalTax
    [decimal]$terminalCapex = $terminalRevenue * $s.Capex[$terminalRatioIndex]
    [decimal]$terminalDA = $terminalRevenue * $s.DA[$terminalRatioIndex]
    [decimal]$terminalNwc = $terminalRevenue * $s.Nwc[$terminalRatioIndex]
    [decimal]$terminalWcInvestment = $terminalNwc - $last.NWC
    [decimal]$terminalOther = $terminalRevenue * $s.Other[$terminalRatioIndex]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWcInvestment + $terminalOther
    [decimal]$terminalNetBorrowing = if ($UseBorrowing) { $L * $terminalNetInvestment } else { 0 }
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWcInvestment - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalNopat = $terminalEbit * (1 - $s.Tax[$terminalRatioIndex])
    [decimal]$terminalReinvestmentRate = $terminalNetInvestment / $terminalNopat
    [decimal]$impliedRonic = if ($terminalReinvestmentRate -eq 0 -and $s.G -eq 0) { 0 } elseif ($terminalReinvestmentRate -eq 0) { throw "Non-zero terminal growth with zero reinvestment in $Id" } else { $s.G / $terminalReinvestmentRate }
    [decimal]$terminalInvestedCapital = $last.InvestedCapital + $terminalNetInvestment
    [decimal]$lastNopat = $last.OperatingIncome * (1 - $s.Tax[$terminalRatioIndex])
    [decimal]$terminalCapitalChange = $terminalInvestedCapital - $last.InvestedCapital
    [decimal]$balanceSheetRonic = if ($terminalCapitalChange -eq 0 -and ($terminalNopat - $lastNopat) -eq 0) { 0 } else { ($terminalNopat - $lastNopat) / $terminalCapitalChange }
    [decimal]$terminalValue = $terminalOwnerCash / ($DiscountRate - $s.G)
    [decimal]$terminalPv = $terminalValue / (Discount-Factor $DiscountRate 10)
    [decimal]$operatingEquityValue = $pvCash + $terminalPv
    [decimal]$unflooredEquityValue = $operatingEquityValue + $ExcessAssets
    [decimal]$equityValue = if ($unflooredEquityValue -gt 0) { $unflooredEquityValue } else { 0 }

    return [pscustomobject]@{
        Id=$Id; Name=$s.Name; Probability=$s.Probability; Rows=$rows; P1Revenue=$p1; G=$s.G
        TerminalRevenue=$terminalRevenue; TerminalGM=$s.GM[$terminalRatioIndex]; TerminalOpexRatio=$s.Opex[$terminalRatioIndex]
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWCInvestment=$terminalWcInvestment
        TerminalOther=$terminalOther; TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalReinvestmentRate=$terminalReinvestmentRate
        ImpliedRonic=$impliedRonic; BalanceSheetRonic=$balanceSheetRonic; TerminalValue=$terminalValue; TerminalPV=$terminalPv
        OperatingEquityValue=$operatingEquityValue; UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue
        PerShare=$equityValue/$Shares
    }
}

function Build-O5([decimal]$DiscountRate) {
    # Representative solvency path: no common distribution in P1; $20bn owner funding at P2,
    # followed immediately by restructuring with zero common recovery. Excess financial assets are
    # consumed by senior claims and do not enter common value in this mechanism.
    [decimal]$p1Cash = 0
    [decimal]$p2Cash = -20000
    [decimal]$pv = $p1Cash / (Discount-Factor $DiscountRate 1) + $p2Cash / (Discount-Factor $DiscountRate 2)
    [decimal]$unfloored = $pv
    [decimal]$floored = if ($unfloored -gt 0) { $unfloored } else { 0 }
    return [pscustomobject]@{ Id='O5'; Name='Solvency break'; Probability=$Probabilities.O5; UnflooredEquityValue=$unfloored;
        EquityValue=$floored; PerShare=$floored/$Shares; P1Cash=$p1Cash; P2Cash=$p2Cash; Recovery=[decimal]0 }
}

$Results = @{}
foreach ($id in @('O1','O2','O3','O4')) {
    $Results[$id] = Build-OperatingScenario $id $Hurdle $true $false
}
$Results.O5 = Build-O5 $Hurdle

# Sensitivities and required comparisons.
$Comparisons = @{}
foreach ($id in @('O1','O2','O3','O4')) {
    $noBorrow = Build-OperatingScenario $id $Hurdle $false $false
    $lowRate = Build-OperatingScenario $id ($Hurdle - [decimal]0.01) $true $false
    $highRate = Build-OperatingScenario $id ($Hurdle + [decimal]0.01) $true $false
    $preFade = Build-OperatingScenario $id $Hurdle $true $true
    $Comparisons[$id] = [pscustomobject]@{
        NoBorrowPerShare=$noBorrow.PerShare; LowRatePerShare=$lowRate.PerShare;
        HighRatePerShare=$highRate.PerShare; PreFadePerShare=$preFade.PerShare
    }
}

[decimal]$weightedPerShare = 0
foreach ($id in @('O1','O2','O3','O4','O5')) { $weightedPerShare += $Results[$id].Probability * $Results[$id].PerShare }

# -----------------------------
# Reproducible text output
# -----------------------------
"KNOWN_TEST|100/1.10|$KnownAnswer"
"CONSTANTS|Treasury=$Treasury10Y|ERP=$ImpliedERP|r=$Hurdle|Shares=$Shares|ExcessAssets=$ExcessAssets|FiledNWC=$FiledNwc|FiledFixed=$FiledNetFixed|FiledOther=$FiledOtherOperating|FiledIC=$FiledInvestedCapital|Debt=$OpeningDebtFiled|L=$L|WeightedDebtRate=$FiledEffectiveInterestRate|OpeningIC=$OpeningInvestedCapital"
"P1_WEIGHTS|FY27Q4=$P1Q4FY27Weight|FY28Q4=$P1Q4FY28Weight"
foreach ($id in @('O1','O2','O3','O4')) {
    $res = $Results[$id]
    "SCENARIO|$id|$($res.Name)|Probability=$($res.Probability)|P1Revenue=$($res.P1Revenue)"
    "SCHEDULE|ID|P|End|Hyperscale|ACIE|Edge|Revenue|GM|OpMargin|Interest|Tax|NetIncome|SBC|DA|Capex|WCInv|OtherReinv|NetInv|NetBorrow|OwnerCash|PV"
    foreach ($row in $res.Rows) {
        "SCHEDULE|$id|$($row.Period)|$($row.End)|$($row.Hyperscale)|$($row.ACIE)|$($row.Edge)|$($row.Revenue)|$($row.GrossMargin)|$($row.OperatingMargin)|$($row.Interest)|$($row.Tax)|$($row.NetIncome)|$($row.SBC)|$($row.DA)|$($row.Capex)|$($row.WCInvestment)|$($row.OtherReinvestment)|$($row.NetInvestment)|$($row.NetBorrowing)|$($row.OwnerCash)|$($row.PV)"
    }
    "BALANCE|ID|P|NWC|NetFixed|OtherOperating|InvestedCapital|Debt|OperatingEquity"
    foreach ($row in $res.Rows) {
        "BALANCE|$id|$($row.Period)|$($row.NWC)|$($row.NetFixed)|$($row.OtherOperating)|$($row.InvestedCapital)|$($row.Debt)|$($row.OperatingEquity)"
    }
    "TEST|ID|P|CumLoss|DCRevenue|DCDecline|NonNVDA|CnMargin|NVDA|PlatformRevenue|PlatformDCShare|DebtNeutralMargin|O1Pass|O3Pass|O4Pass"
    foreach ($row in $res.Rows) {
        "TEST|$id|$($row.Period)|$($row.CumulativeLoss)|$($row.DCRevenue)|$($row.DCDecline)|$($row.NonNvidia)|$($row.CnMargin)|$($row.Nvidia)|$($row.PlatformRevenue)|$($row.PlatformDcShare)|$($row.DebtNeutralMargin)|$($row.O1Pass)|$($row.O3Pass)|$($row.O4Pass)"
    }
    "TERMINAL|$id|Revenue=$($res.TerminalRevenue)|GM=$($res.TerminalGM)|Opex=$($res.TerminalOpexRatio)|DA=$($res.TerminalDA)|Capex=$($res.TerminalCapex)|WCInv=$($res.TerminalWCInvestment)|Other=$($res.TerminalOther)|NetInv=$($res.TerminalNetInvestment)|NetBorrow=$($res.TerminalNetBorrowing)|OwnerCash=$($res.TerminalOwnerCash)|ReinvestmentRate=$($res.TerminalReinvestmentRate)|RONIC=$($res.ImpliedRonic)|BSRONIC=$($res.BalanceSheetRonic)|TV=$($res.TerminalValue)|TVPV=$($res.TerminalPV)"
    "VALUE|$id|Operating=$($res.OperatingEquityValue)|Unfloored=$($res.UnflooredEquityValue)|PerShare=$($res.PerShare)|NoBorrowPS=$($Comparisons[$id].NoBorrowPerShare)|RateMinus100=$($Comparisons[$id].LowRatePerShare)|RatePlus100=$($Comparisons[$id].HighRatePerShare)|PreFadePS=$($Comparisons[$id].PreFadePerShare)"
}
"VALUE|O5|Unfloored=$($Results.O5.UnflooredEquityValue)|PerShare=$($Results.O5.PerShare)|Recovery=$($Results.O5.Recovery)"
"WEIGHTED|PerShare=$weightedPerShare"
