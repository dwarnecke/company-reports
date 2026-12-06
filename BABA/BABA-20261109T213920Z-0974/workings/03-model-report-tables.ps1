# Reproducible report tables and partition checks for the BABA model stage.
# Units are RMB millions except percentages and per-ADS values.
$ErrorActionPreference='Stop'
$null = . "$PSScriptRoot\03-model-dcf.ps1"

function D([string]$s) { [decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$n,[decimal]$d) { if($d -eq 0){return [decimal]0}; ($n/$d)*(D '100') }
function F0([decimal]$x){'{0:N0}' -f $x}
function F1([decimal]$x){'{0:N1}' -f $x}
function F2([decimal]$x){'{0:N2}' -f $x}

"`nPERIOD 1 COMPONENTS"
'ID|Nov10-Dec31 (52d)|Jan-Mar (90d)|Apr-Jun (91d)|Jul-Sep (92d)|Oct1-Nov9 (40d)|Total'
foreach($x in $BabaModelResults){
    $rev=$x.Schedule[0].Revenue
    $parts=@(52,90,91,92,40)|ForEach-Object{$rev*(D $_.ToString())/(D '365')}
    '{0}|{1}|{2}|{3}|{4}|{5}|{6}' -f $x.Scenario.ID,(F0 $parts[0]),(F0 $parts[1]),(F0 $parts[2]),(F0 $parts[3]),(F0 $parts[4]),(F0 (($parts|Measure-Object -Sum).Sum))
}

"`nPERIOD 1 COMPARISON"
'ID|Revenue|EBIT margin %|Capex|D&A|Tax %|Latest-quarter revenue run rate|Latest-quarter normalized EBIT margin %|Latest-quarter capex run rate|Latest-quarter D&A-like run rate'
foreach($x in $BabaModelResults){
    $z=$x.Schedule[0]
    '{0}|{1}|{2}|{3}|{4}|{5}|1,075,812|8.81|270,712|49,916' -f $x.Scenario.ID,(F0 $z.Revenue),(F2 (Pct $z.EBIT $z.Revenue)),(F0 $z.Capex),(F0 $z.DA),(F2 (Pct $z.Tax $z.Pretax))
}

foreach($x in $BabaModelResults){
    "`nSEGMENTS $($x.Scenario.ID)"
    'P|End|E-commerce|Cloud/compute|AI apps|Other|Eliminations|Revenue'
    foreach($z in $x.Schedule){
        '{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}' -f $z.T,$z.End,(F0 $z.Ecom),(F0 $z.Cloud),(F0 $z.Apps),(F0 $z.Other),(F0 $z.Elimination),(F0 $z.Revenue)
    }
    "`nCASH_AND_BALANCE_SHEET $($x.Scenario.ID)"
    'P|Adj EBITA|EBIT|Interest|Tax|Common NI|D&A|Capex|WC investment|Net borrowing|Owner cash|Pre-borrow|Debt|Invested capital'
    foreach($z in $x.Schedule){
        '{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}' -f $z.T,(F0 $z.AdjEBITA),(F0 $z.EBIT),(F0 $z.Interest),(F0 $z.Tax),(F0 $z.CommonNI),(F0 $z.DA),(F0 $z.Capex),(F0 $z.WCInvestment),(F0 $z.NetBorrowing),(F0 $z.OwnerCash),(F0 $z.PreBorrow),(F0 $z.Debt),(F0 $z.InvestedCapital)
    }
}

foreach($x in $BabaModelResults){
    $id=$x.Scenario.ID; "`nPARTITION $id"
    if($id -eq 'O1'){
        'P|AI revenue %/flag >=30|AI margin %/flag >=15|Apps margin %/flag >0|Pre-borrow %/flag >=8|Capex %/flag >=6|AI-margin streak|Apps-positive count P7-P10|Pre-borrow count P7-P10|Commerce decline streak|Outcome pass'
        $aiStreak=0;$appCount=0;$preCount=0;$decline=0
        foreach($z in $x.Schedule){
            $aif=if($z.AIRevenueShare -ge (D '.30')){1}else{0};$amf=if($z.AIMargin -ge (D '.15')){1}else{0};$apf=if($z.AppsMargin -gt 0){1}else{0}
            $pm=Pct $z.PreBorrow $z.Revenue;$pf=if($pm -ge (D '8')){1}else{0};$cm=Pct $z.Capex $z.Revenue;$cf=if($cm -ge (D '6')){1}else{0}
            if($z.T -ge 7 -and $amf){$aiStreak++}elseif($z.T -ge 7){$aiStreak=0};if($z.T -ge 7 -and $apf){$appCount++};if($z.T -ge 7 -and $pf -and $cf){$preCount++}
            if($z.EcomGrowth -lt 0){$decline++}else{$decline=0}
            $pass=if($z.T -eq 10 -and $aif -and $aiStreak -ge 2 -and $appCount -ge 2 -and $preCount -ge 3 -and $decline -lt 3){1}else{0}
            $aiRevPct=Pct ($z.Cloud+$z.Apps) $z.Revenue
            $aiProfit=($z.Cloud*$x.Scenario.CloudMargin[$z.T-1])+($z.Apps*$x.Scenario.AppsMargin[$z.T-1])
            $aiMarginPct=Pct $aiProfit ($z.Cloud+$z.Apps)
            '{0}|{1}/{2}|{3}/{4}|{5}/{6}|{7}/{8}|{9}/{10}|{11}|{12}|{13}|{14}|{15}' -f $z.T,(F1 $aiRevPct),$aif,(F1 $aiMarginPct),$amf,(F1 (Pct $z.AppsMargin (D '1'))),$apf,(F1 $pm),$pf,(F1 $cm),$cf,$aiStreak,$appCount,$preCount,$decline,$pass
        }
    } elseif($id -eq 'O3'){
        'P|Retreat flag|Capex %/flag <=5 in P4-P6|Consecutive capex count|Commerce share of positive EBITA %/flag >=70 P7-P10|Qualifying commerce count|Aggressive-resumption flag (capex >=8)|Outcome pass'
        $capStreak=0;$commerceCount=0;$capGateAt6=0
        foreach($z in $x.Schedule){
            $cm=Pct $z.Capex $z.Revenue;$cf=if($z.T -ge 4 -and $z.T -le 6 -and $cm -le (D '5')){1}else{0}
            if($z.T -ge 4 -and $z.T -le 6){if($cf){$capStreak++}else{$capStreak=0}};if($z.T -eq 6 -and $capStreak -ge 2){$capGateAt6=1}
            $cs=Pct $z.CommerceProfitShare (D '1');$csf=if($z.T -ge 7 -and $cs -ge (D '70')){1}else{0};if($csf){$commerceCount++}
            $resume=if($z.T -ge 7 -and $cm -ge (D '8')){1}else{0};$pass=if($z.T -eq 10 -and $capGateAt6 -and $commerceCount -ge 3 -and -not $resume){1}else{0}
            '{0}|{1}|{2}/{3}|{4}|{5}/{6}|{7}|{8}|{9}' -f $z.T,$z.Retrench,(F1 $cm),$cf,$capStreak,(F1 $cs),$csf,$commerceCount,$resume,$pass
        }
    } elseif($id -eq 'O4'){
        'P|Capex %/flag >=8 P1-P6|Expansion count|Cumulative pre-borrow|Negative through P6 flag|Debt increase|Debt >100bn flag|New equity %|Core asset sales|Excess-liquidity reduction|Outcome pass'
        $expCount=0;$negAt6=0;$finAt6=0
        foreach($z in $x.Schedule){
            $cm=Pct $z.Capex $z.Revenue;$ef=if($z.T -le 6 -and $cm -ge (D '8')){1}else{0};if($ef){$expCount++}
            if($z.T -eq 6 -and $z.CumPreBorrow -lt 0){$negAt6=1};$debtInc=$z.Debt-$valuationDebt;$df=if($debtInc -gt (D '100000')){1}else{0};if($z.T -eq 6 -and $df){$finAt6=1}
            $pass=if($z.T -eq 10 -and $expCount -ge 4 -and $negAt6 -and $finAt6){1}else{0}
            $negFlag=if($z.T -eq 6){$negAt6}else{0}
            '{0}|{1}/{2}|{3}|{4}|{5}|{6}|{7}|0|0|0|{8}' -f $z.T,(F1 $cm),$ef,$expCount,(F0 $z.CumPreBorrow),$negFlag,(F0 $debtInc),$df,$pass
        }
    } else {
        'P|Capex %|Expansion count P1-P6|AI revenue %|AI margin %|Apps margin %|Pre-borrow %|Cumulative pre-borrow|Debt increase|O3 capex gate current flag|O1 all-gates flag|O4 all-gates flag|Residual pass'
        $expCount=0;$capStreak=0;$negAt6=0;$finAt6=0
        foreach($z in $x.Schedule){
            $cm=Pct $z.Capex $z.Revenue;if($z.T -le 6 -and $cm -ge (D '8')){$expCount++}
            if($z.T -ge 4 -and $z.T -le 6){if($cm -le (D '5')){$capStreak++}else{$capStreak=0}}
            if($z.T -eq 6 -and $z.CumPreBorrow -lt 0){$negAt6=1};$debtInc=$z.Debt-$valuationDebt;if($z.T -eq 6 -and $debtInc -gt (D '100000')){$finAt6=1}
            $o3=if($z.T -eq 10 -and $capStreak -ge 2){1}else{0};$o1=0;$o4=if($z.T -eq 10 -and $expCount -ge 4 -and $negAt6 -and $finAt6){1}else{0};$res=if($z.T -eq 10 -and -not $o3 -and -not $o1 -and -not $o4){1}else{0}
            $aiRevPct=Pct ($z.Cloud+$z.Apps) $z.Revenue
            $aiProfit=($z.Cloud*$x.Scenario.CloudMargin[$z.T-1])+($z.Apps*$x.Scenario.AppsMargin[$z.T-1])
            $aiMarginPct=Pct $aiProfit ($z.Cloud+$z.Apps)
            '{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}' -f $z.T,(F1 $cm),$expCount,(F1 $aiRevPct),(F1 $aiMarginPct),(F1 (Pct $z.AppsMargin (D '1'))),(F1 (Pct $z.PreBorrow $z.Revenue)),(F0 $z.CumPreBorrow),(F0 $debtInc),$o3,$o1,$o4,$res
        }
    }
}

"`nPARTITION O5"
'P|Claim trigger|Business inaccessible %|Duration months|Pre-event receipt|Common recovery|Outcome pass'
foreach($z in $BabaClaimResult.Schedule){
    $pct=if($z.ClaimTrigger){100}else{0};$months=if($z.ClaimTrigger){12*($z.T-1)}else{0};$pass=if($z.ClaimTrigger){1}else{0}
    '{0}|{1}|{2}|{3}|0|0|{4}' -f $z.T,$z.ClaimTrigger,$pct,$months,$pass
}

"`nVALUATION"
'ID|PV explicit|PV terminal|Excess assets|Unfloored equity|USD/ADS|No-borrow USD/ADS|r-100bp|r+100bp|Pre-fade terminal'
foreach($x in $BabaModelResults){
    '{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}' -f $x.Scenario.ID,(F0 $x.PVExplicit),(F0 $x.PVTerminal),(F0 $valuationExcessAssets),(F0 $x.Unfloored),(F2 $x.PerADSUSD),(F2 $x.PerADSUSDNoBorrow),(F2 $x.LowRateUSD),(F2 $x.HighRateUSD),(F2 $x.PreFadeUSD)
}
'O5|0|0|0|0|0.00|0.00|0.00|0.00|0.00'

"`nHISTORICAL INCREMENTAL RETURN CHECK"
$hist=@(
 [pscustomobject]@{FY=2022;Op=(D '69638');Capex=(D '53309');DA=(D '48065');WC=(D '18150')},
 [pscustomobject]@{FY=2023;Op=(D '100351');Capex=(D '34330');DA=(D '46938');WC=(D '-13482')},
 [pscustomobject]@{FY=2024;Op=(D '113350');Capex=(D '32087');DA=(D '44504');WC=(D '13749')},
 [pscustomobject]@{FY=2025;Op=(D '140905');Capex=(D '85972');DA=(D '42459');WC=(D '23988')},
 [pscustomobject]@{FY=2026;Op=(D '50150');Capex=(D '126063');DA=(D '47118');WC=(D '22547')}
)
'FY|NOPAT at 23%|Net investment|Next-year delta NOPAT / current net investment %'
for($i=0;$i -lt $hist.Count;$i++){
    $nopat=$hist[$i].Op*((D '1')-(D '.23'));$ni=$hist[$i].Capex-$hist[$i].DA+$hist[$i].WC
    $ret=if($i -lt $hist.Count-1 -and $ni -ne 0){((($hist[$i+1].Op*((D '1')-(D '.23')))-$nopat)/$ni)*(D '100')}else{$null}
    '{0}|{1}|{2}|{3}' -f $hist[$i].FY,(F0 $nopat),(F0 $ni),$(if($null -eq $ret){'n/a'}else{F1 $ret})
}

"`nWEIGHTED VALUE $(F2 $BabaWeightedValue)"
