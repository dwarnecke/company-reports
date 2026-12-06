$ErrorActionPreference = 'Stop'

# DraftKings model-stage DCF. All monetary figures are USD millions except per-share data.
# Inputs are stated here so later stages can change an assumption and rerun the model.
[decimal]$Treasury10Y = 0.0498       # U.S. Treasury, 2026-11-10 nominal 10-year par yield
[decimal]$ImpliedERP = 0.0441        # Damodaran, 2026-11-01, TTM adjusted-payout ERP
[decimal]$Hurdle = $Treasury10Y + $ImpliedERP
[datetime]$ValuationDate = Get-Date '2026-11-10'
[decimal]$Shares = 545.37809          # diluted Class A-equivalent shares, millions
[decimal]$ExcessAssets = 563.679
[decimal]$OpeningDebt = 2236.000      # principal
[decimal]$MinimumOperatingCash = 600.000
[decimal]$OpeningPPEAndIntangibles = 90.734 + 809.503
[decimal]$Goodwill = 1597.647
[decimal]$OpeningNWC = 100.449 + 121.519 - 858.953
[decimal]$OpeningInvestedCapital = $MinimumOperatingCash + $OpeningPPEAndIntangibles + $Goodwill + $OpeningNWC
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital
[decimal]$OpeningNOL = 4300.000       # federal NOL at 2025-12-31; no benefit for 2026 loss added
[decimal]$TaxRate = 0.27              # management's Q3 2026 non-GAAP normalized rate
[decimal[]]$DebtRate = @(0.0324,0.0490,0.0575,0.0575,0.0575,0.0575,0.0575,0.0575,0.0575,0.0575)

function DArray([double[]]$Values) {
    [decimal[]]$out = @()
    foreach ($v in $Values) { $out += [decimal]$v }
    return ,$out
}

function Build-Index([decimal]$Start, [decimal[]]$Growth) {
    [decimal[]]$out = @($Start)
    [decimal]$value = $Start
    foreach ($g in $Growth) {
        $value = $value * (1 + $g)
        $out += $value
    }
    return ,$out
}

function Discount-Factor([decimal]$Rate, [int]$Period) {
    [decimal]$f = 1
    if ($Period -gt 0) {
        1..$Period | ForEach-Object { $f = $f * (1 + $Rate) }
    }
    return $f
}

function Tax-Step([decimal]$Pretax, [decimal]$NOL) {
    [decimal]$tax = 0
    [decimal]$used = 0
    if ($Pretax -gt 0) {
        # Post-2017 federal NOLs can generally shelter 80% of taxable income. Applying the
        # full 27% normalized combined rate to the residual is conservative while NOLs remain.
        [decimal]$maxUse = $Pretax * 0.80
        if ($NOL -lt $maxUse) { $used = $NOL } else { $used = $maxUse }
        [decimal]$taxable = $Pretax - $used
        $tax = $taxable * $TaxRate
    }
    return [pscustomobject]@{ Tax=$tax; Used=$used; ClosingNOL=($NOL-$used) }
}

