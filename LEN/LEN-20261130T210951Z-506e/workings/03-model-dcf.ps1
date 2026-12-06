param(
    [ValidateSet('All','Summary','Sales','Cash','Balance')] [string]$Output = 'All'
)
$ErrorActionPreference = 'Stop'

# All currency inputs are USD millions, except realized price (USD thousands) and per-share prices.
# Rates are decimal fractions unless an input name ends in Pct.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$shares = [decimal]237.900239
$minimumCash = [decimal]1200
$taxRate = [decimal]0.255
$taxNolUse = [decimal[]]@(5,5,5,5,0,0,0,0,0,0)
$rateChange = [decimal]0.01
$stableBenchmark = [decimal]0.12
$preFade = 6
$federalRate = [decimal]0.21
$federalNolLimit = [decimal]0.80

$aug = @{
    Cash = [decimal]1426.451; Restricted = [decimal]72.439; TotalAssets = [decimal]33378.225
    Debt = [decimal]4297.251; Common = [decimal]21558.959; NCI = [decimal]137.461
    Inventory = [decimal]13149.578; LotLiabilities = [decimal]1250.439
    Deposits = [decimal]7331.592; Receivables = [decimal]1269.138; Payables = [decimal]4549.667
    Loans = [decimal]1776.305; CMBS = [decimal]124.407; LoanFunding = [decimal]1584.448
    EquitySecurities = [decimal]131.350; IlliquidEquity = [decimal]72.657; AFS = [decimal]38.804
    Goodwill = [decimal]3632.058; JV = [decimal]2323.271; Other = [decimal]2102.832
}

# September guidance midpoints, August nine-month base and estimated movements to November 30.
$bridge = @{
    Homes9M = [decimal]58222; HomeRevenue9M = [decimal]21601.549; TotalRevenue9M = [decimal]22605.467
    Homes = [decimal]22500; Price = [decimal]375; Gross = [decimal]0.1575; Sga = [decimal]0.0885
    HomeNonSalesRatio = [decimal]0.0034; Ancillary = [decimal]10; FinanceEarnings = [decimal]92.5
    FinanceRevenuePerHome = [decimal]11.5; MultiSales = [decimal]42; OtherSales = [decimal]15
    MultiEarnings = [decimal]-25; OtherEarnings = [decimal]-20; Corporate = [decimal]177
    Minority = [decimal]3; InventoryRelease = [decimal]450; DepositRelease = [decimal]150
    Capex = [decimal]45; DA = [decimal]34; JvReinvestment = [decimal]30
    NoteCash = [decimal]594.5; NotePrincipal = [decimal]600; TermDraw = [decimal]40
    DividendPerShare = [decimal]0.50
}

# August nine-month regional deliveries and filed prices, including unconsolidated deliveries.
$regions = @('East','Central','SouthCentral','West','HomebuildingOther')
$regionHomes = [decimal[]]@(13928,13729,17294,13260,11)
$regionPrice = [decimal[]]@(374,361,231,573,642)
$resetRegionMix = [decimal[]]@(1.04,1.04,0.96,0.97,1.00)
$homeOtherRatio = [decimal]0.0034
$homeOtherProfitRatio = [decimal]0.0005
$financeLoanRevenue = [decimal]17.3
$financePriceFactor = [decimal]0.50
$financeCapitalRatio = [decimal]0.32
$financeMinorityRatio = [decimal]0.009
$sbcRatio = [decimal]0.0045
$foundationPerHome = [decimal]0.001

# Seasonal FY27 first-year bridge from September management guidance.
$firstYear = @{
    A = @{ Homes=[decimal[]]@(17300,20100,20600,23000); Price=[decimal[]]@(366,370,374,376.47) }
    B = @{ Homes=[decimal[]]@(16500,19500,20000,22500); Price=[decimal[]]@(357,361,367,372.56) }
    C = @{ Homes=[decimal[]]@(15800,17700,18400,20600); Price=[decimal[]]@(354,357,361,366.29) }
}

