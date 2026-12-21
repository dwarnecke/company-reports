$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Monetary figures and shares in millions. Customer counts and yield are in thousands.
# Rate sources: U.S. Treasury 2026-12-18 and Damodaran adjusted TTM payout 2026-12-01.
$valuationDate = [datetime]'2026-12-19'
$treasury = 0.0498d
$erp = 0.0462d
$discountRate = $treasury + $erp
$terminalGrowth = 0.0275d
$shares = 51.424461
$fundedDebt = 0
$borrowingRate = 0.055
$annualFacilityCost = 0.9
$startingCustomers = 317.0
$startingSeatYield = 12.10
$stubRevenue = 946.0
$stubService = 18.0
$stubAgent = 9.0
$stubCoreCost = 147.0
$stubAgentCost = 3.5
$stubServiceCost = 15.0
$stubResearch = 224.0
$stubSales = 396.0
$stubAdmin = 90.471
$stubSbc = 131.990
$q4Days = 92
$stubRemainingDays = ([datetime]'2026-12-31' - $valuationDate).Days
$stubFraction = $stubRemainingDays / $q4Days
$annualQ4Weight = 0.26
$fy26Revenue = 2740.301 + $stubRevenue
$financialCashSept = 1310.503
$knownRepurchases = 55.8
$fy26ManagementFcf = 720.0
$nineMonthAdjustedFcf = 509.557
$q4NormalCashFcf = $fy26ManagementFcf - $nineMonthAdjustedFcf
$cashRestructuringPaidBeforeValue = 30
$legacyRestructuringCashBeforeValue = 4
$cashRestructuringDueAfterValue = 40
$strategicPortfolio = 148.411
$strategicRecovery = 0.60
$strategicCommitment = 5.3
$minimumCashRatio = 0.05
$fedTaxRate = 0.21
$stateTaxRate = 0.045
$foreignTaxRate = 0.20
$usProfitShare = 0.65
$fedNolCap = 0.80
$stateNolCap = 0.70
$fedCreditUseCap = 0.70
$stateCreditUseCap = 0.50
$foreignCashTaxFloorRatio = 0.0035
$fedNolAtValue = 925.0
$stateNolAtValue = 740.0
$fedCreditAtValue = 170.0
$stateCreditAtValue = 55.0
$stateCreditAttrition = 0.10
$federalCreditAttritionFrom2034 = 0.12
$matureInvestmentTransitionYears = 5
$ppeAmortRate = 0.24
$devAmortRate = 0.43
$intangibleAmortRate = 0.25
$acquisitionIntangibleShare = 0.35
$baseServiceInstalled = 0.165
$baseServiceAdd = 0.32
$realizedAgentResolutionEquivalentPrice = 0.40
$restrictedAndOtherOperatingAssetsSept = 158.889 + 195.463 - $strategicPortfolio
$workingLiabsExDeferredSept = 40.934 + 124.559 + 124.637 + 192.763 + 105.888

# Rounded date-of-value operating balances use the filed September amounts plus a seasonal Q4 bridge.
$opening = [ordered]@{
    AR = 365.538 + 50; Commissions = 257.771 + 233.744 + 16; OtherOperating = $restrictedAndOtherOperatingAssetsSept + 9
    ROU = 175.819; Lease = 220.036
    DeferredRevenue = 1034.580 + 5.480 + 105; OtherLiabilities = $workingLiabsExDeferredSept + 16
    PPE = 164.115; Software = 257.390; Intangible = 49.288; Goodwill = 327.944; GrowthCapital = 0
    Cash = $minimumCashRatio * $fy26Revenue; Restructuring = $cashRestructuringDueAfterValue
}
$septBookEquity = 1627.587
$septMinimumCash = 3587.047 * $minimumCashRatio
$septInvestedCapital = $septBookEquity + $fundedDebt - ($financialCashSept - $septMinimumCash) - $strategicPortfolio
$leverage = $fundedDebt / $septInvestedCapital

