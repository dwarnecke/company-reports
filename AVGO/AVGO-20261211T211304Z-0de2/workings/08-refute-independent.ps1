param([switch]$Export)
$ErrorActionPreference='Stop'

# Reuse input declarations only. The published functions and schedules are not used in the rebuild.
$inputFile=Join-Path $PSScriptRoot '03-model-dcf.ps1'
$driverText=Get-Content -LiteralPath $inputFile -Raw
$first=$driverText.IndexOf('$assumptions=@{')
$last=$driverText.IndexOf('$Scans=@(')
$Overrides=@{}
. ([scriptblock]::Create($driverText.Substring($first,$last-$first)))
$driver=$assumptions

# SEC Dec 9 Exhibit 99.1, USD bn. Operating expense and cash flow must use the same depreciation.
$actualDep=[decimal]0.669
$actualSales=[decimal]106.531
$historicalDepRate=$actualDep/$actualSales
$reportedCost=[decimal]27.542
$reportedCash=[decimal]28.624
$reportedDebt=[decimal]57.223
$reportedEquity=[decimal]112.488
$publishedPrice=@{A=301.57;B=491.68;C=202.25;D=267.36;E=125.90;F=157.69;G=0}
$size=@{A=@(250,320);B=@(360,520);C=@(170,200);D=@(235,295);E=@(105,125);F=@(140,165)}
$keys=@('A','B','C','D','E','F','G')

function Accumulate([decimal]$x,[int]$n) {
    $total=[decimal]1
    foreach($step in 1..$n){$total*=$x}
    $total
}
function Check([decimal]$delta,[string]$label){
    if([math]::Abs($delta) -gt [decimal]0.000000001){throw "$label failed: $delta"}
}
Check (121/(Accumulate ([decimal]1.10) 2)-100) 'PV test'
Check ($driver.Cash-$reportedCash) 'Cash source'
Check ($driver.BookDebt-$reportedDebt) 'Debt source'
Check ($driver.BookEquity-$reportedEquity) 'Equity source'

$daysRun=([datetime]'2026-12-11'-[datetime]'2026-11-01').Days
$daysNext=([datetime]'2027-12-11'-[datetime]'2027-10-31').Days
$excessOnBalanceSheet=$reportedCash-[decimal]6-[decimal]1.606
$excessAtDate=$excessOnBalanceSheet+([decimal]13.344-[decimal]2.041)*$daysRun/91-1
$lending=$reportedDebt/($reportedDebt+$reportedEquity-$excessOnBalanceSheet)
$openingWC=[decimal]19.910+5.733+12.781-6.243-1.850-14.739+1.50
$initialPPE=[decimal]3.908+0.42-0.09
$acqOpening=[decimal]24.532-0.87
$lockedOperating=[decimal]97.995+9.720-10.660+1.606+1+2.186
$initialCapital=$openingWC+$initialPPE+$acqOpening+$lockedOperating+6+0.40-2.186
$r=[decimal]0.0493+[decimal]0.0462
$g=[decimal]0.0375
$shares=[decimal]4.882
$publishedRaw=Import-Csv (Join-Path $PSScriptRoot '06-model-valuations.csv')