# Array positions correspond to fiscal years 2027 through 2036.
$outcomes = [ordered]@{
    A = @{
        Name='Land Advantage'; Probability=[decimal]0.30; Growth=[decimal]0.03; Interest=[decimal]0.054; Durable=$true
        Homes=@(0,84500,88000,91000,93500,95800,98000,100000,101900,103900)
        Price=@(0,379,388,398,407,416,425,434,443,452)
        GrossPct=@(16.8,18.2,19.6,20.8,21.4,21.6,21.5,21.3,21.1,21.0)
        SgaPct=@(9.1,8.8,8.5,8.3,8.1,8.0,8.0,8.0,8.0,8.0)
        CorporatePct=@(1.92,1.86,1.80,1.76,1.72,1.70,1.70,1.70,1.70,1.70)
        LoanPct=@(67,67.5,68,68,68,68,68,68,68,68)
        FinanceMarginPct=@(36,37,38,39,40,40,40,40,40,40)
        MultiSales=@(185,194,204,214,224,231,237,243,249,255)
        MultiMarginPct=@(-12,-6,0,4,6,7,7,7,7,7)
        OtherSales=@(84,86,88,90,92,94,96,98,100,102)
        OtherProfit=@(-65,-55,-45,-35,-25,-22,-20,-18,-16,-14)
        InventoryPct=@(38,37,36,35,34,33,32.8,32.6,32.3,32.0)
        DepositPct=@(23.5,22.6,21.6,20.5,19.5,18.7,18.2,17.7,17.3,17.0)
        TradePct=@(-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5)
        CapexPct=@(0.50,0.53,0.54,0.53,0.50,0.48,0.46,0.44,0.43,0.42)
        DAPct=@(0.44,0.44,0.44,0.44,0.44,0.44,0.43,0.43,0.42,0.42)
        OtherInvestment=@(50,55,60,65,70,75,80,85,90,95)
        Transition=@(0,0,0,0,0,0,0,0,0,0)
    }
    B = @{
        Name='Competitive Continuity'; Probability=[decimal]0.55; Growth=[decimal]0.03; Interest=[decimal]0.0565; Durable=$false
        Homes=@(0,79500,81300,83300,85000,86600,88200,89800,91500,93200)
        Price=@(0,371,380,389,398,407,416,425,434,443)
        GrossPct=@(16.0,16.6,17.4,18.1,18.5,18.8,18.9,19.0,19.0,19.0)
        SgaPct=@(9.4,9.3,9.2,9.05,8.95,8.85,8.8,8.8,8.8,8.8)
        CorporatePct=@(1.94,1.92,1.90,1.87,1.85,1.84,1.84,1.84,1.84,1.84)
        LoanPct=@(66.5,66.5,66.5,66.5,66.5,66.5,66.5,66.5,66.5,66.5)
        FinanceMarginPct=@(35,35,36,36,37,37,37,37,37,37)
        MultiSales=@(165,168,172,177,182,187,192,197,202,208)
        MultiMarginPct=@(-18,-12,-6,-2,1,3,4,4,4,4)
        OtherSales=@(80,82,84,86,88,90,92,94,96,98)
        OtherProfit=@(-70,-60,-50,-43,-36,-32,-30,-28,-26,-25)
        InventoryPct=@(39.0,38.7,38.2,37.7,37.2,36.7,36.3,36.0,35.7,35.5)
        DepositPct=@(24.7,24.6,24.4,24.1,23.8,23.5,23.2,22.9,22.7,22.5)
        TradePct=@(-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5)
        CapexPct=@(0.48,0.50,0.50,0.49,0.48,0.47,0.46,0.45,0.45,0.45)
        DAPct=@(0.44,0.44,0.44,0.44,0.44,0.44,0.44,0.44,0.44,0.44)
        OtherInvestment=@(35,40,45,50,55,60,63,65,67,70)
        Transition=@(0,0,0,0,0,0,0,0,0,0)
    }
    C = @{
        Name='Land Network Reset'; Probability=[decimal]0.10; Growth=[decimal]0.025; Interest=[decimal]0.065; Durable=$false
        Homes=@(0,70000,71800,74500,77000,79000,80600,82200,83800,85400)
        Price=@(0,362,370,379,388,397,406,415,424,433)
        GrossPct=@(14.1,13.7,14.8,16.1,17.0,17.6,18.0,18.2,18.3,18.4)
        SgaPct=@(10.0,10.3,10.0,9.7,9.5,9.4,9.3,9.25,9.2,9.2)
        CorporatePct=@(2.12,2.22,2.14,2.04,1.98,1.94,1.91,1.90,1.90,1.90)
        LoanPct=@(63,63,64,64.5,65,65.5,66,66,66,66)
        FinanceMarginPct=@(31,30,31,32,33,34,35,35,35,35)
        MultiSales=@(150,146,148,152,156,160,165,170,175,180)
        MultiMarginPct=@(-25,-20,-12,-6,0,2,3,3,3,3)
        OtherSales=@(74,73,74,76,78,80,82,84,86,88)
        OtherProfit=@(-78,-72,-64,-55,-48,-42,-36,-33,-30,-28)
        InventoryPct=@(45.5,46.5,46.0,45.3,44.5,43.7,43.0,42.2,41.5,41.0)
        DepositPct=@(27.0,27.4,26.7,26.0,25.4,24.8,24.4,24.0,23.7,23.5)
        TradePct=@(-9.5,-9.3,-9.5,-9.7,-9.8,-10,-10,-10,-10,-10)
        CapexPct=@(0.65,0.68,0.67,0.64,0.61,0.58,0.55,0.52,0.50,0.48)
        DAPct=@(0.44,0.44,0.45,0.46,0.46,0.46,0.46,0.46,0.45,0.45)
        OtherInvestment=@(100,120,110,95,85,80,75,72,70,70)
        Transition=@(120,160,100,55,25,0,0,0,0,0)
    }
}

