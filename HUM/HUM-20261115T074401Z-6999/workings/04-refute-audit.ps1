# Humana (HUM) refute-stage independent model audit.
# Amounts are USD millions except per-share values. All rates are decimals.
# Inputs are restated here rather than dot-sourcing the model-stage script.

$ErrorActionPreference = 'Stop'

function D([object]$Value) { [decimal]$Value }
function Sum-P([object[]]$Rows, [string]$Property) {
    [decimal](($Rows | Measure-Object -Property $Property -Sum).Sum)
}
function Discount-Factors([decimal]$Rate, [int]$Count) {
    $a = @(); $f = D 1
    1..$Count | ForEach-Object {
        $f *= ((D 1) + $Rate)
        $a += ((D 1) / $f)
    }
    $a
}

# Required known decimal test.
$Known = (D 7) / (D 4)
if ($Known -ne (D 1.75)) { throw 'Decimal arithmetic test failed.' }

# Independently re-keyed reported baseline.
$FY25Revenue = D 129664; $YTD26Revenue = D 121670; $YTD25Revenue = D 97149
$FY25NICommon = D 1188; $YTD26NICommon = D 2042; $YTD25NICommon = D 1984
$FY25DA = D 824; $YTD26DA = D 569; $YTD25DA = D 630
$FY25Capex = D 546; $YTD26Capex = D 390; $YTD25Capex = D 344
$FY25WC = D 1797; $YTD26WC = D -2477; $YTD25WC = D 360
$FY25NetBorrow = (D 1481)-(D 948)-(D 5)
$YTD26NetBorrow = (D 990)-(D 281)-(D 30)+(D 100)
$YTD25NetBorrow = (D 1481)-(D 771)-(D 5)

$TTMRevenue = $FY25Revenue + $YTD26Revenue - $YTD25Revenue
$TTMNICommon = $FY25NICommon + $YTD26NICommon - $YTD25NICommon
$TTMDA = $FY25DA + $YTD26DA - $YTD25DA
$TTMCapex = $FY25Capex + $YTD26Capex - $YTD25Capex
$TTMWC = $FY25WC + $YTD26WC - $YTD25WC
$TTMNetBorrow = $FY25NetBorrow + $YTD26NetBorrow - $YTD25NetBorrow
$TTMOwnerCash = $TTMNICommon + $TTMDA - $TTMCapex - $TTMWC + $TTMNetBorrow

# Common constants, independently checked from primary sources.
$ValuationDate = [datetime]'2026-11-15'
$Treasury10Y = D 0.0515
$ImpliedERP = D 0.0441
$Hurdle = $Treasury10Y + $ImpliedERP
$TerminalGrowth = D 0.0300
$Shares = D 121.0
$ExcessAssets = D 28
$OpeningDebt = (D 12504) + (D 100)
$OpeningCommonEquity = D 18825
$OpeningInvestedCapital = $OpeningDebt + $OpeningCommonEquity - $ExcessAssets
$LeverageShare = $OpeningDebt / $OpeningInvestedCapital
$ExcessAssetIncomeRemoved = $ExcessAssets * $Treasury10Y
$TaxRate = D 0.255
$OriginalEquityLossRatio = D 0.0003
$CorrectEquityLossRatio = ((D 102) + (D 52) - (D 88)) / $TTMRevenue
$CorrectNCIRatio = ((D 15) + (D -4) - (D -5)) / $TTMRevenue
$DaysLeftInQ4 = D 46
$Q4Days = D 92
$DaysFY27InP1 = D 319
$YearDays = D 365

# FY26 guidance and 9M26 actuals determine the unelapsed Q4 component.
$FY26RevenueGuidance = D 160000
$FY26InsuranceGuidance = D 155000
$FY26CenterWellGuidance = D 25000
$YTD26Insurance = D 116282
$YTD26CenterWell = D 20047
$YTD26RevenueActual = D 121670
$Q4Insurance = $FY26InsuranceGuidance - $YTD26Insurance
$Q4CenterWell = $FY26CenterWellGuidance - $YTD26CenterWell
$Q4Revenue = $FY26RevenueGuidance - $YTD26RevenueActual
$Q4Eliminations = $Q4Insurance + $Q4CenterWell - $Q4Revenue
$Q4InsuranceOI = (D 0) - (D 1952) # FY26 guidance approximately breakeven less 9M actual.
$Q4CenterWellOI = (((D 1300)+(D 1800))/(D 2)) - (D 998) # Guidance midpoint less 9M actual.
$Q4Capex = (D 650) - $YTD26Capex
$Q3CashDA = (D 569) - ((D 363) + (D 19))

