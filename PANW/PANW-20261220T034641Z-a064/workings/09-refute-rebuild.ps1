param([switch]$WriteResults)
$ErrorActionPreference = 'Stop'
# The original input knots are hypotheses under test. The prior calculation code and annual rows are not used.
. (Join-Path $PSScriptRoot '04-model-inputs.ps1')
$filed = @{ Fiscal27=14.545; Q2=3.540; Q1=3.445; Dec19=[datetime]'2026-12-19'; October31=[datetime]'2026-10-31'; Amounts=@(.817,1.009,.928,.902,.676); Tail=2.537; ClutchComparables=@(.117,.231,.635) }
$clutchEstimate=(@($filed.ClutchComparables | Sort-Object))[1]
$tolerance = 1e-8
$names = @('Hardware','Network','Cortex','Idira','Other','Applied')
$earlySegments = @('Network','Cortex','Idira','Other')
$operatingCostNames = @('Research','Selling','Admin','SBC')
$rates = @{ Growth=@(2,5,10,15,20); Operating=@(1,5,10,15,20) }
$source = $inputs.Opening
$marketable = $source.Liquid - $inputs.MinimumCash - $inputs.UnremittedReserve
$optionNature = $source.NoteFair - $source.NotePrincipal - $source.Hedge
$excessEquity = $marketable - $optionNature - $source.Contingent - $source.Patent
$opReceivables = $source.Trade + $source.CustomerFinance + $source.Commissions + $source.OtherWorkingAssets
$netLease = $source.LeaseAsset - $source.LeaseLiability
$operatingWorkingCapital = $opReceivables + $inputs.MinimumCash + $netLease - $source.DeferredRevenue - $source.OtherWorkingLiabilities
$netTangible = $source.FixedAssets
$netIntangible = $source.AcquiredIntangible
$invested = $operatingWorkingCapital + $netTangible + $netIntangible + $source.Goodwill
$creditMix = $source.NotePrincipal / $invested
$discount = [double]($inputs.Treasury + $inputs.ERP)

function ConvertTo-Rate($rateVector, [int]$period, $years) {
    $index = 0
    while($index -lt ($years.Count - 1) -and $period -gt $years[$index+1]) { $index++ }
    if($index -eq $years.Count - 1) { return [double]$rateVector[$index]/100.0 }
    $elapsed = $period - $years[$index]
    $interval = $years[$index+1] - $years[$index]
    return (($interval-$elapsed)*$rateVector[$index]+$elapsed*$rateVector[$index+1])/(100.0*$interval)
}

# Convert the filed fiscal-period estimates into date-matched calendar cash-flow years.
# The original model's relative weights for the undifferentiated tail are carried over.
$oldTail = $inputs.AcquiredAmortization[5..9]
$tailTotal=($oldTail|Measure-Object -Sum).Sum
$fiscalAmort=@($filed.Amounts)+@($oldTail|ForEach-Object { $_/$tailTotal*$filed.Tail })
$fiscalWindows = for($k=0;$k -lt $fiscalAmort.Count;$k++) {
    $end=[datetime]::new(2027+$k,8,1)
    $start=if($k -eq 0){$filed.October31.AddDays(1)}else{$end.AddYears(-1)}
    [pscustomobject]@{Start=$start;End=$end;Rate=$fiscalAmort[$k]/($end-$start).Days}
}
function Get-Amortization([datetime]$from,[datetime]$to) {
    $costs=foreach($row in $fiscalWindows) {
        $start=if($from -gt $row.Start){$from}else{$row.Start}
        $end=if($to -lt $row.End){$to}else{$row.End}
        if($end -gt $start){($end-$start).Days*$row.Rate}
    }
    return [double]($costs|Measure-Object -Sum).Sum
}
$elapsedAmort=Get-Amortization ($filed.October31.AddDays(1)) ($filed.Dec19.AddDays(1))
$rebuiltBookings=for($year=1;$year -le 20;$year++) {
    Get-Amortization ($filed.Dec19.AddYears($year-1).AddDays(1)) ($filed.Dec19.AddYears($year).AddDays(1))
}
if([math]::Abs($elapsedAmort+($rebuiltBookings|Measure-Object -Sum).Sum-$source.AcquiredIntangible) -gt $tolerance){throw 'Amortization does not reconcile to the SEC carrying value.'}