$distress = @{
    Probability=[decimal]0.05; Period=2; CashLeft=[decimal]850
    Receivable=[decimal]0.80; Inventory=[decimal]0.52; Deposit=[decimal]0.15; JV=[decimal]0.35
    Loan=[decimal]0.93; Listed=[decimal]0.90; Unlisted=[decimal]0.20; AFS=[decimal]0.70
    Other=[decimal]0.35; OldDebtCosts=[decimal]10.1; PriorityCosts=[decimal]850
}

if (([decimal]100 / ([decimal]1.1 * [decimal]1.1)) -lt [decimal]82.64 -or
    ([decimal]100 / ([decimal]1.1 * [decimal]1.1)) -gt [decimal]82.65) {
    throw 'Decimal discount-factor check failed.'
}
if ([math]::Max([decimal]0, [decimal]1.25) -ne [decimal]1.25) { throw 'Decimal overload check failed.' }
$r = $treasury + $erp
$listed = $aug.EquitySecurities - $aug.IlliquidEquity
$augExcess = $aug.Cash - $minimumCash + $listed
$augCapital = $aug.Debt + $aug.Common + $aug.NCI - $augExcess
$leverage = $aug.Debt / $augCapital

$q4Home = $bridge.Homes * $bridge.Price / 1000
$q4Revenue = $q4Home * (1 + $bridge.HomeNonSalesRatio) + $bridge.Homes * $bridge.FinanceRevenuePerHome / 1000 +
    $bridge.MultiSales + $bridge.OtherSales
$q4Pretax = $q4Home * ($bridge.Gross - $bridge.Sga) + $bridge.Ancillary + $bridge.FinanceEarnings +
    $bridge.MultiEarnings + $bridge.OtherEarnings - $bridge.Corporate - $bridge.Homes * $foundationPerHome
