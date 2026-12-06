param([switch]$Annual)

# USD billions. Sources: Walmart FY26 10-K, income and cash-flow statements and Notes 3 and 11.
# Walmart Q3 FY27 10-Q, opening cover, statements and Notes 2, 3, 4 and 6.
# Each series is FY24/FY25/FY26/9M FY26/9M FY27. WC components are filed cash-flow signs.
$historical = [ordered]@{
    Revenue=648.125d,680.985d,713.163d,522.507d,554.523d
    Sales=642.637d,674.538d,706.413d,517.500d,548.541d
    CostOfSales=490.142d,511.753d,535.395d,391.780d,412.865d
    SGandA=130.971d,139.884d,147.943d,109.610d,117.012d
    ConsolidatedNI=16.270d,20.157d,22.270d,17.878d,17.114d
    CommonNI=15.511d,19.436d,21.893d,17.656d,16.641d
    DA=11.853d,12.973d,14.203d,10.462d,11.763d
    Capex=20.606d,23.783d,26.642d,18.627d,22.621d
    Receivables=-0.797d,-1.106d,-1.136d,-2.128d,-1.749d
    Inventory=2.017d,-2.755d,-1.443d,-8.221d,-11.898d
    Payables=2.515d,3.228d,1.611d,7.277d,8.842d
    Accruals=-1.324d,0.379d,1.607d,0.894d,1.179d
    AccruedTaxes=-0.468d,0.435d,0.113d,0.127d,-0.283d
    Acquisitions=0.009d,1.896d,0.053d,0.044d,0.998d
    OtherInvesting=0.922d,0.212d,0.688d,1.227d,0.308d
    MinorityStakesPurchased=3.462d,0d,0d,0d,0d
    CashFromOperations=35.726d,36.443d,41.565d,27.452d,29.436d
    GrossDebtInterest=2.259d,2.249d,2.318d,1.733d,1.359d
    FinanceLeaseInterest=0.424d,0.479d,0.481d,0.357d,0.377d
}
$segmentHistory = [ordered]@{
    US = @{ Revenue=485.599d,355.702d,369.954d; NetSales=482.975d,353.752d,367.327d }
    Intl = @{ Revenue=131.988d,95.647d,107.490d; NetSales=130.423d,94.496d,106.184d }
    Sam = @{ Revenue=95.540d,71.141d,77.016d; NetSales=93.015d,69.252d,75.030d }
    Corp = @{ Revenue=0.036d,0.017d,0.063d; NetSales=0d,0d,0d }
}
[decimal[]]$annualSBC = 2.093d,2.769d,3.603d
[decimal]$phonePeIncrementalExpense = 0.722d
[decimal]$treasury = 0.0493d
[decimal]$erp = 0.0441d
[decimal]$sharesBasic = 7.918469898d
[decimal]$shareDilution = 0.021d
# January separately reported fair value, used as the October proxy for former-business claims.
[decimal]$legacyIndemnity = .700d

