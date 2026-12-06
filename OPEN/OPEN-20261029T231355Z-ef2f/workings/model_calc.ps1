$ErrorActionPreference = 'Stop'

# All monetary amounts are USD millions except per-share values; all calculations use Decimal.
$r = [decimal]0.0918
$g = [decimal]0.02
$taxTerminal = [decimal]0.25
$shares = [decimal]1061.509
$excessAssets = [decimal]700.5
$openingNwc = [decimal]48
$openingPpe = [decimal]24
$operatingCash = [decimal]500
$parentDebt = [decimal]712
$parentInterest = [decimal]4.34

$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

function D([string]$s) { return [decimal]$s }
function F1([decimal]$v) { return ('{0:N1}' -f $v) }
function F2([decimal]$v) { return ('{0:N2}' -f $v) }
function FP([decimal]$v) { return ('{0:P1}' -f $v) }

function Model-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$Homes,
        [decimal[]]$PriceK,
        [decimal[]]$ServiceRevenue,
        [decimal[]]$GrossMargin,
        [decimal[]]$EbitMargin,
        [decimal[]]$Sbc,
        [decimal[]]$Da,
        [decimal[]]$Capex,
        [decimal[]]$InventoryDays,
        [decimal[]]$AdvanceRate,
        [decimal[]]$ContributionMargin,
        [decimal[]]$AgedPct,
        [decimal[]]$MixPct,
        [decimal[]]$ServiceGpPct,
        [decimal[]]$PurchasesPctOfBaseline,
        [decimal[]]$IvaPct,
        [decimal[]]$OtherReinvestment,
        [int]$FadeBasePeriod
    )

    $revenue=@(); $principalRevenue=@(); $serviceRevenueOut=@(); $cogs=@(); $grossProfit=@(); $cashOpex=@(); $ebit=@();
    $assetDebt=@(); $interest=@(); $pretax=@(); $tax=@(); $netIncome=@(); $inventory=@(); $otherCa=@(); $ap=@(); $nwc=@();
    $wcInvestment=@(); $ppe=@(); $economicOtherAsset=@(); $ownerCash=@(); $ownerCashMargin=@(); $discountFactor=@(); $pvOwnerCash=@(); $investedCapital=@();
    $ownerFunding=@(); $ownerDistribution=@(); $cumulativeOwnerFunding=[decimal]0; $cumulativeOwnerDistribution=[decimal]0

    $priorNwc=$openingNwc; $priorPpe=$openingPpe; $priorOtherAsset=[decimal]0; $factor=[decimal]1
    for($i=0; $i -lt 10; $i++) {
        $principalRevenue += ($Homes[$i] * $PriceK[$i] / [decimal]1000)
        $serviceRevenueOut += $ServiceRevenue[$i]
        $revenue += ($principalRevenue[$i] + $ServiceRevenue[$i])
        $grossProfit += ($revenue[$i] * $GrossMargin[$i])
        $cogs += ($revenue[$i] - $grossProfit[$i])
        $ebit += ($revenue[$i] * $EbitMargin[$i])
        $cashOpex += ($grossProfit[$i] - $Sbc[$i] - $Da[$i] - $ebit[$i])
        # Only principal home-resale cost creates real-estate inventory; net-fee service cost does not.
        $inventory += (($principalRevenue[$i] * ([decimal]1-$GrossMargin[$i])) * $InventoryDays[$i] / [decimal]365)
        $assetDebt += ($inventory[$i] * $AdvanceRate[$i])
        $otherCa += ($revenue[$i] * [decimal]0.01)
        $ap += ($revenue[$i] * [decimal]0.015)
        $nwc += ($inventory[$i] + $otherCa[$i] - $ap[$i] - $assetDebt[$i])
        $wcInvestment += ($nwc[$i] - $priorNwc)
        $interest += (($assetDebt[$i] * [decimal]0.06) + $parentInterest)
        $pretax += ($ebit[$i] - $interest[$i])
        # The $3.0bn federal NOL makes cash tax nil throughout the explicit forecasts.
        $tax += [decimal]0
        $netIncome += ($pretax[$i] - $tax[$i])
        $ppe += ($priorPpe + $Capex[$i] - $Da[$i])
        $economicOtherAsset += ($priorOtherAsset + $OtherReinvestment[$i])
        $ownerCash += ($netIncome[$i] + $Da[$i] - $Capex[$i] - $wcInvestment[$i] - $OtherReinvestment[$i])
        $ownerCashMargin += ($ownerCash[$i] / $revenue[$i])
        $investedCapital += ($operatingCash + $nwc[$i] + $ppe[$i] + $economicOtherAsset[$i])
        if($ownerCash[$i] -lt [decimal]0) {
            $ownerFunding += (-$ownerCash[$i]); $ownerDistribution += [decimal]0; $cumulativeOwnerFunding += (-$ownerCash[$i])
        } else {
            $ownerFunding += [decimal]0; $ownerDistribution += $ownerCash[$i]; $cumulativeOwnerDistribution += $ownerCash[$i]
        }
        $factor = $factor * ([decimal]1 + $r)
        $discountFactor += $factor
        $pvOwnerCash += ($ownerCash[$i] / $factor)
        $priorNwc=$nwc[$i]; $priorPpe=$ppe[$i]; $priorOtherAsset=$economicOtherAsset[$i]
    }

    # Period 11 at terminal ratios; NOL is assumed exhausted in the perpetuity.
    $rev11=$revenue[9]*([decimal]1+$g)
    $gp11=$rev11*$GrossMargin[9]
    $cogs11=$rev11-$gp11
    $ebit11=$rev11*$EbitMargin[9]
    $daRatio=$Da[9]/$revenue[9]; $capexRatio=$Capex[9]/$revenue[9]
    $da11=$rev11*$daRatio; $capex11=$rev11*$capexRatio
    $principalRev11=$principalRevenue[9]*([decimal]1+$g)
    $inv11=($principalRev11*([decimal]1-$GrossMargin[9]))*$InventoryDays[9]/[decimal]365
    $assetDebt11=$inv11*$AdvanceRate[9]
    $nwc11=$inv11+($rev11*[decimal]0.01)-($rev11*[decimal]0.015)-$assetDebt11
    $wcInv11=$nwc11-$nwc[9]
    $interest11=$assetDebt11*[decimal]0.06+$parentInterest
    $pretax11=$ebit11-$interest11
    if($pretax11 -gt [decimal]0) {$tax11=$pretax11*$taxTerminal} else {$tax11=[decimal]0}
    $ni11=$pretax11-$tax11
    $other11=$OtherReinvestment[9]*([decimal]1+$g)
    $ocf11=$ni11+$da11-$capex11-$wcInv11-$other11
    $tv=$ocf11/($r-$g)
    $pvExplicit=[decimal]0
    for($i=0;$i -lt 10;$i++) {$pvExplicit += $pvOwnerCash[$i]}
    $pvTv=$tv/$discountFactor[9]
    $businessValue=$pvExplicit+$pvTv
    $unfloored=$businessValue+$excessAssets
    if($unfloored -lt [decimal]0) {$equityValue=[decimal]0} else {$equityValue=$unfloored}
    $perShare=$equityValue/$shares

    $nopat10=$ebit[9]*([decimal]1-$taxTerminal)
    $nopat11=$ebit11*([decimal]1-$taxTerminal)
    $terminalReinvestment=($capex11-$da11)+$wcInv11+$other11
    if($nopat11 -ne [decimal]0) {$reinvestmentRate=$terminalReinvestment/$nopat11} else {$reinvestmentRate=[decimal]0}
    if($reinvestmentRate -ne [decimal]0) {$impliedRonic=$g/$reinvestmentRate} else {$impliedRonic=[decimal]0}
    $ic11=$investedCapital[9]+($capex11-$da11)+$wcInv11+$other11
    if(($ic11-$investedCapital[9]) -ne [decimal]0) {$bsRonic=($nopat11-$nopat10)/($ic11-$investedCapital[9])} else {$bsRonic=[decimal]0}

    # Rate sensitivities use identical cash flows and terminal growth.
    $rateValues=@()
    foreach($rr in @([decimal]0.0818,[decimal]0.0918,[decimal]0.1018)) {
        $ff=[decimal]1; $pv=[decimal]0
        for($i=0;$i -lt 10;$i++) {$ff=$ff*([decimal]1+$rr); $pv += $ownerCash[$i]/$ff}
        $pvt=($ocf11/($rr-$g))/$ff
        $val=$pv+$pvt+$excessAssets
        if($val -lt [decimal]0){$val=[decimal]0}
        $rateValues += ($val/$shares)
    }

    # Pre-fade-ratio sensitivity: from the period after FadeBasePeriod, hold that period's
    # GM, EBIT, D&A/revenue, capex/revenue, inventory days, advance rate, and other-reinvestment/revenue.
    $b=$FadeBasePeriod-1
    $sensOcf=@(); $sensFactor=[decimal]1; $sensPv=[decimal]0; $sensPriorNwc=$openingNwc
    for($i=0;$i -lt 10;$i++) {
        if($i -le $b) {$j=$i} else {$j=$b}
        $rev=$revenue[$i]; $gp=$rev*$GrossMargin[$j]; $cg=$rev-$gp; $eb=$rev*$EbitMargin[$j]
        $dr=$Da[$j]/$revenue[$j]; $cr=$Capex[$j]/$revenue[$j]
        $dd=$rev*$dr; $cc=$rev*$cr
        $inv=($principalRevenue[$i]*([decimal]1-$GrossMargin[$j]))*$InventoryDays[$j]/[decimal]365; $ad=$inv*$AdvanceRate[$j]
        $nn=$inv+$rev*[decimal]0.01-$rev*[decimal]0.015-$ad; $wi=$nn-$sensPriorNwc
        $ii=$ad*[decimal]0.06+$parentInterest; $pt=$eb-$ii; $ni=$pt
        $oo=$rev*($OtherReinvestment[$j]/$revenue[$j])
        $oc=$ni+$dd-$cc-$wi-$oo
        $sensOcf += $oc; $sensFactor=$sensFactor*([decimal]1+$r); $sensPv += $oc/$sensFactor; $sensPriorNwc=$nn
    }
    $rev11s=$revenue[9]*([decimal]1+$g); $gp11s=$rev11s*$GrossMargin[$b]; $cg11s=$rev11s-$gp11s
    $eb11s=$rev11s*$EbitMargin[$b]; $d11s=$rev11s*($Da[$b]/$revenue[$b]); $c11s=$rev11s*($Capex[$b]/$revenue[$b])
    $inv11s=(($principalRevenue[9]*([decimal]1+$g))*([decimal]1-$GrossMargin[$b]))*$InventoryDays[$b]/[decimal]365; $ad11s=$inv11s*$AdvanceRate[$b]
    $n11s=$inv11s+$rev11s*[decimal]0.01-$rev11s*[decimal]0.015-$ad11s; $wi11s=$n11s-$sensPriorNwc
    $pt11s=$eb11s-($ad11s*[decimal]0.06+$parentInterest); if($pt11s -gt [decimal]0){$tx11s=$pt11s*$taxTerminal}else{$tx11s=[decimal]0}
    $ni11s=$pt11s-$tx11s; $o11s=$rev11s*($OtherReinvestment[$b]/$revenue[$b])
    $oc11s=$ni11s+$d11s-$c11s-$wi11s-$o11s
    $sensTv=$oc11s/($r-$g); $sensVal=$sensPv+$sensTv/$sensFactor+$excessAssets
    if($sensVal -lt [decimal]0){$sensVal=[decimal]0}; $sensPerShare=$sensVal/$shares

    return [pscustomobject]@{
        Id=$Id;Name=$Name;Probability=$Probability;Dates=$dates;Homes=$Homes;PriceK=$PriceK;PrincipalRevenue=$principalRevenue;
        ServiceRevenue=$serviceRevenueOut;Revenue=$revenue;GrossMargin=$GrossMargin;GrossProfit=$grossProfit;CashOpex=$cashOpex;Sbc=$Sbc;Da=$Da;
        Ebit=$ebit;AssetDebt=$assetDebt;Interest=$interest;Pretax=$pretax;Tax=$tax;NetIncome=$netIncome;Inventory=$inventory;OtherCa=$otherCa;Ap=$ap;
        Nwc=$nwc;WcInvestment=$wcInvestment;Capex=$Capex;OtherReinvestment=$OtherReinvestment;Ppe=$ppe;EconomicOtherAsset=$economicOtherAsset;OwnerCash=$ownerCash;OwnerCashMargin=$ownerCashMargin;
        DiscountFactor=$discountFactor;PvOwnerCash=$pvOwnerCash;InvestedCapital=$investedCapital;OwnerFunding=$ownerFunding;OwnerDistribution=$ownerDistribution;
        CumulativeOwnerFunding=$cumulativeOwnerFunding;CumulativeOwnerDistribution=$cumulativeOwnerDistribution;ContributionMargin=$ContributionMargin;AgedPct=$AgedPct;
        MixPct=$MixPct;ServiceGpPct=$ServiceGpPct;PurchasesPctOfBaseline=$PurchasesPctOfBaseline;IvaPct=$IvaPct;TerminalRevenue=$rev11;
        TerminalNwc=$nwc11;TerminalWcInvestment=$wcInv11;TerminalDa=$da11;TerminalCapex=$capex11;TerminalOther=$other11;TerminalOwnerCash=$ocf11;
        TerminalValue=$tv;PvExplicit=$pvExplicit;PvTerminal=$pvTv;BusinessValue=$businessValue;Unfloored=$unfloored;EquityValue=$equityValue;PerShare=$perShare;
        TerminalReinvestment=$terminalReinvestment;ReinvestmentRate=$reinvestmentRate;ImpliedRonic=$impliedRonic;BsRonic=$bsRonic;RateValues=$rateValues;
        PreFadePerShare=$sensPerShare;PreFadeOwnerCash11=$oc11s;FadeBasePeriod=$FadeBasePeriod
    }
}

