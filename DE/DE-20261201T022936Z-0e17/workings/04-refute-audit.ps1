param([switch]$Annual, [int]$NextExtraWeekYear = 2037, [switch]$LoadDefinitions)

$ErrorActionPreference = 'Stop'

# Use the prior stage's stated inputs. Its calculations and results are never loaded.
$modelText = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$inputText = $modelText.Split([string[]]@('$ErrorActionPreference = ''Stop''', 'if ([decimal]::Round'), [StringSplitOptions]::None)[1]
. ([scriptblock]::Create($inputText))

# Filed FY2026 Exhibit 99.1 values, USD millions, plus reported comparative years.
$filing = [ordered]@{
    FY26 = @{ Sales=41292; Finance=5378; Other=1034; Segment=@(1778,1771,1473,1129); Pretax=6397; GeneralInterest=2849; Tax=1584; Affiliates=40; Minority=-7; DA=2361; Capex=1144; SalesReceivable=-389; Inventory=-362; Payable=85; SBC=163; RD=2360; Acquisition=455; LeaseIn=2684; LeaseOut=1977; LoanIn=25989; LoanOut=26216 }
    FY25 = @{ Sales=38917; Finance=5748; Other=1019; Segment=@(2671,1207,1028,1114); Pretax=6257; GeneralInterest=3170; Tax=1259; Affiliates=0; Minority=-29; DA=2229; Capex=1360; SalesReceivable=1084; Inventory=-275; Payable=-251; SBC=151; RD=2311; Acquisition=101; LeaseIn=2868; LeaseOut=1917; LoanIn=26340; LoanOut=26480 }
    FY24 = @{ Sales=44759; Finance=5759; Other=1198; Segment=@(4514,1627,2009,889); Pretax=9206; GeneralInterest=3348; Tax=2094; Affiliates=-24; Minority=-12; DA=2118; Capex=1640; SalesReceivable=421; Inventory=788; Payable=-1040; SBC=208; RD=2290; Acquisition=0; LeaseIn=3162; LeaseOut=1929; LoanIn=28816; LoanOut=25162 }
    FY23 = @{ Sales=55565; Finance=4683; Other=1003; Segment=@(6996,2472,2695,795); Pretax=13019; GeneralInterest=2453; Tax=2871; Affiliates=7; Minority=-11; DA=2004; Capex=1498; SalesReceivable=-4253; Inventory=279; Payable=830; SBC=130; RD=2177; Acquisition=82; LeaseIn=2970; LeaseOut=1981; LoanIn=28772; LoanOut=23051 }
}
$reportedTotals = @{
    FY26=@(47704,6151,4860); FY25=@(45684,6020,5027)
    FY24=@(51716,9039,7100); FY23=@(61251,12958,10166)
}
$correctedPrecisionReturn = [decimal]0.11
# The 2026-B prospectus lists fiscal dates through 2033, including the extra week in 2031.
# Default projection after the published dates repeats the six-year interval.
$extraWeekYears = @(2031,$NextExtraWeekYear)
$asOf = [datetime]'2026-11-30'
$lastFiscalEnd = [datetime]'2026-11-01'
$trustPool = [decimal]718.49551401
$trustReserve = [decimal]8.03031284
$trustPrincipalPaid = [decimal]33.97726552
$trustNotesAfterDistribution = [decimal[]]@(105.51902451,203.52,50,253.52,49.41)
$statements = @(
    @{Cash=5180; Securities=153; FSReserve=3202; Payable=14239; Receivables=7149; Inventory=7566; OtherReceivables=2927}
    @{Loans=43573; Pledged=5668; SecuredDebt=5503; Leased=7517; Property=8162; Assets=105568; Liabilities=77313}
    @{ShortDebt=15102; LongDebt=40612; Common=28248; Minority=7}
)

function Assert-Equal([decimal]$actual, [decimal]$expected, [string]$label) {
    if ([math]::Abs($actual - $expected) -gt [decimal]0.0000001) {
        throw "$label check failed. Actual $actual, expected $expected."
    }
}

