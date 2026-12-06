param([ValidateSet('Summary','Main','Balance','Detail','All')][string]$View = 'All')

$ErrorActionPreference = 'Stop'

# All financial data use USD millions. Growth and cost paths below use percentage points.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$discountRate = $treasury + $erp
$shares = [decimal]270.6
$taxRate = [decimal]0.245
$taxLossBenefit = [decimal]0
$sbcRatio = [decimal]0.004
$pensionCash = @(125, 75, 50, 0, 0, 0, 0, 0, 0, 0)
$debtRates = @(4.75, 4.75, 4.65, 4.60, 4.55, 4.55, 4.55, 4.55, 4.55, 4.55)
$securedRate = [decimal]0.047
$leaseDnaRatio = [decimal]0.133
$financeCashExpense = [decimal]0.0115
$financeYield = [decimal]0.095
$leaseSaleRatio = [decimal]0.26
$otherSalesRatio = [decimal]0.0195
$corporateCostRatio = [decimal]0.0182
$ppaFeeGross = [decimal]0.60
$cfFeeGross = [decimal]0.45
$partnerFeeGross = [decimal]0.60
$economicNci = [decimal]0
$capexFirst = [decimal]1500
$operatingLeasePayableProxy = [decimal]314 # Last audited operating lease liability in payables
$stubDaysRemove = [decimal]29 / 91
$stubDaysAdd = [decimal]30 / 91
$financeStub = [decimal]0.08
$baseSales = [decimal[]]@(15682, 11739, 13871)
$q1Sales = [decimal[]]@(3163, 2168, 2670)
$q1CostOfSales = [decimal[]]@(2476,1633,2182)
$lastQuarterSales = [decimal[]]@(4018, 2703, 3793)
$lastQuarterProfit = [decimal[]]@(406, 233, 339)
$industrialQuarterShare = ($q1Sales[0] + $q1Sales[1] + $q1Sales[2]) / ($baseSales[0] + $baseSales[1] + $baseSales[2])
$capexQuarterShare = [decimal]256 / 1144
$openingSoftwareProxy = [decimal]470

$reported = @{
    EqCash=5180; EqMarketables=153; FsCash=2031; FsMarketables=1171
    Trade=7149; Inventory=7566; OtherReceivables=2927; OperatingPayables=14239
    FinanceReceivables=43573; SecuritizedReceivables=5668; SecuredBorrowing=5503; LessorAssets=7517
    Plant=8162; Goodwill=4392; Intangibles=890; RetirementAsset=3438; DeferredTaxAsset=2441
    OtherAssets=3310; DeferredTaxLiability=401; RetirementOtherLiability=1456
    GeneralShortDebt=15102; GeneralLongDebt=40612; CommonBook=28248; Noncontrolling=7
    TotalAssets=105568; TotalLiabilities=77313
}
$operatingCashEquipment = [decimal]2500
$novemberDividend = [decimal]1.62 * [decimal]269.6
$novemberOrchard = [decimal]75
$historicalExcessInterestRate = [decimal]0.045
$history = [ordered]@{
    '2023' = @{ Debt=56416; Secured=6995; Equity=21886; EqLiquid=5824 }
    '2024' = @{ Debt=56762; Secured=8431; Equity=22925; EqLiquid=5740; Pretax=9206; Interest=3348; Tax=2094; CashTax=2518 }
    '2025' = @{ Debt=57340; Secured=6596; Equity=26007; EqLiquid=6557; Pretax=6257; Interest=3170; Tax=1259; CashTax=1647 }
    '2026' = @{ Debt=55714; Secured=5503; Equity=28255; EqLiquid=5333; Pretax=6397; Interest=2849; Tax=1584 }
}

