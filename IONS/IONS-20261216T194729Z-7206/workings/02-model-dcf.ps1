param([switch]$Provisional, [switch]$Export)
$ErrorActionPreference = 'Stop'

# USD millions, millions of common shares, thousands of paid patient-years,
# and thousands of dollars per paid patient-year. Decimal arithmetic throughout.
$valuationDate = [datetime]'2026-12-16'
[decimal]$treasury = 0.0484
[decimal]$erp = 0.0462
[decimal]$discountRate = $treasury + $erp
[decimal]$historicalRevenue = 960.092
$base = @{
    Growth = [decimal]0.025; BroadPaidP10 = [decimal]64; LipidNetP10 = [decimal]18
    NarrowPaidP10 = [decimal]15; HaePaidP10 = [decimal]1.80; HaeNetP10 = [decimal]280
    RarePaidP10 = [decimal]1.25; DiranersenPaidP10 = [decimal]200
    ResearchP10 = [decimal]785; CommercialVariable = [decimal]0.17
    RecurringCollaborations = [decimal]125; RefiRate = [decimal]0.069
    PlantCapexP10 = [decimal]82; PrepaymentIntensity = [decimal]0.10
    TaxAttributes = [decimal]1; StatutoryState = [decimal]0.03
    UnitSupplyCost = [decimal]1; OtherPartnerSalesP10 = [decimal]1810
    BroadOverseasP10 = [decimal]198
}
$postReview = @{ LipidNetP10=[decimal]17; BroadPaidP10=[decimal]68; CommercialVariable=[decimal]0.155 }
if (-not $Provisional) {
    foreach ($key in $postReview.Keys) { $base[$key] = $postReview[$key] }
}
$ranges = [ordered]@{
    BroadPaidP10 = @(43, 85); LipidNetP10 = @(12, 25); NarrowPaidP10 = @(10, 23)
    HaePaidP10 = @(1.25, 2.35); HaeNetP10 = @(220, 340); RarePaidP10 = @(0.7, 1.75)
    DiranersenPaidP10 = @(100, 290); ResearchP10 = @(620, 950)
    CommercialVariable = @(0.125, 0.23); RecurringCollaborations = @(75, 175)
    RefiRate = @(0.057, 0.087); Growth = @(0.02, 0.032)
    PlantCapexP10 = @(60, 120); PrepaymentIntensity = @(0.07, 0.16)
    TaxAttributes = @(0.65, 1); StatutoryState = @(0.02, 0.043)
    UnitSupplyCost = @(0.75, 1.30); OtherPartnerSalesP10 = @(1100, 2200)
    BroadOverseasP10 = @(120, 260)
}
$cases = @(
    @{Id='A'; Name='Broad Lipid Access'; Probability=[decimal]0.35; Broad=$true; Alzheimer=$false; Early=$false; P5=2660; P10=2880}
    @{Id='B'; Name='Restricted Lipid Access'; Probability=[decimal]0.25; Broad=$false; Alzheimer=$false; Early=$false; P5=1700; P10=1830}
    @{Id='C'; Name='Dual Franchise Growth'; Probability=[decimal]0.10; Broad=$true; Alzheimer=$true; Early=$false; P5=2780; P10=3580}
    @{Id='D'; Name='Neurology Leads'; Probability=[decimal]0.10; Broad=$false; Alzheimer=$true; Early=$false; P5=1820; P10=2530}
    @{Id='E'; Name='Lipid Offset'; Probability=[decimal]0.05; Broad=$true; Alzheimer=$false; Early=$true; P5=2560; P10=2870}
    @{Id='F'; Name='Royalty Cliff'; Probability=[decimal]0.05; Broad=$false; Alzheimer=$false; Early=$true; P5=1600; P10=1820}
    @{Id='G'; Name='Growth Despite Generics'; Probability=[decimal]0.02; Broad=$true; Alzheimer=$true; Early=$true; P5=2680; P10=3570}
    @{Id='H'; Name='Neurology Offsets Generics'; Probability=[decimal]0.03; Broad=$false; Alzheimer=$true; Early=$true; P5=1720; P10=2520}
    @{Id='I'; Name='Creditor Restructuring'; Probability=[decimal]0.05}
)