$balance = @{
    Cash=13.432d; Receivables=12.769d; Inventory=70.630d; Prepaid=4.611d
    Property=146.694d; FinanceROU=6.177d; OperatingROU=16.001d; Goodwill=29.027d; OtherAssets=12.274d
    LevelOne=0.692d; LevelTwo=2.542d; LevelThree=1.252d
    Payables=71.410d; Accrued=32.550d; TaxPayable=0.487d; Dividend=1.984d
    ShortDebt=12.277d; CurrentDebt=3.221d; NoncurrentDebt=41.962d; FinanceCurrent=0.893d; FinanceLong=5.939d
    LeaseCurrent=1.734d; LeaseLong=15.126d; OtherLiabilities=17.271d
    InterestHedge=0.465d; CurrencyHedge=0.917d
    Parent=100.223d; Minority=6.245d; RedeemableMinority=0.293d
    ReportedAssets=311.615d; TransferLimited=6d; OperatingDomestic=5d
}
# Forecast assumptions transcribed from the Model memo. All rates here are percentages.
$holiday = @{
    NovemberShare=0.35d; GrossRate=25d; EBITGrowth=5d; CapexFullYear=4d; DA=4.150d
    Growth=@{US=4.7d; Intl=6.6d; Sam=4.2d; Corp=0d}
}
$drivers = @{
   US = @( (2.0d,2.0d,1.9d,1.9d), (2.6d,2.2d,1.6d,1.25d) )
   Intl = @( (2.3d,2.2d,2.0d,1.95d), (4d,3.3d,2.3d,1.5d) )
   Sam = @( (1.7d,1.8d,1.8d,1.8d), (3.9d,3.1d,2.3d,1.65d) )
}
$scenarios = [ordered]@{
    A=@{ Probability=.50d; Growth=3d; Return=13d; CorrectedReturn=13d; Interest=4.7d; Tax=24d; SBC=.40d
         Stub=4.8d,6.8d,5.8d,25.40d,21.00d,4.10d,2.10d
         US=0d,0d,0d,0d; Intl=0d,0d,0d,0d; Sam=0d,0d,0d,0d
         Gross=25.48d,25.65d,25.68d,25.63d; Expense=21d,20.99d,21.01d,21.03d
         Capex=4.05d,3.93d,3.44d,3.05d; DA=2.12d,2.22d,2.27d,2.23d
         WC=-2d,-2d,-2.05d,-2.08d,-2.1d; Other=.10d,.10d,.10d,.10d,.10d }
    B=@{ Probability=.20d; Growth=3.35d; Return=16d; CorrectedReturn=13d; Interest=4.7d; Tax=24d; SBC=.45d
         Stub=5.5d,7.5d,6.0d,25.47d,21.00d,4.25d,2.12d
         US=.8d,1.35d,1.10d,.65d; Intl=.50d,.80d,.65d,.40d; Sam=.20d,.35d,.25d,.15d
         Gross=25.65d,26.15d,26.55d,26.62d; Expense=21.06d,21.03d,20.99d,21.02d
         Capex=4.30d,4.35d,3.72d,3.13d; DA=2.15d,2.28d,2.34d,2.31d
         WC=-2.05d,-2.05d,-2.15d,-2.30d,-2.35d; Other=.18d,.18d,.18d,.15d,.12d }
    C=@{ Probability=.10d; Growth=3.2d; Return=14d; CorrectedReturn=13d; Interest=4.7d; Tax=24d; SBC=.40d
         Stub=5.3d,6.8d,7.7d,25.43d,21.03d,4.20d,2.11d
         US=.35d,.65d,.65d,.35d; Intl=0d,.15d,.12d,.05d; Sam=1.80d,2.50d,1.70d,.80d
         Gross=25.54d,25.85d,26.03d,26.02d; Expense=21.06d,21.03d,21.04d,21.02d
         Capex=4.23d,4.19d,3.60d,3.15d; DA=2.14d,2.23d,2.31d,2.28d
         WC=-2.06d,-2.06d,-2.20d,-2.35d,-2.40d; Other=.10d,.10d,.11d,.10d,.10d }
    D=@{ Probability=.15d; Growth=2.6d; Return=11.5d; CorrectedReturn=11.5d; Interest=4.9d; Tax=24d; SBC=.40d
         Stub=4.1d,6.5d,4.9d,25.36d,21.05d,4.23d,2.12d
         US=-.65d,-1.55d,-1.05d,-.65d; Intl=-.45d,-.65d,-.45d,-.30d; Sam=-.70d,-1.05d,-.80d,-.45d
         Gross=25.26d,25.00d,24.95d,24.90d; Expense=21.12d,21.20d,21.17d,21.20d
         Capex=4.22d,3.75d,3.03d,2.69d; DA=2.15d,2.24d,2.18d,2.10d
         WC=-1.96d,-1.96d,-1.65d,-1.75d,-1.80d; Other=.09d,.09d,.08d,.07d,.06d }
    E=@{ Probability=.04d; Growth=2.4d; Return=11d; CorrectedReturn=11d; Interest=5.05d; Tax=24.5d; SBC=.40d
         Stub=4.5d,6.0d,5.6d,25.39d,21.02d,4.05d,2.10d
         US=-.40d,-2.20d,-1.45d,-.90d; Intl=-.70d,-1.30d,-.95d,-.55d; Sam=-.45d,-1.45d,-1d,-.65d
         Gross=25.14d,24.20d,24.28d,24.25d; Expense=21.10d,21.15d,21.01d,21.00d
         Capex=3.95d,3.50d,2.95d,2.57d; DA=2.12d,2.16d,2.13d,2.07d
         WC=-1.95d,-1.95d,-1d,-1.12d,-1.15d; Other=.09d,.09d,.08d,.07d,.06d }
}
[decimal]$stubTax = .235d
[decimal]$stubInterest = .047d
[decimal]$minorityRate = .0045d
$fadeStart = 4
$failure = @{Probability=.01d; RecoveryYear=3; Receivables=.8d; Inventory=.7d; Fixed=.50d; Investments=.80d;
    OperatingLeaseClaims=.25d; OtherOperatingClaims=.50d; Costs=3d}

