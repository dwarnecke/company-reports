$ErrorActionPreference = 'Stop'

# TELUS Corporation Stage: Model DCF.
# CAD millions except per-share amounts and ratios. Valuation date 2026-11-15.
# Every material calculation is performed here using [decimal] arithmetic.

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

function Pct([decimal]$x) { return $x / [decimal]100 }
function DF([decimal]$rate, [int]$period) {
    [decimal]$factor = [decimal]1
    for ($i = 1; $i -le $period; $i++) { $factor = $factor * ([decimal]1 + $rate) }
    return [decimal]1 / $factor
}
function Sum-Decimal($values) {
    [decimal]$total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}
function Fmt([decimal]$x) { return $x.ToString('0.0') }
function FmtPct([decimal]$x) { return ($x * [decimal]100).ToString('0.00') + '%' }

# Common constants.
[decimal]$treasury10y = [decimal]'0.0515'
[decimal]$impliedERP = [decimal]'0.0441'
[decimal]$r = $treasury10y + $impliedERP
[decimal]$rDown = $r - [decimal]'0.01'
[decimal]$rUp = $r + [decimal]'0.01'
[decimal]$g = [decimal]'0.025'
[decimal]$shares = [decimal]'1612.920326'
[decimal]$excessAssets = [decimal]1331
[decimal]$grossDebt = [decimal]31360
[decimal]$minimumCash = [decimal]750

# September 30, 2026 operating balance sheet. Excess cash, portfolio investments,
# pension surplus and derivatives are excluded; debt and dividends payable are financing.
[decimal]$operatingAssets =
    $minimumCash + [decimal]3569 + [decimal]280 + [decimal]458 + [decimal]441 +
    [decimal]267 + [decimal]330 + [decimal]512 + [decimal]18115 + [decimal]19799 +
    [decimal]8097 + ([decimal]4005 - [decimal]773 - [decimal]1486)
[decimal]$operatingLiabilities =
    [decimal]3903 + [decimal]117 + [decimal]951 + [decimal]455 + [decimal]538 +
    [decimal]1025 + [decimal]4416
[decimal]$investedCapital = $operatingAssets - $operatingLiabilities
[decimal]$L = $grossDebt / $investedCapital
[decimal]$openingNWC = ([decimal]3569 + [decimal]280 + [decimal]458 + [decimal]441 + [decimal]330 + [decimal]512) -
    ([decimal]3903 + [decimal]117 + [decimal]951 + [decimal]455)
[decimal]$openingLongLivedOperatingCapital = $investedCapital - $minimumCash - $openingNWC

# September 2026 quarter annualized segment starting points.
$segmentBase = [ordered]@{
    TTech = [decimal]15436
    Health = [decimal]2120
    Digital = [decimal]2948
    Eliminations = [decimal]-400
}
[decimal]$q3Revenue = Sum-Decimal $segmentBase.Values
[decimal]$q3AdjustedEBITDA = [decimal]1760 * [decimal]4
[decimal]$q3DA = [decimal]997 * [decimal]4
[decimal]$q3Capex = [decimal]701 * [decimal]4
[decimal]$taxRate = [decimal]'0.257'
[decimal]$sbcRatio = [decimal]'0.0075'
[decimal]$nciRatio = [decimal]'0.0010'
[decimal]$stubFraction = [decimal]46 / [decimal]365
[decimal]$periodOneNextYearFraction = [decimal]319 / [decimal]365
[decimal]$cashRestructuringStub = [decimal]105
[decimal]$cashRestructuringPeriodOne = [decimal]105

function A([string]$values) {
    $result = @()
    foreach ($item in $values.Split(',')) { $result += [decimal]::Parse($item.Trim(), [Globalization.CultureInfo]::InvariantCulture) }
    return ,$result
}

