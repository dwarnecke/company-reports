$ErrorActionPreference = 'Stop'

# Yum China model-stage DCF calculations.
# Monetary amounts are US$ millions except per-share values. Store counts are units.
# Percentages supplied below are decimals. All model arithmetic is [decimal].

function Dec([object]$x) { return [decimal]$x }
function Arr([string]$csv) { return @($csv.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }
function Pct([decimal]$n, [decimal]$d) { if ($d -eq 0) { return [decimal]0 }; return [decimal]100 * $n / $d }
function F2([decimal]$x) { return ('{0:F2}' -f $x) }
function F3([decimal]$x) { return ('{0:F3}' -f $x) }
function Add-Decimal([decimal[]]$a) { $s=[decimal]0; foreach($x in $a){$s+=$x}; return $s }

# Required known-calculation test.
$known = ([decimal]100 + [decimal]25 - [decimal]10) / [decimal]5
if ($known -ne [decimal]23) { throw "Decimal arithmetic test failed: $known" }
Write-Output "Known decimal test: (100 + 25 - 10) / 5 = $known"

# Common constants.
$treasury10y = [decimal]0.0498       # 2026-11-10 Daily Treasury Par Yield Curve Rate
$impliedErp = [decimal]0.0441        # 2026-11-01 Damodaran TTM adjusted-payout implied ERP
$r = $treasury10y + $impliedErp
$valuationDate = [datetime]'2026-11-10'
$shares = [decimal]337.860181
$excessLiquidity = [decimal]1816
$adjustedEquityInvestments = [decimal]287
$excessAssets = $excessLiquidity + $adjustedEquityInvestments

# September 30, 2026 operating capitalization.
$openingDebt = [decimal]1602          # $1,549 short-term borrowings + $53 finance leases
$openingInvestedCapital = [decimal]4971
$L = $openingDebt / $openingInvestedCapital
$openingWorkingCapital = [decimal]-862
$openingFixedOtherCapital = $openingInvestedCapital - $openingWorkingCapital

Write-Output ("Constants: Treasury={0:F6}; ERP={1:F6}; r={2:F6}; shares={3:F6}; excessAssets={4:F2}; debt={5:F2}; investedCapital={6:F2}; L={7:F9}" -f $treasury10y,$impliedErp,$r,$shares,$excessAssets,$openingDebt,$openingInvestedCapital,$L)
if ($r -ne [decimal]0.0939) { throw "Hurdle-rate addition failed: $r" }

# Estimated store counts at the valuation date: September 30 actual plus 41/92 of
# the 511 net additions needed to reach management's >20,500 year-end target.
$start = [ordered]@{
    KfcOwned = [decimal]11842.1; KfcFranchise = [decimal]2634.2
    PhOwned = [decimal]4168.1; PhFranchise = [decimal]630.3
    OtherOwned = [decimal]279.0; OtherFranchise = [decimal]663.0
}
$startTotalStores = Add-Decimal @($start.KfcOwned,$start.KfcFranchise,$start.PhOwned,$start.PhFranchise,$start.OtherOwned,$start.OtherFranchise)

# Latest-quarter annualized operating run rates used in the period-1 check.
$q3AnnualRevenue = [decimal]3477 * [decimal]4
$q3AnnualOperatingMargin = [decimal]451 / [decimal]3477
$q3AnnualCapex = [decimal]146 * [decimal]4
$q3AnnualDA = [decimal]121 * [decimal]4
$q3TaxRate = [decimal]0.282 # company-reported adjusted effective tax rate for Q3 2026

# Base annual sales per mature equivalent unit. Q3 company sales and average units
# support $0.876m for KFC and $0.648m for Pizza Hut. Other brands use $0.168m.
$baseKfcUnitSales = [decimal]0.876
$basePhUnitSales = [decimal]0.648
$baseOtherUnitSales = [decimal]0.168
$baseOtherRevenue = [decimal]173.33333333333333333333333333 # 9M other revenue of 130 annualized
$baseSystemSales = [decimal]15570 # Q3 annualized proxy, including franchise system sales

function New-Config {
    param(
        [string]$Id,[string]$Name,[decimal]$Probability,
        [decimal[]]$KfcAdds,[decimal[]]$PhAdds,[decimal[]]$OtherAdds,[decimal[]]$FranchiseMix,
        [decimal[]]$KfcSss,[decimal[]]$PhSss,[decimal[]]$OtherSss,
        [decimal[]]$KfcRestMargin,[decimal[]]$PhRestMargin,[decimal[]]$OpMargin,
        [decimal[]]$DaRatio,[decimal[]]$CapexRatio,[decimal]$P1Capex,[decimal[]]$WcRatio,
        [decimal[]]$TaxRate,[decimal[]]$NciRatio,[decimal[]]$DeliveryMix,[decimal[]]$ClosureRatio,
        [decimal[]]$Payback,[decimal[]]$CapitalRetrench,[decimal[]]$ChannelCause,
        [decimal]$TerminalGrowth
    )
    return [pscustomobject]@{Id=$Id;Name=$Name;Probability=$Probability;KfcAdds=$KfcAdds;PhAdds=$PhAdds;OtherAdds=$OtherAdds;FranchiseMix=$FranchiseMix;KfcSss=$KfcSss;PhSss=$PhSss;OtherSss=$OtherSss;KfcRestMargin=$KfcRestMargin;PhRestMargin=$PhRestMargin;OpMargin=$OpMargin;DaRatio=$DaRatio;CapexRatio=$CapexRatio;P1Capex=$P1Capex;WcRatio=$WcRatio;TaxRate=$TaxRate;NciRatio=$NciRatio;DeliveryMix=$DeliveryMix;ClosureRatio=$ClosureRatio;Payback=$Payback;CapitalRetrench=$CapitalRetrench;ChannelCause=$ChannelCause;TerminalGrowth=$TerminalGrowth}
}

$configs = @(
    (New-Config 'O1' 'IP franchise flywheel' ([decimal]0.33) `
        (Arr '1700,1700,1600,1500,1300,1000,800,650,500,400') (Arr '850,850,800,750,650,500,400,325,250,200') (Arr '100,100,100,50,50,0,0,0,0,0') `
        (Arr '.45,.47,.50,.52,.55,.55,.55,.55,.55,.55') `
        (Arr '.010,.015,.015,.013,.010,.008,.006,.005,.004,.003') (Arr '.010,.015,.020,.015,.012,.010,.008,.006,.005,.004') (Arr '.005,.007,.008,.008,.006,.005,.004,.003,.003,.003') `
        (Arr '.182,.184,.186,.187,.188,.188,.187,.186,.185,.184') (Arr '.160,.165,.170,.172,.173,.173,.172,.171,.170,.169') (Arr '.118,.121,.125,.126,.127,.128,.128,.127,.126,.125') `
        (Arr '.036,.035,.034,.033,.032,.0315,.031,.0305,.030,.030') (Arr '0,.045,.044,.043,.042,.041,.040,.039,.038,.038') ([decimal]675) (Arr '.002,.002,.002,.002,.002,.002,.002,.002,.002,.002') `
        (Arr '.280,.280,.280,.280,.280,.280,.280,.280,.280,.280') (Arr '.006,.006,.006,.006,.006,.006,.006,.006,.006,.006') (Arr '.55,.56,.57,.58,.59,.60,.60,.60,.60,.60') `
        (Arr '.0020,.0020,.0020,.0020,.0020,.0020,.0020,.0020,.0020,.0020') (Arr '3.0,2.9,2.8,2.8,2.8,2.8,2.8,2.8,2.8,2.8') (Arr '0,0,0,0,0,0,0,0,0,0') (Arr '0,0,0,0,0,0,0,0,0,0') ([decimal]0.030)),
    (New-Config 'O2' 'Durable core' ([decimal]0.41) `
        (Arr '1400,1250,1100,950,800,600,480,390,300,240') (Arr '650,600,550,500,450,350,280,230,180,140') (Arr '50,50,50,50,50,50,40,30,20,20') `
        (Arr '.45,.46,.47,.48,.50,.50,.50,.50,.50,.50') `
        (Arr '0,.005,.005,.003,.002,.002,.002,.002,.002,.002') (Arr '0,.007,.008,.006,.004,.003,.003,.003,.003,.003') (Arr '0,.003,.003,.003,.003,.002,.002,.002,.002,.002') `
        (Arr '.178,.179,.179,.178,.177,.176,.175,.174,.173,.172') (Arr '.155,.158,.160,.160,.158,.157,.156,.155,.154,.153') (Arr '.112,.113,.113,.112,.111,.110,.109,.108,.108,.107') `
        (Arr '.037,.036,.035,.034,.0335,.033,.0327,.0325,.032,.032') (Arr '0,.045,.044,.043,.042,.041,.0405,.040,.040,.040') ([decimal]650) (Arr '.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015') `
        (Arr '.280,.280,.280,.280,.280,.280,.280,.280,.280,.280') (Arr '.006,.006,.006,.006,.006,.006,.006,.006,.006,.006') (Arr '.55,.56,.57,.58,.59,.60,.60,.60,.60,.60') `
        (Arr '.0025,.0025,.0025,.0025,.0025,.0025,.0025,.0025,.0025,.0025') (Arr '3.1,3.1,3.1,3.2,3.2,3.2,3.2,3.2,3.2,3.2') (Arr '0,0,0,0,0,0,0,0,0,0') (Arr '0,0,0,0,0,0,0,0,0,0') ([decimal]0.025)),
    (New-Config 'O3' 'Store retrenchment' ([decimal]0.15) `
        (Arr '950,400,-350,-850,-560,-210,0,70,140,210') (Arr '400,180,-125,-300,-200,-75,0,30,60,90') (Arr '50,20,-25,-50,-40,-15,0,0,0,0') `
        (Arr '.42,.42,.40,.35,.35,.35,.40,.45,.45,.45') `
        (Arr '-.010,-.015,-.020,-.020,-.010,0,.005,.005,.005,.005') (Arr '-.015,-.020,-.025,-.020,-.010,0,.005,.005,.005,.005') (Arr '-.010,-.015,-.020,-.020,-.010,0,.003,.003,.003,.003') `
        (Arr '.170,.160,.145,.135,.140,.150,.158,.163,.165,.166') (Arr '.145,.135,.120,.110,.115,.125,.132,.138,.140,.142') (Arr '.105,.097,.088,.082,.087,.092,.095,.097,.098,.098') `
        (Arr '.038,.038,.037,.036,.035,.034,.0335,.033,.033,.033') (Arr '0,.038,.030,.025,.025,.028,.032,.036,.039,.040') ([decimal]625) (Arr '.001,.001,0,-.001,-.001,0,.001,.0015,.0015,.0015') `
        (Arr '.290,.290,.300,.300,.300,.295,.290,.290,.290,.290') (Arr '.006,.006,.006,.006,.006,.006,.006,.006,.006,.006') (Arr '.54,.55,.55,.54,.53,.53,.53,.53,.53,.53') `
        (Arr '.004,.005,.007,.008,.007,.006,.005,.004,.004,.004') (Arr '3.0,3.5,4.5,5.0,5.0,4.5,4.0,3.8,3.7,3.6') (Arr '0,0,1,1,1,1,1,0,0,0') (Arr '0,0,0,0,0,0,0,0,0,0') ([decimal]0.015)),
    (New-Config 'O4' 'Platform squeeze' ([decimal]0.09) `
        (Arr '1200,1000,800,650,500,380,300,240,180,150') (Arr '550,450,350,300,250,180,150,120,90,75') (Arr '50,50,50,50,50,40,50,40,30,25') `
        (Arr '.45,.45,.45,.45,.45,.45,.45,.45,.45,.45') `
        (Arr '-.005,0,-.005,-.005,0,0,.002,.002,.002,.002') (Arr '-.010,-.005,-.010,-.010,-.005,0,.002,.002,.002,.002') (Arr '-.005,-.005,-.005,-.005,0,0,.002,.002,.002,.002') `
        (Arr '.165,.150,.145,.143,.142,.142,.143,.144,.145,.145') (Arr '.140,.125,.118,.115,.114,.114,.115,.116,.117,.117') (Arr '.106,.098,.092,.089,.088,.089,.090,.091,.092,.092') `
        (Arr '.037,.036,.035,.034,.033,.0325,.032,.032,.032,.032') (Arr '0,.044,.042,.040,.039,.038,.038,.038,.038,.038') ([decimal]625) (Arr '.001,.001,.001,.001,.0015,.0015,.0015,.0015,.0015,.0015') `
        (Arr '.290,.290,.290,.290,.290,.290,.290,.290,.290,.290') (Arr '.006,.006,.006,.006,.006,.006,.006,.006,.006,.006') (Arr '.55,.57,.58,.59,.60,.60,.61,.61,.61,.61') `
        (Arr '.003,.003,.003,.003,.003,.003,.003,.003,.003,.003') (Arr '3.2,3.3,3.4,3.5,3.6,3.6,3.6,3.6,3.6,3.6') (Arr '0,0,0,0,0,0,0,0,0,0') (Arr '1,1,1,1,1,1,1,1,1,1') ([decimal]0.015))
)

function Invoke-OutcomeModel($c) {
    $rows = @()
    $kfcOwned=$start.KfcOwned; $kfcFran=$start.KfcFranchise
    $phOwned=$start.PhOwned; $phFran=$start.PhFranchise
    $otherOwned=$start.OtherOwned; $otherFran=$start.OtherFranchise
    $kfcUnit=$baseKfcUnitSales; $phUnit=$basePhUnitSales; $otherUnit=$baseOtherUnitSales
    $fixed=$openingFixedOtherCapital; $wcBal=$openingWorkingCapital; $debt=$openingDebt
    $discount=[decimal]1; $cumFran=[decimal]0; $cumAdds=[decimal]0; $highWater=$startTotalStores
    $priorSss=[decimal]0
    $system0=$baseSystemSales

    for($i=0;$i -lt 10;$i++) {
        $p=$i+1
        $kfcUnit *= ([decimal]1+$c.KfcSss[$i]); $phUnit *= ([decimal]1+$c.PhSss[$i]); $otherUnit *= ([decimal]1+$c.OtherSss[$i])
        $mix=$c.FranchiseMix[$i]
        $ka=$c.KfcAdds[$i]; $pa=$c.PhAdds[$i]; $oa=$c.OtherAdds[$i]
        $kf=$ka*$mix; $pf=$pa*$mix; $of=$oa*$mix
        $ko=$ka-$kf; $po=$pa-$pf; $oo=$oa-$of
        $positiveFactor=[decimal]0.35; $negativeFactor=[decimal]0.5
        $kEffOwned=$kfcOwned + ($(if($ko -ge 0){$positiveFactor*$ko}else{$negativeFactor*$ko}))
        $pEffOwned=$phOwned + ($(if($po -ge 0){$positiveFactor*$po}else{$negativeFactor*$po}))
        $oEffOwned=$otherOwned + ($(if($oo -ge 0){$positiveFactor*$oo}else{$negativeFactor*$oo}))
        $kEffFran=$kfcFran + ($(if($kf -ge 0){$positiveFactor*$kf}else{$negativeFactor*$kf}))
        $pEffFran=$phFran + ($(if($pf -ge 0){$positiveFactor*$pf}else{$negativeFactor*$pf}))
        $oEffFran=$otherFran + ($(if($of -ge 0){$positiveFactor*$of}else{$negativeFactor*$of}))

        $kfcSales=$kEffOwned*$kfcUnit; $phSales=$pEffOwned*$phUnit; $otherSales=$oEffOwned*$otherUnit
        $franchiseSystemSales=$kEffFran*$kfcUnit+$pEffFran*$phUnit+$oEffFran*$otherUnit
        $franchiseFees=$franchiseSystemSales*[decimal]0.055
        $franchiseTransactions=$franchiseSystemSales*[decimal]0.25
        $otherRevenue=$baseOtherRevenue
        for($j=0;$j -le $i;$j++){ $otherRevenue *= [decimal]1.03 }
        $revenue=$kfcSales+$phSales+$otherSales+$franchiseFees+$franchiseTransactions+$otherRevenue
        $companySales=$kfcSales+$phSales+$otherSales
        $restaurantProfit=$kfcSales*$c.KfcRestMargin[$i]+$phSales*$c.PhRestMargin[$i]+$otherSales*[decimal]0.05
        $restaurantMargin=$restaurantProfit/$companySales
        $op=$revenue*$c.OpMargin[$i]
        $interestRate=if($p -eq 1){[decimal]0.025}else{[decimal]0.030}
        $interest=$debt*$interestRate
        $pretax=$op-$interest
        $tax=if($pretax -gt 0){$pretax*$c.TaxRate[$i]}else{[decimal]0}
        $nci=$revenue*$c.NciRatio[$i]
        $netIncome=$pretax-$tax-$nci
        $da=$revenue*$c.DaRatio[$i]
        $capex=if($p -eq 1){$c.P1Capex}else{$revenue*$c.CapexRatio[$i]}
        $wcInvestment=$revenue*$c.WcRatio[$i]
        $otherReinvestment=[decimal]0
        $netInvestment=$capex-$da+$wcInvestment+$otherReinvestment
        $netBorrowing=$L*$netInvestment
        $prefinOwnerCash=$netIncome+$da-$capex-$wcInvestment-$otherReinvestment
        $ownerCash=$prefinOwnerCash+$netBorrowing
        $fixed += $capex-$da+$otherReinvestment
        $wcBal += $wcInvestment
        $investedCapital=$fixed+$wcBal
        $debt += $netBorrowing
        $discount *= ([decimal]1+$r)
        $pv=$ownerCash/$discount

        $kfcOwned += $ko; $kfcFran += $kf; $phOwned += $po; $phFran += $pf; $otherOwned += $oo; $otherFran += $of
        $totalStores=$kfcOwned+$kfcFran+$phOwned+$phFran+$otherOwned+$otherFran
        if($totalStores -gt $highWater){$highWater=$totalStores}
        $drawdown=($highWater-$totalStores)/$highWater
        $netAdds=$ka+$pa+$oa
        $openingStores=$totalStores-$netAdds
        $netGrowth=$netAdds/$openingStores
        $cumFran += $kf+$pf+$of; $cumAdds += $netAdds
        $cumFranPct=if($cumAdds -ne 0){$cumFran/$cumAdds}else{[decimal]0}
        $systemSales=$companySales+$franchiseSystemSales
        $systemCagr=[decimal]0
        $growthDouble=[math]::Pow([double]($systemSales/$system0),[double](1/$p))-[double]1
        $systemCagr=[decimal]$growthDouble
        $combinedSss=($c.KfcSss[$i]+$c.PhSss[$i])/[decimal]2
        $twoYrSss=if($p -eq 1){$combinedSss}else{($priorSss+$combinedSss)/[decimal]2}
        $priorSss=$combinedSss

        $rows += [pscustomobject]@{P=$p;Date=$valuationDate.AddYears($p).ToString('yyyy-MM-dd');KfcOwned=$kfcOwned;KfcFran=$kfcFran;PhOwned=$phOwned;PhFran=$phFran;OtherOwned=$otherOwned;OtherFran=$otherFran;TotalStores=$totalStores;NetAdds=$netAdds;NetGrowth=$netGrowth;KfcUnit=$kfcUnit;PhUnit=$phUnit;KfcSales=$kfcSales;PhSales=$phSales;OtherSales=$otherSales;FranchiseFees=$franchiseFees;FranchiseTransactions=$franchiseTransactions;OtherRevenue=$otherRevenue;Revenue=$revenue;CompanySales=$companySales;RestaurantMargin=$restaurantMargin;PhRestaurantMargin=$c.PhRestMargin[$i];OpMargin=$c.OpMargin[$i];OperatingProfit=$op;OpeningDebt=$debt-$netBorrowing;InterestRate=$interestRate;Interest=$interest;Pretax=$pretax;TaxRate=$c.TaxRate[$i];Tax=$tax;Nci=$nci;NetIncome=$netIncome;DA=$da;Capex=$capex;WCInvestment=$wcInvestment;OtherReinvestment=$otherReinvestment;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;PrefinOwnerCash=$prefinOwnerCash;OwnerCash=$ownerCash;OwnerCashMargin=$prefinOwnerCash/$revenue;FixedOtherCapital=$fixed;WorkingCapital=$wcBal;InvestedCapital=$investedCapital;EndingDebt=$debt;DiscountFactor=$discount;PV=$pv;DeliveryMix=$c.DeliveryMix[$i];ChannelCause=$c.ChannelCause[$i];ClosureRatio=$c.ClosureRatio[$i];Payback=$c.Payback[$i];CapitalRetrench=$c.CapitalRetrench[$i];Drawdown=$drawdown;CumFranPct=$cumFranPct;SystemSales=$systemSales;SystemCagr=$systemCagr;TwoYrSss=$twoYrSss}
    }

    # Terminal year (P11) from P10, with the same borrowing share and P10 operating ratios.
    $last=$rows[-1]; $g=$c.TerminalGrowth
    $termRevenue=$last.Revenue*([decimal]1+$g)
    $termOp=$termRevenue*$c.OpMargin[9]
    $termInterest=$last.EndingDebt*[decimal]0.030
    $termPretax=$termOp-$termInterest
    $termTax=$termPretax*$c.TaxRate[9]
    $termNci=$termRevenue*$c.NciRatio[9]
    $termNI=$termPretax-$termTax-$termNci
    $termDA=$termRevenue*$c.DaRatio[9]
    $termCapex=$termRevenue*$c.CapexRatio[9]
    $termWC=$termRevenue*$c.WcRatio[9]
    $termNetInvestment=$termCapex-$termDA+$termWC
    $termBorrowing=$L*$termNetInvestment
    $termOCF=$termNI+$termDA-$termCapex-$termWC+$termBorrowing
    $terminalValue=$termOCF/($r-$g)
    $pvExplicit=Add-Decimal @($rows | ForEach-Object {[decimal]$_.PV})
    $pvTerminal=$terminalValue/$last.DiscountFactor
    $equityValue=$pvExplicit+$pvTerminal+$excessAssets
    $perShare=$equityValue/$shares

    # No-net-borrowing valuation: opening debt remains fixed and owners fund all net investment.
    $discount2=[decimal]1; $pvNoBorrow=[decimal]0
    foreach($row in $rows){
        $interest2=$openingDebt*$row.InterestRate
        $pretax2=$row.OperatingProfit-$interest2
        $tax2=if($pretax2 -gt 0){$pretax2*$row.TaxRate}else{[decimal]0}
        $ni2=$pretax2-$tax2-$row.Nci
        $ocf2=$ni2+$row.DA-$row.Capex-$row.WCInvestment-$row.OtherReinvestment
        $discount2 *= ([decimal]1+$r); $pvNoBorrow += $ocf2/$discount2
    }
    $termInterest2=$openingDebt*[decimal]0.030
    $termPretax2=$termOp-$termInterest2
    $termTax2=$termPretax2*$c.TaxRate[9]
    $termNI2=$termPretax2-$termTax2-$termNci
    $termOCF2=$termNI2+$termDA-$termCapex-$termWC
    $tv2=$termOCF2/($r-$g)
    $noBorrowPerShare=($pvNoBorrow+$tv2/$rows[-1].DiscountFactor+$excessAssets)/$shares

    # +/-100 bp discount-rate sensitivities use the same cash flows and terminal growth.
    $rateValues=[ordered]@{}
    foreach($rr in @(($r-[decimal]0.01),$r,($r+[decimal]0.01))){
        $df=[decimal]1;$pv=[decimal]0
        foreach($row in $rows){$df*=([decimal]1+$rr);$pv+=$row.OwnerCash/$df}
        $tv=$termOCF/($rr-$g)
        $rateValues[('{0:F4}' -f $rr)]=($pv+$tv/$df+$excessAssets)/$shares
    }

    # Pre-fade sensitivity: hold P5 revenue growth, operating/D&A/capex/WC ratios through P10.
    $nfRows=@();$rev=$rows[4].Revenue;$debtNF=$rows[4].EndingDebt
    $growth5=$rows[4].Revenue/$rows[3].Revenue-[decimal]1
    for($i=5;$i -lt 10;$i++){
        $rev*=([decimal]1+$growth5)
        $op=$rev*$rows[4].OpMargin;$interest=$debtNF*[decimal]0.030;$pretax=$op-$interest;$tax=$pretax*$rows[4].TaxRate;$nci=$rev*$c.NciRatio[4];$ni=$pretax-$tax-$nci
        $da=$rev*$c.DaRatio[4];$capex=$rev*$c.CapexRatio[4];$wc=$rev*$c.WcRatio[4];$niInv=$capex-$da+$wc;$nb=$L*$niInv;$ocf=$ni+$da-$capex-$wc+$nb
        $debtNF+=$nb;$nfRows += [pscustomobject]@{Revenue=$rev;OwnerCash=$ocf;Debt=$debtNF}
    }
    $pvNF=[decimal]0;$dfNF=[decimal]1
    foreach($row in $rows[0..4]){$dfNF*=([decimal]1+$r);$pvNF+=$row.OwnerCash/$dfNF}
    foreach($row in $nfRows){$dfNF*=([decimal]1+$r);$pvNF+=$row.OwnerCash/$dfNF}
    $rev11=$nfRows[-1].Revenue*([decimal]1+$g);$op11=$rev11*$rows[4].OpMargin;$int11=$nfRows[-1].Debt*[decimal]0.030;$pt11=$op11-$int11;$tax11=$pt11*$rows[4].TaxRate;$nci11=$rev11*$c.NciRatio[4];$ni11=$pt11-$tax11-$nci11;$da11=$rev11*$c.DaRatio[4];$capex11=$rev11*$c.CapexRatio[4];$wc11=$rev11*$c.WcRatio[4];$inv11=$capex11-$da11+$wc11;$nb11=$L*$inv11;$ocf11=$ni11+$da11-$capex11-$wc11+$nb11
    $noFadePerShare=($pvNF+($ocf11/($r-$g))/$dfNF+$excessAssets)/$shares

    # Terminal returns.
    $termNopat=$termOp*([decimal]1-$c.TaxRate[9])
    $reinvestmentRate=$termNetInvestment/$termNopat
    $impliedRonic=$g/$reinvestmentRate
    $p10Nopat=$last.OperatingProfit*([decimal]1-$c.TaxRate[9])
    $termInvestedCapital=$last.InvestedCapital+$termNetInvestment
    $balanceSheetRonic=($termNopat-$p10Nopat)/($termInvestedCapital-$last.InvestedCapital)

    return [pscustomobject]@{Config=$c;Rows=$rows;Terminal=[pscustomobject]@{Revenue=$termRevenue;OpMargin=$c.OpMargin[9];DA=$termDA;Capex=$termCapex;WC=$termWC;NetInvestment=$termNetInvestment;NetBorrowing=$termBorrowing;OwnerCash=$termOCF;Nopat=$termNopat;ReinvestmentRate=$reinvestmentRate;ImpliedRonic=$impliedRonic;BalanceSheetRonic=$balanceSheetRonic;InvestedCapital=$termInvestedCapital;TerminalValue=$terminalValue;PVTerminal=$pvTerminal};PVExplicit=$pvExplicit;EquityValue=$equityValue;PerShare=$perShare;NoBorrowPerShare=$noBorrowPerShare;RateValues=$rateValues;NoFadePerShare=$noFadePerShare}
}

$models=@()
foreach($c in $configs){$models+=Invoke-OutcomeModel $c}

function Write-Model($m){
    $c=$m.Config
    Write-Output "`n===== $($c.Id) $($c.Name) ====="
    Write-Output 'DRIVERS_AND_REVENUE: P|Date|KFC_stores|PH_stores|Total_stores|Net_adds|KFC_unit_sales|PH_unit_sales|KFC_company_sales|PH_company_sales|Franchise_fees|Franchise_transactions|Other_revenue|Revenue|System_sales'
    foreach($x in $m.Rows){
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}" -f $x.P,$x.Date,(F2 ($x.KfcOwned+$x.KfcFran)),(F2 ($x.PhOwned+$x.PhFran)),(F2 $x.TotalStores),(F2 $x.NetAdds),(F3 $x.KfcUnit),(F3 $x.PhUnit),(F2 $x.KfcSales),(F2 $x.PhSales),(F2 $x.FranchiseFees),(F2 $x.FranchiseTransactions),(F2 $x.OtherRevenue),(F2 $x.Revenue),(F2 $x.SystemSales))
    }
    Write-Output 'INCOME_AND_OWNER_CASH: P|Revenue|Restaurant_margin_pct|OP_margin_pct|Operating_profit|Interest|Pretax|Tax|NCI|Net_income_common|D&A|Capex|WC_investment|Other_reinvestment|Net_borrowing|Owner_cash|Prefin_OCF_margin_pct'
    foreach($x in $m.Rows){
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}" -f $x.P,(F2 $x.Revenue),(F2 (Pct $x.RestaurantMargin 1)),(F2 (Pct $x.OpMargin 1)),(F2 $x.OperatingProfit),(F2 $x.Interest),(F2 $x.Pretax),(F2 $x.Tax),(F2 $x.Nci),(F2 $x.NetIncome),(F2 $x.DA),(F2 $x.Capex),(F2 $x.WCInvestment),(F2 $x.OtherReinvestment),(F2 $x.NetBorrowing),(F2 $x.OwnerCash),(F2 (Pct $x.OwnerCashMargin 1)))
    }
    Write-Output 'OPERATING_BALANCE_SHEET_AND_PV: P|Fixed_other_capital|Working_capital|Invested_capital|Opening_debt|Ending_debt|L_pct|Discount_factor|PV_owner_cash'
    foreach($x in $m.Rows){
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $x.P,(F2 $x.FixedOtherCapital),(F2 $x.WorkingCapital),(F2 $x.InvestedCapital),(F2 $x.OpeningDebt),(F2 $x.EndingDebt),(F2 (Pct $x.EndingDebt $x.InvestedCapital)),(F3 $x.DiscountFactor),(F2 $x.PV))
    }
    Write-Output 'PARTITION_TESTS: P|Default|Delivery_pct|Channel_cause|Restaurant_margin_pct|Prefin_OCF_margin_pct|Platform_raw|Platform_persistent|Stores|Drawdown_pct|Net_unit_growth_pct|Closure_impair_pct|Payback|Two_year_SSS_pct|Capital_retrench|OP_margin_pct|Retrench_raw|Retrench_persistent|System_CAGR_pct|Cum_franchise_add_pct|PH_margin_pct|Flywheel_pass'
    $platformPrior=$false;$retrenchPrior=$false
    foreach($x in $m.Rows){
        $platformRaw=($x.P -ge 2 -and $x.DeliveryMix -ge [decimal]0.50 -and $x.ChannelCause -eq 1 -and ($x.RestaurantMargin -le [decimal]0.15 -or $x.OwnerCashMargin -le [decimal]0.045))
        $platformPersistent=($platformRaw -and $platformPrior)
        $retreatSignal=($x.Drawdown -ge [decimal]0.05 -or ($x.NetGrowth -le [decimal]0.01 -and $x.ClosureRatio -ge [decimal]0.005) -or $x.Payback -gt [decimal]4 -or ($x.TwoYrSss -le [decimal]-0.02 -and $x.CapitalRetrench -eq 1))
        $weakCash=($x.OwnerCashMargin -le [decimal]0.05 -or $x.OpMargin -le [decimal]0.095)
        $retrenchRaw=($x.P -ge 3 -and $retreatSignal -and $weakCash -and $x.ChannelCause -eq 0)
        $retrenchPersistent=($retrenchRaw -and $retrenchPrior)
        $avgOcf=[decimal]0
        if($x.P -ge 5){$avgOcf=($m.Rows[2].OwnerCashMargin+$m.Rows[3].OwnerCashMargin+$m.Rows[4].OwnerCashMargin)/[decimal]3}
        $fly=($x.P -eq 5 -and $x.TotalStores -ge [decimal]30000 -and $x.SystemCagr -ge [decimal]0.05 -and $x.CumFranPct -ge [decimal]0.35 -and $x.OpMargin -ge [decimal]0.115 -and (($m.Rows[2].PhRestaurantMargin -ge [decimal]0.165 -and $m.Rows[3].PhRestaurantMargin -ge [decimal]0.165) -or ($m.Rows[2].PhRestaurantMargin -ge [decimal]0.165 -and $m.Rows[4].PhRestaurantMargin -ge [decimal]0.165) -or ($m.Rows[3].PhRestaurantMargin -ge [decimal]0.165 -and $m.Rows[4].PhRestaurantMargin -ge [decimal]0.165)) -and $avgOcf -ge [decimal]0.07)
        $default=0
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}" -f $x.P,$default,(F2 (Pct $x.DeliveryMix 1)),[int]$x.ChannelCause,(F2 (Pct $x.RestaurantMargin 1)),(F2 (Pct $x.OwnerCashMargin 1)),[int]$platformRaw,[int]$platformPersistent,(F2 $x.TotalStores),(F2 (Pct $x.Drawdown 1)),(F2 (Pct $x.NetGrowth 1)),(F2 (Pct $x.ClosureRatio 1)),(F2 $x.Payback),(F2 (Pct $x.TwoYrSss 1)),[int]$x.CapitalRetrench,(F2 (Pct $x.OpMargin 1)),[int]$retrenchRaw,[int]$retrenchPersistent,(F2 (Pct $x.SystemCagr 1)),(F2 (Pct $x.CumFranPct 1)),(F2 (Pct $x.PhRestaurantMargin 1)),[int]$fly)
        $platformPrior=$platformRaw;$retrenchPrior=$retrenchRaw
    }
    $t=$m.Terminal
    Write-Output ("TERMINAL: revenue={0}; opMarginPct={1}; DA={2}; capex={3}; WCinvestment={4}; netInvestment={5}; netBorrowing={6}; ownerCash={7}; investedCapital={8}; reinvestmentRatePct={9}; impliedRONICPct={10}; balanceSheetRONICPct={11}; TV={12}; PVTV={13}" -f (F2 $t.Revenue),(F2 (Pct $t.OpMargin 1)),(F2 $t.DA),(F2 $t.Capex),(F2 $t.WC),(F2 $t.NetInvestment),(F2 $t.NetBorrowing),(F2 $t.OwnerCash),(F2 $t.InvestedCapital),(F2 (Pct $t.ReinvestmentRate 1)),(F2 (Pct $t.ImpliedRonic 1)),(F2 (Pct $t.BalanceSheetRonic 1)),(F2 $t.TerminalValue),(F2 $t.PVTerminal))
    Write-Output ("VALUATION: PVexplicit={0}; equityValue={1}; perShare={2}; noNetBorrowingPerShare={3}; noFadePerShare={4}; rMinus100bp={5}; baseR={6}; rPlus100bp={7}" -f (F2 $m.PVExplicit),(F2 $m.EquityValue),(F2 $m.PerShare),(F2 $m.NoBorrowPerShare),(F2 $m.NoFadePerShare),(F2 $m.RateValues['0.0839']),(F2 $m.RateValues['0.0939']),(F2 $m.RateValues['0.1039']))
}

