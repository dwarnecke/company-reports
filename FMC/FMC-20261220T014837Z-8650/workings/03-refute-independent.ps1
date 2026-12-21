# Independent driver-based FMC cross-check. No model schedules are inputs.
$ErrorActionPreference = 'Stop'

# Quarterly filed and release anchors in USDm, Dec. 19, 2026 date.
$startingRevenue = 1709.7 + 639.0 + 1090.0
$startingCash = 735.8
$debtBook = 4177.7
$debtAtCutoff = $debtBook + 43.7 + 1.3 + 0.1
$priorEarnings = @{Q3Sales=105.9; Q3AdjustedEbitda=-558.6; ResetRevenue=639; ResetEbitda=671.6}
$guide = @{Q4Sales=1090.0; Q4Ebitda=220.0; Q4DandA=42.0; Q4EPS=.63; Q4CashCosts=11.0; NineMonthFCF=-288.9; FiscalMidFCF=-250.0}
$existingTradeCapital = 1723.1 + 1326.5 - 723.9 - 67.8 - 811.9 - 51.6
$cashForecast = $startingCash + ($guide.FiscalMidFCF-$guide.NineMonthFCF-$guide.Q4CashCosts)*80/92 - 12.6
$cashAvailable = $cashForecast - 486.1 - 200.0
$discount = .0498 + .0462
$g = .0225
$shares = 156.0
$L = $debtBook / ($debtBook + 9.5)
$priceCovenantCashThreshold = 150.0
$eligibleCash = 500.0
$advance = 200.0
$guidePeriodOne = @{Q4Days=12.0/92.0; FY27SalesShare=.30; FY27CostsShare=.27}
$initial = @(($startingRevenue-670-360-310),670,360,310)
$case = @{
 A=@{
   LegacyPrice=@(-.04,0,.005,.01,.012,.012,.012,.012,.012,.012)
   LegacyVolume=@(.022,.023,.022,.012,.013,.010,.010,.010,.010,.010)
   RynPrice=@(-.11,-.07,-.04,-.035,-.03,-.025,-.02,-.01,0,.005)
   CyPrice=@(-.09,-.055,-.045,-.035,-.03,-.025,-.02,-.01,0,.005)
   DiVolume=@(.015,.01,.01,.005,0,-.005,-.005,0,.005,.01)
   NewGrowth=@(.36,.28,.24,.21,.14,.11,.075,.05,.033,.024)
   OldUnit=.545; DiUnit=.485; NewUnit=.425; FixedPlant=137.0; SGA=439.0; RD=177.0
   DebtRate=.070; TaxCredits=36.0; CostReset=39.0; OperatingNwc=.347; CapexRate=.032; DAEnd=.032
   Cleanup=63.0; Restruct=@(86,44,24,13,8,0,0,0,0,0); Delivery=@(0,0,0,20,36,43,48,53,0,0); SustainCashCost=.025; NewMaturityCost=0.0
 }
 B=@{
   LegacyPrice=@(-.03,.005,.01,.015,.015,.015,.015,.015,.012,.012)
   LegacyVolume=@(.026,.025,.023,.020,.02,.018,.015,.015,.012,.012)
   RynPrice=@(-.085,-.055,-.04,-.03,-.025,-.02,-.015,-.01,0,.005)
   CyPrice=@(-.06,-.04,-.035,-.03,-.025,-.02,-.015,-.01,.005,.008)
   DiVolume=@(.028,.025,.02,.01,.01,.01,.006,0,.005,.01)
   NewGrowth=@(.53,.43,.34,.27,.22,.18,.13,.09,.057,.034)
   OldUnit=.533; DiUnit=.475; NewUnit=.41; FixedPlant=135.0; SGA=443.0; RD=190.0
   DebtRate=.0675; TaxCredits=60.0; CostReset=40.0; OperatingNwc=.359; CapexRate=.037; DAEnd=.035
   Cleanup=59.0; Restruct=@(94,48,25,15,9,0,0,0,0,0); Delivery=@(0,0,22,43,62,47,26,0,0,0); SustainCashCost=.028; NewMaturityCost=.060
 }
 C=@{
   LegacyPrice=@(-.073,-.032,-.016,0,.007,.01,.012,.012,.012,.013)
   LegacyVolume=@(-.036,-.013,-.004,0,.008,.012,.012,.012,.01,.01)
   RynPrice=@(-.175,-.135,-.085,-.065,-.05,-.035,-.02,-.014,-.005,0)
   CyPrice=@(-.14,-.11,-.085,-.07,-.05,-.04,-.028,-.02,-.005,0)
   DiVolume=@(-.034,-.028,-.015,-.005,0,.008,.008,.012,.012,.01)
   NewGrowth=@(.22,.18,.155,.13,.11,.08,.068,.05,.033,.026)
   OldUnit=.570; DiUnit=.528; NewUnit=.455; FixedPlant=133.0; SGA=419.0; RD=162.0
   DebtRate=.078; TaxCredits=10.0; CostReset=53.0; OperatingNwc=.332; CapexRate=.029; DAEnd=.033
   Cleanup=65.0; Restruct=@(110,59,38,24,12,4,0,0,0,0); Delivery=@(0,0,0,0,15,34,46,51,54,0); SustainCashCost=.009; NewMaturityCost=0.0
 }
 D=@{
   LegacyPrice=@(-.04,-.002,.004,.008,.01,.011,.012,.012,.012,.012)
   LegacyVolume=@(.018,.02,-.035,.006,.009,.013,.014,.012,.011,.01)
   RynPrice=@(-.105,-.068,-.042,-.035,-.03,-.025,-.02,-.01,0,.005)
   CyPrice=@(-.085,-.06,-.04,-.035,-.025,-.02,-.015,-.008,0,.005)
   DiVolume=@(.015,.01,0,-.008,0,.005,.005,.005,.005,.008)
   NewGrowth=@(.32,.23,.18,.17,.135,.105,.078,.06,.039,.029)
   OldUnit=.556; DiUnit=.492; NewUnit=.445; FixedPlant=136.0; SGA=431.0; RD=176.0
   DebtRate=.074; TaxCredits=24.0; CostReset=45.0; OperatingNwc=.348; CapexRate=.032; DAEnd=.034
   Cleanup=63.0; Restruct=@(90,48,38,24,12,3,0,0,0,0); Delivery=@(0,0,0,15,28,43,52,62,0,0); SustainCashCost=.020; NewMaturityCost=0.0
 }
}
$case.F=$case.A
$published=@{A=14.67;B=26.00;C=0;D=4.34;E=0;F=13.87}
$weights=@{A=.35;B=.20;C=.20;D=.05;E=.15;F=.05}
$research5=@{A=3600;B=4400;C=2900;D=3200;F=3600}
$research10=@{A=4000;B=5400;C=3100;D=3500;F=4000}
$claimF=180.0
$saleCash=@(230.0,27.0,0,0,0,0,0,0,0,0)