$CommonInterestRates = @((D .0650),(D .0625),(D .0600),(D .0580),(D .0570),
                         (D .0560),(D .0560),(D .0560),(D .0560),(D .0560))

# Outcome drivers copied as inputs, not modeled outputs.
$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Care flywheel'; Probability=D .18; LShare=$LeverageShare; Event=$false
        FY27Ins=D 160425; FY27CW=D 28750; FY27Internal=D .79
        FY28Ins=D 170050.5; FY28CW=D 33925; FY28Internal=D .77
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
        ID='O2'; Name='Bid recovery'; Probability=D .44; LShare=$LeverageShare; Event=$false
        FY27Ins=D 155775; FY27CW=D 27500; FY27Internal=D .79
        FY28Ins=D 161227.125; FY28CW=D 30800; FY28Internal=D .78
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
        ID='O3'; Name='Profitable retreat'; Probability=D .22; LShare=$LeverageShare; Event=$false
        FY27Ins=D 145080; FY27CW=D 26250; FY27Internal=D .79
        FY28Ins=D 145805.4; FY28CW=D 27825; FY28Internal=D .78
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
        ID='O4'; Name='Claims outrun bids'; Probability=D .13; LShare=$LeverageShare; Event=$false
        FY27Ins=D 157635; FY27CW=D 27000; FY27Internal=D .79
        FY28Ins=D 158423.175; FY28CW=D 28620; FY28Internal=D .78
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
        ID='O5'; Name='Capital intervention'; Probability=D .03; LShare=D 0; Event=$true
        FY27Ins=D 135625; FY27CW=D 23500; FY27Internal=D .78
        FY28Ins=D 121384.375; FY28CW=D 23030; FY28Internal=D .77
        InsGrowth=@((D 0),(D 0)); CWGrowth=@((D 0),(D 0)); Internal=@((D .7825),(D .7713))
        InsMargin=@((D -.025),(D -.040)); CWMargin=@((D .020),(D 0)); CorpRatio=@((D .005),(D .006))
        DARatio=@((D .0042),(D .0038)); CapexRatio=@((D .0020),(D .0015)); WCRatio=@((D -.0050),(D -.0050)); OtherRatio=@((D .0010),(D .0010))
    }
)