$zeroOther=@(0,0,0,0,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}

$o1=Model-Outcome -Id 'O1' -Name 'Integrated Scale' -Probability (D '0.25') `
 -Homes @(13000,15000,17000,19000,20500,21500,22500,23000,23500,24000) -PriceK @(365,372,379,386,393,401,409,417,425,434) `
 -ServiceRevenue @(100,150,220,300,380,450,520,580,640,700) -GrossMargin @(0.085,0.09,0.095,0.098,0.10,0.096,0.092,0.089,0.086,0.084) `
 -EbitMargin @(-0.04,-0.005,0.01,0.038,0.043,0.042,0.039,0.035,0.031,0.027) -Sbc @(300,230,170,130,125,130,135,140,145,150) `
 -Da @(25,24,25,27,30,32,34,35,36,37) -Capex @(20,24,28,32,36,38,40,42,43,44) `
 -InventoryDays @(150,130,115,105,100,98,96,94,92,90) -AdvanceRate @(0.90,0.90,0.88,0.86,0.84,0.82,0.80,0.78,0.76,0.75) `
 -ContributionMargin @(0.045,0.052,0.057,0.061,0.064,0.061,0.058,0.056,0.054,0.052) -AgedPct @(0.18,0.15,0.12,0.10,0.10,0.11,0.12,0.13,0.14,0.15) `
 -MixPct @(0.20,0.25,0.30,0.35,0.40,0.42,0.44,0.45,0.46,0.47) -ServiceGpPct @(0.05,0.07,0.09,0.11,0.13,0.15,0.17,0.18,0.19,0.20) `
 -PurchasesPctOfBaseline @(1.00,1.10,1.20,1.25,1.30,1.32,1.35,1.36,1.38,1.40) -IvaPct @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02) `
 -OtherReinvestment @(0,0,0,0,0,8,16,24,28,32) -FadeBasePeriod 5

$o2=Model-Outcome -Id 'O2' -Name 'Durable Niche' -Probability (D '0.34') `
 -Homes @(11000,11500,11800,12000,12200,12400,12600,12800,13000,13200) -PriceK @(360,367,374,381,389,397,405,413,421,429) `
 -ServiceRevenue @(50,60,70,80,90,100,110,120,135,150) -GrossMargin @(0.082,0.085,0.087,0.088,0.088,0.086,0.084,0.083,0.082,0.082) `
 -EbitMargin @(-0.06,-0.012,0.002,0.008,0.012,0.011,0.010,0.009,0.008,0.008) -Sbc @(300,230,160,120,105,100,100,100,105,110) `
 -Da @(24,23,23,24,25,26,27,28,29,30) -Capex @(18,20,22,24,25,27,28,29,30,31) `
 -InventoryDays @(150,140,130,125,120,118,116,114,112,110) -AdvanceRate @(0.90,0.90,0.89,0.88,0.87,0.86,0.85,0.84,0.83,0.82) `
 -ContributionMargin @(0.042,0.044,0.046,0.047,0.047,0.046,0.045,0.044,0.043,0.042) -AgedPct @(0.18,0.17,0.16,0.15,0.15,0.16,0.17,0.18,0.19,0.20) `
 -MixPct @(0.15,0.17,0.19,0.21,0.23,0.24,0.25,0.25,0.25,0.25) -ServiceGpPct @(0.03,0.04,0.05,0.06,0.07,0.08,0.09,0.10,0.11,0.12) `
 -PurchasesPctOfBaseline @(0.90,0.95,1.00,1.02,1.04,1.05,1.06,1.07,1.08,1.09) -IvaPct @(0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03) `
 -OtherReinvestment @(0,0,0,0,0,1.7,1.7,1.7,1.7,1.7) -FadeBasePeriod 5