function Invoke-IndependentDCF($case, [double]$rate, [bool]$rebucket, [bool]$newCredit, $constantRatios, [double]$clutchCost=0.0) {
    $forecast=@{}
    $remainingFiscalQuarter = ([datetime]'2027-02-01' - $filed.Dec19.AddDays(1)).Days
    $nextFiscalQuarter = ($filed.Dec19.AddYears(1).AddDays(1) - [datetime]'2027-11-01').Days
    for($idx=0;$idx -lt $earlySegments.Count;$idx++) {
        $fiscalRemainder = $inputs.FY27[$idx] - $inputs.FY27Q1[$idx] - $inputs.FY27Q2[$idx]*(1-$remainingFiscalQuarter/92.0)
        $followingYear = ($inputs.FY27Q1[$idx]+$inputs.FY27Q2[$idx]*$nextFiscalQuarter/92.0)*(1+$case.FY28Early[$idx])
        $forecast[$earlySegments[$idx]]=$fiscalRemainder+$followingYear
    }
    $forecast.Hardware=$forecast.Network*$inputs.HardwareStartShare
    $forecast.Network-=$forecast.Hardware
    $forecast.Applied=$case.AppliedFirst
    $scheduledHardware=$forecast.Hardware
    $cursor=0.0
    $debtOutstanding=$source.NotePrincipal
    $equityCapital=$invested-$debtOutstanding
    $pne=$netTangible
    $operatingIntangible=$netIntangible
    if($rebucket){$operatingIntangible-=$elapsedAmort;$equityCapital-=$elapsedAmort}
    $growthAssets=$source.Goodwill
    $wc=$operatingWorkingCapital
    $creditCarry=0.0
    $lossCarry=0.0
    $sumPV=0.0
    $schedule=for($t=1;$t -le $case.Horizon;$t++) {
        if($t -gt 1) {
            foreach($part in $names) {
                $demand=ConvertTo-Rate $case.Volume[$part] $t $rates.Growth
                $pricing=ConvertTo-Rate $case.Price[$part] $t $rates.Growth
                $forecast[$part]+=$forecast[$part]*($demand+$pricing+$demand*$pricing)
            }
            if($case.AppliedRunoff -and $t -ge 6){$forecast.Applied=0.0}
            if($case.Name -eq 'Trust Break' -and $t -eq 3){$forecast.Network*=.98;$forecast.Cortex*=.99}
        }
        $priorHardware=$scheduledHardware
        $scheduledHardware=$forecast.Hardware
        if($inputs.CycleYears -contains $t){$scheduledHardware=[math]::Min([double]$priorHardware,[double]$scheduledHardware)*(1-$inputs.CycleContraction)}
        if($t -ge $case.Horizon-1){$scheduledHardware*=$inputs.NormalizedHardwareCycle}
        $recognized=@{}; foreach($name in $names){$recognized[$name]=$forecast[$name]}; $recognized.Hardware=$scheduledHardware
        $revenue=($recognized.Values|Measure-Object -Sum).Sum
        $directCost=@{};foreach($name in $names){$directCost[$name]=$recognized[$name]*(1-(ConvertTo-Rate $case.Gross[$name] $t $rates.Operating))}
        $operatingCost=@{};foreach($name in $operatingCostNames){$operatingCost[$name]=$revenue*(ConvertTo-Rate $case.Op[$name] $t $rates.Operating)}
        $gross=$revenue-($directCost.Values|Measure-Object -Sum).Sum
        $special=if($t -le $case.Special.Count){$case.Special[$t-1]}else{0.0}
        $fixedAdds=$revenue*(ConvertTo-Rate $case.Op.Capex $t $rates.Operating)
        $tangibleWriteoff=.30*$pne+.15*$fixedAdds
        $legacyWriteoff=if($rebucket){$rebuiltBookings[$t-1]}elseif($t -le $inputs.AcquiredAmortization.Count){$inputs.AcquiredAmortization[$t-1]}else{0.0}
        $dealWriteoff=if($t -le $inputs.NewAmortization.Count){$inputs.NewAmortization[$t-1]}else{0.0}
        $da=$tangibleWriteoff+$legacyWriteoff+$dealWriteoff
        $ebit=$gross-($operatingCost.Values|Measure-Object -Sum).Sum-$special-$da
        $components=@{}
        foreach($entry in $case.WC.Keys) { $components[$entry]=$revenue*(ConvertTo-Rate $case.WC[$entry] $t $rates.Operating) }
        $wcAssets=$revenue*(.066+.045)+$components.Trade+$components.Finance+$components.Commissions+$components.OtherAssets
        $wcLiabs=$revenue*.051+$components.Deferred+$components.OtherLiabilities
        if($null -ne $constantRatios -and $t -ge $constantRatios.P) {
            $ratio=$revenue/$constantRatios.Revenue
            $fixedAdds=$constantRatios.Capex*$ratio
            $da=$constantRatios.DA*$ratio
            $ebit=$constantRatios.EBIT*$ratio
            $wcAssets=$constantRatios.WCAssets*$ratio
            $wcLiabs=$constantRatios.OpLiabilities*$ratio
            $revisedAmort=[math]::Min([double]($legacyWriteoff+$dealWriteoff),[double]$da)
            $tangibleWriteoff=$da-$revisedAmort
        }else{$revisedAmort=$legacyWriteoff+$dealWriteoff}
        $balanceWC=$wcAssets-$wcLiabs
        $changeWC=$balanceWC-$wc
        $growthSpend=$revenue*(ConvertTo-Rate $case.Strategic $t $rates.Operating)
        $prepaidUse=if($t -le $inputs.PrepaidRelease.Count){$inputs.PrepaidRelease[$t-1]}else{0.0}
        $paidPrice=if($t -eq 1){$inputs.PurchaseGross-$inputs.PurchaseCash+$clutchCost}else{0.0}
        if($t -eq 1){$operatingIntangible+=$inputs.PurchaseIntangible}
        $otherSpend=$growthSpend+$paidPrice-$prepaidUse
        $newAssets=$fixedAdds-$da+$changeWC+$otherSpend
        $pne+=$fixedAdds-$tangibleWriteoff
        $operatingIntangible-=$revisedAmort
        $growthAssets+=$otherSpend
        if($t -eq 1){$growthAssets-=$inputs.PurchaseIntangible}
        $interestExpense=$case.DebtRate*$debtOutstanding
        $earningsBeforeTax=$ebit-$interestExpense
        if($t -le $inputs.TaxCredit.Count){$creditCarry+=$inputs.TaxCredit[$t-1]}
        $grossTax=$inputs.TaxRate*[math]::Max(0.0,[double]$earningsBeforeTax)
        if($earningsBeforeTax -lt 0){$lossCarry-=$earningsBeforeTax*$inputs.TaxRate}
        $useLosses=[math]::Min([double]$lossCarry,.80*$grossTax)
        $lossCarry-=$useLosses
        $useCredits=[math]::Min([double]$creditCarry,$grossTax-$useLosses)
        $creditCarry-=$useCredits
        $taxPaid=$grossTax-$useLosses-$useCredits
        if($t -eq 1){$taxPaid-=$source.DiscreteTaxReceivable}
        $incomeToCommon=$earningsBeforeTax-$taxPaid
        $incrementalDebt=0.0
        if($newCredit){$incrementalDebt=[math]::Max([double](-$debtOutstanding),[double]($creditMix*$newAssets))}
        $paidToOwners=$incomeToCommon-$newAssets+$incrementalDebt
        $debtOutstanding+=$incrementalDebt
        $equityCapital+=$incomeToCommon-$paidToOwners
        $opAssets=$wcAssets+$pne+$operatingIntangible+$growthAssets
        if([math]::Abs($opAssets-$wcLiabs-$debtOutstanding-$equityCapital) -gt $tolerance){throw "Independent balance sheet does not balance in $($case.Name) P$t"}
        $yoy=if($t -gt 1){$revenue/$cursor-1}else{$null}
        $cursor=$revenue
        $wc=$balanceWC
        $present=$paidToOwners/[math]::Pow(1+$rate,$t)
        $sumPV+=$present
        [pscustomobject][ordered]@{
            P=$t; End=$filed.Dec19.AddYears($t).ToString('yyyy-MM-dd'); Revenue=$revenue; Network=$recognized.Network+$recognized.Hardware+$recognized.Applied; Cortex=$recognized.Cortex; Idira=$recognized.Idira; Other=$recognized.Other; Applied=$recognized.Applied; Hardware=$recognized.Hardware; Growth=$yoy; Gross=$gross; Research=$operatingCost.Research; Selling=$operatingCost.Selling; Admin=$operatingCost.Admin; SBC=$operatingCost.SBC; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interestExpense; Tax=$taxPaid; NI=$incomeToCommon; Capex=$fixedAdds; DA=$da; LegacyAmort=$legacyWriteoff; WC=$changeWC; OtherReinvestment=$otherSpend; NetInvestment=$newAssets; NewDebt=$incrementalDebt; OwnerCF=$paidToOwners; PresentValue=$present; WCAssets=$wcAssets; OpAssets=$opAssets; OpLiabilities=$wcLiabs; Debt=$debtOutstanding; Equity=$equityCapital
        }
    }
    $last=$schedule[-1]
    $terminalNOPAT=$last.EBIT*(1+$inputs.TerminalGrowth)*(1-$inputs.TaxRate)
    $terminalInterestNet=$last.Debt*$case.DebtRate*(1-$inputs.TaxRate)
    $terminalInvest=$terminalNOPAT*$inputs.TerminalGrowth/($rate+$case.MoatSpread)
    $terminalOwners=$terminalNOPAT-$terminalInterestNet-$terminalInvest
    if($newCredit){$terminalOwners+=$terminalInvest*$creditMix}
    $pvTerminal=$terminalOwners/($rate-$inputs.TerminalGrowth)/[math]::Pow(1+$rate,$case.Horizon)
    return @{Schedule=$schedule; Value=($excessEquity+$sumPV+$pvTerminal)/$inputs.DilutedShares; PVTerminal=$pvTerminal; PVExplicit=$sumPV; TerminalCF=$terminalOwners; TerminalInvestment=$terminalInvest}
}

