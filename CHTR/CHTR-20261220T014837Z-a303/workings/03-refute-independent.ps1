param([switch]$Save,[switch]$GuidedCapex)
$ErrorActionPreference = 'Stop'

# USD billions, millions of accounts and USD per account per month.
# Source anchors: Charter Q3 2026 earnings pro forma addendum, Q2 pro forma trending,
# Q3 debt schedules and the domestic consumer fiber and telecom comparables.
$Rate=0.096
$Growth=0.02
$Shares=0.164814320
$Preferred=0.4125
$PreferredShare=0.012567840/0.177382160
$DebtShare=109.091/138.911
$OpeningDebt=108.278
$OpeningDebtCoupon=0.05337
$Refinancing=@(2.305,6.516,7.183,16.588,9.383,6.537,6.117,6.001,3.9,2.441)
$KnotYears=@(0,1,3,5,8,10)
$ReferenceRevenue=@(7.097,1.158,3.609,0.366,1.090,0.762,0.839,0.487,1.097)
$PriorQuarter=@(7.277,1.008,3.848,0.376,1.074,0.748,0.913,0.458,1.042)
$QuarterWeights=@(.250,.260,.252,.248,.249,.255,.256,.282,.274)
# Independent Q4 run rate: no seasonal acceleration in fixed, mobile up on line growth,
# headline ads rise on elections, and devices peak in the holiday quarter.
$QuarterChanges=@(-.007,.048,-.026,-.034,-.002,.017,.012,.195,.067)
$QuarterStart=for($i=0;$i -lt 9;$i++){ $ReferenceRevenue[$i]*(1+$QuarterChanges[$i]) }
$Q4Sales=($QuarterStart | Measure-Object -Sum).Sum
$Q4Capex=13.0-9.924+0.10
$QuarterShare=12.0/92.0
$BaseWC=-6.162
$CombinedSalesBase=49.720+$Q4Sales
$CapexBenchmarks=@{A=@(10.98,9.55,9.47);B=@(11.00,10.20,10.35);C=@(10.72,9.24,8.96);D=@(11.00,9.90,9.70);E=@(10.90,9.45,9.35)}
$Initial=@{
    Legacy=27.15; Cox=5.035; Mobile=13.452; Video=13.635; Voice=4.89; SMB=2.208
    FixedYield=73.4; MobileYield=29.4; VideoYield=95.3; SMBYield=164.5
    EnterpriseIndex=1.0; CoxIndex=1.0; Passings=70.706
}
$Plans=[ordered]@{
    A=@{ Fixed=@(31.80,30.50,30.25,30.65,31.00); Cox=@(4.90,4.61,4.64,4.73,4.84); Yield=@(72,73,76,80,83);
         Mobile=@(15.1,18.2,21.2,24.5,26.0); MobileYield=@(29.6,30.8,32,34,35);
         Video=@(12.9,11.6,10.15,8.40,7.40); SMB=@(2.18,2.15,2.16,2.21,2.25);
         Enterprise=@(1.015,1.075,1.14,1.24,1.31); CoxBiz=@(1.00,1.03,1.09,1.17,1.22);
         Savings=@(.55,1.38,1.66,1.82,1.95); Transition=@(.49,.20,.07,.03,.03);
         Passings=@(72,74.5,76.5,79.0,80.0); Refi=.065; Limit=@(3.95,3.71,3.60,3.60,3.60); R=.105; MobileCost=@(15.1,14.9,15,15.2,15.4);
         Build=@(2.92,1.76,1.84,2.52,3.05); Extensions=@(2.78,2.05,2.05,2.40,2.60); Ads=1.0}
    B=@{ Fixed=@(32.55,34.1,36.0,38.3,39.0); Cox=@(5.20,5.57,5.90,6.40,6.52); Yield=@(72.5,74.8,77.6,82,85);
         Mobile=@(15.75,20.0,24.0,29.1,31.0); MobileYield=@(29.6,30.3,31.5,33.0,34.0);
         Video=@(13.17,12.40,11.72,10.50,9.80); SMB=@(2.21,2.24,2.32,2.38,2.43);
         Enterprise=@(1.02,1.10,1.20,1.35,1.43); CoxBiz=@(1.02,1.11,1.20,1.37,1.46);
         Savings=@(.95,2.43,2.72,2.90,3.05); Transition=@(.46,.12,.05,.03,.03);
         Passings=@(72.2,74.8,77,80.5,82); Refi=.0625; Limit=@(3.85,3.60,3.50,3.50,3.50); R=.115; MobileCost=@(15,14.55,14.40,14.50,14.60);
         Build=@(2.99,1.91,1.91,2.64,3.21); Extensions=@(2.83,2.45,2.59,2.73,2.88); Ads=1.15}
    C=@{ Fixed=@(30.8,28.2,25.90,23.90,23.85); Cox=@(4.80,4.28,3.89,3.57,3.60); Yield=@(69.6,65.3,64,65.5,68.2);
         Mobile=@(14.6,17.1,19.0,20.1,20.8); MobileYield=@(29.0,28.8,29,29.65,30.4);
         Video=@(12.67,10.77,9.05,6.84,5.80); SMB=@(2.13,1.99,1.86,1.71,1.68);
         Enterprise=@(1.008,1.042,1.08,1.12,1.16); CoxBiz=@(.985,.963,.97,.99,1.02);
         Savings=@(.54,1.76,3.18,4.87,5.55); Transition=@(.62,.25,.15,.05,.05);
         Passings=@(71.9,73.3,73.9,74.3,74.5); Refi=.079; Limit=@(4.40,4.70,4.72,4.70,4.66); R=.096; MobileCost=@(15.6,15.9,15.9,15.8,15.9);
         Build=@(2.90,1.72,1.55,2.29,3.12); Extensions=@(2.31,1.54,1.28,1.39,1.48); Ads=.9}
    D=@{ Fixed=@(30.9,29.35,29.0,29.2,29.4); Cox=@(4.55,3.86,3.60,3.50,3.48); Yield=@(72,72.1,74.2,78.4,81.0);
         Mobile=@(14.9,17.25,19.65,22.6,24); MobileYield=@(29.4,30.4,31.4,33,34);
         Video=@(12.7,11.1,9.75,7.95,7.0); SMB=@(2.17,2.12,2.13,2.15,2.17);
         Enterprise=@(1.015,1.062,1.12,1.198,1.25); CoxBiz=@(.975,.94,.96,1.00,1.07);
         Savings=@(.30,.64,1.13,1.46,1.64); Transition=@(.90,.76,.25,.06,.04);
         Passings=@(72,73.9,75.4,77.5,78.7); Refi=.073; Limit=@(4.10,4.16,4.08,3.96,3.89); R=.105; MobileCost=@(15.7,15.4,15.3,15.4,15.4);
         Build=@(2.91,1.81,1.78,2.35,2.91); Extensions=@(2.64,1.99,1.98,2.13,2.30); Ads=.98}
    E=@{ Fixed=@(31.35,30.38,30.21,30.25,30.4); Cox=@(4.85,4.56,4.51,4.56,4.64); Yield=@(72.1,72.5,75.5,79.4,82.4);
         Mobile=@(14.55,15.80,17.60,20.8,23.0); MobileYield=@(29.35,29.5,31,32.8,33.9);
         Video=@(12.81,11.3,10.04,8.31,7.45); SMB=@(2.18,2.15,2.15,2.18,2.2);
         Enterprise=@(1.02,1.07,1.135,1.23,1.29); CoxBiz=@(1.0,1.03,1.075,1.15,1.22);
         Savings=@(.55,1.41,1.63,1.77,1.88); Transition=@(.52,.23,.10,.05,.04);
         Passings=@(72,74.2,76.0,78.6,79.8); Refi=.071; Limit=@(4.02,4.02,3.92,3.82,3.77); R=.105; MobileCost=@(16.4,19.0,18.2,17.3,16.9);
         Build=@(2.90,1.74,1.82,2.45,2.98); Extensions=@(2.65,1.98,2.01,2.22,2.41); Ads=.98}
}
function Interpolate($Values,[int]$Period) {
    for($i=2;$i -lt $KnotYears.Count;$i++) {
        if($Period -le $KnotYears[$i]){
            $fraction=($Period-$KnotYears[$i-1])/($KnotYears[$i]-$KnotYears[$i-1])
            return $Values[$i-2]+$fraction*($Values[$i-1]-$Values[$i-2])
        }
    }
}
$independent=[ordered]@{}
foreach($id in $Plans.Keys) {
    $plan=$Plans[$id]
    $oldFixed=$Initial.Legacy+$Initial.Cox
    $oldCox=$Initial.Cox
    $oldMobile=$Initial.Mobile
    $oldVideo=$Initial.Video
    $oldSMB=$Initial.SMB
    $oldVoice=$Initial.Voice
    $oldPassings=$Initial.Passings
    $prior=$QuarterStart
    $netWC=$BaseWC
    $debt=$OpeningDebt
    $fullInterest=$debt*$OpeningDebtCoupon
    $priorCapex=$Q4Capex
    $values=[Collections.Generic.List[object]]::new()
    $taxPools=.24
    $finiteAssets=5.90
    $priorSales=$CombinedSalesBase
    $priorCapexRun=12.0
    for($y=1;$y -le 10;$y++){
        $x=@{}
        foreach($driver in $plan.Keys){
            if($plan[$driver] -is [array]){$x[$driver]=Interpolate $plan[$driver] $y}
        }
        $avgFixed=($x.Fixed+$oldFixed)/2
        $avgCox=($x.Cox+$oldCox)/2
        $avgMobile=($x.Mobile+$oldMobile)/2
        $avgVideo=($x.Video+$oldVideo)/2
        $avgSMB=($x.SMB+$oldSMB)/2
        $avgPassings=($x.Passings+$oldPassings)/2
        $nextVoice=$oldVoice*0.885
        $avgVoice=($nextVoice+$oldVoice)/2
        $infl=[math]::Pow(1.02,$y)
        $apps=$avgVideo*(7.5+.31*[math]::Min(7,$y))*.012
        $videoGross=$avgVideo*(95.1+0.65*$y)*.012
        $handsets=$avgMobile*.377*561*[math]::Pow(1.009,$y)/1000
        $political=if($y -ge 8){.23}elseif($y%2 -eq 0){.34}else{.035}
        $ads=(1.13*[math]::Pow($avgVideo/$Initial.Video,.77)*[math]::Pow(1.01,$y)+
            .475*$plan.Ads*[math]::Pow(1.10,[math]::Min(5,$y))*[math]::Pow(1.045,[math]::Max(0,$y-5)))
        if($y -eq 3){$ads*=.9075}
        $businessShock=if($y -eq 3){.985}else{1.0}
        $calendar=@(
            (.012*($avgFixed*$x.Yield+$avgCox*2.25)), (.012*$avgMobile*$x.MobileYield), ($videoGross-$apps),
            (.012*$avgVoice*25.3*[math]::Pow(1.017,$y)), (.012*$avgSMB*164.5*$infl*$businessShock),
            (3.048*$x.Enterprise*[math]::Pow(1.016,$y)*$businessShock), (3.356*$x.CoxBiz*[math]::Pow(1.014,$y)),
            ($ads+$political), ($handsets+1.14*[math]::Pow(1.015,$y))
        )
        $nextQuarter=for($i=0;$i -lt 9;$i++){$calendar[$i]*$QuarterWeights[$i]}
        $revenue=0.0
        for($i=0;$i -lt 9;$i++){$revenue+=$calendar[$i]+$QuarterShare*($prior[$i]-$nextQuarter[$i])}
        $prior=$nextQuarter
        $customerRatio=($avgFixed+$avgSMB)/34.4
        $activity=($avgFixed+.32*$avgMobile+.20*$avgVideo+$avgSMB)/41.2
        $plantRatio=$avgPassings/70.706
        $program=$avgVideo*67.4*.012*[math]::Pow(1.031,$y)*(1-(.0105*$y))-$apps
        $direct=$avgMobile*.012*$x.MobileCost+$handsets*.920+($ads+$political)*.38+
            ($calendar[4]+$calendar[5]+$calendar[6])*.158+1.02*$infl+.083*$handsets/2.8
        $field=6.68*$infl*(.79*$plantRatio+.21*$activity)
        if($id -eq 'B'){$field+=.125*$y}
        $care=3.528*$infl*(.40+.60*$activity)
        $marketing=4.512*$infl*(.44+.56*$customerRatio)+.08
        $overhead=6.152*$infl*(.77+.23*$revenue/$CombinedSalesBase)+.22*$infl
        $sbc=.708*$infl
        $cashExpense=$program+$direct+$field+$care+$marketing+$overhead+$x.Transition-$x.Savings
        $capexRaw=2.74*$activity*[math]::Pow(1.013,$y)+1.62*$plantRatio*[math]::Pow(1.013,$y)+
            2.12*(.70+.30*$activity)*[math]::Pow(1.015,$y)+$x.Build+$x.Extensions
        if($GuidedCapex -and $y -le 3){
            $capexRaw=[math]::Min($capexRaw,$CapexBenchmarks[$id][$y-1]+0.18*$x.Transition)
        }
        if($y -eq 3){$capexRaw-=.16}
        $capex=$capexRaw+$QuarterShare*($priorCapex-.26*$capexRaw)
        $priorCapex=.26*$capexRaw
        $depr=10.6*(.70+.30*$plantRatio)*(.90+.10*$activity)*[math]::Pow(1.004,$y)+.12*($priorCapexRun-12)
        $priorCapexRun=$capexRaw
        $amort=[math]::Min($finiteAssets,[math]::Max(0.0,.895-.064*($y-1)))
        $finiteAssets-=$amort
        $da=$depr+$amort
        $ebit=$revenue-$cashExpense-$sbc-$da
        $bookTax=.25*[math]::Max(0.0,$ebit-$fullInterest)
        $taxCredit=[math]::Min(.075,[math]::Min($taxPools,$bookTax))
        $taxPools-=$taxCredit
        $cashTax=$bookTax-$taxCredit-[math]::Max(-.16,[math]::Min(.64,.15*($capex-$depr)))*[math]::Min(1.0,(11-$y)/4.0)
        $wc=-7.814*$revenue/$CombinedSalesBase+1.047*$handsets/2.8+.60
        if($y -eq 3){$wc+=.15}
        $wcInvest=$wc-$netWC
        $netWC=$wc
        $other=.12*$revenue/$CombinedSalesBase+$cashTax-$bookTax
        $investment=$capex-$da+$wcInvest+$other
        $lenderProfit=$ebit+$da+$sbc+$x.Transition
        $netBorrow=[math]::Max(-$Refinancing[$y-1],[math]::Min($DebtShare*$investment,$lenderProfit*$x.Limit+.60-$debt))
        $basicNetIncome=$ebit-$fullInterest-$bookTax
        $netIncome=$basicNetIncome-$Preferred
        $flow=$netIncome-$investment+$netBorrow
        $newInterest=$plan.Refi
        if($y -in 3,4){$newInterest+=.008}
        $fullInterest=$fullInterest-$Refinancing[$y-1]*$OpeningDebtCoupon+($Refinancing[$y-1]+$netBorrow)*$newInterest
        $debt+=$netBorrow
        $values.Add([pscustomobject]@{Year=$y; Revenue=$revenue; EBIT=$ebit; DA=$da; Capex=$capex; WC=$wcInvest; NetI=$investment
            Interest=$fullInterest; Debt=$debt; NI=$netIncome; Flow=$flow; Borrow=$netBorrow; Growth=$revenue/$priorSales-1})
        $oldFixed=$x.Fixed; $oldCox=$x.Cox; $oldMobile=$x.Mobile; $oldVideo=$x.Video; $oldSMB=$x.SMB
        $oldPassings=$x.Passings; $oldVoice=$nextVoice; $priorSales=$revenue
    }
    $last=$values[-1]
    $termEbit=$last.EBIT*(1+$Growth)
    $termInvestment=$Growth/$plan.R*.75*$termEbit
    $termDebt=$DebtShare*$termInvestment
    # Separate the fixed share of interest from the share growing with the debt additions.
    $growingInterest=$last.Interest/$last.Debt*$termDebt/$Growth
    $fixedInterest=$last.Interest-$growingInterest
    $termGrowing=.75*($termEbit-$growingInterest)-$termInvestment+$termDebt
    $termFixed=-.75*$fixedInterest
    $pvGrowing=$termGrowing/($Rate-$Growth)/[math]::Pow(1+$Rate,10)
    $pvFixed=$termFixed/$Rate/[math]::Pow(1+$Rate,10)
    $paid=0.0
    $totalPV=$pvGrowing+$pvFixed
    foreach($row in $values) { $totalPV+=($row.Flow+$Preferred)/[math]::Pow(1+$Rate,$row.Year) }
    $bestClaim=$Preferred/$Rate
    for($y=0;$y -le 50;$y++) {
        $factor=[math]::Pow(1+$Rate,$y)
        if($y -le 10) {
            if($y -gt 0){$paid+=($values[$y-1].Flow+$Preferred)/$factor}
            $remainder=$totalPV-$paid
        } else {
            $remainder=$pvGrowing*[math]::Pow((1+$Growth)/(1+$Rate),$y-10)+$pvFixed/[math]::Pow(1+$Rate,$y-10)
        }
        $claim=$Preferred/$Rate*(1-1/$factor)+$PreferredShare*$remainder
        $bestClaim=[math]::Max($bestClaim,$claim)
        if($y -ge 5 -and $remainder*$factor/.177382160 -ge 1.30*477.41) {break}
    }
    $raw=($totalPV-$bestClaim)/$Shares
    $independent[$id]=[pscustomobject]@{ID=$id; Raw=$raw; Value=[math]::Max(0.0,$raw); Rows=$values
        P1=$values[0].Revenue; P1Capex=$values[0].Capex; P1Margin=$values[0].EBIT/$values[0].Revenue
        P5=$values[4].Revenue; P10=$last.Revenue; P10Margin=$last.EBIT/$last.Revenue; P10Debt=$debt}
}
$distressedEbitda=19.1
$strengthMultiple=5.10
$rawRecovery=($distressedEbitda*$strengthMultiple+.6-2.5-105.0-6.0)/$Shares/[math]::Pow(1+$Rate,4)
$independent.F=[pscustomobject]@{ID='F'; Raw=$rawRecovery; Value=[math]::Max(0.0,$rawRecovery); Rows=@()}
'Independent Q4 sales {0:F3}, Q4 capex {1:F3}, Q3 annualized {2:F3}.' -f $Q4Sales,$Q4Capex,(4*($ReferenceRevenue|Measure-Object -Sum).Sum)
$independent.Values | Format-Table ID,Value,Raw,P1,P1Capex,P1Margin,P5,P10,P10Margin,P10Debt -AutoSize | Out-String -Width 200
if($Save){
    $text=[Collections.Generic.List[string]]::new()
    $text.Add('| ID | P | Revenue | EBIT | Capex | D&A | Net investment | Borrowing | Common NI | Owner flow | End debt |')
    $text.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach($id in 'A','B','C','D','E'){
        foreach($a in $independent[$id].Rows){
            $text.Add(('| {0} | {1} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} |' -f
                $id,$a.Year,$a.Revenue,$a.EBIT,$a.Capex,$a.DA,$a.NetI,$a.Borrow,$a.NI,$a.Flow,$a.Debt))
        }
    }
    $name=if($GuidedCapex){'03-refute-independent-guided.md'}else{'03-refute-independent.md'}
    Set-Content -LiteralPath (Join-Path $PSScriptRoot $name) -Encoding UTF8 -Value $text
}