$o3=Model-Outcome -Id 'O3' -Name 'Services Retreat' -Probability (D '0.13') `
 -Homes @(9000,6500,4000,2000,800,300,100,0,0,0) -PriceK @(350,356,362,368,374,380,386,394,402,410) `
 -ServiceRevenue @(150,250,400,600,800,950,1050,1150,1250,1350) -GrossMargin @(0.09,0.10,0.12,0.18,0.35,0.55,0.65,0.68,0.70,0.70) `
 -EbitMargin @(-0.12,-0.10,-0.05,-0.01,0.02,0.03,0.04,0.04,0.04,0.04) -Sbc @(280,220,150,100,80,70,70,70,75,80) `
 -Da @(20,19,18,17,16,15,15,15,15,15) -Capex @(15,15,15,15,15,15,15,15,15,15) `
 -InventoryDays @(100,80,50,30,20,15,10,0,0,0) -AdvanceRate @(0.90,0.88,0.85,0.80,0.75,0.70,0.60,0,0,0) `
 -ContributionMargin @(0.035,0.040,0.042,0.043,0.044,0.045,0.045,0,0,0) -AgedPct @(0.18,0.17,0.15,0.12,0.10,0.08,0.05,0,0,0) `
 -MixPct @(0.25,0.40,0.55,0.70,0.85,0.93,0.97,1.00,1.00,1.00) -ServiceGpPct @(0.30,0.45,0.60,0.75,0.90,0.95,0.98,1.00,1.00,1.00) `
 -PurchasesPctOfBaseline @(0.75,0.55,0.40,0.25,0.12,0.05,0.02,0,0,0) -IvaPct @(0.03,0.03,0.03,0.03,0.03,0.03,0.03,0,0,0) `
 -OtherReinvestment @(40,35,30,25,20,15,10,10,10,10) -FadeBasePeriod 8

$o4=Model-Outcome -Id 'O4' -Name 'Inventory Reset' -Probability (D '0.22') `
 -Homes @(12000,8500,6500,7000,7500,8000,8500,9000,9500,10000) -PriceK @(330,340,348,356,364,372,380,388,396,404) `
 -ServiceRevenue @(40,45,50,55,60,65,70,80,90,100) -GrossMargin @(0.04,0.06,0.075,0.08,0.083,0.085,0.084,0.083,0.082,0.081) `
 -EbitMargin @(-0.11,-0.06,-0.02,0,0.008,0.010,0.010,0.009,0.008,0.008) -Sbc @(250,180,120,100,90,90,90,95,100,105) `
 -Da @(24,22,20,20,21,22,23,24,25,26) -Capex @(15,15,16,18,20,22,23,24,25,27) `
 -InventoryDays @(80,70,85,100,105,105,104,103,102,100) -AdvanceRate @(0.80,0.82,0.84,0.85,0.86,0.86,0.85,0.84,0.83,0.82) `
 -ContributionMargin @(-0.03,0.005,0.025,0.035,0.042,0.045,0.045,0.044,0.043,0.042) -AgedPct @(0.45,0.35,0.25,0.20,0.18,0.17,0.17,0.18,0.19,0.20) `
 -MixPct @(0.12,0.14,0.16,0.18,0.20,0.22,0.23,0.24,0.25,0.25) -ServiceGpPct @(0.02,0.03,0.04,0.05,0.06,0.07,0.08,0.09,0.10,0.11) `
 -PurchasesPctOfBaseline @(0.40,0.45,0.60,0.70,0.80,0.88,0.93,0.97,1.00,1.02) -IvaPct @(0.15,0.08,0.05,0.04,0.03,0.03,0.03,0.03,0.03,0.03) `
 -OtherReinvestment @(50,30,15,5,0,1.3,1.3,1.3,1.3,1.3) -FadeBasePeriod 6