# Target Q3 10-Q, MD&A After-Tax Return on Invested Capital, Note 3.
$target = @{NOPAT=5.361d; AverageIC=32.527d; TaxRate=.231d; Refund=1.300d; PriorNOPAT=4.230d; PriorAverageIC=31.451d}
# Costco FY26 10-K, effective tax rate and consolidated financial statements.
$costco = @{EBIT=11.685d; TaxRate=.247d; CurrentGrossCapital=41.965d; PriorGrossCapital=34.952d}
$ErrorActionPreference = 'Stop'
[decimal]$known = 1d
foreach ($i in 1..2) { $known *= 1.10d }
if (121d / $known -ne 100d) { throw 'Known decimal test failed.' }

$ttm = @{}
foreach ($item in $historical.Keys) {
    $x = $historical[$item]
    $ttm[$item] = $x[2] - $x[3] + $x[4]
}
$ttm.EBIT = $ttm.Revenue - $ttm.CostOfSales - $ttm.SGandA
$ttm.OperatingWC = -($ttm.Receivables + $ttm.Inventory + $ttm.Payables + $ttm.Accruals)
$ttm.CFOlessCapex = $ttm.CashFromOperations - $ttm.Capex
$ttm.EBITHistoricalCoverage = $ttm.EBIT / ($ttm.GrossDebtInterest + $ttm.FinanceLeaseInterest)

[decimal]$rate = $treasury + $erp
[decimal]$shares = $sharesBasic + $shareDilution
[decimal]$investments = $balance.LevelOne + $balance.LevelTwo + $balance.LevelThree
[decimal]$initialCash = $balance.TransferLimited + $balance.OperatingDomestic
[decimal]$excess = $balance.Cash + $investments - $initialCash
[decimal]$initialFixed = $balance.Property + $balance.FinanceROU
[decimal]$initialCurrentAssets = $balance.Receivables + $balance.Inventory + $balance.Prepaid
[decimal]$initialWC = $initialCurrentAssets - $balance.Payables - $balance.Accrued
[decimal]$initialOtherAssets = $balance.Goodwill + $balance.OtherAssets - $investments
[decimal]$lease = $balance.LeaseCurrent + $balance.LeaseLong
[decimal]$hedges = $balance.InterestHedge + $balance.CurrencyHedge
[decimal]$operatingLiabilitiesExWC = $lease + $balance.OtherLiabilities - $hedges + $balance.TaxPayable
[decimal]$debt = $balance.ShortDebt + $balance.CurrentDebt + $balance.NoncurrentDebt + $balance.FinanceCurrent + $balance.FinanceLong
[decimal]$initialAssets = $initialCash + $initialFixed + $initialCurrentAssets + $balance.OperatingROU + $initialOtherAssets
[decimal]$invested = $initialAssets - $balance.Payables - $balance.Accrued - $operatingLiabilitiesExWC
[decimal]$L = $debt / $invested
[decimal]$adjustedL = $debt / ($invested + $legacyIndemnity)
[decimal]$minorityCapital = $balance.Minority + $balance.RedeemableMinority
[decimal]$parentCapital = $balance.Parent + $balance.Dividend - $excess
if ($initialAssets + $excess -ne $balance.ReportedAssets -or
    $invested -ne $debt + $hedges + $minorityCapital + $parentCapital) { throw 'Opening reconstruction failed.' }

