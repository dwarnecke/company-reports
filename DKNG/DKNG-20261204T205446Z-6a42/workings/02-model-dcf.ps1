param([switch]$Full, [switch]$Report, [string]$Assumption, [decimal]$Value, [switch]$PreReview)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions except per-share values, yield, rates and activity prices.
$treasury = [decimal]0.0508
$equityPremium = [decimal]0.0462
$discountRate = $treasury + $equityPremium
$shares = [decimal]545.37809
$principal = [decimal]2236
$debtBook = [decimal]2193.480
$equityBook = [decimal]179.636
$termOne = [decimal]591
$termTwo = [decimal]700
$convertible = [decimal]945
$termInterest = $termOne * [decimal]0.0554 + $termTwo * [decimal]0.0567
$debtShare = $debtBook / ($debtBook + $equityBook)
$cash = [decimal]1100.921
$investments = [decimal]46.572 + [decimal]9.127 + [decimal]7.059
$minimumCash = [decimal]250
$cashTaxFloor = [decimal]7
$taxFed = [decimal]0.21
$openingFederalLoss = [decimal]4300
$openingStateLoss = [decimal]4400
$openingFederalCredit = [decimal]45
$openingStateCredit = [decimal]13.9
$q4Bridge = [decimal]27 / 92
$elapsedQ4 = [decimal]65 / 92
$q4Cash = [decimal]225 + [decimal]34.449 - 16 - 18 - 3 - 60 - 10 - 45
$excess = $cash + $elapsedQ4 * $q4Cash - $minimumCash + $investments
$baseRevenue = [decimal]6450
# FY26 revenue estimates (book, casino, exchange, other) and filed combined sports split used for Q4.
$fy26 = @(4015,1980,35,420)
$nineMonths = @(2750.062,1384.153,20,264.159)
$fy26Q4GamingTax = [decimal]670
$fy26Q4OtherVariable = [decimal]381.177
$fy26Q4Marketing = [decimal]493
$fy26Q4Tech = [decimal]107
$fy26Q4Admin = [decimal]121
$fy26Q4Da = [decimal]80
$fy26Q4Sbc = [decimal]90
$operations = @{ Fixed = [decimal]1597.647 + [decimal]82.653; LongLiabilities = [decimal]215.689
    LeaseAsset = [decimal]76.790; LeaseLiability = [decimal]89.727; UserAssets = [decimal]568.422
    UserLiability = [decimal]1029.824; NetFixed = [decimal]900.237; Claims = [decimal]28.993
    TradeReceivablesPrepaids = [decimal]209.060; TradePayables = [decimal]874.047; Collateral = [decimal]12.908 }
$historicalCapital = @{ FY24 = ([decimal]1256.429 + [decimal]1010.626); FY25 = ([decimal]1835.640 + [decimal]631.461)
    Q326 = ($debtBook + $equityBook) }
# History on adjusted cash costs (FY25 plus 9M26 less 9M25), and judgment anchors.
$hist = @{ GamingTax25 = [decimal]2110.590; GamingTaxTtm = [decimal]2278.920; OtherVarTtm = [decimal]1253.640
    MarketingTtm = [decimal]1728.338; TechnologyTtm = [decimal]407.646; AdminTtm = [decimal]430.349
    DaTtm = [decimal]303.385; SbcTtm = [decimal]337.085 }
