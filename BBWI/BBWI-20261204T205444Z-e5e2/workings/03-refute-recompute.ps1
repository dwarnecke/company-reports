param([switch]$Export)
$ErrorActionPreference = 'Stop'
# Reuses the explicitly stated operating assumptions, not the model implementation or schedules.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
. (Join-Path $PSScriptRoot '02-model-evidence-adjustments.ps1')
if ([decimal]100 * [decimal]1.05 * [decimal]1.05 -ne [decimal]110.25) { throw 'Decimal test failed' }

# Re-entered filed amounts (FY2025 10-K and Q3 FY2026 10-Q), USD millions.
$filedCash = [decimal]318
$filedBasic = [decimal]197.824759
$filedQ3Financials = @(4469,555,339)
$filedPriorQ3Financials = @(4567,527,246)
$filedFY25Financials = @(7291,1126,649)
$filedNoteBook = [decimal]3367
$filedNotes = [decimal[]]@(444,232,844,284,802,575,201)
$filedCoupons = [decimal[]]@(.0525,.075,.06625,.0695,.06875,.0675,.076)
$filedMaturity = @(2,3,4,7,9,10,11)
$filedOtherLT = [decimal]84
# New primary evidence from the November 19 earnings presentation, slide 26.
$guideSales = [decimal]2622
$guideGrossMargin = [decimal]0.424
$guideSGARate = [decimal]0.250
$guideTaxRate = [decimal]0.257
$guideEBIT = $guideSales*($guideGrossMargin-$guideSGARate)
$filedQ3Working = [decimal[]]@(177,1281,139,916,601)
$filedJanWorking = [decimal[]]@(180,699,106,465,579)
$wholeAssetReserve = [decimal]250
$financeLeaseEstimate = [decimal]30
$financeCurrentEstimate = [decimal]12
$cashOnDate = [datetime]'2026-12-04'
$q3Close = [datetime]'2026-10-31'
$fy26Close = [datetime]'2027-01-30'
$firstPeriodClose = [datetime]'2027-12-04'
$files = $PSScriptRoot
$discount = [decimal]0.0508 + [decimal]0.0462
$shareCount = $filedBasic + 1
$researchSize = @{ A=@(8000,9000); B=@(8800,10700); C=@(5800,4900) }

function Sum([decimal[]]$values) {
    $answer = [decimal]0
    foreach ($number in $values) { $answer += $number }
    $answer
}

function Tally([decimal[]]$a,[decimal[]]$b,[decimal[]]$c){
    for($j=0;$j -lt $a.Count;$j++){ $a[$j]+$b[$j]-$c[$j] }
}

function Get-CashBase([bool]$ExactDays,[bool]$GuideMix=$false) {
    $allDays = ($fy26Close-$q3Close).Days
    $daysBefore = ($cashOnDate-$q3Close).Days
    $elapsedClock = [decimal]5/13
    if($ExactDays){ $elapsedClock = [decimal]$daysBefore/$allDays }
    $launchWorking = for($j=0;$j -lt 5;$j++){
        $filedQ3Working[$j] + ($filedJanWorking[$j]-$filedQ3Working[$j])*[decimal]0.32
    }
    $launchWorking[4] -= $financeCurrentEstimate
    $startingWorking = $launchWorking[0]+$launchWorking[1]+$launchWorking[2]-$launchWorking[3]-$launchWorking[4]
    $q3Working = $filedQ3Working[0]+$filedQ3Working[1]+$filedQ3Working[2]-$filedQ3Working[3]-$filedQ3Working[4]+$financeCurrentEstimate
    $q4Ebit = [decimal]460
    $q4Tax = [decimal]0.25
    if($GuideMix){$q4Ebit=$guideEBIT;$q4Tax=$guideTaxRate}
    $preDateNI = ($q4Ebit*[decimal]0.32 - 56*$elapsedClock)*(1-$q4Tax)
    $preDateBuyback = (199-$filedBasic)*[decimal]17.60
    $cutCash = $filedCash + $preDateNI + $elapsedClock*(61-60)+$q3Working-$startingWorking-$filedBasic*[decimal]0.20-$preDateBuyback
    $cutPP = [decimal]1103 - (61-60)*$elapsedClock
    $lendingShare = ($filedNoteBook+$financeLeaseEstimate)/([decimal]1103+793+$wholeAssetReserve+$q3Working)
    [pscustomobject]@{
        Elapsed=$elapsedClock; ExactBefore=$daysBefore; QuarterDays=$allDays
        CurrentFiscalDays=($fy26Close-$cashOnDate).Days; NextFiscalDays=($firstPeriodClose-$fy26Close).Days
        Cash=$cutCash; PP=$cutPP; WC=$startingWorking; WCVector=$launchWorking
        L=$lendingShare; Excess=$cutCash-$wholeAssetReserve+81*[decimal]0.85+35*[decimal]0.70
    }
}