# Sequences of five have fiscal-year anchors 1, 3, 5, N-2 and N.
# N is the explicit forecast horizon. Unit revenue starts with $12.10K of seat/contact/tier yield.
# Net logo growth, annual core yield growth, and billable action equivalents per average paid logo
# are independent operating inputs. The action input includes the effect of paying-customer adoption.
$cases = [ordered]@{
    A = @{
        Name='Suite Renewal'; Probability=0.35d; Endpoint=@(6700,10300); R=0.14
        Logos=@(10,10.5,10,9,8,7,6,5,4,3.1); Seat=@(2.7,3.2,3.5,3.7,3.5,3.1,2.5,2,1.5,1)
        Agent=@(300,500,850,1250,1550,1825,2075,2250,2350,2400); Churn=@(12,11.5,11,10.5,10.5); Service=1.00
        Core=@(15.7,15.4,15.0,14.7,14.9); AgentCost=36; ServicesCost=@(87,86,85,85,85)
        RD=@(23.3,22.0,20.5,18.4,18.0); SM=@(41.3,39.0,37.5,35.5,36.3); GA=@(9.1,8.3,7.8,7.2,7.3)
        SBC=@(13.2,11.8,10.5,9.4,9.3); PPE=@(1.85,1.70,1.60,1.45,1.40); Dev=@(3.9,3.6,3.35,2.85,2.80); EquityDev=@(1.35,1.20,1.0,.85,.80)
        Acq=@(.85,.85,.75,.65,.60); Bought=.15; Def=@(31.0,31.0,31.0,30.5,30.5); Comm=@(13.8,13.5,13.0,12.2,12.0); AR=@(11.1,11.0,10.8,10.6,10.6)
        Charges=@{}; TrustCash=0
    }
    B = @{
        Name='Agent Monetization'; Probability=0.20d; Endpoint=@(9000,17000); R=0.14
        Logos=@(11,13,14,14,13,12,10,9,8,7,6.5,6,5.5,5,4.5,4,3.7,3.4,3.1,2.8)
        Seat=@(2.8,3.2,3.6,3.5,3,2.7,2.2,2,1.8,1.5,1.4,1.3,1.2,1.1,1.0,.9,.8,.7,.6,.5)
        Agent=@(675,1500,2875,4625,6375,8125,9875,11375,12875,14250,15375,16375,17250,18000,18625,19250,19750,20250,20625,21000)
        Churn=@(12,11.0,10.0,9.5,9.5); Service=1.15
        Core=@(15.8,15.3,14.8,14.2,14.5); AgentCost=30; ServicesCost=@(89,88,87,85,85)
        RD=@(23.7,23.0,21.8,17.9,18.0); SM=@(41.0,38.1,35.8,30.6,31.5); GA=@(9.1,8.2,7.5,6.3,6.4)
        SBC=@(13.4,12.1,10.8,8.5,8.5); PPE=@(1.95,2.10,2.10,1.65,1.60); Dev=@(4.15,4.20,4.00,3.20,3.10); EquityDev=@(1.45,1.35,1.20,.90,.85)
        Acq=@(.95,1.20,1.10,.80,.75); Bought=.20; Def=@(30.5,29.5,28.5,27,26.8); Comm=@(13.8,13.2,12.6,10.9,10.8); AR=@(11.3,11.5,11.6,11.4,11.4)
        Charges=@{}; TrustCash=0
    }
    C = @{
        Name='Vendor Consolidation'; Probability=0.10d; Endpoint=@(8100,14000); R=0.14
        Logos=@(11,12,12,11,10,9,7.8,6,4.7,3.1); Seat=@(4,5,5,4.6,4.2,3.7,3,2.3,1.4,.7)
        Agent=@(300,450,700,1000,1275,1425,1575,1675,1750,1800); Churn=@(12,11,10.4,9.6,9.5); Service=1.22
        Core=@(16,15.5,15.0,14.1,14.4); AgentCost=36; ServicesCost=@(91,90,89,87,87)
        RD=@(23.6,22.5,20.9,18.4,18.5); SM=@(41.8,39.2,36.8,34.2,34.6); GA=@(9.1,8.3,7.6,6.9,7.0)
        SBC=@(13.2,11.8,10.5,9.0,9.0); PPE=@(1.95,1.85,1.75,1.55,1.50); Dev=@(4.0,3.85,3.60,3.0,2.95); EquityDev=@(1.4,1.25,1.1,.85,.85)
        Acq=@(1.2,1.25,1.1,.85,.80); Bought=.20; Def=@(31.0,32.0,32.4,32.8,32.7); Comm=@(14.0,14.2,13.8,12.8,12.6); AR=@(11.6,11.8,12.0,12.0,12.0)
        Charges=@{}; TrustCash=0
    }
    D = @{
        Name='Inbound Erosion'; Probability=0.15d; Endpoint=@(5300,7000); R=0.14
        Logos=@(8,7,6.5,6.2,5.5,5,4.5,4,3.5,3); Seat=@(1.4,1.4,1.3,1.2,1.2,1.1,1,.9,.8,.8)
        Agent=@(250,325,425,525,650,750,800,850,900,950); Churn=@(12.5,12.5,12,11.5,11.5); Service=.96
        Core=@(16.0,15.9,15.7,15.7,15.8); AgentCost=40; ServicesCost=@(89,89,88,87,87)
        RD=@(23.3,22.0,20.8,19.3,19.0); SM=@(43.2,44.2,44.0,42.5,43.0); GA=@(9.4,9.1,8.7,8.4,8.5)
        SBC=@(13.4,12.7,11.7,10.7,10.7); PPE=@(1.80,1.65,1.55,1.35,1.30); Dev=@(3.8,3.45,3.20,2.70,2.65); EquityDev=@(1.35,1.15,.95,.80,.75)
        Acq=@(.75,.65,.55,.45,.45); Bought=.12; Def=@(30.5,29.8,29.1,28.6,28.5); Comm=@(13.8,13.5,13.2,12.6,12.5); AR=@(11.3,11.5,11.5,11.4,11.4)
        Charges=@{}; TrustCash=0
    }
    E = @{
        Name='Workflow Commoditization'; Probability=0.10d; Endpoint=@(3500,4000); R=0
        Logos=@(5,0,-4,-3,-1,.5,1.3,1.5,1.7,1.8); Seat=@(0,-3,-4,-3,-1,0,.7,1,1.1,1.15)
        Agent=@(250,300,300,300,300,300,300,300,300,300); Churn=@(14,19,19,15.5,15); Service=.82
        Core=@(16.6,19.0,18.4,17.6,17.6); AgentCost=48; ServicesCost=@(91,94,93,90,90)
        RD=@(23.5,23.0,21.3,18.6,18.8); SM=@(43.5,46.0,45.1,43.0,43.2); GA=@(9.7,10.4,10.0,9.5,9.5)
        SBC=@(13.7,13.2,11.8,10.3,10.2); PPE=@(1.65,1.50,1.25,1.15,1.15); Dev=@(3.6,3.25,2.90,2.45,2.40); EquityDev=@(1.20,.95,.80,.70,.70)
        Acq=@(.60,.50,.35,.30,.30); Bought=.10; Def=@(30.2,27.0,25.5,25.0,25.0); Comm=@(13.8,13.1,12.1,11.5,11.5); AR=@(11.3,12.1,12.4,11.8,11.8)
        Charges=@{3=20;4=35}; TrustCash=0
    }
    F = @{
        Name='Execution Fracture'; Probability=0.05d; Endpoint=@(4700,6900); R=0.135
        Logos=@(4.5,2,3,5.5,7,8,7.5,6.5,4.8,3.1); Seat=@(1,.2,1,2,2.8,2.6,2.2,1.8,1,.7)
        Agent=@(250,275,350,500,675,875,1025,1150,1225,1250); Churn=@(15,17,13.5,12,11.5); Service=.94
        Core=@(16.5,17.5,16.5,15.6,15.6); AgentCost=42; ServicesCost=@(94,99,92,88,88)
        RD=@(24,23.8,21.8,20.0,19.6); SM=@(43.5,45.0,43.2,40.0,40.5); GA=@(9.8,10.0,9.2,8.2,8.2)
        SBC=@(13.6,13.5,12.0,10.4,10.2); PPE=@(1.8,1.65,1.55,1.4,1.35); Dev=@(3.85,3.7,3.4,2.85,2.80); EquityDev=@(1.35,1.2,1.05,.85,.80)
        Acq=@(.75,.55,.55,.55,.50); Bought=.12; Def=@(30.2,28.5,29.1,30.0,30.0); Comm=@(14.0,14.1,13.4,12.8,12.7); AR=@(11.5,12.0,11.6,11.2,11.2)
        Charges=@{1=45;2=45;3=20}; TrustCash=0
    }
    G = @{
        Name='Trust Break'; Probability=0.04d; Endpoint=@(3800,5500); R=0.135
        Logos=@(9,-13,-4,3,5,7,7,6,4.8,2.7); Seat=@(2,-6,-2,2,3,3,2.7,2,1,.6)
        Agent=@(300,87.5,112.5,175,250,425,575,700,825,950); Churn=@(12,23,15,12.5,12); Service=.93
        Core=@(15.8,19.0,17.3,16.5,16.6); AgentCost=48; ServicesCost=@(88,100,94,90,90)
        RD=@(23.3,24.5,23.0,21.2,20.8); SM=@(41.6,45.5,44.0,40.0,40.0); GA=@(9.2,12.2,11.3,10.2,10.1)
        SBC=@(13.3,14.0,12.5,11.0,10.8); PPE=@(1.85,2.10,1.80,1.50,1.45); Dev=@(3.9,4.2,3.8,3.2,3.0); EquityDev=@(1.4,1.3,1.1,.9,.85)
        Acq=@(.75,.35,.40,.45,.45); Bought=.15; Def=@(30.8,25.5,27.5,28.5,28.7); Comm=@(13.8,13.2,12.8,12.5,12.5); AR=@(11.1,12.4,12.2,11.4,11.4)
        Charges=@{2=200;3=70;4=20}; TrustCash=0
    }
}
$default = [ordered]@{
    Probability=0.01d; Year=5; Cash=130; ReceivablesFace=300; ReceivablesRecovery=.60
    IPAndCustomerBook=350; EquipmentAndOther=50; SecuredDebt=325; CustomerClaims=95
    LegalAndEmployee=300; TradeAndLease=230; AdministrationAndTax=65
}