$segmentQ4 = @{}
[decimal]$q4Revenue = 0d
[decimal]$q4Sales = 0d
foreach ($name in $segmentHistory.Keys) {
    $actual = $segmentHistory[$name]
    [decimal]$mult = 1d + $holiday.Growth[$name] / 100d
    [decimal]$amount = ($actual.Revenue[0] - $actual.Revenue[1]) * $mult
    $segmentQ4[$name] = $amount
    $q4Revenue += $amount
    $q4Sales += ($actual.NetSales[0] - $actual.NetSales[1]) * $mult
}
[decimal]$q4Ebit = ($ttm.EBIT - ($historical.Revenue[4]-$historical.CostOfSales[4]-$historical.SGandA[4])) *
    (1d + $holiday.EBITGrowth / 100d)
[decimal]$q4Gross = $q4Revenue * $holiday.GrossRate / 100d
[decimal]$q4Capex = (($historical.Sales[4] + $q4Sales) * $holiday.CapexFullYear / 100d) - $historical.Capex[4]
[decimal]$remaining = 1d - $holiday.NovemberShare
[decimal]$q3Ebit = 7.770d
[decimal]$q3Revenue = 188.835d

function Expand-Path {
    param([decimal[]]$Points)
    $starts = 2,4,7
    $ends = 4,7,10
    for ($index=0; $index -lt $starts.Count; $index++) {
        $start = $starts[$index]
        $end = $ends[$index]
        for ($p=$start; $p -lt $end; $p++) {
            $Points[$index] + ($Points[$index+1]-$Points[$index]) * [decimal]($p-$start) / ($end-$start)
        }
    }
    $Points[-1]
}