$outcomes = @(
    [ordered]@{
        ID='O1'; Name='Asset-led refocus'; Probability=[decimal]'0.36'; SalePeriod=2; SaleProceeds=[decimal]2470
        TTechGrowth=A '0.015,0.020,0.020,0.022,0.023,0.024,0.025,0.025,0.025,0.025'
        HealthGrowth=A '0.020,0.020,0,0,0,0,0,0,0,0'
        DigitalGrowth=A '-0.050,-0.020,0.010,0.015,0.020,0.022,0.024,0.025,0.025,0.025'
        ElimGrowth=A '0.010,0.015,0.020,0.020,0.020,0.022,0.024,0.025,0.025,0.025'
        TTechMargin=A '0.420,0.425,0.430,0.435,0.440,0.440,0.438,0.435,0.432,0.430'
        HealthMargin=A '0.170,0.180,0,0,0,0,0,0,0,0'
        DigitalMargin=A '0.085,0.095,0.105,0.110,0.115,0.120,0.120,0.120,0.120,0.120'
        Unallocated=A '-100,-102,-104,-106,-108,-110,-112,-114,-116,-118'
        DARatio=A '0.190,0.180,0.170,0.160,0.150,0.140,0.130,0.120,0.115,0.110'
        CapexRatio=A '0.125,0.115,0.105,0.100,0.100,0.105,0.110,0.115,0.120,0.128'
        WCRatio=A '0.0050,0.0050,0.0040,0.0035,0.0030,0.0025,0.0020,0.0020,0.0018,0.0015'
        OtherRatio=A '0.0050,0.0050,0.0050,0.0050,0.0070,0.0100,0.0120,0.0150,0.0180,0.0220'
        InterestRate=A '0.054,0.055,0.055,0.054,0.053,0.053,0.052,0.052,0.052,0.052'
    },
    [ordered]@{
        ID='O2'; Name='Cost-led repair'; Probability=[decimal]'0.32'; SalePeriod=0; SaleProceeds=[decimal]0
        TTechGrowth=A '0.015,0.020,0.025,0.027,0.027,0.026,0.025,0.025,0.025,0.025'
        HealthGrowth=A '0.030,0.035,0.035,0.032,0.030,0.028,0.025,0.025,0.025,0.025'
        DigitalGrowth=A '-0.040,0.000,0.020,0.030,0.030,0.028,0.025,0.025,0.025,0.025'
        ElimGrowth=A '0.010,0.015,0.020,0.022,0.023,0.024,0.025,0.025,0.025,0.025'
        TTechMargin=A '0.420,0.430,0.440,0.450,0.450,0.445,0.440,0.435,0.430,0.425'
        HealthMargin=A '0.175,0.185,0.195,0.200,0.200,0.195,0.190,0.185,0.180,0.180'
        DigitalMargin=A '0.090,0.100,0.110,0.125,0.130,0.130,0.125,0.120,0.120,0.120'
        Unallocated=A '-100,-102,-104,-106,-108,-110,-112,-114,-116,-118'
        DARatio=A '0.190,0.180,0.170,0.160,0.150,0.140,0.130,0.120,0.110,0.105'
        CapexRatio=A '0.120,0.110,0.100,0.100,0.100,0.105,0.110,0.115,0.120,0.125'
        WCRatio=A '0.0050,0.0050,0.0040,0.0035,0.0030,0.0025,0.0020,0.0020,0.0018,0.0015'
        OtherRatio=A '0.0050,0.0150,0.0050,0.0050,0.0070,0.0100,0.0120,0.0150,0.0180,0.0200'
        InterestRate=A '0.054,0.056,0.057,0.057,0.056,0.056,0.055,0.055,0.054,0.054'
    },
    [ordered]@{
        ID='O3'; Name='AI infrastructure scale'; Probability=[decimal]'0.11'; SalePeriod=0; SaleProceeds=[decimal]0
        TTechGrowth=A '0.025,0.035,0.045,0.050,0.045,0.040,0.035,0.030,0.027,0.025'
        HealthGrowth=A '0.030,0.040,0.040,0.035,0.030,0.028,0.025,0.025,0.025,0.025'
        DigitalGrowth=A '0.000,0.040,0.080,0.090,0.070,0.060,0.050,0.040,0.030,0.025'
        ElimGrowth=A '0.015,0.025,0.035,0.040,0.035,0.032,0.030,0.027,0.025,0.025'
        TTechMargin=A '0.420,0.430,0.440,0.450,0.460,0.460,0.450,0.445,0.440,0.435'
        HealthMargin=A '0.175,0.185,0.195,0.200,0.200,0.195,0.190,0.185,0.180,0.180'
        DigitalMargin=A '0.090,0.110,0.130,0.150,0.160,0.160,0.150,0.140,0.130,0.125'
        Unallocated=A '-100,-102,-105,-108,-111,-114,-117,-120,-123,-126'
        DARatio=A '0.190,0.180,0.170,0.160,0.150,0.140,0.130,0.120,0.110,0.105'
        CapexRatio=A '0.135,0.130,0.125,0.120,0.120,0.122,0.125,0.130,0.132,0.135'
        WCRatio=A '0.0060,0.0060,0.0050,0.0045,0.0040,0.0035,0.0030,0.0028,0.0026,0.0025'
        OtherRatio=A '0.0070,0.0170,0.0080,0.0100,0.0120,0.0150,0.0180,0.0200,0.0220,0.0240'
        InterestRate=A '0.054,0.056,0.058,0.059,0.058,0.058,0.057,0.057,0.056,0.055'
    },
    [ordered]@{
        ID='O4'; Name='Competitive erosion'; Probability=[decimal]'0.18'; SalePeriod=0; SaleProceeds=[decimal]0
        TTechGrowth=A '-0.010,-0.010,0.000,0.005,0.010,0.012,0.015,0.018,0.020,0.020'
        HealthGrowth=A '0.000,-0.010,0.000,0.005,0.010,0.015,0.018,0.020,0.020,0.020'
        DigitalGrowth=A '-0.100,-0.080,-0.050,-0.030,-0.010,0.000,0.010,0.015,0.020,0.020'
        ElimGrowth=A '-0.010,-0.010,0.000,0.005,0.008,0.010,0.012,0.015,0.018,0.020'
        TTechMargin=A '0.405,0.395,0.385,0.380,0.380,0.382,0.385,0.390,0.395,0.400'
        HealthMargin=A '0.150,0.140,0.140,0.145,0.150,0.155,0.160,0.165,0.170,0.170'
        DigitalMargin=A '0.070,0.050,0.040,0.040,0.050,0.060,0.070,0.080,0.090,0.100'
        Unallocated=A '-110,-115,-120,-122,-124,-126,-128,-130,-132,-134'
        DARatio=A '0.190,0.180,0.170,0.160,0.150,0.140,0.130,0.120,0.115,0.110'
        CapexRatio=A '0.125,0.120,0.115,0.110,0.105,0.105,0.108,0.110,0.115,0.120'
        WCRatio=A '0.0075,0.0075,0.0060,0.0050,0.0040,0.0030,0.0025,0.0020,0.0018,0.0015'
        OtherRatio=A '0.0050,0.0150,0.0050,0.0080,0.0100,0.0120,0.0180,0.0230,0.0270,0.0340'
        InterestRate=A '0.058,0.062,0.065,0.068,0.070,0.070,0.068,0.065,0.063,0.060'
    }
)

