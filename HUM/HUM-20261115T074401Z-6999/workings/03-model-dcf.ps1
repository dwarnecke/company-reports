# Humana (HUM) model-stage DCF calculations.
# Monetary amounts are USD millions except per-share values. Rates are decimals.
# The valuation date is 2026-11-15; period t ends t years after that date.
# Sources and judgments behind inputs are documented in the model-stage report.
# All financial arithmetic uses [decimal]; discount factors are repeated multiplication.

$ErrorActionPreference = 'Stop'

function D([object]$Value) { return [decimal]$Value }
function Sum-Prop([object[]]$Rows, [string]$Property) {
    [decimal](($Rows | Measure-Object -Property $Property -Sum).Sum)
}
function Lerp([decimal]$A, [decimal]$B, [decimal]$WeightB) {
    $A * ((D 1) - $WeightB) + $B * $WeightB
}
function Discount-Factors([decimal]$Rate, [int]$Count) {
    $Result = @(); $Factor = D 1
    1..$Count | ForEach-Object {
        $Factor = $Factor * ((D 1) + $Rate)
        $Result += ((D 1) / $Factor)
    }
    return $Result
}

# Known calculation check required by policy.
$Known = (D 7) / (D 4)
if ($Known -ne (D 1.75)) { throw 'Decimal arithmetic test failed.' }

# Common constants.
$ValuationDate = [datetime]'2026-11-15'
$Treasury10Y = D 0.0515       # 2026-11-13 U.S. Treasury nominal 10-year par yield.
$ImpliedERP = D 0.0441        # 2026-11-01 Damodaran TTM adjusted-payout implied ERP.
$Hurdle = $Treasury10Y + $ImpliedERP
$TerminalGrowth = D 0.0300
$Shares = D 121.0
$ExcessAssets = D 28
$DebtCaptions = D 12504
$FHLBAdvance = D 100
$OpeningDebt = $DebtCaptions + $FHLBAdvance
$OpeningCommonEquity = D 18825
$OpeningInvestedCapital = $OpeningDebt + $OpeningCommonEquity - $ExcessAssets
$LeverageShare = $OpeningDebt / $OpeningInvestedCapital
$ExcessAssetIncomeRemoved = $ExcessAssets*$Treasury10Y
$TaxRate = D 0.255
$EquityMethodLossRatio = D 0.0003  # normalized from 9M26 equity-method losses; NCI assumed zero.
$DaysFY26InP1 = D 46
$DaysFY27InP1 = D 319
$YearDays = D 365
$FY26InsuranceRevenue = D 155000
$FY26CenterWellRevenue = D 25000
$FY26InternalShare = D 0.80
$FY26Revenue = $FY26InsuranceRevenue + $FY26CenterWellRevenue * ((D 1)-$FY26InternalShare)

# Common interest rate on opening debt: actual 9M26 expense annualizes to 6.47% of
# 2026-09-30 carrying debt; it fades as the portfolio is sustainably refinanced.
$CommonInterestRates = @((D 0.0650),(D 0.0625),(D 0.0600),(D 0.0580),(D 0.0570),
                         (D 0.0560),(D 0.0560),(D 0.0560),(D 0.0560),(D 0.0560))