function Calculate-Scenario {
    param($Spec,[decimal]$Discount,[decimal]$DebtShare,[decimal]$TerminalReturn,[switch]$HoldRatios,[decimal]$LegacyClaim=0d)
    $revenueBySegment = @{}
    [decimal]$nextStub = 0d
    [decimal]$nineMonths = 0d
    [decimal]$november = 0d
    $sequence = 'US','Intl','Sam','Corp'
    foreach ($index in 0..3) {
        $name = $sequence[$index]
        [decimal]$countGrowth = 1d
        if ($index -lt 3) { $countGrowth += $Spec.Stub[$index] / 100d }
        [decimal]$nine = $segmentHistory[$name].Revenue[2] * $countGrowth
        [decimal]$nov = $segmentQ4[$name] * $holiday.NovemberShare * $countGrowth
        $nineMonths += $nine
        $november += $nov
        $revenueBySegment[$name] = $segmentQ4[$name] * $remaining + $nine + $nov
        $nextStub += $nine + $nov
    }
    $series = @{}
    foreach ($field in 'Gross','Expense','Capex','DA','WC','Other') {
        $values = $Spec[$field]
        if ($field -in 'WC','Other') { $values = $values[1..4] }
        $series[$field] = @(Expand-Path $values)
    }
    $segmentGrowth = @{}
    foreach ($name in 'US','Intl','Sam') {
        [decimal[]]$growthPoints = foreach ($j in 0..3) {
            $drivers[$name][0][$j] + $drivers[$name][1][$j] + $Spec[$name][$j]
        }
        $segmentGrowth[$name] = @(Expand-Path $growthPoints)
    }
    [decimal]$debtBalance = $debt
    [decimal]$parentBook = $parentCapital + $LegacyClaim
    [decimal]$openingOperatingLiabilities = $operatingLiabilitiesExWC - $LegacyClaim
    if ($initialAssets - $balance.Payables - $balance.Accrued - $openingOperatingLiabilities -ne
        $debt + $hedges + $minorityCapital + $parentBook) { throw 'Adjusted opening balance failed.' }
    [decimal]$fixedCapital = $initialFixed
    [decimal]$otherOperatingAssets = $initialOtherAssets
    [decimal]$priorWorkingCapital = $initialWC
    [decimal]$priorCash = $initialCash
    [decimal]$previousRevenue = 0d
    [decimal]$discountFactor = 1d
    [decimal]$pvFlows = 0d
    $rows = foreach ($year in 1..10) {
        $discountFactor /= 1d + $Discount
        if ($year -gt 1) {
            foreach ($name in 'US','Intl','Sam') {
                $revenueBySegment[$name] *= 1d + $segmentGrowth[$name][$year-2]/100d
            }
        }
        [decimal]$total = 0d
        foreach ($name in $sequence) { $total += $revenueBySegment[$name] }
        if ($year -eq 1) {
            [decimal]$gross = $q4Gross*$remaining + $nextStub*$Spec.Stub[3]/100d
            [decimal]$operatingExpenses = ($q4Gross-$q4Ebit)*$remaining + $nextStub*$Spec.Stub[4]/100d
            [decimal]$capex = $q4Capex*$remaining + $nextStub*$Spec.Stub[5]/100d
            [decimal]$da = $holiday.DA*$remaining + $nextStub*$Spec.Stub[6]/100d
            [decimal]$workingRatio = $Spec.WC[0]/100d
            [decimal]$assetRate = $Spec.Other[0]/100d
            [decimal]$interestRate = $stubInterest
            [decimal]$taxRate = $stubTax
        } else {
            $ratioYear = $year
            if ($HoldRatios -and $year -gt $fadeStart) { $ratioYear = $fadeStart }
            $k = $ratioYear - 2
            [decimal]$gross = $total*$series.Gross[$k]/100d
            [decimal]$operatingExpenses = $total*$series.Expense[$k]/100d
            [decimal]$capex = $total*$series.Capex[$k]/100d
            [decimal]$da = $total*$series.DA[$k]/100d
            [decimal]$workingRatio = $series.WC[$k]/100d
            [decimal]$assetRate = $series.Other[$year-2]/100d
            [decimal]$interestRate = $Spec.Interest/100d
            [decimal]$taxRate = $Spec.Tax/100d
        }
        [decimal]$ebit = $gross - $operatingExpenses
        [decimal]$interest = $debtBalance*$interestRate
        [decimal]$nci = $revenueBySegment.Intl*$minorityRate
        [decimal]$tax = ($ebit-$interest)*$taxRate
        [decimal]$earnings = $ebit-$interest-$tax-$nci
        [decimal]$cash = $balance.TransferLimited + $balance.OperatingDomestic*$total/$ttm.Revenue
        [decimal]$nwc = $total*$workingRatio
        [decimal]$cashAdd = $cash-$priorCash
        [decimal]$otherAdd = $total*$assetRate
        [decimal]$wcAdd = $nwc-$priorWorkingCapital
        [decimal]$netInvestment = $capex-$da+$wcAdd+$otherAdd+$cashAdd
        [decimal]$borrowing = $netInvestment*$DebtShare
        [decimal]$flow = $earnings+$da-$capex-$wcAdd-$otherAdd-$cashAdd+$borrowing
        if ([math]::Abs([decimal]($flow-($earnings-(1d-$DebtShare)*$netInvestment))) -gt .000000001d) {
            throw "Owner cash flow does not reconcile in $year."
        }

        $debtBalance += $borrowing
        $parentBook += $earnings-$flow
        $fixedCapital += $capex-$da
        $otherOperatingAssets += $otherAdd
        $priorCash = $cash
        $priorWorkingCapital = $nwc
        $pvFlows += $flow*$discountFactor
        [decimal]$currentAssets = $initialCurrentAssets*$total/$ttm.Revenue
        [decimal]$leaseAsset = $balance.OperatingROU*$total/$ttm.Revenue
        [decimal]$opLiabilities = $currentAssets-$nwc+$openingOperatingLiabilities+$leaseAsset-$balance.OperatingROU
        [decimal]$assetTotal = $currentAssets+$leaseAsset+$cash+$fixedCapital+$otherOperatingAssets
        [decimal]$claimTotal = $opLiabilities+$debtBalance+$parentBook+$minorityCapital+$hedges
        [decimal]$error = [math]::Abs([decimal]($assetTotal-$claimTotal))
        if ($error -gt .000000001d) { throw "Balance failed in $year at $Discount." }
        [decimal]$growth = 0d
        if ($year -gt 1) { $growth = $total/$previousRevenue-1d }
        $previousRevenue = $total
        [pscustomobject]@{ P=$year; Revenue=$total; Growth=$growth; EBIT=$ebit; Tax=$tax; NCI=$nci; Interest=$interest; NI=$earnings
            Gross=$gross; Expense=$operatingExpenses; SBC=$total*$Spec.SBC/100d
            Capex=$capex; DA=$da; WC=$wcAdd; Other=$otherAdd+$cashAdd; Borrow=$borrowing; Flow=$flow
            WCLevel=$nwc; Assets=$assetTotal; Claims=$claimTotal; Debt=$debtBalance; Parent=$parentBook; Discount=$discountFactor }
    }
    $last = $rows[-1]
    [decimal]$g = $Spec.Growth/100d
    [decimal]$sustainableEBIT = $last.EBIT*(1d+$g)
    [decimal]$terminalNOPAT = $sustainableEBIT*(1d-$taxRate)
    [decimal]$terminalInterest = $debtBalance*$interestRate
    [decimal]$terminalNI = $terminalNOPAT-$terminalInterest*(1d-$taxRate)-$last.NCI*(1d+$g)
    [decimal]$terminalReinvestment = $terminalNOPAT*$g/($TerminalReturn/100d)
    [decimal]$terminalFlow = $terminalNI-$terminalReinvestment+$terminalReinvestment*$DebtShare
    [decimal]$terminal = $terminalFlow/($Discount-$g)
    [decimal]$pvTerminal = $terminal*$discountFactor
    [decimal]$impliedCapex = $terminalReinvestment + $last.DA*(1d+$g) - $nwc*$g -
        $otherAdd*(1d+$g) - ($cash-$balance.TransferLimited)*$g
    [decimal]$unfloored = ($pvFlows+$pvTerminal+$excess-$LegacyClaim)/$shares
    [pscustomobject]@{ Rows=$rows; Q4Remain=$q4Revenue*$remaining; NineMonths=$nineMonths; Nov=$november
        Corp=$revenueBySegment.Corp; NOPAT=$terminalNOPAT; TerminalNI=$terminalNI; Reinvest=$terminalReinvestment
        ReinvestmentShare=$g/($TerminalReturn/100d); TerminalBorrow=$terminalReinvestment*$DebtShare
        ImpliedCapexRate=$impliedCapex/($last.Revenue*(1d+$g)); TerminalFlow=$terminalFlow
        Terminal=$terminal; PVTerminal=$pvTerminal; PVFlow=$pvFlows; Raw=$unfloored; Value=[math]::Max($unfloored,0d) }
}