# Base fiscal paths. Adjustments by outcome are additive percentage points where supplied.
$base = @{
    Pu=@(8,7,5,3,2,1.5,1,1,1,1); Pp=@(1.7,2,2.2,2.2,2.1,2,2,2,1.9,1.8)
    Su=@(-2,3,3,2,1,1,1,1,1,1); Sp=@(2,2.3,2.2,2,2,2,2,1.9,1.8,1.8)
    Cu=@(3,4,4,3,2,1.5,1.3,1.1,1,1); Cp=@(1.8,2,2,2,2,2,2,1.9,1.8,1.8)
    Pg=@(28.3,29.3,30.2,31,31.7,31.9,31.7,31.5,31.4,31.3)
    Sg=@(27.4,27.5,27.7,28,28.2,28.2,28.1,28,27.9,27.8)
    Cg=@(25,25.5,26,26.1,26.2,26,25.9,25.7,25.6,25.5)
    Rd=@(5.50,5.45,5.4,5.35,5.3,5.3,5.3,5.3,5.3,5.3)
    Sga=@(8.85,8.7,8.55,8.4,8.3,8.25,8.2,8.25,8.25,8.25)
    PFee=@(0,0,0,0,0,0,0,0,0,0); CFee=@(0,0,0,0,0,0,0,0,0,0)
    Loan=@(0,3.5,4.2,4.0,3.7,3.5,3.4,3.2,3,2.8)
    Lease=@(0,2.5,3.5,3.5,3.3,3.2,3.1,3,2.9,2.8)
    Loss=@(.50,.48,.45,.44,.44,.44,.44,.44,.44,.44)
    Wc=@(9.7,9.4,9.1,8.9,8.7,8.7,8.7,8.65,8.6,8.6)
    Cap=@(0,3.55,3.52,3.50,3.48,3.45,3.42,3.40,3.40,3.40)
    Dna=@(3.20,3.20,3.18,3.16,3.15,3.15,3.15,3.15,3.15,3.15)
    Partner=@(0,0,0,0,0,0,0,0,0,0)
}
$cases = [ordered]@{
    A = @{ Name='Dealer Continuity'; Probability=[decimal]0.45; G=[decimal]0.028; R=[decimal]0.11; Adjust=@{} }
    B = @{ Name='Precision Platform'; Probability=[decimal]0.20; G=[decimal]0.030; R=[decimal]0.125; Adjust=@{
        Pu=@(0,0,.5,.8,1,1,.8,.5,.3,0); PFee=@(.2,.8,1.8,3.2,4.5,5.5,6,6.5,6.7,6.8)
        Rd=@(.20,.32,.45,.56,.60,.58,.50,.48,.47,.46); Sga=@(.10,.15,.22,.25,.25,.22,.18,.15,.15,.15)
        Loan=@(.8,.5,.8,.7,.5,.4,.3,.2,.1,.2); Lease=@(.5,.3,.4,.4,.3,.2,.1,.1,.1,.2)
        Wc=@(.1,.1,.15,.15,.15,.10,.05,0,0,0); Cap=@(.09,.22,.35,.45,.44,.35,.28,.22,.18,.18)
        Dna=@(.04,.10,.17,.22,.27,.27,.24,.20,.17,.15)
    } }
    C = @{ Name='Aftermarket Competition'; Probability=[decimal]0.15; G=[decimal]0.023; R=$null; Adjust=@{
        Pu=@(-3,-4,-3,-2,-1.5,-1,-.75,-.6,-.5,-.4); Pp=@(-.5,-.8,-1,-1,-.85,-.7,-.65,-.55,-.45,-.35)
        Su=@(-1,-1.5,-1,-1,-.75,-.5,-.4,-.3,-.3,-.25); Sp=@(-.2,-.25,-.3,-.3,-.3,-.25,-.25,-.2,-.2,-.2)
        Pg=@(-.5,-1,-1.8,-2.6,-3,-3.2,-3.2,-3.1,-3,-3); Sg=@(-.3,-.6,-1,-1.2,-1.3,-1.4,-1.4,-1.4,-1.4,-1.4)
        Sga=@(.15,.25,.35,.45,.5,.5,.48,.45,.45,.45); Rd=@(.02,.04,.05,.05,.05,.03,0,0,0,0)
        Loan=@(-1,-5,-4.2,-3,-2.2,-1.7,-1.3,-1,-.7,-.5); Lease=@(-.6,-2.5,-2.5,-2,-1.5,-1.0,-.8,-.7,-.6,-.5)
        Loss=@(.08,.15,.20,.20,.17,.14,.12,.11,.10,.10); Wc=@(1.1,1.7,2.2,2.3,2.3,2.0,1.8,1.6,1.5,1.4)
        Cap=@(-.05,-.15,-.12,-.08,-.04,-.04,-.04,-.04,-.04,-.04)
    } }
    D = @{ Name='Roadbuilding Integration'; Probability=[decimal]0.10; G=[decimal]0.029; R=[decimal]0.1125; Adjust=@{
        Cu=@(1,1.5,2,1.8,1.4,1,.7,.5,.3,.1); Cp=@(.1,.25,.40,.45,.4,.35,.3,.2,.1,0)
        Cg=@(0,.2,.4,.6,.8,.8,.8,.8,.8,.8); CFee=@(.4,1.6,3,4.2,5.3,6,6.4,6.6,6.7,6.7)
        Rd=@(.08,.14,.20,.23,.24,.23,.21,.19,.18,.18); Sga=@(.08,.11,.12,.13,.14,.14,.14,.14,.14,.14)
        Loan=@(.8,.6,.8,.8,.65,.5,.4,.3,.2,.1); Lease=@(1,.8,1,1,.8,.65,.5,.4,.3,.1)
        Wc=@(.2,.3,.4,.4,.35,.30,.25,.2,.2,.2); Cap=@(.07,.18,.25,.25,.24,.20,.14,.12,.1,.1)
        Dna=@(.02,.06,.11,.14,.16,.15,.13,.11,.10,.10)
    } }
    E = @{ Name='Finance Partnership'; Probability=[decimal]0.09; G=[decimal]0.027; R=[decimal]0.11; Adjust=@{
        Loan=@(0,-6.5,-17.2,-18,-11.7,-3.5,-1.1,-.7,-.4,-.1)
        Lease=@(0,-3.5,-10.5,-11.5,-6.3,-1.2,-.6,-.4,-.3,-.1)
        Pg=@(0,0,-.1,-.2,-.25,-.27,-.29,-.27,-.25,-.25); Sg=@(0,0,-.1,-.2,-.25,-.27,-.29,-.27,-.25,-.25)
        Partner=@(0,0,40,75,100,110,115,120,125,130); Sga=@(0,.03,.13,.18,.13,.07,0,0,0,0)
        Wc=@(0,0,.2,.3,.3,.2,.1,0,0,0)
    } }
}
$distressProbability = [decimal]0.01
$distressAdministration = [decimal]750
$distressRecovery = @{ Liquid=1; TradeAndOther=.70; Loans=.68; PledgedLoans=.80; Leased=.65; Inventory=.55; Plant=.45; Intangibles=.05; Other=.35; PensionAndTax=0 }
$preFade = 5
$sensitivityStep = [decimal]0.01