$settings = @{
    Growth = [decimal]0.035; SportingTake = [decimal]0; BookVolume = [decimal]1; GamingTax = [decimal]0
    CoreAcquisition = [decimal]0; CasinoPayers = [decimal]1; ExchangeTake = [decimal]0.025
    ExchangeVolume = [decimal]1; MoatReturn = [decimal]0.16; CashCapex = [decimal]0
    SbcRate = [decimal]0; StateIncomeTax = [decimal]0.055; WageOverhead = [decimal]0
    AvailableNol = [decimal]1; LoanCost = [decimal]0; CasinoTake = [decimal]0; OtherVolume = [decimal]1
    Payables = [decimal]0; ExcessBridge = [decimal]0
}
if (!$PreReview) {
    $settings.GamingTax = [decimal]0.0075
    $settings.CoreAcquisition = [decimal]0.010
    $settings.ExchangeTake = [decimal]0.0275
}
# Jointly shared inputs are varied once, at levels attached to actual comparisons or documented rules.
$ranges = [ordered]@{
    SportingTake = @(-0.010,0.008); BookVolume = @(0.88,1.15); CoreAcquisition = @(-0.025,0.037); GamingTax = @(-0.025,0.047)
    ExchangeTake = @(0.012,0.041); ExchangeVolume = @(0.70,1.25); CasinoPayers = @(0.77,1.22)
    Growth = @(0.022,0.043); MoatReturn = @(0.12,0.22); CashCapex = @(-0.008,0.017)
    SbcRate = @(-0.012,0.012); StateIncomeTax = @(0.035,0.075); WageOverhead = @(-0.012,0.016)
    AvailableNol = @(0.60,1.14); LoanCost = @(-0.009,0.018); CasinoTake = @(-0.003,0.0035)
    OtherVolume = @(0.80,1.23); Payables = @(-0.012,0.012); ExcessBridge = @(-120,140)
}
# Arrays contain periods 1 through 10. Payer counts are monthly averages in millions.
# Baseline payer figures at period 1 are reconciled to a calendar stub.
$cases = [ordered]@{
    A = @{ Name = 'State Gates'; Prob = 0.35; FY27 = @(4250,2200,480,440); Q4 = @(0.34,0.28,0.36,0.29)
        BookPayers = @(3.43,3.63,3.88,4.08,4.30,4.62,4.90,5.18,5.40,5.60)
        BookStake = @(1450,1475,1500,1530,1550,1570,1600,1610,1620,1640)
        BookNet = @(0.071,0.072,0.073,0.074,0.075,0.075,0.075,0.075,0.075,0.075)
        CasinoPayers = @(1.12,1.20,1.33,1.47,1.59,1.70,1.82,1.93,2.04,2.13)
        ExchangeStake = @(12,5,1,0,0,0,0,0,0,0)
        ExchangeAcq = @(640,210,55,15,8,8,8,8,8,8)
        OtherIndex = @(1,1.18,1.34,1.52,1.66,1.73,1.81,1.88,1.95,2.02)
        Marketing = @(0.182,0.168,0.153,0.144,0.138,0.132,0.127,0.123,0.120,0.119)
        SportStateTax = 0.235; CasinoTax = 0.315; SportVar = 0.0130; CasinoVar = 0.218
        ExchangeVar = 0.40; ExchangeExtra = 0.00; Loan = 0.067; Moat = $true
        Capex = @(0.038,0.036,0.035,0.035,0.035,0.034,0.034,0.034,0.034,0.034)
        Da = @(0.043,0.039,0.035,0.031,0.029,0.028,0.028,0.028,0.028,0.028)
        Sbc = @(0.046,0.043,0.040,0.038,0.036,0.035,0.034,0.033,0.032,0.032)
        Payable = @(0.117,0.112,0.110,0.109,0.109,0.109,0.109,0.109,0.109,0.109) }
    B = @{ Name = 'Integrated Exchange'; Prob = 0.30; FY27 = @(4230,2170,700,450); Q4 = @(0.34,0.28,0.35,0.29)
        BookPayers = @(3.42,3.66,3.90,4.10,4.30,4.54,4.78,5.00,5.23,5.40)
        BookStake = @(1450,1470,1500,1525,1550,1575,1590,1600,1610,1620)
        BookNet = @(0.071,0.072,0.073,0.073,0.073,0.073,0.0725,0.072,0.072,0.072)
        CasinoPayers = @(1.10,1.27,1.41,1.56,1.74,1.86,2.00,2.13,2.26,2.38)
        ExchangeStake = @(14,21,32,42,50,59,67,74,80,85)
        ExchangeAcq = @(735,645,560,495,445,415,400,392,390,390)
        OtherIndex = @(1,1.09,1.21,1.33,1.45,1.52,1.60,1.67,1.74,1.80)
        Marketing = @(0.180,0.172,0.160,0.151,0.145,0.139,0.133,0.129,0.126,0.125)
        SportStateTax = 0.235; CasinoTax = 0.315; SportVar = 0.0131; CasinoVar = 0.215
        ExchangeVar = 0.29; ExchangeExtra = 0.00; Loan = 0.071; Moat = $true
        Capex = @(0.042,0.044,0.043,0.042,0.041,0.040,0.039,0.039,0.039,0.039)
        Da = @(0.044,0.042,0.039,0.035,0.033,0.031,0.030,0.030,0.030,0.030)
        Sbc = @(0.047,0.045,0.043,0.041,0.039,0.037,0.036,0.035,0.035,0.035)
        Payable = @(0.117,0.112,0.110,0.109,0.109,0.109,0.109,0.109,0.109,0.109) }
    C = @{ Name = 'Broker Displacement'; Prob = 0.25; FY27 = @(4140,2140,540,440); Q4 = @(0.33,0.27,0.33,0.29)
        BookPayers = @(3.38,3.35,3.27,3.24,3.26,3.27,3.28,3.31,3.33,3.38)
        BookStake = @(1450,1465,1465,1470,1480,1485,1485,1490,1490,1490)
        BookNet = @(0.071,0.068,0.064,0.062,0.060,0.059,0.058,0.057,0.056,0.055)
        CasinoPayers = @(1.08,1.15,1.22,1.29,1.35,1.41,1.48,1.54,1.61,1.67)
        ExchangeStake = @(12,16,21,24,27,29,30,32,33,35)
        ExchangeAcq = @(660,530,365,275,205,188,179,175,175,175)
        OtherIndex = @(1,1.05,1.12,1.19,1.24,1.26,1.29,1.31,1.33,1.35)
        Marketing = @(0.188,0.184,0.175,0.161,0.150,0.141,0.134,0.128,0.124,0.122)
        SportStateTax = 0.238; CasinoTax = 0.320; SportVar = 0.0130; CasinoVar = 0.220
        ExchangeVar = 0.36; ExchangeExtra = -0.007; Loan = 0.083; Moat = $false
        Capex = @(0.040,0.037,0.034,0.031,0.030,0.029,0.028,0.028,0.028,0.028)
        Da = @(0.044,0.041,0.036,0.032,0.029,0.027,0.026,0.025,0.025,0.025)
        Sbc = @(0.047,0.045,0.042,0.040,0.038,0.036,0.035,0.033,0.033,0.033)
        Payable = @(0.116,0.111,0.106,0.104,0.103,0.102,0.102,0.102,0.102,0.102) }
    D = @{ Name = 'Wagering Retrenchment'; Prob = 0.08; FY27 = @(4010,2070,300,420); Q4 = @(0.32,0.27,0.30,0.28)
        BookPayers = @(3.25,3.16,2.95,2.84,2.86,2.74,2.69,2.68,2.71,2.76)
        BookStake = @(1440,1480,1440,1440,1460,1430,1425,1430,1440,1450)
        BookNet = @(0.070,0.068,0.064,0.060,0.060,0.060,0.060,0.060,0.060,0.060)
        CasinoPayers = @(1.05,1.03,1.01,1.04,1.08,1.09,1.105,1.12,1.14,1.16)
        ExchangeStake = @(9,3,0,0,0,0,0,0,0,0)
        ExchangeAcq = @(525,150,45,15,5,5,5,5,5,5)
        OtherIndex = @(1,1.06,1.10,1.12,1.14,1.14,1.15,1.16,1.17,1.18)
        Marketing = @(0.192,0.180,0.161,0.145,0.130,0.119,0.113,0.110,0.108,0.108)
        SportStateTax = 0.265; CasinoTax = 0.345; SportVar = 0.0130; CasinoVar = 0.223
        ExchangeVar = 0.42; ExchangeExtra = 0.00; Loan = 0.097; Moat = $false
        Capex = @(0.037,0.033,0.029,0.028,0.027,0.027,0.027,0.027,0.027,0.027)
        Da = @(0.044,0.039,0.034,0.029,0.026,0.024,0.024,0.024,0.024,0.024)
        Sbc = @(0.047,0.044,0.040,0.036,0.033,0.031,0.030,0.030,0.030,0.030)
        Payable = @(0.114,0.108,0.105,0.103,0.101,0.100,0.100,0.100,0.100,0.100) }
}
$distressProbability = [decimal]0.02
$distressProceeds = [decimal]1350 + 200
$distressClaims = $principal + [decimal]150