function Get-Prices([string]$id,[decimal]$discount,[bool]$correct,[string]$test){
    $case=$inputData[$id]
    $weight=[decimal]$case.Probability
    if($id -eq 'G'){
        $deficit=[decimal]89-61-$reportedDebt
        $raw=$deficit/(Accumulate (1+$discount) 4)/$shares
        return [pscustomobject]@{ID=$id;Name=$case.Name;Weight=$weight;Value=[decimal][math]::Max(0,$raw);Raw=$raw;Schedule=@()}
    }
    $debt=$reportedDebt
    $bsEquity=$initialCapital-$debt
    $ppe=$initialPPE
    $intang=$acqOpening
    $wc=$openingWC
    $depCash=[decimal]6
    $vendor=[decimal]0.40
    $accrued=[decimal]2.186
    $notes=[decimal]0
    $pv=[decimal]0
    $sub=@{}
    $lastRevenue=$actualSales
    $levels=@()
    $l=$lending
    if($test -eq 'NoNewDebt'){$l=[decimal]0}
    foreach($n in 1..$case.Years){
        $j=[math]::Min($n-1,9)
        if($n -eq 1){
            $bridge=@(for($k=0;$k -lt 3;$k++){[decimal]$case.Guide[$k]+([decimal]$case.NextQ1[$k]*$daysNext-$driver.ExistingFQ1[$k]*$daysRun)/91})
            $otherSW=[decimal]31.634*0.35*1.026
            $revParts=@{X=$bridge[0]*0.75;Net=$bridge[0]*0.25;Traditional=$bridge[1]; VMW=$bridge[2]-$otherSW; Other=$otherSW }
        } elseif($n -le 10) {
            $k=$n-2
            $p=$driver.ASP; $h=$driver.Attach; $sv=$driver.VMwareVolume; $sp=$driver.VMwarePrice
            if($case.ASP){$p=$case.ASP}
            if($case.Attach){$h=$case.Attach}
            if($case.SWV){$sv=$case.SWV}
            if($case.SWP){$sp=$case.SWP}
            $legacyScale=[decimal]1
            if($case.LegacyScale){$legacyScale=[decimal]$case.LegacyScale}
            $units=[decimal]$case.V[$k]
            $revParts=@{
                X=[decimal]43.5*$units*[decimal]$p[$k]
                Net=[decimal]43.5*$units*[decimal]$h[$k]
                Traditional=[decimal]16.897*$driver.LegacyVolume[$k]*$driver.LegacyContent[$k]*$legacyScale
                VMW=[decimal]31.634*0.65*[decimal]$sv[$k]*[decimal]$sp[$k]
                Other=[decimal]31.634*0.35*(Accumulate ([decimal]1.026) $n)
            }
        } else {
            $smooth=$g+[decimal]0.023-[decimal]0.0023*($n-11)
            switch($n){14{$smooth=[decimal]-0.13};15{$smooth=[decimal]0.115};16{$smooth=[decimal]0.085}}
            $revParts=@{
                X=$sub.X*(1+$smooth)
                Net=$sub.Net*(1+$smooth+[decimal]0.003)
                Traditional=$sub.Traditional*[decimal]1.030
                VMW=$sub.VMW*[decimal]1.035
                Other=$sub.Other*[decimal]1.026
            }
        }
        $sub=$revParts
        $ai=$sub.X+$sub.Net
        $chips=$ai+$sub.Traditional
        $soft=$sub.VMW+$sub.Other
        $sales=$chips+$soft
        $yieldShock=$driver.CycleCost[$j]
        switch($n){14{$yieldShock=[decimal]0.032};15{$yieldShock=[decimal]0.011}}
        $scenarioDirect=[decimal]0
        if($n -ge 3){
            switch($id){C{$scenarioDirect=[decimal]0.042};E{$scenarioDirect=[decimal]0.067};F{$scenarioDirect=[decimal]0.045}}
        }
        if($id -eq 'B' -and $n -ge 6){$scenarioDirect=[decimal]-0.015}
        $directChip=$ai*($driver.YieldCost[$j]+$driver.SystemCost[$j]+[decimal]0.026+$yieldShock+$scenarioDirect+[decimal]0.01*$j/9)+$sub.Traditional*([decimal]0.305+$yieldShock)
        $softwareRate=[decimal]0.072
        if($id -eq 'D' -and $n -ge 3){$softwareRate+=[decimal]0.04}
        $directSoftware=$sub.VMW*$softwareRate+$sub.Other*[decimal]0.11
        $engineering=[decimal]6.4*(Accumulate ([decimal]1.045) $n)+[decimal]0.021*$chips+[decimal]0.014*$soft
        $admin=[decimal]2.20*(Accumulate ([decimal]1.04) $n)+[decimal]0.003*$chips+[decimal]0.028*$soft
        if($id -eq 'D' -and $n -ge 3 -and $n -le 7){$admin+=[decimal]0.85}
        $sbc=[decimal]5.55*(Accumulate ([decimal]1.033) $n)+[decimal]0.022*$sales
        $amort=[decimal]0
        if($n -le 10){$amort=[math]::Min($intang,$driver.Amortization[$j])}
        $capexRatio=$driver.CapitalRatio[$j]
        if($id -eq 'B'){$capexRatio+=[decimal]0.0025}
        $capex=$sales*$capexRatio
        $depreciation=[decimal]0.175*$ppe+[decimal]0.0825*$capex
        $ebit=$sales-$directChip-$directSoftware-$engineering-$admin-$sbc-$amort
        $embedded=$sales*$historicalDepRate
        if($correct){$ebit += $embedded-$depreciation}
        $collection=$driver.AIDays[$j]
        $storage=$driver.StockDays[$j]
        if($n -eq 14){$collection+=10;$storage+=15}
        $contractFinancing=[decimal]0.245
        if($id -eq 'D' -and $n -ge 3){$contractFinancing=[decimal]0.188}
        $receivable=($ai*$collection+$sub.Traditional*52+$soft*36)/365
        $inventory=$directChip*$storage/365
        $suppliers=$directChip*$driver.PayableDays[$j]/365
        $workingClose=$receivable+$inventory-$suppliers+$soft*([decimal]0.18-$contractFinancing)+$chips*[decimal]0.009-$sales*[decimal]0.019
        if($n -eq $case.Freeze){
            $hold=@{EBIT=$ebit/$sales; Capex=$capex/$sales; AmortDep=($amort+$depreciation)/$sales; WC=$workingClose/$sales}
        }
        if($test -eq 'Held' -and $n -gt $case.Freeze){
            $ebit=$sales*$hold.EBIT
            $capex=$sales*$hold.Capex
            $depreciation=$sales*$hold.AmortDep-$amort
            $workingClose=$sales*$hold.WC
        }
        $vendorClose=[decimal]$case.Prepay[$j]-[decimal]$case.Deposit[$j]
        if($n -eq 10){$period10=$sales}
        if($n -gt 10){$vendorClose*=$sales/$period10}
        $liquidMin=[math]::Max([decimal]6,$sales*[decimal]0.022)
        $oldTax=[decimal]0
        if($n -eq 1){$oldTax=$accrued}
        $funded=[decimal]0; $recouped=[decimal]0; $writeOff=[decimal]0; $loss=[decimal]0
        if($id -eq 'F'){$funded=$FDraw[$j];$recouped=$FRepay[$j];$writeOff=$FImpair[$j];$loss=$FCall[$j]+$FLossOnSupply[$j]}
        $wcInv=$workingClose-$wc
        $miscInv=($vendorClose-$vendor)+($funded-$recouped)+($liquidMin-$depCash)+$oldTax
        $bookDA=$depreciation+$amort
        $netInv=$wcInv+$miscInv+$capex-$bookDA
        $rate=$driver.Interest[$j]
        $changeDebt=$l*$netInv
        if($id -eq 'F' -and $n -in 2,3,4,5){
            $rate+=[decimal]0.0125
            $changeDebt=[decimal]0
            if($n -eq 3 -and $test -ne 'NoNewDebt'){$changeDebt=[decimal]3}
        }
        $interest=$rate*$debt
        $taxRate=[decimal]0.155+[decimal]0.035*[math]::Min($n-1,5)/5
        $tax=($ebit-$interest)*$taxRate
        $ni=$ebit-$interest-$tax-$loss-$writeOff
        $flow=$ni+$writeOff+$bookDA-$capex-$wcInv-$miscInv+$changeDebt
        $pv+=$flow/(Accumulate (1+$discount) $n)
        $accrued-=$oldTax
        $intangibleClose=$intang-$amort
        $ppeClose=$ppe+$capex-$depreciation
        $noteClose=$notes+$funded-$recouped-$writeOff
        $capital=$lockedOperating+$intangibleClose+$ppeClose+$noteClose+$workingClose+$vendorClose+$liquidMin-$accrued
        $debtClose=$debt+$changeDebt
        $equityClose=$bsEquity+$ni-$flow
        $residual=$capital-$debtClose-$equityClose
        Check $residual "$id P$n operating balance sheet"
        $levels += [pscustomobject]@{
            ID=$id; Period=$n; Revenue=$sales; XPU=$sub.X; Network=$sub.Net; Chips=$chips; Software=$soft; EBIT=$ebit; Margin=$ebit/$sales; Growth=$sales/$lastRevenue-1; Interest=$interest; Tax=$tax; NI=$ni; DA=$bookDA; Capex=$capex
            EmbeddedDep=$embedded; ProjectedDep=$depreciation; Adjustment=($embedded-$depreciation); WCInvestment=$wcInv; Other=$miscInv; NetInvest=$netInv; DebtRaised=$changeDebt; FCFE=$flow; Capital=$capital; Debt=$debtClose; Equity=$equityClose; Residual=$residual
        }
        $lastRevenue=$sales
        $debt=$debtClose;$bsEquity=$equityClose;$intang=$intangibleClose;$ppe=$ppeClose;$notes=$noteClose;$wc=$workingClose;$vendor=$vendorClose;$depCash=$liquidMin
    }
    $terminalEBIT=$levels[-1].EBIT*(1+$g)
    $nopat=$terminalEBIT*[decimal]0.81
    $terminalNetInv=$nopat*$g/[decimal]0.14
    $terminalInterest=$debt*[decimal]0.053
    $termIncome=($terminalEBIT-$terminalInterest)*[decimal]0.81
    $terminalCash=$termIncome-(1-$l)*$terminalNetInv
    $terminal=$terminalCash/($discount-$g)
    $terminalPV=$terminal/(Accumulate (1+$discount) $case.Years)
    $raw=($pv+$terminalPV+$excessAtDate)/$shares
    return [pscustomobject]@{
        ID=$id;Name=$case.Name;Weight=$weight;Value=[math]::Max([decimal]0,$raw);Raw=$raw;RevenueP1=$levels[0].Revenue;RevenueP5=$levels[4].Revenue;RevenueP10=$levels[9].Revenue;TerminalNOPAT=$nopat
        TerminalNetInvest=$terminalNetInv; TerminalEBIT=$terminalEBIT; TermIncome=$termIncome; TerminalInterest=$terminalInterest; TerminalBorrow=$l*$terminalNetInv; TerminalCF=$terminalCash; TerminalValue=$terminal; PV=$pv; PVTerminal=$terminalPV
        LastMargin=$levels[-1].Margin; Schedule=$levels
    }
}