Assert-Equal ([decimal]::Round(([decimal]100 / [decimal]1.1 / [decimal]1.1),4)) 82.6446 'Known PV'
Assert-Equal $discountRate ([decimal]0.0493 + [decimal]0.0441) 'Cost of equity'

foreach ($year in $filing.Keys) {
    $f = $filing[$year]
    $revenue = [decimal]$f.Sales + $f.Finance + $f.Other
    $op = [decimal]0
    foreach ($amount in $f.Segment) { $op += $amount }
    $common = [decimal]$f.Pretax - $f.Tax + $f.Affiliates - $f.Minority
    Assert-Equal $revenue $reportedTotals[$year][0] "$year revenue"
    Assert-Equal $op $reportedTotals[$year][1] "$year segment operating income"
    Assert-Equal $common $reportedTotals[$year][2] "$year attributable income"
    $wc = -([decimal]$f.SalesReceivable + $f.Inventory + $f.Payable)
    $leaseInv = [decimal]$f.LeaseIn - $f.LeaseOut
    $loanInv = [decimal]$f.LoanIn - $f.LoanOut
    $cashBeforeBorrowing = $common + $f.DA - $f.Capex - $wc - $f.Acquisition - $leaseInv - $loanInv
    "$year revenue=$revenue segmentOP=$op pretax=$($f.Pretax) EBIT proxy=$([decimal]$f.Pretax + $f.GeneralInterest) NI=$common D&A=$($f.DA) capex=$($f.Capex) WC=$wc SBC=$($f.SBC) R&D=$($f.RD) acquisition=$($f.Acquisition) lease investment=$leaseInv loan investment=$loanInv stated-lines pre-borrowing bridge=$cashBeforeBorrowing"
}

$operating, $portfolio, $funding = $statements
$filedDebt = [decimal]($funding.ShortDebt + $funding.LongDebt)
$liquidEquipment = [decimal]($operating.Cash + $operating.Securities)
$minimumEquipment = [decimal]2500
$dividendPaid = [decimal]269.6 * [decimal]1.62
$orchardCash = [decimal]75
$excessEquity = $liquidEquipment - $minimumEquipment - $dividendPaid - $orchardCash
$grossPortfolio = [decimal]($portfolio.Loans + $portfolio.Pledged)
$securedShare = [decimal]$portfolio.SecuredDebt / $grossPortfolio
$capitalAtFiling = $filedDebt + $funding.Common + $funding.Minority - ($liquidEquipment - $minimumEquipment)
$gearing = $filedDebt / $capitalAtFiling

$start = @{
    Debt=$filedDebt; Equity=$funding.Common + $funding.Minority - $excessEquity
    Loans=$grossPortfolio; Leased=[decimal]$portfolio.Leased; PledgedDebt=[decimal]$portfolio.SecuredDebt
    Cash=$minimumEquipment + $operating.FSReserve
    WC=[decimal]($operating.Receivables + $operating.Inventory + $operating.OtherReceivables - $operating.Payable) + $dividendPaid + $operatingLeasePayableProxy
    Plant=[decimal]$portfolio.Property + $openingSoftwareProxy
    Other=[decimal]($portfolio.Assets - $portfolio.Liabilities) + $filedDebt
}
$start.Other -= $excessEquity + $start.Cash + $start.WC + $start.Loans - $start.PledgedDebt + $start.Leased + $start.Plant
Assert-Equal $start.Other 11905 'Opening other asset aggregate from statutory totals'
$capital = $start.Other + $start.Cash + $start.WC + $start.Loans - $start.PledgedDebt + $start.Leased + $start.Plant
Assert-Equal $capital ($start.Debt + $start.Equity) 'Opening capital'
'r={0:P2}, shares={1}, excess={2}, L={3:P8}, filed IC={4}, adjusted IC={5}' -f $discountRate,$shares,$excessEquity,$gearing,$capitalAtFiling,$capital