# Each operating outcome uses observable product drivers. Sports revenue = consumer volume
# ($bn) x net-revenue margin x 1,000. iGaming and Other use activity indices x revenue/index.
# Predictions revenue = active customers (millions) x revenue/customer (dollars).
$outcomes = @(
    @{
        Id='O1'; Name='Exchange Flywheel'; Probability=[decimal]0.23; G=[decimal]0.035
        SportsVolume=DArray @(64,69,74,79,84,89,94,99,104,109)
        SportsNRM=DArray @(0.072,0.074,0.076,0.078,0.080,0.081,0.082,0.083,0.084,0.085)
        IGIndex=Build-Index 100 (DArray @(0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035)); IGRevPerIndex=[decimal]20.35
        OtherIndex=Build-Index 100 (DArray @(0.05,0.05,0.04,0.04,0.03,0.03,0.025,0.025,0.02)); OtherRevPerIndex=[decimal]4.15
        PredCustomers=DArray @(2.0,2.8,3.7,4.6,5.4,6.1,6.7,7.2,7.6,8.0)
        PredRevPerCustomer=DArray @(325,400,475,550,620,675,720,750,775,780)
        AdjEBITDAMargin=DArray @(0.120,0.135,0.200,0.230,0.245,0.265,0.275,0.2825,0.2875,0.290)
        SBCRatio=DArray @(0.044,0.041,0.038,0.035,0.033,0.031,0.030,0.029,0.028,0.028)
        DARatio=DArray @(0.040,0.039,0.037,0.035,0.034,0.0325,0.031,0.030,0.029,0.028)
        CapexRatio=DArray @(0.028,0.032,0.035,0.037,0.039,0.041,0.0425,0.0435,0.0445,0.045)
        NWCRatio=DArray @(-0.085,-0.083,-0.082,-0.081,-0.080,-0.080,-0.080,-0.080,-0.080,-0.080)
        OtherReinvestRatio=DArray @(0.008,0.009,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010)
        Access=DArray @(45,52,58,62,65,68,70,72,74,75)
        CohortPayback=DArray @(20,42,68,88,100,100,100,100,100,100)
        PredDirectOCF=DArray @(-300,-100,75,300,600,850,1050,1200,1300,1400)
        SpendCeased4Q=DArray @(0,0,0,0,0,0,0,0,0,0)
        PredActive=DArray @(1,1,1,1,1,1,1,1,1,1)
    },
    @{
        Id='O2'; Name='Core Harvest'; Probability=[decimal]0.34; G=[decimal]0.030
        SportsVolume=DArray @(63.5,68,72.5,77,81.5,86,90.5,95,99.5,104)
        SportsNRM=DArray @(0.071,0.073,0.075,0.077,0.078,0.079,0.080,0.081,0.082,0.083)
        IGIndex=Build-Index 100 (DArray @(0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.03,0.025)); IGRevPerIndex=[decimal]20.00
        OtherIndex=Build-Index 100 (DArray @(0.03,0.03,0.03,0.03,0.03,0.03,0.025,0.025,0.02)); OtherRevPerIndex=[decimal]4.10
        PredCustomers=DArray @(2.0,1.5,0.5,0,0,0,0,0,0,0)
        PredRevPerCustomer=DArray @(275,233.333333,200,0,0,0,0,0,0,0)
        AdjEBITDAMargin=DArray @(0.120,0.150,0.210,0.210,0.213,0.225,0.230,0.235,0.240,0.245)
        SBCRatio=DArray @(0.044,0.040,0.036,0.033,0.031,0.030,0.029,0.028,0.0275,0.027)
        DARatio=DArray @(0.040,0.038,0.036,0.034,0.033,0.032,0.0315,0.031,0.0305,0.030)
        CapexRatio=DArray @(0.028,0.029,0.030,0.032,0.034,0.036,0.037,0.038,0.039,0.040)
        NWCRatio=DArray @(-0.085,-0.083,-0.082,-0.081,-0.080,-0.080,-0.080,-0.080,-0.080,-0.080)
        OtherReinvestRatio=DArray @(0.006,0.006,0.006,0.006,0.007,0.008,0.009,0.010,0.010,0.010)
        Access=DArray @(40,30,22,18,15,12,10,10,10,10)
        CohortPayback=DArray @(20,40,55,65,70,70,70,70,70,70)
        PredDirectOCF=DArray @(-250,-100,-25,0,0,0,0,0,0,0)
        SpendCeased4Q=DArray @(0,0,1,1,1,1,1,1,1,1)
        PredActive=DArray @(1,1,0,0,0,0,0,0,0,0)
    },
    @{
        Id='O3'; Name='Costly Coexistence'; Probability=[decimal]0.27; G=[decimal]0.025
        SportsVolume=DArray @(64,68,72,75,78,81,84,87,90,93)
        SportsNRM=DArray @(0.0705,0.071,0.0715,0.072,0.0725,0.073,0.0735,0.074,0.0745,0.075)
        IGIndex=Build-Index 100 (DArray @(0.07,0.06,0.05,0.045,0.04,0.035,0.03,0.025,0.025)); IGRevPerIndex=[decimal]20.00
        OtherIndex=Build-Index 100 (DArray @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)); OtherRevPerIndex=[decimal]4.10
        PredCustomers=DArray @(2.0,2.5,2.9,3.2,3.4,3.6,3.8,4.0,4.2,4.4)
        PredRevPerCustomer=DArray @(300,340,370,390,405,420,435,450,465,480)
        AdjEBITDAMargin=DArray @(0.110,0.135,0.150,0.160,0.170,0.175,0.180,0.1825,0.185,0.185)
        SBCRatio=DArray @(0.045,0.043,0.040,0.038,0.036,0.035,0.034,0.033,0.032,0.032)
        DARatio=DArray @(0.040,0.039,0.038,0.037,0.036,0.035,0.034,0.033,0.0325,0.032)
        CapexRatio=DArray @(0.029,0.031,0.032,0.033,0.034,0.035,0.0355,0.036,0.036,0.036)
        NWCRatio=DArray @(-0.085,-0.082,-0.080,-0.078,-0.077,-0.076,-0.075,-0.075,-0.075,-0.075)
        OtherReinvestRatio=DArray @(0.008,0.009,0.009,0.009,0.009,0.009,0.009,0.010,0.010,0.010)
        Access=DArray @(38,40,42,44,45,45,45,45,45,45)
        CohortPayback=DArray @(18,35,55,72,88,95,100,100,100,100)
        PredDirectOCF=DArray @(-300,-175,-75,0,50,75,100,125,150,175)
        SpendCeased4Q=DArray @(0,0,0,0,0,0,0,0,0,0)
        PredActive=DArray @(1,1,1,1,1,1,1,1,1,1)
    },
    @{
        Id='O4'; Name='Platform Erosion'; Probability=[decimal]0.13; G=[decimal]0.010
        SportsVolume=DArray @(61,60,59,58,57,56,55,55,55,55)
        SportsNRM=DArray @(0.068,0.067,0.066,0.065,0.064,0.063,0.062,0.0615,0.061,0.061)
        IGIndex=Build-Index 100 (DArray @(0.02,0.01,0,-0.01,-0.01,-0.01,0,0.01,0.01)); IGRevPerIndex=[decimal]18.75
        OtherIndex=Build-Index 100 (DArray @(-0.02,-0.02,-0.02,-0.02,-0.02,-0.01,0,0,0)); OtherRevPerIndex=[decimal]3.80
        PredCustomers=DArray @(2.0,2.0,1.8,1.4,1.0,0.5,0.25,0,0,0)
        PredRevPerCustomer=DArray @(200,225,222.222222,214.285714,200,200,200,0,0,0)
        AdjEBITDAMargin=DArray @(0.060,0.070,0.080,0.080,0.080,0.075,0.075,0.080,0.085,0.100)
        SBCRatio=DArray @(0.050,0.050,0.049,0.049,0.048,0.048,0.047,0.047,0.046,0.045)
        DARatio=DArray @(0.040,0.040,0.039,0.039,0.038,0.038,0.037,0.037,0.036,0.035)
        CapexRatio=DArray @(0.025,0.025,0.026,0.027,0.028,0.029,0.030,0.031,0.032,0.033)
        NWCRatio=DArray @(-0.080,-0.075,-0.070,-0.065,-0.060,-0.058,-0.056,-0.054,-0.052,-0.050)
        OtherReinvestRatio=DArray @(0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006)
        Access=DArray @(35,34,32,30,28,26,24,20,18,15)
        CohortPayback=DArray @(15,28,40,50,58,62,65,65,65,65)
        PredDirectOCF=DArray @(-350,-300,-250,-225,-175,-125,-75,0,0,0)
        SpendCeased4Q=DArray @(0,0,0,0,0,0,0,1,1,1)
        PredActive=DArray @(1,1,1,1,1,1,1,0,0,0)
    }
)

