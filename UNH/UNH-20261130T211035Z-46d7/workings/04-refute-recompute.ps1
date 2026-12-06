$ErrorActionPreference = 'Stop'

# USD billions and billions of shares. Rates in the curve inputs are percentages.
# Filing inputs are from UNH's FY2025 10-K and Q3 2026 10-Q. Case inputs
# transcribe the operating and capital assumptions in 03-model.md, not its outputs.
$treasury = [decimal]0.0493
$premium = [decimal]0.0441
$shareCount = [decimal]0.901022611
$terminalReturn = [decimal]0.105
$cashTax = [decimal]0.22
$initialTax = [decimal]0.21
$minorityRevenueRate = [decimal]0.0017
$sbcRevenueRate = [decimal]0.00225
$propertyDepreciationShare = [decimal]0.62
$parentCash = [decimal]1.200
$minimumCash = [decimal]1.200
$fundedDebt = [decimal]74.331
$seller = [decimal]1.500
$equityAndRedeemable = [decimal]104.129 + [decimal]1.416
$property = [decimal]10.950
$filedAssets = [decimal]312.782
$filedLiabilities = [decimal]207.237
$workingAssets = [decimal]20.543 + [decimal]27.577
$workingLiabilities = [decimal]39.352 + [decimal]39.560 + [decimal]3.397
$quarters = @([decimal]1, [decimal]3, [decimal]6, [decimal]10)
$holdPeriod = 6
$fiscal26ActualSegment = [decimal[]]@(258.612,70.491,16.001,113.955)
$fiscal26ActualCommon = [decimal]15.874
$guidanceCommonFloor = [decimal]17.650
$q4Revenue = [decimal[]]@(82.5,22.8,5.7,40.5)
$q4Affiliate = [decimal[]]@(0,0.620,0.635,0.605)
$q4DirectRate = [decimal[]]@(0.885,0.838,0.582,0.910)
$q4Margin = [decimal[]]@(0.0055,0.010,0.19,0.046)
$q4Rate = [decimal]0.051
$q4Capex = [decimal]1.05
$q4DA = [decimal]1.10
$q4Working = [decimal]0.10
$q4Other = [decimal]1.05
$probability = [ordered]@{ A=[decimal]0.50; B=[decimal]0.20; C=[decimal]0.20; D=[decimal]0.06; E=[decimal]0.03; F=[decimal]0.01 }
$terminalGrowth = @{ A=[decimal]0.030; B=[decimal]0.033; C=[decimal]0.025; D=[decimal]0.0275; E=[decimal]0.0285 }

