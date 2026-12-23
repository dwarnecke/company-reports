$ErrorActionPreference = 'Stop'
# Shared raw driver declarations only. The prior engine and its output schedules are never loaded.
$inputText = Get-Content (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
. ([scriptblock]::Create($inputText.Substring(0,$inputText.IndexOf('function Measure-Total'))))
$nineMonthEBIT = 212.163
$earlyQuarterDays = 92
$annualPeriodEndDay = 21
# October 27 issuer webcast, CFO's FY2027 preliminary product outlook.
$fy27BaseCloudGrowth = .20
$fy27BaseServiceGrowth = .03  # low single digits, modeling judgment
# Incremental paid AI attach in G, above the small uptake implicit in the central case.
$paidAttachThroughP10 = @(0.,.02,.05,.08,.12,.16,.20,.24,.27,.30)
$paidAttachAtP20 = .50
$agentUplift = .20
$agentProbability = .05
$issuerQ4EBIT = $fy26GuideMargin*$fy26GuideRevenue-$nineMonthEBIT
$tail = (31-$annualPeriodEndDay)/$earlyQuarterDays
$openingReserve = $minimumDomestic+$minimumForeign
$openCashBridge = $fy26Q4Cfo-$fy26Q4Capex
$excluded = $sepForeignCash+(1-$tail)*$foreignOperatingCashShare*$openCashBridge-$minimumForeign
$nonoperating = $sepCash+(1-$tail)*($openCashBridge-$fy26Q4OwnerFinancingOut)-$openingReserve-$excluded
$loanFraction = $financialDebt/($sepBalance.Equity-$sepCash+$openingReserve)
$productNames = @('Cloud','License','Maintenance','Services','Hardware')
$agentCase=$outcomes.A.Clone()
$agentCase.Name='Agent Subscription Scale'
$agentCase.Prob=$agentProbability
$agentCase.Target5=1950.
$agentCase.Target10=3000.

function Sum($v) { [double](($v | Measure-Object -Sum).Sum) }
function Blend($a,$b,$p,$span) { $a+($b-$a)*[math]::Min(1.0,$p/$span) }
function SalesTotal($ledgers) { Sum @(foreach($ledger in $ledgers) { $ledger.Values }) }
function OpeningCapital($b) {
    $b.AR+$b.OtherOperatingAssets-$b.Deferred-$b.Accruals+$b.Commissions+$b.Cash+$b.PPandE+$b.ROU+$b.Goodwill+$b.DTA+$b.GrowthAsset-$b.Lease-$b.TaxPayable
}

$fiscalOpening = @(foreach($ledger in $nineMonths) { $ledger.Clone() })
$openingTail = @(foreach($ledger in $nineMonths) { @{} })
$seasonality = @(foreach($ledger in $nineMonths) { @{} })
foreach($product in $productNames) {
    $priorQ4Total=Sum @($q4Prior | ForEach-Object { $_[$product] })
    for($region=0;$region -lt 3;$region++){
        $q4Value=$fy26Q4Product[$product]*$q4Prior[$region][$product]/$priorQ4Total
        $fiscalOpening[$region][$product]+=$q4Value
        $seasonality[$region][$product]=$q4Value/$fiscalOpening[$region][$product]
        $openingTail[$region][$product]=$tail*$q4Value
    }
}

function BuildSales($driver,$id,$aligned,$applyPreview) {
    $prev=$fiscalOpening
    $lagAdd=@(76.,24.,5.)
    $legacyLabor=@($prev | ForEach-Object { .18*$_.Services })
    $lastReport=$fy26GuideRevenue
    $lastTail=$openingTail
    for($p=1;$p -le $driver.Years;$p++){
        $activeDriver=$driver
        if($applyPreview -and $id -eq 'D' -and $p -le 2){$activeDriver=$outcomes.A}
        $applyFiscalAnchor=$applyPreview -and $p -eq 1 -and $id -in @('A','D','E','G')
        $recognizedWins=$activeDriver.New[[math]::Min($p-1,9)]
        if($applyFiscalAnchor){
            $openingCloud=Sum @($prev | ForEach-Object {$_.Cloud})
            $openingMaintenance=Sum @($prev | ForEach-Object {$_.Maintenance})
            $recognizedWins=($openingCloud*($fy27BaseCloudGrowth-$activeDriver.CloudExisting[0])-$openingMaintenance*$activeDriver.Convert*$activeDriver.ConversionUplift)/$activeDriver.PriceFactor
        }
        $installedAgent=@(0.,0.,0.)
        if($id -eq 'G'){
            $attach=Blend $paidAttachThroughP10[-1] $paidAttachAtP20 ($p-10) 10
            if($p -le 10){$attach=$paidAttachThroughP10[$p-1]}
            # Subscription attaches to existing cloud customers, not this year's new wins.
            for($j=0;$j -lt 3;$j++){$installedAgent[$j]=$prev[$j].Cloud*$attach*$agentUplift}
        }
        $cloudRenewed=0.
        $award=0.
        $migrated=0.
        $increment=@()
        $unshocked=@(
            for($j=0;$j -lt 3;$j++){
                $x=$prev[$j]
                $convert=$x.Maintenance*$activeDriver.Convert
                $convRevenue=$convert*$activeDriver.ConversionUplift
                $existingRate=Blend .027 .012 ($p-10) 10
                if($p -le 10){$existingRate=$activeDriver.CloudExisting[$p-1]}
                $retained=$x.Cloud*(1+$existingRate)
                if($p -le 10) {
                    $new=$recognizedWins*$activeDriver.PriceFactor*$activeDriver.Share[$j]
                } else {
                    $target=$x.Cloud*(1+$driver.LaterCloud[$p-11])
                    $new=[math]::Max(0.0,$target-$retained-$convRevenue)
                }
                $nextCloud=$retained+$new+$convRevenue
                $nextMaintenance=$x.Maintenance*(1-$activeDriver.Convert-$activeDriver.MaintLoss)
                $legacyLabor[$j]*=$nextMaintenance/$x.Maintenance
                $increment+=($new+$convRevenue)
                $attach=Blend $activeDriver.ProjectStart $activeDriver.ProjectEnd ($p-1) 13
                $services=$nextCloud*$activeDriver.SupportRate+$attach*(.58*$increment[$j]+.42*$lagAdd[$j])+$legacyLabor[$j]
                $hardware=$services*$fiscalOpening[$j].Hardware/$fiscalOpening[$j].Services
                $cloudRenewed+=$retained
                $award+=$new
                $migrated+=$convRevenue
                @{Cloud=$nextCloud; License=.89*$x.License; Maintenance=$nextMaintenance; Services=$services; Hardware=$hardware}
            }
        )
        if($applyFiscalAnchor){
            $targetServices=(Sum @($prev | ForEach-Object {$_.Services}))*(1+$fy27BaseServiceGrowth)
            $serviceAdjustment=$targetServices-(Sum @($unshocked | ForEach-Object {$_.Services}))
            $projectBase=0.
            for($j=0;$j -lt 3;$j++){$projectBase+=.58*$increment[$j]+.42*$lagAdd[$j]}
            for($j=0;$j -lt 3;$j++){
                $unshocked[$j].Services+=$serviceAdjustment*(.58*$increment[$j]+.42*$lagAdd[$j])/$projectBase
                $unshocked[$j].Hardware=$unshocked[$j].Services*$fiscalOpening[$j].Hardware/$fiscalOpening[$j].Services
            }
        }
        $stubApplies=$aligned -or $p -eq 1
        $credit=0.
        if($id -eq 'D' -and $event.DCloudCredits.ContainsKey($p)){$credit=$event.DCloudCredits[$p]}
        $activityFactor=1.
        if($p -eq 2){
            $fixed=0.
            $exposed=0.
            for($j=0;$j -lt 3;$j++){
                foreach($product in $productNames){
                    $remove=0.
                    if($stubApplies){$remove=$tail*$seasonality[$j][$product]}
                    $amount=$unshocked[$j][$product]
                    if($product -eq 'Cloud'){$amount+=$installedAgent[$j]}
                    $amount*=(1-$remove)
                    if($product -in @('Services','Hardware')){$exposed+=$amount}else{$fixed+=$amount}
                }
            }
            if($stubApplies){$fixed+=SalesTotal $lastTail}
            $activityFactor=($lastReport*(1-$recessionDecline)-$fixed)/$exposed
            if($activityFactor -le 0 -or $activityFactor -ge 1){throw "Invalid cycle factor: $id/$p"}
        }
        $currentTail=@()
        $report=@(
            for($j=0;$j -lt 3;$j++){
                $net=$unshocked[$j].Clone()
                $net.Cloud+=$installedAgent[$j]
                $net.Services*=$activityFactor
                $net.Hardware*=$activityFactor
                $remove=@{}
                foreach($product in $productNames){
                    $remove[$product]=$tail*$seasonality[$j][$product]*$net[$product]
                    if($stubApplies){$net[$product]+=$lastTail[$j][$product]-$remove[$product]}
                }
                # Discrete service credits are booked in the modeled loss period.
                $net.Cloud-=$credit*$driver.Share[$j]
                $currentTail+=$remove
                $net
            }
        )
        $lastReport=SalesTotal $report
        [pscustomobject]@{P=$p; Ledgers=$report; Revenue=$lastReport; Credit=$credit; CycleFactor=$activityFactor; Retained=$cloudRenewed; Wins=$award; Moves=$migrated; FiscalCloud=((Sum @($unshocked | ForEach-Object {$_.Cloud}))+(Sum $installedAgent)); FiscalServices=(Sum @($unshocked | ForEach-Object {$_.Services}))*$activityFactor; Agent=(Sum $installedAgent)}
        $prev=$unshocked
        $lagAdd=$increment
        $lastTail=$currentTail
    }
}

function BuildAccounts($driver,$id,$sales,$fixStub,$repriceReturn,$peak=$null,[double]$lev=$loanFraction,$alignD=$false) {
    $prior=$decBalance.Clone()
    $prior.Cash=$openingReserve
    $prior.GrowthAsset=0.
    $debt=$financialDebt
    $equity=OpeningCapital $prior
    $equity+=$excluded-$debt
    foreach($sale in $sales){
        $p=$sale.P
        $v=$sale.Revenue
        $costDriver=$driver
        if($alignD -and $id -eq 'D' -and $p -le 2){$costDriver=$outcomes.A}
        $rates=@(for($k=0;$k -lt 10;$k++){Blend $costStart[$k] $costDriver.CostEnd[$k] ($p-1) ([math]::Min(13,$driver.Years-1))})
        $severance=.004
        if($id -eq 'C' -and $p -le 5){$severance=.007}
        $response=0.
        if($id -eq 'D' -and $event.DRemediation.ContainsKey($p)){$response=$event.DRemediation[$p]}
        $dso=Blend 75 $costDriver.Dso ($p-1) 5
        $billed=Blend .566 $costDriver.Deferred ($p-1) 5
        $commission=Blend .116 $costDriver.Commission ($p-1) 7
        if($p -eq 2){
            $dso+=11
            $billed-=.043
            $rates[1]+=.045
            $severance+=.005
        }
        if($id -eq 'D' -and $p -in @(3,4)){
            $dso+=12
            $billed-=.05
            $rates[0]+=.025
            $rates[1]+=.020
        }
        $freeze=$null -ne $peak -and $p -ge $peak.P
        if($freeze){
            $rates=$peak.CostRates
            $severance=$peak.SeveranceRate
            $response=0.
        }
        $cash=$operatingCashRate*$v
        $cap=$rates[8]*$v
        $da=$rates[9]*$v
        $research=$rates[4]*$v
        $sbc=$rates[7]*$v
        $next=@{Cash=$cash; AR=0.; OtherOperatingAssets=.031*$v; Deferred=0.; Commissions=0.; Accruals=.124*$v; PPandE=$prior.PPandE+$cap-$da; ROU=$prior.ROU; Goodwill=$prior.Goodwill; Lease=$prior.Lease; TaxPayable=$prior.TaxPayable}
        $direct=@(0.,0.,0.)
        $selling=0.
        $ga=0.
        $totalCloud=0.
        $totalServices=0.
        $historicalStubModelCost=0.
        $historicalStubRevenue=0.
        $regions=@()
        for($j=0;$j -lt 3;$j++){
            $ledger=$sale.Ledgers[$j]
            $rv=Sum $ledger.Values
            $regions+=$rv
            $totalCloud+=$ledger.Cloud
            $totalServices+=$ledger.Services
            $direct[0]+=($ledger.Cloud+$sale.Credit*$driver.Share[$j])*$rates[0]*$regionalCostFactor[$j]
            $direct[1]+=$ledger.Services*$rates[1]*$regionalCostFactor[$j]
            $direct[2]+=($ledger.Maintenance*$rates[2]+$ledger.License*$rates[3])*$regionalCostFactor[$j]
            $selling+=$rv*$rates[5]*$regionalOpsFactor[$j]
            $ga+=$rv*$rates[6]*$regionalOpsFactor[$j]
            $next.AR+=$rv*($dso+$regionalDays[$j])/365
            $next.Deferred+=($ledger.Cloud+$ledger.Maintenance)*$billed
            $next.Commissions+=$ledger.Cloud*$commission
            if($p -eq 1 -and $fixStub){
                $stubLedger=$openingTail[$j]
                $s=Sum $stubLedger.Values
                $historicalStubRevenue+=$s
                $historicalStubModelCost+=($stubLedger.Cloud*$rates[0]+$stubLedger.Services*$rates[1]+$stubLedger.Maintenance*$rates[2]+$stubLedger.License*$rates[3])*$regionalCostFactor[$j]
                $historicalStubModelCost+=$s*(($rates[5]+$rates[6])*$regionalOpsFactor[$j]+$rates[4]+$rates[7]+$rates[9]+$severance)
            }
        }
        $stubGain=$tail*$issuerQ4EBIT-$historicalStubRevenue+$historicalStubModelCost
        if(-not $fixStub -or $p -ne 1){$stubGain=0.}
        $ebit=$v-(Sum $direct)-$selling-$ga-$research-$sbc-$da-$severance*$v-$response+$stubGain
        $peakAdj=0.
        if($freeze){
            $peakAdj=$v*$peak.Margin-$ebit
            $ebit+=$peakAdj
            foreach($k in @('AR','OtherOperatingAssets','Deferred','Commissions','Accruals','Cash')){
                $next[$k]=$peak.Balance[$k]*$v/$peak.Revenue
            }
        }
        $tax=$effectiveTax[[math]::Min($p-1,$effectiveTax.Count-1)]
        $openInterest=$debt*$openingDebtRate
        $bookTax=($ebit-$openInterest)*$tax
        $nopat=$ebit*(1-$tax)
        $recoverDTA=0.
        if($p -le $taxUse.Count){$recoverDTA=[math]::Min($taxUse[$p-1],$prior.DTA)}
        $next.DTA=$prior.DTA-$recoverDTA
        $claim=0.
        if($id -eq 'E' -and $event.ELoss.ContainsKey($p)){$claim=$event.ELoss[$p]}
        $ni=$ebit-$openInterest-$bookTax-$claim
        $wc=($next.AR+$next.OtherOperatingAssets-$next.Deferred-$next.Accruals)-($prior.AR+$prior.OtherOperatingAssets-$prior.Deferred-$prior.Accruals)
        $other=$next.Commissions-$prior.Commissions+$next.Cash-$prior.Cash-$recoverDTA
        $preliminary=$cap-$da+$wc+$other
        $mature=0.
        if($p -gt $driver.Years-$matureTransitionYears){
            $phase=($p-$driver.Years+$matureTransitionYears)/$matureTransitionYears
            $mature=$phase*[math]::Max(0.0,$growth/$repriceReturn*$nopat-$preliminary)
        }
        $next.GrowthAsset=$prior.GrowthAsset+$mature
        $investment=$preliminary+$mature
        $borrow=$investment*$lev
        $debt+=$borrow
        $distribution=$ni-$investment+$borrow
        $equity+=$ni-$distribution
        $residual=(OpeningCapital $next)+$excluded-$debt-$equity
        if([math]::Abs($residual) -gt 1e-7){throw "Unbalanced: $id/$p $residual"}
        [pscustomobject]@{P=$p; Date=$valuationDate.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$v; Americas=$regions[0]; EMEA=$regions[1]; APAC=$regions[2]; Cloud=$totalCloud; Services=$totalServices; CloudCost=$direct[0]; ServiceCost=$direct[1]; OtherDirect=$direct[2]; RD=$research; SalesExpense=$selling; GA=$ga; SBC=$sbc; Severance=$v*$severance; Remediation=$response; StubGain=$stubGain; PeakAdjustment=$peakAdj; EBIT=$ebit; Margin=$ebit/$v; TaxRate=$tax; BookTax=$bookTax; CashTax=$bookTax-$recoverDTA; Legal=$claim; NOPAT=$nopat; NI=$ni; Capex=$cap; DA=$da; WC=$wc; Other=$other+$mature; MatureInvestment=$mature; Investment=$investment; Borrowing=$borrow; Owner=$distribution; NetOperatingAssets=(OpeningCapital $next); Equity=$equity; Debt=$debt; Residual=$residual; CostRates=$rates; SeveranceRate=$severance; Balance=$next; CycleFactor=$sale.CycleFactor; Retained=$sale.Retained; Wins=$sale.Wins; Migrations=$sale.Moves; Agent=$sale.Agent }
        $prior=$next
    }
}

function Price($rows,$rate,$returns,$lev=$loanFraction){
    $last=$rows[-1]
    $terminalEBIT=(1+$growth)*$last.EBIT
    $nopat=$terminalEBIT*(1-$last.TaxRate)
    $terminalNI=$nopat-$last.Debt*$openingDebtRate*(1-$last.TaxRate)
    $ti=$nopat*$growth/$returns
    $tc=$terminalNI-(1-$lev)*$ti
    $pv=Sum @($rows | ForEach-Object {$_.Owner/[math]::Pow(1+$rate,$_.P)})
    $tv=$tc/($rate-$growth)
    $pvterm=$tv/[math]::Pow(1+$rate,$last.P)
    $eq=$nonoperating+$pv+$pvterm
    [pscustomobject]@{Price=[math]::Max(0.0,$eq/$shares); PVForecast=$pv; PVTerminal=$pvterm; TerminalValue=$tv; TerminalNOPAT=$nopat; TerminalNI=$terminalNI; TerminalInvestment=$ti; TerminalOCF=$tc; FutureReturn=$returns; EquityValue=$eq}
}

$statementColumns=@('P','Date','Revenue','Americas','EMEA','APAC','Cloud','Services','CloudCost','ServiceCost','OtherDirect','RD','SalesExpense','GA','SBC','Severance','Remediation','StubGain','EBIT','Margin','BookTax','CashTax','Legal','NOPAT','NI','Capex','DA','WC','Other','MatureInvestment','Investment','Borrowing','Owner','NetOperatingAssets','Equity','Debt','Residual','CycleFactor','Retained','Wins','Migrations','Agent')
$modeList=@('Independent','AlignedSales','Corrected','Final','Expanded')
$summary=@(foreach($mode in $modeList){
    $aligned=$mode -ne 'Independent'
    $costStub=$mode -in @('Corrected','Final','Expanded')
    $issuerPreview=$mode -in @('Final','Expanded')
    $activeCases=[ordered]@{}
    foreach($key in $outcomes.Keys){$activeCases[$key]=$outcomes[$key].Clone()}
    if($mode -eq 'Expanded'){
        $activeCases.A.Prob-=$agentProbability
        $activeCases.G=$agentCase
    }
    foreach($id in $activeCases.Keys){
        $case=$activeCases[$id]
        if($id -eq 'F'){
            $gross=$distress.Cash+$distress.GrossAR*$distress.ARRecovery+$distress.PPE+$distress.TransferableRevenue*$distress.TransferMultiple+$distress.Other
            $claim=$distress.TradeAndEmployee+$distress.Tax+$distress.ContractRefunds+$distress.LeaseAndHostingExit+$distress.AdministrationAndWinddown
            $unfloored=($gross-$claim)/[math]::Pow(1+[double]$discount,$distress.Year)/$shares
            [pscustomobject]@{Mode=$mode; ID=$id; Name=$case.Name; Prob=$case.Prob; Price=[math]::Max(0.0,$unfloored); Low=0.; High=0.; NoBorrow=0.; Peak='NA'; PeakYear='NA'; Unfloored=$unfloored}
            continue
        }
        $driver=$case
        if($case.ContainsKey('Parent')){$driver=$outcomes[$case.Parent]}
        $baseR=[double]$discount
        $lowerR=$baseR-.01
        $higherR=$baseR+.01
        if($driver.HasMoat){
            $baseR=$protectedReturn
            $lowerR=$protectedReturn
            $higherR=$protectedReturn
        }
        $sales=@(BuildSales $driver $id $aligned $issuerPreview)
        $rows=@(BuildAccounts $driver $id $sales $costStub $baseR -alignD $issuerPreview)
        $base=Price $rows ([double]$discount) $baseR
        $peak=$rows | Sort-Object @{Expression='Margin';Descending=$true},'P' | Select-Object -First 1
        $peakRows=@(BuildAccounts $driver $id $sales $costStub $baseR $peak -alignD $issuerPreview)
        $lowRows=$rows
        $highRows=$rows
        if($costStub -and -not $driver.HasMoat){
            $lowRows=@(BuildAccounts $driver $id $sales $costStub $lowerR -alignD $issuerPreview)
            $highRows=@(BuildAccounts $driver $id $sales $costStub $higherR -alignD $issuerPreview)
        }
        $free=@(BuildAccounts $driver $id $sales $costStub $baseR $null 0. -alignD $issuerPreview)
        if($mode -eq 'Expanded'){
            $rows | Select-Object $statementColumns | Export-Csv (Join-Path $PSScriptRoot "03-refute-$id-financials.csv") -NoTypeInformation -Encoding UTF8
            $balances=@(foreach($row in $rows){
                [pscustomobject]@{P=$row.P; Cash=$row.Balance.Cash; OverseasExcluded=$excluded; AR=$row.Balance.AR; OperatingAssets=$row.Balance.OtherOperatingAssets; Commissions=$row.Balance.Commissions; PPE=$row.Balance.PPandE; LeaseAsset=$row.Balance.ROU; Goodwill=$row.Balance.Goodwill; DTA=$row.Balance.DTA; MatureGrowthAssets=$row.Balance.GrowthAsset; Deferred=$row.Balance.Deferred; Accruals=$row.Balance.Accruals; Lease=$row.Balance.Lease; TaxPayable=$row.Balance.TaxPayable; Debt=$row.Debt; Equity=$row.Equity; Residual=$row.Residual}
            })
            $balances | Export-Csv (Join-Path $PSScriptRoot "03-refute-$id-balances.csv") -NoTypeInformation -Encoding UTF8
        }
        [pscustomobject]@{Mode=$mode; ID=$id; Name=$case.Name; Prob=$case.Prob; Price=$base.Price; Low=(Price $lowRows ([double]$discount-.01) $lowerR).Price; High=(Price $highRows ([double]$discount+.01) $higherR).Price; NoBorrow=(Price $free ([double]$discount) $baseR 0.).Price; Peak=(Price $peakRows ([double]$discount) $baseR).Price; PeakYear=$peak.P; Unfloored=$base.Price; P1=$rows[0].Revenue; P1EBIT=$rows[0].EBIT; NI1=$rows[0].NI; P2=$rows[1].Revenue; NI2=$rows[1].NI; P3=$rows[2].Revenue; P5=$rows[4].Revenue; P5Gap=$rows[4].Revenue/$case.Target5-1; P10=$rows[9].Revenue; P10Gap=$rows[9].Revenue/$case.Target10-1; Last=$rows[-1].P; LastRevenue=$rows[-1].Revenue; LastMargin=$rows[-1].Margin; LastGrowth=$rows[-1].Revenue/$rows[-2].Revenue-1; Return=$baseR; PVForecast=$base.PVForecast; PVTerminal=$base.PVTerminal; TerminalNOPAT=$base.TerminalNOPAT; TerminalNI=$base.TerminalNI; TerminalInvestment=$base.TerminalInvestment; TerminalOCF=$base.TerminalOCF; StubGain=$rows[0].StubGain; FiscalCloud=$sales[0].FiscalCloud; FiscalServices=$sales[0].FiscalServices; Wins=$sales[0].Wins}
    }
})
$summary | Export-Csv (Join-Path $PSScriptRoot '03-refute-rebuild.csv') -NoTypeInformation -Encoding UTF8
$summary | Format-Table Mode, ID, Price, Low, High, NoBorrow, Peak, P1, P2, P5, P10
foreach($mode in $modeList){
    $group=@($summary | Where-Object {$_.Mode -eq $mode})
    $weight=Sum @($group | ForEach-Object {$_.Prob})
    if([math]::Abs($weight-1) -gt 1e-12){throw 'Probability error.'}
    $value=Sum @($group | ForEach-Object {$_.Prob*$_.Price})
    $rounded=Sum @($group | ForEach-Object {$_.Prob*[math]::Round($_.Price,2)})
    Write-Output ("{0}: weighted {1:F8}, from printed amounts {2:F8}" -f $mode,$value,$rounded)
}
Write-Output ('Q4 implied operating income {0:F3}, tail share {1:P3}, excess cash {2:F3}' -f $issuerQ4EBIT,$tail,$nonoperating)