function Project([string]$id,[decimal]$rate,[string]$mode,[bool]$ExactDays,[bool]$FixDistress,[bool]$GuideMix=$false) {
    $entry = Get-CashBase $ExactDays $GuideMix
    if($id -eq 'D'){
        $recovery = [decimal]200 + 177*[decimal]0.85 + 1281*[decimal]0.42 + 1103*[decimal]0.34 + 116*[decimal]0.75 + 100
        $claims = (Sum $filedNotes) + $financeLeaseEstimate + 916*[decimal]0.75 + 300 + 105 + $filedOtherLT
        if($FixDistress){ $claims -= $financeLeaseEstimate-$financeCurrentEstimate }
        $df = [decimal]1
        foreach($year in 1..3){$df *= 1+$rate}
        return [pscustomobject]@{ID='D'; Name='Credit Restructuring'; Probability=[decimal]0.05; Raw=($recovery-$claims)/$df/$shareCount; Value=[decimal]0; Proceeds=$recovery; Claims=$claims}
    }
    $plan = $Scenarios[$id]
    $taxFraction = [decimal]$finalOverrides[$id].Tax
    $reachUpdate = [decimal]0
    if($id -eq 'B'){ $reachUpdate = [decimal]$finalOverrides[$id].PartnerGrowthShift }
    $observedTail = [decimal[]]@(1990,520,112)
    $observedHead = [decimal[]]@(3363,826,280)
    $quarterElapsed = [decimal[]]@(.32,.35,.32)
    $nextTail = [decimal[]]@(0,0,0)
    $nextFiscal = [decimal[]]@(0,0,0)
    $firstYearChannel = [decimal[]]@(0,0,0)
    foreach($j in 0..2){
        $tail = $observedTail[$j]*[decimal]$plan.BridgeQ4[$j]
        $nextTail[$j] = $tail*(1-$quarterElapsed[$j])
        $nextFiscal[$j] = $observedHead[$j]*[decimal]$plan.BridgeYTD[$j]+$tail
        $firstYearChannel[$j] = $nextFiscal[$j]+$observedTail[$j]*(1-$quarterElapsed[$j])-$nextTail[$j]
    }
    $nextFiscalTotal = Sum $nextFiscal
    $firstSales = Sum $firstYearChannel
    $annualChannel = [decimal[]]@($firstYearChannel[0],$firstYearChannel[1],
        ($firstYearChannel[2]*(1-[decimal]$plan.RoyaltyShare)),($firstYearChannel[2]*[decimal]$plan.RoyaltyShare))
    $merchLaunch = $firstSales * [decimal]$plan.Merch[0]
    $fixed = [decimal[]]@(840,650,340)
    $notePrincipal = [decimal[]]$filedNotes.Clone()
    $newNotes = [decimal]0
    $finLeases = $financeLeaseEstimate
    $previousDebt = (Sum $notePrincipal)+$finLeases
    $previousWC = $entry.WC
    $bookPP = $entry.PP
    $previousEquity = $bookPP + $entry.WC + 793 + $wholeAssetReserve - $previousDebt
    $discountDivisor = [decimal]1
    $presentFlows = [decimal]0
    $outstandingStores = [decimal]1959
    $anchor = $null
    $amortization = [decimal[]]@(10,8,6,6,0,0,0,0,0,0)
    $stressSales = [decimal[]]@(0,-.05,-.022,0,0,0,0,0,0,0)
    $stressMerch = [decimal[]]@(0,.0185,.008,0,0,0,0,0,0,0)
    $stressInv = [decimal[]]@(0,55,22,0,0,0,0,0,0,0)
    $q4Expense = [decimal[]]@(1080,340,469,104,169)
    $yearExpense = [decimal[]]@(2849,1197,1301,310,557)
    if($GuideMix){
        $guidedCOGS = $guideSales*(1-$guideGrossMargin)
        $guidedSGA = $guideSales*$guideSGARate
        foreach($j in 0..4){
            $yearToDateExpense = $yearExpense[$j]-$q4Expense[$j]
            if($j -lt 2){$q4Expense[$j] *= $guidedCOGS/1420}
            else{$q4Expense[$j] *= $guidedSGA/742}
            $yearExpense[$j] = $yearToDateExpense+$q4Expense[$j]
        }
    }
    $rentalIncrease = [decimal]1
    $previousSales = $firstSales
    $rows = for($i=0;$i -lt 10;$i++){
        $number = $i+1
        $doors = [decimal]$plan.Doors[$i]
        if($i -gt 0){
            $startExpansion = [decimal]0
            if($i -le 4){$startExpansion=$reachUpdate}
            $channelDrivers = @(
              ,@((($doors/$outstandingStores)-1),$plan.Traffic[$i],$plan.Conversion[$i],$plan.Items[$i],$plan.Ticket[$i])
              ,@($plan.DirectOrders[$i],$plan.DirectBasket[$i])
              ,@(([decimal]$plan.WholesaleReach[$i]+$startExpansion),$plan.WholesaleSellThrough[$i],$plan.WholesaleNetPrice[$i])
              ,@($plan.RoyaltyGrowth[$i])
            )
            foreach($c in 0..3){
                foreach($driver in $channelDrivers[$c]) { $annualChannel[$c] *= 1+[decimal]$driver }
            }
            $fixed[0] *= 1+[decimal]$plan.OccInfl
            $fixed[1] *= 1+[decimal]$plan.WageInfl
            $fixed[2] *= [decimal]1.015
            $rentalIncrease *= 1+[decimal]$plan.OccInfl
        }
        $channels = [decimal[]]@($annualChannel | ForEach-Object {$_*(1+$stressSales[$i])})
        $revenue = Sum $channels
        $totalCostVolume = $revenue
        $directCostVolume = $channels[1]
        if($i -eq 0){$totalCostVolume=$nextFiscalTotal;$directCostVolume=$nextFiscal[1]}
        $lagDoors = ($doors*[decimal]0.7+$outstandingStores*[decimal]0.3)/1959
        $expenses = [decimal[]]@(
            ($totalCostVolume*([decimal]$plan.Merch[$i]+$stressMerch[$i])),
            ($fixed[0]*$lagDoors + $totalCostVolume*[decimal]0.045),
            ($fixed[1]*$doors/1959 + $totalCostVolume*[decimal]0.074 + $directCostVolume*[decimal]0.025),
            ($totalCostVolume*[decimal]$plan.Marketing[$i]),
            ($fixed[2]+$totalCostVolume*[decimal]0.028-[decimal]$plan.Savings[$i])
        )
        $maintenanceSpend = [decimal]$plan.CapexStores[$i]+$totalCostVolume*[decimal]$plan.CapexOther
        $dAndA = $bookPP * [decimal]$plan.DepRate + $maintenanceSpend*[decimal]0.12
        if($i -eq 0){
            $excludedNextSales = Sum $nextTail
            foreach($x in 0..4){
                $holidayRatio = $q4Expense[$x]/2622 - $yearExpense[$x]/7091
                $expenses[$x] = $expenses[$x]*(1-$excludedNextSales/$nextFiscalTotal) +
                    $q4Expense[$x]*[decimal]0.68 - $excludedNextSales*$holidayRatio
            }
            $newFiscalFraction = [decimal]$entry.NextFiscalDays/364
            $maintenanceSpend = $maintenanceSpend*$newFiscalFraction+60*(1-$entry.Elapsed)
            $dAndA = [decimal]$plan.DA27*$newFiscalFraction+61*(1-$entry.Elapsed)
        }
        $balances = [decimal[]]@(
            ($entry.WCVector[0]*$revenue/$firstSales+[decimal]$plan.ARIncrement*($channels[2]+$channels[3]-$firstYearChannel[2]*$revenue/$firstSales)),
            ($entry.WCVector[1]*$expenses[0]/$merchLaunch*[decimal]$plan.InventoryFactor+$stressInv[$i]),
            ($entry.WCVector[2]*$revenue/$firstSales),
            ($entry.WCVector[3]*$expenses[0]/$merchLaunch*[decimal]$plan.VendorFactor),
            ($entry.WCVector[4]*$revenue/$firstSales)
        )
        if($number -eq 5){
            $anchor = @{ Expenses=[decimal[]]@($expenses|ForEach-Object {$_/$revenue});
                Balances=[decimal[]]@($balances|ForEach-Object {$_/$revenue}); Capex=$maintenanceSpend/$revenue; DA=$dAndA/$revenue }
        }
        if($mode -eq 'Freeze' -and $number -gt 5){
            $expenses=[decimal[]]@($anchor.Expenses|ForEach-Object {$_*$revenue})
            $balances=[decimal[]]@($anchor.Balances|ForEach-Object {$_*$revenue})
            $maintenanceSpend=$anchor.Capex*$revenue
            $dAndA=$anchor.DA*$revenue
        }
        $operatingIncome = $revenue-(Sum $expenses)
        $openingInterest = [decimal]4 + $finLeases*[decimal]0.05 + $newNotes*[decimal]$plan.Refinance
        $matured = [decimal]0
        foreach($j in 0..6){
            $openingInterest += $notePrincipal[$j]*$filedCoupons[$j]
            if($filedMaturity[$j] -eq $number){$matured += $notePrincipal[$j];$notePrincipal[$j]=0}
        }
        $taxAmount = [math]::Max([decimal]0,($operatingIncome-$openingInterest)*$taxFraction)
        $netProfit = $operatingIncome-$openingInterest-$taxAmount
        $working = $balances[0]+$balances[1]+$balances[2]-$balances[3]-$balances[4]
        $workingSpend = $working-$previousWC
        $totalInvest = $maintenanceSpend+$workingSpend-$dAndA
        $finLeases -= [math]::Min($finLeases,$amortization[$i])
        $capacity = [math]::Max([decimal]0,($operatingIncome+$dAndA+437*$lagDoors*$rentalIncrease)*[decimal]$plan.Leverage-1112*$lagDoors*$rentalIncrease)
        $targetNetNoteChange = $entry.L * $totalInvest
        if($mode -eq 'NoNew'){ $targetNetNoteChange=[math]::Min([decimal]0,$targetNetNoteChange) }
        $priorNoteBalance = (Sum $notePrincipal) + $matured + $newNotes
        $refinancingLimits = [math]::Max($priorNoteBalance-$matured,$capacity-$finLeases)
        $noteEnding = [math]::Max([decimal]0,[math]::Min($priorNoteBalance+$targetNetNoteChange,$refinancingLimits))
        $legacyEnding = Sum $notePrincipal
        if($noteEnding -lt $legacyEnding){
            foreach($j in 0..6){$notePrincipal[$j] *= $noteEnding/$legacyEnding}
            $legacyEnding=$noteEnding
        }
        $newNotes=$noteEnding-$legacyEnding
        $endingDebt = $noteEnding+$finLeases
        $creditCash = $endingDebt-$previousDebt
        $netCash = $netProfit+$dAndA-$maintenanceSpend-$workingSpend+$creditCash
        $discountDivisor *= 1+$rate
        $presentFlows += $netCash/$discountDivisor
        $bookPP += $maintenanceSpend-$dAndA
        $bookEquity = $previousEquity+$netProfit-$netCash
        $balanceError = $wholeAssetReserve+$bookPP+793+$working-$endingDebt-$bookEquity
        if([math]::Abs($balanceError) -gt [decimal]0.00000001){ throw "Balance $id $number $balanceError" }
        [pscustomobject][ordered]@{
            ID=$id; P=$number; Stores=$channels[0]; Direct=$channels[1]; Wholesale=$channels[2]; Royalty=$channels[3]
            Sales=$revenue; EBIT=$operatingIncome; Margin=$operatingIncome/$revenue; Interest=$openingInterest; Tax=$taxAmount; NI=$netProfit
            DA=$dAndA; Capex=$maintenanceSpend; WCInv=$workingSpend; NetInvest=$totalInvest; Borrow=$creditCash; FCFE=$netCash; PV=$netCash/$discountDivisor
            Reserve=$wholeAssetReserve; AR=$balances[0]; Inventory=$balances[1]; Prepaid=$balances[2]; AP=$balances[3]; Accrual=$balances[4]
            NWC=$working; PP=$bookPP; Intangibles=793; Debt=$endingDebt; Equity=$bookEquity; Balance=$balanceError; Ceiling=$capacity
            Growth=$revenue/$previousSales-1
        }
        $previousSales=$revenue
        $previousWC=$working; $previousEquity=$bookEquity; $previousDebt=$endingDebt; $outstandingStores=$doors
    }
    $year10=$rows[9]
    $growth=[decimal]0.025
    $nextInterest=[decimal]4+$newNotes*[decimal]$plan.Refinance
    foreach($j in 0..6){$nextInterest += $notePrincipal[$j]*$filedCoupons[$j]}
    $terminalEBIT=$year10.EBIT*(1+$growth)
    $terminalNOPAT=$terminalEBIT*(1-$taxFraction)
    $terminalNet=($terminalEBIT-$nextInterest)*(1-$taxFraction)
    $terminalInvestment=$growth*$terminalNOPAT/$rate
    $flowCeiling = [math]::Max([decimal]0,$year10.Ceiling*(1+$growth)-$year10.Debt)
    $terminalDebt = [math]::Min($terminalInvestment*$entry.L,[math]::Min($flowCeiling,$year10.Debt*$growth))
    if($mode -eq 'NoNew'){$terminalDebt=0}
    $terminalCash=$terminalNet-$terminalInvestment+$terminalDebt
    $terminalPV=$terminalCash/(($rate-$growth)*$discountDivisor)
    $raw=($presentFlows+$terminalPV+$entry.Excess)/$shareCount
    return [pscustomobject]@{
        ID=$id; Name=$plan.Name; Probability=[decimal]$plan.Probability; Raw=$raw; Value=[math]::Max([decimal]0,$raw)
        Rows=$rows; Opening=$entry; TerminalEBIT=$terminalEBIT; TermInterest=$nextInterest; TermNI=$terminalNet; TermNOPAT=$terminalNOPAT
        TermNetInv=$terminalInvestment; TermBorrow=$terminalDebt; TermFCFE=$terminalCash; PVPeriod=$presentFlows; PVTerminal=$terminalPV; TerminalValue=$terminalPV*$discountDivisor
    }
}