# Segment paths. FY27/FY28 segment drivers are explicit; P1 and P2 are calendar-
# weighted blends. Later entries are annual period growth. Margin and reinvestment
# paths are representative judgments within the outcomes established in Weigh.
$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Care flywheel'; Probability=D 0.18; LShare=$LeverageShare; Event=$false
        FY27Ins=D 160425; FY27CW=D 28750; FY27Internal=D 0.79
        FY28Ins=D 170050.5; FY28CW=D 33925; FY28Internal=D 0.77
        InsGrowth=@((D 0),(D 0),(D .060),(D .060),(D .055),(D .050),(D .047),(D .045),(D .042),(D .040))
        CWGrowth=@((D 0),(D 0),(D .150),(D .120),(D .100),(D .090),(D .080),(D .070),(D .060),(D .050))
        Internal=@((D .7913),(D .7725),(D .765),(D .755),(D .745),(D .735),(D .725),(D .720),(D .715),(D .710))
        InsMargin=@((D .013),(D .028),(D .036),(D .037),(D .037),(D .036),(D .035),(D .034),(D .033),(D .032))
        CWMargin=@((D .050),(D .065),(D .070),(D .072),(D .072),(D .069),(D .066),(D .063),(D .060),(D .058))
        CorpRatio=@((D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030))
        DARatio=@((D .0048),(D .0050),(D .0052),(D .0054),(D .0055),(D .0055),(D .0054),(D .0053),(D .0052),(D .0051))
        CapexRatio=@((D .0045),(D .0050),(D .0054),(D .0056),(D .0056),(D .0055),(D .0054),(D .0053),(D .0052),(D .0051))
        WCRatio=@((D .0020),(D .0020),(D .0020),(D .0020),(D .0020),(D .0020),(D .0020),(D .0020),(D .0020),(D .0020))
        OtherRatio=@((D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D 0))
    },
    [pscustomobject]@{
        ID='O2'; Name='Bid recovery'; Probability=D 0.44; LShare=$LeverageShare; Event=$false
        FY27Ins=D 155775; FY27CW=D 27500; FY27Internal=D 0.79
        FY28Ins=D 161227.125; FY28CW=D 30800; FY28Internal=D 0.78
        InsGrowth=@((D 0),(D 0),(D .045),(D .045),(D .040),(D .038),(D .036),(D .035),(D .034),(D .033))
        CWGrowth=@((D 0),(D 0),(D .100),(D .090),(D .080),(D .070),(D .060),(D .055),(D .050),(D .045))
        Internal=@((D .7913),(D .7813),(D .775),(D .768),(D .762),(D .756),(D .750),(D .745),(D .740),(D .735))
        InsMargin=@((D .006),(D .023),(D .027),(D .028),(D .028),(D .0275),(D .027),(D .0265),(D .026),(D .0255))
        CWMargin=@((D .048),(D .055),(D .058),(D .060),(D .060),(D .059),(D .058),(D .057),(D .056),(D .055))
        CorpRatio=@((D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030))
        DARatio=@((D .0047),(D .0048),(D .0049),(D .0050),(D .0050),(D .0050),(D .0050),(D .0050),(D .0050),(D .0050))
        CapexRatio=@((D .0040),(D .0043),(D .0046),(D .0048),(D .0049),(D .0050),(D .0050),(D .0050),(D .0050),(D .0050))
        WCRatio=@((D .0015),(D .0015),(D .0015),(D .0015),(D .0015),(D .0015),(D .0015),(D .0015),(D .0015),(D .0015))
        OtherRatio=@((D .0020),(D .0020),(D .0020),(D .0020),(D .0020),(D .0020),(D .0020),(D .0020),(D .0020),(D 0))
    },
    [pscustomobject]@{
        ID='O3'; Name='Profitable retreat'; Probability=D 0.22; LShare=$LeverageShare; Event=$false
        FY27Ins=D 145080; FY27CW=D 26250; FY27Internal=D 0.79
        FY28Ins=D 145805.4; FY28CW=D 27825; FY28Internal=D 0.78
        InsGrowth=@((D 0),(D 0),(D .010),(D .015),(D .020),(D .025),(D .028),(D .030),(D .030),(D .030))
        CWGrowth=@((D 0),(D 0),(D .050),(D .050),(D .050),(D .045),(D .045),(D .040),(D .040),(D .040))
        Internal=@((D .7913),(D .7813),(D .778),(D .773),(D .768),(D .763),(D .758),(D .752),(D .746),(D .740))
        InsMargin=@((D .003),(D .018),(D .023),(D .026),(D .027),(D .0265),(D .026),(D .0255),(D .025),(D .0245))
        CWMargin=@((D .045),(D .050),(D .053),(D .055),(D .055),(D .054),(D .053),(D .052),(D .051),(D .050))
        CorpRatio=@((D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030),(D .0030))
        DARatio=@((D .0046),(D .0047),(D .0048),(D .0049),(D .0050),(D .0050),(D .0050),(D .0050),(D .0050),(D .0050))
        CapexRatio=@((D .0032),(D .0033),(D .0035),(D .0038),(D .0040),(D .0042),(D .0044),(D .0046),(D .0048),(D .0050))
        WCRatio=@((D -.0030),(D -.0010),(D 0),(D .0005),(D .0010),(D .0010),(D .0010),(D .0010),(D .0010),(D .0010))
        OtherRatio=@((D .0010),(D .0010),(D .0010),(D .0010),(D .0010),(D .0010),(D .0010),(D .0010),(D .0010),(D 0))
    },
    [pscustomobject]@{
        ID='O4'; Name='Claims outrun bids'; Probability=D 0.13; LShare=$LeverageShare; Event=$false
        FY27Ins=D 157635; FY27CW=D 27000; FY27Internal=D 0.79
        FY28Ins=D 158423.175; FY28CW=D 28620; FY28Internal=D 0.78
        InsGrowth=@((D 0),(D 0),(D .010),(D .010),(D .015),(D .020),(D .025),(D .028),(D .030),(D .030))
        CWGrowth=@((D 0),(D 0),(D .040),(D .040),(D .040),(D .040),(D .040),(D .040),(D .040),(D .040))
        Internal=@((D .7913),(D .7813),(D .780),(D .775),(D .770),(D .765),(D .760),(D .757),(D .753),(D .750))
        InsMargin=@((D -.005),(D 0),(D .004),(D .008),(D .012),(D .015),(D .017),(D .019),(D .020),(D .0199))
        CWMargin=@((D .042),(D .043),(D .044),(D .045),(D .046),(D .047),(D .048),(D .048),(D .048),(D .048))
        CorpRatio=@((D .0035),(D .0035),(D .0035),(D .0035),(D .0035),(D .0035),(D .0035),(D .0035),(D .0035),(D .0035))
        DARatio=@((D .0046),(D .0047),(D .0048),(D .0049),(D .0050),(D .0050),(D .0050),(D .0050),(D .0050),(D .0050))
        CapexRatio=@((D .0035),(D .0036),(D .0037),(D .0038),(D .0040),(D .0042),(D .0044),(D .0046),(D .0048),(D .0050))
        WCRatio=@((D .0035),(D .0030),(D .0028),(D .0025),(D .0023),(D .0022),(D .0021),(D .0020),(D .0020),(D .0020))
        OtherRatio=@((D .0025),(D .0025),(D .0025),(D .0025),(D .0025),(D .0025),(D .0025),(D .0025),(D .0025),(D 0))
    },
    [pscustomobject]@{
        ID='O5'; Name='Capital intervention'; Probability=D 0.03; LShare=D 0; Event=$true
        FY27Ins=D 135625; FY27CW=D 23500; FY27Internal=D 0.78
        FY28Ins=D 121384.375; FY28CW=D 23030; FY28Internal=D 0.77
        InsGrowth=@((D 0),(D 0)); CWGrowth=@((D 0),(D 0)); Internal=@((D .7825),(D .7713))
        InsMargin=@((D -.025),(D -.040)); CWMargin=@((D .020),(D 0)); CorpRatio=@((D .005),(D .006))
        DARatio=@((D .0042),(D .0038)); CapexRatio=@((D .0020),(D .0015)); WCRatio=@((D -.0050),(D -.0050)); OtherRatio=@((D .0010),(D .0010))
    }
)

