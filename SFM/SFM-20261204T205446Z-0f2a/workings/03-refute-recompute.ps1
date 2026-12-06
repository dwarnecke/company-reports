param([switch]$WriteFiles)

$ErrorActionPreference = 'Stop'

# Load only the published scenario input declarations, never a model function or CSV.
$modelPath = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$tree = [System.Management.Automation.Language.Parser]::ParseFile($modelPath,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw ($parseErrors | Out-String) }
foreach ($name in @('inputs','cases')) {
    $declaration = $tree.EndBlock.Statements | Where-Object {
        $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and $_.Left.Extent.Text -eq '$'+$name
    } | Select-Object -First 1
    if (!$declaration) { throw "Missing model driver declaration $name" }
    . ([scriptblock]::Create($declaration.Extent.Text))
}

# USD millions. Filings, Oct. 28 presentation slide 10, Treasury and NYU Stern.
$source = @{
    PriorSales=[decimal]8806.159; YtdSales=[decimal]6959.703; YtdOperating=[decimal]542.266
    Cash=[decimal]228.664; Restricted=[decimal]2.595; AR=[decimal]31.539; Inventory=[decimal]440.434
    Prepaid=[decimal]35.229; AP=[decimal]224.740; Accrual=[decimal]272.845; WageDue=[decimal]65.501
    Equipment=[decimal]1246.011; LeaseAsset=[decimal]1863.438; LeaseDue=[decimal]2102.475
    Goodwill=[decimal]381.750; Intangible=[decimal]208.215; OtherAsset=[decimal]23.781
    OtherDue=[decimal]44.656; DeferredTax=[decimal]86.430; OpeningEquity=[decimal]1529.328
    FinanceCurrent=[decimal]3.509; FinanceLong=[decimal]129.577
    BasicShares=[decimal]92.232635; OptionDilution=[decimal]0.327; RestrictedDilution=[decimal]0.105
    PerformanceDilution=[decimal]0.106; SalesGuide=[decimal]0.043; AnnualEBIT=[decimal]605
    ExtraWeekSales=[decimal]190; ExtraWeekEbit=[decimal]20; AnnualCapex=[decimal]310; YtdCapex=[decimal]275
    Treasury=[decimal]0.0508; Premium=[decimal]0.0462
    QuarterStoreCount=504; DecemberStoreCount=512; Fiscal26EndingStores=519
}
$sizes = @{A=@(15500,23000); B=@(13800,19000); C=@(10600,12200); D=@(7900,9600)}
$published = @{A=[decimal]132.70; B=[decimal]82.22; C=[decimal]43.28; D=[decimal]6.81; E=[decimal]0}
$debtAtDate=$source.FinanceCurrent+$source.FinanceLong
$shares=$source.BasicShares+$source.OptionDilution+$source.RestrictedDilution+$source.PerformanceDilution
$discountRate=$source.Treasury+$source.Premium
$fullRegularSales=$source.PriorSales*(1+$source.SalesGuide)
$q4RegularSales=$fullRegularSales-$source.YtdSales
$q4RegularEbit=$source.AnnualEBIT-$source.YtdOperating
$q4Capex=$source.AnnualCapex-$source.YtdCapex
$daysToDate=([datetime]'2026-12-04'-[datetime]'2026-09-27').Days
$regularDaysLeft=([datetime]'2026-12-27'-[datetime]'2026-12-04').Days
$nextFiscalFraction=[decimal](([datetime]'2027-12-04'-[datetime]'2027-01-03').Days)/364
$bridgeFraction=[decimal]$daysToDate/91
$stubFraction=[decimal]$regularDaysLeft/91
$requiredCash=$inputs.CashMinimum
$taxRate=$inputs.Tax
$debtRate=$inputs.RefinancingRate
$bridgeNI=($q4RegularEbit*$bridgeFraction-$debtAtDate*$debtRate*$daysToDate/365)*(1-$taxRate)
$preValuationCashMove=$bridgeNI+($inputs.Q4Dep+$inputs.Q4Sbc+$inputs.Q4WcRelease-$q4Capex)*$bridgeFraction-$inputs.BuybacksThroughDate
$excessCash=$source.Cash+$preValuationCashMove-$requiredCash
$debtFraction=$debtAtDate/($debtAtDate+$source.OpeningEquity-$source.Cash+$requiredCash)
$stubSales=$q4RegularSales*$stubFraction+$source.ExtraWeekSales
$stubEbit=$q4RegularEbit*$stubFraction+$source.ExtraWeekEbit