$ids=@('A','B','C','D')
$asModeled = @($ids | ForEach-Object { Project $_ $discount 'Base' $false $false })
$bookCheck = [decimal]0
foreach($item in $asModeled){$bookCheck += $item.Probability}
if([math]::Abs($bookCheck-1) -gt [decimal]0.000000001){ throw 'Probability sum' }

# Compare prior outputs only after independently generating projections.
$comparison = Import-Csv (Join-Path $files '02-model-summary-final.csv')
foreach($item in $asModeled){
    $reported=@($comparison|Where-Object ID -eq $item.ID)[0]
    if([math]::Abs([decimal]$reported.Raw-$item.Raw) -gt [decimal]0.0000001){ throw "Value did not reproduce $($item.ID): $($item.Raw) vs $($reported.Raw)" }
    $freeze=Project $item.ID $discount 'Freeze' $false $false
    if([math]::Abs([decimal]$reported.Frozen-$freeze.Value) -gt [decimal]0.0000001){ throw "Fade did not reproduce $($item.ID): $($freeze.Value)" }
    if($item.ID -ne 'D'){
        $oldRows=Import-Csv (Join-Path $files "02-model-$($item.ID)-final.csv")
        foreach($i in 0..9){
            foreach($key in @('Sales','EBIT','Interest','Tax','NI','DA','Capex','WCInv','NetInvest','Borrow','FCFE','PV','Reserve','AR','Inventory','Prepaid','AP','Accrual','NWC','PP','Intangibles','Debt','Equity')){
                $difference=[decimal]$oldRows[$i].$key-[decimal]$item.Rows[$i].$key
                if([math]::Abs($difference) -gt [decimal]0.0000001){throw "Mismatch $key $($item.ID) period $($i+1): $difference (old $($oldRows[$i].$key), audit $($item.Rows[$i].$key))"}
            }
        }
    }
}