$outcomes=@($o1,$o2,$o3,$o4)

"KNOWN TEST: 100 discounted two years at 9.18% = $(F2 ((D '100')/((D '1.0918')*(D '1.0918'))))"
foreach($o in $outcomes) {
    "`n### $($o.Id) $($o.Name)"
    "|End date|Homes|Price `$000|Principal rev|Services rev|Revenue|Gross %|Cash opex|SBC|D&A|EBIT|Interest|Pre-tax|Tax|Net income|"
    "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    for($i=0;$i -lt 10;$i++) {
        "|$($o.Dates[$i])|$(F1 $o.Homes[$i])|$(F1 $o.PriceK[$i])|$(F1 $o.PrincipalRevenue[$i])|$(F1 $o.ServiceRevenue[$i])|$(F1 $o.Revenue[$i])|$(FP $o.GrossMargin[$i])|$(F1 $o.CashOpex[$i])|$(F1 $o.Sbc[$i])|$(F1 $o.Da[$i])|$(F1 $o.Ebit[$i])|$(F1 $o.Interest[$i])|$(F1 $o.Pretax[$i])|$(F1 $o.Tax[$i])|$(F1 $o.NetIncome[$i])|"
    }
    "`n|End date|Net income|+ D&A|- capex|- WC investment|- other reinvestment|Owner cash|OCF margin|PV OCF|"
    "|---|---:|---:|---:|---:|---:|---:|---:|---:|"
    for($i=0;$i -lt 10;$i++) {
        "|$($o.Dates[$i])|$(F1 $o.NetIncome[$i])|$(F1 $o.Da[$i])|$(F1 $o.Capex[$i])|$(F1 $o.WcInvestment[$i])|$(F1 $o.OtherReinvestment[$i])|$(F1 $o.OwnerCash[$i])|$(FP $o.OwnerCashMargin[$i])|$(F1 $o.PvOwnerCash[$i])|"
    }
    "`n|End date|Op cash|Inventory|Other CA|AP|Asset debt|Parent debt|NWC|PP&E|Economic other asset|Invested capital|Owner funding|Distribution|"
    "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    for($i=0;$i -lt 10;$i++) {
        "|$($o.Dates[$i])|500.0|$(F1 $o.Inventory[$i])|$(F1 $o.OtherCa[$i])|$(F1 $o.Ap[$i])|$(F1 $o.AssetDebt[$i])|712.0|$(F1 $o.Nwc[$i])|$(F1 $o.Ppe[$i])|$(F1 $o.EconomicOtherAsset[$i])|$(F1 $o.InvestedCapital[$i])|$(F1 $o.OwnerFunding[$i])|$(F1 $o.OwnerDistribution[$i])|"
    }
    "`nValuation: explicit PV $(F1 $o.PvExplicit); P10 TV $(F1 $o.TerminalValue); PV TV $(F1 $o.PvTerminal); operating value $(F1 $o.BusinessValue); excess assets 700.5; unfloored equity $(F1 $o.Unfloored); per share $(F2 $o.PerShare)."
    "Terminal: P11 revenue $(F1 $o.TerminalRevenue); D&A $(F1 $o.TerminalDa); capex $(F1 $o.TerminalCapex); WC investment $(F1 $o.TerminalWcInvestment); other reinvestment $(F1 $o.TerminalOther); OCF $(F1 $o.TerminalOwnerCash); reinvestment $(F1 $o.TerminalReinvestment); reinvestment rate $(FP $o.ReinvestmentRate); RONIC $(FP $o.ImpliedRonic); BS RONIC $(FP $o.BsRonic)."
    "Rate sensitivity per share 8.18%/9.18%/10.18%: $(F2 $o.RateValues[0]) / $(F2 $o.RateValues[1]) / $(F2 $o.RateValues[2]); pre-fade-ratios per share $(F2 $o.PreFadePerShare)."
    "`nPartition tests (thresholds: O6 liquidation flag=1; O5 formal-impairment flag=1; O4 reset flag plus purchases <=50%, or IVA >=10% and CM <=0%/aged >=40%; O3 service GP >50% and inventory/resale <=10% at two consecutive ends; O1 homes >=11,791, CM >=5%, aged <=20%, OCF >=1.5%, mix >=30% at two consecutive ends by P5, then positive OCF in >=3 of P6-P10 and P10):"
    "|End|O6 flag/pass|O5 flag/pass|Reset flag|Purch/base|IVA|CM|Aged|O4 pass|Service GP|Inv/resale|O3 pass|Homes|OCF|Mix|O1 gate|O1 durability|"
    "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    $priorRawO3=$false; $priorRawO1=$false; $positiveLate=0; $gateReached=$false
    for($i=0;$i -lt 10;$i++) {
        $resetFlag=0; if($o.Id -eq 'O4' -and $i -eq 0){$resetFlag=1}
        $o4pass=0
        if((($resetFlag -eq 1) -and ($o.PurchasesPctOfBaseline[$i] -le [decimal]0.50)) -or (($o.IvaPct[$i] -ge [decimal]0.10) -and (($o.ContributionMargin[$i] -le [decimal]0) -or ($o.AgedPct[$i] -ge [decimal]0.40)))) {$o4pass=1}
        if($o.PrincipalRevenue[$i] -gt [decimal]0){$invRatio=$o.Inventory[$i]/$o.PrincipalRevenue[$i]}else{$invRatio=[decimal]0}
        $rawO3=(($o.ServiceGpPct[$i] -gt [decimal]0.50) -and ($invRatio -le [decimal]0.10))
        $o3pass=0; if($rawO3 -and $priorRawO3){$o3pass=1}
        $rawO1=(($o.Homes[$i] -ge [decimal]11791) -and ($o.ContributionMargin[$i] -ge [decimal]0.05) -and ($o.AgedPct[$i] -le [decimal]0.20) -and ($o.OwnerCashMargin[$i] -ge [decimal]0.015) -and ($o.MixPct[$i] -ge [decimal]0.30))
        $o1gate=0; if($i -le 4 -and $rawO1 -and $priorRawO1){$o1gate=1;$gateReached=$true}
        if($i -ge 5 -and $o.OwnerCash[$i] -gt [decimal]0){$positiveLate++}
        $dur=0; if($i -eq 9 -and $gateReached -and $positiveLate -ge 3 -and $o.OwnerCash[9] -gt [decimal]0){$dur=1}
        "|$($o.Dates[$i])|0/0|0/0|$resetFlag|$(FP $o.PurchasesPctOfBaseline[$i])|$(FP $o.IvaPct[$i])|$(FP $o.ContributionMargin[$i])|$(FP $o.AgedPct[$i])|$o4pass|$(FP $o.ServiceGpPct[$i])|$(FP $invRatio)|$o3pass|$(F1 $o.Homes[$i])|$(FP $o.OwnerCashMargin[$i])|$(FP $o.MixPct[$i])|$o1gate|$dur|"
        $priorRawO3=$rawO3; $priorRawO1=$rawO1
    }
}