function Get-AnchoredRate([double[]]$values, [int]$year, [int]$last) {
    $points = @(1, 3, 5, ($last - 2), $last)
    for ($i = 1; $i -lt $points.Count; $i++) {
        if ($year -le $points[$i]) {
            $weight = ($year - $points[$i - 1]) / ($points[$i] - $points[$i - 1])
            return ($values[$i - 1] + $weight * ($values[$i] - $values[$i - 1])) / 100
        }
    }
    return $values[-1] / 100
}

function Get-OperatingBalances($accounts) {
    $workingAssets = $accounts.AR + $accounts.Commissions + $accounts.OtherOperating + $accounts.ROU + $accounts.Cash
    $otherAssets = $accounts.PPE + $accounts.Software + $accounts.Intangible + $accounts.Goodwill + $accounts.GrowthCapital
    $liabilities = $accounts.DeferredRevenue + $accounts.OtherLiabilities + $accounts.Lease + $accounts.Restructuring
    [pscustomobject]@{ Assets = $workingAssets + $otherAssets; Liabs = $liabilities; WC = $workingAssets - $liabilities; Capital = $workingAssets + $otherAssets - $liabilities }
}

function New-TaxPools {
    @{ FederalNol=$fedNolAtValue; StateNol=$stateNolAtValue; FederalCredit=$fedCreditAtValue; StateCredit=$stateCreditAtValue }
}

