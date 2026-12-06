# Walmart Inc. (WMT) refute-stage independent recomputation
# Valuation date: 2026-11-15. Monetary amounts are USD millions except per-share values.
# All arithmetic uses [decimal]; discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Rate and valuation constants
[decimal]$Treasury10Y = 0.0515
[decimal]$ImpliedERP = 0.0441
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 7957.746241
[decimal]$FiledInvestments = 4867

# Independently transcribed TTM inputs: FY2026 + H1 FY2027 - H1 FY2026
[decimal]$TTMRevenue = 713163 + 365688 - 343011
[decimal]$TTMCommonNI = 21893 + 11696 - 11513
[decimal]$TTMDA = 14203 + 7746 - 6856
[decimal]$TTMCapex = 26642 + 14181 - 11409
[decimal]$TTMWCInvestment = -752 + 2663 - 1149
[decimal]$TTMNetBorrowing = 4881 + 5850 - 3867
[decimal]$TTMOtherReinvestment = 53
[decimal]$TTMOwnerCash = $TTMCommonNI + $TTMDA - $TTMCapex - $TTMWCInvestment - $TTMOtherReinvestment + $TTMNetBorrowing

# TTM segment revenue
[decimal]$BaseUS = 485599 + 244034 - 234359
[decimal]$BaseIntl = 131988 + 71159 - 61715
[decimal]$BaseSams = 95540 + 50446 - 46926
[decimal]$BaseCorp = 36 + 49 - 11

# July 31, 2026 filed operating balance sheet
[decimal]$FiledDebt = 10479 + 3470 + 36462 + 880 + 5952
[decimal]$FiledCash = 11529
[decimal]$OperatingCashFloor = 5000 + 8500
[decimal]$FiledOperatingWC = 88703 - 64318 - 30074 - 746
[decimal]$FiledLongLived = 142482 + 15650 + 6178 + 28260 + (12641 - 4867)
[decimal]$OtherOperatingLiabilities = 1714 + 14798 + 16273
[decimal]$FiledIC = $FiledOperatingWC + $FiledLongLived - $OtherOperatingLiabilities
[decimal]$FiledL = $FiledDebt / $FiledIC

# October 23, 2026 debt offering, translated at the latest rate published by the valuation date:
# Federal Reserve H.10, Nov. 9 release, Nov. 6 observation, C$1.4106 per US$.
# Net proceeds after discounts/expenses: $2,983.579345 + C$4,975.860825 / FX.
[decimal]$CADPerUSD = 1.4106
[decimal]$NewDebtPrincipal = 3000 + (5000 / $CADPerUSD)
[decimal]$NewNetProceeds = 2983.579345 + (4975.860825 / $CADPerUSD)
[decimal]$ProFormaDebt = $FiledDebt + $NewDebtPrincipal
[decimal]$ProFormaCash = $FiledCash + $NewNetProceeds
[decimal]$NewExcessCash = [math]::Max([decimal]0, $ProFormaCash - $OperatingCashFloor)
[decimal]$OperatingCashIncrease = ($ProFormaCash - $NewExcessCash) - $FiledCash
[decimal]$CorrectedExcessAssets = $FiledInvestments + $NewExcessCash
[decimal]$ProFormaIC = $FiledIC + $OperatingCashIncrease
[decimal]$ProFormaL = $ProFormaDebt / $ProFormaIC