# September 30, 2026 balance sheet and Note 7. Finance other obligations with the mortgage alone.
[decimal]$cashInvestments = 1883.907
[decimal]$publicEquity = 57.279
[decimal]$restrictedEquity = 55.4
[decimal]$privateEquity = 19.816
[decimal]$reserve = 100
[decimal]$mortgage = 8.6
[decimal]$face2028 = 575
[decimal]$face2030 = 770
[decimal]$openingDebt = $face2028 + $face2030 + $mortgage
[decimal]$leaseFinanceBook = 19.6
[decimal]$leaseFinanceRate = 0.07
[decimal]$leaseFinanceAnnualPayment = $leaseFinanceBook / 15
[decimal]$openingLeaseFinance = $leaseFinanceBook - $leaseFinanceAnnualPayment * 77 / 365
[decimal]$bookDebt = [decimal]754.289 + [decimal]569.974 + $mortgage + [decimal]566.028 + $leaseFinanceBook
[decimal]$bookEquity = 393.640
[decimal]$leverage = $bookDebt / ($bookDebt + $bookEquity)
[decimal]$fy24Funded = [decimal]628.535 + [decimal]565.026 + [decimal]542.212 + [decimal]8.714 + [decimal]32.352 + [decimal]588.351
[decimal]$fy25Funded = [decimal]431.948 + [decimal]751.495 + [decimal]567.830 + [decimal]563.042 + [decimal]8.561 + $leaseFinanceBook + [decimal]489.089
[decimal]$fy25Ebit = -381.684
[decimal]$ono2025Upfront = 280
[decimal]$saleLeasebackGain2025 = 4.2
[decimal]$basicShares = 166.545100
[decimal]$fullValueShares = 5.842275
[decimal]$options = 10.685102
[decimal]$optionShareFactor = [decimal]37.74 / [decimal]76.30
[decimal]$shares = $basicShares + $fullValueShares + $options * $optionShareFactor
[decimal]$quarterElapsed = 77 / [decimal]92
[decimal]$quarterRemaining = 15 / [decimal]92
[decimal]$fedRate = 0.21
[decimal]$stateIncomeFraction = 0.38
[decimal]$federalNolAtDate = 1556.5
[decimal]$stateNolAtDate = 690.6
[decimal]$federalCreditsAtDate = 285.5
[decimal]$stateCreditsAtDate = 151.7
[decimal]$royaltyCeiling = 550
[decimal]$royaltyPaidThroughSep = [decimal]44.628 + [decimal]44.981 + [decimal]52.452 + [decimal]35.986

# FY26 Q4 forecast. October's earned GSK milestone is dated separately from recurring receipts.
$quarter = [ordered]@{
    Lipid=[decimal]8.997; Hae=[decimal]35.807; Z=[decimal]4.5; Rare=[decimal]0
    Spin=[decimal]44; Wainua=[decimal]6; Hibsago=[decimal]1.5; Qalsody=[decimal]3.5
    Partner=[decimal]0; Legacy=[decimal]6.5; Collab=[decimal]32; Alzheimer=[decimal]0
    ProductCost=[decimal]9; Research=[decimal]216; Selling=[decimal]144.182
    Sbc=[decimal]48; Da=[decimal]5.5; Capex=[decimal]22; Licenses=[decimal]2
}
[decimal]$gskMilestone = 30
[decimal]$quarterInvestmentInterest = 17
[decimal]$cashCouponPaidBeforeDate = [decimal]5.03125
[decimal]$quarterOtherCashTaxAndDebt = 0.60
[decimal]$quarterWorkingCapital = 12
[decimal]$nineMonthRevenue = 756.762
[decimal]$nineMonthEbit = -350.416
[decimal]$royaltyStub = $quarter.Spin * [decimal]0.25 * $quarterElapsed
$products = @('Lipid','Hae','Z','Rare','Spin','Wainua','Hibsago','Qalsody','Partner','Legacy','Collab','Alzheimer')
[decimal]$quarterSales = 0
foreach ($product in $products) { $quarterSales += $quarter[$product] }
[decimal]$quarterEbit = $quarterSales - $quarter.ProductCost - $quarter.Research - $quarter.Selling - $quarter.Sbc - $quarter.Da
[decimal]$cashChangeToDate = ($quarterSales - $gskMilestone - $quarter.ProductCost - $quarter.Research - $quarter.Selling - $quarter.Capex - $quarter.Licenses - $quarterWorkingCapital + $quarterInvestmentInterest - $quarterOtherCashTaxAndDebt) * $quarterElapsed + $gskMilestone - $cashCouponPaidBeforeDate - $royaltyStub
[decimal]$dateCash = $cashInvestments + $cashChangeToDate
[decimal]$excess = $dateCash - $reserve + $publicEquity - $restrictedEquity

# The economic operating balance sheet excludes all investment holdings and the assigned royalty claim.
$opening = @{
    Ar=[decimal]88.340; Inventory=[decimal]28.578
    OtherAssets=([decimal]360.676 - $publicEquity + [decimal]160.995 - $privateEquity + $quarterWorkingCapital * $quarterElapsed)
    Ppe=([decimal]162.059 + ($quarter.Capex - $quarter.Da) * $quarterElapsed)
    LicenseAssets=$quarter.Licenses * $quarterElapsed; RightOfUse=[decimal]228.035
    TradeAccruals=([decimal]27.113 + [decimal]61.379 + [decimal]116.177 + [decimal]0.109 + [decimal]22.123 + [decimal]20.323 - $mortgage - $leaseFinanceBook)
    Deferred=([decimal]70.203 + [decimal]48.755); Lease=[decimal]262.477
}

