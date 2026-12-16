param(
    [ValidateSet('Base','Grid','Ranges','All')][string]$Mode = 'All',
    [string]$Assumption,
    [decimal]$InputValue,
    [switch]$Initial,
    [switch]$Save
)
$ErrorActionPreference = 'Stop'

# USD millions and millions of shares. Rate inputs are decimals. Everything
# needed to reproduce or change the model is here and requires no network.
$valuationDate = [datetime]'2026-12-15'
$treasury = 0.0484d
$erp = 0.0462d
$shares = 56.072366d
$probability = [ordered]@{ A = .55d; B = .25d; C = .15d; D = .05d }
$size5 = @{ A = 4650d; B = 5300d; C = 3800d }
$size10 = @{ A = 5550d; B = 7100d; C = 4050d }

# Aug 29, 2026 10-K. Operating assets/(liabilities) reflect GAAP's true sale.
$filed = @{
    Cash=65.028d; Debt=476.947d; Equity=1425.707d; SoldAR=350d; AR=451.550d
    Inventory=688.738d; Prepaid=114.097d; AP=237.978d; Accrued=161.475d
    PPE=339.023d; Intangibles=69.919d; Goodwill=723.977d; ROU=50.761d
    OtherAssets=5.922d; Lease=51.247d; DeferredTax=142.101d; OtherLiabilities=13.560d
    ExitCost=18.403d; AcquisitionPayable=.720d; Revenue=4009.703d; COGS=2370.450d
}
$stub = @{
    FY26QuarterSales=@(965.684d,917.774d,1047.083d,1079.162d)
    QuarterDays=@(62d,63d,64d,64d); FY27Q2ElapsedDays=12d; FY28Q2ElapsedDays=13d
    FY27Q1ADS=.10d; FY27Q1AdjustedMargin=.098d; FY27Q2Margin=.097d
    OpeningCustomerMix=@(.55d,.36d,.09d)
    CoreADS=@(.085d,.065d,.040d); NationalADS=@(.08d,.065d,.055d)
    PublicADS=@(.025d,.030d,.030d)
    FY27CashDayShare=(74d / 253d); FY27Capex=95d; FY27DA=102.5d; FY27Cloud=5d
    RevolverRepayment=25d; Dividend=49.714d; Buybacks=5d; MinimumCash=40d
    ARBuild=15d; InventoryBuild=20d; PrepaidBuild=25d; APBuild=1.3d; AccruedBuild=.7d
    PastCashSBC=5.5d; StubInterest=7.5d
    FederalNOL=4.759d; FederalTax=.21d; AcquisitionPaymentYear=1
    ExitPayments=@(4.843d,4.52d,4.52d,4.52d,0d,0d,0d,0d,0d,0d)
    CapexFY28=@{A=101d;B=115d;C=94d}; DAFY28=@{A=105d;B=109d;C=101d}
    Q1FY28Growth=@{ A=@(.051d,.056d,.024d); B=@(.059d,.095d,.025d); C=@(.024d,.018d,.020d) }
}