function Quote-Value([string]$Id) {
    $s=$case[$Id]
    $run=$initial.Clone()
    $lastOpSales=$startingRevenue
    $debt=$debtAtCutoff
    $trade=$existingTradeCapital-24.0
    $credits=$s.TaxCredits
    $env=679.1-21.75
    $pv=0.0
    $npv=for($i=0;$i -lt 10;$i++){
        $p=$i+1
        $run[0]*=(1+$s.LegacyPrice[$i])*(1+$s.LegacyVolume[$i])
        $run[1]*=(1+$s.RynPrice[$i])*(1+$s.DiVolume[$i])
        $run[2]*=(1+$s.CyPrice[$i])*(1+$s.DiVolume[$i])
        if($Id -eq 'D' -and $p -eq 3){$run[2]*=.59}
        $run[3]*=1+$s.NewGrowth[$i]
        $runSales=($run | Measure-Object -Sum).Sum
        $shock=if($p -eq 4){[math]::Min(.81, .775*$lastOpSales/$runSales)}else{1.0}
        $sales=$runSales*$shock
        $fixedInflation=[math]::Pow(1.019,$i)
        $costSavings=$s.CostReset*[math]::Min(1.0,$i/3.0)
        $matureMixPressure=[math]::Min(.027,[math]::Max(0.0,($i-4)*.006))
        $cogs=($s.OldUnit*$run[0]+$s.DiUnit*($run[1]+$run[2])+($s.NewUnit+$matureMixPressure)*$run[3])*$shock+$s.FixedPlant*$fixedInflation-$costSavings
        # Recover steady competitive costs from published historical gross margins.
        $cogs+=[math]::Max(0.0,($i-4)/5.0)*($s.SustainCashCost*$sales+$s.NewMaturityCost*$run[3]*$shock)
        if($p -eq 4){$cogs+=.018*$sales}
        $sga=$s.SGA*$fixedInflation+.047*$sales+9-0.40*$costSavings
        if($Id -eq 'B'){$sga+=.032*$run[3]*$shock}
        $rd=$s.RD*$fixedInflation+.021*$sales
        $da=156.0+($s.DAEnd*$runSales-156.0)*$i/9.0
        $capex=($s.CapexRate*$sales)*$(if($p -eq 4){.85}else{1.0})
        if($p -eq 1){
            $sales=$sales*(1-$guidePeriodOne.Q4Days*$guidePeriodOne.FY27SalesShare)+$guide.Q4Sales*$guidePeriodOne.Q4Days
            $cogs=$cogs*(1-$guidePeriodOne.Q4Days*$guidePeriodOne.FY27SalesShare)+642.0*$guidePeriodOne.Q4Days
            $sga=$sga*(1-$guidePeriodOne.Q4Days*$guidePeriodOne.FY27CostsShare)+165.0*$guidePeriodOne.Q4Days
            $rd=$rd*(1-$guidePeriodOne.Q4Days*$guidePeriodOne.FY27CostsShare)+63.0*$guidePeriodOne.Q4Days
            $da=$da*(1-$guidePeriodOne.Q4Days*$guidePeriodOne.FY27CostsShare)+$guide.Q4DandA*$guidePeriodOne.Q4Days
        }
        $ebit=$sales-$cogs-$sga-$rd-$da
        $ebitda=$ebit+$da
        $interest=$debt*$s.DebtRate
        $grossTax=[math]::Max(17.0,.25*($ebit-$interest))
        $credit=[math]::Min($credits,[math]::Min(13.0,[math]::Max(0.0,($grossTax-17.0)*.30)))
        $credits-=$credit
        $ni=$ebit-$interest-$grossTax+$credit-3.0
        $newTrade=($s.OperatingNwc + $(if($p -eq 4){.159}elseif($p -eq 1){.058}elseif($p -eq 2){.026}else{0}))*$sales
        $environment=if($p -eq 10){$env}else{$s.Cleanup}
        $env-=$environment
        $pension=if($p -le 6){3.3}else{0.0}
        $restructure=$s.Restruct[$i]+$(if($p -eq 1){9.9}else{0.0})
        $legal=if($Id -eq 'F' -and $p -eq 4){$claimF}else{0.0}
        $investment=$capex-$da+$newTrade-$trade+$s.Delivery[$i]+$environment+$pension+$restructure+$legal-$saleCash[$i]
        $ordinaryCash=$ni-$investment
        $repayment=$saleCash[$i]+.55*[math]::Max(0.0,$ordinaryCash-$saleCash[$i])
        if($p -eq 4){$repayment=0.0}
        $debtCap=if($p -eq 1){6.75}elseif($p -eq 2){4.5}elseif($p -eq 4){20.0}else{3.75}
        # Only a proxy: gross interest and EBITDA plus noncash share pay rather than a covenant certificate.
        $debtCeiling=[math]::Max(0.0,$debtCap*($ebitda+25.0)+($eligibleCash-$priceCovenantCashThreshold))
        $endDebt=[math]::Max(0.0,[math]::Min($debt-$repayment,$debtCeiling))
        $ownerCash=$ordinaryCash+$endDebt-$debt
        $pv+=$ownerCash/[math]::Pow(1+$discount,$p)
        $debt=$endDebt
        $trade=$newTrade
        $lastOpSales=$sales
        [pscustomobject]@{ID=$Id;P=$p;Sales=$sales;COGS=$cogs;SGA=$sga;Research=$rd;EBIT=$ebit;EBITDA=$ebitda
           Interest=$interest;CashTax=$grossTax-$credit;NI=$ni;Capex=$capex;DA=$da;WC=$trade;
           Investment=$investment;Debt=$debt;OwnerCash=$ownerCash}
    }
    $terminalEbit=$npv[-1].EBIT*(1+$g)
    $terminalInterest=$debt*$s.DebtRate
    $terminalNI=$terminalEbit-$terminalInterest-[math]::Max(17.0,.25*($terminalEbit-$terminalInterest))-3*(1+$g)
    $terminalInvest=($g/$discount)*.75*$terminalEbit
    $tv=($terminalNI-(1-$L)*$terminalInvest)/($discount-$g)
    $raw=($pv+$tv/[math]::Pow(1+$discount,10)+$cashAvailable)/$shares
    [pscustomobject]@{ID=$Id;Model=$published[$Id];Independent=[math]::Max(0.0,$raw);Raw=$raw;P1=$npv[0].Sales;P1Ebitda=$npv[0].EBITDA
      P2Revenue=$npv[1].Sales;P2Ebitda=$npv[1].EBITDA;P5=$npv[4].Sales;P10=$npv[9].Sales;P10Margin=$npv[9].EBIT/$npv[9].Sales
      P5Disparity=$npv[4].Sales/$research5[$Id]-1;P10Disparity=$npv[9].Sales/$research10[$Id]-1;Schedule=$npv}
}