if ([decimal]::Round(([decimal]100 / ([decimal]1.10 * [decimal]1.10)), 4) -ne [decimal]82.6446) { throw 'Discount check failed' }

$excess = [decimal]$reported.EqCash + $reported.EqMarketables - $operatingCashEquipment - $novemberDividend - $novemberOrchard
$openDebt = [decimal]$reported.GeneralShortDebt + $reported.GeneralLongDebt
$openEquity = [decimal]$reported.CommonBook + $reported.Noncontrolling - $excess
$opening = @{
    RequiredCash=$operatingCashEquipment + $reported.FsCash + $reported.FsMarketables
    Wc=[decimal]$reported.Trade + $reported.Inventory + $reported.OtherReceivables - $reported.OperatingPayables + $novemberDividend + $operatingLeasePayableProxy
    Loan=[decimal]$reported.FinanceReceivables + $reported.SecuritizedReceivables
    Lease=[decimal]$reported.LessorAssets
    Secured=[decimal]$reported.SecuredBorrowing
    Plant=[decimal]$reported.Plant + $openingSoftwareProxy
    Other=[decimal]$reported.Goodwill + $reported.Intangibles + $reported.RetirementAsset + $reported.DeferredTaxAsset + $reported.OtherAssets - $reported.DeferredTaxLiability - $reported.RetirementOtherLiability - $operatingLeasePayableProxy + $novemberOrchard - $openingSoftwareProxy
    Debt=$openDebt; Equity=$openEquity
}
$openingCapital = $opening.RequiredCash + $opening.Wc + $opening.Loan - $opening.Secured + $opening.Lease + $opening.Plant + $opening.Other
if ($openingCapital -ne $openDebt + $openEquity) { throw 'Opening balance sheet does not reconcile' }
$latestFiledCapital = $openDebt + $reported.CommonBook + $reported.Noncontrolling - ($reported.EqCash + $reported.EqMarketables - $operatingCashEquipment)
$debtShare = $openDebt / $latestFiledCapital
$pledgeRatio = $opening.Secured / $opening.Loan

function Get-InputValue($case, [string]$key, [int]$index) {
    $value = [decimal]$base[$key][$index]
    if ($case.Adjust.ContainsKey($key)) { $value += [decimal]$case.Adjust[$key][$index] }
    $value
}