$backCheck=@(foreach($id in $keys){Get-Prices $id $r $false 'Base'})
$fixed=@(foreach($id in $keys){Get-Prices $id $r $true 'Base'})
$oldSens=Import-Csv (Join-Path $PSScriptRoot '06-model-sensitivities.csv')
$oldRows=Import-Csv (Join-Path $PSScriptRoot '06-model-schedules.csv')
$tests=@(for($i=0;$i -lt $keys.Count;$i++){
    $id=$keys[$i]
    $record=$backCheck[$i]
    $baseline=$publishedRaw | Where-Object ID -eq $id
    Check ($record.Raw-[decimal]$baseline.Unfloored) "$id old unrounded value"
    Check ([math]::Round($record.Value,2)-[decimal]$publishedPrice[$id]) "$id printed value"
    $baselineSens=$oldSens | Where-Object ID -eq $id
    if($id -ne 'G'){
        foreach($line in $record.Schedule){
            $old=$oldRows | Where-Object { $_.ID -eq $id -and [int]$_.Period -eq $line.Period }
            Check ($line.Revenue-[decimal]$old.Revenue) "$id P$($line.Period) revenue"
            Check ($line.FCFE-[decimal]$old.OwnerCF) "$id P$($line.Period) FCFE"
            Check ($line.Capital-[decimal]$old.InvestedCapital) "$id P$($line.Period) operating capital"
        }
        Check ($record.TerminalNetInvest-[decimal]$baseline.TerminalInvestment) "$id terminal investment"
        $gap5=$record.RevenueP5/[decimal]$size[$id][0]-1
        $gap10=$record.RevenueP10/[decimal]$size[$id][1]-1
        if([math]::Abs($gap5) -gt [decimal]0.25 -or [math]::Abs($gap10) -gt [decimal]0.25){throw "Research size trigger for $id"}
    }
    Check ((Get-Prices $id ($r-[decimal]0.01) $false 'Base').Value-[decimal]$baselineSens.Minus100bp) "$id old lower rate"
    Check ((Get-Prices $id ($r+[decimal]0.01) $false 'Base').Value-[decimal]$baselineSens.Plus100bp) "$id old upper rate"
    Check ((Get-Prices $id $r $false 'NoNewDebt').Value-[decimal]$baselineSens.NoNewDebt) "$id old no borrowing"
    Check ((Get-Prices $id $r $false 'Held').Value-[decimal]$baselineSens.Held) "$id old held ratios"
    [pscustomobject]@{
        ID=$id; P=$record.Weight; Before=[math]::Round($record.Value,2); After=[math]::Round($fixed[$i].Value,2); BeforeExact=$record.Value; AfterExact=$fixed[$i].Value
        Lower=[math]::Round((Get-Prices $id ($r-[decimal]0.01) $true 'Base').Value,2)
        Upper=[math]::Round((Get-Prices $id ($r+[decimal]0.01) $true 'Base').Value,2)
        NoBorrow=[math]::Round((Get-Prices $id $r $true 'NoNewDebt').Value,2)
        Held=[math]::Round((Get-Prices $id $r $true 'Held').Value,2)
    }
})
$oldTotal=[decimal]0;$finalTotal=[decimal]0;$weights=[decimal]0
foreach($test in $tests){
    $weights+=$test.P;$oldTotal+=$test.P*$test.Before;$finalTotal+=$test.P*$test.After
    if($test.P -ge [decimal]0.10 -and ($test.P % [decimal]0.05) -ne 0){throw "Unexpected probability increment"}
    if(($test.P % [decimal]0.01) -ne 0){throw "Probability too precise"}
}
Check ($weights-1) 'Probability'
$tests | Format-Table ID,P,Before,After,Lower,Upper,NoBorrow,Held
'Published weighted {0:F2}, corrected weighted {1:F2}, from printed cents.' -f $oldTotal,$finalTotal
'Opening capital {0:F3}; excess {1:F6}; L {2:P6}; total periods {3}' -f $initialCapital,$excessAtDate,$lending,(@($fixed | ForEach-Object Schedule).Count)
if($Export){
    $tests | Export-Csv (Join-Path $PSScriptRoot '08-refute-valuations.csv') -NoTypeInformation
    $backCheck | Select-Object * -ExcludeProperty Schedule | Export-Csv (Join-Path $PSScriptRoot '08-refute-original-rebuild.csv') -NoTypeInformation
    $fixed | Select-Object * -ExcludeProperty Schedule | Export-Csv (Join-Path $PSScriptRoot '08-refute-terminal.csv') -NoTypeInformation
    $fixed | ForEach-Object Schedule | Where-Object {$_} | Export-Csv (Join-Path $PSScriptRoot '08-refute-schedules.csv') -NoTypeInformation
}
