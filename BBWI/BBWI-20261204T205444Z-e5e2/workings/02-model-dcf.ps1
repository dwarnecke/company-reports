param(
    [switch]$RankOnly,
    [switch]$Initial,
    [switch]$WriteSchedules
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$check = [decimal]100 * [decimal]1.05 * [decimal]1.05
if ($check -ne [decimal]110.25) { throw 'Decimal check failed.' }
$BaseRate = $Treasury + $ERP
$Shares = $BasicShares + $DilutiveAwards
$Probability = $DistressProbability
foreach ($case in $Scenarios.Values) { $Probability += [decimal]$case.Probability }
if ($Probability -ne 1) { throw 'Probabilities must sum to 1.' }

function Get-Total([decimal[]]$Amounts) {
    $sum = [decimal]0
    foreach ($amount in $Amounts) { $sum += $amount }
    return $sum
}

function Get-Opening([decimal]$Reserve, [decimal]$Unwind, [decimal]$EastonScale) {
    $openingWC = for ($j = 0; $j -lt 5; $j++) {
        [decimal]$Q3WC[$j] + ([decimal]$JanWC[$j] - [decimal]$Q3WC[$j]) * $Unwind
    }
    $openingWC[4] -= $LeaseCurrent
    $wcQ3 = [decimal]$Q3WC[0] + $Q3WC[1] + $Q3WC[2] - $Q3WC[3] - $Q3WC[4] + $LeaseCurrent
    $nwc = $openingWC[0]+$openingWC[1]+$openingWC[2]-$openingWC[3]-$openingWC[4]
    $dividend = $BasicShares * $DividendPerShare
    $elapsedIncome = ($FY26Q4EBIT * $ElapsedCostShare - $FY26Q4Interest * $ElapsedWeekShare) * (1 - $Tax)
    $elapsedCapex = $FY26Q4Capex * $ElapsedWeekShare
    $elapsedDA = $FY26Q4DA * $ElapsedWeekShare
    $elapsedCash = $elapsedIncome + $elapsedDA - $elapsedCapex + $wcQ3 - $nwc - $dividend - $StubLeasePaid + $PreDateOtherCash
    $availableCash = $Cash + $elapsedCash
    $effectiveReserve = [math]::Max($Reserve, $ForeignCashIncludedInReserve)
    $excess = [math]::Max([decimal]0, $availableCash - $effectiveReserve)
    $investmentProceeds = ($Easton[0]*$EastonFactors[0] + $Easton[1]*$EastonFactors[1]) * $EastonScale
    $bookInvestment = $InitialPP + $Intangibles + $effectiveReserve + $wcQ3
    return @{
        WCItems=$openingWC; WC=$nwc; Q3WC=$wcQ3; BookInvested=$bookInvestment
        Cash=$availableCash; Reserve=$effectiveReserve; ExcessCash=$excess
        Easton=$investmentProceeds; Excess=($excess+$investmentProceeds)
        PP=($InitialPP+$elapsedCapex-$elapsedDA); Dividend=$dividend
        PastCash=$elapsedCash; ElapsedIncome=$elapsedIncome
        L=(($BookNotes+$LeaseDebt)/$bookInvestment)
    }
}

function Get-Value(
    [string]$ID, [decimal]$Rate, [hashtable]$Override = @{},
    [switch]$NoNew, [switch]$Frozen
) {
    $case = $Scenarios[$ID].Clone()
    $g = $Growth
    $taxRate = $Tax
    $reserve = $OperatingCash
    $unwind = $PreDateWCShare
    $eastonScale = [decimal]1
    $daFactor = [decimal]1
    $amplitude = $CycleScale
    foreach ($key in $Override.Keys) {
        $v = [decimal]$Override[$key]
        switch ($key) {
            Growth { $g = $v }
            Tax { $taxRate = $v }
            OperatingCash { $reserve = $v }
            PreDateWCShare { $unwind = $v }
            EastonScale { $eastonScale = $v }
            DAFactor { $daFactor = $v }
            CycleScale { $amplitude = $v }
            Refinance { $case[$key] = [decimal]$case[$key] + $v }
            Leverage { $case[$key] = [decimal]$case[$key] + $v }
            InventoryFactor { $case[$key] = [decimal]$case[$key] + $v }
            default { $case[$key] = $v }
        }
    }
    if ($Rate -le $g) { throw 'Terminal growth must be less than the discount rate.' }
    $open = Get-Opening $reserve $unwind $eastonScale
    $rNew = $Rate
    if ($null -ne $BenchmarkR) { $rNew = [decimal]$BenchmarkR }

    $priorQ4Sales = Get-Total $FY26Q4
    $priorFYSales = (Get-Total $FY26YTD) + $priorQ4Sales
    $q4Costs = @(1080,340,469,104,169)
    $ytdCosts = @(1769,857,832,206,388)
    if ($priorQ4Sales - (Get-Total $q4Costs) -ne $FY26Q4EBIT) { throw 'Holiday quarter does not reconcile.' }
    $FY27 = @()
    $RemainderQ4 = @()
    $FY27LateQ4 = @()
    $rev = @()
    for ($j = 0; $j -lt 3; $j++) {
        $nextQ4 = [decimal]$FY26Q4[$j] * [decimal]$case.BridgeQ4[$j]
        $FY27 += [decimal]$FY26YTD[$j] * [decimal]$case.BridgeYTD[$j] + $nextQ4
        $RemainderQ4 += [decimal]$FY26Q4[$j] * (1 - [decimal]$ElapsedShareByChannel[$j])
        $FY27LateQ4 += $nextQ4 * (1 - [decimal]$ElapsedShareByChannel[$j])
        $rev += [decimal]$RemainderQ4[$j] + [decimal]$FY27[$j] - [decimal]$FY27LateQ4[$j]
    }
    $fy27Sales = Get-Total $FY27
    $fy27LateSales = Get-Total $FY27LateQ4
    $royalty = [decimal]$rev[2] * [decimal]$case.RoyaltyShare
    $wholesale = $rev[2]-$royalty
    $organic = @($rev[0],$rev[1])
    $capBase = Get-Total $rev
    $startWC = $open.WCItems
    $baseInvPerCost = [decimal]$startWC[1] / ($capBase * [decimal]$case.Merch[0])
    $baseVendorPerCost = [decimal]$startWC[3] / ($capBase * [decimal]$case.Merch[0])
    $oldDebt = @()
    foreach ($note in $NoteData) { $oldDebt += [decimal]$note.Face }
    $newDebt = [decimal]0
    $financeLease = $LeaseDebt - $StubLeasePaid
    $totalDebt = (Get-Total $oldDebt) + $financeLease
    $priorWC = $open.WC
    $pp = [decimal]$open.PP
    $equity = $open.Reserve+$pp+$Intangibles+$priorWC-$totalDebt
    $pv = [decimal]0
    $factor = [decimal]1
    $sellingInflation = [decimal]1
    $occupancyInflation = [decimal]1
    $adminInflation = [decimal]1
    $priorSales = $capBase
    $freeze = $null
    $rows = for ($p = 0; $p -lt 10; $p++) {
        $period = $p + 1
        $doors = [decimal]$case.Doors[$p]
        $lastDoors = $BaseStoreCount
        if ($p -gt 0) {
            $lastDoors = [decimal]$case.Doors[$p-1]
            $organic[0] *= ($doors/$lastDoors) * (1+[decimal]$case.Traffic[$p]+[decimal]$case.CoreVolumeShift) *
                (1+[decimal]$case.Conversion[$p]) * (1+[decimal]$case.Items[$p]) * (1+[decimal]$case.Ticket[$p])
            $organic[1] *= (1+[decimal]$case.DirectOrders[$p]+[decimal]$case.CoreVolumeShift) * (1+[decimal]$case.DirectBasket[$p])
            $wholesaleShift = [decimal]0
            if ($p -le 4) { $wholesaleShift = [decimal]$case.PartnerGrowthShift }
            $wholesale *= (1+[decimal]$case.WholesaleReach[$p]+$wholesaleShift) *
                (1+[decimal]$case.WholesaleSellThrough[$p]) * (1+[decimal]$case.WholesaleNetPrice[$p])
            $royalty *= 1 + [decimal]$case.RoyaltyGrowth[$p]
            $sellingInflation *= 1+[decimal]$case.WageInfl
            $occupancyInflation *= 1+[decimal]$case.OccInfl
            $adminInflation *= [decimal]1.015
        }
        $cycle = 1+[decimal]$CycSales[$p]*$amplitude
        $storeSales = [decimal]$organic[0]*$cycle
        $direct = [decimal]$organic[1]*$cycle
        $partner = ($wholesale+$royalty)*$cycle
        $sales = $storeSales+$direct+$partner
        $costSales = $sales
        $costDirect = $direct
        if ($p -eq 0) {
            $costSales = $fy27Sales
            $costDirect = [decimal]$FY27[1]
        }
        $merchRamp = [math]::Min([decimal]1,[decimal]$p/$FullBenefitPeriod)
        $merch = $costSales * ([decimal]$case.Merch[$p]+[decimal]$case.MerchShift*$merchRamp+[decimal]$CycMerch[$p]*$amplitude)
        $leaseDoors = ([decimal]0.70*$doors+[decimal]0.30*$lastDoors)
        $occupancy = [decimal]840*($leaseDoors/$BaseStoreCount)*$occupancyInflation + [decimal]0.045*$costSales
        $selling = [decimal]650*($doors/$BaseStoreCount)*$sellingInflation + [decimal]0.074*$costSales + [decimal]0.025*$costDirect
        $marketing = $costSales*[decimal]$case.Marketing[$p]
        $admin = [decimal]340*$adminInflation+[decimal]0.028*$costSales-[decimal]$case.Savings[$p]*[decimal]$case.CostRetention
        $costs = @($merch,$occupancy,$selling,$marketing,$admin)
        $capex = ([decimal]$case.CapexStores[$p]+[decimal]$case.CapexOther*$costSales)*[decimal]$case.CapitalScale
        $depreciation = ($pp*[decimal]$case.DepRate + $capex*[decimal]0.12)*$daFactor
        if ($p -eq 0) {
            for ($j = 0; $j -lt 5; $j++) {
                $seasonality = [decimal]$q4Costs[$j]/$priorQ4Sales -
                    ([decimal]$q4Costs[$j]+[decimal]$ytdCosts[$j])/$priorFYSales
                $lateQ4Expense = ($costs[$j]/$fy27Sales+$seasonality)*$fy27LateSales
                $costs[$j] = $costs[$j] + [decimal]$q4Costs[$j]*(1-$ElapsedCostShare) - $lateQ4Expense
            }
            $capex = $FY26Q4Capex*(1-$ElapsedWeekShare)+$capex*([decimal]44/52)
            $depreciation = $FY26Q4DA*(1-$ElapsedWeekShare)+[decimal]$case.DA27*$daFactor*([decimal]44/52)
        }
        $ar = [decimal]$startWC[0]*$sales/$capBase +
            [decimal]$case.ARIncrement*($partner-[decimal]$rev[2]*$sales/$capBase)
        $inventory = [decimal]$costs[0]*$baseInvPerCost*[decimal]$case.InventoryFactor + [decimal]$CycStock[$p]*$amplitude
        $prepaid = [decimal]$startWC[2]*$sales/$capBase
        $ap = [decimal]$costs[0]*$baseVendorPerCost*[decimal]$case.VendorFactor
        $accrual = [decimal]$startWC[4]*$sales/$capBase
        if ($p -eq $PreFadeIndex) {
            $freeze = @{
                Cost=@($costs | ForEach-Object { [decimal]$_ / $sales })
                Capex=($capex/$sales); DA=($depreciation/$sales)
                AR=($ar/$sales); Inventory=($inventory/$sales); Prepaid=($prepaid/$sales)
                AP=($ap/$sales); Accrual=($accrual/$sales)
            }
        }
        if ($Frozen -and $p -gt $PreFadeIndex) {
            $costs = @($freeze.Cost | ForEach-Object { [decimal]$_ * $sales })
            $capex = $freeze.Capex*$sales
            $depreciation = $freeze.DA*$sales
            $ar = $freeze.AR*$sales
            $inventory = $freeze.Inventory*$sales
            $prepaid = $freeze.Prepaid*$sales
            $ap = $freeze.AP*$sales
            $accrual = $freeze.Accrual*$sales
        }
        $ebit = $sales-(Get-Total $costs)
        $interest = $newDebt*[decimal]$case.Refinance+$financeLease*$LeaseRate+[decimal]4
        $maturities = [decimal]0
        for ($j = 0; $j -lt $NoteData.Count; $j++) {
            $interest += $oldDebt[$j]*[decimal]$NoteData[$j].Coupon
            if ($NoteData[$j].Period -eq $period) {
                $maturities += $oldDebt[$j]
                $oldDebt[$j] = [decimal]0
            }
        }
        $pretax = $ebit-$interest
        $incomeTax = [math]::Max([decimal]0,$pretax*$taxRate)
        $income = $pretax-$incomeTax
        $wc = $ar+$inventory+$prepaid-$ap-$accrual
        $wcInvestment = $wc-$priorWC
        $netInvestment = $capex-$depreciation+$wcInvestment
        $leaseRunoff = [math]::Min($financeLease,[decimal]$LeasePay[$p])
        $financeLease -= $leaseRunoff
        $rentProxy = [decimal]437*($leaseDoors/$BaseStoreCount)*$occupancyInflation
        $opLeaseProxy = $LeaseOperating*($leaseDoors/$BaseStoreCount)*$occupancyInflation
        $ceiling = [math]::Max([decimal]0,($ebit+$depreciation+$rentProxy)*[decimal]$case.Leverage-$opLeaseProxy)
        $proposed = $open.L*$netInvestment
        if ($NoNew) { $proposed = [math]::Min([decimal]0,$proposed) }
        $notesOpening = $totalDebt-$financeLease-$leaseRunoff
        $noteFlow = [math]::Min($proposed,[math]::Max(-$maturities,$ceiling-$notesOpening-$financeLease))
        $notesClosing = [math]::Max([decimal]0,$notesOpening+$noteFlow)
        $oldClosing = Get-Total $oldDebt
        if ($notesClosing -lt $oldClosing) {
            for ($j = 0; $j -lt $oldDebt.Count; $j++) { $oldDebt[$j] *= $notesClosing/$oldClosing }
            $oldClosing = $notesClosing
        }
        $newDebt = $notesClosing-$oldClosing
        $debt = $notesClosing+$financeLease
        $netBorrowing = $debt-$totalDebt
        $fcfe = $income-$netInvestment+$netBorrowing
        $factor /= 1+$Rate
        $pv += $fcfe*$factor
        $pp += $capex-$depreciation
        if ($pp -lt 0) { throw "PP&E negative in $ID period $period." }
        $eqRoll = $equity+$income-$fcfe
        $balance = $open.Reserve+$pp+$Intangibles+$ar+$inventory+$prepaid-$ap-$accrual-$debt-$eqRoll
        if ([math]::Abs($balance) -gt [decimal]0.00000001) { throw "Balance mismatch $balance in $ID period $period (equity $equity -> $eqRoll; PP $pp; WC $priorWC -> $wc; debt $totalDebt -> $debt; income $income; FCFE $fcfe; net investment $netInvestment; reserve $($open.Reserve))" }
        [pscustomobject][ordered]@{
            ID=$ID; P=$period; Date=$ValuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Stores=$storeSales; Direct=$direct; Wholesale=$wholesale*$cycle; Royalty=$royalty*$cycle
            Sales=$sales; Growth=($sales/$priorSales-1); Doors=$doors
            Merch=$costs[0]; BuyingOcc=$costs[1]; Selling=$costs[2]; Marketing=$costs[3]; GA=$costs[4]
            EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$incomeTax; NI=$income
            DA=$depreciation; Capex=$capex; WCInv=$wcInvestment; OtherReinv=[decimal]0; NetInvest=$netInvestment
            Borrow=$netBorrowing; FCFE=$fcfe; PV=$fcfe*$factor
            Reserve=$open.Reserve; AR=$ar; Inventory=$inventory; Prepaid=$prepaid; AP=$ap; Accrual=$accrual
            PP=$pp; Intangibles=$Intangibles; NWC=$wc; Debt=$debt; Equity=$eqRoll; Balance=$balance
            Ceiling=$ceiling; ForcedPay=[math]::Min([decimal]0,[math]::Max(-$maturities,$ceiling-$notesOpening-$financeLease))
        }
        $priorWC = $wc
        $totalDebt = $debt
        $equity = $eqRoll
        $priorSales = $sales
    }
    $last = $rows[-1]
    $termSales = $last.Sales*(1+$g)
    $termEBIT = $last.EBIT*(1+$g)
    $termNOPAT = $termEBIT*(1-$taxRate)
    $termInterest = $newDebt*[decimal]$case.Refinance+[decimal]4
    for ($j = 0; $j -lt $NoteData.Count; $j++) { $termInterest += $oldDebt[$j]*[decimal]$NoteData[$j].Coupon }
    $termIncome = ($termEBIT-$termInterest)*(1-$taxRate)
    $termInvestment = ($g/$rNew)*$termNOPAT
    # L is applied up to what is consistent with financing capacity and stable terminal debt ratios.
    $termCapacity = [math]::Max([decimal]0,$last.Ceiling*(1+$g)-$last.Debt)
    $termBorrow = [math]::Min($open.L*$termInvestment,[math]::Min($termCapacity,$g*$last.Debt))
    if ($NoNew) { $termBorrow = [decimal]0 }
    $termFCFE = $termIncome-$termInvestment+$termBorrow
    $terminal = $termFCFE/($Rate-$g)
    $total = $pv+$terminal*$factor+$open.Excess
    [pscustomobject]@{
        ID=$ID; Rows=$rows; Opening=$open; Prob=[decimal]$case.Probability; Name=$case.Name
        Rate=$Rate; R=$rNew; G=$g; PctNOPAT=$g/$rNew; P5=$rows[4].Sales; P10=$last.Sales
        P5vs=$rows[4].Sales/[decimal]$case.Target[0]-1; P10vs=$last.Sales/[decimal]$case.Target[1]-1
        TerminalSales=$termSales; TerminalEBIT=$termEBIT; TerminalInterest=$termInterest
        TerminalNI=$termIncome; TerminalNOPAT=$termNOPAT; TerminalInvestment=$termInvestment
        TerminalBorrow=$termBorrow; TerminalFCFE=$termFCFE; Terminal=$terminal
        PVFCFE=$pv; PVTerminal=$terminal*$factor; Excess=$open.Excess
        Raw=$total/$Shares; Value=[math]::Max([decimal]0,$total/$Shares)
        TerminalPVShare=($terminal*$factor/$total)
    }
}

function Get-Distress([decimal]$Rate) {
    $receipts = [decimal]$Liquidation.Cash+$Q3WC[0]*[decimal]$Liquidation.AR+
        $Q3WC[1]*[decimal]$Liquidation.Inventory+$InitialPP*[decimal]$Liquidation.PP+
        (Get-Total $Easton)*[decimal]$Liquidation.Easton+[decimal]$Liquidation.Brand
    $claims = [decimal]$Liquidation.Costs + (Get-Total @($NoteData | ForEach-Object {$_.Face}))+
        $LeaseDebt+$Q3WC[3]*[decimal]$Liquidation.Trade+[decimal]$Liquidation.LeaseClaim+[decimal]$Liquidation.Other
    $factor = [decimal]1
    for ($i=1; $i -le $RecoveryPeriod; $i++) { $factor /= (1+$Rate) }
    $raw = ($receipts-$claims)*$factor/$Shares
    [pscustomobject]@{ ID='D'; Name='Credit Restructuring'; Prob=$DistressProbability; Receipts=$receipts; Claims=$claims; Raw=$raw; Value=[math]::Max([decimal]0,$raw) }
}

function Get-Weighted($Results) {
    $weight = [decimal]0
    foreach ($result in $Results) { $weight += $result.Prob*$result.Value }
    return $weight
}

function Get-ScenarioSet([decimal]$Rate,[switch]$NoNew,[switch]$Frozen,[hashtable]$Overrides=@{}) {
    foreach ($id in $Scenarios.Keys) {
        $o = @{}
        if ($Overrides.ContainsKey($id)) { $o = $Overrides[$id] }
        Get-Value -ID $id -Rate $Rate -Override $o -NoNew:$NoNew -Frozen:$Frozen
    }
    Get-Distress $Rate
}

$finalFile = Join-Path $PSScriptRoot '02-model-evidence-adjustments.ps1'
$finalOverrides = @{}
if (!$Initial -and (Test-Path $finalFile)) { . $finalFile }
$base = @(Get-ScenarioSet -Rate $BaseRate -Overrides $finalOverrides)
$baseWeight = Get-Weighted $base
if ($RankOnly) {
    $rank = foreach ($band in $Bands) {
        $ends = @()
        foreach ($end in @($band.Low,$band.High)) {
            $overrides = @{}
            foreach ($id in $Scenarios.Keys) {
                $o = @{}
                if ($finalOverrides.ContainsKey($id)) { $o = $finalOverrides[$id].Clone() }
                if ($band.IDs -contains $id) { $o[$band.Key] = [decimal]$end }
                $overrides[$id] = $o
            }
            $ends += Get-Weighted @(Get-ScenarioSet -Rate $BaseRate -Overrides $overrides)
        }
        [pscustomobject]@{
            Key=$band.Key; Title=$band.Title; IDs=($band.IDs -join ',')
            Low=$band.Low; High=$band.High; LowValue=$ends[0]; HighValue=$ends[1]
            MaxMove=[math]::Max([math]::Abs($ends[0]-$baseWeight),[math]::Abs($ends[1]-$baseWeight))
            Raise=$band.Raise; Lower=$band.Lower
        }
    }
    $rank = $rank | Sort-Object MaxMove -Descending
    if ($WriteSchedules) {
        $suffix = 'final'
        if ($Initial) { $suffix = 'initial' }
        $rank | Export-Csv (Join-Path $PSScriptRoot "02-model-ranking-$suffix.csv") -NoTypeInformation -Encoding UTF8
    }
    'Weighted base: {0:N4}' -f $baseWeight
    $rank | Format-Table Key,IDs,Low,High,@{L='LowValue';E={'{0:N4}' -f $_.LowValue}},@{L='HighValue';E={'{0:N4}' -f $_.HighValue}},@{L='MaxMove';E={'{0:N4}' -f $_.MaxMove}} -AutoSize
    return
}

$low = @(Get-ScenarioSet -Rate ($BaseRate-[decimal]0.01) -Overrides $finalOverrides)
$high = @(Get-ScenarioSet -Rate ($BaseRate+[decimal]0.01) -Overrides $finalOverrides)
$debtOff = @(Get-ScenarioSet -Rate $BaseRate -NoNew -Overrides $finalOverrides)
$flat = @(Get-ScenarioSet -Rate $BaseRate -Frozen -Overrides $finalOverrides)
$summary = for ($i=0; $i -lt $base.Count; $i++) {
    $item = $base[$i]
    [pscustomobject][ordered]@{
        ID=$item.ID; Name=$item.Name; Prob=$item.Prob; Value=$item.Value; Raw=$item.Raw
        Minus100=$low[$i].Value; Plus100=$high[$i].Value; NoNew=$debtOff[$i].Value; Frozen=$flat[$i].Value
        P5=$item.P5; P10=$item.P10; P5vs=$item.P5vs; P10vs=$item.P10vs
        PVFCFE=$item.PVFCFE; PVTerminal=$item.PVTerminal; Excess=$item.Excess
        R=$item.R; G=$item.G; PctNOPAT=$item.PctNOPAT; TerminalSales=$item.TerminalSales
        TerminalEBIT=$item.TerminalEBIT; TerminalInterest=$item.TerminalInterest; TerminalNI=$item.TerminalNI
        TerminalNOPAT=$item.TerminalNOPAT; TerminalInvestment=$item.TerminalInvestment
        TerminalBorrow=$item.TerminalBorrow; TerminalFCFE=$item.TerminalFCFE; Terminal=$item.Terminal
        TerminalPVShare=$item.TerminalPVShare; Receipts=$item.Receipts; Claims=$item.Claims
    }
}
if ($WriteSchedules) {
    $suffix = 'final'
    if ($Initial) { $suffix = 'initial' }
    $summary | Export-Csv (Join-Path $PSScriptRoot "02-model-summary-$suffix.csv") -NoTypeInformation -Encoding UTF8
    $base[0].Opening.GetEnumerator() | ForEach-Object {
        [pscustomobject]@{Input=$_.Key; Amount=(@($_.Value) -join ',')}
    } | Export-Csv (Join-Path $PSScriptRoot "02-model-opening-$suffix.csv") -NoTypeInformation -Encoding UTF8
    foreach ($item in $base) {
        if ($item.Rows) {
            $item.Rows | Export-Csv (Join-Path $PSScriptRoot "02-model-$($item.ID)-$suffix.csv") -NoTypeInformation -Encoding UTF8
        }
    }
}
'Date {0:yyyy-MM-dd}, r {1:P2}, shares {2:N6}, L {3:P5}, excess {4:N2}, weighted value {5:N4}' -f $ValuationDate,$BaseRate,$Shares,$base[0].Opening.L,$base[0].Excess,$baseWeight
$summary | Format-Table ID,Prob,@{L='Value';E={'{0:N4}' -f $_.Value}},@{L='Raw';E={'{0:N4}' -f $_.Raw}},@{L='P5';E={'{0:N0}' -f $_.P5}},@{L='P10';E={'{0:N0}' -f $_.P10}},@{L='Minus100';E={'{0:N2}' -f $_.Minus100}},@{L='Plus100';E={'{0:N2}' -f $_.Plus100}},@{L='NoNew';E={'{0:N2}' -f $_.NoNew}},@{L='Frozen';E={'{0:N2}' -f $_.Frozen}} -AutoSize