# Calendar years 2027-36. From P2 forward 253 standardized selling days.
# Usage = recurring per-site real demand. Net wins = additions/conversions less loss.
# A broad cycle is shared. The different trough changes reflect customer mix.
# Costs expressed as percentages of total sales, except days and funding rates.
$paths = @{
    A = @{
        Usage=@(0d,.020d,-.175d,.100d,.093d,.021d,.019d,.017d,.014d,.012d)
        Price=@(0d,.016d,.013d,.020d,.018d,.018d,.018d,.018d,.018d,.017d)
        Core=@(0d,.002d,-.004d,.006d,.003d,.003d,.003d,.003d,.002d,.002d)
        National=@(0d,.006d,.003d,.009d,.008d,.010d,.010d,.009d,.006d,.004d)
        Public=@(0d,-.001d,0d,.003d,.001d,.002d,.001d,.001d,.001d,.001d)
        Gross=@(.409d,.409d,.402d,.405d,.409d,.410d,.410d,.409d,.409d,.408d)
        Payroll=@(.1615d,.161d,.186d,.172d,.160d,.158d,.156d,.155d,.155d,.155d)
        Freight=@(.036d,.0357d,.038d,.037d,.0355d,.0352d,.035d,.0348d,.0347d,.0347d)
        Other=@(.0785d,.078d,.088d,.083d,.077d,.0765d,.076d,.0755d,.0755d,.075d)
        SBC=@(.0048d,.0048d,.0052d,.005d,.0049d,.0049d,.0049d,.0049d,.0049d,.0049d)
        DA=@(0d,.0236d,.027d,.025d,.0232d,.0232d,.0233d,.0234d,.0234d,.0234d)
        Capex=@(0d,.0235d,.022d,.0245d,.026d,.0255d,.025d,.0249d,.0247d,.0247d)
        ARDays=@(72d,72d,78d,74d,72d,72d,72d,72d,72d,72d)
        InventoryDays=@(105d,104d,114d,103d,104d,103d,103d,103d,103d,103d)
        APDays=@(37d,37d,39d,37d,37d,37d,37d,37d,37d,37d)
    }
    B = @{
        Usage=@(0d,.020d,-.175d,.100d,.093d,.021d,.019d,.017d,.014d,.012d)
        Price=@(0d,.016d,.013d,.019d,.018d,.017d,.017d,.017d,.017d,.017d)
        Core=@(0d,.008d,-.004d,.025d,.019d,.018d,.016d,.016d,.012d,.007d)
        National=@(0d,.060d,.025d,.092d,.084d,.071d,.068d,.060d,.052d,.020d)
        Public=@(0d,.003d,.002d,.004d,.006d,.006d,.006d,.005d,.004d,.003d)
        Gross=@(.409d,.408d,.399d,.403d,.405d,.404d,.404d,.403d,.403d,.402d)
        Payroll=@(.162d,.160d,.183d,.167d,.153d,.151d,.149d,.147d,.146d,.146d)
        Freight=@(.036d,.0356d,.0375d,.0355d,.0338d,.0335d,.033d,.0327d,.0325d,.0325d)
        Other=@(.079d,.078d,.088d,.079d,.072d,.070d,.068d,.067d,.066d,.065d)
        SBC=@(.0048d,.0049d,.0052d,.0051d,.0052d,.0053d,.0053d,.0053d,.0054d,.0054d)
        DA=@(0d,.0238d,.0274d,.0256d,.0243d,.0243d,.0244d,.0245d,.0245d,.0245d)
        Capex=@(0d,.0265d,.025d,.030d,.031d,.0305d,.0295d,.029d,.0285d,.028d)
        ARDays=@(73d,74d,79d,77d,75d,75d,75d,75d,75d,75d)
        InventoryDays=@(107d,110d,119d,109d,109d,108d,108d,108d,108d,108d)
        APDays=@(37d,38d,40d,38d,38d,38d,38d,38d,38d,38d)
    }
    C = @{
        Usage=@(0d,.020d,-.175d,.100d,.093d,.021d,.019d,.017d,.014d,.012d)
        Price=@(0d,.006d,.004d,.005d,.007d,.010d,.012d,.014d,.016d,.017d)
        Core=@(0d,-.015d,-.014d,-.027d,-.024d,-.011d,-.009d,-.007d,-.005d,-.004d)
        National=@(0d,-.055d,-.047d,-.080d,-.073d,-.048d,-.044d,-.040d,-.043d,-.034d)
        Public=@(0d,-.004d,-.004d,-.006d,-.005d,-.004d,-.003d,-.002d,-.002d,-.001d)
        Gross=@(.407d,.397d,.386d,.389d,.390d,.390d,.391d,.391d,.391d,.391d)
        Payroll=@(.163d,.170d,.192d,.184d,.177d,.174d,.172d,.171d,.170d,.169d)
        Freight=@(.0363d,.0373d,.040d,.039d,.038d,.0377d,.0372d,.037d,.0369d,.0368d)
        Other=@(.079d,.0815d,.091d,.088d,.0825d,.0815d,.081d,.080d,.0795d,.079d)
        SBC=@(.0048d,.0048d,.0052d,.0049d,.0047d,.0046d,.0046d,.0046d,.0046d,.0046d)
        DA=@(0d,.0248d,.029d,.026d,.024d,.0234d,.0228d,.0224d,.0222d,.022d)
        Capex=@(0d,.023d,.0196d,.0192d,.021d,.0217d,.022d,.022d,.022d,.022d)
        ARDays=@(73d,75d,83d,80d,76d,75d,74d,74d,74d,74d)
        InventoryDays=@(107d,112d,124d,113d,105d,104d,103d,102d,101d,101d)
        APDays=@(37d,37d,38d,37d,36d,36d,36d,36d,36d,36d)
    }
}