function Join-Season([decimal]$current, [decimal]$next, [decimal]$share, [int]$index) {
    $remove = $stubDaysAdd
    if ($index -eq 0) { $remove = $stubDaysRemove }
    $current * (1 - $share * $remove) + $next * $share * $stubDaysAdd
}

function Get-FiscalPath($case) {
    $prior = $baseSales.Clone()
    $keyGroups = @(@('Pu','Pp','Pg','PFee'), @('Su','Sp','Sg',''), @('Cu','Cp','Cg','CFee'))
    $previous = $null
    for ($i = 0; $i -le 10; $i++) {
        if ($i -eq 10) {
            [pscustomobject]@{
                Sales=@(foreach ($amount in $previous.Sales) { $amount * (1 + $case.G) })
                Gross=@(foreach ($amount in $previous.Gross) { $amount * (1 + $case.G) })
                Core=@(foreach ($amount in $previous.Core) { $amount * (1 + $case.G) })
                Research=$previous.Research*(1+$case.G); Overhead=$previous.Overhead*(1+$case.G)
                Sbc=$previous.Sbc*(1+$case.G); Capex=$previous.Capex*(1+$case.G)
                EquipmentDna=$previous.EquipmentDna*(1+$case.G)
            }
            continue
        }
        $sales = [decimal[]]@(0,0,0)
        $gross = [decimal[]]@(0,0,0)
        $core = [decimal[]]@(0,0,0)
        for ($s = 0; $s -lt 3; $s++) {
            $keys = $keyGroups[$s]
            $unit = (Get-InputValue $case $keys[0] $i) / 100
            $price = (Get-InputValue $case $keys[1] $i) / 100
            $margin = (Get-InputValue $case $keys[2] $i) / 100
            $core[$s] = $prior[$s] * (1 + $unit) * (1 + $price)
            $fee = [decimal]0
            $feeGross = [decimal]0
            if ($s -eq 0) { $fee = $core[$s] * (Get-InputValue $case 'PFee' $i) / 100; $feeGross = $ppaFeeGross }
            if ($s -eq 2) { $fee = $core[$s] * (Get-InputValue $case 'CFee' $i) / 100; $feeGross = $cfFeeGross }
            $sales[$s] = $core[$s] + $fee
            $gross[$s] = $core[$s] * $margin + $fee * $feeGross
        }
        $equipmentSales = $sales[0] + $sales[1] + $sales[2]
        $capex = $equipmentSales * (Get-InputValue $case 'Cap' $i) / 100
        if ($i -eq 0) { $capex += $capexFirst }
        $previous = [pscustomobject]@{
            Sales=$sales; Gross=$gross; Core=$core
            Research=$equipmentSales * (Get-InputValue $case 'Rd' $i) / 100
            Overhead=$equipmentSales * (Get-InputValue $case 'Sga' $i) / 100
            Sbc=$equipmentSales * $sbcRatio; Capex=$capex
            EquipmentDna=$equipmentSales * (Get-InputValue $case 'Dna' $i) / 100
        }
        $previous
        $prior = $core
    }
}