function Build-AuditOutcome {
    param(
        [pscustomobject]$O,
        [bool]$CorrectP1=$false,
        [decimal]$EquityLossRatio=$OriginalEquityLossRatio,
        [decimal]$NCIRatio=(D 0),
        [bool]$CorrectTerminalTiming=$false,
        [bool]$PreFade=$false
    )

    $Count = if ($O.Event) { 2 } else { 10 }
    $Discounts = Discount-Factors $Hurdle $Count
    $Rows = @(); $Ins = D 0; $CW = D 0

    # Precompute revenue, operating income and NOPAT; they do not depend on financing.
    for ($i=0; $i -lt $Count; $i++) {
        $RatioIndex = if ($PreFade -and $i -ge 5) { 4 } else { $i }
        if ($i -eq 0) {
            if ($CorrectP1) {
                $Ins = $Q4Insurance*$DaysLeftInQ4/$Q4Days + $O.FY27Ins*$DaysFY27InP1/$YearDays
                $CW = $Q4CenterWell*$DaysLeftInQ4/$Q4Days + $O.FY27CW*$DaysFY27InP1/$YearDays
                $Elim = -($Q4Eliminations*$DaysLeftInQ4/$Q4Days + $O.FY27CW*$O.FY27Internal*$DaysFY27InP1/$YearDays)
                $Revenue = $Ins + $CW + $Elim
            } else {
                $Ins = ($FY26InsuranceGuidance*$DaysLeftInQ4 + $O.FY27Ins*$DaysFY27InP1)/$YearDays
                $CW = ($FY26CenterWellGuidance*$DaysLeftInQ4 + $O.FY27CW*$DaysFY27InP1)/$YearDays
                $Elim = -$CW*$O.Internal[0]
                $Revenue = $Ins + $CW + $Elim
            }
        } elseif ($i -eq 1) {
            $Ins = ($O.FY27Ins*$DaysLeftInQ4 + $O.FY28Ins*$DaysFY27InP1)/$YearDays
            $CW = ($O.FY27CW*$DaysLeftInQ4 + $O.FY28CW*$DaysFY27InP1)/$YearDays
            $Elim = -$CW*$O.Internal[$RatioIndex]
            $Revenue = $Ins + $CW + $Elim
        } else {
            $Ins *= ((D 1) + $O.InsGrowth[$RatioIndex])
            $CW *= ((D 1) + $O.CWGrowth[$RatioIndex])
            $Elim = -$CW*$O.Internal[$RatioIndex]
            $Revenue = $Ins + $CW + $Elim
        }

        if ($CorrectP1 -and $i -eq 0) {
            $InsOI = $Q4InsuranceOI*$DaysLeftInQ4/$Q4Days + ($O.FY27Ins*$O.InsMargin[0])*$DaysFY27InP1/$YearDays
            $CWOI = $Q4CenterWellOI*$DaysLeftInQ4/$Q4Days + ($O.FY27CW*$O.CWMargin[0])*$DaysFY27InP1/$YearDays
        } else {
            $InsOI = $Ins*$O.InsMargin[$RatioIndex]
            $CWOI = $CW*$O.CWMargin[$RatioIndex]
        }
        $CorporateCost = $Revenue*$O.CorpRatio[$RatioIndex] + $ExcessAssetIncomeRemoved
        $OperatingIncome = $InsOI + $CWOI - $CorporateCost
        $NOPAT = $OperatingIncome*((D 1)-$TaxRate)

        if ($CorrectP1 -and $i -eq 0) {
            $DA = $Q3CashDA*$DaysLeftInQ4/$Q4Days + (($O.FY27Ins+$O.FY27CW*((D 1)-$O.FY27Internal))*$O.DARatio[0])*$DaysFY27InP1/$YearDays
            $Capex = $Q4Capex*$DaysLeftInQ4/$Q4Days + (($O.FY27Ins+$O.FY27CW*((D 1)-$O.FY27Internal))*$O.CapexRatio[0])*$DaysFY27InP1/$YearDays
        } else {
            $DA = $Revenue*$O.DARatio[$RatioIndex]
            $Capex = $Revenue*$O.CapexRatio[$RatioIndex]
        }
        $WC = $Revenue*$O.WCRatio[$RatioIndex]
        $Other = $Revenue*$O.OtherRatio[$RatioIndex]
        $Rows += [pscustomobject]@{
            T=$i+1; InsuranceRevenue=$Ins; CenterWellRevenue=$CW; Eliminations=$Elim; Revenue=$Revenue
            InsuranceOI=$InsOI; CenterWellOI=$CWOI; Corporate=-$CorporateCost; OperatingIncome=$OperatingIncome
            NOPAT=$NOPAT; DA=$DA; Capex=$Capex; WC=$WC; Other=$Other
        }
    }

    # The P9 investment funds the P9-to-P10 NOPAT increment. Raise P9 other
    # reinvestment only where needed so the correctly timed incremental return <= r.
    $TerminalExtraP9 = D 0
    if ((!$O.Event) -and (!$PreFade) -and $CorrectTerminalTiming) {
        $P9 = $Rows[8]; $P10 = $Rows[9]
        $P9OriginalNetInvestment = $P9.Capex-$P9.DA+$P9.WC+$P9.Other
        $NeededP9NetInvestment = ($P10.NOPAT-$P9.NOPAT)/$Hurdle
        if ($NeededP9NetInvestment -gt $P9OriginalNetInvestment) {
            $TerminalExtraP9 = $NeededP9NetInvestment-$P9OriginalNetInvestment
            $P9.Other += $TerminalExtraP9
        }
    }

    $Debt = $OpeningDebt; $IC = $OpeningInvestedCapital
    foreach ($X in $Rows) {
        $i = $X.T-1
        $InterestRate = if ($O.Event) { if ($i -eq 0) {D .075}else{D .090} } else { $CommonInterestRates[$i] }
        $Interest = $Debt*$InterestRate
        $Pretax = $X.OperatingIncome-$Interest
        $Tax = if ($Pretax -gt 0) {$Pretax*$TaxRate}else{D 0}
        $EquityLoss = $X.Revenue*$EquityLossRatio
        $NCI = $X.Revenue*$NCIRatio
        $NI = $Pretax-$Tax-$EquityLoss-$NCI

        if ((!$O.Event) -and (!$PreFade) -and $i -eq 9) {
            $TargetNetInvestment = $X.NOPAT*$TerminalGrowth/$Hurdle
            $X.Other = $TargetNetInvestment-($X.Capex-$X.DA+$X.WC)
        }
        $NetInvestment = $X.Capex-$X.DA+$X.WC+$X.Other
        $NetBorrowing = $O.LShare*$NetInvestment
        $OwnerCash = $NI+$X.DA-$X.Capex-$X.WC-$X.Other+$NetBorrowing

        $X | Add-Member -NotePropertyMembers @{
            OpeningDebt=$Debt; InterestRate=$InterestRate; Interest=$Interest; Pretax=$Pretax; Tax=$Tax
            EquityLoss=$EquityLoss; NCI=$NCI; NI=$NI; NetInvestment=$NetInvestment
            NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash; OpeningIC=$IC
            EndDebt=$Debt+$NetBorrowing; EndIC=$IC+$NetInvestment; Discount=$Discounts[$i]
            PV=$OwnerCash*$Discounts[$i]
        }
        $Debt = $X.EndDebt; $IC = $X.EndIC
    }

    $PVFlows = Sum-P $Rows 'PV'
    if ($O.Event) {
        $PVTV = D 0; $TV = D 0
    } else {
        $Last = $Rows[-1]
        $TV = ($Last.OwnerCash*((D 1)+$TerminalGrowth))/($Hurdle-$TerminalGrowth)
        $PVTV = $TV*$Last.Discount
    }
    $Unfloored = $PVFlows+$PVTV+$ExcessAssets
    $PerShareUnfloored = $Unfloored/$Shares
    $PerShare = if ($Unfloored -gt 0) {$PerShareUnfloored}else{D 0}
    [pscustomobject]@{
        Outcome=$O; Rows=$Rows; PVFlows=$PVFlows; TV=$TV; PVTV=$PVTV; Unfloored=$Unfloored
        PerShareUnfloored=$PerShareUnfloored; PerShare=$PerShare; TerminalExtraP9=$TerminalExtraP9
    }
}