# Calendar run rates. Values are scaled or blended below. 2027-2036, in order.
$drivers = @{
    BroadUnits=@(3.6,9,18,28,40,48,56,61,59.8,64); BroadPrice=@(29.5,29.5,29.25,29,28.75,27.5,25.5,21.7,18.5,18)
    BroadOverseas=@(8,28,55,90,150,170,186,190,194,198)
    NarrowUnits=@(2.2,4.6,7,9.7,12,13.1,14,14.6,14.4,15); NarrowPrice=@(27,26.5,26,25.5,25,24,22,18.7,16.8,16)
    NarrowOverseas=@(3,9,17,29,40,45,50,55,58,60)
    HaeUnits=@(0.72,0.94,1.13,1.31,1.45,1.55,1.64,1.71,1.76,1.8)
    HaePrice=@(310,318,321,317,306,303,300,296,289,280); HaeOverseas=@(10,12,20,29,36.3,42,45,47,45,46)
    ZanUnits=@(0.09,0.13,0.17,0.20,0.22,0.23,0.24,0.245,0.25,0.25)
    ZanPrice=@(465,475,480,480,480,470,460,450,440,430); ZanOverseas=@(3,6,12,18,22,26,31,35,38,40)
    RareUnits=@(0,0,0.14,0.39,0.70,0.78,0.90,1.02,1.17,1.25)
    RarePrice=@(248,248,248,247,246,245,244,243,242,242)
    SpinOrdinaryPartner=@(1590,1515,1450,1350,1185,1010,850,690,500,370)
    SpinEarlyPartner=@(1590,1480,850,540,445,420,395,360,320,296)
    WainuaPartner=@(270,317,347,389,425,430,418,385,310,258)
    HibsagoCourses=@(4,11,19,27,34,37,39,40,41,42); HibsagoNet=@(26,29,31,31,31,30,28,25,21,18)
    QalsodyPartner=@(145,175,210,245,277,288,300,311,321,330)
    OtherPartnerUnderlying=@(0,100,330,615,990,1120,1290,1510,1490,1810)
    Legacy=@(27,25,23,21,18,17,16,15,14,13)
    Services=@(102,95,86,77,70,66,63,61,61,61)
    Milestones=@(138,115,100,80,70,65,65,66,64,64)
    AdUnits=@(0,0,0,0,22,46,78,116,179,200)
    AdMilestones=@(0,8,0,0,43,0,0,0,0,0)
    Platform=@(321,325,329,334,339,346,351,356,361,365)
    Trials=@(510,518,521,510,489,452,431,420,413,420)
    BroadLaunch=@(112,119,112,98,86,75,65,56,49,43)
    NarrowLaunch=@(105,91,72,54,44,38,33,29,27,26)
    Corporate=@(280,283,286,291,295,299,302,306,309,312)
    Sbc=@(165,164,163,162,160,157,155,153,151,151)
    PlantCapex=@(78,80,83,85,88,88,87,85,83,82)
    PlantDa=@(21,24,27,31,35,39,42,45,48,51)
    Licenses=@(9,10,11,12,12,12,12,11,11,11)
    Deferred=@(99,84,72,64,59,55,53,52,52,53)
}
[decimal]$spinRate = 0.135
[decimal]$wainuaRate = 0.16
[decimal]$hibsagoRate = 0.11
[decimal]$qalsodyRate = 0.135
[decimal]$otherRoyaltyRate = 0.12
[decimal]$diranersenRate = 0.14
[decimal]$diranersenNetPrice = 25
[decimal]$lipidCostPerPatient = 4
[decimal]$haeCostPerPatient = 18
[decimal]$zanCostPerPatient = 36
[decimal]$rareCostPerPatient = 22
$preFadeYear = 7
$default = @{Close=2; CashBurn=785; OwnedProceeds=230; PartnerProceeds=110; TangibleProceeds=45; PriorityAndWindDown=160}