$historicalCapital = @{}
foreach ($year in $history.Keys) {
    $current = $history[$year]
    $historicalCapital[$year] = [decimal]$current.Debt + $current.Equity - $current.EqLiquid + $minimumEquipment
}
foreach ($year in 2024..2026) {
    $current = $history[[string]$year]
    $previous = $history[[string]($year - 1)]
    $reportedOp = [decimal]$current.Pretax + $current.Interest
    $interestToRemove = ($current.Secured + $previous.Secured) * $securedRate / 2
    $excessInterest = ($current.EqLiquid + $previous.EqLiquid - 2 * $minimumEquipment) * $historicalExcessInterestRate / 2
    $historicNopat = ($reportedOp - $interestToRemove - $excessInterest) * (1 - [decimal]$current.Tax/$current.Pretax)
    $averageCapital = ($historicalCapital[[string]$year] + $historicalCapital[[string]($year-1)]) / 2
    'Historical FY{0} NOPAT={1:F2} average IC={2:F2} ROIC={3:P3}' -f $year,$historicNopat,$averageCapital,($historicNopat/$averageCapital)
}

$fyEnd = @{}
$fyEnd[$asOf.Year] = $lastFiscalEnd
foreach ($year in 2027..2037) {
    $days = 364
    if ($year -in $extraWeekYears) { $days += 7 }
    $fyEnd[$year] = $fyEnd[$year - 1].AddDays($days)
}
$stubLength = @{}
foreach ($year in 2026..2036) {
    $stubLength[$year] = ([datetime]::new($year,11,30) - $fyEnd[$year]).Days
}
'November stub days FY end 2026 through 2036: ' + (($stubLength.GetEnumerator() | Sort-Object Key | ForEach-Object Value) -join '/')