if ([decimal]::Round([decimal]100 / ([decimal]1.10 * [decimal]1.10),6) -ne [decimal]82.644628) { throw 'Decimal check failed' }

function Read-Phase($values,[int]$t) {
    $at=@(1,3,5,7,10,15,20)
    $right=1
    while ($t -gt $at[$right]) { $right++ }
    $left=$right-1
    $periodLength=[decimal]($at[$right]-$at[$left])
    return (([decimal]$values[$left]*($at[$right]-$t)+[decimal]$values[$right]*($t-$at[$left]))/$periodLength)
}

function Compare-Price($branch, [decimal]$rate, [bool]$correctWeek, [bool]$stopBorrowing=$false, [bool]$holdRatios=$false) {
    $debt=$debtAtDate
    $openingAp=$source.AP+$inputs.Q4WcRelease*$bridgeFraction
    $permanentOpAssets=$source.Goodwill+$source.Intangible+$source.OtherAsset+$source.Restricted
    $permanentOpLiabs=$source.OtherDue+$source.DeferredTax
    $leaseTiming=$source.LeaseDue-$source.LeaseAsset
    $equipment=$source.Equipment+($q4Capex-$inputs.Q4Dep)*$bridgeFraction
    $working=$requiredCash+$source.AR+$source.Inventory+$source.Prepaid-$source.Restricted-$openingAp-$source.Accrual-$source.WageDue
    $equity=$source.OpeningEquity+$bridgeNI+$inputs.Q4Sbc*$bridgeFraction-$inputs.BuybacksThroughDate-$excessCash
    if ([math]::Abs([decimal]($working+$equipment+$permanentOpAssets-$permanentOpLiabs-$leaseTiming-$debt-$equity)) -gt [decimal]0.000001) {
        throw 'Opening balance check failed'
    }
    [decimal]$fraction=$debtFraction
    if ($stopBorrowing) { $fraction=0 }
    $marginalReturn=$rate
    if ($branch.Moat) { $marginalReturn=$inputs.MoatReturn }
    $g=$inputs.Growth
    $newCapitalFraction=$g/$marginalReturn
    $stores=[decimal[]]@(415,($source.Fiscal26EndingStores-415))
    $lastOpen=[decimal[]]@(30,13)
    $earlierOpen=[decimal[]]@(26,11)
    [decimal]$trips=$inputs.WeeklyMatureStoreSales/$inputs.TicketVolumeAnchor
    [decimal]$ticket=$inputs.InitialTicket
    [decimal]$storeBuild=$inputs.OpeningCapex
    [decimal]$hourly=$inputs.Wage
    [decimal]$rentPerStore=$inputs.RentPerStore
    [decimal]$lossBank=0
    [decimal]$pv=0
    [decimal]$discountFactor=1
    $prevSales=$fullRegularSales
    $rows=[System.Collections.Generic.List[object]]::new()
    $freezeReference=$null
    for ($t=1; $t -le $branch.Years; $t++) {
        $i=$t-1
        [decimal]$timing=1
        if ($t -eq 1) { $timing=$nextFiscalFraction }
        $open=[decimal]$branch.Opens[$i]
        $close=[decimal]$branch.Closes[$i]
        $newRemote=$open*[decimal]$branch.Remote[$i]*$timing
        $opens=[decimal[]]@(($open*$timing-$newRemote),$newRemote)
        $firstLocalClose=$close*$stores[0]/($stores[0]+$stores[1])
        $closes=[decimal[]]@($firstLocalClose,($close-$firstLocalClose))
        $age2=1-$inputs.CohortSecond
        $age3=1-$inputs.CohortThird
        $salesEquivalent=for ($j=0;$j -lt 2;$j++) {
            $stores[$j]-$closes[$j]/2+$opens[$j]*$inputs.OpeningContribution-$lastOpen[$j]*$age2-$earlierOpen[$j]*$age3
        }
        $distant=Read-Phase $branch.RemoteProductivity $t
        $trips*=1+[decimal]$branch.Trips[$i]
        $ticket*=1+[decimal]$branch.Ticket[$i]
        if ($t -gt 1) {
            $storeBuild*=1+$inputs.EquipmentInflation
            $hourly*=1+$inputs.WageEscalation
            $rentPerStore*=1+$inputs.RentEscalation
        }
        $productivity=$salesEquivalent[0]+$salesEquivalent[1]*$distant
        $storeWeeks=52*$timing*($stores[0]+$stores[1]+($opens[0]+$opens[1]-$close)/2)
        $checkouts=$productivity*$trips*52*$timing/1000000
        $sales=$checkouts*$ticket
        $merch=$sales*(Read-Phase $branch.Merchandise $t)
        $shrink=$sales*(Read-Phase $branch.Shrink $t)
        $freight=$sales*(Read-Phase $branch.Freight $t)
        $labor=$storeWeeks*(Read-Phase $branch.Hours $t)*$hourly/1000000
        $rent=$storeWeeks*$rentPerStore/52
        $otherStore=$sales*(Read-Phase $branch.OtherStore $t)
        $central=$sales*(Read-Phase $branch.Central $t)
        $closure=$sales*(Read-Phase $branch.Closure $t)
        $grossCapex=($opens[0]+$opens[1])*$storeBuild+$sales*$inputs.Maintenance+(Read-Phase $branch.DC $t)*$timing
        $depreciation=$timing*($equipment*$inputs.DepRate+$grossCapex*$inputs.DepNew)
        $ebit=$sales-($merch+$shrink+$freight+$labor+$rent+$otherStore+$central+$closure+$depreciation)
        if ($t -eq 1) {
            $depreciation+=$inputs.Q4Dep*$stubFraction
            if ($correctWeek) { $depreciation+=$inputs.Q4Dep/13 }
            $ebit+=$stubEbit
            $sales+=$stubSales
            $checkouts+=$stubSales/$inputs.TicketVolumeAnchor
            $grossCapex+=$q4Capex*$stubFraction
            $merch+=$stubSales*[decimal]0.584; $shrink+=$stubSales*[decimal]0.024
            $freight+=$stubSales*[decimal]0.019; $labor+=$stubSales*[decimal]0.180
            $rent+=$stubSales*[decimal]0.037; $otherStore+=$stubSales*[decimal]0.044
            $closure+=$stubSales*[decimal]0.002
            $central=$sales-($merch+$shrink+$freight+$labor+$rent+$otherStore+$closure+$depreciation+$ebit)
        }
        $landed=$merch+$shrink+$freight
        $curr=[ordered]@{
            Cash=$sales*$requiredCash/$fullRegularSales; AR=$sales*[decimal]0.0037
            Inventory=$landed*$inputs.InventoryDays/365; Prepaid=$sales*[decimal]0.0035
            AP=$landed*$inputs.PayableDays/365; Accrual=$sales*[decimal]0.030; WageDue=$labor*[decimal]0.040
        }
        $nwc=$curr.Cash+$curr.AR+$curr.Inventory+$curr.Prepaid-$curr.AP-$curr.Accrual-$curr.WageDue
        if ($t -eq $branch.PreFade) {
            $freezeReference=@{Sales=$sales; EBIT=$ebit; Capex=$grossCapex; DA=$depreciation; WC=$curr}
        }
        if ($t -gt $branch.PreFade) {
            if ($holdRatios) {
                $salesRatio=$sales/$freezeReference.Sales
                $ebit=$freezeReference.EBIT*$salesRatio
                $grossCapex=$freezeReference.Capex*$salesRatio
                $depreciation=$freezeReference.DA*$salesRatio
                foreach ($key in @('Cash','AR','Inventory','Prepaid','AP','Accrual','WageDue')) { $curr[$key]=$freezeReference.WC[$key]*$salesRatio }
                $nwc=$curr.Cash+$curr.AR+$curr.Inventory+$curr.Prepaid-$curr.AP-$curr.Accrual-$curr.WageDue
            } else {
                $allocation=$newCapitalFraction*(1-$taxRate)*[decimal]($t-$branch.PreFade)/($branch.Years-$branch.PreFade)
                $renewal=($allocation*$ebit-($grossCapex-$depreciation+$nwc-$working))/(1-(1-$allocation)*$inputs.DepNew)
                if ($renewal -gt 0) {
                    $grossCapex+=$renewal
                    $depreciation+=$renewal*$inputs.DepNew
                    $ebit-=$renewal*$inputs.DepNew
                }
            }
        }
        $workingFlow=$nwc-$working
        $investment=$grossCapex-$depreciation+$workingFlow
        $newDebt=[math]::Max([decimal](-$debt),[decimal]($fraction*$investment))
        $interest=$debt*$debtRate
        $pretax=$ebit-$interest
        $taxable=[math]::Max([decimal]0,[decimal]$pretax)
        $lossUsed=[math]::Min([decimal]$lossBank,[decimal]($taxable*[decimal]0.8))
        $tax=($taxable-$lossUsed)*$taxRate
        $lossBank=$lossBank-$lossUsed-[math]::Min([decimal]0,[decimal]$pretax)
        $ni=$pretax-$tax
        $owner=$ni-$investment+$newDebt
        $equity+=$ni-$owner; $debt+=$newDebt; $equipment+=$grossCapex-$depreciation; $working=$nwc
        $stores=[decimal[]]@(($stores[0]+$opens[0]-$closes[0]),($stores[1]+$opens[1]-$closes[1]))
        $earlierOpen=$lastOpen; $lastOpen=$opens
        $leaseDue=$source.LeaseDue*($stores[0]+$stores[1])/$source.DecemberStoreCount
        $leaseAsset=$leaseDue-$leaseTiming
        $assets=$equipment+$permanentOpAssets+$leaseAsset+$curr.Cash+$curr.AR+$curr.Inventory+$curr.Prepaid
        $claims=$equity+$debt+$permanentOpLiabs+$leaseDue+$curr.AP+$curr.Accrual+$curr.WageDue
        if ([math]::Abs([decimal]($assets-$claims)) -gt [decimal]0.000001) { throw ('Unbalanced '+$branch.ID+' '+$t) }
        $discountFactor*=1+$rate
        $pv+=$owner/$discountFactor
        $rows.Add([pscustomobject][ordered]@{
            ID=$branch.ID; Period=$t; Sales=$sales; SalesGrowth=$sales/$prevSales-1; Stores=$stores[0]+$stores[1]
            LocalStores=$stores[0]; RemoteStores=$stores[1]; Checkouts=$checkouts; EBIT=$ebit; Margin=$ebit/$sales
            Interest=$interest; Tax=$tax; NI=$ni; DA=$depreciation; Capex=$grossCapex; WorkingInvestment=$workingFlow
            OtherInvestment=0; DebtChange=$newDebt; OwnerFlow=$owner; OperatingWC=$working; PPE=$equipment
            FinancingDebt=$debt; Cash=$curr.Cash; AR=$curr.AR; Inventory=$curr.Inventory; Prepaid=$curr.Prepaid
            AP=$curr.AP; Accrual=$curr.Accrual; WageDue=$curr.WageDue; LeaseDue=$leaseDue; LeaseAsset=$leaseAsset
            Assets=$assets; Claims=$claims; Equity=$equity; TaxLoss=$lossBank
        })
        $prevSales=$sales
    }
    $last=$rows[$rows.Count-1]
    $terminalEbit=$last.EBIT*(1+$g)
    $nopat=$terminalEbit*(1-$taxRate)
    $terminalInvestment=$newCapitalFraction*$nopat
    $terminalFinance=$fraction*$terminalInvestment
    $niStable=$nopat-$debt*$debtRate*(1-$taxRate)
    $terminalOwner=$niStable-$terminalInvestment+$terminalFinance
    $terminalPerpetuity=$terminalOwner/($rate-$g)
    [decimal]$pvOfLosses=0
    [decimal]$lossFactor=1
    $lossEbit=$terminalEbit; $lossDebt=$debt; $lossBorrow=$terminalFinance
    while ($lossBank -gt 0 -and $lossEbit -gt $lossDebt*$debtRate) {
        $lossFactor*=1+$rate
        $used=[math]::Min([decimal]$lossBank,[decimal](($lossEbit-$lossDebt*$debtRate)*[decimal]0.8))
        $pvOfLosses+=$used*$taxRate/$lossFactor
        $lossBank-=$used
        $lossEbit*=1+$g; $lossDebt+=$lossBorrow; $lossBorrow*=1+$g
    }
    $terminalPV=($terminalPerpetuity+$pvOfLosses)/$discountFactor
    $raw=($excessCash+$pv+$terminalPV)/$shares
    [pscustomobject]@{
        ID=$branch.ID; Name=$branch.Name; Probability=$branch.Probability; Raw=$raw
        Value=[math]::Max([decimal]0,[decimal]$raw); Rows=$rows; PVForecast=$pv; PVTerminal=$terminalPV; FinalDebt=$debt
        R=$marginalReturn; TerminalInvest=$terminalInvestment; TerminalNOPAT=$nopat; TerminalNI=$niStable
        TerminalOwner=$terminalOwner; TerminalDebtChange=$terminalFinance; LossPVAtHorizon=$pvOfLosses
        TerminalPVAtHorizon=$terminalPerpetuity+$pvOfLosses; P5Gap=$rows[4].Sales/$sizes[$branch.ID][0]-1
        P10Gap=$rows[9].Sales/$sizes[$branch.ID][1]-1
    }
}