function Get-Tax([double]$pretax, [double]$sales, $pool, [int]$taxYear) {
    $usIncome = $pretax * $usProfitShare
    if ($usIncome -lt 0) {
        $pool.FederalNol -= $usIncome
        $pool.StateNol -= $usIncome
    }
    $usPositive = [math]::Max(0.0,$usIncome)
    $fedNolUsed = [math]::Min($pool.FederalNol,$usPositive * $fedNolCap)
    $stateNolUsed = [math]::Min($pool.StateNol,$usPositive * $stateNolCap)
    $pool.FederalNol -= $fedNolUsed
    $pool.StateNol -= $stateNolUsed
    $stateBeforeCredit = ($usPositive - $stateNolUsed) * $stateTaxRate
    $stateCreditUsed = [math]::Min($pool.StateCredit,$stateBeforeCredit * $stateCreditUseCap)
    $stateTax = $stateBeforeCredit - $stateCreditUsed
    $pool.StateCredit = ($pool.StateCredit - $stateCreditUsed) * (1 - $stateCreditAttrition)
    $federalBeforeCredit = [math]::Max(0.0,($usPositive - $fedNolUsed - $stateTax) * $fedTaxRate)
    $fedCreditUsed = [math]::Min($pool.FederalCredit,$federalBeforeCredit * $fedCreditUseCap)
    $pool.FederalCredit -= $fedCreditUsed
    if ($taxYear -ge 2034) { $pool.FederalCredit *= 1 - $federalCreditAttritionFrom2034 }
    $federalTax = $federalBeforeCredit - $fedCreditUsed
    $foreignTax = [math]::Max($sales * $foreignCashTaxFloorRatio,$pretax * (1 - $usProfitShare) * $foreignTaxRate)
    [pscustomobject]@{ Tax=$federalTax + $stateTax + $foreignTax; FedUse=$fedNolUsed; StateUse=$stateNolUsed; FedCreditUse=$fedCreditUsed; StateCreditUse=$stateCreditUsed }
}

function Get-FiscalRows($case) {
    $last = $case.Logos.Count
    $result = [System.Collections.Generic.List[object]]::new()
    $customer = $startingCustomers
    $seatYield = $startingSeatYield
    for ($i = 1; $i -le $last; $i++) {
        $churn = Get-AnchoredRate $case.Churn $i $last
        $netGrowth = $case.Logos[$i - 1] / 100
        $grossAdds = $customer * ($netGrowth + $churn)
        $closing = $customer * (1 + $netGrowth)
        $average = ($customer + $closing) / 2
        $seatYield *= 1 + $case.Seat[$i - 1] / 100
        $core = $average * $seatYield
        $agent = $average * $case.Agent[$i - 1] * $realizedAgentResolutionEquivalentPrice / 1000
        $svc = ($average * $baseServiceInstalled + $grossAdds * $baseServiceAdd) * $case.Service
        $sale = $core + $agent + $svc
        $result.Add([pscustomobject]@{
            Core=$core; Agent=$agent; Service=$svc; Customer=$closing; Adds=$grossAdds; Churn=$customer*$churn; SeatYield=$seatYield
            CoreCost=$core*(Get-AnchoredRate $case.Core $i $last)
            AgentCost=$agent*$case.AgentCost/100; ServiceCost=$svc*(Get-AnchoredRate $case.ServicesCost $i $last)
            RD=$sale*(Get-AnchoredRate $case.RD $i $last); SM=$sale*(Get-AnchoredRate $case.SM $i $last); GA=$sale*(Get-AnchoredRate $case.GA $i $last)
            SBC=$sale*(Get-AnchoredRate $case.SBC $i $last)
        })
        $customer=$closing
    }
    return $result.ToArray()
}