function Get-OutcomeValue($case, [decimal]$rate, [switch]$NoNewDebt, [switch]$HoldRatios) {
    $fiscal = @(Get-FiscalPath $case)
    $old = $opening
    $priorCapital = $openingCapital
    $discount = [decimal]1
    $explicitPv = [decimal]0
    $rows = @(for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        $fy = $fiscal[$i]
        $fyNext = $fiscal[$year]
        $sales = [decimal[]]@(0,0,0)
        $gross = [decimal[]]@(0,0,0)
        $core = [decimal[]]@(0,0,0)
        for ($s = 0; $s -lt 3; $s++) {
            $share = $q1Sales[$s] / $baseSales[$s]
            $sales[$s] = Join-Season $fy.Sales[$s] $fyNext.Sales[$s] $share $i
            # FY26 Q1 gross profit was seasonally weak. Use its Q1 unit margin for the November stub.
            $stubCost = $q1CostOfSales[$s] / $q1Sales[$s]
            $gross[$s] = $fy.Gross[$s] + ($sales[$s] - $fy.Sales[$s]) * (1 - $stubCost)
            $core[$s] = Join-Season $fy.Core[$s] $fyNext.Core[$s] $share $i
        }
        $equipmentSales = $sales[0] + $sales[1] + $sales[2]
        $researchCost = Join-Season $fy.Research $fyNext.Research $industrialQuarterShare $i
        $overhead = Join-Season $fy.Overhead $fyNext.Overhead $industrialQuarterShare $i
        $sbc = $sbcRatio * $equipmentSales
        $capex = Join-Season $fy.Capex $fyNext.Capex $capexQuarterShare $i
        $equipmentDna = Join-Season $fy.EquipmentDna $fyNext.EquipmentDna $industrialQuarterShare $i
        $currentLoanG = (Get-InputValue $case 'Loan' $i) / 100
        $currentLeaseG = (Get-InputValue $case 'Lease' $i) / 100
        $nextLoanG = $case.G
        $nextLeaseG = $case.G
        if ($i -lt 9) {
            $nextLoanG = (Get-InputValue $case 'Loan' $year) / 100
            $nextLeaseG = (Get-InputValue $case 'Lease' $year) / 100
        }
        $loan = $old.Loan * (1 + $currentLoanG * (1-$financeStub) + $nextLoanG * $financeStub)
        $lease = $old.Lease * (1 + $currentLeaseG * (1-$financeStub) + $nextLeaseG * $financeStub)
        $secured = $loan * $pledgeRatio
        $averageBook = ($old.Loan + $old.Lease + $loan + $lease) / 2
        $fsRevenue = $averageBook * $financeYield
        $leaseDna = $old.Lease * $leaseDnaRatio
        $financeOperatingCost = $averageBook * $financeCashExpense
        $credit = $averageBook * (Get-InputValue $case 'Loss' $i) / 100
        $securedInterest = $old.Secured * $securedRate
        $partner = Get-InputValue $case 'Partner' $i
        $otherSales = $equipmentSales * $otherSalesRatio + $partner
        $corporate = $equipmentSales * ($otherSalesRatio - $corporateCostRatio) + $partner * $partnerFeeGross
        $revenue = $equipmentSales + $fsRevenue + $otherSales
        $wc = $equipmentSales * (Get-InputValue $case 'Wc' $i) / 100
        $requiredCash = $operatingCashEquipment * $equipmentSales / ($baseSales[0]+$baseSales[1]+$baseSales[2]) + ($reported.FsCash+$reported.FsMarketables) * ($loan+$lease) / ($opening.Loan+$opening.Lease)
        $equipmentProfit = $gross[0]+$gross[1]+$gross[2] - $researchCost - $overhead - $sbc
        $fsProfit = $fsRevenue - $financeOperatingCost - $leaseDna - $credit - $securedInterest
        $operatingProfit = $equipmentProfit + $fsProfit + $corporate
        if ($HoldRatios -and $year -gt $preFade) {
            $capex = $revenue * $held.CapRatio
            $equipmentDna = $revenue * $held.EqDnaRatio
            $leaseDna = $revenue * $held.LeaseDnaRatio
            $wc = $equipmentSales * $held.WcRatio
            $operatingProfit = $revenue * $held.Margin
        }
        if ($year -eq $preFade) {
            $held = @{ CapRatio=$capex/$revenue; EqDnaRatio=$equipmentDna/$revenue; LeaseDnaRatio=$leaseDna/$revenue; WcRatio=$wc/$equipmentSales; Margin=$operatingProfit/$revenue }
        }
        $dna = $equipmentDna + $leaseDna
        $interest = $old.Debt * [decimal]$debtRates[$i] / 100
        $pretax = $operatingProfit - $interest
        $tax = $pretax * $taxRate - $taxLossBenefit
        $ni = $pretax - $tax - $economicNci
        $workingInvestment = $wc - $old.Wc + $requiredCash - $old.RequiredCash
        $loanInvestment = ($loan - $secured) - ($old.Loan - $old.Secured)
        $leaseDisposals = $old.Lease * $leaseSaleRatio
        $netLeasePurchases = $lease - $old.Lease + $leaseDna
        $leasePurchases = $netLeasePurchases + $leaseDisposals
        $otherInvestment = $loanInvestment + $netLeasePurchases + [decimal]$pensionCash[$i]
        $netInvestment = $capex - $dna + $workingInvestment + $otherInvestment
        $borrowing = $debtShare * $netInvestment
        if ($NoNewDebt -and $borrowing -gt 0) { $borrowing = [decimal]0 }
        $owner = $ni - $netInvestment + $borrowing
        $debt = $old.Debt + $borrowing
        $equity = $old.Equity + $ni - $owner
        $plant = $old.Plant + $capex - $equipmentDna
        $other = $old.Other + [decimal]$pensionCash[$i]
        $capital = $requiredCash + $wc + $loan - $secured + $lease + $plant + $other
        $balanceError = $capital - $debt - $equity
        if ([math]::Abs($balanceError) -gt [decimal]0.000001) { throw "Balance fails in period $year for $($case.Name)" }
        if ([math]::Abs($capital - $priorCapital - $netInvestment) -gt [decimal]0.000001) { throw "Investment roll-forward fails in period $year for $($case.Name)" }
        $discount *= 1 + $rate
        $pv = $owner / $discount
        $explicitPv += $pv
        [pscustomobject]@{
            Year=$year; Ending=('Nov 30 {0}' -f (2026+$year))
            PPA=$sales[0]; SAT=$sales[1]; CF=$sales[2]; FS=$fsRevenue; OtherSales=$otherSales; Revenue=$revenue
            Equipment=$equipmentSales; IncrementalFees=$equipmentSales-$core[0]-$core[1]-$core[2]; PpaGross=$gross[0]; SatGross=$gross[1]; CfGross=$gross[2]
            RAndD=$researchCost; SGAndA=$overhead; SBC=$sbc; EqEbit=$equipmentProfit; FsEbit=$fsProfit; CorpEbit=$corporate; EBIT=$operatingProfit; Margin=$operatingProfit/$revenue
            FsCost=$financeOperatingCost; Credit=$credit; SecInterest=$securedInterest; Interest=$interest; Pretax=$pretax; Taxes=$tax; NI=$ni
            DA=$dna; EqDA=$equipmentDna; LeaseDA=$leaseDna; Capex=$capex; WcInvestment=$workingInvestment; OtherInv=$otherInvestment; NetInv=$netInvestment
            Borrow=$borrowing; OwnerCF=$owner; PV=$pv; Debt=$debt; Equity=$equity; Cash=$requiredCash; Wc=$wc
            Receivables=$loan; Secured=$secured; LoanNet=$loan-$secured; Lease=$lease; Plant=$plant; OtherOp=$other; IC=$capital; Error=$balanceError
            LoanInv=$loanInvestment; LeaseSpend=$leasePurchases; LeaseSale=$leaseDisposals; PensionCash=[decimal]$pensionCash[$i]
            EqMargins=@(foreach ($s in 0..2) { $gross[$s] / $sales[$s] - ($researchCost+$overhead+$sbc)/$equipmentSales })
        }
        $old = @{ RequiredCash=$requiredCash; Wc=$wc; Loan=$loan; Secured=$secured; Lease=$lease; Plant=$plant; Other=$other; Debt=$debt; Equity=$equity }
        $priorCapital = $capital
    })
    $longReturn = $rate
    if ($null -ne $case.R) { $longReturn = [decimal]$case.R }
    $last = $rows[-1]
    $p11Ebit = $last.EBIT * (1 + $case.G)
    $p11Revenue = $last.Revenue * (1 + $case.G)
    $p11Nopat = $p11Ebit * (1 - $taxRate)
    $p11Interest = $last.Debt * [decimal]$debtRates[-1] / 100
    $p11Ni = $p11Nopat - $p11Interest * (1 - $taxRate) - $economicNci
    $p11Reinvest = $case.G / $longReturn * $p11Nopat
    $p11Borrow = $debtShare * $p11Reinvest
    if ($NoNewDebt) { $p11Borrow = [decimal]0 }
    $p11Owner = $p11Ni - $p11Reinvest + $p11Borrow
    $terminal = $p11Owner / ($rate - $case.G)
    $terminalPv = $terminal / $discount
    $value = $explicitPv + $terminalPv + $excess
    [pscustomobject]@{
        Schedule=$rows; ExplicitPv=$explicitPv; TerminalPv=$terminalPv; Value=$value
        PerShare=$value/$shares; Floored=[math]::Max([decimal]0,$value/$shares); Terminal=$terminal
        DebtShare=$debtShare; R=$longReturn; G=$case.G; ReinvestShare=$case.G/$longReturn
        TerminalRevenue=$p11Revenue; TerminalEbit=$p11Ebit; TerminalNopat=$p11Nopat; TerminalInterest=$p11Interest
        TerminalNI=$p11Ni; TerminalInv=$p11Reinvest; TerminalBorrow=$p11Borrow; TerminalOwner=$p11Owner
        P1Fiscal=$fiscal[0]; NextFiscal=$fiscal[1]
    }
}