$recovery=([decimal]65+230+24+260+15)-([decimal]133+410+240+190+70+60)
$estateDiscount=[decimal]1
1..4 | ForEach-Object { $estateDiscount*=1+$discountRate }
$e=[pscustomobject]@{ID='E'; Name='Financial Restructuring'; Probability=[decimal]0.02; Raw=$recovery/$estateDiscount/$shares; Value=[decimal]0}
$original=@(foreach ($branch in $cases) { Compare-Price $branch $discountRate $false })+@($e)
$corrected=@(foreach ($branch in $cases) { Compare-Price $branch $discountRate $true })+@($e)
$sensitivities=foreach ($branch in $cases) {
    [pscustomobject][ordered]@{ID=$branch.ID; Minus=(Compare-Price $branch ($discountRate-[decimal]0.01) $true).Value; Plus=(Compare-Price $branch ($discountRate+[decimal]0.01) $true).Value; NoBorrow=(Compare-Price $branch $discountRate $true $true).Value; Freeze=(Compare-Price $branch $discountRate $true $false $true).Value}
}

$probabilitySum=[decimal]0
$printedBefore=[decimal]0
$printedAfter=[decimal]0
$comparison=for ($i=0;$i -lt $original.Count;$i++) {
    $o=$original[$i]; $c=$corrected[$i]
    if ([math]::Round([decimal]$o.Value,2) -ne $published[$o.ID]) { throw "Independent baseline does not tie for $($o.ID)" }
    $probabilitySum+=$c.Probability
    $printedBefore+=$o.Probability*[decimal]::Round($o.Value,2)
    $printedAfter+=$c.Probability*[decimal]::Round($c.Value,2)
    [pscustomobject][ordered]@{ID=$o.ID; Name=$o.Name; Probability=$o.Probability; Published=$published[$o.ID]; Before=$o.Value; After=$c.Value; RawAfter=$c.Raw}
}
if ([math]::Abs($probabilitySum-1) -gt [decimal]0.000000001) { throw 'Probability check failed' }
$printedBefore=[decimal]::Round($printedBefore,2)
$printedAfter=[decimal]::Round($printedAfter,2)