# New note principal/coupon/maturity. CAD principal is translated at the filing's 1.4028 rate.
$NewNotes = @(
    [pscustomobject]@{ Principal=[decimal]750; Coupon=[decimal]0.0505; Maturity=2029 },
    [pscustomobject]@{ Principal=[decimal]500; Coupon=[decimal]0.0515; Maturity=2031 },
    [pscustomobject]@{ Principal=[decimal]1000; Coupon=[decimal]0.0535; Maturity=2033 },
    [pscustomobject]@{ Principal=[decimal]750; Coupon=[decimal]0.0555; Maturity=2036 },
    [pscustomobject]@{ Principal=([decimal]750/$CADPerUSD); Coupon=[decimal]0.0415; Maturity=2030 },
    [pscustomobject]@{ Principal=([decimal]2000/$CADPerUSD); Coupon=[decimal]0.0445; Maturity=2033 },
    [pscustomobject]@{ Principal=([decimal]1750/$CADPerUSD); Coupon=[decimal]0.0495; Maturity=2038 },
    [pscustomobject]@{ Principal=([decimal]500/$CADPerUSD); Coupon=[decimal]0.0525; Maturity=2056 }
)
[decimal]$NewNoteCouponInterest = 0
foreach ($note in $NewNotes) { $NewNoteCouponInterest += $note.Principal * $note.Coupon }

[decimal[]]$InterestPath = @(0.0360,0.0385,0.0410,0.0430,0.0445,0.0455,0.0465,0.0470,0.0475,0.0475)

function D([double]$x) { return [decimal]$x }
function P2([decimal]$x) { return ($x * 100).ToString('N2') + '%' }
function N2([decimal]$x) { return $x.ToString('N2') }