$q4Common = $q4Pretax * (1 - $taxRate) - $bridge.Minority
$q4Cash = $q4Common + $bridge.DA - $bridge.Capex + $bridge.InventoryRelease + $bridge.DepositRelease - $bridge.JvReinvestment
$openingCash = $aug.Cash + $q4Cash + $bridge.NoteCash + $bridge.TermDraw - $shares * $bridge.DividendPerShare
$excessAssets = $openingCash - $minimumCash + $listed
$openingDebt = $aug.Debt + $bridge.NoteCash + $bridge.TermDraw
$openingCommon = $aug.Common + $q4Common - $shares * $bridge.DividendPerShare - $excessAssets
$fy26Revenue = $bridge.TotalRevenue9M + $q4Revenue
$fy26Home = $bridge.HomeRevenue9M + $q4Home

$base = @{
    Cash = $minimumCash; Restricted = $aug.Restricted; Goodwill = $aug.Goodwill
    Inventory = $aug.Inventory - $aug.LotLiabilities - $bridge.InventoryRelease
    Deposits = $aug.Deposits - $bridge.DepositRelease; Trade = $aug.Receivables - $aug.Payables
    NetLoan = $aug.Loans + $aug.CMBS - $aug.LoanFunding
    JV = $aug.JV + $bridge.JvReinvestment
    OtherAssets = $aug.Other + $aug.IlliquidEquity + $aug.AFS + $bridge.Capex - $bridge.DA
}
$baseWC = $base.Inventory + $base.Deposits + $base.Trade + $base.NetLoan
$baseCapital = $baseWC + $base.Cash + $base.Restricted + $base.Goodwill + $base.JV + $base.OtherAssets
if ([math]::Abs($baseCapital - $openingDebt - $openingCommon - $aug.NCI) -gt [decimal]0.000001) {
    throw 'Opening balance sheet does not balance.'
}