function Build-Outcome([pscustomobject]$O, [decimal]$Rate=$Hurdle, [switch]$NoBorrowing, [switch]$PreFade) {
    $Count = if ($O.Event) { 2 } else { 10 }
    $Discounts = Discount-Factors $Rate $Count
    $Rows = @()
    $Ins = D 0; $CW = D 0
    $Debt = $OpeningDebt; $IC = $OpeningInvestedCapital

    for ($i=0; $i -lt $Count; $i++) {
        $t = $i + 1
        if ($i -eq 0) {
            $Ins = ($FY26InsuranceRevenue*$DaysFY26InP1 + $O.FY27Ins*$DaysFY27InP1)/$YearDays
            $CW = ($FY26CenterWellRevenue*$DaysFY26InP1 + $O.FY27CW*$DaysFY27InP1)/$YearDays
        } elseif ($i -eq 1) {
            $Ins = ($O.FY27Ins*$DaysFY26InP1 + $O.FY28Ins*$DaysFY27InP1)/$YearDays
            $CW = ($O.FY27CW*$DaysFY26InP1 + $O.FY28CW*$DaysFY27InP1)/$YearDays
        } else {
            $GrowthIndex = if ($PreFade -and $i -ge 5) { 4 } else { $i }
            $Ins = $Ins * ((D 1) + $O.InsGrowth[$GrowthIndex])
            $CW = $CW * ((D 1) + $O.CWGrowth[$GrowthIndex])
        }
        $RatioIndex = if ($PreFade -and $i -ge 5) { 4 } else { $i }
        $Internal = $O.Internal[$RatioIndex]
        $Revenue = $Ins + $CW*((D 1)-$Internal)
        $InsOI = $Ins*$O.InsMargin[$RatioIndex]
        $CWOI = $CW*$O.CWMargin[$RatioIndex]
        # Parent excess cash is valued separately; its estimated Treasury-rate income
        # is therefore removed from the forecast through unallocated corporate cost.
        $Corporate = $Revenue*$O.CorpRatio[$RatioIndex] + $ExcessAssetIncomeRemoved
        $OperatingIncome = $InsOI + $CWOI - $Corporate
        $InterestRate = if ($O.Event) { if ($i -eq 0) { D .075 } else { D .090 } } else { $CommonInterestRates[$i] }
        $Interest = $Debt*$InterestRate
        $Pretax = $OperatingIncome - $Interest
        $Tax = if ($Pretax -gt (D 0)) { $Pretax*$TaxRate } else { D 0 }
        $EquityMethodLoss = $Revenue*$EquityMethodLossRatio
        $NCI = D 0
        $NI = $Pretax - $Tax - $EquityMethodLoss - $NCI
        $DA = $Revenue*$O.DARatio[$RatioIndex]
        $Capex = $Revenue*$O.CapexRatio[$RatioIndex]
        $WC = $Revenue*$O.WCRatio[$RatioIndex]
        $Other = $Revenue*$O.OtherRatio[$RatioIndex]
        $NOPAT = $OperatingIncome*((D 1)-$TaxRate)

        # Baseline terminal reinvestment is set so g / reinvestment rate equals r.
        # The components other than Other are independently specified; Other is the residual.
        if ((!$O.Event) -and (!$PreFade) -and $i -eq 9) {
            $TargetNetInvestment = $NOPAT*$TerminalGrowth/$Hurdle
            $Other = $TargetNetInvestment - ($Capex-$DA+$WC)
        }
        $NetInvestment = $Capex-$DA+$WC+$Other
        $UseL = if ($NoBorrowing) { D 0 } else { $O.LShare }
        $NetBorrowing = $UseL*$NetInvestment
        $OwnerCash = $NI+$DA-$Capex-$WC-$Other+$NetBorrowing
        $OpeningDebtForRow = $Debt
        $OpeningICForRow = $IC
        $Debt = $Debt+$NetBorrowing
        $IC = $IC+$NetInvestment
        $PV = $OwnerCash*$Discounts[$i]
        $Rows += [pscustomobject]@{
            T=$t; EndDate=$ValuationDate.AddYears($t).ToString('yyyy-MM-dd'); InsuranceRevenue=$Ins; CenterWellRevenue=$CW;
            InternalShare=$Internal; Eliminations=-$CW*$Internal; Revenue=$Revenue; InsuranceOI=$InsOI; CenterWellOI=$CWOI;
            Corporate=-$Corporate; OperatingIncome=$OperatingIncome; OpeningDebt=$OpeningDebtForRow; InterestRate=$InterestRate;
            Interest=$Interest; Pretax=$Pretax; TaxRate=if($Pretax -gt 0){$TaxRate}else{D 0}; Tax=$Tax;
            EquityMethodLoss=$EquityMethodLoss; NCI=$NCI; NI=$NI; NOPAT=$NOPAT;
            DA=$DA; Capex=$Capex; WC=$WC; Other=$Other; NetInvestment=$NetInvestment; LShare=$UseL;
            NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash; EndDebt=$Debt; OpeningIC=$OpeningICForRow; EndIC=$IC;
            Discount=$Discounts[$i]; PV=$PV
        }
    }

    $PVFlows = Sum-Prop $Rows 'PV'
    if ($O.Event) {
        $Recovery = D 0
        $PVRecovery = D 0
        $TV = D 0
        $PVTV = D 0
    } else {
        $Last = $Rows[-1]
        $TerminalCash = $Last.OwnerCash*((D 1)+$TerminalGrowth)
        $TV = $TerminalCash/($Rate-$TerminalGrowth)
        $PVTV = $TV*$Last.Discount
        $Recovery = D 0; $PVRecovery=D 0
    }
    $EquityValueUnfloored = $PVFlows+$PVTV+$ExcessAssets+$PVRecovery
    $EquityValue = if ($EquityValueUnfloored -gt (D 0)) { $EquityValueUnfloored } else { D 0 }
    $PerShareUnfloored = $EquityValueUnfloored/$Shares
    $PerShare = $EquityValue/$Shares

    return [pscustomobject]@{
        Outcome=$O; Rows=$Rows; Rate=$Rate; NoBorrowing=[bool]$NoBorrowing; PreFade=[bool]$PreFade;
        PVFlows=$PVFlows; TV=$TV; PVTV=$PVTV; Recovery=$Recovery; PVRecovery=$PVRecovery;
        EquityValueUnfloored=$EquityValueUnfloored; EquityValue=$EquityValue;
        PerShareUnfloored=$PerShareUnfloored; PerShare=$PerShare
    }
}