function Get-PeriodRows($case, [bool]$noBorrowing, $peakRow) {
    $raw = Get-FiscalRows $case
    $last = $raw.Count
    $trim = $stubFraction * $annualQ4Weight
    $previous = [pscustomobject]@{
        Core=$stubRevenue-$stubAgent-$stubService; Agent=$stubAgent; Service=$stubService
        CoreCost=$stubCoreCost; AgentCost=$stubAgentCost; ServiceCost=$stubServiceCost
        RD=$stubResearch; SM=$stubSales; GA=$stubAdmin; SBC=$stubSbc
    }
    $accounts = $opening
    $op = Get-OperatingBalances $accounts
    $debt = $fundedDebt
    $equity = $op.Capital - $debt
    $taxPools = New-TaxPools
    $result = [System.Collections.Generic.List[object]]::new()
    $previousSales = $fy26Revenue
    for ($i = 1; $i -le $last; $i++) {
        $row = $raw[$i - 1]
        $priorWeight = $trim
        if ($i -eq 1) { $priorWeight = $stubFraction }
        $flows = @{}
        foreach ($field in @('Core','Agent','Service','CoreCost','AgentCost','ServiceCost','RD','SM','GA','SBC')) {
            $flows[$field] = $row.$field * (1 - $trim) + $previous.$field * $priorWeight
        }
        $sale = $flows.Core + $flows.Agent + $flows.Service
        $cogs = $flows.CoreCost + $flows.AgentCost + $flows.ServiceCost
        $charge = [double]$case.Charges[$i]
        $ebit = $sale - $cogs - $flows.RD - $flows.SM - $flows.GA - $charge
        $ppe = $sale * (Get-AnchoredRate $case.PPE $i $last)
        $dev = $sale * (Get-AnchoredRate $case.Dev $i $last)
        $devEquity = $sale * (Get-AnchoredRate $case.EquityDev $i $last)
        $acq = $sale * (Get-AnchoredRate $case.Acq $i $last)
        $bought = $sale * $case.Bought / 100
        $newFinite = $acq * $acquisitionIntangibleShare + $bought
        $capitalized = $dev + $devEquity
        $ppeDA = ($accounts.PPE + $ppe / 2) * $ppeAmortRate
        $devDA = ($accounts.Software + $capitalized / 2) * $devAmortRate
        $otherDA = ($accounts.Intangible + $newFinite / 2) * $intangibleAmortRate
        $periodDAndA = $ppeDA + $devDA + $otherDA
        $next = [ordered]@{
            AR=$sale*(Get-AnchoredRate $case.AR $i $last)
            Commissions=$sale*(Get-AnchoredRate $case.Comm $i $last)
            OtherOperating=$sale*.057
            ROU=$sale*([math]::Max(.025,.048-.0022*($i-1)))
            Lease=$sale*([math]::Max(.030,.060-.0028*($i-1)))
            DeferredRevenue=$sale*(Get-AnchoredRate $case.Def $i $last)
            OtherLiabilities=$sale*([math]::Max(.145,.161-.0015*($i-1)))
            Restructuring=0
            Cash=$sale*$minimumCashRatio
            PPE=$accounts.PPE+$ppe-$ppeDA
            Software=$accounts.Software+$capitalized-$devDA
            Intangible=$accounts.Intangible+$newFinite-$otherDA
            Goodwill=$accounts.Goodwill+$acq*(1-$acquisitionIntangibleShare)
            GrowthCapital=$accounts.GrowthCapital
        }
        if ($null -ne $peakRow -and $i -gt $peakRow.Period) {
            $ebit=$peakRow.Margin*$sale
            $ppe=$peakRow.PPECapex/$peakRow.Sales*$sale
            $dev=$peakRow.DevCash/$peakRow.Sales*$sale
            $devEquity=$peakRow.DevEquity/$peakRow.Sales*$sale
            $capitalized=$dev+$devEquity
            $ppeDA=$peakRow.PpeDA/$peakRow.Sales*$sale
            $devDA=$peakRow.DevDA/$peakRow.Sales*$sale
            $otherDA=$peakRow.OtherDA/$peakRow.Sales*$sale
            $periodDAndA=$ppeDA+$devDA+$otherDA
            foreach ($field in @('AR','Commissions','OtherOperating','ROU','Lease','DeferredRevenue','OtherLiabilities','Cash')) {
                $next[$field]=$peakRow.Accounts[$field]/$peakRow.Sales*$sale
            }
            $next.PPE=$accounts.PPE+$ppe-$ppeDA
            $next.Software=$accounts.Software+$capitalized-$devDA
            $next.Intangible=$accounts.Intangible+$newFinite-$otherDA
        }
        $nextOp = Get-OperatingBalances $next
        $wc = $nextOp.WC - $op.WC
        $otherInvestment = $capitalized + $acq + $bought
        $netInvestment = $ppe - $periodDAndA + $wc + $otherInvestment
        $matureReturn = [double]$case.R
        if ($matureReturn -eq 0) { $matureReturn = $discountRate }
        $transitionWeight = [math]::Max(0.0,($i-$last+$matureInvestmentTransitionYears)/$matureInvestmentTransitionYears)
        $noShield = @{ FederalNol=0.0; StateNol=0.0; FederalCredit=0.0; StateCredit=0.0 }
        $matureNopat = $ebit - (Get-Tax $ebit $sale $noShield 0).Tax
        $growthCapital = $transitionWeight * [math]::Max(0.0,$terminalGrowth/$matureReturn*$matureNopat-$netInvestment)
        $next.GrowthCapital += $growthCapital
        $otherInvestment += $growthCapital
        $netInvestment += $growthCapital
        $nextOp = Get-OperatingBalances $next
        $interest = $debt * $borrowingRate + $annualFacilityCost
        $tax = Get-Tax ($ebit - $interest) $sale $taxPools ($valuationDate.Year+$i)
        $ni = $ebit - $interest - $tax.Tax
        $borrow = 0
        if (!$noBorrowing) { $borrow = $leverage * $netInvestment }
        $ocf = $ni - $netInvestment + $borrow
        $debt += $borrow
        $equity += $ni - $ocf
        if ([math]::Abs($nextOp.Capital - $debt - $equity) -gt 0.000001) {
            throw "Operating balance sheet failed in period $i."
        }
        $result.Add([pscustomobject]@{
            Period=$i; End=$valuationDate.AddYears($i).ToString('yyyy-MM-dd'); Sales=$sale; Growth=$sale/$previousSales-1
            Customers=$row.Customer; Adds=$row.Adds; Churned=$row.Churn; SeatYield=$row.SeatYield
            Core=$flows.Core; Agent=$flows.Agent; Services=$flows.Service; CoreCost=$flows.CoreCost; AgentCost=$flows.AgentCost; ServiceCost=$flows.ServiceCost; COGS=$cogs
            RD=$flows.RD; SM=$flows.SM; GA=$flows.GA; SBC=$flows.SBC; Charges=$charge; EBIT=$ebit; Margin=$ebit/$sale
            Interest=$interest; Tax=$tax.Tax; FederalNolUsed=$tax.FedUse; StateNolUsed=$tax.StateUse; FederalCreditUsed=$tax.FedCreditUse; StateCreditUsed=$tax.StateCreditUse
            FederalNolLeft=$taxPools.FederalNol; StateNolLeft=$taxPools.StateNol; FederalCreditLeft=$taxPools.FederalCredit; StateCreditLeft=$taxPools.StateCredit
            NI=$ni; PPECapex=$ppe; PpeDA=$ppeDA; DevDA=$devDA; OtherDA=$otherDA; DA=$periodDAndA; WCInvestment=$wc
            DevCash=$dev; DevEquity=$devEquity; Acquisition=$acq; BoughtIntangibles=$bought; AddedGrowthCapital=$growthCapital; OtherInv=$otherInvestment; Investment=$netInvestment; Borrow=$borrow; OCF=$ocf
            OpAssets=$nextOp.Assets; OpLiabs=$nextOp.Liabs; EndWC=$nextOp.WC; EndCapital=$nextOp.Capital; Debt=$debt; OpEquity=$equity; Accounts=$next
        })
        $accounts=$next
        $op=$nextOp
        $previous=$row
        $previousSales=$sale
    }
    return $result.ToArray()
}