# Rows specify volume, price, direct costs and overhead, in that order for U/H/I/R.
$baseSegments = @(
    '-.8 .9 1.4 .5 | 4.7 4.3 3.4 2.8 | 85.35 85 84.6 85.1 | 10.75 10.5 10.3 10.2'
    '-4 1.8 2 .6 | 3.8 3.8 3.3 2.7 | 82 81 80 80.8 | 15 14.5 14.4 14.9'
    '1.4 2.5 2.2 .8 | 2.2 2.7 2.5 2.3 | 58 57 56.5 57.2 | 22 21.4 21 21.9'
    '.1 1 1.2 .8 | 4.3 3.6 3.2 2.6 | 91.6 91.4 91 91.45 | 4.3 4.3 4.3 4.45'
)
$segmentCurves = @{
    A=$baseSegments
    B=@(
        '.2 2.3 2.4 .9 | 4.7 4.4 3.6 2.8 | 85.3 84.7 84.1 84.7 | 10.75 10.5 10.3 10.2'
        '-2 5 5 1.1 | 3.8 4.2 3.7 2.9 | 81.9 79.8 78.3 79.5 | 15 14.9 14.7 14.6'
        '1.4 3.2 2.6 1.2 | 2.2 2.8 2.5 2.4 | 58 57 56.5 57.2 | 22 21.4 21 21.9'
        '.4 2 2 1 | 4.3 3.7 3.4 2.7 | 91.6 91.4 91 91.45 | 4.3 4.3 4.3 4.45'
    )
    C=@(
        '-2 -5.5 -.2 .1 | 4.3 2.3 3.3 2.7 | 85.65 87 86.35 86.3 | 10.75 10.65 10.55 10.5'
        '-5 -6 0 .3 | 3.8 2.1 3.1 2.5 | 82.5 84.2 82.7 82.7 | 15.1 15.3 14.9 14.5'
        '.8 1.4 1.8 .7 | 2.2 2.4 2.3 2.1 | 58 57 56.5 57.2 | 22 21.4 21 21.9'
        '-.6 -2.6 .8 .6 | 4.2 3 3 2.5 | 91.6 91.4 91 91.45 | 4.35 4.5 4.45 4.45'
    )
    D=@($baseSegments[0], $baseSegments[1], $baseSegments[2],
        '-.5 -4.5 -.2 .5 | 3.9 -2.5 2.3 2.3 | 91.65 92.4 92 92.05 | 4.35 5.4 5.1 5.3')
    E=@($baseSegments[0], $baseSegments[1],
        '.7 -4.5 -.5 .3 | 2 .5 1.1 2 | 58.1 60.4 60 60.1 | 22 24.3 23.7 23.8', $baseSegments[3])
}
# Company working capital, capex, D&A, other outlays and financing coupon.
$corporateCurves = @{
    A='-7.50 -7.40 -7.40 -7 | .82 .85 .85 .83 | .935 .920 .900 .870 | .95 .95 .90 .90 | 5.10 5.15 5.25 5.25'
    B='-7.50 -7.40 -7.30 -6.90 | .85 .94 .96 .90 | .940 .950 .960 .920 | 1.10 1.25 1.20 1.15 | 5.10 5.15 5.20 5.20'
    C='-7.35 -6.50 -6.10 -6 | .83 .86 .83 .80 | .940 .930 .900 .850 | 1.10 1.15 .85 .79 | 5.15 5.80 5.70 5.60'
    D='-7.50 -7.10 -7 -6.70 | .83 .90 .87 .83 | .940 .950 .910 .880 | .95 1.05 .90 .85 | 5.10 5.45 5.45 5.40'
    E='-7.50 -7.35 -7.30 -6.90 | .85 .95 .91 .86 | .940 .980 .960 .900 | .95 1.10 .95 .90 | 5.10 5.35 5.35 5.35'
}
$affiliateCurves = @{
    A='0 0 0 0 | 62 62 62 62 | 63.5 63.5 63.5 63.5 | 60.5 60.5 60.5 60.5'
    B='0 0 0 0 | 62 60 58 58 | 63.5 63.5 63.5 63.5 | 60.5 60.5 60.5 60.5'
    C='0 0 0 0 | 61.6 58 58 59 | 63.5 62 62 62 | 60 57 58 59'
    D='0 0 0 0 | 62 62 62 62 | 63.5 63.5 63.5 63.5 | 60.5 63.5 64.5 64.5'
    E='0 0 0 0 | 62 62 62 62 | 63.5 68 70 69 | 60.5 60.5 60.5 60.5'
}