function Get-PvTest([decimal]$amount, [decimal]$rate, [int]$period) {
    $factor = [decimal]1
    for ($i=0; $i -lt $period; $i++) { $factor *= 1 + $rate }
    $amount / $factor
}
if ((Get-PvTest 121 0.10 2) -ne 100) { throw 'Decimal compounding check failed.' }

function Get-Operations($case, $p, $s) {
    $i = $p - 1
    $ramp = [math]::Min($p - 1, 4) / [decimal]4
    $bookHandle = [decimal]$case.BookPayers[$i] * [decimal]$case.BookStake[$i] * 12 * (1 + ($s.BookVolume - 1) * $ramp)
    $netHold = [decimal]$case.BookNet[$i] + $s.SportingTake * $ramp
    $casinoPayers = [decimal]$case.CasinoPayers[$i] * (1 + ($s.CasinoPayers - 1) * $ramp)
    $casinoStake = $casinoPayers * (4500 + 15 * $i) * 12
    $casinoNet = [decimal]0.036 - [decimal]0.00007 * $i + $s.CasinoTake * $ramp
    $exchange = 1000 * [decimal]$case.ExchangeStake[$i] * (1 + ($s.ExchangeVolume - 1) * $ramp)
    $exchangeTake = switch ($p) { 1 { [decimal]0.05 }; 2 { [decimal]0.039 }; 3 { [decimal]0.033 }
        4 { [decimal]0.028 }; default { $s.ExchangeTake + [decimal]$case.ExchangeExtra } }
    $exchangeTake += (1 - $ramp) * [decimal]$case.ExchangeExtra
    $exchangeTake = [math]::Max($exchangeTake, [decimal]0.003)
    $otherIdx = [decimal]$case.OtherIndex[$i] * (1 + ($s.OtherVolume - 1) * $ramp)
    $fantasy = 26 * 8 * $otherIdx
    $lottery = 25 * 6 * $otherIdx
    $ancillary = 84 * $otherIdx
    $book = $bookHandle * $netHold
    $casino = $casinoStake * $casinoNet
    $exchangeRevenue = $exchange * $exchangeTake
    $other = $fantasy + $lottery + $ancillary
    if ($p -eq 1) {
        $base = for ($j=0;$j -lt 4;$j++) {
            [decimal]$case.FY27[$j] + $q4Bridge * ([decimal]$fy26[$j] - [decimal]$nineMonths[$j] -
                [decimal]$case.FY27[$j] * [decimal]$case.Q4[$j])
        }
        $book,$casino,$exchangeRevenue,$other = $base
        $bookHandle = $book / $netHold
        $casinoStake = $casino / $casinoNet
        $exchange = $exchangeRevenue / $exchangeTake
        $fantasy = $other * 208 / 442
        $lottery = $other * 150 / 442
        $ancillary = $other - $fantasy - $lottery
    }
    $revenue = $book + $casino + $exchangeRevenue + $other
    $promotion = [decimal]0.024 - [decimal]0.00055 * [math]::Min($p - 1, 8)
    $gamingTax = $bookHandle * ([decimal]0.0025 + ($netHold + $promotion) *
        ([decimal]$case.SportStateTax + $s.GamingTax * $ramp)) +
        $casinoStake * ($casinoNet + [decimal]0.004) * ([decimal]$case.CasinoTax + $s.GamingTax * $ramp)
    $otherVar = $bookHandle * [decimal]$case.SportVar + $casino * [decimal]$case.CasinoVar +
        $exchangeRevenue * [decimal]$case.ExchangeVar + $other * [decimal]0.50
    # Settlement balances are driven by stakes, then deferred promotional accruals by revenue.
    $coreMarketing = ($book + $casino + $other) * ([decimal]$case.Marketing[$i] + $s.CoreAcquisition * $ramp)
    $pmMarketing = [decimal]$case.ExchangeAcq[$i]
    $tech = 250 * (1 + [decimal]0.036 * $i) + $revenue * ([decimal]0.021 + $s.WageOverhead * $ramp / 2)
    $admin = 230 * (1 + [decimal]0.034 * $i) + $revenue * ([decimal]0.020 + $s.WageOverhead * $ramp / 2)
    if ($case.Name -eq 'Wagering Retrenchment') { $tech -= 8 * $i; $admin += 5 * $i - 50 * $ramp }
    if ($case.Name -eq 'State Gates') { $admin -= 20 * $ramp }
    if ($case.Name -eq 'Broker Displacement') { $tech -= 36 * $ramp; $admin -= 25 * $ramp }
    $da = $revenue * [decimal]$case.Da[$i]
    $sbc = $revenue * ([decimal]$case.Sbc[$i] + $s.SbcRate * $ramp)
    if ($p -eq 1) {
        $q4Revenue26 = $baseRevenue - [decimal]4418.374
        $q4Revenue27 = [decimal]0
        for ($j=0; $j -lt 4; $j++) { $q4Revenue27 += [decimal]$case.FY27[$j] * [decimal]$case.Q4[$j] }
        $fy27Revenue = $revenue - $q4Bridge * ($q4Revenue26 - $q4Revenue27)
        $q4Mix = $q4Revenue27 / $fy27Revenue
        $gamingTax += $q4Bridge * ($fy26Q4GamingTax - $gamingTax * $q4Mix)
        $otherVar += $q4Bridge * ($fy26Q4OtherVariable - $otherVar * $q4Mix)
        $marketingAdjustment = $q4Bridge * ($fy26Q4Marketing - ($coreMarketing + $pmMarketing) * $q4Mix)
        $coreMarketing += $marketingAdjustment
        $tech += $q4Bridge * ($fy26Q4Tech - $tech * $q4Mix)
        $admin += $q4Bridge * ($fy26Q4Admin - $admin * $q4Mix)
        $da += $q4Bridge * ($fy26Q4Da - $da * $q4Mix)
        $sbc += $q4Bridge * ($fy26Q4Sbc - $sbc * $q4Mix)
    }
    $ebit = $revenue - $gamingTax - $otherVar - $coreMarketing - $pmMarketing - $tech - $admin - $da - $sbc
    [pscustomobject]@{ P=$p; Rev=$revenue; Book=$book; Casino=$casino; Exchange=$exchangeRevenue; Other=$other
        Handle=$bookHandle; Hold=$netHold; CasinoHandle=$casinoStake; ExchangeHandle=$exchange
        TaxGaming=$gamingTax; Variable=$otherVar; Marketing=($coreMarketing+$pmMarketing); Tech=$tech; Admin=$admin
        Da=$da; Sbc=$sbc; Ebit=$ebit; Margin=$ebit/$revenue; Fantasy=$fantasy; Lottery=$lottery; Ancillary=$ancillary
        CapexRate=([decimal]$case.Capex[$i] + $s.CashCapex * $ramp); Payable=([decimal]$case.Payable[$i]+$s.Payables*$ramp) }
}