function Build-MidCase([string]$id, [decimal]$rate, [bool]$datedBridge, [bool]$repricePrecision, [string]$variant, [decimal]$contingencyInventory = 0) {
    $scenario = $cases[$id]
    $coeff = @{}
    foreach ($name in $base.Keys) {
        $coeff[$name] = foreach ($p in 0..9) {
            $increment = [decimal]0
            if ($scenario.Adjust.ContainsKey($name)) { $increment = [decimal]$scenario.Adjust[$name][$p] }
            [decimal]$base[$name][$p] + $increment
        }
    }
    $machine = @('P','S','C')
    $core = @{}
    $fiscal = @{}
    $season = @{}
    foreach ($segment in 0..2) {
        $letter = $machine[$segment]
        $core[$letter] = $baseSales[$segment]
        $season[$letter] = @{ Sales=$q1Sales[$segment] / $baseSales[$segment]; Gross=1 - $q1CostOfSales[$segment] / $q1Sales[$segment] }
    }
    foreach ($p in 0..9) {
        $fiscal[$p] = @{}
        $equipment = [decimal]0
        foreach ($letter in $machine) {
            $core[$letter] *= (1 + $coeff["${letter}u"][$p]/100) * (1 + $coeff["${letter}p"][$p]/100)
            $fee = [decimal]0
            $incrementalGross = [decimal]0
            if ($letter -eq 'P') {
                $fee = $core[$letter] * $coeff.PFee[$p]/100
                $incrementalGross = $fee * $ppaFeeGross
            }
            if ($letter -eq 'C') {
                $fee = $core[$letter] * $coeff.CFee[$p]/100
                $incrementalGross = $fee * $cfFeeGross
            }
            $fiscal[$p][$letter] = $core[$letter] + $fee
            $fiscal[$p]["${letter}Gross"] = $core[$letter] * $coeff["${letter}g"][$p]/100 + $incrementalGross
            $equipment += $fiscal[$p][$letter]
        }
        $fiscal[$p].Research = $equipment * $coeff.Rd[$p]/100
        $fiscal[$p].Overhead = $equipment * $coeff.Sga[$p]/100
        $fiscal[$p].Capex = $equipment * $coeff.Cap[$p]/100
        if ($p -eq 0) { $fiscal[$p].Capex += $capexFirst }
        $fiscal[$p].EquipmentDA = $equipment * $coeff.Dna[$p]/100
    }
    $growth = [decimal]$scenario.G
    $fiscal[10] = @{}
    foreach ($name in $fiscal[9].Keys) { $fiscal[10][$name] = $fiscal[9][$name] * (1 + $growth) }

    $last = $start
    $annualPv = [decimal]0
    $discount = [decimal]1
    $maximumImbalance = [decimal]0
    $schedule = foreach ($p in 0..9) {
        $removeDays = 30
        $addDays = 30
        if ($p -eq 0) { $removeDays = 29 }
        $currentLoanWeight = [decimal]0.92
        $nextLoanWeight = [decimal]0.08
        if ($datedBridge) {
            $year = $asOf.Year + $p
            $removeDays = $stubLength[$year]
            $addDays = $stubLength[$year+1]
            $currentLoanWeight = 1 - [decimal]$removeDays / ($fyEnd[$year+1] - $fyEnd[$year]).Days
            $nextLoanWeight = [decimal]$addDays / ($fyEnd[$year+2] - $fyEnd[$year+1]).Days
        }
        $remove = [decimal]$removeDays/91
        $add = [decimal]$addDays/91
        $sales = @{}
        $gross = @{}
        $equipment = [decimal]0
        $equipmentGross = [decimal]0
        foreach ($letter in $machine) {
            $seasonalChange = ($add*$fiscal[$p+1][$letter] - $remove*$fiscal[$p][$letter]) * $season[$letter].Sales
            $sales[$letter] = $fiscal[$p][$letter] + $seasonalChange
            $gross[$letter] = $fiscal[$p]["${letter}Gross"] + $seasonalChange * $season[$letter].Gross
            $equipment += $sales[$letter]
            $equipmentGross += $gross[$letter]
        }
        $opex = @{}
        foreach ($name in @('Research','Overhead','Capex','EquipmentDA')) {
            $quarterShare = $industrialQuarterShare
            if ($name -eq 'Capex') { $quarterShare = $capexQuarterShare }
            $opex[$name] = $fiscal[$p][$name] + ($add*$fiscal[$p+1][$name] - $remove*$fiscal[$p][$name]) * $quarterShare
        }
        $loanNext = $growth
        $leaseNext = $growth
        if ($p -lt 9) {
            $loanNext = $coeff.Loan[$p+1]/100
            $leaseNext = $coeff.Lease[$p+1]/100
        }
        $loan = $last.Loans * (1 + $currentLoanWeight * $coeff.Loan[$p]/100 + $nextLoanWeight * $loanNext)
        $leased = $last.Leased * (1 + $currentLoanWeight * $coeff.Lease[$p]/100 + $nextLoanWeight * $leaseNext)
        $pledge = $loan * $securedShare
        $book = ($loan + $leased + $last.Loans + $last.Leased) / 2
        $fsRevenue = $book * $financeYield
        $miscRevenue = $equipment * $otherSalesRatio + $coeff.Partner[$p]
        $revenue = $equipment + $fsRevenue + $miscRevenue
        $leaseDA = $last.Leased * $leaseDnaRatio
        $credit = $book * $coeff.Loss[$p]/100
        $financialCost = $book * $financeCashExpense
        $securedInterest = $last.PledgedDebt * $securedRate
        $wc = $equipment * $coeff.Wc[$p]/100
        if ($p -eq 0) { $wc += $contingencyInventory }
        $cash = $minimumEquipment*$equipment/$filing.FY26.Sales + [decimal]$operating.FSReserve*($loan+$leased)/($start.Loans+$start.Leased)
        $sbc = $equipment * $sbcRatio
        $eqProfit = $equipmentGross - $opex.Research - $opex.Overhead - $sbc
        $otherProfit = $equipment * ($otherSalesRatio - $corporateCostRatio) + $coeff.Partner[$p] * $partnerFeeGross

        if ($p -eq $preFade - 1) {
            $freeze = @{
                Margin=($eqProfit+$fsRevenue-$financialCost-$credit-$securedInterest-$leaseDA+$otherProfit)/$revenue
                Capex=$opex.Capex/$revenue; EqDA=$opex.EquipmentDA/$revenue; LeaseDA=$leaseDA/$revenue; WC=$wc/$equipment
            }
        }
        if ($variant -eq 'Hold' -and $p -ge $preFade) {
            $opex.Capex = $freeze.Capex * $revenue
            $opex.EquipmentDA = $freeze.EqDA * $revenue
            $leaseDA = $freeze.LeaseDA * $revenue
            $wc = $freeze.WC * $equipment
        }
        $fsEbit = $fsRevenue - $financialCost - $credit - $securedInterest - $leaseDA
        $op = $eqProfit + $fsEbit + $otherProfit
        $fadeBridge = [decimal]0
        if ($variant -eq 'Hold' -and $p -ge $preFade) {
            $fadeBridge = $freeze.Margin * $revenue - $op
            $op += $fadeBridge
            Assert-Equal ($op/$revenue) $freeze.Margin "$id held operating margin"
            Assert-Equal ($opex.Capex/$revenue) $freeze.Capex "$id held capex ratio"
            Assert-Equal (($opex.EquipmentDA+$leaseDA)/$revenue) ($freeze.EqDA+$freeze.LeaseDA) "$id held depreciation ratio"
            Assert-Equal ($wc/$equipment) $freeze.WC "$id held working capital ratio"
        }

        $plant = $last.Plant + $opex.Capex - $opex.EquipmentDA
        $other = $last.Other + [decimal]$pensionCash[$p]
        $work = $cash + $wc - $last.Cash - $last.WC
        $loanInvest = $loan - $pledge - $last.Loans + $last.PledgedDebt
        $leaseInvest = $leased - $last.Leased + $leaseDA
        $additionalInvest = $loanInvest + $leaseInvest + [decimal]$pensionCash[$p]
        $da = $opex.EquipmentDA + $leaseDA
        $invested = $cash + $wc + $loan - $pledge + $leased + $plant + $other
        $netInvest = $invested - $last.Debt - $last.Equity
        Assert-Equal $netInvest ($opex.Capex - $da + $work + $additionalInvest) "$id year $($p+1) net investment"
        $interest = $last.Debt * [decimal]$debtRates[$p]/100
        $pretax = $op - $interest
        $income = $pretax * (1 - $taxRate) + $taxLossBenefit - $economicNci
        $borrow = $netInvest * $gearing
        if ($variant -eq 'NoBorrow') { $borrow = [math]::Min([decimal]0,$borrow) }
        $ownerCash = $income + $da - $opex.Capex - $work - $additionalInvest + $borrow
        Assert-Equal $ownerCash ($income - $netInvest + $borrow) "$id year $($p+1) owner cash"
        $debt = $last.Debt + $borrow
        $equity = $last.Equity + $income - $ownerCash
        $imbalance = [math]::Abs($invested - $debt - $equity)
        $maximumImbalance = [math]::Max($maximumImbalance,$imbalance)
        Assert-Equal $imbalance 0 "$id year $($p+1) balance"
        $discount *= 1 + $rate
        $present = $ownerCash / $discount
        $annualPv += $present
        [pscustomobject]@{
            Period=$p+1; P=$sales.P; S=$sales.S; C=$sales.C; FS=$fsRevenue; OtherRevenue=$miscRevenue
            Revenue=$revenue; Gross=$equipmentGross; Research=$opex.Research; Overhead=$opex.Overhead; SBC=$sbc
            EqOp=$eqProfit; FSOp=$fsEbit; OtherOp=$otherProfit; Fade=$fadeBridge; Op=$op; Tax=$pretax-$income
            Interest=$interest; NI=$income; LeaseDA=$leaseDA; DA=$da; Capex=$opex.Capex; WCInv=$work; OtherInv=$additionalInvest
            IC=$invested; NInv=$netInvest; Borrow=$borrow; Cash=$ownerCash; PV=$present; Debt=$debt; Equity=$equity; WCStock=$wc; Equipment=$equipment
            PMargin=($gross.P/$sales.P)-($opex.Research+$opex.Overhead+$sbc)/$equipment
            SMargin=($gross.S/$sales.S)-($opex.Research+$opex.Overhead+$sbc)/$equipment
            CMargin=($gross.C/$sales.C)-($opex.Research+$opex.Overhead+$sbc)/$equipment
        }
        $last = @{ Debt=$debt; Equity=$equity; Other=$other; Plant=$plant; Cash=$cash; WC=$wc; Loans=$loan; PledgedDebt=$pledge; Leased=$leased }
    }
    $terminalReturn = $rate
    if ($null -ne $scenario.R) { $terminalReturn = [decimal]$scenario.R }
    if ($repricePrecision -and $id -eq 'B') { $terminalReturn = $correctedPrecisionReturn }
    $terminalNopat = $schedule[-1].Op * (1 + $growth) * (1 - $taxRate)
    $terminalExpense = $last.Debt * [decimal]$debtRates[-1]/100
    $terminalIncome = $terminalNopat - $terminalExpense*(1 - $taxRate) - $economicNci
    $terminalInvestment = ($terminalNopat * $growth) / $terminalReturn
    Assert-Equal ($terminalInvestment * $terminalReturn) ($terminalNopat * $growth) "$id terminal reinvestment"
    $terminalBorrow = $terminalInvestment * $gearing
    if ($variant -eq 'NoBorrow') { $terminalBorrow = 0 }
    $terminalOwner = $terminalIncome - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOwner / ($rate - $growth)
    $terminalPv = $terminalValue / $discount
    $equityValue = $annualPv + $terminalPv + $excessEquity
    Assert-Equal $annualPv (($schedule | ForEach-Object PV) | ForEach-Object -Begin {$sum=[decimal]0} -Process {$sum+=$_} -End {$sum}) "$id explicit PV"
    @{
        Value=[math]::Max([decimal]0,$equityValue/$shares); TV=$terminalValue; TVPV=$terminalPv; FullPV=$annualPv; Raw=$equityValue/$shares
        TerminalNopat=$terminalNopat; TerminalInvestment=$terminalInvestment; R=$terminalReturn; G=$growth
        TerminalIncome=$terminalIncome; TerminalBorrow=$terminalBorrow; TerminalCash=$terminalOwner
        Schedule=$schedule; Error=$maximumImbalance; Discount=$discount; FiscalFirst=$fiscal[0]; FiscalSecond=$fiscal[1]
    }
}