function Get-Max([decimal]$a, [decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function Get-Min([decimal]$a, [decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function Get-Discount([decimal]$rate, [int]$periods) {
    [decimal]$factor = 1
    for ($year = 1; $year -le $periods; $year++) { $factor *= [decimal]1 + $rate }
    $factor
}
if (([decimal]121 / (Get-Discount ([decimal]0.1) 2)) -ne [decimal]100) { throw 'Discount factor check failed.' }

function Get-CalendarYear($Case, $Inputs, [int]$index) {
    [decimal]$progress = ($index + 1) / [decimal]10
    [decimal]$taper = (Get-Max 0 ($index - 3)) / [decimal]6
    [decimal]$spendRamp = (Get-Max 0 ($index - 1)) / [decimal]8
    [decimal]$lipidUnits = 0
    [decimal]$lipidPrice = 0
    [decimal]$lipidOverseas = 0
    if ($Case.Broad) {
        $lipidUnits = [decimal]$drivers.BroadUnits[$index] * (1 + ($Inputs.BroadPaidP10 / 64 - 1) * $progress)
        $lipidPrice = [decimal]$drivers.BroadPrice[$index] + ($Inputs.LipidNetP10 - 18) * $taper
        $lipidOverseas = [decimal]$drivers.BroadOverseas[$index] * (1 + ($Inputs.BroadOverseasP10 / 198 - 1) * $progress)
    } else {
        $lipidUnits = [decimal]$drivers.NarrowUnits[$index] * (1 + ($Inputs.NarrowPaidP10 / 15 - 1) * $progress)
        $lipidPrice = [decimal]$drivers.NarrowPrice[$index] + ($Inputs.LipidNetP10 - 18) * $taper * [decimal]0.80
        $lipidOverseas = [decimal]$drivers.NarrowOverseas[$index]
    }
    [decimal]$haeUnits = [decimal]$drivers.HaeUnits[$index] * (1 + ($Inputs.HaePaidP10 / [decimal]1.8 - 1) * $progress)
    [decimal]$haePrice = [decimal]$drivers.HaePrice[$index] + ($Inputs.HaeNetP10 - 280) * $progress
    [decimal]$zanUnits = $drivers.ZanUnits[$index]
    [decimal]$rareUnits = [decimal]$drivers.RareUnits[$index] * $Inputs.RarePaidP10 / [decimal]1.25
    [decimal]$spinVolume = $drivers.SpinOrdinaryPartner[$index]
    if ($Case.Early) { $spinVolume = $drivers.SpinEarlyPartner[$index] }
    [decimal]$spin = $spinVolume * $spinRate
    [decimal]$qalsody = $qalsodyRate * [decimal]$drivers.QalsodyPartner[$index]
    [decimal]$alzheimer = 0
    if ($Case.Alzheimer) {
        $alzheimer = [decimal]$drivers.AdUnits[$index] * $Inputs.DiranersenPaidP10 / 200 * $diranersenNetPrice * $diranersenRate + [decimal]$drivers.AdMilestones[$index]
    }
    [decimal]$direct = $lipidUnits * $lipidPrice + $haeUnits * $haePrice + $zanUnits * [decimal]$drivers.ZanPrice[$index] + $rareUnits * [decimal]$drivers.RarePrice[$index]
    [decimal]$research = [decimal]$drivers.Platform[$index] + [decimal]$drivers.Trials[$index] + ($Inputs.ResearchP10 - 785) * $spendRamp
    [decimal]$launch = $drivers.BroadLaunch[$index]
    [decimal]$corporate = $drivers.Corporate[$index]
    if (-not $Case.Broad) {
        $launch = $drivers.NarrowLaunch[$index]
        $research -= 120 * $spendRamp
        $corporate -= 55 * $spendRamp
    }
    if ($Case.Early) {
        $research -= 24 * $spendRamp
        $corporate -= 10 * $spendRamp
    }
    $result = [ordered]@{
        Lipid=$lipidUnits * $lipidPrice + $lipidOverseas
        Hae=$haeUnits * $haePrice + [decimal]$drivers.HaeOverseas[$index]
        Z=$zanUnits * [decimal]$drivers.ZanPrice[$index] + [decimal]$drivers.ZanOverseas[$index]
        Rare=$rareUnits * [decimal]$drivers.RarePrice[$index]; Spin=$spin
        Wainua=$wainuaRate * [decimal]$drivers.WainuaPartner[$index]
        Hibsago=$hibsagoRate * [decimal]$drivers.HibsagoCourses[$index] * [decimal]$drivers.HibsagoNet[$index]
        Qalsody=$qalsody; Partner=$otherRoyaltyRate * [decimal]$drivers.OtherPartnerUnderlying[$index] * (1 + ($Inputs.OtherPartnerSalesP10 / 1810 - 1) * $progress)
        Legacy=[decimal]$drivers.Legacy[$index]
        Collab=[decimal]$drivers.Services[$index] + [decimal]$drivers.Milestones[$index] + ($Inputs.RecurringCollaborations - 125) * $progress
        Alzheimer=$alzheimer
        ProductCost=($lipidUnits * $lipidCostPerPatient + $haeUnits * $haeCostPerPatient + $zanUnits * $zanCostPerPatient + $rareUnits * $rareCostPerPatient) * $Inputs.UnitSupplyCost + [decimal]6
        Research=$research
        Selling=$corporate + $launch + $Inputs.CommercialVariable * $direct + [decimal]0.16 * $spin + [decimal]0.14 * $qalsody
        Sbc=[decimal]$drivers.Sbc[$index]; Da=[decimal]$drivers.PlantDa[$index]
        Capex=[decimal]$drivers.PlantCapex[$index] + ($Inputs.PlantCapexP10 - 82) * $progress
        Licenses=[decimal]$drivers.Licenses[$index]
    }
    $result
}

function Get-AnnualRows($Case, $Inputs) {
    $calendar = @(for ($i = 0; $i -lt 10; $i++) { Get-CalendarYear $Case $Inputs $i })
    for ($i = 0; $i -lt 10; $i++) {
        $year = 2027 + $i
        $previous = $quarter
        [decimal]$previousWeight = $quarterRemaining
        if ($i -gt 0) {
            $previous = $calendar[$i-1]
            $previousWeight = [decimal]15 / ([datetime]::new($year,1,1) - [datetime]::new($year-1,1,1)).Days
        }
        [decimal]$currentWeight = 1 - [decimal]15 / ([datetime]::new($year+1,1,1) - [datetime]::new($year,1,1)).Days
        $row = [ordered]@{Period=($i+1); Date=$valuationDate.AddYears($i+1)}
        foreach ($field in $calendar[$i].Keys) {
            [decimal]$previousValue = $previous[$field]
            if ($i -eq 0 -and $field -eq 'Collab') { $previousValue -= $gskMilestone }
            $row[$field] = $previousValue * $previousWeight + [decimal]$calendar[$i][$field] * $currentWeight
        }
        $row.Revenue = [decimal]0
        foreach ($product in $products) { $row.Revenue += $row[$product] }
        $row.Direct = $row.Lipid + $row.Hae + $row.Z + $row.Rare
        $row.Royalty = $row.Revenue - $row.Direct - $row.Collab - $row.Legacy
        [decimal]$assignmentFromPrevious = Get-Min $previous.Spin (1500 * $spinRate)
        [decimal]$assignmentFromCurrent = Get-Min $calendar[$i].Spin (1500 * $spinRate)
        [decimal]$previousPct = 0.45
        [decimal]$currentPct = 0.45
        if ($i -le 1) { $previousPct = 0.25 }
        if ($i -eq 0) { $currentPct = 0.25 }
        $row.AssignmentBeforeCap = $assignmentFromPrevious * $previousWeight * $previousPct + $assignmentFromCurrent * $currentWeight * $currentPct
        $row
    }
}

function Get-AssignedPayments($Rows) {
    [decimal]$remaining = $royaltyCeiling - $royaltyPaidThroughSep - $royaltyStub
    $payments = @(foreach ($row in $Rows) {
        [decimal]$paid = Get-Min $remaining $row.AssignmentBeforeCap
        $remaining -= $paid
        $paid
    })
    [decimal]$annual = $Rows[-1].Spin * [decimal]0.45
    $tail = @(for ($i = 1; $i -le 35 -and $remaining -gt [decimal]0.0001; $i++) {
        $annual *= [decimal]0.92
        [decimal]$paid = Get-Min $remaining $annual
        $remaining -= $paid
        $paid
    })
    [decimal]$principal = 0
    foreach ($paid in ($payments + $tail)) { $principal += $paid }
    @{Explicit=$payments; Tail=$tail; Principal=$principal}
}

function Get-CashTax([decimal]$pretax, $pool, $Inputs, [int]$period) {
    if ($period -ge 6) { $pool.StateNol *= [decimal]0.90 }
    if ($period -ge 11) { $pool.FedCredit *= [decimal]0.90 }
    if ($pretax -le 0) {
        $pool.FedNol -= $pretax * [decimal]0.90 * $Inputs.TaxAttributes
        $pool.StateNol -= $pretax * $stateIncomeFraction * $Inputs.TaxAttributes
        return [decimal]1.5
    }
    [decimal]$fedOffset = Get-Min $pool.FedNol ($pretax * [decimal]0.80)
    [decimal]$stateOffset = Get-Min $pool.StateNol ($pretax * $stateIncomeFraction)
    $pool.FedNol -= $fedOffset
    $pool.StateNol -= $stateOffset
    [decimal]$fedTax = ($pretax - $fedOffset) * $fedRate
    [decimal]$stateTax = ($pretax - $stateOffset / $stateIncomeFraction) * $Inputs.StatutoryState
    [decimal]$fedUsed = Get-Min $pool.FedCredit ($fedTax * [decimal]0.75)
    [decimal]$stateUsed = Get-Min $pool.StateCredit ($stateTax * [decimal]0.60)
    $pool.FedCredit -= $fedUsed
    $pool.StateCredit -= $stateUsed
    $fedTax - $fedUsed + $stateTax - $stateUsed + [decimal]1.5
}

function Get-OrdinaryInterest([decimal]$debt, [decimal]$refiRate, [int]$period) {
    [decimal]$existing = 0
    [decimal]$existingInterest = 0
    if ($period -le 2) {
        $existing += $face2028
        [decimal]$original = 1
        if ($period -eq 2) { $original = [decimal]([datetime]'2028-06-15' - [datetime]'2027-12-16').Days / 366 }
        $existingInterest += $face2028 * ([decimal]0.0175 * $original + $refiRate * (1 - $original))
    }
    if ($period -le 4) {
        $existing += $face2030
        if ($period -eq 4) { $existingInterest += $face2030 * $refiRate * [decimal]15 / 365 }
    }
    if ($period -eq 1) {
        $existing += $mortgage
        $existingInterest += $mortgage * (([decimal]0.042 * 7 + $refiRate * 5) / 12)
    }
    $existingInterest + ($debt - $existing) * $refiRate
}

function Get-OperatingValue($Case, $Inputs, [decimal]$rate, [bool]$noBorrow, [bool]$freeze) {
    [decimal]$newDebtFraction = $leverage
    if ($noBorrow) { $newDebtFraction = 0 }
    $income = @(Get-AnnualRows $Case $Inputs)
    $assign = Get-AssignedPayments $income
    [decimal]$rpDebt = $assign.Principal
    [decimal]$debt = $openingDebt
    [decimal]$leaseDebt = $openingLeaseFinance
    $balance = $opening.Clone()
    $tax = @{
        FedNol=$federalNolAtDate * $Inputs.TaxAttributes; StateNol=$stateNolAtDate * $Inputs.TaxAttributes
        FedCredit=$federalCreditsAtDate * $Inputs.TaxAttributes; StateCredit=$stateCreditsAtDate * $Inputs.TaxAttributes
    }
    [decimal]$prevNwc = $balance.Ar + $balance.Inventory + $balance.OtherAssets - $balance.TradeAccruals - $balance.Deferred
    [decimal]$equity = $reserve + $prevNwc + $balance.Ppe + $balance.LicenseAssets + $balance.RightOfUse - $balance.Lease - $debt - $rpDebt - $leaseDebt
    [decimal]$explicitPv = 0
    [decimal]$prevRevenue = $historicalRevenue
    $preFade = @{}
    $rows = @(foreach ($row in $income) {
        $i = $row.Period - 1
        [decimal]$revenue = $row.Revenue
        [decimal]$margin = ($revenue - $row.ProductCost - $row.Research - $row.Selling - $row.Sbc - $row.Da) / $revenue
        if ($freeze -and $row.Period -gt $preFadeYear) {
            $row.Capex = $preFade.Capex * $revenue
            $row.Da = $preFade.Da * $revenue
            $row.Research = $revenue * (1 - $preFade.Margin) - $row.ProductCost - $row.Selling - $row.Sbc - $row.Da
            $margin = $preFade.Margin
        }
        [decimal]$ebit = $revenue * $margin
        [decimal]$interest = (Get-OrdinaryInterest $debt $Inputs.RefiRate $row.Period) + $leaseDebt * $leaseFinanceRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$cashTax = Get-CashTax $pretax $tax $Inputs $row.Period
        [decimal]$netIncome = $pretax - $cashTax

        [decimal]$ar = [decimal]0.125 * $row.Direct + [decimal]0.17 * $row.Royalty + [decimal]0.10 * $row.Collab
        [decimal]$inventory = [decimal]0.65 * $row.ProductCost
        [decimal]$otherAssets = 140 + $Inputs.PrepaymentIntensity * $row.Direct + [decimal]0.15 * ($row.Research + $row.Selling)
        [decimal]$tradeAccruals = 36 + [decimal]0.45 * $row.ProductCost + [decimal]0.10 * ($row.Research + $row.Selling) + [decimal]0.07 * $row.Direct
        [decimal]$deferred = $drivers.Deferred[$i]
        [decimal]$nwc = $ar + $inventory + $otherAssets - $tradeAccruals - $deferred
        if ($freeze -and $row.Period -gt $preFadeYear) {
            $otherAssets += $preFade.Nwc * $revenue - $nwc
            $nwc = $preFade.Nwc * $revenue
        }
        if ($row.Period -eq $preFadeYear) {
            $preFade = @{Margin=$margin; Capex=$row.Capex/$revenue; Da=$row.Da/$revenue; Nwc=$nwc/$revenue}
        }
        [decimal]$deltaNwc = $nwc - $prevNwc
        [decimal]$invest = $row.Capex - $row.Da + $deltaNwc + $row.Licenses
        [decimal]$newDebt = $newDebtFraction * $invest
        [decimal]$payment = $assign.Explicit[$i]
        [decimal]$leasePayment = Get-Min $leaseDebt $leaseFinanceAnnualPayment
        [decimal]$financingNet = $newDebt - $payment - $leasePayment
        [decimal]$owner = $netIncome - $invest + $financingNet
        [decimal]$pv = $owner / (Get-Discount $rate $row.Period)
        $explicitPv += $pv

        $debt += $newDebt
        $rpDebt -= $payment
        $leaseDebt -= $leasePayment
        $equity += $netIncome - $owner
        [decimal]$licenseDa = $row.Da * [decimal]0.08
        $balance.Ppe += $row.Capex - ($row.Da - $licenseDa)
        $balance.LicenseAssets += $row.Licenses - $licenseDa
        if ($row.Period -le 7) { $balance.RightOfUse -= 5; $balance.Lease -= 5 }
        [decimal]$asset = $reserve + $ar + $inventory + $otherAssets + $balance.Ppe + $balance.LicenseAssets + $balance.RightOfUse
        [decimal]$operatingLiab = $tradeAccruals + $deferred + $balance.Lease
        [decimal]$rightSide = $operatingLiab + $debt + $rpDebt + $leaseDebt + $equity
        if (([math]::Abs([decimal]($asset - $rightSide))) -gt [decimal]0.00001) { throw "Unbalanced $($Case.Id) P$($row.Period)." }
        [pscustomobject]@{
            Id=$Case.Id; Period=$row.Period; Date=$row.Date.ToString('yyyy-MM-dd'); Revenue=$revenue; Growth=$revenue/$prevRevenue-1
            Lipid=$row.Lipid; Hae=$row.Hae; Zan=$row.Z; Rare=$row.Rare; Spin=$row.Spin; Wainua=$row.Wainua
            Hibsago=$row.Hibsago; Qalsody=$row.Qalsody; Partner=$row.Partner; Legacy=$row.Legacy; Collab=$row.Collab; Diranersen=$row.Alzheimer
            Cogs=$row.ProductCost; Research=$row.Research; Selling=$row.Selling; Sbc=$row.Sbc; Da=$row.Da
            Ebit=$ebit; Margin=$margin; Interest=$interest; Tax=$cashTax; NetIncome=$netIncome
            Capex=$row.Capex; DeltaNwc=$deltaNwc; Licenses=$row.Licenses; NetInvestment=$invest
            NewDebt=$newDebt; Assigned=$payment; LeaseFinancePayment=$leasePayment; NetBorrowing=$financingNet; Owner=$owner; Pv=$pv
            Ar=$ar; Inventory=$inventory; OtherOperatingAssets=$otherAssets; Ppe=$balance.Ppe; LicenseAssets=$balance.LicenseAssets; Rou=$balance.RightOfUse
            TradeAccruals=$tradeAccruals; Deferred=$deferred; Lease=$balance.Lease; Nwc=$nwc
            Assets=$asset; OperatingLiabilities=$operatingLiab; Debt=$debt; AssignedBalance=$rpDebt; LeaseFinanceBalance=$leaseDebt; Equity=$equity; BalanceCheck=$asset-$rightSide
            FedNol=$tax.FedNol; StateNol=$tax.StateNol; FedCredits=$tax.FedCredit; StateCredits=$tax.StateCredit
        }
        $prevRevenue = $revenue
        $prevNwc = $nwc
    })

    $last = $rows[-1]
    [decimal]$g = $Inputs.Growth
    [decimal]$return = $rate
    [decimal]$statutory = $fedRate + $Inputs.StatutoryState
    [decimal]$termRevenue = $last.Revenue * (1 + $g)
    [decimal]$termEbit = $termRevenue * $last.Margin
    [decimal]$termNopat = $termEbit * (1 - $statutory)
    [decimal]$termInterest = $last.Debt * $Inputs.RefiRate
    [decimal]$termPretax = $termEbit - $termInterest
    [decimal]$termNi = $termPretax * (1 - $statutory)
    [decimal]$termInvestment = $g / $return * $termNopat
    [decimal]$termBorrowing = $newDebtFraction * $termInvestment
    [decimal]$termOwner = $termNi - $termInvestment + $termBorrowing
    [decimal]$terminal = $termOwner / ($rate - $g)
    [decimal]$tailPv = 0
    for ($i = 0; $i -lt $assign.Tail.Count; $i++) { $tailPv += $assign.Tail[$i] / (Get-Discount $rate ($rows.Count + $i + 1)) }
    # Value FY25-vintage tax attributes remaining after year ten as a finite cash-tax benefit.
    [decimal]$taxTailPv = 0
    [decimal]$tailPretax = $termPretax
    for ($i = 1; $i -le 30; $i++) {
        [decimal]$statutoryTax = [decimal]1.5 + $statutory * $tailPretax
        [decimal]$actualTax = Get-CashTax $tailPretax $tax $Inputs ($rows.Count + $i)
        [decimal]$benefit = $statutoryTax - $actualTax
        if ($benefit -le [decimal]0.001) { break }
        $taxTailPv += $benefit / (Get-Discount $rate ($rows.Count + $i))
        $tailPretax *= 1 + $g
    }
    [decimal]$terminalPv = $terminal / (Get-Discount $rate $rows.Count)
    [decimal]$leaseTailPv = 0
    [decimal]$leaseTail = $last.LeaseFinanceBalance
    for ($i = 1; $leaseTail -gt [decimal]0.0001; $i++) {
        [decimal]$principal = Get-Min $leaseTail $leaseFinanceAnnualPayment
        [decimal]$leaseCash = $principal + $leaseTail * $leaseFinanceRate * (1 - $statutory)
        $leaseTailPv += $leaseCash / (Get-Discount $rate ($rows.Count + $i))
        $leaseTail -= $principal
    }
    [decimal]$unfloored = ($explicitPv + $terminalPv - $tailPv - $leaseTailPv + $taxTailPv + $excess) / $shares
    [pscustomobject]@{
        Id=$Case.Id; Name=$Case.Name; Probability=$Case.Probability; Rows=$rows; Raw=$unfloored; Value=(Get-Max 0 $unfloored)
        ExplicitPv=$explicitPv; TerminalPv=$terminalPv; TailPv=$tailPv; LeaseTailPv=$leaseTailPv; TaxTailPv=$taxTailPv; Return=$return; ReinvestShare=$g/$return
        TerminalRevenue=$termRevenue; TerminalEbit=$termEbit; TerminalNopat=$termNopat; TerminalInterest=$termInterest
        TerminalNi=$termNi; TerminalInvestment=$termInvestment; TerminalBorrowing=$termBorrowing; TerminalOwner=$termOwner; TerminalValue=$terminal
        P5Gap=$rows[4].Revenue/[decimal]$Case.P5-1; P10Gap=$last.Revenue/[decimal]$Case.P10-1; OpeningAssigned=$assign.Principal
    }
}

function Get-Portfolio($Inputs, [decimal]$rate, [bool]$noBorrow, [bool]$freeze) {
    foreach ($case in $cases) {
        if ($case.Id -ne 'I') { Get-OperatingValue $case $Inputs $rate $noBorrow $freeze; continue }
        [decimal]$cashAtSale = Get-Max 0 ($dateCash - [decimal]$default.CashBurn)
        [decimal]$estate = $cashAtSale + [decimal]$default.OwnedProceeds + [decimal]$default.PartnerProceeds + [decimal]$default.TangibleProceeds
        [decimal]$residue = $estate - $openingDebt - $openingLeaseFinance - [decimal]$default.PriorityAndWindDown
        [decimal]$perShare = $residue / (Get-Discount $rate $default.Close) / $shares
        [pscustomobject]@{Id='I';Name=$case.Name;Probability=$case.Probability;Value=(Get-Max 0 $perShare);Raw=$perShare;Estate=$estate;CashAtSale=$cashAtSale;Residue=$residue}
    }
}
function Get-Weighted($Portfolio) {
    [decimal]$weighted = 0
    foreach ($result in $Portfolio) { $weighted += $result.Value * $result.Probability }
    $weighted
}

$results = @(Get-Portfolio $base $discountRate $false $false)
$down = @(Get-Portfolio $base ($discountRate - [decimal]0.01) $false $false)
$up = @(Get-Portfolio $base ($discountRate + [decimal]0.01) $false $false)
$noBorrow = @(Get-Portfolio $base $discountRate $true $false)
$freeze = @(Get-Portfolio $base $discountRate $false $true)
$sensitivities = @(for ($i = 0; $i -lt $results.Count; $i++) {
    [pscustomobject]@{Id=$results[$i].Id; Base=$results[$i].Value; Raw=$results[$i].Raw; Minus100=$down[$i].Value; Plus100=$up[$i].Value; NoBorrow=$noBorrow[$i].Value; Prefade=$freeze[$i].Value}
})
$weightedValue = Get-Weighted $results
$rangesTested = @(foreach ($range in $ranges.GetEnumerator()) {
    $low = $base.Clone()
    $high = $base.Clone()
    $low[$range.Key] = [decimal]$range.Value[0]
    $high[$range.Key] = [decimal]$range.Value[1]
    [decimal]$lowValue = Get-Weighted @(Get-Portfolio $low $discountRate $false $false)
    [decimal]$highValue = Get-Weighted @(Get-Portfolio $high $discountRate $false $false)
    [pscustomobject]@{Assumption=$range.Key; Base=$base[$range.Key]; Low=$low[$range.Key]; High=$high[$range.Key]; ValueAtLow=$lowValue; ValueAtHigh=$highValue; Span=[math]::Abs([decimal]($highValue-$lowValue))}
})

if ($Export) {
    $label = 'final'
    if ($Provisional) { $label = 'initial' }
    $valueFields = @($results[0].PSObject.Properties.Name | Where-Object { $_ -ne 'Rows' }) + @('Estate','CashAtSale','Residue')
    $results | Select-Object -Property $valueFields | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-values-$label.csv") -NoTypeInformation -Encoding UTF8
    $allRows = foreach ($result in $results) { $result.Rows }
    $allRows | Where-Object { $null -ne $_ } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedules-$label.csv") -NoTypeInformation -Encoding UTF8
    $sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-sensitivities-$label.csv") -NoTypeInformation -Encoding UTF8
    $rangesTested | Sort-Object Span -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-evidence-$label.csv") -NoTypeInformation -Encoding UTF8
}

'r={0:P2}  g={1:P2}  shares={2:N4}  excess={3:N3}  L={4:P4}' -f $discountRate,$base.Growth,$shares,$excess,$leverage
'Cash at date {0:N3} (change {1:N3}); FY26 Q4 revenue {2:N3}, EBIT {3:N3}; FY26 revenue {4:N3}, EBIT {5:N3}' -f $dateCash,$cashChangeToDate,$quarterSales,$quarterEbit,($nineMonthRevenue+$quarterSales),($nineMonthEbit+$quarterEbit)
[decimal]$probabilityCheck = 0
foreach ($case in $cases) { $probabilityCheck += $case.Probability }
if ($probabilityCheck -ne 1) { throw 'Probabilities do not sum to one.' }
'Funded book debt {0:N3}; probability {1:F2}; weighted value {2:N4}' -f $bookDebt,$probabilityCheck,$weightedValue
'FY25 funded capital average {0:N3}; ROIC {1:P2}; excluding Ono upfront and sale-leaseback gain {2:P2}' -f (($fy24Funded+$fy25Funded)/2),($fy25Ebit/(($fy24Funded+$fy25Funded)/2)),(($fy25Ebit-$ono2025Upfront-$saleLeasebackGain2025)/(($fy24Funded+$fy25Funded)/2))
'Alnylam incremental non-GAAP SG&A / product sales, Q3 YoY: {0:P2}' -f (([decimal]295.743-[decimal]262.590)/([decimal]1291.946-[decimal]851.082))
'Weighted minus 100bp {0:N3}; plus 100bp {1:N3}; no new borrowing {2:N3}; pre-fade {3:N3}' -f (Get-Weighted $down),(Get-Weighted $up),(Get-Weighted $noBorrow),(Get-Weighted $freeze)
$sensitivities | Format-Table -AutoSize
$rangesTested | Sort-Object Span -Descending | Format-Table -AutoSize