function Get-Tax([decimal]$ebi, $state, $s) {
    $d = [math]::Max($ebi,[decimal]0)
    $f = [math]::Min($state.Fed,$d * [decimal]0.80)
    $a = [math]::Min($state.State,$d * [decimal]0.50)
    $fTax = ($d - $f) * $taxFed
    $sTax = ($d - $a) * $s.StateIncomeTax
    $fCredit = [math]::Min($state.FCredit,$fTax * [decimal]0.50)
    $sCredit = [math]::Min($state.SCredit,$sTax * [decimal]0.50)
    $state.Fed += [math]::Max(-$ebi,[decimal]0) - $f
    $state.State = ($state.State - $a) * [decimal]0.94 + [math]::Max(-$ebi,[decimal]0)
    $state.FCredit -= $fCredit
    $state.SCredit -= $sCredit
    [math]::Max($cashTaxFloor,$fTax + $sTax - $fCredit - $sCredit)
}

function Get-Interest($p, [decimal]$openingDebt, [decimal]$refi) {
    if ($p -eq 1) { return $termInterest }
    if ($p -eq 2) {
        return $termInterest + $convertible * $refi * [decimal]0.72 + ($openingDebt - $principal) * $refi
    }
    if ($p -le 5) { return $termInterest + ($openingDebt - $termOne - $termTwo) * $refi }
    if ($p -eq 6) {
        return ($openingDebt - $termTwo) * $refi + $termTwo * [decimal]0.0567 +
            $termOne * ([decimal]0.0554 - $refi) * [decimal]0.25
    }
    if ($p -eq 7) {
        return $openingDebt * $refi + $termTwo * ([decimal]0.0567 - $refi) * [decimal]0.70
    }
    $openingDebt * $refi
}