function Build-OperatingOutcome($o) {
    $rows = @()
    [decimal]$debt = $OpeningDebt
    [decimal]$nwc = $OpeningNWC
    [decimal]$netCapitalAssets = $OpeningPPEAndIntangibles
    [decimal]$nol = $OpeningNOL
    [decimal]$lastRevenue = 0
    [decimal]$pvExplicit = 0
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$sports = $o.SportsVolume[$i] * $o.SportsNRM[$i] * 1000
        [decimal]$igaming = $o.IGIndex[$i] * $o.IGRevPerIndex
        [decimal]$other = $o.OtherIndex[$i] * $o.OtherRevPerIndex
        [decimal]$pred = $o.PredCustomers[$i] * $o.PredRevPerCustomer[$i]
        [decimal]$revenue = $sports + $igaming + $other + $pred
        [decimal]$growth = 0
        if ($i -gt 0) { $growth = $revenue / $lastRevenue - 1 }
        [decimal]$adjEBITDA = $revenue * $o.AdjEBITDAMargin[$i]
        [decimal]$sbc = $revenue * $o.SBCRatio[$i]
        [decimal]$da = $revenue * $o.DARatio[$i]
        [decimal]$ebit = $adjEBITDA - $sbc - $da
        [decimal]$interest = $debt * $DebtRate[$i]
        [decimal]$pretax = $ebit - $interest
        $taxStep = Tax-Step $pretax $nol
        [decimal]$tax = $taxStep.Tax
        $nol = $taxStep.ClosingNOL
        [decimal]$ni = $pretax - $tax
        [decimal]$capex = $revenue * $o.CapexRatio[$i]
        [decimal]$newNWC = $revenue * $o.NWCRatio[$i]
        [decimal]$wcInvestment = $newNWC - $nwc
        [decimal]$otherReinvestment = $revenue * $o.OtherReinvestRatio[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ocf = $ni + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$sustainableOCF = $ocf - $netBorrowing
        [decimal]$openDebt = $debt
        $debt = $debt + $netBorrowing
        [decimal]$openNetCapitalAssets = $netCapitalAssets
        $netCapitalAssets = $netCapitalAssets + $capex + $otherReinvestment - $da
        $nwc = $newNWC
        [decimal]$investedCapital = $MinimumOperatingCash + $Goodwill + $netCapitalAssets + $nwc
        [decimal]$balanceCheck = $investedCapital - $OpeningInvestedCapital
        [decimal]$cumulativeInvestment = $netCapitalAssets - $OpeningPPEAndIntangibles + $nwc - $OpeningNWC
        [decimal]$checkDifference = $balanceCheck - $cumulativeInvestment
        if ($checkDifference -lt 0) { $checkDifference = -$checkDifference }
        if ($checkDifference -gt [decimal]0.000001) { throw "Operating balance sheet does not roll" }
        [decimal]$df = Discount-Factor $Hurdle ($i+1)
        $pvExplicit += $ocf / $df
        $rows += [pscustomobject]@{
            P=$i+1; End=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd'); SportsVolume=$o.SportsVolume[$i]; SportsNRM=$o.SportsNRM[$i]
            Sports=$sports; IGIndex=$o.IGIndex[$i]; IGaming=$igaming; Other=$other; PredCustomers=$o.PredCustomers[$i]
            PredRevPerCustomer=$o.PredRevPerCustomer[$i]; Predictions=$pred; Revenue=$revenue; Growth=$growth
            AdjEBITDA=$adjEBITDA; AdjEBITDAMargin=$o.AdjEBITDAMargin[$i]; SBC=$sbc; DandA=$da; EBIT=$ebit
            OpeningDebt=$openDebt; InterestRate=$DebtRate[$i]; Interest=$interest; Pretax=$pretax; Tax=$tax; NI=$ni; ClosingNOL=$nol
            Capex=$capex; NWC=$nwc; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OCF=$ocf; SustainableOCF=$sustainableOCF; OCFMargin=($ocf/$revenue)
            NetCapitalAssets=$netCapitalAssets; InvestedCapital=$investedCapital; ClosingDebt=$debt; DiscountFactor=$df; PV=$ocf/$df
            Access=$o.Access[$i]; CohortPayback=$o.CohortPayback[$i]; PredDirectOCF=$o.PredDirectOCF[$i]
            SpendCeased4Q=$o.SpendCeased4Q[$i]; PredActive=$o.PredActive[$i]; CoreShare=(($sports+$igaming+$other)/$revenue)
        }
        $lastRevenue = $revenue
    }

    # Terminal year uses period-10 ratios after the explicit fade.
    $p10 = $rows[9]
    [decimal]$rev11 = $p10.Revenue * (1 + $o.G)
    [decimal]$adj11 = $rev11 * $o.AdjEBITDAMargin[9]
    [decimal]$sbc11 = $rev11 * $o.SBCRatio[9]
    [decimal]$da11 = $rev11 * $o.DARatio[9]
    [decimal]$ebit11 = $adj11 - $sbc11 - $da11
    [decimal]$int11 = $p10.ClosingDebt * $DebtRate[9]
    [decimal]$pretax11 = $ebit11 - $int11
    $tax11step = Tax-Step $pretax11 $p10.ClosingNOL
    [decimal]$tax11 = $tax11step.Tax
    [decimal]$ni11 = $pretax11 - $tax11
    [decimal]$capex11 = $rev11 * $o.CapexRatio[9]
    [decimal]$nwc11 = $rev11 * $o.NWCRatio[9]
    [decimal]$wc11 = $nwc11 - $p10.NWC
    [decimal]$other11 = $rev11 * $o.OtherReinvestRatio[9]
    [decimal]$netInvest11 = $capex11 - $da11 + $wc11 + $other11
    [decimal]$netBorrow11 = $L * $netInvest11
    [decimal]$ocf11 = $ni11 + $da11 - $capex11 - $wc11 - $other11 + $netBorrow11
    [decimal]$sustainable11 = $ocf11 - $netBorrow11
    [decimal]$tv = $ocf11 / ($Hurdle - $o.G)
    [decimal]$df10 = Discount-Factor $Hurdle 10
    [decimal]$pvTV = $tv / $df10
    [decimal]$equity = $pvExplicit + $pvTV + $ExcessAssets
    [decimal]$unfloored = $equity / $Shares
    [decimal]$perShare = $unfloored
    if ($perShare -lt 0) { $perShare = 0 }

    # No-net-borrowing sensitivity: remove the financing flow but hold operating and interest schedules fixed.
    [decimal]$pvNoBorrow = 0
    foreach ($row in $rows) { $pvNoBorrow += $row.SustainableOCF / $row.DiscountFactor }
    [decimal]$tvNoBorrow = $sustainable11 / ($Hurdle - $o.G)
    [decimal]$noBorrowPerShare = ($pvNoBorrow + $tvNoBorrow/$df10 + $ExcessAssets) / $Shares
    if ($noBorrowPerShare -lt 0) { $noBorrowPerShare = 0 }

    # Rate sensitivities change only r, as required.
    $rateValues = @{}
    foreach ($delta in @([decimal]-0.01,[decimal]0.01)) {
        [decimal]$rr = $Hurdle + $delta
        [decimal]$pv = 0
        foreach ($row in $rows) { $pv += $row.OCF / (Discount-Factor $rr $row.P) }
        [decimal]$sensTV = $ocf11 / ($rr - $o.G)
        [decimal]$sensValue = ($pv + $sensTV/(Discount-Factor $rr 10) + $ExcessAssets) / $Shares
        if ($sensValue -lt 0) { $sensValue = 0 }
        $rateValues[$delta.ToString()] = $sensValue
    }

    # Pre-fade sensitivity: period-5 operating/capital ratios are held in the terminal year.
    [int]$pf = 4
    [decimal]$pfAdj = $rev11 * $o.AdjEBITDAMargin[$pf]
    [decimal]$pfSBC = $rev11 * $o.SBCRatio[$pf]
    [decimal]$pfDA = $rev11 * $o.DARatio[$pf]
    [decimal]$pfEBIT = $pfAdj - $pfSBC - $pfDA
    [decimal]$pfPretax = $pfEBIT - $int11
    $pfTaxStep = Tax-Step $pfPretax $p10.ClosingNOL
    [decimal]$pfNI = $pfPretax - $pfTaxStep.Tax
    [decimal]$pfCapex = $rev11 * $o.CapexRatio[$pf]
    [decimal]$pfNWC = $rev11 * $o.NWCRatio[$pf]
    [decimal]$pfWC = $pfNWC - $p10.NWC
    [decimal]$pfOther = $rev11 * $o.OtherReinvestRatio[$pf]
    [decimal]$pfNetInvest = $pfCapex - $pfDA + $pfWC + $pfOther
    [decimal]$pfBorrow = $L * $pfNetInvest
    [decimal]$pfOCF = $pfNI + $pfDA - $pfCapex - $pfWC - $pfOther + $pfBorrow
    [decimal]$pfTV = $pfOCF / ($Hurdle - $o.G)
    [decimal]$preFadePerShare = ($pvExplicit + $pfTV/$df10 + $ExcessAssets) / $Shares
    if ($preFadePerShare -lt 0) { $preFadePerShare = 0 }

    [decimal]$nopat10 = $p10.EBIT * (1-$TaxRate)
    [decimal]$nopat11 = $ebit11 * (1-$TaxRate)
    [decimal]$reinvestmentRate = 0
    [decimal]$formulaRONIC = 0
    [decimal]$bsRONIC = 0
    if ($nopat11 -ne 0) { $reinvestmentRate = $netInvest11 / $nopat11 }
    if ($reinvestmentRate -ne 0) { $formulaRONIC = $o.G / $reinvestmentRate }
    if ($netInvest11 -ne 0) { $bsRONIC = ($nopat11-$nopat10) / $netInvest11 }

    return [pscustomobject]@{
        Id=$o.Id; Name=$o.Name; Probability=$o.Probability; G=$o.G; Rows=$rows
        Terminal=[pscustomobject]@{Revenue=$rev11; AdjEBITDA=$adj11; SBC=$sbc11; DandA=$da11; EBIT=$ebit11; Interest=$int11; Tax=$tax11; NI=$ni11; Capex=$capex11; NWC=$nwc11; WCInvestment=$wc11; OtherReinvestment=$other11; NetInvestment=$netInvest11; NetBorrowing=$netBorrow11; OCF=$ocf11; SustainableOCF=$sustainable11; TV=$tv; PVTV=$pvTV; NOPAT=$nopat11; ReinvestmentRate=$reinvestmentRate; FormulaRONIC=$formulaRONIC; BSRONIC=$bsRONIC}
        PVExplicit=$pvExplicit; Equity=$equity; Unfloored=$unfloored; PerShare=$perShare; NoBorrowPerShare=$noBorrowPerShare
        RateMinus100=$rateValues['-0.01']; RatePlus100=$rateValues['0.01']; PreFadePerShare=$preFadePerShare; PreFadeOCF=$pfOCF
    }
}