'Sources | filed FY27 guide midpoint {0:N3} | filed Q1 {1:N3} | Q2 midpoint {2:N3}' -f $filed.Fiscal27,$filed.Q1,$filed.Q2
'Note 8 calendarization | elapsed through valuation date {0:N6} | P1-P10 {1}' -f $elapsedAmort,(($rebuiltBookings[0..9]|ForEach-Object{'{0:N6}' -f $_}) -join ' / ')
'Clutch P1 estimate, median of completed PANW transaction terms: {0:N3}' -f $clutchEstimate
$prior=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '05-model-value.csv')
$beforeWeighted=0.0
$afterWeighted=0.0
$table=foreach($id in $scenarios.Keys) {
    $case=$scenarios[$id]
    $unchanged=Invoke-IndependentDCF $case $discount $false $true $null
    $calendar=Invoke-IndependentDCF $case $discount $true $true $null
    $rerun=Invoke-IndependentDCF $case $discount $true $true $null $clutchEstimate
    $old=($prior | Where-Object ID -eq $id)[0]
    if([math]::Abs($unchanged.Value - [double]$old.Price) -gt $tolerance){throw "Reproduction of $id did not match the original valuation."}
    $best=$rerun.Schedule|Sort-Object @{Expression='Margin';Descending=$true},@{Expression='P';Descending=$false}|Select-Object -First 1
    $minus=Invoke-IndependentDCF $case ($discount-.01) $true $true $null $clutchEstimate
    $plus=Invoke-IndependentDCF $case ($discount+.01) $true $true $null $clutchEstimate
    $none=Invoke-IndependentDCF $case $discount $true $false $null $clutchEstimate
    $peak=Invoke-IndependentDCF $case $discount $true $true $best $clutchEstimate
    $oldRound=[math]::Round($unchanged.Value,2)
    $newRound=[math]::Round($rerun.Value,2)
    $beforeWeighted+=$oldRound*$case.Probability
    $afterWeighted+=$newRound*$case.Probability
    if($WriteResults){$rerun.Schedule|Export-Csv -LiteralPath (Join-Path $PSScriptRoot "09-refute-$id.csv") -Encoding UTF8 -NoTypeInformation}
    [pscustomobject][ordered]@{ID=$id;Name=$case.Name;Probability=$case.Probability;Original=$oldRound;Rebuilt=$unchanged.Value;CalendarOnly=[math]::Round($calendar.Value,2);Corrected=$newRound;CorrectedFull=$rerun.Value;Minus100=$minus.Value;Plus100=$plus.Value;NoBorrow=$none.Value;HoldPeak=$peak.Value;PeakPeriod=$best.P;Year5=$rerun.Schedule[4].Revenue;Year10=$rerun.Schedule[9].Revenue;PVExplicit=$rerun.PVExplicit;PVTerminal=$rerun.PVTerminal;TerminalCF=$rerun.TerminalCF;P1Revenue=$rerun.Schedule[0].Revenue;P1NI=$rerun.Schedule[0].NI;P2Revenue=$rerun.Schedule[1].Revenue;P2NI=$rerun.Schedule[1].NI;Schedule=$rerun.Schedule}
}
$f=$inputs.Failure
$fAssets=$f.Cash+$f.TradeRecovery*$source.Trade+$f.FinanceRecovery*$source.CustomerFinance+$f.AssetRecovery*$source.FixedAssets+$f.IPBid
$fLiabs=$source.NotePrincipal+$f.Secured+$f.CloudClaims+$f.CustomerRefunds+$f.LeaseClaims+$f.Litigation+$f.TaxAndEmployee+$f.Admin
$fUnfloored=($fAssets-$fLiabs)/[math]::Pow(1+$discount,$f.Year)/$inputs.DilutedShares
$table=@($table)+@([pscustomobject]@{ID='F';Name='Formal Restructuring';Probability=.01;Original=0.0;Rebuilt=0.0;Corrected=0.0;Minus100=0.0;Plus100=0.0;NoBorrow=0.0;HoldPeak=0.0;P1Revenue=0.0;P1NI=0.0;P2Revenue=0.0;P2NI=0.0})
'F recovery independently rebuilt | assets {0:N6} | claims {1:N6} | unfloored/share {2:N6}' -f $fAssets,$fLiabs,$fUnfloored
$table|Format-Table ID,Original,Rebuilt,Corrected,Minus100,Plus100,NoBorrow,HoldPeak,Year5,Year10,PVExplicit,PVTerminal,P1Revenue,P1NI,P2Revenue,P2NI -AutoSize|Out-String -Width 280
'Weighted using published cents | original {0:N5} | corrected {1:N5}' -f $beforeWeighted,$afterWeighted
if([math]::Abs(($table|Measure-Object -Property Probability -Sum).Sum-1) -gt $tolerance){throw 'Probability sum is not one.'}
if($WriteResults){$table|Select-Object * -ExcludeProperty Schedule|Export-Csv -LiteralPath (Join-Path $PSScriptRoot '09-refute-values.csv') -Encoding UTF8 -NoTypeInformation}