function Get-Case($id, $s, [decimal]$rate, [decimal]$funding, [switch]$HoldRatios) {
    $case = $cases[$id]
    $openingAssets = $operations.Fixed + $operations.LeaseAsset + $operations.UserAssets + $operations.NetFixed +
        $operations.TradeReceivablesPrepaids + $operations.Collateral + $minimumCash
    $openingOperatingLiabs = $operations.LongLiabilities + $operations.LeaseLiability + $operations.UserLiability +
        $operations.TradePayables + $operations.Claims
    $openingDebt = $principal
    $common = $openingAssets - $openingOperatingLiabs - $openingDebt
    $openingCommon = $common
    $priorWorking = $operations.TradeReceivablesPrepaids + $operations.Collateral + $minimumCash - $operations.TradePayables
    $closedFixed = $operations.NetFixed
    $claims = $operations.Claims
    $lossPool = @{ Fed=$openingFederalLoss*$s.AvailableNol; State=$openingStateLoss*$s.AvailableNol
        FCredit=$openingFederalCredit*$s.AvailableNol; SCredit=$openingStateCredit*$s.AvailableNol }
    $refi = [decimal]$case.Loan + $s.LoanCost
    $factor = [decimal]1
    $pv = [decimal]0
    $priorRevenue = $baseRevenue
    $rows = for ($p=1; $p -le 10; $p++) {
        $op = Get-Operations $case $p $s
        $ratioSource = $op
        if ($HoldRatios -and $p -gt 5) { $ratioSource = Get-Operations $case 5 $s }
        $rev = $op.Rev
        $growth = $rev / $priorRevenue - 1
        $scale = $rev / $ratioSource.Rev
        $da = $ratioSource.Da * $scale
        $ebit = $ratioSource.Ebit * $scale
        $capex = $rev * $ratioSource.CapexRate
        $cashOperating = $rev * $minimumCash / $baseRevenue
        $tradeAssets = $rev * [decimal]0.035
        $tradePay = $rev * $ratioSource.Payable
        $collateral = $ratioSource.ExchangeHandle * ([decimal]0.0015 + [decimal]0.0001 * $p) * $scale
        if ($HoldRatios -and $p -gt 5) { $collateral = $ratioSource.ExchangeHandle * [decimal]0.002 * $scale }
        $working = $cashOperating + $tradeAssets + $collateral - $tradePay
        $workingInvestment = $working - $priorWorking
        $licenses = $rev * [decimal]0.005
        $claimsPaid = if ($p -le 2) { [decimal]10 } elseif ($p -eq 3) { $claims } else { [decimal]0 }
        $otherInvestment = $licenses + $claimsPaid
        $investment = $capex - $da + $workingInvestment + $otherInvestment
        $netBorrowing = $investment * $funding
        $interest = Get-Interest $p $openingDebt $refi
        $pretax = $ebit - $interest
        $tax = Get-Tax $pretax $lossPool $s
        $ni = $pretax - $tax
        $owner = $ni - $investment + $netBorrowing
        $factor *= 1 + $rate
        $pvPeriod = $owner / $factor
        $pv += $pvPeriod
        $closedFixed += $capex - $da + $licenses
        $claims -= $claimsPaid
        $debt = $openingDebt + $netBorrowing
        $common += $ni - $owner
        $newUserFunding = ($rev / $baseRevenue - 1) * [decimal]557.020
        $newLease = ($rev / $baseRevenue - 1) * $operations.LeaseAsset
        $assets = $operations.Fixed + $operations.LeaseAsset + $newLease + $operations.UserAssets + $newUserFunding +
            $closedFixed + $cashOperating + $tradeAssets + $collateral
        $operatingLiabs = $operations.LongLiabilities + $operations.LeaseLiability + $newLease +
            $operations.UserLiability + $newUserFunding + $tradePay + $claims
        if ([math]::Abs($assets - $operatingLiabs - $debt - $common) -gt [decimal]0.000001) {
            throw "Balance sheet does not balance for $id period $p."
        }
        $priorWorking = $working
        $priorRevenue = $rev
        $openingDebt = $debt
        [pscustomobject]@{ P=$p; Rev=$rev; Growth=$growth; Book=$op.Book; Casino=$op.Casino; Exchange=$op.Exchange
            Other=$op.Other; Handle=$op.Handle; Hold=$op.Hold; ExchangeHandle=$op.ExchangeHandle; CasinoHandle=$op.CasinoHandle
            TaxGaming=$ratioSource.TaxGaming*$scale; Variable=$ratioSource.Variable*$scale; Marketing=$ratioSource.Marketing*$scale
            Tech=$ratioSource.Tech*$scale; Admin=$ratioSource.Admin*$scale; Sbc=$ratioSource.Sbc*$scale; Da=$da
            Ebit=$ebit; Margin=$ebit/$rev; Interest=$interest; Pretax=$pretax; Tax=$tax; Ni=$ni
            Capex=$capex; WCInvestment=$workingInvestment; OtherInvestment=$otherInvestment; Investment=$investment
            Borrow=$netBorrowing; Owner=$owner; PV=$pvPeriod; DiscountFactor=1/$factor
            Cash=$cashOperating; TradeAssets=$tradeAssets; OtherAssets=$assets-$cashOperating-$tradeAssets-$closedFixed
            TradePay=$tradePay; Collateral=$collateral; NetFixed=$closedFixed; OpLiabs=$operatingLiabs
            Assets=$assets; Debt=$debt; Common=$common; FederalNol=$lossPool.Fed; StateNol=$lossPool.State }
    }
    $last = $rows[-1]
    $rNew = if ($case.Moat) { $s.MoatReturn } else { $rate }
    $g = $s.Growth
    $terminalRevenue = $last.Rev * (1 + $g)
    $terminalEbit = $last.Ebit * (1 + $g)
    $terminalNopat = $terminalEbit * (1 - $taxFed - $s.StateIncomeTax)
    $terminalInterest = $last.Debt * $refi
    $terminalNi = ($terminalEbit - $terminalInterest) * (1 - $taxFed - $s.StateIncomeTax)
    $terminalInvestment = $terminalNopat * $g / $rNew
    $terminalBorrow = $terminalInvestment * $funding
    $terminalOwner = $terminalNi - $terminalInvestment + $terminalBorrow
    $terminal = $terminalOwner / ($rate - $g)
    $pvTerminal = $terminal / $factor
    # Run off finite tax attributes after period 10. This is a separate future cash-flow strip.
    $tailFactor = $factor
    $tailIncome = $terminalEbit - $terminalInterest
    $taxTailPv = [decimal]0
    for ($p = 11; $p -le 45 -and $tailIncome -gt 0; $p++) {
        if ($lossPool.Fed + $lossPool.State + $lossPool.FCredit + $lossPool.SCredit -eq 0) { break }
        if ($p -gt 18) { $lossPool.SCredit = [decimal]0 } # conservative 2045 limit on credit utilization
        $tailFactor *= 1 + $rate
        $fullTax = $tailIncome * ($taxFed + $s.StateIncomeTax)
        $tailTax = Get-Tax $tailIncome $lossPool $s
        $taxTailPv += [math]::Max([decimal]0,$fullTax - $tailTax) / $tailFactor
        $tailIncome *= 1 + $g
    }
    $raw = ($pv + $pvTerminal + $taxTailPv + $excess + $s.ExcessBridge) / $shares
    [pscustomobject]@{ ID=$id; Name=$case.Name; Prob=[decimal]$case.Prob; Raw=$raw; Fair=[math]::Max($raw,[decimal]0)
        P5=$rows[4].Rev; P10=$last.Rev; LastMargin=$last.Margin; R=$rNew; Retain=$g/$rNew; PV=$pv
        TerminalRev=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest
        TerminalNi=$terminalNi; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow
        TerminalOwner=$terminalOwner; Terminal=$terminal; PVTerminal=$pvTerminal; TaxTailPv=$taxTailPv; Rows=$rows; OpeningAssets=$openingAssets
        OpeningLiabs=$openingOperatingLiabs; OpeningCommon=$openingCommon }
}
function Get-Weighted($s) {
    $sum = [decimal]0
    foreach ($id in $cases.Keys) {
        $a = Get-Case $id $s $discountRate $debtShare
        $sum += $a.Fair * $a.Prob
    }
    $sum
}