$calendarOnly = @($ids | ForEach-Object { Project $_ $discount 'Base' $true $true })
$corrected = @($ids | ForEach-Object { Project $_ $discount 'Base' $true $true $true })
$comparative=foreach($old in $asModeled){
    $id=$old.ID
    $new=@($corrected|Where-Object ID -eq $id)[0]
    $dateChange=@($calendarOnly|Where-Object ID -eq $id)[0]
    $lo=Project $id ($discount-[decimal]0.01) 'Base' $true $true $true
    $hi=Project $id ($discount+[decimal]0.01) 'Base' $true $true $true
    $nn=Project $id $discount 'NoNew' $true $true $true
    $ff=Project $id $discount 'Freeze' $true $true $true
    $p5=$null; $p10=$null; $gap5=$null; $gap10=$null; $margin10=$null
    if($id -ne 'D'){
        $p5=$new.Rows[4].Sales; $p10=$new.Rows[9].Sales
        $gap5=$p5/[decimal]$researchSize[$id][0]-1; $gap10=$p10/[decimal]$researchSize[$id][1]-1
        $margin10=$new.Rows[9].Margin
    }
    [pscustomobject][ordered]@{
        ID=$id; Name=$new.Name; Probability=$new.Probability; Old=$old.Value; OldRaw=$old.Raw; Calendar=$dateChange.Value; New=$new.Value; NewRaw=$new.Raw
        Minus100=$lo.Value; Plus100=$hi.Value; NoNew=$nn.Value; Frozen=$ff.Value
        Sales5=$p5; Sales10=$p10; Sales5vs=$gap5; Sales10vs=$gap10
        P10Margin=$margin10; Excess=$new.Opening.Excess; TermEBIT=$new.TerminalEBIT; TermInterest=$new.TermInterest
        TermNI=$new.TermNI; TermNOPAT=$new.TermNOPAT; TermInvestment=$new.TermNetInv; TermBorrow=$new.TermBorrow; TermFCFE=$new.TermFCFE
        TermValue=$new.TerminalValue; TermPV=$new.PVTerminal; InterimPV=$new.PVPeriod; Receipts=$new.Proceeds; Claims=$new.Claims
    }
}