function Invoke-Outcome([string]$id, [decimal]$discountRate, [bool]$borrow, [bool]$hold) {
    $s = $outcomes[$id]
    $debt = $openingDebt
    $equity = $openingCommon
    $previousWC = $baseWC
    $previousSales = $fy26Revenue
    $newFederalNol = [decimal]0
    $yearOneHomes = [decimal]0
    $yearOneSales = [decimal]0
    for ($q=0; $q -lt 4; $q++) {
        $yearOneHomes += $firstYear[$id].Homes[$q]
        $yearOneSales += $firstYear[$id].Homes[$q] * $firstYear[$id].Price[$q] / 1000
    }
    $jv = $base.JV
    $otherAssets = $base.OtherAssets
    $discount = [decimal]1
    $pvCash = [decimal]0
    $rows = @(
        for ($i=0; $i -lt 10; $i++) {
            $homes = [decimal]$s.Homes[$i]
            $price = [decimal]$s.Price[$i]
            if ($i -eq 0) {
                $homes = $yearOneHomes
                $price = $yearOneSales * 1000 / $yearOneHomes
            }
            $homeSales = $homes * $price / 1000
            $homeSegment = $homeSales * (1 + $homeOtherRatio)
            $loanCount = $homes * [decimal]$s.LoanPct[$i] / 100
            $loanYield = $financeLoanRevenue * (1 + $financePriceFactor * ($price / $bridge.Price - 1))
            $finance = $loanCount * $loanYield / 1000
            $multi = [decimal]$s.MultiSales[$i]
            $other = [decimal]$s.OtherSales[$i]
            $revenue = $homeSegment + $finance + $multi + $other

            $regionWeights = @()
            $regionalTotal = [decimal]0
            for ($j=0; $j -lt $regions.Count; $j++) {
                $mix = [decimal]1
                if ($id -eq 'C' -and $i -lt $preFade) {
                    $mix += ($resetRegionMix[$j]-1) * ($preFade-$i) / $preFade
                }
                $weight = $regionHomes[$j] * $regionPrice[$j] * $mix
                $regionWeights += $weight
                $regionalTotal += $weight
            }
            $regionSales = foreach ($weight in $regionWeights) { $homeSegment * $weight / $regionalTotal }

            $gross = $homeSales * [decimal]$s.GrossPct[$i] / 100
            $sga = $homeSales * [decimal]$s.SgaPct[$i] / 100
            $corporate = $revenue * [decimal]$s.CorporatePct[$i] / 100
            $sbc = $revenue * $sbcRatio
            $foundation = $homes * $foundationPerHome
            $homeOp = $gross - $sga + $homeSales * $homeOtherProfitRatio
            $financeOp = $finance * [decimal]$s.FinanceMarginPct[$i] / 100
            $multiOp = $multi * [decimal]$s.MultiMarginPct[$i] / 100
            $otherOp = [decimal]$s.OtherProfit[$i]
            $transition = [decimal]$s.Transition[$i]
            $ebit = $homeOp + $financeOp + $multiOp + $otherOp - $corporate - $foundation - $transition
            if ($i -eq $preFade-1) { $preFadeMargin = $ebit / $revenue }

            $ratioIndex = $i
            if ($hold -and $i -ge $preFade) {
                $ratioIndex = $preFade-1
                $ebit = $revenue * $preFadeMargin
            }

            $nci = $financeMinorityRatio * $finance
            $interest = $debt * $s.Interest
            $pretax = $ebit - $interest
            $newNolUsed = [decimal]0
            if ($pretax -lt 0) {
                $newFederalNol -= $pretax
            } else {
                $federalRoom = [math]::Max([decimal]0, [decimal]($pretax * $federalNolLimit - $taxNolUse[$i] / $federalRate))
                $newNolUsed = [math]::Min($newFederalNol, $federalRoom)
                $newFederalNol -= $newNolUsed
            }
            $tax = [math]::Max([decimal]0, [decimal]($pretax * $taxRate - $taxNolUse[$i] - $newNolUsed * $federalRate))
            $common = $pretax - $tax - $nci

            $inventory = $homeSales * [decimal]$s.InventoryPct[$ratioIndex] / 100
            $deposit = $homeSales * [decimal]$s.DepositPct[$ratioIndex] / 100
            $trade = $homeSales * [decimal]$s.TradePct[$ratioIndex] / 100
            $netLoan = $finance * $financeCapitalRatio
            $wc = $inventory + $deposit + $trade + $netLoan
            $deltaWC = $wc - $previousWC
            $capex = $revenue * [decimal]$s.CapexPct[$ratioIndex] / 100
            $da = $revenue * [decimal]$s.DAPct[$ratioIndex] / 100
            $otherInvestment = [decimal]$s.OtherInvestment[$i]
            $investment = $capex - $da + $deltaWC + $otherInvestment
            $newDebt = [decimal]0
            if ($borrow) { $newDebt = $leverage * $investment }
            $owner = $common - $investment + $newDebt

            $debt += $newDebt
            $equity += $common - $owner
            $jv += $otherInvestment
            $otherAssets += $capex - $da
            $capital = $wc + $base.Cash + $base.Restricted + $base.Goodwill + $jv + $otherAssets
            if ([math]::Abs($capital - $debt - $equity - $aug.NCI) -gt [decimal]0.000001) {
                throw "Balance sheet drift in outcome $id period $($i+1)."
            }
            $discount *= 1 + $discountRate
            $pvCash += $owner / $discount
            $growth = $revenue / $previousSales - 1
            $previousSales = $revenue
            $previousWC = $wc

            [pscustomobject]@{
                P=$i+1; Homes=$homes; ASP=$price; East=$regionSales[0]; Central=$regionSales[1]; SouthCentral=$regionSales[2]
                West=$regionSales[3]; HBother=$regionSales[4]; Finance=$finance; Multi=$multi; Other=$other; Revenue=$revenue
                Growth=$growth; HomeGross=[decimal]$s.GrossPct[$i]; HomeSga=[decimal]$s.SgaPct[$i]; SBC=$sbc
                HomeOp=$homeOp; FinanceOp=$financeOp; MultiOp=$multiOp; OtherOp=$otherOp
                Corporate=$corporate; Foundation=$foundation; Transition=$transition; EBIT=$ebit
                Interest=$interest; Tax=$tax; NewNolUsed=$newNolUsed; Minority=$nci; NI=$common
                DA=$da; Capex=$capex; DeltaWC=$deltaWC; OtherInv=$otherInvestment; NetInv=$investment; Borrow=$newDebt; CF=$owner
                Inventory=$inventory; Deposit=$deposit; Trade=$trade; NetLoan=$netLoan; WC=$wc; JV=$jv; OtherAssets=$otherAssets
                Capital=$capital; Debt=$debt; Common=$equity
            }
        }
    )
    $last = $rows[-1]
    $terminalGrowth = [decimal]$s.Growth
    $return = $discountRate
    if ($s.Durable) { $return = $stableBenchmark }
    if ($discountRate -le $terminalGrowth -or $return -lt $discountRate) { throw 'Invalid terminal discount inputs.' }
    $termEbit = $last.EBIT * (1 + $terminalGrowth)
    $termNopat = $termEbit * (1 - $taxRate)
    $termInterest = $last.Debt * $s.Interest
    $termNetIncome = ($termEbit - $termInterest) * (1 - $taxRate) - $last.Minority * (1 + $terminalGrowth)
    $termNetInvestment = $terminalGrowth / $return * $termNopat
    $termNetBorrowing = [decimal]0
    if ($borrow) { $termNetBorrowing = $leverage * $termNetInvestment }
    $termCF = $termNetIncome - $termNetInvestment + $termNetBorrowing
    $termValue = $termCF / ($discountRate - $terminalGrowth)
    $pvTerminal = $termValue / $discount
    $raw = ($pvCash + $pvTerminal + $excessAssets) / $shares

    [pscustomobject]@{
        Id=$id; Rows=$rows; Raw=$raw; Value=[math]::Max([decimal]0, [decimal]$raw)
        Rate=$discountRate; Return=$return; Growth=$terminalGrowth; ReinvestFraction=$terminalGrowth/$return
        Margin=$last.EBIT/$last.Revenue; PV10=$pvCash; PVTV=$pvTerminal; TV=$termValue; P11NOPAT=$termNopat
        P11EBIT=$termEbit; P11Interest=$termInterest; P11NI=$termNetIncome; P11Inv=$termNetInvestment
        P11Borrow=$termNetBorrowing; P11CF=$termCF
    }
}