$Outcomes = @(
    @{
        ID='O1'; Name='Platform Flywheel'; Probability=(D 0.30); TerminalGrowth=(D 0.025); TaxRate=(D 0.24); NCIPctRevenue=(D 0.0008)
        USGrowth=[decimal[]]@(0.044,0.045,0.045,0.043,0.041,0.039,0.037,0.035,0.033,0.031)
        IntlGrowth=[decimal[]]@(0.070,0.065,0.060,0.055,0.050,0.045,0.040,0.037,0.034,0.031)
        SamsGrowth=[decimal[]]@(0.065,0.060,0.055,0.050,0.046,0.042,0.038,0.035,0.032,0.030)
        CorpGrowth=[decimal[]]@(0.050,0.050,0.050,0.045,0.040,0.038,0.035,0.033,0.030,0.028)
        USMargin=[decimal[]]@(0.0555,0.0570,0.0585,0.0600,0.0615,0.0625,0.0635,0.0645,0.0655,0.0660)
        IntlMargin=[decimal[]]@(0.0410,0.0420,0.0430,0.0440,0.0450,0.0460,0.0470,0.0480,0.0490,0.0500)
        SamsMargin=[decimal[]]@(0.0280,0.0290,0.0300,0.0310,0.0320,0.0330,0.0340,0.0345,0.0350,0.0350)
        CorpExpense=[decimal[]]@(0.0035,0.0034,0.0033,0.0032,0.0031,0.0030,0.0029,0.0028,0.0027,0.0026)
        Capex=[decimal[]]@(0.0385,0.0375,0.0365,0.0355,0.0345,0.0338,0.0332,0.0328,0.0325,0.0325)
        DA=[decimal[]]@(0.0205,0.0210,0.0215,0.0218,0.0220,0.0220,0.0218,0.0215,0.0212,0.0210)
        WC=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Other=[decimal[]]@(0.0005,0.0006,0.0007,0.0008,0.0009,0.0010,0.0010,0.0010,0.0010,0.0010)
    },
    @{
        ID='O2'; Name='Store-Led Compounder'; Probability=(D 0.45); TerminalGrowth=(D 0.025); TaxRate=(D 0.24); NCIPctRevenue=(D 0.0008)
        USGrowth=[decimal[]]@(0.040,0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.030,0.028)
        IntlGrowth=[decimal[]]@(0.060,0.055,0.050,0.045,0.041,0.038,0.035,0.032,0.030,0.028)
        SamsGrowth=[decimal[]]@(0.055,0.050,0.046,0.042,0.039,0.036,0.034,0.032,0.030,0.028)
        CorpGrowth=[decimal[]]@(0.045,0.042,0.040,0.038,0.036,0.034,0.033,0.032,0.030,0.028)
        USMargin=[decimal[]]@(0.0545,0.0550,0.0555,0.0560,0.0565,0.0568,0.0570,0.0570,0.0570,0.0570)
        IntlMargin=[decimal[]]@(0.0400,0.0405,0.0410,0.0415,0.0420,0.0423,0.0425,0.0427,0.0430,0.0430)
        SamsMargin=[decimal[]]@(0.0275,0.0280,0.0285,0.0290,0.0295,0.0298,0.0300,0.0300,0.0300,0.0300)
        CorpExpense=[decimal[]]@(0.0037,0.0037,0.0036,0.0036,0.0035,0.0034,0.0034,0.0033,0.0032,0.0032)
        Capex=[decimal[]]@(0.0380,0.0375,0.0370,0.0365,0.0360,0.0358,0.0356,0.0355,0.0355,0.0355)
        DA=[decimal[]]@(0.0205,0.0208,0.0210,0.0210,0.0210,0.0208,0.0207,0.0206,0.0205,0.0205)
        WC=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Other=[decimal[]]@(0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005)
    },
    @{
        ID='O3'; Name='Price Defense'; Probability=(D 0.20); TerminalGrowth=(D 0.0225); TaxRate=(D 0.24); NCIPctRevenue=(D 0.0008)
        USGrowth=[decimal[]]@(0.032,0.035,0.036,0.035,0.034,0.032,0.030,0.028,0.026,0.025)
        IntlGrowth=[decimal[]]@(0.045,0.042,0.040,0.038,0.035,0.032,0.030,0.028,0.026,0.025)
        SamsGrowth=[decimal[]]@(0.045,0.042,0.040,0.038,0.035,0.032,0.030,0.028,0.026,0.025)
        CorpGrowth=[decimal[]]@(0.036,0.037,0.038,0.036,0.034,0.032,0.030,0.028,0.026,0.025)
        USMargin=[decimal[]]@(0.0500,0.0505,0.0510,0.0515,0.0520,0.0520,0.0518,0.0517,0.0516,0.0515)
        IntlMargin=[decimal[]]@(0.0370,0.0375,0.0380,0.0385,0.0390,0.0390,0.0388,0.0385,0.0383,0.0380)
        SamsMargin=[decimal[]]@(0.0250,0.0255,0.0260,0.0265,0.0270,0.0270,0.0270,0.0270,0.0270,0.0270)
        CorpExpense=[decimal[]]@(0.0040,0.0040,0.0039,0.0038,0.0038,0.0038,0.0038,0.0038,0.0038,0.0038)
        Capex=[decimal[]]@(0.0390,0.0385,0.0380,0.0375,0.0370,0.0368,0.0366,0.0365,0.0365,0.0365)
        DA=[decimal[]]@(0.0205,0.0208,0.0210,0.0210,0.0210,0.0210,0.0210,0.0210,0.0210,0.0210)
        WC=[decimal[]]@(0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005)
        Other=[decimal[]]@(0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005)
    },
    @{
        ID='O4'; Name='Omnichannel Retrenchment'; Probability=(D 0.05); TerminalGrowth=(D 0.015); TaxRate=(D 0.245); NCIPctRevenue=(D 0.0008)
        USGrowth=[decimal[]]@(0.015,0.010,0.005,0.010,0.015,0.018,0.020,0.020,0.018,0.017)
        IntlGrowth=[decimal[]]@(0.025,0.015,0.000,0.010,0.018,0.022,0.023,0.022,0.020,0.018)
        SamsGrowth=[decimal[]]@(0.020,0.010,0.000,0.010,0.015,0.018,0.020,0.020,0.018,0.017)
        CorpGrowth=[decimal[]]@(0.018,0.012,0.003,0.010,0.016,0.019,0.021,0.020,0.018,0.017)
        USMargin=[decimal[]]@(0.0360,0.0330,0.0310,0.0320,0.0330,0.0340,0.0350,0.0360,0.0360,0.0360)
        IntlMargin=[decimal[]]@(0.0250,0.0220,0.0200,0.0210,0.0220,0.0230,0.0240,0.0250,0.0260,0.0270)
        SamsMargin=[decimal[]]@(0.0160,0.0140,0.0130,0.0140,0.0150,0.0160,0.0170,0.0180,0.0180,0.0180)
        CorpExpense=[decimal[]]@(0.0055,0.0058,0.0060,0.0059,0.0057,0.0055,0.0053,0.0051,0.0050,0.0050)
        Capex=[decimal[]]@(0.0400,0.0405,0.0400,0.0395,0.0390,0.0388,0.0386,0.0385,0.0385,0.0385)
        DA=[decimal[]]@(0.0210,0.0215,0.0220,0.0225,0.0225,0.0225,0.0223,0.0222,0.0220,0.0220)
        WC=[decimal[]]@(0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010)
        Other=[decimal[]]@(0.0015,0.0015,0.0015,0.0015,0.0012,0.0012,0.0010,0.0010,0.0010,0.0010)
    }
)