"Rate=$discountRate L=$debtFraction shares=$shares excess=$excessCash stubSales=$stubSales stubEBIT=$stubEbit Q4DAndAExtra=$($inputs.Q4Dep/13) P1FY27Fraction=$nextFiscalFraction"
"Published rows' weighted value=$printedBefore corrected printed-row weighted value=$printedAfter"
$comparison | Format-Table
$sensitivities | Format-Table
$corrected | Where-Object ID -ne E | Select-Object ID,R,TerminalInvest,TerminalNOPAT,TerminalNI,TerminalOwner,TerminalDebtChange,TerminalPVAtHorizon,PVForecast,PVTerminal,P5Gap,P10Gap | Format-Table
foreach ($t in 1,2) {
    [decimal]$revenue=0; [decimal]$income=0
    foreach ($c in ($corrected | Where-Object ID -ne E)) { $revenue+=$c.Probability*$c.Rows[$t-1].Sales; $income+=$c.Probability*$c.Rows[$t-1].NI }
    $b=($corrected | Where-Object ID -eq B).Rows[$t-1]
    "P$t B Sales=$($b.Sales) NI=$($b.NI) EPS=$($b.NI/$shares) Weighted Sales=$revenue NI=$income EPS=$($income/$shares) (E pre-resolution results unmodeled)"
}

if ($WriteFiles) {
    $comparison | Export-Csv (Join-Path $PSScriptRoot '03-refute-reconciliation.csv') -NoTypeInformation
    $sensitivities | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
    $corrected | ForEach-Object { if ($_.Rows) { $_.Rows } } | Export-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation
    $corrected | Where-Object ID -ne E | Select-Object ID,R,TerminalInvest,TerminalNOPAT,TerminalNI,TerminalOwner,TerminalDebtChange,TerminalPVAtHorizon,PVForecast,PVTerminal,P5Gap,P10Gap | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
}