function Build-Set([int]$Step) {
    $Set = @()
    foreach ($O in $Outcomes) {
        $Set += Build-AuditOutcome -O $O `
            -CorrectP1:($Step -ge 1) `
            -EquityLossRatio $(if($Step -ge 2){$CorrectEquityLossRatio}else{$OriginalEquityLossRatio}) `
            -NCIRatio $(if($Step -ge 3){$CorrectNCIRatio}else{D 0}) `
            -CorrectTerminalTiming:($Step -ge 4)
    }
    $Weighted = D 0
    foreach ($R in $Set) { $Weighted += $R.PerShare*$R.Outcome.Probability }
    [pscustomobject]@{ Results=$Set; Weighted=$Weighted }
}

$Sets = @(0..4 | ForEach-Object { Build-Set $_ })
$SavedQ4CenterWellOI = $Q4CenterWellOI
$Q4CenterWellOI = (D 1300)-(D 998); $P1LowCenterWell = Build-Set 1
$Q4CenterWellOI = (D 1800)-(D 998); $P1HighCenterWell = Build-Set 1
$Q4CenterWellOI = $SavedQ4CenterWellOI
$OriginalPreFade = @(); $CorrectedPreFade = @()
foreach ($O in ($Outcomes | Where-Object {-not $_.Event})) {
    $OriginalPreFade += Build-AuditOutcome -O $O -PreFade $true
    $CorrectedPreFade += Build-AuditOutcome -O $O -CorrectP1 $true -EquityLossRatio $CorrectEquityLossRatio -NCIRatio $CorrectNCIRatio -PreFade $true
}
$ProbabilityTotal = Sum-P $Outcomes 'Probability'
if ($ProbabilityTotal -ne (D 1)) { throw "Probabilities total $ProbabilityTotal" }