function Get-NewNoteInterest {
    param([int]$EndYear)
    [decimal]$principal = 0
    [decimal]$interest = 0
    foreach ($note in $NewNotes) {
        # A note maturing in October is treated as outstanding for the November-ending period.
        if ($note.Maturity -ge $EndYear) {
            $principal += $note.Principal
            $interest += $note.Principal * $note.Coupon
        }
    }
    return [pscustomobject]@{ Principal=$principal; Interest=$interest }
}

function Build-RunRates {
    param([hashtable]$O,[switch]$HoldPreFade)
    $run = @()
    [decimal]$us=$BaseUS; [decimal]$intl=$BaseIntl; [decimal]$sams=$BaseSams; [decimal]$corp=$BaseCorp
    for ($t=1; $t -le 10; $t++) {
        $i=$t-1
        $k=if($HoldPreFade -and $t -gt 5){4}else{$i}
        $us *= 1+$O.USGrowth[$k]; $intl *= 1+$O.IntlGrowth[$k]; $sams *= 1+$O.SamsGrowth[$k]; $corp *= 1+$O.CorpGrowth[$k]
        $run += [pscustomobject]@{ US=$us; Intl=$intl; Sams=$sams; Corp=$corp; Index=$k }
    }
    return $run
}

function Build-DCF {
    param(
        [hashtable]$O,
        [ValidateSet('Modeled','DebtCorrected','FullyCorrected')] [string]$Case,
        [switch]$HoldPreFade,
        [switch]$ZeroBorrowing
    )
    [bool]$debtFix = $Case -ne 'Modeled'
    [bool]$timingFix = $Case -eq 'FullyCorrected'
    [decimal]$openingDebt = if($debtFix){$ProFormaDebt}else{$FiledDebt}
    [decimal]$openingIC = if($debtFix){$ProFormaIC}else{$FiledIC}
    [decimal]$leverage = if($debtFix){$ProFormaL}else{$FiledL}
    [decimal]$excess = if($debtFix){$CorrectedExcessAssets}else{$FiledInvestments}
    [decimal]$debt=$openingDebt; [decimal]$ic=$openingIC; [decimal]$pv=0; [decimal]$df=1
    [decimal]$longLived=$FiledLongLived
    [decimal]$operatingWC=$FiledOperatingWC + $(if($debtFix){$OperatingCashIncrease}else{0})
    $run=Build-RunRates -O $O -HoldPreFade:$HoldPreFade

    # Latest-quarter segment revenue mix scaled to the FY2027 total-revenue proxy.
    [decimal]$guideTotal = 713163 * (1+[decimal]0.045)
    [decimal]$qUS=125939*4; [decimal]$qIntl=35624*4; [decimal]$qSams=26367*4; [decimal]$qCorp=7*4
    [decimal]$qTotal=$qUS+$qIntl+$qSams+$qCorp
    $f0=[pscustomobject]@{US=$guideTotal*$qUS/$qTotal;Intl=$guideTotal*$qIntl/$qTotal;Sams=$guideTotal*$qSams/$qTotal;Corp=$guideTotal*$qCorp/$qTotal}
    $schedule=@()

    for($t=1;$t -le 10;$t++){
        $i=$t-1
        $j=if($HoldPreFade -and $t -gt 5){4}else{$i}
        if($timingFix){
            $prior=if($t -eq 1){$f0}else{$run[$t-2]}
            $current=$run[$t-1]
            [decimal]$us=$prior.US*([decimal]2.5/12)+$current.US*([decimal]9.5/12)
            [decimal]$intl=$prior.Intl*([decimal]2.5/12)+$current.Intl*([decimal]9.5/12)
            [decimal]$sams=$prior.Sams*([decimal]2.5/12)+$current.Sams*([decimal]9.5/12)
            [decimal]$corp=$prior.Corp*([decimal]2.5/12)+$current.Corp*([decimal]9.5/12)
        }else{
            [decimal]$us=$run[$i].US; [decimal]$intl=$run[$i].Intl; [decimal]$sams=$run[$i].Sams; [decimal]$corp=$run[$i].Corp
        }
        [decimal]$revenue=$us+$intl+$sams+$corp
        [decimal]$oi=$us*$O.USMargin[$j]+$intl*$O.IntlMargin[$j]+$sams*$O.SamsMargin[$j]-$revenue*$O.CorpExpense[$j]
        [decimal]$openDebt=$debt
        if($debtFix){
            $new=Get-NewNoteInterest -EndYear (2027+$i)
            [decimal]$interest=($openDebt-$new.Principal)*$InterestPath[$i]+$new.Interest
        }else{
            # This keeps chronological interest rates even in the pre-fade sensitivity.
            [decimal]$interest=$openDebt*$InterestPath[$i]
        }
        [decimal]$pretax=$oi-$interest
        [decimal]$commonNI=$pretax*(1-$O.TaxRate)-$revenue*$O.NCIPctRevenue
        [decimal]$da=$revenue*$O.DA[$j]; [decimal]$capex=$revenue*$O.Capex[$j]
        [decimal]$wc=$revenue*$O.WC[$j]; [decimal]$other=$revenue*$O.Other[$j]
        [decimal]$netInvestment=$capex-$da+$wc+$other
        [decimal]$netBorrowing=if($ZeroBorrowing){0}else{$leverage*$netInvestment}
        [decimal]$ownerCash=$commonNI+$da-$capex-$wc-$other+$netBorrowing
        $debt+=$netBorrowing
        $longLived += $capex-$da+$other
        $operatingWC += $wc
        $ic = $longLived+$operatingWC-$OtherOperatingLiabilities
        $df*=(1+$R); [decimal]$periodPV=$ownerCash/$df; $pv+=$periodPV
        $schedule += [pscustomobject]@{Period=$t;Revenue=$revenue;OI=$oi;Interest=$interest;CommonNI=$commonNI;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;Debt=$debt;LongLived=$longLived;OperatingWC=$operatingWC;IC=$ic;OperatingEquity=($ic-$debt);PV=$periodPV}
    }

    $last=$schedule[-1]; [decimal]$g=$O.TerminalGrowth
    if($timingFix){
        $f10=$run[-1]
        [decimal]$tUS=$f10.US*([decimal]2.5/12)+($f10.US*(1+$g))*([decimal]9.5/12)
        [decimal]$tIntl=$f10.Intl*([decimal]2.5/12)+($f10.Intl*(1+$g))*([decimal]9.5/12)
        [decimal]$tSams=$f10.Sams*([decimal]2.5/12)+($f10.Sams*(1+$g))*([decimal]9.5/12)
        [decimal]$tCorp=$f10.Corp*([decimal]2.5/12)+($f10.Corp*(1+$g))*([decimal]9.5/12)
    }else{
        [decimal]$tUS=$run[-1].US*(1+$g); [decimal]$tIntl=$run[-1].Intl*(1+$g); [decimal]$tSams=$run[-1].Sams*(1+$g); [decimal]$tCorp=$run[-1].Corp*(1+$g)
    }
    [decimal]$tRev=$tUS+$tIntl+$tSams+$tCorp
    $terminalIndex=if($HoldPreFade){4}else{9}
    [decimal]$tOI=$tUS*$O.USMargin[$terminalIndex]+$tIntl*$O.IntlMargin[$terminalIndex]+$tSams*$O.SamsMargin[$terminalIndex]-$tRev*$O.CorpExpense[$terminalIndex]
    if($debtFix){
        $tNew=Get-NewNoteInterest -EndYear 2037
        [decimal]$tInterest=($last.Debt-$tNew.Principal)*$InterestPath[9]+$tNew.Interest
    }else{ [decimal]$tInterest=$last.Debt*$InterestPath[9] }
    [decimal]$tCommonNI=($tOI-$tInterest)*(1-$O.TaxRate)-$tRev*$O.NCIPctRevenue
    [decimal]$tDA=$tRev*$O.DA[$terminalIndex]; [decimal]$tCapex=$tRev*$O.Capex[$terminalIndex]
    [decimal]$tWC=$tRev*$O.WC[$terminalIndex]; [decimal]$tOther=$tRev*$O.Other[$terminalIndex]
    [decimal]$tNetInvestment=$tCapex-$tDA+$tWC+$tOther
    [decimal]$tBorrow=if($ZeroBorrowing){0}else{$leverage*$tNetInvestment}
    [decimal]$tOwner=$tCommonNI+$tDA-$tCapex-$tWC-$tOther+$tBorrow
    [decimal]$pvTerminal=($tOwner/($R-$g))/$df
    [decimal]$unfloored=$pv+$pvTerminal+$excess
    [decimal]$value=if($unfloored -lt 0){0}else{$unfloored/$Shares}
    [decimal]$terminalNOPAT=$tOI*(1-$O.TaxRate)
    [decimal]$year10NOPAT=$last.OI*(1-$O.TaxRate)
    [decimal]$reinvestmentRate=$tNetInvestment/$terminalNOPAT
    [decimal]$ronic=$g/$reinvestmentRate
    [decimal]$bsRonic=($terminalNOPAT-$year10NOPAT)/$tNetInvestment
    return [pscustomobject]@{ID=$O.ID;Name=$O.Name;Probability=$O.Probability;Case=$Case;Schedule=$schedule;PVExplicit=$pv;PVTerminal=$pvTerminal;ExcessAssets=$excess;Unfloored=$unfloored;PerShare=$value;TerminalGrowth=$g;TerminalRevenue=$tRev;TerminalOwnerCash=$tOwner;TerminalNetInvestment=$tNetInvestment;ReinvestmentRate=$reinvestmentRate;RONIC=$ronic;BSRONIC=$bsRonic;Leverage=$leverage;OpeningDebt=$openingDebt;OpeningIC=$openingIC}
}