function Write-Schedule($rows, [string[]]$properties) {
    ($properties -join '|')
    foreach ($row in $rows) {
        $cells = foreach ($property in $properties) {
            if ($property -eq 'P' -or $property -eq 'Homes') { '{0:F0}' -f $row.$property }
            elseif ($property -eq 'Growth') { '{0:F2}' -f (100*$row.$property) }
            else { '{0:F2}' -f $row.$property }
        }
        $cells -join '|'
    }
}

if ($Output -in @('All','Summary')) {
    'Constants and opening bridge'
    [pscustomobject]@{
        Rate=$r; Shares=$shares; AugCapital=$augCapital; L=$leverage; Listed=$listed
        Q4Home=$q4Home; Q4Revenue=$q4Revenue; Q4Pretax=$q4Pretax; Q4Common=$q4Common
        Q4PreFinancingOwnerCash=$q4Cash; FY26Revenue=$fy26Revenue; FY26Homes=$bridge.Homes9M+$bridge.Homes
        FY26ASP=$fy26Home*1000/($bridge.Homes9M+$bridge.Homes)
        OpeningCash=$openingCash; ExcessAssets=$excessAssets; OpeningDebt=$openingDebt
        OpeningInv=$base.Inventory; OpeningDeposits=$base.Deposits; OpeningTrade=$base.Trade
        OpeningNetLoans=$base.NetLoan; OpeningWC=$baseWC; OpeningOther=$base.OtherAssets; OpeningJV=$base.JV
        OpeningCommon=$openingCommon; OpeningCapital=$baseCapital
    } | Format-List
}