# Distress waterfalls, calculated independently from continuing-business DCFs.
$pfCash = (D '896') + (D '650') - (D '158') - (D '52.5') - (D '135')
$liqInventory = (D '1845') * (D '0.80')
$liqOtherAssets = ((D '13')+(D '30')+(D '24')+(D '10')+(D '3')+(D '74'))*(D '0.25')
$liqGross = $pfCash + (D '66') + $liqInventory + $liqOtherAssets
$liqClaims = (D '1762') + (D '712') + (D '78') + (D '3') + (D '8') + (D '150')
$liqRecovery = $liqGross-$liqClaims
$liqPreEvent = D '-100'
$liqUnfloored = $liqPreEvent/(D '1.0918') + $liqRecovery/(D '1.0918')
if($liqUnfloored -lt 0){$liqFloored=0}else{$liqFloored=$liqUnfloored}

$reorgPre1=D '-300'; $reorgPre2=D '-150'; $reorgRecovery=0
$reorgUnfloored=$reorgPre1/(D '1.0918')+$reorgPre2/((D '1.0918')*(D '1.0918'))+$reorgRecovery/((D '1.0918')*(D '1.0918'))
if($reorgUnfloored -lt 0){$reorgFloored=0}else{$reorgFloored=$reorgUnfloored}

"`n### Distress mechanisms"
"Liquidation: pro-forma unrestricted cash $(F1 $pfCash); inventory proceeds $(F1 $liqInventory); restricted cash 66.0; other-asset proceeds $(F1 $liqOtherAssets); gross $(F1 $liqGross); claims/costs $(F1 $liqClaims); common recovery $(F1 $liqRecovery); pre-event OCF -100.0; unfloored PV $(F1 $liqUnfloored); floored per share $(F2 ($liqFloored/$shares))."
"Restructuring: P1/P2 pre-event OCF -300.0/-150.0; common recovery 0.0; unfloored PV $(F1 $reorgUnfloored); floored per share $(F2 ($reorgFloored/$shares))."

$scenario = $o1.PerShare*(D '0.25') + $o2.PerShare*(D '0.34') + $o3.PerShare*(D '0.13') + $o4.PerShare*(D '0.22')
"`nScenario value per share = $(F2 $scenario)"
"Probability sum = $((D '0.25')+(D '0.34')+(D '0.13')+(D '0.22')+(D '0.04')+(D '0.02'))"