if ($Assumption) {
    if (!$settings.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption." }
    $settings[$Assumption] = $Value
}
$all = foreach ($id in $cases.Keys) { Get-Case $id $settings $discountRate $debtShare }
$rawE = (Get-PvTest ($distressProceeds - $distressClaims) $discountRate 2) / $shares
$e = [pscustomobject]@{ ID='E'; Name='Debt Restructuring'; Prob=$distressProbability; Fair=[decimal]0; Raw=$rawE }
$weighted = [decimal]0
$sumP = $distressProbability
foreach ($a in $all) { $weighted += $a.Prob * $a.Fair; $sumP += $a.Prob }
if ($sumP -ne 1) { throw 'Probabilities do not sum to one.' }
"r=$discountRate | L=$debtShare | shares=$shares | excess=$excess | post-September corporate cash bridge=$($elapsedQ4*$q4Cash)"
"FY25 gross-book ROIC (no cash benefit on EBIT loss)=$([decimal]-15.817 / (($historicalCapital.FY24 + $historicalCapital.FY25)/2))"
"TTM gross-book ROIC proxy (latest gross book capital; no cash benefit on EBIT loss)=$([decimal]-403.696 / $historicalCapital.Q326)"
@($all) + @($e) | Format-Table ID,Prob,Fair,Raw,PV,PVTerminal,P5,P10,LastMargin,R,Retain -AutoSize | Out-String -Width 360
"Weighted value = $weighted"
if (!$Assumption) {
    $sens = foreach ($id in $cases.Keys) {
        [pscustomobject]@{ ID=$id
            Minus100=(Get-Case $id $settings ($discountRate-[decimal]0.01) $debtShare).Fair
            Plus100=(Get-Case $id $settings ($discountRate+[decimal]0.01) $debtShare).Fair
            NoNewBorrow=(Get-Case $id $settings $discountRate 0).Fair
            FixedRatios=(Get-Case $id $settings $discountRate $debtShare -HoldRatios).Fair }
    }
    $sens | Format-Table -AutoSize | Out-String -Width 240
    $effects = foreach ($key in $ranges.Keys) {
        $low = $settings.Clone(); $high = $settings.Clone()
        $low[$key] = [decimal]$ranges[$key][0]
        $high[$key] = [decimal]$ranges[$key][1]
        $lowValue = Get-Weighted $low
        $highValue = Get-Weighted $high
        [pscustomobject]@{ Input=$key; Base=$settings[$key]; Low=$low[$key]; High=$high[$key]
            LowValue=$lowValue; HighValue=$highValue; Spread=[math]::Abs($highValue-$lowValue) }
    }
    $effects | Sort-Object Spread -Descending | Format-Table -AutoSize | Out-String -Width 240
}
if ($Full) {
    foreach ($a in $all) {
        $a | Select-Object * -ExcludeProperty Rows | Format-List | Out-String
        $a.Rows | ConvertTo-Csv -NoTypeInformation
    }
}
if ($Report) {
    foreach ($a in $all) {
        "## $($a.ID) $($a.Name)"
        '| P | Book/Casino/Exchange/Other | Sales | EBIT (% margin) | Interest/Tax | NI | D&A/Capex/WC/Other I | Net borrowing | Owner CF | PV | Assets/Op liabilities/Debt/Common |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($x in $a.Rows) {
            $product = '{0:F0}/{1:F0}/{2:F0}/{3:F0}' -f $x.Book,$x.Casino,$x.Exchange,$x.Other
            $income = '{0:F0} ({1:P1})' -f $x.Ebit,$x.Margin
            $taxInt = '{0:F0}/{1:F0}' -f $x.Interest,$x.Tax
            $reinvestment = '{0:F0}/{1:F0}/{2:F0}/{3:F0}' -f $x.Da,$x.Capex,$x.WCInvestment,$x.OtherInvestment
            $bs = '{0:F0}/{1:F0}/{2:F0}/{3:F0}' -f $x.Assets,$x.OpLiabs,$x.Debt,$x.Common
            '| {0} | {1} | {2:F0} | {3} | {4} | {5:F0} | {6} | {7:F0} | {8:F0} | {9:F0} | {10} |' -f
                $x.P,$product,$x.Rev,$income,$taxInt,$x.Ni,$reinvestment,$x.Borrow,$x.Owner,$x.PV,$bs
        }
    }
    'Terminal output in order: Sales/EBIT/NOPAT/Interest/NI/Net investment/Net borrowing/Owner CF/Terminal value/PV of TV/PV of forecast/PV of tax tail.'
    foreach ($a in $all) {
        '{0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} | {11:F1} | {12:F1}' -f
            $a.ID,$a.TerminalRev,$a.TerminalEbit,$a.TerminalNopat,$a.TerminalInterest,$a.TerminalNi,$a.TerminalInvestment,
            $a.TerminalBorrow,$a.TerminalOwner,$a.Terminal,$a.PVTerminal,$a.PV,$a.TaxTailPv
    }
    'P1/P5/P10 cost details in order: Gaming tax/other variable/marketing/tech/admin/SBC and capex %/D&A %.'
    foreach ($a in $all) {
        foreach ($i in @(0,4,9)) {
            $x = $a.Rows[$i]
            '{0} P{1} | {2:F0}/{3:F0}/{4:F0}/{5:F0}/{6:F0}/{7:F0} | {8:P2}/{9:P2} | growth {10:P2} | NOL {11:F0}/{12:F0}' -f
                $a.ID,$x.P,$x.TaxGaming,$x.Variable,$x.Marketing,$x.Tech,$x.Admin,$x.Sbc,($x.Capex/$x.Rev),($x.Da/$x.Rev),
                $x.Growth,$x.FederalNol,$x.StateNol
        }
    }
}