$weighted = [decimal]0
$probabilityTotal = $distress.Probability
foreach ($id in $outcomes.Keys) {
    $result = Invoke-Outcome $id $r $true $false
    $weighted += $outcomes[$id].Probability * $result.Value
    $probabilityTotal += $outcomes[$id].Probability
    if ($Output -in @('All','Summary')) {
        $minus = Invoke-Outcome $id ($r - $rateChange) $true $false
        $plus = Invoke-Outcome $id ($r + $rateChange) $true $false
        $noBorrow = Invoke-Outcome $id $r $false $false
        $ratiosHeld = Invoke-Outcome $id $r $true $true
        $result | Select-Object -ExcludeProperty Rows -Property * | Format-List
        [pscustomobject]@{ Id=$id; Minus=$minus.Value; Plus=$plus.Value; NoBorrow=$noBorrow.Value; NoFade=$ratiosHeld.Value } | Format-List
    }
    if ($Output -in @('All','Sales')) {
        "$id revenue and earnings"
        Write-Schedule $result.Rows @('P','Homes','ASP','East','Central','SouthCentral','West','HBother','Finance','Multi','Other','Revenue','Growth','HomeGross','HomeSga','SBC','HomeOp','FinanceOp','MultiOp','OtherOp','Corporate','Foundation','Transition','EBIT','Interest','Tax','NewNolUsed','Minority','NI')
    }
    if ($Output -in @('All','Cash')) {
        "$id cash flow"
        Write-Schedule $result.Rows @('P','NI','DA','Capex','DeltaWC','OtherInv','NetInv','Borrow','CF')
    }
    if ($Output -in @('All','Balance')) {
        "$id operating balance sheet"
        Write-Schedule $result.Rows @('P','Inventory','Deposit','Trade','NetLoan','WC','JV','OtherAssets','Capital','Debt','Common')
    }
}
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities must sum to one.' }

$distressRecovery = [ordered]@{
    AvailableCash=$distress.CashLeft; RestrictedCash=$aug.Restricted
    Receivables=$aug.Receivables*$distress.Receivable
    Inventory=($aug.Inventory-$bridge.InventoryRelease)*$distress.Inventory
    Deposits=$base.Deposits*$distress.Deposit; JV=$base.JV*$distress.JV
    LoansAndCMBS=($aug.Loans+$aug.CMBS)*$distress.Loan; Listed=$listed*$distress.Listed
    Unlisted=$aug.IlliquidEquity*$distress.Unlisted; AFS=$aug.AFS*$distress.AFS
    OtherAssets=($aug.Other+$bridge.Capex-$bridge.DA)*$distress.Other
}
$grossRecovery = [decimal]0
foreach ($recovery in $distressRecovery.Values) { $grossRecovery += $recovery }
$homeDebtClaims = $openingDebt + $bridge.NotePrincipal - $bridge.NoteCash + $distress.OldDebtCosts
$seniorClaims = $homeDebtClaims + $aug.LoanFunding + $aug.LotLiabilities + $aug.Payables + $distress.PriorityCosts
$rawResidual = $grossRecovery - $seniorClaims
$defaultDiscount = [decimal]1
for ($i=0; $i -lt $distress.Period; $i++) { $defaultDiscount *= 1 + $r }
$defaultValue = [math]::Max([decimal]0, [decimal]($rawResidual/$defaultDiscount/$shares))
$weighted += $distress.Probability*$defaultValue
if ($Output -in @('All','Summary')) {
    [pscustomobject]$distressRecovery | Format-List
    [pscustomobject]@{
        Id='D'; Recovered=$grossRecovery; HomeDebtClaims=$homeDebtClaims; Claims=$seniorClaims; RawResidual=$rawResidual
        RawShare=$rawResidual/$defaultDiscount/$shares; Value=$defaultValue; Weighted=$weighted
    } | Format-List
}