foreach($m in $models){Write-Model $m}

Write-Output "`nPERIOD1_COMPONENT_AND_COMPARISON"
$stubDays=[decimal]51; $nextYearDays=[decimal]314
$stubRevenue=$q3AnnualRevenue*$stubDays/[decimal]365
Write-Output ("Timing: 2026-11-11_to_2026-12-31_days={0}; stub_revenue_at_Q3_run_rate={1}; 2027-01-01_to_2027-11-10_days={2}" -f $stubDays,(F2 $stubRevenue),$nextYearDays)
Write-Output 'Outcome|P1_revenue|Revenue_deviation_from_Q3_run_rate_pct|Stub_revenue|2027_component|P1_OP_margin_pct|Margin_deviation_from_Q3_pct|P1_capex|Capex_deviation_from_Q3_run_rate_pct|P1_DA|DA_deviation_from_Q3_run_rate_pct|P1_tax_rate_pct|Tax_deviation_from_Q3_pct'
foreach($m in $models){
    $x=$m.Rows[0]
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}" -f $m.Config.Id,(F2 $x.Revenue),(F2 (Pct ($x.Revenue-$q3AnnualRevenue) $q3AnnualRevenue)),(F2 $stubRevenue),(F2 ($x.Revenue-$stubRevenue)),(F2 (Pct $x.OpMargin 1)),(F2 (Pct ($x.OpMargin-$q3AnnualOperatingMargin) $q3AnnualOperatingMargin)),(F2 $x.Capex),(F2 (Pct ($x.Capex-$q3AnnualCapex) $q3AnnualCapex)),(F2 $x.DA),(F2 (Pct ($x.DA-$q3AnnualDA) $q3AnnualDA)),(F2 (Pct $x.TaxRate 1)),(F2 (Pct ($x.TaxRate-$q3TaxRate) $q3TaxRate)))
}