$weightedPrecision=[decimal]0
$weightedPrinted=[decimal]0
$priorWeightedPrecision=[decimal]0
$priorWeightedPrinted=[decimal]0
$afterCalendar=[decimal]0
foreach($row in $comparative){
    $weightedPrecision += $row.Probability*$row.New
    $afterCalendar += $row.Probability*$row.Calendar
    $weightedPrinted += $row.Probability*[decimal]::Round($row.New,2,[MidpointRounding]::AwayFromZero)
    $priorWeightedPrecision += $row.Probability*$row.Old
    $priorWeightedPrinted += $row.Probability*[decimal]::Round($row.Old,2,[MidpointRounding]::AwayFromZero)
}
$trailing=Tally $filedFY25Financials $filedQ3Financials $filedPriorQ3Financials
'TTM (sales, EBIT, NI): ' + ($trailing -join ', ')
'Rates r {0:P2}; probability sum {1:F9}; old exact {2:F7}; old printed {3:F4}; new exact {4:F7}; new printed {5:F4}' -f $discount,$bookCheck,$priorWeightedPrecision,$priorWeightedPrinted,$weightedPrecision,$weightedPrinted
$comparative | Format-Table ID,@{n='Old';e={'{0:F6}' -f $_.Old}},@{n='Rebuilt';e={'{0:F6}' -f $_.New}},@{n='Raw';e={'{0:F6}' -f $_.NewRaw}},@{n='P5';e={'{0:N0}' -f $_.Sales5}},@{n='P10';e={'{0:N0}' -f $_.Sales10}},@{n='No new';e={'{0:F2}' -f $_.NoNew}},@{n='Frozen';e={'{0:F2}' -f $_.Frozen}} -AutoSize
'Raw weighted effects, fiscal date {0:F7}, guidance {1:F7}; guided Q4 EBIT {2:F3}' -f ($afterCalendar-$priorWeightedPrecision),($weightedPrecision-$afterCalendar),$guideEBIT
$opening=Get-CashBase $true $true
$opening | Format-List
if($Export){
    $comparative | Export-Csv (Join-Path $files '03-refute-comparison.csv') -NoTypeInformation -Encoding UTF8
    @($corrected|Where-Object ID -ne 'D'|ForEach-Object {$_.Rows}) | Export-Csv (Join-Path $files '03-refute-corrected.csv') -NoTypeInformation -Encoding UTF8
    @($calendarOnly|Where-Object ID -ne 'D'|ForEach-Object {$_.Rows}) | Export-Csv (Join-Path $files '03-refute-calendar.csv') -NoTypeInformation -Encoding UTF8
    @($asModeled|Where-Object ID -ne 'D'|ForEach-Object {$_.Rows}) | Export-Csv (Join-Path $files '03-refute-reconstructed.csv') -NoTypeInformation -Encoding UTF8
    Get-CashBase $false | Export-Csv (Join-Path $files '03-refute-opening-before.csv') -NoTypeInformation -Encoding UTF8
    $opening | Export-Csv (Join-Path $files '03-refute-opening-after.csv') -NoTypeInformation -Encoding UTF8
}