$results = @()
foreach ($o in $outcomes) { $results += Build-OperatingOutcome $o }

# O5 is valued on its restructuring mechanism. Period 1 is a full operating year; period 2
# includes only 125 days through the assumed March 15, 2028 maturity-triggered event.
[decimal]$o5Revenue1 = 60*0.066*1000 + 100*18 + 100*3.5 + 2*200
[decimal]$o5Adj1 = $o5Revenue1 * -0.02
[decimal]$o5SBC1 = $o5Revenue1 * 0.055
[decimal]$o5DA1 = $o5Revenue1 * 0.045
[decimal]$o5EBIT1 = $o5Adj1-$o5SBC1-$o5DA1
[decimal]$o5Interest1 = $OpeningDebt*$DebtRate[0]
[decimal]$o5Pretax1 = $o5EBIT1-$o5Interest1
[decimal]$o5Tax1 = 0
[decimal]$o5NI1 = $o5Pretax1
[decimal]$o5Capex1 = $o5Revenue1*0.030
[decimal]$o5NWC1 = $o5Revenue1*-0.050
[decimal]$o5WC1 = $o5NWC1-$OpeningNWC
[decimal]$o5Other1 = $o5Revenue1*0.010
[decimal]$o5NetInv1 = $o5Capex1-$o5DA1+$o5WC1+$o5Other1
[decimal]$o5Borrow1 = $L*$o5NetInv1
[decimal]$o5OCF1 = $o5NI1+$o5DA1-$o5Capex1-$o5WC1-$o5Other1+$o5Borrow1
[decimal]$stub = 125/[decimal]366
[decimal]$o5AnnualBurn2 = -900
[decimal]$o5OCF2 = $o5AnnualBurn2*$stub
[decimal]$o5Recovery = 0
[decimal]$o5PV = $o5OCF1/(Discount-Factor $Hurdle 1) + ($o5OCF2+$o5Recovery)/(Discount-Factor $Hurdle 2)
[decimal]$o5Equity = $o5PV+$ExcessAssets
[decimal]$o5Unfloored = $o5Equity/$Shares
[decimal]$o5PerShare = $o5Unfloored
if ($o5PerShare -lt 0) { $o5PerShare = 0 }
[decimal]$o5NoBorrow1 = $o5OCF1-$o5Borrow1
[decimal]$o5NoBorrowValue = ($o5NoBorrow1/(Discount-Factor $Hurdle 1)+$o5OCF2/(Discount-Factor $Hurdle 2)+$ExcessAssets)/$Shares
if ($o5NoBorrowValue -lt 0) { $o5NoBorrowValue=0 }
[decimal]$o5RateMinus = ($o5OCF1/(Discount-Factor ($Hurdle-0.01) 1)+$o5OCF2/(Discount-Factor ($Hurdle-0.01) 2)+$ExcessAssets)/$Shares
if ($o5RateMinus -lt 0) { $o5RateMinus=0 }
[decimal]$o5RatePlus = ($o5OCF1/(Discount-Factor ($Hurdle+0.01) 1)+$o5OCF2/(Discount-Factor ($Hurdle+0.01) 2)+$ExcessAssets)/$Shares
if ($o5RatePlus -lt 0) { $o5RatePlus=0 }
$o5Rows = @(
    [pscustomobject]@{P=1;End='2027-11-10';Revenue=$o5Revenue1;AdjEBITDA=$o5Adj1;AdjEBITDAMargin=[decimal]-0.02;SBC=$o5SBC1;DandA=$o5DA1;EBIT=$o5EBIT1;Interest=$o5Interest1;Tax=$o5Tax1;NI=$o5NI1;Capex=$o5Capex1;WCInvestment=$o5WC1;OtherReinvestment=$o5Other1;NetInvestment=$o5NetInv1;NetBorrowing=$o5Borrow1;OCF=$o5OCF1;SustainableOCF=($o5OCF1-$o5Borrow1);Distress=0;Access=30;CohortPayback=10;PredDirectOCF=-400;SpendCeased4Q=0;PredActive=1;CoreShare=(($o5Revenue1-400)/$o5Revenue1)},
    [pscustomobject]@{P=2;End='2028-11-10';Revenue=($o5Revenue1*$stub);AdjEBITDA=($o5Adj1*$stub);AdjEBITDAMargin=[decimal]-0.02;SBC=($o5SBC1*$stub);DandA=($o5DA1*$stub);EBIT=($o5EBIT1*$stub);Interest=($o5Interest1*$stub);Tax=0;NI=($o5NI1*$stub);Capex=($o5Capex1*$stub);WCInvestment=($o5WC1*$stub);OtherReinvestment=($o5Other1*$stub);NetInvestment=($o5NetInv1*$stub);NetBorrowing=0;OCF=$o5OCF2;SustainableOCF=$o5OCF2;Distress=1;Access=30;CohortPayback=15;PredDirectOCF=-150;SpendCeased4Q=0;PredActive=1;CoreShare=(($o5Revenue1-400)/$o5Revenue1)}
)
$results += [pscustomobject]@{Id='O5';Name='Financial Restructuring';Probability=[decimal]0.03;G=0;Rows=$o5Rows;Terminal=$null;PVExplicit=$o5PV;Equity=$o5Equity;Unfloored=$o5Unfloored;PerShare=$o5PerShare;NoBorrowPerShare=$o5NoBorrowValue;RateMinus100=$o5RateMinus;RatePlus100=$o5RatePlus;PreFadePerShare=0;Recovery=$o5Recovery}