function Select-Index([int]$i, [bool]$holdPreFade) {
    if ($holdPreFade -and $i -ge 5) { return 4 }
    return $i
}

function Get-Stub([hashtable]$o, [bool]$zeroBorrowing) {
    [decimal]$revenue = $q3Revenue
    [decimal]$ebitda =
        $segmentBase.TTech * $o.TTechMargin[0] +
        $segmentBase.Health * $o.HealthMargin[0] +
        $segmentBase.Digital * $o.DigitalMargin[0] + $o.Unallocated[0]
    [decimal]$da = $revenue * $o.DARatio[0]
    [decimal]$capex = $revenue * $o.CapexRatio[0]
    [decimal]$wc = $revenue * $o.WCRatio[0]
    [decimal]$other = $revenue * $o.OtherRatio[0]
    [decimal]$netInvestmentAnnualized = $capex - $da + $wc + $other
    [decimal]$netInvestment = $netInvestmentAnnualized * $stubFraction + $cashRestructuringStub
    [decimal]$netBorrowing = if ($zeroBorrowing) { [decimal]0 } else { $L * $netInvestment }
    [decimal]$interest = $grossDebt * $o.InterestRate[0]
    [decimal]$pretax = $ebitda - $da - $interest
    [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
    [decimal]$nci = if (($pretax - $tax) -gt 0) { $revenue * $nciRatio } else { [decimal]0 }
    [decimal]$ni = $pretax - $tax - $nci
    [decimal]$ownerCash = ($ni + $da - $capex - $wc - $other) * $stubFraction - $cashRestructuringStub + $netBorrowing
    return [pscustomobject]@{
        NetInvestment=$netInvestment
        NetBorrowing=$netBorrowing
        OwnerCash=$ownerCash
        WCInvestment=$wc * $stubFraction
        LongLivedInvestment=($netInvestmentAnnualized - $wc) * $stubFraction + $cashRestructuringStub
    }
}

function Build-OperatingOutcome([hashtable]$o, [decimal]$discountRate, [bool]$zeroBorrowing, [bool]$holdPreFade) {
    $stub = Get-Stub $o $zeroBorrowing
    [decimal]$debt = $grossDebt + $stub.NetBorrowing
    if ($stub.OwnerCash -gt 0) { $debt -= $stub.OwnerCash }
    [decimal]$nwc = $openingNWC + $stub.WCInvestment
    [decimal]$longLived = $openingLongLivedOperatingCapital + $stub.LongLivedInvestment
    [decimal]$ic = $minimumCash + $nwc + $longLived
    [decimal]$ttech = $segmentBase.TTech
    [decimal]$health = $segmentBase.Health
    [decimal]$digital = $segmentBase.Digital
    [decimal]$elim = $segmentBase.Eliminations
    [decimal]$pvCash = [decimal]0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$j = Select-Index $i $holdPreFade
        [decimal]$nextTTech = $ttech * ([decimal]1 + $o.TTechGrowth[$j])
        [decimal]$nextHealth = if (($o.SalePeriod -gt 0) -and (($i + 1) -gt $o.SalePeriod)) { [decimal]0 } else { $health * ([decimal]1 + $o.HealthGrowth[$j]) }
        [decimal]$nextDigital = $digital * ([decimal]1 + $o.DigitalGrowth[$j])
        [decimal]$nextElim = $elim * ([decimal]1 + $o.ElimGrowth[$j])

        if ($i -eq 0) {
            $periodTTech = $ttech * $stubFraction + $nextTTech * $periodOneNextYearFraction
            $periodHealth = $health * $stubFraction + $nextHealth * $periodOneNextYearFraction
            $periodDigital = $digital * $stubFraction + $nextDigital * $periodOneNextYearFraction
            $periodElim = $elim * $stubFraction + $nextElim * $periodOneNextYearFraction
        } else {
            $periodTTech = $nextTTech; $periodHealth = $nextHealth
            $periodDigital = $nextDigital; $periodElim = $nextElim
        }
        $ttech = $nextTTech; $health = $nextHealth; $digital = $nextDigital; $elim = $nextElim

        [decimal]$revenue = $periodTTech + $periodHealth + $periodDigital + $periodElim
        [decimal]$ebitda =
            $periodTTech * $o.TTechMargin[$j] +
            $periodHealth * $o.HealthMargin[$j] +
            $periodDigital * $o.DigitalMargin[$j] + $o.Unallocated[$j]
        [decimal]$da = $revenue * $o.DARatio[$j]
        [decimal]$ebit = $ebitda - $da
        [decimal]$interest = $debt * $o.InterestRate[$j]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        [decimal]$nci = if (($pretax - $tax) -gt 0) { $revenue * $nciRatio } else { [decimal]0 }
        [decimal]$ni = $pretax - $tax - $nci
        [decimal]$capex = $revenue * $o.CapexRatio[$j]
        [decimal]$wc = $revenue * $o.WCRatio[$j]
        [decimal]$normalOther = $revenue * $o.OtherRatio[$j]
        if ($i -eq 0) { $normalOther += $cashRestructuringPeriodOne }
        [decimal]$sale = if (($o.SalePeriod -gt 0) -and (($i + 1) -eq $o.SalePeriod)) { $o.SaleProceeds } else { [decimal]0 }
        [decimal]$other = $normalOther - $sale
        [decimal]$organicNetInvestment = $capex - $da + $wc + $normalOther
        [decimal]$netInvestment = $organicNetInvestment - $sale
        [decimal]$netBorrowing = if ($zeroBorrowing) { [decimal]0 } else { $L * $organicNetInvestment - $sale }
        [decimal]$ownerCash = $ni + $da - $capex - $wc - $other + $netBorrowing
        [decimal]$sbc = $revenue * $sbcRatio
        [decimal]$debtOpen = $debt
        [decimal]$icOpen = $ic
        [decimal]$nwcOpen = $nwc
        [decimal]$longLivedOpen = $longLived
        $debt += $netBorrowing
        if ($debt -lt 0) { $debt = [decimal]0 }
        $nwc += $wc
        $longLived += ($capex - $da + $other)
        $ic = $minimumCash + $nwc + $longLived
        [decimal]$df = DF $discountRate ($i + 1)
        [decimal]$pv = $ownerCash * $df
        $pvCash += $pv
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=([datetime]'2026-11-15').AddYears($i+1).ToString('yyyy-MM-dd')
            TTech=$periodTTech; Health=$periodHealth; Digital=$periodDigital; Eliminations=$periodElim
            Revenue=$revenue; EBITDA=$ebitda; EBITDAMargin=$ebitda/$revenue; DA=$da; EBIT=$ebit
            DebtOpen=$debtOpen; Interest=$interest; Pretax=$pretax; Tax=$tax; NCI=$nci; NICommon=$ni
            SBC=$sbc; Capex=$capex; WCInvestment=$wc; OtherReinvestment=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            DebtClose=$debt; ICOpen=$icOpen; ICClose=$ic; NWCOpen=$nwcOpen; NWCClose=$nwc
            LongLivedOpen=$longLivedOpen; LongLivedClose=$longLived; OperatingCash=$minimumCash
            DiscountFactor=$df; PV=$pv; SaleProceeds=$sale
        }
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    [decimal]$terminalEBITDAMargin = $last.EBITDAMargin
    [decimal]$terminalEBITDA = $terminalRevenue * $terminalEBITDAMargin
    [decimal]$terminalDA = $terminalRevenue * $o.DARatio[(Select-Index 9 $holdPreFade)]
    [decimal]$terminalEBIT = $terminalEBITDA - $terminalDA
    [decimal]$terminalInterest = $last.DebtClose * $o.InterestRate[(Select-Index 9 $holdPreFade)]
    [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { [decimal]0 }
    [decimal]$terminalNCI = if (($terminalPretax - $terminalTax) -gt 0) { $terminalRevenue * $nciRatio } else { [decimal]0 }
    [decimal]$terminalNI = $terminalPretax - $terminalTax - $terminalNCI
    [decimal]$terminalCapex = $terminalRevenue * $o.CapexRatio[(Select-Index 9 $holdPreFade)]
    [decimal]$terminalWC = $terminalRevenue * $o.WCRatio[(Select-Index 9 $holdPreFade)]
    [decimal]$terminalOther = $terminalRevenue * $o.OtherRatio[(Select-Index 9 $holdPreFade)]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    [decimal]$terminalNetBorrowing = if ($zeroBorrowing) { [decimal]0 } else { $L * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($discountRate - $g)
    [decimal]$pvTerminal = $terminalValue * (DF $discountRate 10)
    [decimal]$equityUnfloored = $pvCash + $pvTerminal + $excessAssets
    [decimal]$equity = if ($equityUnfloored -gt 0) { $equityUnfloored } else { [decimal]0 }
    [decimal]$perShare = $equity / $shares
    [decimal]$nopat = $terminalEBIT * ([decimal]1 - $taxRate)
    [decimal]$reinvestmentRate = if ($nopat -ne 0) { $terminalNetInvestment / $nopat } else { [decimal]0 }
    [decimal]$impliedRONIC = if ($reinvestmentRate -ne 0) { $g / $reinvestmentRate } else { [decimal]0 }
    [decimal]$terminalICClose = $last.ICClose + $terminalNetInvestment
    [decimal]$averageIC = ($last.ICClose + $terminalICClose) / [decimal]2
    [decimal]$balanceSheetROIC = if ($averageIC -ne 0) { $nopat / $averageIC } else { [decimal]0 }

    return [pscustomobject]@{
        ID=$o.ID; Name=$o.Name; Probability=$o.Probability; Rows=$rows; Stub=$stub
        PVCash=$pvCash; PVTerminal=$pvTerminal; EquityUnfloored=$equityUnfloored; Equity=$equity; PerShare=$perShare
        TerminalRevenue=$terminalRevenue; TerminalEBITDAMargin=$terminalEBITDAMargin; TerminalDA=$terminalDA
        TerminalCapex=$terminalCapex; TerminalWC=$terminalWC; TerminalOther=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; NOPAT=$nopat
        ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRONIC; BalanceSheetROIC=$balanceSheetROIC
    }
}

function Build-Restructuring([decimal]$discountRate, [bool]$zeroBorrowing) {
    $growthT = A '-0.03,-0.06,-0.10'
    $growthH = A '-0.05,-0.08,-0.15'
    $growthD = A '-0.12,-0.15,-0.20'
    $marginT = A '0.35,0.30,0.22'
    $marginH = A '0.10,0.05,0.00'
    $marginD = A '0.00,-0.05,-0.10'
    $daRatio = A '0.18,0.16,0.14'
    $capexRatio = A '0.10,0.08,0.06'
    $wcRatio = A '0.01,0.01,0.01'
    $otherRatio = A '0.005,0.005,0.005'
    $interestRate = A '0.07,0.09,0.12'
    $maturities = A '3854,2422,1795'
    [decimal]$debt = $grossDebt
    [decimal]$nwc = $openingNWC
    [decimal]$longLived = $openingLongLivedOperatingCapital
    [decimal]$ic = $minimumCash + $nwc + $longLived
    [decimal]$ttech = $segmentBase.TTech
    [decimal]$health = $segmentBase.Health
    [decimal]$digital = $segmentBase.Digital
    [decimal]$elim = $segmentBase.Eliminations
    [decimal]$pvCash = [decimal]0
    $rows = @()
    for ($i = 0; $i -lt 10; $i++) {
        if ($i -lt 3) {
            $ttech *= ([decimal]1 + $growthT[$i]); $health *= ([decimal]1 + $growthH[$i]); $digital *= ([decimal]1 + $growthD[$i]); $elim *= [decimal]'0.97'
            [decimal]$revenue = $ttech + $health + $digital + $elim
            [decimal]$ebitda = $ttech*$marginT[$i] + $health*$marginH[$i] + $digital*$marginD[$i] - ([decimal]200 + [decimal]50*$i)
            [decimal]$da = $revenue*$daRatio[$i]
            [decimal]$interest = $debt*$interestRate[$i]
            [decimal]$pretax = $ebitda - $da - $interest
            [decimal]$tax = [decimal]0
            [decimal]$ni = $pretax
            [decimal]$capex = $revenue*$capexRatio[$i]
            [decimal]$wc = $revenue*$wcRatio[$i]
            [decimal]$other = $revenue*$otherRatio[$i]
            if ($i -eq 0) { $other += $cashRestructuringPeriodOne }
            [decimal]$netInvestment = $capex-$da+$wc+$other
            [decimal]$netBorrowing = if ($zeroBorrowing) { [decimal]0 } else { -$maturities[$i] }
            [decimal]$ownerCash = $ni+$da-$capex-$wc-$other+$netBorrowing
            [decimal]$debtOpen=$debt; [decimal]$icOpen=$ic; [decimal]$nwcOpen=$nwc; [decimal]$longLivedOpen=$longLived
            $debt += $netBorrowing; if ($debt -lt 0) { $debt=[decimal]0 }
            $nwc += $wc; $longLived += ($capex-$da+$other); $ic=$minimumCash+$nwc+$longLived
            [decimal]$df=DF $discountRate ($i+1); [decimal]$pv=$ownerCash*$df; $pvCash += $pv
            $rows += [pscustomobject]@{
                Period=$i+1; EndDate=([datetime]'2026-11-15').AddYears($i+1).ToString('yyyy-MM-dd')
                TTech=$ttech; Health=$health; Digital=$digital; Eliminations=$elim; Revenue=$revenue
                EBITDA=$ebitda; EBITDAMargin=$ebitda/$revenue; DA=$da; EBIT=$ebitda-$da
                DebtOpen=$debtOpen; Interest=$interest; Pretax=$pretax; Tax=$tax; NCI=[decimal]0; NICommon=$ni
                SBC=$revenue*$sbcRatio; Capex=$capex; WCInvestment=$wc; OtherReinvestment=$other
                NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
                DebtClose=$debt; ICOpen=$icOpen; ICClose=$ic; NWCOpen=$nwcOpen; NWCClose=$nwc
                LongLivedOpen=$longLivedOpen; LongLivedClose=$longLived; OperatingCash=$minimumCash
                DiscountFactor=$df; PV=$pv; SaleProceeds=[decimal]0
            }
        } else {
            $rows += [pscustomobject]@{
                Period=$i+1; EndDate=([datetime]'2026-11-15').AddYears($i+1).ToString('yyyy-MM-dd')
                TTech=[decimal]0; Health=[decimal]0; Digital=[decimal]0; Eliminations=[decimal]0; Revenue=[decimal]0
                EBITDA=[decimal]0; EBITDAMargin=[decimal]0; DA=[decimal]0; EBIT=[decimal]0
                DebtOpen=$debt; Interest=[decimal]0; Pretax=[decimal]0; Tax=[decimal]0; NCI=[decimal]0; NICommon=[decimal]0
                SBC=[decimal]0; Capex=[decimal]0; WCInvestment=[decimal]0; OtherReinvestment=[decimal]0
                NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCash=[decimal]0
                DebtClose=$debt; ICOpen=$ic; ICClose=$ic; NWCOpen=$nwc; NWCClose=$nwc
                LongLivedOpen=$longLived; LongLivedClose=$longLived; OperatingCash=$minimumCash
                DiscountFactor=(DF $discountRate ($i+1)); PV=[decimal]0; SaleProceeds=[decimal]0
            }
        }
    }
    [decimal]$recovery = [decimal]0
    [decimal]$equityUnfloored = $pvCash + $recovery + $excessAssets
    [decimal]$equity = if ($equityUnfloored -gt 0) { $equityUnfloored } else { [decimal]0 }
    return [pscustomobject]@{
        ID='O5'; Name='Funding restructuring'; Probability=[decimal]'0.03'; Rows=$rows; PVCash=$pvCash; PVTerminal=[decimal]0
        EquityUnfloored=$equityUnfloored; Equity=$equity; PerShare=$equity/$shares; Recovery=$recovery
    }
}

Write-Output 'Known decimal check: 2 + 3 = 5'
'Rate: {0} + {1} = {2}' -f (FmtPct $treasury10y),(FmtPct $impliedERP),(FmtPct $r)
'Operating assets {0:N0} - operating liabilities {1:N0} = invested capital {2:N0}; NWC {3:N0}; long-lived operating capital {4:N0}' -f $operatingAssets,$operatingLiabilities,$investedCapital,$openingNWC,$openingLongLivedOperatingCapital
'L: gross debt {0:N0} / invested capital {1:N0} = {2}' -f $grossDebt,$investedCapital,(FmtPct $L)
'Q3 annualized: revenue {0:N0}; adjusted EBITDA {1:N0}; D&A {2:N0}; capex {3:N0}' -f $q3Revenue,$q3AdjustedEBITDA,$q3DA,$q3Capex

$results = @()
foreach ($o in $outcomes) {
    $base = Build-OperatingOutcome $o $r $false $false
    $zero = Build-OperatingOutcome $o $r $true $false
    $down = Build-OperatingOutcome $o $rDown $false $false
    $up = Build-OperatingOutcome $o $rUp $false $false
    $noFade = Build-OperatingOutcome $o $r $false $true
    $results += [pscustomobject]@{ Base=$base; Zero=$zero; Down=$down; Up=$up; NoFade=$noFade }
}
$o5 = Build-Restructuring $r $false
$o5zero = Build-Restructuring $r $true
$o5down = Build-Restructuring $rDown $false
$o5up = Build-Restructuring $rUp $false
$results += [pscustomobject]@{ Base=$o5; Zero=$o5zero; Down=$o5down; Up=$o5up; NoFade=$null }

[decimal]$weighted = [decimal]0
Write-Output ''
Write-Output 'VALUATION SUMMARY'
Write-Output 'ID|Probability|PerShare|ZeroBorrowing|Rate-100bp|Rate+100bp|NoFade|UnflooredEquity'
foreach ($result in $results) {
    $b=$result.Base; $weighted += $b.Probability*$b.PerShare
    $noFadeValue = if ($null -eq $result.NoFade) { [decimal]0 } else { $result.NoFade.PerShare }
    '{0}|{1}|{2:N2}|{3:N2}|{4:N2}|{5:N2}|{6:N2}|{7:N1}' -f $b.ID,(FmtPct $b.Probability),$b.PerShare,$result.Zero.PerShare,$result.Down.PerShare,$result.Up.PerShare,$noFadeValue,$b.EquityUnfloored
}
'Weighted per share|{0:N2}' -f $weighted

foreach ($result in $results) {
    $b=$result.Base
    Write-Output ''
    Write-Output (('{0} {1}' -f $b.ID,$b.Name).ToUpper())
    if ($b.PSObject.Properties.Name -contains 'Stub') {
        'Stub 46 days: net investment {0:N1}; net borrowing {1:N1}; owner cash {2:N1}' -f $b.Stub.NetInvestment,$b.Stub.NetBorrowing,$b.Stub.OwnerCash
    }
    Write-Output 'P|End|TTech|Health|Digital|Elim|Revenue|EBITDA|EBITDA%|D&A|EBIT|DebtOpen|Interest|Pretax|Tax|NICommon|SBC|Capex|WCInv|OtherReinv|NetInv|NetBorrow|OwnerCash|DebtClose|NWC|LongLived|ICClose|DF|PV'
    foreach ($row in $b.Rows) {
        '{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}|{22}|{23}|{24}|{25}|{26}|{27}|{28}' -f `
            $row.Period,$row.EndDate,(Fmt $row.TTech),(Fmt $row.Health),(Fmt $row.Digital),(Fmt $row.Eliminations),(Fmt $row.Revenue),(Fmt $row.EBITDA),(FmtPct $row.EBITDAMargin),(Fmt $row.DA),(Fmt $row.EBIT),(Fmt $row.DebtOpen),(Fmt $row.Interest),(Fmt $row.Pretax),(Fmt $row.Tax),(Fmt $row.NICommon),(Fmt $row.SBC),(Fmt $row.Capex),(Fmt $row.WCInvestment),(Fmt $row.OtherReinvestment),(Fmt $row.NetInvestment),(Fmt $row.NetBorrowing),(Fmt $row.OwnerCash),(Fmt $row.DebtClose),(Fmt $row.NWCClose),(Fmt $row.LongLivedClose),(Fmt $row.ICClose),$row.DiscountFactor.ToString('0.000000'),(Fmt $row.PV)
    }
    if ($b.PSObject.Properties.Name -contains 'TerminalRevenue') {
        'Terminal next year: Revenue {0:N1}; EBITDA margin {1}; D&A {2:N1}; capex {3:N1}; WC {4:N1}; other {5:N1}; net investment {6:N1}; net borrowing {7:N1}; owner cash {8:N1}' -f $b.TerminalRevenue,(FmtPct $b.TerminalEBITDAMargin),$b.TerminalDA,$b.TerminalCapex,$b.TerminalWC,$b.TerminalOther,$b.TerminalNetInvestment,$b.TerminalNetBorrowing,$b.TerminalOwnerCash
        'Terminal: NOPAT {0:N1}; reinvestment rate {1}; implied RONIC {2}; balance-sheet ROIC {3}; TV {4:N1}; PV(TV) {5:N1}' -f $b.NOPAT,(FmtPct $b.ReinvestmentRate),(FmtPct $b.ImpliedRONIC),(FmtPct $b.BalanceSheetROIC),$b.TerminalValue,$b.PVTerminal
    } else {
        'Restructuring common recovery: {0:N1}' -f $b.Recovery
    }
    'Value: PV cash {0:N1}; PV terminal {1:N1}; excess assets {2:N1}; unfloored equity {3:N1}; per share {4:N2}' -f $b.PVCash,$b.PVTerminal,$excessAssets,$b.EquityUnfloored,$b.PerShare
}