# Keep the initial estimates for the evidence screen. Revisions go below.
$baseInputs = @{
    LongGrowth=.025d; GrossShift=0d; Efficiency=0d; Activity=0d; Conversion=0d
    WorkingDays=0d; CapexShift=0d; DAShift=0d; Tax=.25d; DebtRate=.055d
    CashFloor=40d; StubCashShift=0d; SalesQ1=.10d; RPAFee=.0475d
    CloudRate=.0013d; DefaultInventory=.24d; CycleDepth=0d; ExitMultiplier=1d
    RPAAvailability=1d; PortableLoss=0d
}
$testRanges = [ordered]@{
    LongGrowth=@(.015d,.035d); GrossShift=@(-.011d,.008d); Efficiency=@(-.009d,.011d)
    Activity=@(-.010d,.012d); Conversion=@(-.032d,.024d); WorkingDays=@(-9d,13d)
    CapexShift=@(-.004d,.006d); DAShift=@(-.003d,.002d); Tax=@(.235d,.265d)
    DebtRate=@(.0475d,.0675d); CashFloor=@(30d,65d); StubCashShift=@(-20d,38d)
    SalesQ1=@(.095d,.105d); RPAFee=@(.040d,.058d); CloudRate=@(.0008d,.004d)
    DefaultInventory=@(.18d,.45d); CycleDepth=@(-.035d,.045d); ExitMultiplier=@(1d,1.15d)
    RPAAvailability=@(.70d,1.15d); PortableLoss=@(-.03d,.02d)
}
# See N1 in the evidence review. Higher recurring labor/overhead consumes
# 25 basis points of the projected P10 savings, phased in with scale.
$revisions = [ordered]@{ Efficiency=-.0025d }

function Get-Sum([decimal[]]$Values) {
    [decimal]$sum = 0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}