'Decimal test 121 discounted at 10% over two years = 100.'
'Trailing baseline, USD bn:'
foreach ($name in $ttm.Keys | Sort-Object) { '{0,-24} {1:F6}' -f $name,$ttm[$name] }
'Trailing WC including taxes {0:F3}; FY24/25/26 SBC {1}; FY26 SBC ex PhonePe {2:F3}' -f
    ($ttm.OperatingWC-$ttm.AccruedTaxes),($annualSBC -join '/'),($annualSBC[2]-$phonePeIncrementalExpense)
'r {0:P4}; shares {1}; excess {2}; debt {3}; operating capital {4}; L {5:P8}; opening parent book {6}' -f
    $rate,$shares,$excess,$debt,$invested,$L,$parentCapital
'Legacy claim {0}; net excess {1}; debt {2}; adjusted capital {3}; adjusted L {4:P8}; adjusted parent book {5}' -f
    $legacyIndemnity,($excess-$legacyIndemnity),$debt,($invested+$legacyIndemnity),$adjustedL,($parentCapital+$legacyIndemnity)
'FY27 Q4 sales {0:F6}, revenue {1:F6}, EBIT {2:F6}, capex {3:F6}; actual Q3 EBIT margin {4:P4}' -f
    $q4Sales,$q4Revenue,$q4Ebit,$q4Capex,($q3Ebit/$q3Revenue)