'KNOWN TEST 7/4={0:N2}' -f $Known
'TTM: revenue={0:N0}; NIcommon={1:N0}; D&A={2:N0}; capex={3:N0}; WC investment={4:N0}; net borrowing={5:N0}; owner cash={6:N0}' -f $TTMRevenue,$TTMNICommon,$TTMDA,$TTMCapex,$TTMWC,$TTMNetBorrow,$TTMOwnerCash
'RATE: Treasury={0:P4}; ERP={1:P4}; r={2:P4}; probability={3:N9}' -f $Treasury10Y,$ImpliedERP,$Hurdle,$ProbabilityTotal
'CORRECTED RATIOS: equity-method loss={0:P6}; NCI allocation={1:P6}' -f $CorrectEquityLossRatio,$CorrectNCIRatio
'Q4 IMPLIED: revenue={0:N0}; Insurance={1:N0}; CenterWell={2:N0}; eliminations={3:N0}; Insurance OI={4:N0}; CenterWell OI midpoint={5:N0}; capex={6:N0}; Q3 cash D&A={7:N0}' -f $Q4Revenue,$Q4Insurance,$Q4CenterWell,$Q4Eliminations,$Q4InsuranceOI,$Q4CenterWellOI,$Q4Capex,$Q3CashDA
''
'SEQUENTIAL EFFECTS (per share; effects sum to corrected change)'
'ID Outcome Before After Effect'
for ($step=1; $step -le 4; $step++) {
    for ($j=0; $j -lt $Outcomes.Count; $j++) {
        $Before=$Sets[$step-1].Results[$j].PerShare; $After=$Sets[$step].Results[$j].PerShare
        'R{0} {1} {2:N6} {3:N6} {4:+0.000000;-0.000000;0.000000}' -f $step,$Outcomes[$j].ID,$Before,$After,($After-$Before)
    }
    'R{0} WEIGHTED {1:N6} {2:N6} {3:+0.000000;-0.000000;0.000000}' -f $step,$Sets[$step-1].Weighted,$Sets[$step].Weighted,($Sets[$step].Weighted-$Sets[$step-1].Weighted)
}
''
'R1 GUIDANCE-RANGE BOUND (effect versus original per share)'
for ($j=0; $j -lt $Outcomes.Count; $j++) {
    $Base=$Sets[0].Results[$j].PerShare
    '{0} lowCenterWell={1:+0.000000;-0.000000;0.000000}; highCenterWell={2:+0.000000;-0.000000;0.000000}' -f $Outcomes[$j].ID,($P1LowCenterWell.Results[$j].PerShare-$Base),($P1HighCenterWell.Results[$j].PerShare-$Base)
}
'WEIGHTED lowCenterWell={0:+0.000000;-0.000000;0.000000}; highCenterWell={1:+0.000000;-0.000000;0.000000}' -f ($P1LowCenterWell.Weighted-$Sets[0].Weighted),($P1HighCenterWell.Weighted-$Sets[0].Weighted)
''
'ORIGINAL REPRODUCTION AND CORRECTED VALUE'
'Outcome Original Corrected UnflooredCorrected'
for ($j=0; $j -lt $Outcomes.Count; $j++) {
    '{0} {1:N6} {2:N6} {3:N6}' -f $Outcomes[$j].ID,$Sets[0].Results[$j].PerShare,$Sets[4].Results[$j].PerShare,$Sets[4].Results[$j].PerShareUnfloored
}
'WEIGHTED {0:N6} {1:N6}' -f $Sets[0].Weighted,$Sets[4].Weighted
for ($step=1; $step -le 4; $step++) {
    $A=$Sets[$step-1].Results[4].PerShareUnfloored; $B=$Sets[$step].Results[4].PerShareUnfloored
    'O5 unfloored R{0}: before={1:N6}; after={2:N6}; effect={3:+0.000000;-0.000000;0.000000}' -f $step,$A,$B,($B-$A)
}
''
'PERIOD 1 ORIGINAL VS CORRECTED'
'Outcome RevenueOriginal RevenueCorrected DAOriginal DACorrected CapexOriginal CapexCorrected'
for ($j=0; $j -lt $Outcomes.Count; $j++) {
    $A=$Sets[0].Results[$j].Rows[0]; $B=$Sets[1].Results[$j].Rows[0]
    '{0} {1:N3} {2:N3} {3:N3} {4:N3} {5:N3} {6:N3}' -f $Outcomes[$j].ID,$A.Revenue,$B.Revenue,$A.DA,$B.DA,$A.Capex,$B.Capex
}
''
'CORRECTED PERIOD 1 OWNER-CASH BRIDGE'
'Outcome NIcommon DA Capex WCinvestment OtherReinvestment NetBorrowing OwnerCash NImargin'
foreach ($R in $Sets[4].Results) {
    $X=$R.Rows[0]
    '{0} {1:N3} {2:N3} {3:N3} {4:N3} {5:N3} {6:N3} {7:N3} {8:P6}' -f $R.Outcome.ID,$X.NI,$X.DA,$X.Capex,$X.WC,$X.Other,$X.NetBorrowing,$X.OwnerCash,($X.NI/$X.Revenue)
}
''
'TERMINAL TIMING TEST'
'Outcome WrongTimingRONIC CorrectTimingBefore CorrectTimingAfter AddedP9Investment'
for ($j=0; $j -lt 4; $j++) {
    $Before=$Sets[3].Results[$j]; $After=$Sets[4].Results[$j]
    $Wrong=($Before.Rows[9].NOPAT-$Before.Rows[8].NOPAT)/$Before.Rows[9].NetInvestment
    $RightBefore=($Before.Rows[9].NOPAT-$Before.Rows[8].NOPAT)/$Before.Rows[8].NetInvestment
    $RightAfter=($After.Rows[9].NOPAT-$After.Rows[8].NOPAT)/$After.Rows[8].NetInvestment
    '{0} {1:P6} {2:P6} {3:P6} {4:N6}' -f $Outcomes[$j].ID,$Wrong,$RightBefore,$RightAfter,$After.TerminalExtraP9
}
''
'BALANCE AND DISCOUNT CHECKS (corrected)'
foreach ($R in $Sets[4].Results) {
    $MaxDebtError=D 0; $MaxICError=D 0
    foreach ($X in $R.Rows) {
        $DE=[math]::Abs([double]($X.EndDebt-($X.OpeningDebt+$X.NetBorrowing)))
        $IE=[math]::Abs([double]($X.EndIC-($X.OpeningIC+$X.NetInvestment)))
        if ($DE -gt [double]$MaxDebtError) {$MaxDebtError=D $DE}
        if ($IE -gt [double]$MaxICError) {$MaxICError=D $IE}
    }
    '{0}: max debt roll error={1:N12}; max IC roll error={2:N12}; PV sum check={3:N12}' -f $R.Outcome.ID,$MaxDebtError,$MaxICError,($R.PVFlows-(Sum-P $R.Rows 'PV'))
}
''
'PRE-FADE SENSITIVITY RECOMPUTATION (P5 ratios/growth held through P10)'
'Outcome OriginalAssumptions CorrectedNormalizations'
for ($j=0; $j -lt $OriginalPreFade.Count; $j++) {
    '{0} {1:N6} {2:N6}' -f $OriginalPreFade[$j].Outcome.ID,$OriginalPreFade[$j].PerShare,$CorrectedPreFade[$j].PerShare
}