function Write-DataTable($rows, [string[]]$properties) {
    $properties -join ' | '
    foreach ($row in $rows) {
        $display = foreach ($key in $properties) {
            $value = $row.$key
            if ($key -eq 'Year') { $value }
            elseif ($key -eq 'Margin') { '{0:P2}' -f $value }
            else { '{0:F0}' -f $value }
        }
        $display -join ' | '
    }
}

'r={0:F4} T={1:F4} ERP={2:F4} Shares={3:F1} Excess={4:F3} L={5} Pro forma IC={6:F3} FY26 IC={7:F3}' -f $discountRate,$treasury,$erp,$shares,$excess,$debtShare,$openingCapital,$latestFiledCapital
'Opening Cash {0:F3} WC {1:F3} Loans {2:F3} Net loans {3:F3} Lease {4:F3} Plant {5:F3} Other {6:F3} Debt {7:F3} Equity {8:F3}' -f $opening.RequiredCash,$opening.Wc,$opening.Loan,($opening.Loan-$opening.Secured),$opening.Lease,$opening.Plant,$opening.Other,$opening.Debt,$opening.Equity
'FY2026 Q4 segment sales {0}/{1}/{2}; margins {3:P2}/{4:P2}/{5:P2}' -f $lastQuarterSales[0],$lastQuarterSales[1],$lastQuarterSales[2],($lastQuarterProfit[0]/$lastQuarterSales[0]),($lastQuarterProfit[1]/$lastQuarterSales[1]),($lastQuarterProfit[2]/$lastQuarterSales[2])
$prior = $null
foreach ($yr in $history.Keys) {
    $h = $history[$yr]
    $historicalExcess = [decimal]$h.EqLiquid - $operatingCashEquipment
    $ic = [decimal]$h.Debt + $h.Equity - $historicalExcess
    if ($null -ne $prior) {
        $nopat = ([decimal]$h.Pretax + $h.Interest - (([decimal]$h.Secured+$prior.Secured)/2)*$securedRate - (($historicalExcess+$prior.Excess)/2)*$historicalExcessInterestRate) * (1-[decimal]$h.Tax/$h.Pretax)
        $avgIc = ($prior.IC+$ic)/2
        'Historical {0}: ending IC {1:F0} average IC {2:F1} NOPAT {3:F1} ROIC {4:P2} ETR {5:P2}' -f $yr,$ic,$avgIc,$nopat,($nopat/$avgIc),([decimal]$h.Tax/$h.Pretax)
        if ($h.ContainsKey('CashTax')) { 'Cash tax rate {0}: {1:P2}' -f $yr,([decimal]$h.CashTax/$h.Pretax) }
    }
    $prior = @{IC=$ic; Secured=$h.Secured; Excess=$historicalExcess}
}