function Value-AtRate {
    param([pscustomobject]$Result,[decimal]$Rate)
    [decimal]$factor=1; [decimal]$pv=0
    foreach($row in $Result.Schedule){$factor*=(1+$Rate);$pv+=$row.OwnerCash/$factor}
    $pv+=($Result.TerminalOwnerCash/($Rate-$Result.TerminalGrowth))/$factor
    [decimal]$unfloored=$pv+$Result.ExcessAssets
    return $(if($unfloored -lt 0){[decimal]0}else{$unfloored/$Shares})
}

"KNOWN TEST: 1.25 + 2.75 = $([decimal]1.25+[decimal]2.75); repeated 1.10 x 1.10 = $([decimal]1.10*[decimal]1.10)"
"RATE: Treasury=$(P2 $Treasury10Y); ERP=$(P2 $ImpliedERP); r=$(P2 $R)"
"TTM: Revenue=$(N2 $TTMRevenue); CommonNI=$(N2 $TTMCommonNI); DA=$(N2 $TTMDA); Capex=$(N2 $TTMCapex); WC=$(N2 $TTMWCInvestment); NetBorrow=$(N2 $TTMNetBorrowing); Other=$(N2 $TTMOtherReinvestment); OwnerCash=$(N2 $TTMOwnerCash)"
"FILED: Debt=$(N2 $FiledDebt); IC=$(N2 $FiledIC); L=$(P2 $FiledL); Cash=$(N2 $FiledCash); ExcessAssets=$(N2 $FiledInvestments)"
"OCT OFFERING: NewPrincipal=$(N2 $NewDebtPrincipal); NetProceeds=$(N2 $NewNetProceeds); AnnualCouponInterest=$(N2 $NewNoteCouponInterest)"
"CORRECTED OPENING: Debt=$(N2 $ProFormaDebt); Cash=$(N2 $ProFormaCash); NewExcessCash=$(N2 $NewExcessCash); IC=$(N2 $ProFormaIC); L=$(P2 $ProFormaL); ExcessAssets=$(N2 $CorrectedExcessAssets)"