function New-OperatingSheet($data, [decimal]$debt) {
    $asset = Get-Sum @($data.Cash,$data.GrossAR,-$data.RPA,$data.Inventory,$data.Prepaid,$data.Productive,$data.Goodwill,$data.ROU,$data.OtherAssets)
    $liability = Get-Sum @($data.AP,$data.Accrued,$data.Lease,$data.DeferredTax,$data.OtherLiabilities,$data.Exit,$data.AcquisitionPayable)
    [decimal]$capital = $asset - $liability
    [decimal]$equity = $capital - $debt
    return [pscustomobject]@{ Detail=$data; Assets=$asset; OperatingLiabilities=$liability; Capital=$capital; Debt=$debt; Equity=$equity }
}
function Get-Inputs([switch]$UseInitial) {
    $inputs = $baseInputs.Clone()
    if (!$UseInitial) { foreach ($key in $revisions.Keys) { $inputs[$key] = $revisions[$key] } }
    return $inputs
}
function Set-Up($inputs) {
    $firstQuarter = $stub.FY26QuarterSales[0] * (1d + $inputs.SalesQ1)
    $quarter2 = [decimal[]]::new(3)
    $quarter3 = [decimal[]]::new(3)
    $quarter4 = [decimal[]]::new(3)
    $rates = @($stub.CoreADS,$stub.NationalADS,$stub.PublicADS)
    foreach ($index in 0..2) {
        $mix = $stub.OpeningCustomerMix[$index]
        $quarter2[$index] = $stub.FY26QuarterSales[1] * $mix * (1d + $rates[$index][0])
        $quarter3[$index] = $stub.FY26QuarterSales[2] * $mix * (1d + $rates[$index][1])
        $quarter4[$index] = $stub.FY26QuarterSales[3] * $mix * (1d + $rates[$index][2])
    }
    [decimal]$stubQ2 = (Get-Sum $quarter2) * $stub.FY27Q2ElapsedDays / $stub.QuarterDays[1]
    [decimal]$stubSales = $firstQuarter + $stubQ2
    [decimal]$stubEBT = $firstQuarter * $stub.FY27Q1AdjustedMargin + $stubQ2 * $stub.FY27Q2Margin - $stub.StubInterest - $filed.SoldAR * $inputs.RPAFee * $stub.FY27CashDayShare
    [decimal]$stubNI = $stubEBT * (1d - $inputs.Tax)
    [decimal]$stubCapex = $stub.FY27Capex * $stub.FY27CashDayShare
    [decimal]$stubDA = $stub.FY27DA * $stub.FY27CashDayShare
    [decimal]$stubCloud = $stub.FY27Cloud * $stub.FY27CashDayShare
    [decimal]$stubWC = $stub.ARBuild + $stub.InventoryBuild + $stub.PrepaidBuild - $stub.APBuild - $stub.AccruedBuild
    [decimal]$stubCash = $stubNI + $stubDA - $stubCapex - $stubWC - $stubCloud + $stub.PastCashSBC
    [decimal]$rawCash = $filed.Cash + $stubCash - $stub.Dividend - $stub.RevolverRepayment - $stub.Buybacks + $inputs.StubCashShift
    [decimal]$minimum = $inputs.CashFloor
    [decimal]$emergencyDraw = 0
    if ($minimum -gt $rawCash) { $emergencyDraw = $minimum - $rawCash }
    [decimal]$excess = $rawCash + $emergencyDraw - $minimum
    [decimal]$filedMinimum = $minimum
    if ($filed.Cash -lt $filedMinimum) { $filedMinimum = $filed.Cash }
    [decimal]$filedExcess = $filed.Cash - $filedMinimum
    [decimal]$leverage = $filed.Debt / ($filed.Debt + $filed.Equity - $filedExcess)
    [decimal]$openingDebt = $filed.Debt - $stub.RevolverRepayment + $emergencyDraw
    $sheet = New-OperatingSheet @{
        Cash=$minimum; GrossAR=$filed.AR+$filed.SoldAR+$stub.ARBuild; RPA=$filed.SoldAR
        Inventory=$filed.Inventory+$stub.InventoryBuild; Prepaid=$filed.Prepaid+$stub.PrepaidBuild
        AP=$filed.AP+$stub.APBuild
        Accrued=$filed.Accrued+$filed.OtherLiabilities-$filed.ExitCost-$filed.AcquisitionPayable+$stub.AccruedBuild
        Productive=$filed.PPE+$filed.Intangibles+$stubCapex-$stubDA+$stubCloud
        Goodwill=$filed.Goodwill; ROU=$filed.ROU; OtherAssets=$filed.OtherAssets
        Lease=$filed.Lease; DeferredTax=$filed.DeferredTax; OtherLiabilities=0d
        Exit=$filed.ExitCost; AcquisitionPayable=$filed.AcquisitionPayable
    } $openingDebt
    return [pscustomobject]@{
        Q1=$firstQuarter; Q2=$quarter2; Q3=$quarter3; Q4=$quarter4; StubSales=$stubSales
        FY27Sales=$firstQuarter + (Get-Sum $quarter2) + (Get-Sum $quarter3) + (Get-Sum $quarter4)
        StubWC=$stubWC; StubCash=$stubCash; StubDA=$stubDA; StubCapex=$stubCapex; StubNI=$stubNI
        RawCash=$rawCash; Draw=$emergencyDraw; Excess=$excess; Leverage=$leverage
        Balance=$sheet
    }
}