$Results = @()
foreach ($O in $Outcomes) {
    $Base = Build-Outcome $O
    $NoBorrow = Build-Outcome $O -NoBorrowing
    $LowRate = Build-Outcome $O -Rate ($Hurdle-(D .01))
    $HighRate = Build-Outcome $O -Rate ($Hurdle+(D .01))
    $PreFade = if ($O.Event) { $null } else { Build-Outcome $O -PreFade }
    $Results += [pscustomobject]@{Base=$Base;NoBorrow=$NoBorrow;LowRate=$LowRate;HighRate=$HighRate;PreFade=$PreFade}
}

$ProbabilityTotal = Sum-Prop $Outcomes 'Probability'
if ($ProbabilityTotal -ne (D 1)) { throw "Probabilities do not sum to one: $ProbabilityTotal" }
$WeightedValue = D 0
$WeightedNoBorrow = D 0
$WeightedLowRate = D 0
$WeightedHighRate = D 0
$WeightedPreFade = D 0
foreach ($R in $Results) { $WeightedValue += $R.Base.PerShare*$R.Base.Outcome.Probability }
foreach ($R in $Results) {
    $P=$R.Base.Outcome.Probability
    $WeightedNoBorrow += $R.NoBorrow.PerShare*$P
    $WeightedLowRate += $R.LowRate.PerShare*$P
    $WeightedHighRate += $R.HighRate.PerShare*$P
    if ($null -ne $R.PreFade) { $WeightedPreFade += $R.PreFade.PerShare*$P }
}