# Historical line ordering: FY25, first nine months 2025, first nine months 2026.
$historical = [ordered]@{
    Revenue=@(447.567,334.352,336.447); Premium=@(352.229,263.418,261.595)
    Medical=@(313.995,231.954,225.829); EBIT=@(18.964,18.584,23.544)
    Interest=@(4.002,3.028,2.880); ConsolidatedIncome=@(12.807,12.589,16.451)
    CommonIncome=@(12.056,12.046,15.874); AdjustedEBIT=@(21.716,18.584,23.208)
    DA=@(4.361,3.244,3.142); SBC=@(0.971,0.795,0.843); CFO=@(19.697,18.589,25.087)
    Capex=@(3.622,2.674,2.421); Purchases=@(4.509,4.436,1.538)
    Disposals=@(0.561,0.214,1.113); OrdinaryLoanIssues=@(4.795,3.282,4.533)
    OrdinaryLoanPayments=@(1.980,0.994,2.301); CyberLoanPayments=@(1.680,1.543,0.282)
}
$workingCashChanges = @(
    '-.764 -4.606 5.824 1.665 .163'
    '.065 -3.105 6.178 -.417 .056'
    '2.560 1.736 -.049 .088 -.008'
)
$distressHaircuts = [decimal[]]@(0.97,0.85,0.60,0.25)
$distressAssets = [decimal[]]@(
    ([decimal]25.845 + [decimal]2.704 + [decimal]58.064)
    ($workingAssets + [decimal]8.926 + [decimal]24.822)
    $property
    ([decimal]112.974 + [decimal]20.377)
)
$distressCosts = [decimal]2.50
$noncontrollingEquity = [decimal]6.033
$preferredMinority = [decimal]1.416
$distressYear = 3
# Cigna Forms 10-K (FY25) and 10-Q (Sep. 2025 and Sep. 2026).
# Operating income order: FY25, first nine months 2025, first nine months 2026.
$peerOperating = [decimal[]]@(9.200,6.855,7.430)
$peerDecember = [decimal[]]@(73.215,73.337)
$peerSeptember = [decimal[]]@(
    ([decimal]3.093 + [decimal]30.947 + [decimal]42.014)
    ([decimal]2.293 + [decimal]28.849 + [decimal]43.722)
)

function Confirm-Near([decimal]$actual, [decimal]$expected, [string]$name) {
    if ([math]::Abs($actual - $expected) -gt [decimal]0.0000001) {
        throw "${name}: $actual differs from $expected"
    }
}

# A 10% investment repaying $121 after two years has a PV of $100.
$factorCheck = [decimal]1
1..2 | ForEach-Object { $factorCheck *= [decimal]1.10 }
Confirm-Near ([decimal]121 / $factorCheck) 100 'Known discount calculation'

function Get-Sum([decimal[]]$values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += $value }
    return $total
}

function Read-Curves([string]$specification, [int]$year) {
    $right = 1
    while ($year -gt $quarters[$right]) { $right++ }
    $left = $right - 1
    foreach ($line in ($specification -split '\|')) {
        $points = [decimal[]]($line.Trim() -split '\s+')
        $weight = ([decimal]$year - $quarters[$left]) / ($quarters[$right] - $quarters[$left])
        (($points[$left] * (1 - $weight)) + ($points[$right] * $weight)) / 100
    }
}

$rate = $treasury + $premium
$excessCash = $parentCash - $minimumCash
$investedCapital = $filedAssets - ($filedLiabilities - $fundedDebt - $seller) - $excessCash
Confirm-Near $investedCapital ($fundedDebt + $seller + $equityAndRedeemable - $excessCash) 'Filed capital'
$leverage = ($fundedDebt + $seller) / $investedCapital
$totalProbability = Get-Sum ([decimal[]]@($probability.Values))
Confirm-Near $totalProbability 1 'Probabilities'

$ttm = [ordered]@{}
foreach ($line in $historical.Keys) {
    $inputValues = [decimal[]]$historical[$line]
    $ttm[$line] = $inputValues[2] + ($inputValues[0] - $inputValues[1])
}
$periodWC = foreach ($component in $workingCashChanges) {
    -(Get-Sum ([decimal[]]($component -split ' ')))
}
$ttm.WorkingCapital = $periodWC[2] + ($periodWC[0] - $periodWC[1])
$ttm.OrdinaryLoans = $ttm.OrdinaryLoanIssues - $ttm.OrdinaryLoanPayments
$ttm.CyberLoans = -$ttm.CyberLoanPayments
$ttm.MedicalRatio = $ttm.Medical / $ttm.Premium
$ttm.GaapMargin = $ttm.EBIT / $ttm.Revenue
$ttm.AdjustedMargin = $ttm.AdjustedEBIT / $ttm.Revenue
$peerTrailingEBIT = $peerOperating[0] - $peerOperating[1] + $peerOperating[2]
$peerAverageCapital = (Get-Sum $peerSeptember) / 2
$peerFY2025ROIC = $peerOperating[0] * (1 - $cashTax) / ((Get-Sum $peerDecember) / 2)
$peerAfterSaleROIC = $peerTrailingEBIT * (1 - $cashTax) / $peerAverageCapital

