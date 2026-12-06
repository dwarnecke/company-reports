param(
    [string]$Scenario = 'All',
    [switch]$Export,
    [switch]$Rank,
    [switch]$InitOnly,
    [switch]$SkipCycle,
    [string]$Parameter = '',
    [decimal]$ParameterValue = 0,
    [decimal]$RateShift = 0,
    [switch]$NoNewBorrowing,
    [switch]$HoldRatios
)
$ErrorActionPreference = 'Stop'
# All dollar amounts are USD billions, except dollars per user/share. Customers are millions.
$Date = [datetime]'2026-12-04'
$Treasury = [decimal]0.0508
$ERP = [decimal]0.0462
$ShareCount = [decimal]4.898519048
$HoldCoCashAndSecurities = [decimal]3.6
$OperatingHoldCoReserve = [decimal]1.0
$ResolutionRaw = [decimal]87.428575 - [decimal]73.083638 - [decimal]0.002313 - [decimal]34.570951*[decimal]0.30 - [decimal]3.345530 - [decimal]1.221478 - [decimal]0.90 - [decimal]0.45
$Recovery = [math]::Max([decimal]0,$ResolutionRaw)
# Range inputs were set before the new-evidence search, see 02-model-tests.md.
$Inputs = [ordered]@{
    Growth = [decimal]0.040
    CreditLossShift = [decimal]0
    CardYieldShift = [decimal]0
    LoanYieldShift = [decimal]0
    DepositCostShift = [decimal]0
    TreasuryYieldShift = [decimal]0
    VariableOverheadShift = [decimal]0
    EndTaxShift = [decimal]0.012
    CoreBalanceShift = [decimal]0
    TerminalMoatSpread = [decimal]0.020
    EndCapitalRatio = [decimal]0.225
    SoftwareCapexShift = [decimal]0
    IntExpansionShift = [decimal]0
}
$TestRanges = [ordered]@{
    Growth = @(0.035,0.043)
    CreditLossShift = @(-0.015,0.025)
    CardYieldShift = @(-0.020,0.020)
    LoanYieldShift = @(-0.025,0.030)
    DepositCostShift = @(-0.009,0.012)
    TreasuryYieldShift = @(-0.010,0.008)
    VariableOverheadShift = @(-0.013,0.018)
    EndTaxShift = @(-0.040,0.050)
    CoreBalanceShift = @(-0.070,0.080)
    TerminalMoatSpread = @(0.005,0.035)
    EndCapitalRatio = @(0.195,0.270)
    SoftwareCapexShift = @(-0.004,0.006)
    IntExpansionShift = @(-0.25,0.20)
}
# Input columns are Brazil, Mexico, Colombia, outside-core. Keys are December anniversary anchors.
# Per-active stock of gross credit/deposits uses USD. Credit stock follows volume per active.
$Scenarios = [ordered]@{
    R = @{
        Name='Regional franchises'; Probability=[decimal]0.50; Horizon=10; PreFade=7; CarryMoat=$true
        Active=@{1=@(111,14.2,5.2,0); 5=@(121,22,8,0); 10=@(132,35,13,0)}
        Card=@{1=@(274,158,147,0); 5=@(315,225,205,0); 10=@(395,320,284,0)}
        Loan=@{1=@(142,43,62,0); 5=@(225,115,123,0); 10=@(335,210,196,0)}
        Deposits=@{1=@(384,385,655,0); 5=@(472,440,610,0); 10=@(635,610,740,0)}
        Purchase=@{1=@(1730,920,1110,0); 5=@(2220,1475,1500,0); 10=@(2890,2190,2170,0)}
        Secured5=0.29; SecuredEnd=0.35; CardYieldEnd=0.60; LoanYieldEnd=0.55; MarketYieldEnd=0.086
        DepositYieldEnd=0.073; ExpenseEnd=0.080; TaxEnd=0.275; LossEnd=0.125; CardTakeEnd=0.0106
    }
    B = @{
        Name='Brazil centered'; Probability=[decimal]0.25; Horizon=10; PreFade=7; CarryMoat=$true
        Active=@{1=@(111,13.7,4.9,0); 5=@(120,15,5,0); 10=@(130,20,7,0)}
        Card=@{1=@(273,155,144,0); 5=@(315,162,160,0); 10=@(379,199,190,0)}
        Loan=@{1=@(141,40,59,0); 5=@(218,66,73,0); 10=@(307,101,105,0)}
        Deposits=@{1=@(387,388,650,0); 5=@(470,420,550,0); 10=@(624,485,615,0)}
        Purchase=@{1=@(1730,900,1050,0); 5=@(2215,1160,1220,0); 10=@(2810,1535,1600,0)}
        Secured5=0.30; SecuredEnd=0.36; CardYieldEnd=0.60; LoanYieldEnd=0.55; MarketYieldEnd=0.086
        DepositYieldEnd=0.075; ExpenseEnd=0.083; TaxEnd=0.282; LossEnd=0.127; CardTakeEnd=0.0106
    }
    C = @{
        Name='Franchise convergence'; Probability=[decimal]0.15; Horizon=10; PreFade=5; CarryMoat=$false
        Active=@{1=@(109,13.4,4.8,0); 5=@(112,15,5,0); 10=@(112,17,6,0)}
        Card=@{1=@(267,150,142,0); 5=@(286,155,155,0); 10=@(323,184,169,0)}
        Loan=@{1=@(138,39,57,0); 5=@(173,63,65,0); 10=@(235,87,86,0)}
        Deposits=@{1=@(375,378,620,0); 5=@(402,373,477,0); 10=@(486,442,540,0)}
        Purchase=@{1=@(1695,875,1020,0); 5=@(1935,1030,1100,0); 10=@(2290,1250,1290,0)}
        Secured5=0.34; SecuredEnd=0.43; CardYieldEnd=0.550; LoanYieldEnd=0.490; MarketYieldEnd=0.084
        DepositYieldEnd=0.088; ExpenseEnd=0.101; TaxEnd=0.282; LossEnd=0.143; CardTakeEnd=0.0098
    }
    G = @{
        Name='Global expansion'; Probability=[decimal]0.07; Horizon=20; PreFade=15; CarryMoat=$false
        Active=@{1=@(111.5,14.5,5.25,0.35); 5=@(122,24,9,4); 10=@(133,37,14,24); 15=@(143,53,19,45); 20=@(150,63,23,59)}
        Card=@{1=@(274,157,148,54); 5=@(320,235,215,220); 10=@(405,324,286,410); 15=@(490,409,361,540); 20=@(579,490,436,665)}
        Loan=@{1=@(143,44,63,30); 5=@(227,121,125,120); 10=@(344,224,204,320); 15=@(415,291,268,405); 20=@(493,355,328,485)}
        Deposits=@{1=@(386,387,658,160); 5=@(476,460,635,465); 10=@(642,632,770,965); 15=@(790,806,930,1230); 20=@(950,981,1110,1490)}
        Purchase=@{1=@(1735,935,1125,440); 5=@(2235,1510,1530,2500); 10=@(2910,2210,2240,4400); 15=@(3690,2910,2870,6200); 20=@(4520,3690,3560,7830)}
        Secured5=0.29; SecuredEnd=0.40; CardYieldEnd=0.53; LoanYieldEnd=0.50; MarketYieldEnd=0.073
        DepositYieldEnd=0.065; ExpenseEnd=0.086; TaxEnd=0.274; LossEnd=0.125; CardTakeEnd=0.0098
    }
}
$Quarter = [ordered]@{
    Assets=[decimal]87.428575; Equity=[decimal]14.344937; NCI=[decimal]0.002313
    Card=[decimal]27.176528; Loan=[decimal]14.411849
    CardNet=[decimal]22.361493; LoanNet=[decimal]12.209458; Secured=[decimal]3.4
    Deposits=[decimal]47.486801; Network=[decimal]16.853704
    SecuredFunding=[decimal]2.903881; FinancialBills=[decimal]3.081238
    Cash=[decimal]13.772277; Securities=[decimal]21.151515; Reserves=[decimal]10.220487
    PlantSoftwareROU=[decimal]0.958165; DTA=[decimal]3.345530; Goodwill=[decimal]0.409371
    # Other liabilities: total balance sheet residual after the separate liability classes.
    Liabilities=[decimal]73.083638
}
# Q4 actual revenue inputs are unknown. Change forecast end stocks and annualized rates here.
$Q4Scale = @{Card=[decimal]1.080; Loan=[decimal]1.097; Deposits=[decimal]1.055; Other=[decimal]1.040}
$Q4Rates = @{
    Card=[decimal]0.276; Unsecured=[decimal]0.614; Secured=[decimal]0.258; Liquidity=[decimal]0.119
    Deposit=[decimal]0.108; Collateral=[decimal]0.068; Bills=[decimal]0.140
    CardLoss=[decimal]0.135; UnsecuredLoss=[decimal]0.221; SecuredLoss=[decimal]0.041
    RevenueOther=[decimal]0.160; Volume=[decimal]204; Take=[decimal]0.0116; Taxes=[decimal]0.238
    FeesOther=[decimal]1.033; Marketing=[decimal]0.020; GACash=[decimal]0.105
}
# P0 country estimates anchor interpolated activity/terms. The reported Q3 consolidated BS is used directly.
$Start = @{
    Active=@(104,12.4,4.4,0.02); Card=@(239,144,125,50); Loan=@(129,45,95,25)
    Deposits=@(371,427,795,155); Purchase=@(1640,790,960,400)
}
$RwaWeights = @([decimal]0.90,[decimal]1.03,[decimal]0.52,[decimal]0.048)
$CreditAllowanceCard = [decimal]0.17718
$CreditAllowanceLoan = [decimal]0.15282
$ReserveRatio = [decimal]0.209
$NetworkRatio = @([decimal]0.65,[decimal]0.22,[decimal]0.22,[decimal]0.15)
$AssetLinkedFunding = [decimal]0.06115
$StressP2Volume = [decimal]0.08
$StressP2AdditionalLoss = [decimal]0.041
$LossDragFastMix = [decimal]0.002
$Goodwill = $Quarter.Goodwill
$BaseExcess = $HoldCoCashAndSecurities - $OperatingHoldCoReserve
$LatestIC = $Quarter.Equity - $BaseExcess + $Quarter.FinancialBills
$L = $Quarter.FinancialBills / $LatestIC
$DateQ3 = [datetime]'2026-09-30'
$DateFY = [datetime]'2026-12-31'
$Before = [decimal]($Date - $DateQ3).Days / [decimal]($DateFY - $DateQ3).Days
$Rest = [decimal]1 - $Before
$Q4Days = [decimal]($DateFY - $DateQ3).Days
$P1Days = [decimal]($Date.AddYears(1) - $DateFY).Days
$StartQuarterFraction = $Q4Days / [decimal]365
$P1Fraction = $P1Days / [decimal]365