$outcomes = foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $dcf = Get-OutcomeValue $case $discountRate
    $lo = Get-OutcomeValue $case ($discountRate-$sensitivityStep)
    $hi = Get-OutcomeValue $case ($discountRate+$sensitivityStep)
    $cashOnly = Get-OutcomeValue $case $discountRate -NoNewDebt
    $heldRatios = Get-OutcomeValue $case $discountRate -HoldRatios
    $fmt = "{0} {1} p={2:F2} share={3:F4} unfl={4:F4} Equity={5:F2} PV1-10={6:F2} PVTV={7:F2} P10M={8:P2} R={9:P2} g={10:P2} Reinvest%={11:P2} Sens low/high/noborrow/hold={12:F2}/{13:F2}/{14:F2}/{15:F2}"
    Write-Host ($fmt -f $id,$case.Name,$case.Probability,$dcf.Floored,$dcf.PerShare,$dcf.Value,$dcf.ExplicitPv,$dcf.TerminalPv,$dcf.Schedule[-1].Margin,$dcf.R,$dcf.G,$dcf.ReinvestShare,$lo.Floored,$hi.Floored,$cashOnly.Floored,$heldRatios.Floored)
    Write-Host ('Terminal sales, EBIT, NOPAT, interest, net income, investment, borrowing, FCFE, TV: {0:F1} {1:F1} {2:F1} {3:F1} {4:F1} {5:F1} {6:F1} {7:F1} {8:F1}' -f $dcf.TerminalRevenue,$dcf.TerminalEbit,$dcf.TerminalNopat,$dcf.TerminalInterest,$dcf.TerminalNI,$dcf.TerminalInv,$dcf.TerminalBorrow,$dcf.TerminalOwner,$dcf.Terminal)
    Write-Host ('FY27 PPA/SAT/CF/capex {0:F1} {1:F1} {2:F1} {3:F1}; FY28 PPA/SAT/CF {4:F1} {5:F1} {6:F1}; P1 segment margin {7:P2}/{8:P2}/{9:P2}; P10 segment margin {10:P2}/{11:P2}/{12:P2}' -f $dcf.P1Fiscal.Sales[0],$dcf.P1Fiscal.Sales[1],$dcf.P1Fiscal.Sales[2],$dcf.P1Fiscal.Capex,$dcf.NextFiscal.Sales[0],$dcf.NextFiscal.Sales[1],$dcf.NextFiscal.Sales[2],$dcf.Schedule[0].EqMargins[0],$dcf.Schedule[0].EqMargins[1],$dcf.Schedule[0].EqMargins[2],$dcf.Schedule[-1].EqMargins[0],$dcf.Schedule[-1].EqMargins[1],$dcf.Schedule[-1].EqMargins[2])
    if ($View -in @('Main','All')) {
        Write-DataTable $dcf.Schedule @('Year','PPA','SAT','CF','FS','OtherSales','Revenue','EBIT','Margin','Interest','Taxes','NI') | ForEach-Object { Write-Host $_ }
        Write-DataTable $dcf.Schedule @('Year','DA','Capex','WcInvestment','OtherInv','NetInv','Borrow','OwnerCF','PV') | ForEach-Object { Write-Host $_ }
    }
    if ($View -in @('Balance','All')) {
        Write-DataTable $dcf.Schedule @('Year','Cash','Wc','LoanNet','Lease','Plant','OtherOp','IC','Debt','Equity','Error') | ForEach-Object { Write-Host $_ }
    }
    if ($View -in @('Detail','All')) {
        Write-DataTable $dcf.Schedule @('Year','PpaGross','SatGross','CfGross','RAndD','SGAndA','SBC','EqEbit','FsCost','Credit','SecInterest','LeaseDA','FsEbit','CorpEbit') | ForEach-Object { Write-Host $_ }
        Write-DataTable $dcf.Schedule @('Year','IncrementalFees','Receivables','Secured','LoanInv','LeaseSpend','LeaseSale','PensionCash') | ForEach-Object { Write-Host $_ }
    }
    [pscustomobject]@{ ID=$id; Probability=$case.Probability; PerShare=$dcf.Floored }
}