$q4External = [decimal]0
$q4EBIT = [decimal]0
$fiscal26Segment = for ($i=0; $i -lt 4; $i++) {
    $q4External += $q4Revenue[$i] * (1 - $q4Affiliate[$i])
    $q4EBIT += $q4Revenue[$i] * $q4Margin[$i]
    $q4Revenue[$i] + $fiscal26ActualSegment[$i]
}
$q4Common = ($q4EBIT - $fundedDebt * $q4Rate / 4) * (1 - $initialTax) - $q4External * $minorityRevenueRate
$elapsed = [decimal]2 / 3
$q4NetInvestment = $q4Capex - $q4DA + $q4Working + $q4Other
$openingWC = $workingAssets - $workingLiabilities + $elapsed * $q4Working
$openingProperty = $property + $elapsed * ($q4Capex - $q4DA * $propertyDepreciationShare)
$openingOther = $investedCapital - ($workingAssets - $workingLiabilities) - $property +
    $elapsed * ($q4Other - $q4DA * (1 - $propertyDepreciationShare) + $q4Common - $q4NetInvestment)
$openingEquity = $equityAndRedeemable + $elapsed * $q4Common
Confirm-Near ($openingWC + $openingProperty + $openingOther) ($fundedDebt + $seller + $openingEquity) 'November opening'