# O5 liquidation/restructuring mechanism. All excess assets are inside the recovery waterfall.
$o5GrossRecovery = [decimal]2337 + [decimal]117 + [decimal]434 + [decimal]2660*[decimal]0.40 + [decimal]1416*[decimal]0.50 + [decimal]287 + ([decimal]166+[decimal]379+[decimal]390)*[decimal]0.25
$o5Liabilities = [decimal]6311
$o5Costs = [decimal]12407*[decimal]0.05
$o5UnflooredEquity = $o5GrossRecovery-$o5Liabilities-$o5Costs
$o5UnflooredPerShare=$o5UnflooredEquity/$shares
$o5PerShare=if($o5UnflooredPerShare -gt 0){$o5UnflooredPerShare}else{[decimal]0}
Write-Output "`n===== O5 Financial rupture ====="
Write-Output ("RECOVERY: cash_and_investments=2337; receivables=117; inventory=434; PPE_at_40pct={0}; PH_and_other_intangibles_at_50pct={1}; adjusted_equity_investments=287; other_assets_at_25pct={2}; gross_recovery={3}; liabilities={4}; costs_5pct_assets={5}; unfloored_equity={6}; unfloored_perShare={7}; floored_perShare={8}" -f (F2 ([decimal]2660*[decimal]0.40)),(F2 ([decimal]1416*[decimal]0.50)),(F2 (([decimal]166+[decimal]379+[decimal]390)*[decimal]0.25)),(F2 $o5GrossRecovery),(F2 $o5Liabilities),(F2 $o5Costs),(F2 $o5UnflooredEquity),(F2 $o5UnflooredPerShare),(F2 $o5PerShare))

$weighted=[decimal]0
foreach($m in $models){$weighted += $m.Config.Probability*$m.PerShare}
$weighted += [decimal]0.02*$o5PerShare
Write-Output "`nOUTCOME_VALUES"
foreach($m in $models){Write-Output ("{0}|{1}|{2:F4}|{3}" -f $m.Config.Id,$m.Config.Name,$m.Config.Probability,(F2 $m.PerShare))}
Write-Output ("O5|Financial rupture|0.0200|{0}" -f (F2 $o5PerShare))
Write-Output ("Probability-weighted scenario value per share={0}" -f (F2 $weighted))