function Get-Revenue($id,$path,$setup,$inputs,[int]$period,[decimal[]]$last) {
    [decimal[]]$current = @(0d,0d,0d)
    if ($period -eq 1) {
        for ($j = 0; $j -lt 3; $j++) {
            $q1 = $setup.Q1 * $stub.OpeningCustomerMix[$j]
            $q2 = $setup.Q2[$j]
            $growth = $stub.Q1FY28Growth[$id][$j]
            $current[$j] = $q2 * (1d - $stub.FY27Q2ElapsedDays / 63d) + $setup.Q3[$j] + $setup.Q4[$j] +
                $q1 * (1d + $growth) + $q2 * (1d + $growth) * $stub.FY28Q2ElapsedDays / 63d
        }
    } else {
        $i = $period - 1
        $wins = @($path.Core[$i],$path.National[$i],$path.Public[$i])
        [decimal]$shock = 0
        if ($period -eq 3) { $shock = $inputs.CycleDepth }
        if ($period -eq 4) { $shock = -$inputs.CycleDepth * .65d }
        [decimal]$ramp = 1
        if ($period -gt 8) { $ramp = (11d - $period) / 3d }
        for ($j = 0; $j -lt 3; $j++) {
            [decimal]$usage = $path.Usage[$i] + $inputs.Activity * $ramp + $shock
            if ($j -eq 2) { $usage *= .50d }
            [decimal]$win = $wins[$j]
            if ($id -eq 'B' -and $j -eq 1) { $win += $inputs.Conversion * $ramp }
            if ($id -eq 'C' -and $j -eq 1 -and $period -le 5) { $win += $inputs.PortableLoss }
            $current[$j] = $last[$j] * (1d + $usage + $win) * (1d + $path.Price[$i])
        }
    }
    return $current
}