$all=@()
[decimal]$weightedModeled=0;[decimal]$weightedDebt=0;[decimal]$weightedFull=0;[decimal]$prob=0
"VALUES: ID|ModeledIndependent|DebtCorrected|FullyCorrected|DebtEffect|TimingEffect|TotalEffect|CorrectPreFadeOriginalInputs|CorrectedPreFadeFinal"
foreach($o in $Outcomes){
    $m=Build-DCF -O $o -Case Modeled
    $d=Build-DCF -O $o -Case DebtCorrected
    $f=Build-DCF -O $o -Case FullyCorrected
    $pf=Build-DCF -O $o -Case Modeled -HoldPreFade
    $pff=Build-DCF -O $o -Case FullyCorrected -HoldPreFade
    $all += [pscustomobject]@{O=$o;M=$m;D=$d;F=$f;PF=$pf;PFF=$pff}
    $weightedModeled += $o.Probability*$m.PerShare; $weightedDebt += $o.Probability*$d.PerShare; $weightedFull += $o.Probability*$f.PerShare; $prob += $o.Probability
    "$($o.ID)|$(N2 $m.PerShare)|$(N2 $d.PerShare)|$(N2 $f.PerShare)|$(N2 ($d.PerShare-$m.PerShare))|$(N2 ($f.PerShare-$d.PerShare))|$(N2 ($f.PerShare-$m.PerShare))|$(N2 $pf.PerShare)|$(N2 $pff.PerShare)"
}
"WEIGHTED|$(N2 $weightedModeled)|$(N2 $weightedDebt)|$(N2 $weightedFull)|$(N2 ($weightedDebt-$weightedModeled))|$(N2 ($weightedFull-$weightedDebt))|$(N2 ($weightedFull-$weightedModeled))|n/a|n/a"
"PROBABILITY=$(N2 $prob)"