if ($LoadDefinitions) { return }

$weightedOriginal = $weightedCalendar = $weightedCorrected = [decimal]0
$probabilityTotal = $distressProbability
$firstAndLast = @{}
foreach ($id in $cases.Keys) {
    $p = [decimal]$cases[$id].Probability
    $probabilityTotal += $p
    $original = Build-MidCase $id $discountRate $false $false 'Base'
    $calendar = Build-MidCase $id $discountRate $true $false 'Base'
    $corrected = Build-MidCase $id $discountRate $true $true 'Base'
    $low = Build-MidCase $id ($discountRate-$sensitivityStep) $true $true 'Base'
    $high = Build-MidCase $id ($discountRate+$sensitivityStep) $true $true 'Base'
    $noBorrow = Build-MidCase $id $discountRate $true $true 'NoBorrow'
    $hold = Build-MidCase $id $discountRate $true $true 'Hold'
    $originalHold = Build-MidCase $id $discountRate $false $false 'Hold'
    $weightedOriginal += $p * $original.Value
    $weightedCalendar += $p * $calendar.Value
    $weightedCorrected += $p * $corrected.Value

    $first = $corrected.Schedule[0]
    $fifth = $corrected.Schedule[4]
    $sixth = $corrected.Schedule[5]
    $ninth = $corrected.Schedule[8]
    $tenth = $corrected.Schedule[9]
    $incrementalMargin = ($tenth.Op - $first.Op) / ($tenth.Revenue - $first.Revenue)
    $incrementalReturn = ($tenth.Op - $first.Op) * (1-$taxRate) / ($tenth.IC - $first.IC)
    $firstAndLast[$id] = @($first,$tenth)
    '--- {0} p={1:F2} unadjusted={2:F9} after calendar={3:F9} corrected={4:F9} errors={5} ---' -f $id,$p,$original.Value,$calendar.Value,$corrected.Value,$corrected.Error
    'Sens original held={0:F5}; corrected low/high/no/held={1:F5}/{2:F5}/{3:F5}/{4:F5}' -f $originalHold.Value,$low.Value,$high.Value,$noBorrow.Value,$hold.Value
    'P1 PPA/SAT/CF={0:F1}/{1:F1}/{2:F1}; margins={3:P2}/{4:P2}/{5:P2}; NI/owner cash={6:F2}/{7:F2}; FY27/FY28 PPA={8:F1}/{9:F1}' -f $first.P,$first.S,$first.C,$first.PMargin,$first.SMargin,$first.CMargin,$first.NI,$first.Cash,$corrected.FiscalFirst.P,$corrected.FiscalSecond.P
    'P5 margin/capex/DA/WC ratios={0:P3}/{1:P3}/{2:P3}/{3:P3}; P10 margin/revenue growth={4:P3}/{5:P3}; added EBIT/revenue={6:P3}; added NOPAT/IC={7:P3}' -f ($fifth.Op/$fifth.Revenue),($fifth.Capex/$fifth.Revenue),($fifth.DA/$fifth.Revenue),($fifth.WCStock/$fifth.Equipment),($tenth.Op/$tenth.Revenue),($tenth.Revenue/$ninth.Revenue-1),$incrementalMargin,$incrementalReturn
    'g={0:P2} R={1:P2} P11 NOPAT/NI/net investment/new debt/owner cash/TV={2:F2}/{3:F2}/{4:F2}/{5:F2}/{6:F2}/{7:F2}; discount divisor={8:F12}; P1-10 PV={9:F2}; TV PV={10:F2}' -f $corrected.G,$corrected.R,$corrected.TerminalNopat,$corrected.TerminalIncome,$corrected.TerminalInvestment,$corrected.TerminalBorrow,$corrected.TerminalCash,$corrected.TV,$corrected.Discount,$corrected.FullPV,$corrected.TVPV
    $fsTaxedProxy = ($first.FSOp - [decimal]46399*[decimal]0.0475) * (1 - $taxRate)
    'P1 FS after estimated allocable interest and tax={0:F2}; P10 net investment and consolidated EBIT {1:F2}/{2:F2}; P6-10 added NOPAT/IC={3:P2}' -f $fsTaxedProxy,$tenth.NInv,$tenth.Op,(($tenth.Op-$sixth.Op)*(1-$taxRate)/($tenth.IC-$sixth.IC))
    $peakBorrow = ($corrected.Schedule | Sort-Object Borrow -Descending | Select-Object -First 1).Borrow
    $troughCash = ($corrected.Schedule | Sort-Object Cash | Select-Object -First 1).Cash
    'Peak borrowing {0:F2}; trough owner cash {1:F2}; terminal PV share of equity {2:P2}' -f $peakBorrow,$troughCash,($corrected.TVPV/($corrected.Value*$shares))
    'Annual owner cash: ' + (($corrected.Schedule | ForEach-Object { '{0:F2}' -f $_.Cash }) -join '/')
    if ($Annual) {
        $columns = @('Period','Revenue','Op','NI','DA','Capex','WCInv','OtherInv','NInv','Borrow','Cash','PV','IC','Debt','Equity')
        $columns -join ' | '
        foreach ($row in $corrected.Schedule) {
            ($columns | ForEach-Object { if ($_ -eq 'Period') { $row.Period } else { '{0:F2}' -f $row.$_ } }) -join ' | '
        }
    }
}
foreach ($id in @('B','C','D','E')) {
    $relativeRevenue = $firstAndLast[$id][1].Revenue - $firstAndLast.A[1].Revenue
    $relativeEbit = $firstAndLast[$id][1].Op - $firstAndLast.A[1].Op
    'P10 vs A {0} incremental revenue={1:F2}; EBIT={2:F2}; per added/lost sales dollar={3:P2}' -f $id,$relativeRevenue,$relativeEbit,($relativeEbit/$relativeRevenue)
}