function Invoke-Valuation($inputs, [decimal]$DiscountShift=0d, [switch]$NoDebt, [switch]$Freeze) {
    [decimal]$rate = $treasury + $erp + $DiscountShift
    [decimal]$growth = $inputs.LongGrowth
    if ($growth -ge $rate) { throw 'Perpetual growth must be below the discount rate.' }
    $setup = Set-Up $inputs
    [decimal]$leverage = $setup.Leverage
    if ($NoDebt) { $leverage = 0d }
    $results = [ordered]@{}
    foreach ($id in @('A','B','C')) {
        $path = $paths[$id]
        $prev = $setup.Balance
        [decimal]$previousWC = $prev.Detail.Cash + $prev.Detail.GrossAR - $prev.Detail.RPA + $prev.Detail.Inventory + $prev.Detail.Prepaid - $prev.Detail.AP - $prev.Detail.Accrued
        [decimal[]]$groups = @(0d,0d,0d)
        [decimal]$pv = 0
        [decimal]$discount = 1
        $rows = New-Object 'System.Collections.Generic.List[object]'
        [decimal]$capacity = $filed.SoldAR
        $frozen = $null
        foreach ($period in 1..10) {
            $i = $period - 1
            $groups = Get-Revenue $id $path $setup $inputs $period $groups
            [decimal]$sales = Get-Sum $groups
            [decimal]$fade = $period / 10d
            [decimal]$efficiency = $inputs.Efficiency * $fade
            [decimal]$gm = $path.Gross[$i] + $inputs.GrossShift * $fade
            [decimal]$cogs = $sales * (1d - $gm)
            [decimal]$payroll = $sales * ($path.Payroll[$i] - $efficiency * .65d)
            [decimal]$freight = $sales * $path.Freight[$i]
            [decimal]$other = $sales * ($path.Other[$i] - $efficiency * .35d)
            [decimal]$sbc = $sales * $path.SBC[$i]
            [decimal]$dda = $sales * ($path.DA[$i] + $inputs.DAShift * $fade)
            [decimal]$capex = $sales * ($path.Capex[$i] + $inputs.CapexShift * $fade)
            if ($period -eq 1) {
                $dda = $stub.FY27DA - $setup.StubDA + $stub.DAFY28[$id] * (75d / 253d) + $sales * $inputs.DAShift * $fade
                $capex = $stub.FY27Capex - $setup.StubCapex + $stub.CapexFY28[$id] * (75d / 253d) + $sales * $inputs.CapexShift * $fade
            }
            [decimal]$rpaExpense = $prev.Detail.RPA * $inputs.RPAFee
            [decimal]$ebit = $sales - $cogs - $payroll - $freight - $other - $sbc - $dda - $rpaExpense
            [decimal]$ar = $sales * ($path.ARDays[$i] + $inputs.WorkingDays * .4d) / 365d
            [decimal]$inventory = $cogs * ($path.InventoryDays[$i] + $inputs.WorkingDays * .6d) / 365d
            [decimal]$ap = $cogs * $path.APDays[$i] / 365d
            [decimal]$prepaids = $sales * .0315d
            [decimal]$accrual = $sales * .038d
            [decimal]$opCash = $inputs.CashFloor * ($sales / $filed.Revenue)
            if ($period -gt 2) { $capacity = $filed.SoldAR * ($sales / $filed.Revenue) * $inputs.RPAAvailability }
            [decimal]$rpa = $ar * (350d / 801.550d)
            if ($capacity -lt $rpa) { $rpa = $capacity }
            if ($Freeze -and $period -gt 5) {
                $ar = $sales * $frozen.AR; $inventory = $sales * $frozen.Inventory
                $ap = $sales * $frozen.AP; $prepaids = $sales * $frozen.Prepaid
                $accrual = $sales * $frozen.Accrued; $rpa = $sales * $frozen.RPA
                $capex = $sales * $frozen.Capex; $dda = $sales * $frozen.DA
                $ebit = $sales * $frozen.EBIT
                $other = $sales - $cogs - $payroll - $freight - $sbc - $dda - $rpaExpense - $ebit
            }
            if ($period -eq 5) {
                $frozen = @{ AR=$ar/$sales; Inventory=$inventory/$sales; AP=$ap/$sales
                    Prepaid=$prepaids/$sales; Accrued=$accrual/$sales; RPA=$rpa/$sales
                    Capex=$capex/$sales; DA=$dda/$sales; EBIT=$ebit/$sales }
            }
            [decimal]$wc = $opCash + $ar - $rpa + $inventory + $prepaids - $ap - $accrual
            [decimal]$wcInvestment = $wc - $previousWC
            [decimal]$cloud = $sales * $inputs.CloudRate
            [decimal]$contractCash = $stub.ExitPayments[$i] * $inputs.ExitMultiplier
            [decimal]$acquisition = 0
            if ($period -eq $stub.AcquisitionPaymentYear) { $acquisition = $filed.AcquisitionPayable }
            [decimal]$otherInvestment = $cloud + $contractCash + $acquisition
            [decimal]$investment = $capex - $dda + $wcInvestment + $otherInvestment
            [decimal]$borrow = $investment * $leverage
            [decimal]$interest = $prev.Debt * $inputs.DebtRate
            [decimal]$ebt = $ebit - $interest
            [decimal]$tax = $ebt * $inputs.Tax
            if ($period -eq 1) { $tax -= $stub.FederalNOL * $stub.FederalTax }
            [decimal]$ni = $ebt - $tax
            [decimal]$ocf = $ni - $investment + $borrow
            $discount /= (1d + $rate)
            $pv += $ocf * $discount
            $sheet = New-OperatingSheet @{
                Cash=$opCash; GrossAR=$ar; RPA=$rpa; Inventory=$inventory; Prepaid=$prepaids; AP=$ap
                Accrued=$accrual; Productive=$prev.Detail.Productive + $capex - $dda + $cloud
                Goodwill=$filed.Goodwill; ROU=$filed.ROU; OtherAssets=$filed.OtherAssets
                Lease=$filed.Lease; DeferredTax=$filed.DeferredTax; OtherLiabilities=0d
                Exit=$prev.Detail.Exit - $stub.ExitPayments[$i]; AcquisitionPayable=$prev.Detail.AcquisitionPayable - $acquisition
            } ($prev.Debt + $borrow)
            # Excess contractual cash over the opening PV accrues and settles in
            # the same year. Equivalence is checked with that financing-neutral cost.
            [decimal]$bookEquity = $prev.Equity + $ni - $ocf - ($contractCash - $stub.ExitPayments[$i])
            if ([math]::Abs($sheet.Equity - $bookEquity) -gt .000000001d) { throw "Balance check failed: $id year $period" }
            $rows.Add([pscustomobject][ordered]@{
                ID=$id; Period=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
                Core=$groups[0]; National=$groups[1]; Public=$groups[2]; Sales=$sales; COGS=$cogs
                Payroll=$payroll; Freight=$freight; OtherOpex=$other; SBC=$sbc; DA=$dda; RPAFee=$rpaExpense
                EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Taxes=$tax; NI=$ni
                Capex=$capex; WCInvestment=$wcInvestment; ExtraInvestment=$otherInvestment
                NetInvestment=$investment; NetBorrow=$borrow; OwnerCF=$ocf; PV=$ocf*$discount
                Cash=$opCash; GrossAR=$ar; RPA=$rpa; NetAR=$ar-$rpa; Inventory=$inventory; Prepaid=$prepaids
                Productive=$sheet.Detail.Productive; OtherOpAssets=$filed.Goodwill+$filed.ROU+$filed.OtherAssets
                AP=$ap; Accrued=$accrual; OtherOpLiab=$filed.Lease+$filed.DeferredTax+$sheet.Detail.Exit+$sheet.Detail.AcquisitionPayable
                OperatingAssets=$sheet.Assets; OperatingLiab=$sheet.OperatingLiabilities; IC=$sheet.Capital
                Debt=$sheet.Debt; Equity=$sheet.Equity; BalanceCheck=$sheet.Equity-$bookEquity
            })
            $prev = $sheet
            $previousWC = $wc
        }
        $last = $rows[9]
        [decimal]$terminalSales = $last.Sales * (1d + $growth)
        [decimal]$terminalEBIT = $terminalSales * $last.Margin
        [decimal]$terminalNOPAT = $terminalEBIT * (1d - $inputs.Tax)
        [decimal]$terminalInterest = $last.Debt * $inputs.DebtRate
        [decimal]$terminalNI = ($terminalEBIT - $terminalInterest) * (1d - $inputs.Tax)
        [decimal]$returnOnCapital = $rate
        [decimal]$terminalInvestment = $growth / $returnOnCapital * $terminalNOPAT
        [decimal]$terminalBorrow = $leverage * $terminalInvestment
        [decimal]$terminalCF = $terminalNI - $terminalInvestment + $terminalBorrow
        [decimal]$terminalValue = $terminalCF / ($rate - $growth)
        [decimal]$pvTerminal = $terminalValue * $discount
        [decimal]$unfloored = ($pv + $pvTerminal + $setup.Excess) / $shares
        [decimal]$equityValue = $unfloored
        if ($equityValue -lt 0d) { $equityValue = 0d }
        $results[$id] = [pscustomobject][ordered]@{
            ID=$id; Value=$equityValue; Unfloored=$unfloored; PVYears=$pv; PVTerminal=$pvTerminal
            TerminalValue=$terminalValue; Discount10=$discount; Excess=$setup.Excess
            Revenue5=$rows[4].Sales; Gap5=$rows[4].Sales/$size5[$id]-1d
            Revenue10=$last.Sales; Gap10=$last.Sales/$size10[$id]-1d; Growth10=$last.Sales/$rows[8].Sales-1d
            Margin10=$last.Margin; R=$returnOnCapital; ReinvestmentRatio=$growth/$returnOnCapital
            TerminalSales=$terminalSales; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT
            TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow
            TerminalInterest=$terminalInterest; TerminalOCF=$terminalCF; Rows=$rows
        }
    }
    # Stress waterfall uses recession balance sheet C as a scale proxy, then
    # applies a financing break. Sold receivables and their purchasers stay out.
    $stress = $results.C.Rows[2]
    [decimal]$recoverable = $stress.Cash + $stress.NetAR * .61d + $stress.Inventory * $inputs.DefaultInventory +
        $stress.Productive * .21d + $stress.Prepaid * .10d + 20d
    [decimal]$claims = $stress.Debt + $stress.AP + $stress.Accrued * .72d + 30d + 38d + 20d
    [decimal]$defaultDiscount = 1
    foreach ($year in 1..3) { $defaultDiscount /= (1d + $rate) }
    [decimal]$defaultRaw = ($recoverable - $claims) * $defaultDiscount / $shares
    [decimal]$defaultValue = $defaultRaw
    if ($defaultValue -lt 0d) { $defaultValue = 0d }
    $results.D = [pscustomobject]@{
        ID='D'; Value=$defaultValue; Unfloored=$defaultRaw; GrossRecovery=$recoverable; Claims=$claims
        Cash=$stress.Cash; NetAR=$stress.NetAR; Inventory=$stress.Inventory; Productive=$stress.Productive
        Prepaid=$stress.Prepaid; Debt=$stress.Debt; AP=$stress.AP; Accrued=$stress.Accrued
    }
    [decimal]$weighted = 0
    foreach ($id in $probability.Keys) { $weighted += $probability[$id] * $results[$id].Value }
    return [pscustomobject]@{ Rate=$rate; Growth=$growth; Open=$setup; Cases=$results; Weighted=$weighted }
}