[decimal]$weighted = 0
[decimal]$weightedNoBorrow = 0
[decimal]$weightedRateMinus = 0
[decimal]$weightedRatePlus = 0
[decimal]$weightedPreFade = 0
foreach ($r in $results) { $weighted += $r.Probability*$r.PerShare }
foreach ($r in $results) {
    $weightedNoBorrow += $r.Probability*$r.NoBorrowPerShare
    $weightedRateMinus += $r.Probability*$r.RateMinus100
    $weightedRatePlus += $r.Probability*$r.RatePlus100
    $weightedPreFade += $r.Probability*$r.PreFadePerShare
}
[decimal]$probabilitySum = ($results | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum

Write-Output ("TEST known decimal: 1.25 + 2.75 = {0:N2}" -f ([decimal]1.25+[decimal]2.75))
Write-Output ("CONSTANTS Treasury={0:P2}; ERP={1:P2}; r={2:P2}; IC={3:N3}; L={4:P6}; P(sum)={5:N9}" -f $Treasury10Y,$ImpliedERP,$Hurdle,$OpeningInvestedCapital,$L,$probabilitySum)
foreach ($r in $results) {
    Write-Output ""
    Write-Output ("RESULT {0} {1}: probability={2:P0}; unfloored={3:N4}; per-share={4:N4}; no-borrow={5:N4}" -f $r.Id,$r.Name,$r.Probability,$r.Unfloored,$r.PerShare,$r.NoBorrowPerShare)
    if ($r.Id -ne 'O5') {
        Write-Output "SEGMENTS"
        Write-Output "P|End|SportsVolBn|NRM|Sports|IGIndex|iGaming|Other|PredCustM|PredRevCust|Predictions|Revenue|Growth"
        foreach($x in $r.Rows) { Write-Output ("{0}|{1}|{2:N2}|{3:P2}|{4:N1}|{5:N2}|{6:N1}|{7:N1}|{8:N2}|{9:N2}|{10:N1}|{11:N1}|{12:P2}" -f $x.P,$x.End,$x.SportsVolume,$x.SportsNRM,$x.Sports,$x.IGIndex,$x.IGaming,$x.Other,$x.PredCustomers,$x.PredRevPerCustomer,$x.Predictions,$x.Revenue,$x.Growth) }
        Write-Output "INCOME_CASH_BALANCE"
        Write-Output "P|AdjEBITDA|Margin|SBC|DA|EBIT|Interest|Tax|NI|Capex|WCInv|OtherReinv|NetInv|NetBorrow|OCF|SustOCF|OCFMargin|NWC|NetCapAssets|IC|Debt"
        foreach($x in $r.Rows) { Write-Output ("{0}|{1:N1}|{2:P2}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:P2}|{17:N1}|{18:N1}|{19:N1}|{20:N1}" -f $x.P,$x.AdjEBITDA,$x.AdjEBITDAMargin,$x.SBC,$x.DandA,$x.EBIT,$x.Interest,$x.Tax,$x.NI,$x.Capex,$x.WCInvestment,$x.OtherReinvestment,$x.NetInvestment,$x.NetBorrowing,$x.OCF,$x.SustainableOCF,$x.OCFMargin,$x.NWC,$x.NetCapitalAssets,$x.InvestedCapital,$x.ClosingDebt) }
        Write-Output ("TERMINAL Rev11={0:N1}; OCF11={1:N1}; SustOCF11={2:N1}; NetInv11={3:N1}; NetBorrow11={4:N1}; reinvestRate={5:P2}; formulaRONIC={6:P2}; bsRONIC={7:P2}; TV={8:N1}; PVexplicit={9:N1}; PVTV={10:N1}; preFadePS={11:N4}; r-100={12:N4}; r+100={13:N4}" -f $r.Terminal.Revenue,$r.Terminal.OCF,$r.Terminal.SustainableOCF,$r.Terminal.NetInvestment,$r.Terminal.NetBorrowing,$r.Terminal.ReinvestmentRate,$r.Terminal.FormulaRONIC,$r.Terminal.BSRONIC,$r.Terminal.TV,$r.PVExplicit,$r.Terminal.PVTV,$r.PreFadePerShare,$r.RateMinus100,$r.RatePlus100)
        Write-Output "TESTS"
        Write-Output "P|DistressTrigger|Access>=60|Payback>=100|PredOCF>0|Access<=25|SpendCeased4Q|CoreMajority|PredActive|SustOCF>0|TwoOfP8-10"
        foreach($x in $r.Rows) {
            [int]$twoOf = 0
            if ($x.P -ge 9) {
                $positiveCount = @($r.Rows | Where-Object { $_.P -ge 8 -and $_.P -le $x.P -and $_.SustainableOCF -gt 0 }).Count
                if ($positiveCount -ge 2) { $twoOf=1 }
            }
            Write-Output ("{0}|0/0|{1:N1}/{2}|{3:N1}/{4}|{5:N1}/{6}|{7:N1}/{8}|{9:N0}/{10}|{11:P1}/{12}|{13:N0}/{14}|{15:N1}/{16}|{17}" -f $x.P,$x.Access,([int]($x.Access-ge60)),$x.CohortPayback,([int]($x.CohortPayback-ge100)),$x.PredDirectOCF,([int]($x.PredDirectOCF-gt0)),$x.Access,([int]($x.Access-le25)),$x.SpendCeased4Q,([int]($x.SpendCeased4Q-eq1)),$x.CoreShare,([int]($x.CoreShare-gt0.5)),$x.PredActive,([int]($x.PredActive-eq1)),$x.SustainableOCF,([int]($x.SustainableOCF-gt0)),$twoOf)
        }
    } else {
        Write-Output "RESTRUCTURING"
        Write-Output "P|End|Revenue|AdjEBITDA|SBC|DA|Interest|NI|Capex|WCInv|OtherReinv|NetBorrow|OCF|Distress"
        foreach($x in $r.Rows) { Write-Output ("{0}|{1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13}" -f $x.P,$x.End,$x.Revenue,$x.AdjEBITDA,$x.SBC,$x.DandA,$x.Interest,$x.NI,$x.Capex,$x.WCInvestment,$x.OtherReinvestment,$x.NetBorrowing,$x.OCF,$x.Distress) }
        Write-Output ("Recovery={0:N1}; excess-assets={1:N1}; PVpre-event={2:N1}; equity={3:N1}" -f $r.Recovery,$ExcessAssets,$r.PVExplicit,$r.Equity)
    }
}
Write-Output ""
Write-Output ("WEIGHTED scenario value per share = {0:N4}" -f $weighted)
Write-Output ("WEIGHTED no-borrow={0:N4}; r-100bp={1:N4}; r+100bp={2:N4}; pre-fade={3:N4}" -f $weightedNoBorrow,$weightedRateMinus,$weightedRatePlus,$weightedPreFade)