function Blend([decimal]$A, [decimal]$B, [decimal]$W) {
    return $A + ($B - $A) * $W
}
function Mean([decimal]$A, [decimal]$B) {
    return ($A + $B) / [decimal]2
}
function Read-Path($Points, [int]$Y, [int]$I, [decimal]$P0, [int[]]$Anchors, [bool]$Ease) {
    $prevKey = 0
    $prevValue = $P0
    foreach ($key in $Anchors) {
        $value = [decimal]$Points[$key][$I]
        if ($Y -le $key) {
            $w = ([decimal]$Y - $prevKey) / ([decimal]$key - $prevKey)
            if ($Ease -and $prevKey -ge 5) { $w += [decimal]0.40*$w*([decimal]1-$w) }
            return Blend $prevValue $value $w
        }
        $prevKey = $key
        $prevValue = $value
    }
    return $prevValue
}
function Get-Rwa([decimal]$Card, [decimal]$Loan, [decimal]$Sec, [decimal]$Dep) {
    return $Card*$RwaWeights[0] + ($Loan-$Sec)*$RwaWeights[1] + $Sec*$RwaWeights[2] + $Dep*$RwaWeights[3]
}
function Get-Capital($Stocks, [decimal]$Tangible, [decimal]$FinDebt) {
    $liabilities = $Stocks.Deposits + $Stocks.Network + $Stocks.Covered + $Stocks.OtherLiab
    $gross = $Stocks.Card + $Stocks.Loan
    $net = $gross - $Stocks.Allowance
    $liquid = $Stocks.NWC + $liabilities - $net - $Stocks.OtherAsset - $Stocks.DTA - $Goodwill
    $securities = $liquid - $Stocks.Reserves - $Stocks.OperatingCash
    $assets = $liquid + $net + $Stocks.OtherAsset + $Stocks.DTA + $Goodwill + $Tangible
    $equity = $Stocks.NWC + $Tangible - $FinDebt
    $errorVal = $assets - $liabilities - $FinDebt - $equity
    if ([math]::Abs($errorVal) -gt [decimal]0.0000001) { throw 'Operating balance sheet does not balance.' }
    if ($securities -lt 0 -or $equity -lt 0) { throw 'An operating balance constraint failed.' }
    return [pscustomobject]@{
        Gross=$gross; Net=$net; Cash=$Stocks.OperatingCash; Liquid=$liquid; Securities=$securities
        Assets=$assets; Debt=$FinDebt; Equity=$equity; Invested=$Stocks.NWC+$Tangible
        OtherAsset=$Stocks.OtherAsset; OtherLiab=$Stocks.OtherLiab; Fixed=$Tangible
        Deposits=$Stocks.Deposits; Network=$Stocks.Network; Covered=$Stocks.Covered
        Reserves=$Stocks.Reserves; DTA=$Stocks.DTA; RWA=$Stocks.RWA; NWC=$Stocks.NWC
        Allowance=$Stocks.Allowance; Reconciliation=$errorVal
    }
}
function Format-Row($obj, [string[]]$Columns) {
    $cells = foreach ($col in $Columns) {
        $raw = $obj.$col
        if ($raw -is [decimal]) { '{0:0.00}' -f $raw } else { "$raw" }
    }
    return '| ' + ($cells -join ' | ') + ' |'
}
function Get-Quarter($P) {
    $otherA = $Quarter.Assets - $Quarter.Cash - $Quarter.Securities - $Quarter.Reserves -
        $Quarter.CardNet - $Quarter.LoanNet - $Quarter.Goodwill - $Quarter.DTA - $Quarter.PlantSoftwareROU
    $otherL = $Quarter.Liabilities - $Quarter.Deposits - $Quarter.Network - $Quarter.SecuredFunding - $Quarter.FinancialBills
    $q3 = @{
        Card=$Quarter.Card; Loan=$Quarter.Loan; Secured=$Quarter.Secured; Deposits=$Quarter.Deposits
        Network=$Quarter.Network; Covered=$Quarter.SecuredFunding; OtherAsset=$otherA; OtherLiab=$otherL
        Reserves=$Quarter.Reserves; OperatingCash=$Quarter.Cash-$BaseExcess; DTA=$Quarter.DTA
        Allowance=$Quarter.Card+$Quarter.Loan-$Quarter.CardNet-$Quarter.LoanNet
        RWA=(Get-Rwa $Quarter.Card $Quarter.Loan $Quarter.Secured $Quarter.Deposits)
        NWC=$LatestIC-$Quarter.PlantSoftwareROU
    }
    $capitalCoeff = ($q3.NWC - $q3.DTA - $Goodwill) / $q3.RWA
    $q4 = @{}
    foreach ($key in $q3.Keys) { $q4[$key] = $q3[$key] }
    foreach ($key in @('Card','Loan','Deposits')) { $q4[$key] = $q3[$key]*$Q4Scale[$key] }
    $q4.Secured = $q3.Secured*[decimal]1.12
    $q4.Network = $q3.Network*$Q4Scale.Card
    $q4.Covered = $q3.Covered*$Q4Scale.Deposits
    foreach ($key in @('OtherAsset','OtherLiab','DTA')) { $q4[$key] = $q3[$key]*$Q4Scale.Other }
    foreach ($key in @('Reserves','OperatingCash')) { $q4[$key] = $q3[$key]*$Q4Scale.Deposits }
    $q4.Allowance = $q4.Card*$CreditAllowanceCard+$q4.Loan*$CreditAllowanceLoan
    $q4.RWA = Get-Rwa $q4.Card $q4.Loan $q4.Secured $q4.Deposits
    $q4.NWC = $capitalCoeff*$q4.RWA+$q4.DTA+$Goodwill
    $opening = Get-Capital $q3 $Quarter.PlantSoftwareROU $Quarter.FinancialBills
    $mechanics = Get-Capital $q4 $Quarter.PlantSoftwareROU $Quarter.FinancialBills
    $card = (Mean $q3.Card $q4.Card)*$Q4Rates.Card*$StartQuarterFraction
    $unsecured = (Mean ($q3.Loan-$q3.Secured) ($q4.Loan-$q4.Secured))*$Q4Rates.Unsecured*$StartQuarterFraction
    $secured = (Mean $q3.Secured $q4.Secured)*$Q4Rates.Secured*$StartQuarterFraction
    $float = (Mean $opening.Liquid $mechanics.Liquid)*$Q4Rates.Liquidity*$StartQuarterFraction
    $fees = ($Q4Rates.Volume*$Q4Rates.Take+$Q4Rates.FeesOther)*$StartQuarterFraction
    $other = $Q4Rates.RevenueOther*$StartQuarterFraction
    $rev = $card+$unsecured+$secured+$float+$fees+$other
    $depositCost = (Mean $q3.Deposits $q4.Deposits)*$Q4Rates.Deposit*$StartQuarterFraction
    $linkedCost = (Mean $q3.Covered $q4.Covered)*$Q4Rates.Collateral*$StartQuarterFraction + $rev*[decimal]0.021
    $ecl = ((Mean $q3.Card $q4.Card)*$Q4Rates.CardLoss + (Mean ($q3.Loan-$q3.Secured) ($q4.Loan-$q4.Secured))*$Q4Rates.UnsecuredLoss +
        (Mean $q3.Secured $q4.Secured)*$Q4Rates.SecuredLoss)*$StartQuarterFraction + [decimal]0.012
    $transaction = $Q4Rates.Volume*[decimal]0.00265*$StartQuarterFraction
    $da = [decimal]0.046
    $capex = [decimal]0.116
    $service = [decimal]0.252
    $sbc = [decimal]0.109
    $marketing = $rev*$Q4Rates.Marketing
    $otherOpex = $rev*$Q4Rates.GACash
    $opex = $service+$marketing+$otherOpex+$da+$sbc
    $op = $rev-$depositCost-$linkedCost-$ecl-$transaction-$opex
    $fin = $Quarter.FinancialBills*$Q4Rates.Bills*$StartQuarterFraction
    $tax = ($op-$fin)*$Q4Rates.Taxes
    $niem = $op-$fin-$tax-[decimal]0.001
    $net = $q4.NWC-$q3.NWC+$capex-$da
    $projectedExcess = $BaseExcess + ($niem - $net + $net*$L)*$Before
    $inter = @{}
    foreach ($key in $q3.Keys) { $inter[$key] = Blend $q3[$key] $q4[$key] $Before }
    $interFixed = $Quarter.PlantSoftwareROU+($capex-$da)*$Before
    $interDebt = $Quarter.FinancialBills+$net*$L*$Before
    return [pscustomobject]@{
        Start=$inter; StartFixed=$interFixed; StartDebt=$interDebt; Excess=$projectedExcess
        FY=$q4; FYLiquidity=$mechanics.Liquid; CapitalCoeff=$capitalCoeff
        Quarter=[ordered]@{
            CardRev=$card; UnsecuredRev=$unsecured; SecuredRev=$secured; FloatRev=$float; FeeRev=$fees; OtherRev=$other
            Revenue=$rev; DepositCost=$depositCost; OtherFunding=$linkedCost; ECL=$ecl; Txn=$transaction
            Service=$service; Marketing=$marketing; CashOverhead=$otherOpex; SBC=$sbc; DA=$da; Capex=$capex
            Op=$op; Interest=$fin; Tax=$tax; NI=$niem; Nci=[decimal]0.001; ImpliedFX=[decimal]0
        }
    }
}
function Get-Forecast([string]$Id, $P, [decimal]$Shift=0, [bool]$NoDebt=$false, [bool]$Freeze=$false) {
    $s = $Scenarios[$Id]
    $h = [int]$s.Horizon
    $r = $Treasury + $ERP + $Shift
    $g = [decimal]$P.Growth
    if ($r -le $g) { throw 'Cost of equity must exceed terminal growth.' }
    $q = Get-Quarter $P
    $opening = $q.Start
    $fixed = [decimal]$q.StartFixed
    $debt = [decimal]$q.StartDebt
    $df = [decimal]1
    $pv = [decimal]0
    $priorRevenue = [decimal]0
    $priorCapital = Get-Capital $opening $fixed $debt
    $history = [System.Collections.Generic.List[object]]::new()
    $startNwc = [decimal]$opening.NWC
    $anchors = if ($h -eq 20) { @(1,5,10,15,20) } else { @(1,5,10) }
    $ease = $Id -ne 'C'
    $prevCountry = @()
    for ($i=1; $i -le $h; $i++) {
        $blend = [decimal]$i / [decimal]$h
        $riskSeason = if ($i -le 5) { [decimal]$i/[decimal]5 } else { [decimal]1 }
        $rateW = if ($h -eq 20 -and $i -le 10) { [decimal]0.058*$i } elseif ($h -eq 20) {
            [decimal]0.58 + [decimal]0.042*($i-10)
        } elseif ($Id -eq 'C') { [math]::Min([decimal]1,[decimal]$i/[decimal]8) } else { $blend }
        $stress = if ($SkipCycle) { [decimal]0 } elseif ($i -eq 2) { [decimal]1 } elseif ($i -eq 3) { [decimal]0.30 } else { [decimal]0 }
        $stressVolume = [decimal]1 - $StressP2Volume*[decimal]0.45*$stress
        $capShock = if ($SkipCycle) { [decimal]0 } elseif ($i -eq 2) { [decimal]0.012 } elseif ($i -eq 3) { [decimal]0.005 } else { [decimal]0 }
        $securedShare = if ($i -le 5) { Blend ([decimal]0.236) $s.Secured5 $riskSeason } else {
            if ($Id -eq 'C') { Blend $s.Secured5 $s.SecuredEnd ([math]::Min([decimal]1,([decimal]$i-5)/[decimal]3)) } else { Blend $s.Secured5 $s.SecuredEnd (([decimal]$i-5)/([decimal]$h-5)) }
        }
        $target = [ordered]@{
            Card=[decimal]0; Loan=[decimal]0; Secured=[decimal]0; Deposits=[decimal]0; Network=[decimal]0
            Covered=[decimal]0; OtherAsset=[decimal]0; OtherLiab=[decimal]0; DTA=[decimal]0; RWA=[decimal]0
            Reserves=[decimal]0; OperatingCash=[decimal]0; Allowance=[decimal]0; NWC=[decimal]0
        }
        $country = @()
        $active = [decimal]0
        for ($j=0; $j -lt 4; $j++) {
            $users = Read-Path $s.Active $i $j $Start.Active[$j] $anchors $ease
            if ($j -eq 3) { $users *= [decimal]1 + $P.IntExpansionShift*$riskSeason }
            $unitCard = Read-Path $s.Card $i $j $Start.Card[$j] $anchors $ease
            $unitLoan = Read-Path $s.Loan $i $j $Start.Loan[$j] $anchors $ease
            $unitDep = Read-Path $s.Deposits $i $j $Start.Deposits[$j] $anchors $ease
            $unitVolume = Read-Path $s.Purchase $i $j $Start.Purchase[$j] $anchors $ease
            $principalScale = if ($j -eq 0) { [decimal]1+$P.CoreBalanceShift*$riskSeason } else { [decimal]1 }
            $cr = $users*$unitCard/[decimal]1000*$stressVolume*$principalScale
            $ln = $users*$unitLoan/[decimal]1000*$stressVolume*$principalScale
            $dp = $users*$unitDep/[decimal]1000
            $vol = $users*$unitVolume/[decimal]1000*([decimal]1-[decimal]0.02*$stress)
            $localSec = if ($j -eq 0) { $securedShare } elseif ($j -eq 3) { [decimal]0.22 } else { $securedShare*[decimal]0.55 }
            $sc = $ln*$localSec
            $country += @{Card=$cr; Loan=$ln; Secured=$sc; Deposit=$dp; Spend=$vol; Active=$users}
            $active += $users
            $target.Card += $cr; $target.Loan += $ln; $target.Secured += $sc; $target.Deposits += $dp
            $target.Network += $cr*$NetworkRatio[$j]
        }
        $gross = $target.Card+$target.Loan
        $target.Covered = $target.Deposits*$AssetLinkedFunding
        $target.OtherAsset = Blend $opening.OtherAsset ($target.Deposits*[decimal]0.0575) ([decimal]0.32)
        $target.OtherLiab = $q.Start.OtherLiab*$target.Deposits/$q.Start.Deposits
        $target.Reserves = $target.Deposits*$ReserveRatio
        $target.OperatingCash = $target.Deposits*(Blend ([decimal]0.230) ([decimal]0.175) $blend)
        $target.DTA = $gross*(Blend ([decimal]0.077) ([decimal]0.045) $blend + $stress*[decimal]0.006)
        $target.Allowance = $target.Card*($CreditAllowanceCard+$stress*[decimal]0.012) + $target.Loan*($CreditAllowanceLoan+$stress*[decimal]0.012)
        $target.RWA = Get-Rwa $target.Card $target.Loan $target.Secured $target.Deposits
        $capitalRate = (Blend $q.CapitalCoeff $P.EndCapitalRatio $blend) + $capShock
        $target.NWC = $target.RWA*$capitalRate+$target.DTA+$Goodwill
        $balance = Get-Capital $target $fixed $debt

        $periodLength = [decimal]1
        if ($i -eq 1) { $periodLength = $P1Fraction }
        $cols = [ordered]@{}
        foreach ($n in $q.Quarter.Keys) { $cols[$n] = [decimal]0 }
        $countryRev = @([decimal]0,[decimal]0,[decimal]0,[decimal]0)
        $cardCarryEnd = if ($Id -eq 'C') { [decimal]0.414 } else { [decimal]0.455 }
        $cardCarry = Blend ([decimal]0.403) $cardCarryEnd $riskSeason
        $cardYield = (Blend ([decimal]0.685) $s.CardYieldEnd $rateW) + $P.CardYieldShift*$riskSeason
        $loanYield = (Blend ([decimal]0.615) $s.LoanYieldEnd $rateW) + $P.LoanYieldShift*$riskSeason
        $secureYield = Blend ([decimal]0.249) ([decimal]0.206) $blend
        $assetYield = (Blend ([decimal]0.116) $s.MarketYieldEnd $rateW) + $P.TreasuryYieldShift*$riskSeason
        $depositRate = (Blend ([decimal]0.108) $s.DepositYieldEnd $rateW) + $P.DepositCostShift*$riskSeason
        $take = Blend ([decimal]0.01145) $s.CardTakeEnd $rateW
        $cardEcl = (Blend ([decimal]0.134) $s.LossEnd $blend) + $P.CreditLossShift*$riskSeason
        $unsecEcl = (Blend ([decimal]0.216) ([decimal]$s.LossEnd+[decimal]0.060) $blend) + $P.CreditLossShift*$riskSeason
        $secEcl = (Blend ([decimal]0.043) ([decimal]0.037) $blend) + $P.CreditLossShift*$riskSeason/[decimal]3
        $liquidStart = if ($i -eq 1) { $q.FYLiquidity } else { $priorCapital.Liquid }
        $avgLiquid = Mean $liquidStart $balance.Liquid
        $volTotal = [decimal]0
        $avgActive = [decimal]0
        for ($j=0; $j -lt 4; $j++) {
            $c = $country[$j]
            if ($i -eq 1) {
                $old = @{
                    Card=$q.FY.Card*$Start.Active[$j]*$Start.Card[$j]/[decimal]1000/[decimal]27.25
                    Loan=$q.FY.Loan*$Start.Active[$j]*$Start.Loan[$j]/[decimal]1000/[decimal]14.39
                    Secured=$q.FY.Secured*$Start.Active[$j]*$Start.Loan[$j]/[decimal]1000/[decimal]14.39
                    Deposit=$q.FY.Deposits*$Start.Active[$j]*$Start.Deposits[$j]/[decimal]1000/[decimal]47.39
                    Spend=$Start.Active[$j]*$Start.Purchase[$j]/[decimal]1000
                    Active=$Start.Active[$j]*[decimal]1.018
                }
            } else { $old = $prevCountry[$j] }
            $avgC = Mean $old.Card $c.Card
            $avgS = Mean $old.Secured $c.Secured
            $avgU = (Mean $old.Loan $c.Loan)-$avgS
            $avd = Mean $old.Deposit $c.Deposit
            $vol = Mean $old.Spend $c.Spend
            $users = Mean $old.Active $c.Active
            $priceIndex = @([decimal]1.022,[decimal]0.89,[decimal]0.95,[decimal]0.42)[$j]
            $secIndex = @([decimal]1,[decimal]0.89,[decimal]0.93,[decimal]0.62)[$j]
            $depIndex = @([decimal]1,[decimal]0.95,[decimal]0.78,[decimal]0.50)[$j]
            $cardPart = $avgC*$cardCarry*$cardYield*$priceIndex
            $unsecPart = $avgU*$loanYield*$priceIndex
            $secPart = $avgS*$secureYield*$secIndex
            $feePart = $vol*$take + $users*([decimal]7.6+[decimal]4.0*$blend)/[decimal]1000
            $cols.CardRev += $cardPart
            $cols.UnsecuredRev += $unsecPart
            $cols.SecuredRev += $secPart
            $cols.FeeRev += $feePart
            $countryRev[$j] = ($cardPart+$unsecPart+$secPart+$feePart)*$periodLength
            $cols.DepositCost += $avd*$depositRate*$depIndex
            $georisk = @([decimal]1,[decimal]1.08,[decimal]1.06,[decimal]0.60)[$j]
            # The convergence book already starts from a tighter risk appetite and more secured lending.
            $incrementalStress = if ($Id -eq 'C') { [decimal]0.83 } else { [decimal]1 }
            $addEcl = $StressP2AdditionalLoss*$stress*$incrementalStress
            $cols.ECL += ($avgC*($cardEcl+$addEcl)+$avgU*($unsecEcl+$addEcl)+$avgS*($secEcl+$addEcl/[decimal]3))*$georisk
            $avgActive += $users
            $volTotal += $vol
        }
        $cols.FloatRev = $avgLiquid*$assetYield
        $cols.OtherRev = (Blend ([decimal]0.12) ([decimal]0.08) $riskSeason) + $avgActive*[decimal]0.00035
        $cols.Revenue = $cols.CardRev+$cols.UnsecuredRev+$cols.SecuredRev+$cols.FloatRev+$cols.FeeRev+$cols.OtherRev
        $cols.OtherFunding = (Mean $opening.Covered $target.Covered)*(Blend ([decimal]0.068) ([decimal]0.056) $blend) +  $cols.Revenue*[decimal]0.022
        $cols.ECL += $cols.Revenue*$LossDragFastMix
        $cols.Txn = $volTotal*(Blend ([decimal]0.00264) ([decimal]0.00252) $blend)
        $serviceUnit = if ($Id -eq 'C') { Blend ([decimal]8) ([decimal]12.2) $blend } else { Blend ([decimal]8) ([decimal]10.0) $blend }
        $cols.Service = $avgActive*$serviceUnit/[decimal]1000
        $cols.Marketing = $cols.Revenue*(Blend ([decimal]0.017) ([decimal]0.013) $blend)
        $cols.CashOverhead = $cols.Revenue*((Blend ([decimal]0.095) $s.ExpenseEnd $blend) + $P.VariableOverheadShift*$riskSeason)
        $cols.SBC = $cols.Revenue*(Blend ([decimal]0.0185) ([decimal]0.0155) $blend)
        $cols.DA = $fixed*[decimal]0.19 + $cols.Revenue*[decimal]0.002
        $cols.Capex = $cols.Revenue*((Blend ([decimal]0.019) ([decimal]0.016) $blend)+$P.SoftwareCapexShift*$riskSeason)
        $cols.Op = $cols.Revenue - $cols.DepositCost - $cols.OtherFunding - $cols.ECL - $cols.Txn -
            $cols.Service - $cols.Marketing - $cols.CashOverhead - $cols.SBC - $cols.DA
        foreach ($key in @($cols.Keys)) {
            $cols[$key] *= $periodLength
            if ($i -eq 1) { $cols[$key] += $q.Quarter[$key]*$Rest }
        }
        # Treasury and small non-country income are apportioned to countries by average deposits.
        for ($j=0; $j -lt 4; $j++) {
            $depWeight = $country[$j].Deposit/$target.Deposits
            $countryRev[$j] += ($cols.FloatRev+$cols.OtherRev)*$depWeight
            if ($i -eq 1) {
                $countryRev[$j] += ($q.Quarter.Revenue-$q.Quarter.FloatRev-$q.Quarter.OtherRev)*$Rest*$depWeight
            }
        }
        $rev = $cols.Revenue
        if ($i -eq $s.PreFade) {
            $frozen = @{
                Margin=$cols.Op/$rev; DA=$cols.DA/$rev; Capex=$cols.Capex/$rev; WC=$target.NWC/$rev
            }
        }
        if ($Freeze -and $i -gt $s.PreFade) {
            $cols.Op = $rev*$frozen.Margin
            $cols.DA = $rev*$frozen.DA
            $cols.Capex = $rev*$frozen.Capex
            $target.NWC = $rev*$frozen.WC
        }
        $otherReinvestment = [decimal]0
        $wc = $target.NWC - $opening.NWC
        $netInvestment = $cols.Capex-$cols.DA+$wc+$otherReinvestment
        $borrow = if ($NoDebt) { [decimal]0 } else { $L*$netInvestment }
        $finRate = Blend ([decimal]0.136) ([decimal]0.101) $blend
        $fin = $debt*$finRate
        if ($i -eq 1) {
            $fin = $debt*($Q4Rates.Bills*$Rest*$StartQuarterFraction+$finRate*$P1Fraction)
        }
        $taxLawPhase = if ($i -eq 1) { [decimal]0 } elseif ($i -eq 2) { [decimal]0.93 } else { [decimal]1 }
        $effectiveTax = (Blend ([decimal]0.239) $s.TaxEnd $blend) + $P.EndTaxShift*$taxLawPhase
        $nci = $rev*[decimal]0.00015
        $tax = ($cols.Op-$fin)*$effectiveTax
        if ($i -eq 1) {
            $stubEbt = $q.Quarter.Op*$Rest-$debt*$Q4Rates.Bills*$Rest*$StartQuarterFraction
            $tax = $stubEbt*$Q4Rates.Taxes + ($cols.Op - $fin - $stubEbt)*$effectiveTax
        }
        $ni = $cols.Op-$fin-$tax-$nci
        $cash = $ni-$netInvestment+$borrow
        $fixed += $cols.Capex-$cols.DA
        $debt += $borrow
        $priorCapital = Get-Capital $target $fixed $debt
        $openEq = if ($history.Count -eq 0) { $startNwc + $q.StartFixed - $q.StartDebt } else { $history[$history.Count-1].Equity }
        if ([math]::Abs($priorCapital.Equity - ($openEq+$ni-$cash)) -gt [decimal]0.000001) { throw 'Common capital roll-forward failed.' }
        $df *= [decimal]1 / ([decimal]1+$r)
        $pv += $cash*$df
        $growth = if ($i -eq 1) { [decimal]0 } else { $rev/$priorRevenue-[decimal]1 }
        $history.Add([pscustomobject]@{
            ID=$Id; P=$i; End=$Date.AddYears($i).ToString('yyyy-MM-dd'); Active=$avgActive; ActiveEnd=$active; Spend=$volTotal
            Brazil=$countryRev[0]; Mexico=$countryRev[1]; Colombia=$countryRev[2]; Global=$countryRev[3]
            CardRev=$cols.CardRev; UnsecuredRev=$cols.UnsecuredRev; SecuredRev=$cols.SecuredRev; FloatRev=$cols.FloatRev
            Fees=$cols.FeeRev; OtherRev=$cols.OtherRev; Revenue=$rev; Growth=$growth*[decimal]100
            DepCost=$cols.DepositCost; OtherFunding=$cols.OtherFunding; ECL=$cols.ECL; Txn=$cols.Txn
            Service=$cols.Service; Marketing=$cols.Marketing; Overhead=$cols.CashOverhead; SBC=$cols.SBC
            DA=$cols.DA; Capex=$cols.Capex; Op=$cols.Op; Margin=$cols.Op/$rev*[decimal]100
            Interest=$fin; Tax=$tax; NI=$ni; NIAdjNCI=$nci; WC=$wc; OtherInvestment=$otherReinvestment
            NetInvestment=$netInvestment; Borrow=$borrow; CashFlow=$cash; PV=$cash*$df
            Card=$target.Card; Unsecured=$target.Loan-$target.Secured; Secured=$target.Secured; Credit=$priorCapital.Gross
            NetCredit=$priorCapital.Net; Allowance=$target.Allowance; Cash=$target.OperatingCash; Securities=$priorCapital.Securities
            Reserves=$target.Reserves; Liquid=$priorCapital.Liquid; OpOtherAssets=$target.OtherAsset+$Goodwill
            Fixed=$fixed; DTA=$target.DTA; Assets=$priorCapital.Assets; Deposits=$target.Deposits; Network=$target.Network
            LinkedFunding=$target.Covered; OpOtherLiab=$target.OtherLiab; Debt=$debt; Equity=$priorCapital.Equity
            RWA=$target.RWA; NWC=$target.NWC; Invested=$priorCapital.Invested; BalanceCheck=$priorCapital.Reconciliation
            DepositRate=$depositRate; FloatYield=$assetYield; CardYield=$cardYield; UnsecuredYield=$loanYield
            ECLRate=$cols.ECL/(Mean ($opening.Card+$opening.Loan) $gross); StatTaxRate=$effectiveTax
        })
        $priorRevenue = $rev
        $prevCountry = $country
        $opening = $target
    }
    $last = $history[$history.Count-1]
    $returnNew = if ($s.CarryMoat) { $r+$P.TerminalMoatSpread } else { $r }
    $termRevenue = $last.Revenue*([decimal]1+$g)
    $termOp = $last.Op*([decimal]1+$g)
    $termTaxRate = $last.StatTaxRate
    $termNopat = $termOp*([decimal]1-$termTaxRate)
    $termInterest = $last.Debt*(Blend ([decimal]0.136) ([decimal]0.101) ([decimal]1))
    $termNi = ($termOp-$termInterest)*([decimal]1-$termTaxRate)-$termRevenue*[decimal]0.00015
    $termInvestment = $g/$returnNew*$termNopat
    $termBorrow = if ($NoDebt) { [decimal]0 } else { $L*$termInvestment }
    $terminalCash = $termNi-$termInvestment+$termBorrow
    $tv = $terminalCash/($r-$g)
    $pvTV = $tv*$df
    $unfloored = ($pv+$pvTV+$q.Excess)/$ShareCount
    return [pscustomobject]@{
        ID=$Id; Name=$s.Name; Probability=$s.Probability; Series=$history; Quarter=$q.Quarter; Open=$q
        R=$returnNew; Reinvest=$g/$returnNew; TermRevenue=$termRevenue; NOPAT=$termNopat; TermNI=$termNi
        TermInvestment=$termInvestment; TermBorrow=$termBorrow; TermCF=$terminalCash; TV=$tv; PVTerminal=$pvTV
        PVExplicit=$pv; Excess=$q.Excess; Unfloored=$unfloored; PerShare=[math]::Max([decimal]0,$unfloored)
    }
}
function Get-Weighted($P, [decimal]$Shift=0, [bool]$NoDebt=$false, [bool]$Freeze=$false) {
    $total = [decimal]0
    foreach ($id in $Scenarios.Keys) {
        $o = Get-Forecast $id $P $Shift $NoDebt $Freeze
        $total += $o.PerShare*$o.Probability
    }
    return $total + [decimal]0.03*$Recovery/$ShareCount
}
function Clone-Inputs($P) {
    $copy = [ordered]@{}
    foreach ($k in $P.Keys) { $copy[$k] = $P[$k] }
    return $copy
}
if ([decimal]100*[decimal]1.1*[decimal]1.1 -ne [decimal]121) { throw 'Decimal arithmetic failed.' }
if ($InitOnly) { return }
if ($Parameter) {
    if (-not $Inputs.Contains($Parameter)) { throw "Unknown assumption $Parameter" }
    $Inputs[$Parameter] = $ParameterValue
}
if ($Rank) {
    $base = Get-Weighted $Inputs
    $ranks = foreach ($key in $TestRanges.Keys) {
        $p = Clone-Inputs $Inputs
        $p[$key] = [decimal]$TestRanges[$key][0]
        $lo = Get-Weighted $p
        $p[$key] = [decimal]$TestRanges[$key][1]
        $hi = Get-Weighted $p
        [pscustomobject]@{
            Assumption=$key; Base=$Inputs[$key]; Low=$TestRanges[$key][0]; High=$TestRanges[$key][1]
            LowValue=$lo; HighValue=$hi; Span=[math]::Abs($hi-$lo); Baseline=$base
        }
    }
    $ranks = @($ranks | Sort-Object Span -Descending)
    $ranks | Format-Table -AutoSize
    if ($Export) { $ranks | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-ranges.csv') }
    return
}
$ids = if ($Scenario -eq 'All') { $Scenarios.Keys } else { @($Scenario) }
$weighted = [decimal]0
$report = [System.Collections.Generic.List[string]]::new()
$sum = [System.Collections.Generic.List[object]]::new()
$q = Get-Quarter $Inputs
'Rate {0:P4}; g {1:P2}; L {2:P6}; exact L {3}; excess {4:F6}; Q4 revenue {5:F6}; Q4 NI {6:F6}; Days Q4 elapsed {7}; successor days {8}' -f ($Treasury+$ERP+$RateShift),$Inputs.Growth,$L,$L,$q.Excess,$q.Quarter.Revenue,$q.Quarter.NI,($Date-$DateQ3).Days,$P1Days
if ($Export) {
    [pscustomobject]$q.Quarter | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-q4.csv')
    (Get-Capital $q.Start $q.StartFixed $q.StartDebt) | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-opening.csv')
}
foreach ($id in $ids) {
    $result = Get-Forecast $id $Inputs $RateShift $NoNewBorrowing.IsPresent $HoldRatios.IsPresent
    $weighted += $result.PerShare*$result.Probability
    $low = Get-Forecast $id $Inputs ([decimal]-0.01) $false $false
    $high = Get-Forecast $id $Inputs ([decimal]0.01) $false $false
    $none = Get-Forecast $id $Inputs ([decimal]0) $true $false
    $pre = Get-Forecast $id $Inputs ([decimal]0) $false $true
    $row = [pscustomobject]@{
        ID=$id; Name=$result.Name; Prob=$result.Probability; Value=$result.PerShare; Raw=$result.Unfloored
        Explicit=$result.PVExplicit; TerminalPV=$result.PVTerminal; Excess=$result.Excess; Return=$result.R
        Reinvest=$result.Reinvest; TermRev=$result.TermRevenue; NOPAT=$result.NOPAT; TermNI=$result.TermNI
        TermInvestment=$result.TermInvestment; TermDebt=$result.TermBorrow; TermCF=$result.TermCF; TermValue=$result.TV
        RateMinus=$low.PerShare; RatePlus=$high.PerShare; NoBorrow=$none.PerShare; PreFade=$pre.PerShare
    }
    $sum.Add($row)
    if ($Export) {
        $result.Series | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-$id.csv")
    }
    $report.Add("## $id")
    $groups = @(
        ,@('P','Active','Brazil','Mexico','Colombia','Global','CardRev','UnsecuredRev','SecuredRev','FloatRev','Fees','OtherRev','Revenue','Growth')
        ,@('P','DepCost','OtherFunding','ECL','Txn','Service','Marketing','Overhead','SBC','DA','Op','Margin','Interest','Tax','NI')
        ,@('P','NetCredit','Cash','Securities','Reserves','OpOtherAssets','DTA','Fixed','Assets','Deposits','Network','LinkedFunding','OpOtherLiab','Debt','Equity','RWA')
        ,@('P','NI','DA','Capex','WC','OtherInvestment','Borrow','CashFlow','PV','Invested')
    )
    foreach ($cols in $groups) {
        $report.Add('| '+($cols -join ' | ')+' |')
        $report.Add('| '+(@($cols | ForEach-Object {'---:'}) -join ' | ')+' |')
        foreach ($line in $result.Series) { $report.Add((Format-Row $line $cols)) }
        $report.Add('')
    }
}
if ($Scenario -eq 'All') {
    $sum.Add([pscustomobject]@{
        ID='D'; Name='Forced resolution'; Prob=[decimal]0.03; Value=$Recovery/$ShareCount; Raw=$ResolutionRaw/$ShareCount
        Explicit=0; TerminalPV=0; Excess=0; Return=0; Reinvest=0; TermRev=0; NOPAT=0; TermNI=0
        TermInvestment=0; TermDebt=0; TermCF=0; TermValue=0; RateMinus=$Recovery/$ShareCount
        RatePlus=$Recovery/$ShareCount; NoBorrow=$Recovery/$ShareCount; PreFade=$Recovery/$ShareCount
    })
    $weighted += [decimal]0.03*$Recovery/$ShareCount
}
'Weighted value {0:F6}' -f $weighted
$sum | Format-Table ID,Prob,Value,Raw,Explicit,TerminalPV,Return,RateMinus,RatePlus,NoBorrow,PreFade -AutoSize
if ($Export) {
    $sum | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-valuation.csv')
    $report | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.md')
}