# Decimal unit check, before valuing MSC. No binary exponentiation.
[decimal]$check = 100
foreach ($period in 1..2) { $check /= 1.10d }
if ([decimal]::Round($check,4) -ne 82.6446d) { throw 'Decimal discount test failed.' }
if ((Get-Sum @($probability.A,$probability.B,$probability.C,$probability.D)) -ne 1d) { throw 'Probability check failed.' }
$selected = Get-Inputs -UseInitial:$Initial
if ($Assumption) {
    if (!$selected.Contains($Assumption)) { throw "Unknown scenario input $Assumption" }
    $selected[$Assumption] = $InputValue
}
$base = Invoke-Valuation $selected
"Decimal check: {0:F4}; r: {1:P2}; g: {2:P2}; weighted: {3:F4}" -f $check,$base.Rate,$base.Growth,$base.Weighted
$base.Open | Select-Object Q1,StubSales,StubWC,StubCash,StubNI,StubDA,StubCapex,RawCash,Draw,Excess,Leverage | Format-Table
$base.Open.Balance | Select-Object Assets,OperatingLiabilities,Capital,Debt,Equity | Format-Table
'FY27 revenue estimate {0:F3}; FY27 revenue after valuation date {1:F3}; L {2:P6}; excess assets {3:F3}' -f $base.Open.FY27Sales,($base.Open.FY27Sales-$base.Open.StubSales),$base.Open.Leverage,$base.Open.Excess
$base.Cases.Values | Select-Object ID,Value,Unfloored,Revenue5,Revenue10,Growth10,Margin10,PVYears,PVTerminal | Format-Table
$base.Cases.D | Format-List
if ($Mode -in @('Grid','All')) {
    $down = Invoke-Valuation $selected -DiscountShift (-.01d)
    $up = Invoke-Valuation $selected -DiscountShift .01d
    $unlevered = Invoke-Valuation $selected -NoDebt
    $freezeValues = Invoke-Valuation $selected -Freeze
    $grid = foreach ($id in $probability.Keys) {
        [pscustomobject]@{ ID=$id; Minus100=$down.Cases[$id].Value; Plus100=$up.Cases[$id].Value
            WithoutNewBorrowing=$unlevered.Cases[$id].Value; HoldP5Ratios=$freezeValues.Cases[$id].Value }
    }
    $grid | Format-Table
    'Weighted sensitivities: {0:F4}, {1:F4}, {2:F4}, {3:F4}' -f $down.Weighted,$up.Weighted,$unlevered.Weighted,$freezeValues.Weighted
}
if ($Mode -in @('Ranges','All')) {
    $rangeRows = foreach ($key in $testRanges.Keys) {
        $lowInputs = $selected.Clone(); $highInputs = $selected.Clone()
        $lowInputs[$key] = $testRanges[$key][0]; $highInputs[$key] = $testRanges[$key][1]
        $low = (Invoke-Valuation $lowInputs).Weighted
        $high = (Invoke-Valuation $highInputs).Weighted
        [pscustomobject]@{ Input=$key; Base=$selected[$key]; Low=$lowInputs[$key]; High=$highInputs[$key]
            LowValue=$low; HighValue=$high; Span=[math]::Abs($high-$low) }
    }
    $rangeRows = $rangeRows | Sort-Object Span -Descending
    $rangeRows | Format-Table
}
if ($Save) {
    $rows = foreach ($id in @('A','B','C')) { foreach ($row in $base.Cases[$id].Rows) { $row } }
    $rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-schedules.csv')
    $base.Cases.Values | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-summary.csv')
    $base.Cases.D | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-recovery.csv')
    if ($grid) { $grid | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-sensitivities.csv') }
    if ($rangeRows) { $rangeRows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-ranges.csv') }
}