'Target reported {0:P4}, prior {1:P4}, after only gross refund normalization {2:P4}; Costco proxy {3:P4}' -f
    ($target.NOPAT/$target.AverageIC),($target.PriorNOPAT/$target.PriorAverageIC),
    (($target.NOPAT-$target.Refund*(1d-$target.TaxRate))/$target.AverageIC),
    ($costco.EBIT*(1d-$costco.TaxRate)/(($costco.CurrentGrossCapital+$costco.PriorGrossCapital)/2d))

[decimal]$rawWeighted = 0d
[decimal]$moatWeighted = 0d
[decimal]$newWeighted = 0d
[decimal]$probabilityTotal = $failure.Probability
$rank = @{}
foreach ($id in $scenarios.Keys) {
    $case = $scenarios[$id]
    $prior = Calculate-Scenario $case $rate $L $case.Return
    $moatOnly = Calculate-Scenario $case $rate $L $case.CorrectedReturn
    $corrected = Calculate-Scenario $case $rate $adjustedL $case.CorrectedReturn -LegacyClaim $legacyIndemnity
    $low = Calculate-Scenario $case ($rate-.01d) $adjustedL $case.CorrectedReturn -LegacyClaim $legacyIndemnity
    $high = Calculate-Scenario $case ($rate+.01d) $adjustedL $case.CorrectedReturn -LegacyClaim $legacyIndemnity
    $noDebt = Calculate-Scenario $case $rate 0d $case.CorrectedReturn -LegacyClaim $legacyIndemnity
    $held = Calculate-Scenario $case $rate $adjustedL $case.CorrectedReturn -HoldRatios -LegacyClaim $legacyIndemnity
    $oldHeld = Calculate-Scenario $case $rate $L $case.Return -HoldRatios
    $probabilityTotal += $case.Probability
    $rawWeighted += $case.Probability*$prior.Value
    $moatWeighted += $case.Probability*$moatOnly.Value
    $newWeighted += $case.Probability*$corrected.Value
    $rank[$id] = $prior
    '{0}: before {1:F6}; after {2:F6}; weighted delta {3:F8}; corrected rate-/rate+/no debt/hold {4:F6}/{5:F6}/{6:F6}/{7:F6}; old hold {8:F6}' -f
        $id,$prior.Value,$corrected.Value,($case.Probability*($corrected.Value-$prior.Value)),
        $low.Value,$high.Value,$noDebt.Value,$held.Value,$oldHeld.Value
    '  Moat-only value {0:F6}; weighted moat effect {1:F9}; weighted legacy effect {2:F9}; corrected P1 cash {3:F6}; corrected PV explicit {4:F6}; min annual flow {5:F6}; max annual net borrowing {6:F6}' -f
        $moatOnly.Value,($case.Probability*($moatOnly.Value-$prior.Value)),($case.Probability*($corrected.Value-$moatOnly.Value)),
        $corrected.Rows[0].Flow,$corrected.PVFlow,($corrected.Rows.Flow | Measure-Object -Minimum).Minimum,
        ($corrected.Rows.Borrow | Measure-Object -Maximum).Maximum
    '  P1 receipts {0:F6}/{1:F6}/{2:F6}, revenue {3:F6}, EBIT {4:F6}, capex {5:F6}, cash {6:F6}; corporate {7:F6}; P10 revenue {8:F6}, EBIT {9:F6}, growth {10:P4}' -f
        $prior.Q4Remain,$prior.NineMonths,$prior.Nov,$prior.Rows[0].Revenue,$prior.Rows[0].EBIT,$prior.Rows[0].Capex,
        $prior.Rows[0].Flow,$prior.Corp,$prior.Rows[-1].Revenue,$prior.Rows[-1].EBIT,$prior.Rows[-1].Growth
    '  P11 NOPAT {0:F6}; NI {1:F6}; investment {2:F6}->{3:F6}; cash {4:F6}->{5:F6}; PV explicit {6:F6}; TV {7:F6}->{8:F6}; PV terminal {9:F6}->{10:F6}; implied capex {11:P4}->{12:P4}' -f
        $prior.NOPAT,$prior.TerminalNI,$prior.Reinvest,$corrected.Reinvest,$prior.TerminalFlow,$corrected.TerminalFlow,$prior.PVFlow,
        $prior.Terminal,$corrected.Terminal,$prior.PVTerminal,$corrected.PVTerminal,$prior.ImpliedCapexRate,$corrected.ImpliedCapexRate
    '  Corrected P11 net income {0:F6}; borrowing {1:F6}; reinvestment share {2:P4}; P10 factor {3:F9}; P1/P4/P10 working capital {4:F6}/{5:F6}/{6:F6}' -f
        $corrected.TerminalNI,$corrected.TerminalBorrow,$corrected.ReinvestmentShare,$corrected.Rows[-1].Discount,
        $corrected.Rows[0].WCLevel,$corrected.Rows[3].WCLevel,$corrected.Rows[-1].WCLevel
    if ($Annual) { $corrected.Rows | Format-Table P,Revenue,EBIT,NI,Capex,DA,WC,Other,Borrow,Flow,Assets,Claims -AutoSize }
}
if ($probabilityTotal -ne 1d) { throw 'Probability test failed.' }
[decimal]$recoveryAssets = $balance.Cash-$balance.TransferLimited+$balance.Receivables*$failure.Receivables +
    $balance.Inventory*$failure.Inventory+$initialFixed*$failure.Fixed+$investments*$failure.Investments