function Measure-Case([string]$id, [decimal]$discountRate, [decimal]$debtShare, [array]$reference) {
    $segmentRevenue = $fiscal26Segment.Clone()
    $g = $terminalGrowth[$id]
    $loan = $fundedDebt
    $oldWorking = $openingWC
    $ppe = $openingProperty
    $otherCapital = $openingOther
    $equity = $openingEquity
    $discount = [decimal]1
    $periodValue = [decimal]0
    $rows = @(for ($year=1; $year -le 10; $year++) {
        $group = $ebit = $direct = $overhead = [decimal]0
        $affiliates = @(Read-Curves $affiliateCurves[$id] $year)
        $workingRate, $capexRate, $daRate, $otherRate, $coupon = Read-Curves $corporateCurves[$id] $year
        $runFraction = [decimal]1
        $stubFraction = [decimal]0
        $sellerCash = [decimal]0
        $tax = $cashTax
        if ($year -le 2) { $tax = $initialTax }
        if ($year -eq 1) {
            $runFraction = [decimal]11 / 12
            $stubFraction = [decimal]1 / 3
            $sellerCash = $seller
        }
        for ($i=0; $i -lt 4; $i++) {
            $volume, $price, $costRate, $expenseRate = Read-Curves $segmentCurves[$id][$i] $year
            $run = $segmentRevenue[$i] * $runFraction * (1 + $volume) * (1 + $price)
            $stub = $q4Revenue[$i] * $stubFraction
            $segmentRevenue[$i] = $run + $stub
            $internal = $run * $affiliates[$i] + $stub * $q4Affiliate[$i]
            $group += $run + $stub - $internal
            $direct += $run * $costRate + $stub * $q4DirectRate[$i] - $internal
            $overhead += $run * $expenseRate + $stub * (1 - $q4DirectRate[$i] - $q4Margin[$i])
            $ebit += $run * (1 - $costRate - $expenseRate) + $stub * $q4Margin[$i]
        }
        Confirm-Near ($group - $direct - $overhead) $ebit "$id P$year segment and group EBIT"
        $frozen = $reference.Count -ne 0 -and $year -gt $holdPeriod
        if ($frozen) {
            $anchor = $reference[$holdPeriod-1]
            $ebit = $group * $anchor.Margin
            $workingRate = $anchor.Working / $anchor.Revenue
            $capexRate = $anchor.Capex / $anchor.Revenue
            $daRate = $anchor.DA / $anchor.Revenue
        }
        $runGroup = $group - $stubFraction * $q4External
        $capitalExpenditures = $runGroup * $capexRate + $stubFraction * $q4Capex
        $depreciation = $runGroup * $daRate + $stubFraction * $q4DA
        $working = $group * $workingRate
        $workingMove = $working - $oldWorking
        $other = $runGroup * $otherRate + $stubFraction * $q4Other
        $baseInvestment = $capitalExpenditures - $depreciation + $workingMove
        $nopat = $ebit * (1 - $tax)
        if ($year -gt $holdPeriod) {
            $w = [decimal]($year - $holdPeriod) / (10 - $holdPeriod)
            $other = (1 - $w) * $other + $w * ($g * $nopat / $terminalReturn - $baseInvestment)
        }
        if ($frozen) { $other = $reference[$year-1].Other }
        $investment = $baseInvestment + $other
        $borrowing = $debtShare * $investment
        $netBorrowing = $borrowing - $sellerCash
        $interest = $loan * $coupon
        $net = $nopat - $interest * (1 - $tax) - $group * $minorityRevenueRate
        $ownerCash = $net - $investment + $netBorrowing
        Confirm-Near $ownerCash ($net + $depreciation - $capitalExpenditures - $workingMove - $other + $netBorrowing) "$id P$year FCFE"
        $loan += $borrowing
        $equity += $net - $ownerCash
        $ppe += $capitalExpenditures - $depreciation * $propertyDepreciationShare
        $otherCapital += $other - $depreciation * (1 - $propertyDepreciationShare)
        $assetSide = $working + $ppe + $otherCapital
        Confirm-Near $assetSide ($loan + $equity) "$id P$year balance sheet"
        $discount *= 1 + $discountRate
        $periodValue += $ownerCash / $discount
        $oldWorking = $working
        [pscustomobject]@{
            Year=$year; Revenue=$group; EBIT=$ebit; Margin=$ebit/$group; SBC=$group*$sbcRevenueRate
            Common=$net; Capex=$capitalExpenditures; DA=$depreciation; Working=$working
            WCMove=$workingMove; Other=$other; NetI=$investment; NetBorrow=$netBorrowing
            Cash=$ownerCash; Assets=$assetSide; Debt=$loan; Equity=$equity; Coupon=$coupon
        }
    })
    $end = $rows[-1]
    $terminalEBIT = $end.EBIT * (1 + $g)
    $terminalNOPAT = $terminalEBIT * (1 - $cashTax)
    $terminalInterest = $end.Debt * $end.Coupon
    $terminalCommon = $terminalNOPAT - $terminalInterest * (1 - $cashTax) - $end.Revenue * (1 + $g) * $minorityRevenueRate
    $terminalNetInvestment = $g * $terminalNOPAT / $terminalReturn
    $terminalDebtChange = $debtShare * $terminalNetInvestment
    $terminalFlow = $terminalCommon - $terminalNetInvestment + $terminalDebtChange
    $terminal = $terminalFlow / ($discountRate - $g)
    $terminalPV = $terminal / $discount
    $unfloored = ($periodValue + $terminalPV + $excessCash) / $shareCount
    [pscustomobject]@{
        Rows=$rows; P1=$rows[0]; P10=$end; PV10=$periodValue; TVPV=$terminalPV
        TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalCommon=$terminalCommon
        TerminalI=$terminalNetInvestment; TerminalDebtChange=$terminalDebtChange; TerminalFCFE=$terminalFlow
        Terminal=$terminal; Unfloored=$unfloored; Value=[math]::Max([decimal]0,$unfloored)
    }
}

$recovered = [decimal]0
for ($i=0; $i -lt $distressAssets.Count; $i++) {
    $recovered += $distressAssets[$i] * $distressHaircuts[$i]
}
Confirm-Near (Get-Sum $distressAssets) $filedAssets 'Distress assets coverage'
$claims = $filedLiabilities + $preferredMinority + $noncontrollingEquity + $distressCosts

function Measure-Distress([decimal]$discountRate) {
    $factor = [decimal]1
    for ($year=1; $year -le $distressYear; $year++) { $factor *= 1 + $discountRate }
    return ($recovered - $claims) / $shareCount / $factor
}