$financialCashAtValue = $financialCashSept - $knownRepurchases + $q4NormalCashFcf * (1-$stubFraction) - $cashRestructuringPaidBeforeValue - $legacyRestructuringCashBeforeValue
$netStrategicValue = $strategicPortfolio * $strategicRecovery - $strategicCommitment
$excessAssets = $financialCashAtValue - $opening.Cash + $netStrategicValue

function Get-Value($rows, $case, [double]$rate, [bool]$noBorrowing) {
    $last = $rows[-1]
    $revenue = $last.Sales * (1 + $terminalGrowth)
    $ebit = $revenue * $last.Margin
    $interest = ($last.Debt * $borrowingRate + $annualFacilityCost) * (1 + $terminalGrowth)
    $normalizedTaxPool = @{ FederalNol=0; StateNol=0; FederalCredit=0; StateCredit=0 }
    $nopat = $ebit - (Get-Tax $ebit $revenue $normalizedTaxPool 0).Tax
    $poolForNetIncome = @{ FederalNol=0; StateNol=0; FederalCredit=0; StateCredit=0 }
    $ni = $ebit - $interest - (Get-Tax ($ebit-$interest) $revenue $poolForNetIncome 0).Tax
    $return = $case.R
    if ($return -eq 0) { $return = $rate }
    $investment = $terminalGrowth / $return * $nopat
    $funding = 0
    if (!$noBorrowing) { $funding = $leverage * $investment }
    $ocf = $ni - $investment + $funding
    $tv = $ocf / ($rate - $terminalGrowth)
    $pvTV = $tv / [math]::Pow(1 + $rate,$last.Period)
    $residualTaxPool = @{ FederalNol=$last.FederalNolLeft; StateNol=$last.StateNolLeft; FederalCredit=$last.FederalCreditLeft; StateCredit=$last.StateCreditLeft }
    $pvTaxTail = 0.0
    for ($after = 1; $after -le 40; $after++) {
        if (($residualTaxPool.Values | Measure-Object -Sum).Sum -lt .0001) { break }
        $scale = [math]::Pow(1 + $terminalGrowth,$after - 1)
        $regular = @{ FederalNol=0.0; StateNol=0.0; FederalCredit=0.0; StateCredit=0.0 }
        $year = $valuationDate.Year+$last.Period+$after
        $regularTax = (Get-Tax (($ebit-$interest)*$scale) ($revenue*$scale) $regular $year).Tax
        $withShieldTax = (Get-Tax (($ebit-$interest)*$scale) ($revenue*$scale) $residualTaxPool $year).Tax
        $pvTaxTail += ($regularTax-$withShieldTax) / [math]::Pow(1+$rate,$last.Period+$after)
    }
    $pv = 0
    foreach ($row in $rows) { $pv += $row.OCF / [math]::Pow(1 + $rate,$row.Period) }
    $unfloored = ($pv + $pvTV + $pvTaxTail + $excessAssets) / $shares
    [pscustomobject]@{
        TerminalSales=$revenue; TerminalEbit=$ebit; TerminalNOPAT=$nopat; TerminalNI=$ni
        TerminalInvestment=$investment; TerminalBorrowing=$funding; TerminalOCF=$ocf; TerminalValue=$tv; R=$return
        ReinvestmentRate=$terminalGrowth/$return; PvExplicit=$pv; PvTerminal=$pvTV; PvTaxTail=$pvTaxTail; Unfloored=$unfloored; PerShare=[math]::Max(0.0,[double]$unfloored)
    }
}