# Liquidation pool independently bucketed, including distinct disclosed pledged assets.
$recoveryBase = [decimal]8535 - $dividendPaid - $orchardCash
$recoveryBase += [decimal]10076 * [decimal]0.70 + [decimal]43573 * [decimal]0.68
$stressedPledged = [decimal]5668 * [decimal]0.80
$recoveryBase += $stressedPledged + [decimal]7517 * [decimal]0.65 + [decimal]7566 * [decimal]0.55
$recoveryBase += [decimal]8162 * [decimal]0.45 + ([decimal]5282 + $orchardCash) * [decimal]0.05 + [decimal]3310 * [decimal]0.35
$claims = [decimal]77313 - $dividendPaid + $distressAdministration + $funding.Minority
$residual = $recoveryBase - $claims
$maximumClaimRelief = [decimal]$portfolio.SecuredDebt + [decimal]220 * [decimal]0.65
$trustNotesAtCutoff = $trustPrincipalPaid
foreach ($note in $trustNotesAfterDistribution) { $trustNotesAtCutoff += $note }
$trustClaimRelief = [math]::Max([decimal]0,($trustNotesAtCutoff - [decimal]0.8*$trustPool - $trustReserve))
$reserveIncrease = [decimal]0.65*$trustReserve # Formerly included at 35% in other assets.
$partialRecourseResidual = $residual + $trustClaimRelief + $reserveIncrease
$commonRecovery = [math]::Max([decimal]0,$partialRecourseResidual/$shares)
Assert-Equal ([math]::Max([decimal]0,($residual + $maximumClaimRelief)/$shares)) $commonRecovery 'Limited recourse recovery'
Assert-Equal $probabilityTotal 1 'Outcome weights'
$weightedOriginal += $distressProbability * $commonRecovery
$weightedCalendar += $distressProbability * $commonRecovery
$weightedCorrected += $distressProbability * $commonRecovery
'F recovery assets={0:F2} claims including admin and minority={1:F2} residual={2:F2} extreme claim and reserve relief={3:F2} common floor={4:F2}' -f $recoveryBase,$claims,$residual,$maximumClaimRelief,$commonRecovery
'F 2026-B trust notes={0:F2}, isolated claim relief={1:F2}, reserve recovery increase={2:F2}, corrected residual={3:F2}, corrected raw share={4:F4}' -f $trustNotesAtCutoff,$trustClaimRelief,$reserveIncrease,$partialRecourseResidual,($partialRecourseResidual/$shares)
'Probability total={0}; weighted original={1:F9}; calendar only={2:F9}; corrected={3:F9}; calendar delta={4:+0.000000000;-0.000000000}; precision delta={5:+0.000000000;-0.000000000}' -f $probabilityTotal,$weightedOriginal,$weightedCalendar,$weightedCorrected,($weightedCalendar-$weightedOriginal),($weightedCorrected-$weightedCalendar)