"PERIOD1: ID|Revenue|OpMargin|DA|Capex|TaxRate|Interest|OwnerCash"
foreach($x in $all){
    $r1=$x.F.Schedule[0]
    "$($x.O.ID)|$(N2 $r1.Revenue)|$(P2 ($r1.OI/$r1.Revenue))|$(N2 $r1.DA)|$(N2 $r1.Capex)|$(P2 $x.O.TaxRate)|$(N2 $r1.Interest)|$(N2 $r1.OwnerCash)"
}

"VALUATION COMPONENTS: ID|PVExplicit|PVTerminal|ExcessAssets|UnflooredEquity|PerShare"
foreach($x in $all){ "$($x.O.ID)|$(N2 $x.F.PVExplicit)|$(N2 $x.F.PVTerminal)|$(N2 $x.F.ExcessAssets)|$(N2 $x.F.Unfloored)|$(N2 $x.F.PerShare)" }

"CORRECTED SENSITIVITIES: ID|r-100bp|Base|r+100bp|ZeroBorrowing|PreFade"
foreach($x in $all){
    $zb=Build-DCF -O $x.O -Case FullyCorrected -ZeroBorrowing
    [decimal]$low=Value-AtRate -Result $x.F -Rate ($R-[decimal]0.01)
    [decimal]$high=Value-AtRate -Result $x.F -Rate ($R+[decimal]0.01)
    "$($x.O.ID)|$(N2 $low)|$(N2 $x.F.PerShare)|$(N2 $high)|$(N2 $zb.PerShare)|$(N2 $x.PFF.PerShare)"
}