[decimal]$recoveryClaims = $debt+$hedges+$balance.Payables+$balance.Accrued+$balance.TaxPayable+
    $lease*$failure.OperatingLeaseClaims+($balance.OtherLiabilities-$hedges)*$failure.OtherOperatingClaims+$failure.Costs
[decimal]$discountAtRecovery = 1d
foreach ($period in 1..$failure.RecoveryYear) { $discountAtRecovery *= 1d+$rate }
[decimal]$recoveryBeforeFloor = ($recoveryAssets-$recoveryClaims)/$discountAtRecovery/$shares
if ($recoveryBeforeFloor -gt 0d) { throw 'Positive F recovery needs to enter the valuation aggregation.' }
'F: assets {0:F6}; claims {1:F6}; raw {2:F6}; floor 0.000000' -f $recoveryAssets,$recoveryClaims,$recoveryBeforeFloor
'F at 85% inventory and 60% fixed-asset recovery: pre-floor shortfall {0:F6} USD bn.' -f (
    $recoveryAssets+$balance.Inventory*(.85d-$failure.Inventory)+$initialFixed*(.60d-$failure.Fixed)-$recoveryClaims
)
'Probability sum {0:F2}; original {1:F9}; corrected {2:F9}; weighted delta {3:F9}.' -f
    $probabilityTotal,$rawWeighted,$newWeighted,($newWeighted-$rawWeighted)
'Moat-only weighted value {0:F9}; weighted legacy effect {1:F9}.' -f $moatWeighted,($newWeighted-$moatWeighted)
foreach ($id in 'B','C','D','E') {
    $base = $rank.A.Rows[-1]
    $variant = $rank[$id].Rows[-1]
    '{0}/A P10 incremental or decremental EBIT margin {1:P5}.' -f
        $id,(($variant.EBIT-$base.EBIT)/($variant.Revenue-$base.Revenue))
}