$all=foreach($id in @('A','B','C','D','E','F')){
    if($id -eq 'E'){
        # Independent default bridge, using earnings normal for a smaller retained portfolio,
        # the filed face claims and S&P's recovery range as a check on the result.
        $dealValue=485.0*5.25+290.0-190.0-470.0
        $principal=1200.0+420.0+2000.0+750.0+72.8
        $raw=($dealValue-$principal)/[math]::Pow(1+$discount,2)/$shares
        [pscustomobject]@{ID='E';Model=0.0;Independent=[math]::Max(0.0,$raw);Raw=$raw
          RecoveryForSeniorUnsecured=($dealValue-1200.0-420.0-72.8)/2000.0}
    }else{
        Quote-Value $id
    }
}
$all | Select-Object -Property * -ExcludeProperty Schedule | ConvertTo-Json -Depth 3
$all | Where-Object {$_.ID -ne 'E'} | ForEach-Object {$_.Schedule} |
    Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-independent.csv') -NoTypeInformation -Encoding UTF8
[pscustomobject]@{UnderlyingLatestSales=$priorEarnings.Q3Sales+$priorEarnings.ResetRevenue
    UnderlyingLatestEbitda=$priorEarnings.Q3AdjustedEbitda+$priorEarnings.ResetEbitda
    CheckCash=$cashForecast;CheckExcess=$cashAvailable} | ConvertTo-Json -Compress