function Get-DefaultValue([double]$rate) {
    $assets = $default.Cash + $default.ReceivablesFace * $default.ReceivablesRecovery + $default.IPAndCustomerBook + $default.EquipmentAndOther
    $claims = $default.SecuredDebt + $default.CustomerClaims + $default.LegalAndEmployee + $default.TradeAndLease + $default.AdministrationAndTax
    $residual = $assets - $claims
    [pscustomobject]@{ Assets=$assets; Claims=$claims; Residual=$residual; Unfloored=$residual/[math]::Pow(1+$rate,$default.Year)/$shares; PerShare=[math]::Max(0.0,[double]$residual)/[math]::Pow(1+$rate,$default.Year)/$shares }
}

function Format-Vector([double[]]$values) {
    return ($values | ForEach-Object { $_.ToString('0') }) -join '/'
}

$schedule = [System.Collections.Generic.List[string]]::new()
$summary = [System.Collections.Generic.List[object]]::new()
$weightedValue = 0
$probabilitySum = $default.Probability
foreach ($entry in $cases.GetEnumerator()) {
    $id = $entry.Key
    $case = $entry.Value
    $probabilitySum += $case.Probability
    $rows = Get-PeriodRows $case $false $null
    $base = Get-Value $rows $case $discountRate $false
    $peak = $rows | Sort-Object @{Expression='Margin';Descending=$true},@{Expression='Period';Descending=$false} | Select-Object -First 1
    $peakRows = Get-PeriodRows $case $false $peak
    $zeroDebtRows = Get-PeriodRows $case $true $null
    $low = Get-Value $rows $case ($discountRate-.01) $false
    $high = Get-Value $rows $case ($discountRate+.01) $false
    $zeroDebt = Get-Value $zeroDebtRows $case $discountRate $true
    $holdPeak = Get-Value $peakRows $case $discountRate $false
    $weightedValue += $base.PerShare * $case.Probability
    $row5 = $rows[4]
    $row10 = $rows[9]
    $last = $rows[-1]
    if ([math]::Abs($row5.Sales/$case.Endpoint[0]-1) -gt .25 -or [math]::Abs($row10.Sales/$case.Endpoint[1]-1) -gt .25) {
        Write-Warning "$id outside size gate: $($row5.Sales) / $($row10.Sales)"
    }
    if ([math]::Abs($last.Growth - $terminalGrowth) -gt .0201) {
        Write-Warning "$id final growth $($last.Growth) is more than two points from g."
    }
    $summary.Add([pscustomobject]@{
        ID=$id; Name=$case.Name; P=$case.Probability; Value=$base.PerShare; Unfloored=$base.Unfloored
        Minus100=$low.PerShare; Plus100=$high.PerShare; NoDebt=$zeroDebt.PerShare; PeakValue=$holdPeak.PerShare; PeakYear=$peak.Period; PeakMargin=$peak.Margin
        P1Sales=$rows[0].Sales; P5Sales=$row5.Sales; P10Sales=$row10.Sales; P5Delta=$row5.Sales/$case.Endpoint[0]-1; P10Delta=$row10.Sales/$case.Endpoint[1]-1
        Last=$last.Period; Growth=$last.Growth; Margin=$last.Margin; R=$base.R; ReinvestmentRate=$base.ReinvestmentRate
        TerminalSales=$base.TerminalSales; NOPAT=$base.TerminalNOPAT; TerminalNI=$base.TerminalNI; TerminalInvestment=$base.TerminalInvestment; TerminalOCF=$base.TerminalOCF
        TV=$base.TerminalValue; PvExplicit=$base.PvExplicit; PvTerminal=$base.PvTerminal; PvTaxTail=$base.PvTaxTail
    })
    $schedule.Add("### $id. $($case.Name)")
    $schedule.Add('')
    $schedule.Add('| P | Logos k | Revenue core/AI/svc | COGS | R&D/S&M/G&A | SBC | Special | EBIT and % | Tax | NI | PPE/D&A/WC/other | Net inv. | Owner CF | Op assets/liab/equity |')
    $schedule.Add('|---:|---:|---|---:|---|---:|---:|---|---:|---:|---|---:|---:|---|')
    foreach ($row in $rows) {
        $line = '| {0} | {1:0} | {2} | {3:0} | {4} | {5:0} | {6:0} | {7:0} / {8:P1} | {9:0} | {10:0} | {11} | {12:0} | {13:0} | {14} |' -f $row.Period,$row.Customers,(Format-Vector @($row.Core,$row.Agent,$row.Services)),$row.COGS,(Format-Vector @($row.RD,$row.SM,$row.GA)),$row.SBC,$row.Charges,$row.EBIT,$row.Margin,$row.Tax,$row.NI,(Format-Vector @($row.PPECapex,$row.DA,$row.WCInvestment,$row.OtherInv)),$row.Investment,$row.OCF,(Format-Vector @($row.OpAssets,$row.OpLiabs,$row.OpEquity))
        $schedule.Add($line)
    }
    $schedule.Add('')
    $schedule.Add(('Terminal sales {0:0.0}; NOPAT {1:0.0}; NI {2:0.0}; net investment {3:0.0}; owner cash flow {4:0.0}; TV {5:0.0}; PV explicit {6:0.0}; PV terminal {7:0.0}; PV finite tax shield in terminal years {8:0.0}; dollars per share {9:0.00}.' -f $base.TerminalSales,$base.TerminalNOPAT,$base.TerminalNI,$base.TerminalInvestment,$base.TerminalOCF,$base.TerminalValue,$base.PvExplicit,$base.PvTerminal,$base.PvTaxTail,$base.PerShare))
    $schedule.Add('')
    $rows | Select-Object -Property * -ExcludeProperty Accounts | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv") -NoTypeInformation -Encoding UTF8
    $rows | ForEach-Object {
        $detail = [ordered]@{ Period=$_.Period; Date=$_.End }
        foreach ($key in $_.Accounts.Keys) { $detail[$key] = $_.Accounts[$key] }
        $detail['OperatingAssets'] = $_.OpAssets
        $detail['OperatingLiabilities'] = $_.OpLiabs
        $detail['FinancingDebt'] = $_.Debt
        $detail['OperatingEquity'] = $_.OpEquity
        [pscustomobject]$detail
    } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-balance-$id.csv") -NoTypeInformation -Encoding UTF8
}
if ($probabilitySum -ne 1) { throw "Probabilities sum to $probabilitySum." }
$recovery = Get-DefaultValue $discountRate
$weightedValue += $recovery.PerShare * $default.Probability
$schedule.Add('### H. Creditor Restructuring')
$schedule.Add('')
$schedule.Add(('Year {0}, realizable assets {1:0.0}, priority claims {2:0.0}, unfloored residual {3:0.0}, unfloored current value per share {4:0.00}, floored value per share {5:0.00}.' -f $default.Year,$recovery.Assets,$recovery.Claims,$recovery.Residual,$recovery.Unfloored,$recovery.PerShare))
$schedule | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$summary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv') -NoTypeInformation -Encoding UTF8
$tables = [System.Collections.Generic.List[string]]::new()
$tables.Add('## Sensitivities')
$tables.Add('')
$tables.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak |')
$tables.Add('|---|---:|---:|---:|---:|')
foreach ($item in $summary) {
    $tables.Add(('| {0} | {1:0.00} | {2:0.00} | {3:0.00} | {4:0.00} |' -f $item.ID,$item.Minus100,$item.Plus100,$item.NoDebt,$item.PeakValue))
}
$tables.Add('| H | 0.00 | 0.00 | 0.00 | n/a |')
$tables.Add('')
$tables.Add('## Outcome table')
$tables.Add('')
$tables.Add('| ID | Name | Probability | Per-share value |')
$tables.Add('|---|---|---:|---:|')
foreach ($item in $summary) {
    $tables.Add(('| {0} | {1} | {2:0.00} | {3:0.00} |' -f $item.ID,$item.Name,$item.P,$item.Value))
}
$tables.Add('| H | Creditor Restructuring | 0.01 | 0.00 |')
$tables | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-tables.md') -Encoding UTF8
$summary | Format-Table ID,P,Value,Minus100,Plus100,NoDebt,PeakValue,PeakYear,P1Sales,P5Sales,P10Sales,Growth,Margin -AutoSize
[pscustomobject]@{
    DiscountRate=$discountRate; Treasury=$treasury; ERP=$erp; TerminalGrowth=$terminalGrowth
    Shares=$shares; LatestInvestedCapital=$septInvestedCapital; Leverage=$leverage
    SeptMarketableCash=$financialCashSept; EstimatedFiscalQ4CashGeneration=$q4NormalCashFcf; ValuationCash=$financialCashAtValue
    MinimumOperatingCash=$opening.Cash; AdjustedStrategicAssets=$netStrategicValue; ExcessAssets=$excessAssets
    P0OperatingAssets=(Get-OperatingBalances $opening).Assets; P0OperatingLiabilities=(Get-OperatingBalances $opening).Liabs; P0OperatingCapital=(Get-OperatingBalances $opening).Capital; WeightedPerShare=$weightedValue; ProbabilitySum=$probabilitySum
    DefaultAssets=$recovery.Assets; DefaultClaims=$recovery.Claims; DefaultResidual=$recovery.Residual; DefaultUnfloored=$recovery.Unfloored
    DefaultFloor=$recovery.PerShare; DefaultMinus100=(Get-DefaultValue ($discountRate-.01)).PerShare; DefaultPlus100=(Get-DefaultValue ($discountRate+.01)).PerShare
} | Format-List