"TERMINAL: ID|Revenue|OwnerCash|NetInvestment|ReinvestmentRate|RONIC|BSRONIC"
foreach($x in $all){ "$($x.O.ID)|$(N2 $x.F.TerminalRevenue)|$(N2 $x.F.TerminalOwnerCash)|$(N2 $x.F.TerminalNetInvestment)|$(P2 $x.F.ReinvestmentRate)|$(P2 $x.F.RONIC)|$(P2 $x.F.BSRONIC)" }

# Upper bound for unresolved interest-income allocation: assume every dollar of the filed
# $352m TTM interest income is operating, recurring, and scales with revenue.
"INTEREST-INCOME UPPER BOUND: ID|PerShareEffect"
[decimal]$weightedInterestBound=0
foreach($x in $all){
    [decimal]$extraPV=0; [decimal]$extraDF=1
    foreach($row in $x.F.Schedule){
        $extraDF *= (1+$R)
        [decimal]$extraNI=([decimal]352*($row.Revenue/$TTMRevenue))*(1-$x.O.TaxRate)
        $extraPV += $extraNI/$extraDF
    }
    [decimal]$terminalExtra=([decimal]352*($x.F.TerminalRevenue/$TTMRevenue))*(1-$x.O.TaxRate)
    $extraPV += ($terminalExtra/($R-$x.O.TerminalGrowth))/$extraDF
    [decimal]$effect=$extraPV/$Shares
    $weightedInterestBound += $x.O.Probability*$effect
    "$($x.O.ID)|$(N2 $effect)"
}
"WEIGHTED|$(N2 $weightedInterestBound)"
"INVESTMENT-CLASSIFICATION DOWNWARD BOUND: PerShare=$(N2 (-$FiledInvestments/$Shares)) for every outcome and weighted value."

# Independent consistency checks.
foreach($x in $all){
    foreach($row in $x.F.Schedule){
        [decimal]$bridge=$row.CommonNI+$row.DA-$row.Capex-$row.WC-$row.Other+$row.NetBorrowing
        if([math]::Abs([double]($bridge-$row.OwnerCash)) -gt 0.000001){throw "Bridge mismatch $($x.O.ID) P$($row.Period)"}
        if([math]::Abs([double](($row.Debt/$row.IC)-$ProFormaL)) -gt 0.000001){throw "Leverage mismatch $($x.O.ID) P$($row.Period)"}
        if([math]::Abs([double](($row.LongLived+$row.OperatingWC-$OtherOperatingLiabilities)-$row.IC)) -gt 0.000001){throw "Operating balance sheet mismatch $($x.O.ID) P$($row.Period)"}
        if([math]::Abs([double](($row.IC-$row.Debt)-$row.OperatingEquity)) -gt 0.000001){throw "Operating equity mismatch $($x.O.ID) P$($row.Period)"}
    }
}
if([math]::Abs([double]($prob-1)) -gt 1e-9){throw 'Probabilities do not sum to one'}
"VALIDATION: 40 corrected owner-cash bridges reconcile; all 40 operating balance sheets balance; each keeps debt/IC at L; probability total is $prob."