[pscustomobject]@{
    R=$rate; Shares=$shareCount; Excess=$excessCash; Capital=$investedCapital; DebtShare=$leverage
    Q4Revenue=$q4External; Q4EBIT=$q4EBIT; Q4Common=$q4Common
    FullYearCommon=$fiscal26ActualCommon+$q4Common
    Q4GuidanceFloor=$guidanceCommonFloor-$fiscal26ActualCommon
    PeerFY25ROIC=$peerFY2025ROIC; PeerTrailingEBIT=$peerTrailingEBIT
    PeerTrailingAverageCapital=$peerAverageCapital; PeerAfterSaleROIC=$peerAfterSaleROIC
    TTM=$ttm
} | ConvertTo-Json -Depth 4

$weighted = [decimal]0
foreach ($id in @('A','B','C','D','E')) {
    $base = Measure-Case $id $rate $leverage @()
    $low = Measure-Case $id ($rate - [decimal]0.01) $leverage @()
    $high = Measure-Case $id ($rate + [decimal]0.01) $leverage @()
    $zeroDebt = Measure-Case $id $rate 0 @()
    $freeze = Measure-Case $id $rate $leverage $base.Rows
    $weighted += $base.Value * $probability[$id]
    [pscustomobject]@{
        ID=$id; Probability=$probability[$id]; IndependentlyDerived=$base.Value
        Low=$low.Value; High=$high.Value; NoNewDebt=$zeroDebt.Value; Frozen=$freeze.Value
        P1Revenue=$base.P1.Revenue; P1EBIT=$base.P1.EBIT; P1Income=$base.P1.Common
        P1I=$base.P1.NetI; P1Debt=$base.P1.NetBorrow; P1FCFE=$base.P1.Cash
        P10Revenue=$base.P10.Revenue; P10Margin=$base.P10.Margin
        P10Growth=$base.P10.Revenue/$base.Rows[8].Revenue-1
        P10Debt=$base.P10.Debt; P11AftertaxEBIT=$base.TerminalNOPAT; P11I=$base.TerminalI
        P11NewDebt=$base.TerminalDebtChange; P11Cash=$base.TerminalFCFE; Terminal=$base.Terminal
        PV10=$base.PV10; PVTerminal=$base.TVPV
        P6Margin=$base.Rows[5].Margin
        SixToTenIncrementalMargin=($base.P10.EBIT-$base.Rows[5].EBIT)/($base.P10.Revenue-$base.Rows[5].Revenue)
        SmallestOwnerCash=($base.Rows | Sort-Object Cash | Select-Object -First 1).Cash
        DebtIncreaseAtG=$base.P10.Debt * $terminalGrowth[$id]
    } | ConvertTo-Json
    $base.Rows | Format-Table Year,@{e={'{0:F2}' -f $_.Revenue};l='Revenue'},
        @{e={'{0:F2}' -f $_.EBIT};l='EBIT'},@{e={'{0:F2}' -f $_.Common};l='Common'},
        @{e={'{0:F2}' -f $_.NetI};l='NetI'},@{e={'{0:F2}' -f $_.NetBorrow};l='NetBorrow'},
        @{e={'{0:F2}' -f $_.Cash};l='Cash'},@{e={'{0:F2}' -f $_.Assets};l='Assets'},
        @{e={'{0:F2}' -f $_.Debt};l='Debt'},@{e={'{0:F2}' -f $_.Equity};l='Equity'} | Out-String -Width 130
}
$rawDistress = Measure-Distress $rate
$commonRecovery = [math]::Max([decimal]0, $rawDistress)
$weighted += $commonRecovery * $probability.F
[pscustomobject]@{
    ID='F'; Probability=$probability.F; GrossRecovery=$recovered; Claims=$claims
    Raw=$rawDistress; Value=$commonRecovery
    Low=[math]::Max([decimal]0,(Measure-Distress ($rate-[decimal]0.01)))
    High=[math]::Max([decimal]0,(Measure-Distress ($rate+[decimal]0.01)))
    WeightedValue=$weighted; ProbabilitySum=$totalProbability
} | ConvertTo-Json