$d = $distressRecovery
$recoveredAssets = ([decimal]$reported.EqCash + $reported.FsCash + $reported.EqMarketables + $reported.FsMarketables - $novemberDividend - $novemberOrchard)*[decimal]$d.Liquid +
    ([decimal]$reported.Trade + $reported.OtherReceivables)*[decimal]$d.TradeAndOther + [decimal]$reported.FinanceReceivables*[decimal]$d.Loans +
    [decimal]$reported.SecuritizedReceivables*[decimal]$d.PledgedLoans + [decimal]$reported.LessorAssets*[decimal]$d.Leased +
    [decimal]$reported.Inventory*[decimal]$d.Inventory + [decimal]$reported.Plant*[decimal]$d.Plant +
    ([decimal]$reported.Goodwill+$reported.Intangibles+$novemberOrchard)*[decimal]$d.Intangibles + [decimal]$reported.OtherAssets*[decimal]$d.Other +
    ([decimal]$reported.RetirementAsset+$reported.DeferredTaxAsset)*[decimal]$d.PensionAndTax
$unflooredRecovery = $recoveredAssets - ([decimal]$reported.TotalLiabilities-$novemberDividend) - $distressAdministration - $reported.Noncontrolling
$floorRecovery = [math]::Max([decimal]0,$unflooredRecovery/$shares)
$outcomes += [pscustomobject]@{ ID='F'; Probability=$distressProbability; PerShare=$floorRecovery }
'F assets recovered {0:F2}, liabilities and admin incl NCI {1:F2}, residual {2:F2}, per-share unfloored {3:F4}, floored {4:F4}' -f $recoveredAssets,([decimal]$reported.TotalLiabilities-$novemberDividend+$distressAdministration+$reported.Noncontrolling),$unflooredRecovery,($unflooredRecovery/$shares),$floorRecovery
$weight = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $weight += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.PerShare
}
if ($weight -ne [decimal]1) { throw 'Probabilities must sum to one.' }
'Weighted check {0:F7}' -f $weightedValue