'KNOWN DECIMAL TEST: 7 / 4 = {0:N2}' -f $Known
'CONSTANTS: Treasury={0:P4}; ERP={1:P4}; r={2:P4}; g={3:P4}; shares={4:N1}m; excess={5:N0}; debt={6:N0}; common equity={7:N0}; invested capital={8:N0}; L={9:P6}' -f $Treasury10Y,$ImpliedERP,$Hurdle,$TerminalGrowth,$Shares,$ExcessAssets,$OpeningDebt,$OpeningCommonEquity,$OpeningInvestedCapital,$LeverageShare
'FY26 revenue anchor check={0:N0}' -f $FY26Revenue
'PROBABILITY TOTAL={0:N9}' -f $ProbabilityTotal
''
'PERIOD-1 COMPARISON INPUTS'
$GuidanceNetMargin = ((D 9.50)*$Shares)/(D 160000)
$Q3AdjustedRevenueAnnualized = (D 41158)*(D 4)
$Q3AdjustedNetIncome = (D -0.70)*(D 121.828)
$Q3AdjustedNetMargin = $Q3AdjustedNetIncome/(D 41158)
$Q3CapexAnnualized = ((D 390)-(D 253))*(D 4)
$Q3DAAnnualized = (((D 569)-((D 363)+(D 19)))*(D 4))
'Guidance: revenue>=160,000; adjusted NI margin={0:P3}; capex~650; tax=25.5%; D&A not guided.' -f $GuidanceNetMargin
'Q3 annualized/ex-one-offs where available: adjusted revenue={0:N0}; adjusted NI margin={1:P3}; net capex={2:N0}; cash-flow D&A={3:N0}; GAAP tax=19.7%.' -f $Q3AdjustedRevenueAnnualized,$Q3AdjustedNetMargin,$Q3CapexAnnualized,$Q3DAAnnualized
foreach ($R in $Results) {
    $X=$R.Base.Rows[0]
    '{0}: revenue={1:N0}; NI margin={2:P3}; capex={3:N0}; D&A={4:N0}; applied tax={5:P1}' -f $R.Base.Outcome.ID,$X.Revenue,($X.NI/$X.Revenue),$X.Capex,$X.DA,$X.TaxRate
}
''
foreach ($R in $Results) {
    $B=$R.Base; $O=$B.Outcome
    'OUTCOME {0} {1} probability={2:P0}' -f $O.ID,$O.Name,$O.Probability
    'OPERATING SCHEDULE'
    'T EndDate    Insurance   CenterWell   Eliminations   Revenue   InsOI   CWOI   Corp   OpIncome   Interest   Pretax   Tax   EqLoss   NIcommon'
    foreach ($X in $B.Rows) {
        '{0,2} {1} {2,11:N0} {3,11:N0} {4,14:N0} {5,10:N0} {6,7:N0} {7,6:N0} {8,6:N0} {9,9:N0} {10,10:N0} {11,8:N0} {12,6:N0} {13,7:N0} {14,10:N0}' -f $X.T,$X.EndDate,$X.InsuranceRevenue,$X.CenterWellRevenue,$X.Eliminations,$X.Revenue,$X.InsuranceOI,$X.CenterWellOI,$X.Corporate,$X.OperatingIncome,$X.Interest,$X.Pretax,$X.Tax,$X.EquityMethodLoss,$X.NI
    }
    'OWNER CASH AND OPERATING BALANCE SHEET'
    'T D&A Capex WCinv OtherReinv NetInv NetBorrow OwnerCash EndDebt EndIC Discount PV'
    foreach ($X in $B.Rows) {
        '{0,2} {1,6:N0} {2,6:N0} {3,7:N0} {4,10:N0} {5,7:N0} {6,9:N0} {7,10:N0} {8,8:N0} {9,8:N0} {10,8:N5} {11,8:N0}' -f $X.T,$X.DA,$X.Capex,$X.WC,$X.Other,$X.NetInvestment,$X.NetBorrowing,$X.OwnerCash,$X.EndDebt,$X.EndIC,$X.Discount,$X.PV
    }
    if (!$O.Event) {
        $Last=$B.Rows[-1]
        $ReinvestmentRate=$Last.NetInvestment/$Last.NOPAT
        $FormulaRONIC=$TerminalGrowth/$ReinvestmentRate
        $BSRONIC=($Last.NOPAT-$B.Rows[-2].NOPAT)/($Last.EndIC-$B.Rows[-2].EndIC)
        'TERMINAL: revenue={0:N0}; op margin={1:P3}; NI margin={2:P3}; D&A={3:N0}; capex={4:N0}; WC={5:N0}; other={6:N0}; net investment={7:N0}; reinvestment/NOPAT={8:P3}; g/reinvestment={9:P3}; BS incremental return={10:P3}' -f $Last.Revenue,($Last.OperatingIncome/$Last.Revenue),($Last.NI/$Last.Revenue),$Last.DA,$Last.Capex,$Last.WC,$Last.Other,$Last.NetInvestment,$ReinvestmentRate,$FormulaRONIC,$BSRONIC
    } else {
        'INTERVENTION: assumed end-P2 common recovery={0:N0}; no post-event operating receipts.' -f $B.Recovery
    }
    'VALUE: PV explicit={0:N0}; PV terminal/recovery={1:N0}; excess={2:N0}; unfloored equity={3:N0}; unfloored/share={4:N2}; reported/share={5:N2}; no-borrow/share={6:N2}; r-100bp={7:N2}; r+100bp={8:N2}; pre-fade/share={9}' -f $B.PVFlows,($B.PVTV+$B.PVRecovery),$ExcessAssets,$B.EquityValueUnfloored,$B.PerShareUnfloored,$B.PerShare,$R.NoBorrow.PerShare,$R.LowRate.PerShare,$R.HighRate.PerShare,$(if($null -eq $R.PreFade){'n/a'}else{'{0:N2}' -f $R.PreFade.PerShare})
    ''
}
'WEIGHTED VALUES PER SHARE: base={0:N2}; no borrowing={1:N2}; r-100bp={2:N2}; r+100bp={3:N2}; pre-fade={4:N2}' -f $WeightedValue,$WeightedNoBorrow,$WeightedLowRate,$WeightedHighRate,$WeightedPreFade
