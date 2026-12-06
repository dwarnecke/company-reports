$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Sourced constants. Tencent figures are CNY millions unless labeled USD.
$Rate = [decimal]0.0493 + [decimal]0.0441  # Treasury 2026-11-30, Damodaran 2026-11-01
$Fx = [decimal]6.7080
$Shares = [decimal]9.125  # billion ADR equivalents
$Probabilities = [ordered]@{ A = 0.55d; B = 0.20d; C = 0.15d; D = 0.09d; E = 0.01d }
$BaseDate = [datetime]'2026-11-30'
$OpCashRate = 0.05d
$ParentShare = 0.975d
$ListedRealization = 0.85d
$PrivateRealization = 0.60d
$SeptemberTreasury = 525727d
$SeptemberListed = 505400d
$SeptemberPrivate = 397200d
$SeptemberOtherFinancialAssets = 5341d
$SeptemberOtherFinancialLiabilities = 8906d
$OnshoreCashAndDeposits2025 = 164736d
$OnshoreRestrictedCash2025 = 6977d
$OctoberUsdNotes = 1.8d       # USD billions
$OctoberCnyNotes = 26000d
$OctNovDistributions = 0.20d  # USD billions, repurchases and outside-owner distributions
$EListedRecovery = 0.25d
$EPrivateRecovery = 0.10d
$ERestructuringCosts = 5d     # USD billions

# Historical statements. Fixed assets are PPE, land, ROU, CIP, investment
# property, and intangibles including goodwill. NetWC is calculated below
# from receivables, inventories, prepayments, regulatory cash, and seven
# operating liability accounts. Book equity includes non-controlling interests.
$Snapshots = [ordered]@{
    Dec24 = @{
        Revenue=660257d; Equity=1053896d; Debt=338615d; Lease=19497d
        Fixed=@(80185,23117,17679,12302,801,196127)
        OperatingAssets=@(48203,440,42828,101044,3334)
        OperatingLiabilities=@(118712,84032,10201,16586,4038,6236,100097)
        DTA=28325d; DTL=18546d
    }
    Dec25 = @{
        Revenue=751766d; Equity=1241065d; Debt=387733d; Lease=18666d
        Fixed=@(149905,22339,17367,9670,950,205999)
        OperatingAssets=@(49930,530,24540,111270,6977)
        OperatingLiabilities=@(121127,96496,10544,18558,3723,2210,110309)
        DTA=28618d; DTL=21684d
    }
    Sep25 = @{
        Revenue=(172446d + 557395d); Equity=1260515d; Debt=390926d; Lease=18369d
        Fixed=@(140463,22489,16680,9542,955,212459)
        OperatingAssets=@(52357,550,24556,103016,3579)
        OperatingLiabilities=@(128749,83354,11750,17222,4601,3852,122039)
        DTA=29943d; DTL=21416d
    }
    Sep26 = @{
        Revenue=802950d; Equity=1297944d; Debt=539429d; Lease=20210d
        Fixed=@(242500,21881,19188,23003,958,199993)
        OperatingAssets=@(50062,727,162901,160469,8406)
        OperatingLiabilities=@(199176,92438,11643,19313,5474,1994,129400)
        DTA=34286d; DTL=20790d
    }
}
$HistoricTax = [ordered]@{
    FY23 = @(161324,43276,34729)
    FY24 = @(241485,45018,46184)
    FY25 = @(277249,47448,44699)
    LTM  = @(289534,47937)
}
$HistNormalizedEbitFY25 = 244739d
$HistNormalizedEbitLTM = 252591d
$HistFY25Interest = 13456d
$UnrecognizedTaxLossesFY25 = 83558d
$UnrecognizedLossDTAFY25 = 16129d
$RecognizedLossDTAFY25 = 2840d

# Product order used in every revenue vector and growth-driver row.
$Products = @('DomesticGames','IntlGames','Social','Ads','FinTech','Cloud','BusinessOther','Other')
# Nine-month VAS uses the rounded quarterly domestic and international disclosures;
# social is the residual. FinTech, Cloud and BusinessOther are estimates summing
# to the filed segment total. Quarterly cloud includes WorkBuddy and MaaS.
$NineMonths26 = @(140300,56300,96250,124785,147826,30000,6000,7118)
$FourthQuarter26 = @(42400,20000,31500,47500,54500,12600,2550,2400)
$FourthQuarter25 = 194371d
$Q4GrossMargins = @(63,53,49,-20)
# Sales and marketing, R&D, and other G&A as percentages of sales.
$Q4OpEx = @(6,16,5.6)
$Q4CashCapex = 70000d
$Q4DA = 21500d
$Q4Media = 5200d
$Q4BoltOns = 1000d
$Q4LeaseAdds = 2100d
$Q4AnnualInterest = 0.035d
$Q4Tax = 0.18d
# September reported change in the matched balance-sheet NWC proxy, CNYm.
# It estimates a net procurement timing pool, not management's gross advance payments.
$ProcurementPoolCny = 107793d

# A, B, C, D inputs are effort-independent judgments. Five anchor periods:
# P1, P2, P4, P6 and P10. Intermediate points interpolate linearly.
# Product growth entries are volume:yield growth in percent. Others' volume
# is the annual delivery slate. FY2027 uses the P1 anchors in the stub.
$Anchors = @(1,2,4,6,10)
$Cases = [ordered]@{
    A = @{
        Name='Core Adaptation'; G=0.030d; R=0.125d; Interest=0.0365d
        CashCapexFY27=260400d; PoolToFixed=0.50d; PoolToService=0.40d
        Growth=@(
            '6:2 5:2 4:1.5 3.2:1.2 2.7:0.8'
            '6:1.5 7:1.5 5.5:1.5 4.5:1 3.1:0.9'
            '2:1 2:1 1.7:1 1.4:1 1.3:0.7'
            '9:4 8:3.5 6:3 5:2 3:1.1'
            '6:0.5 5:0.5 4:0.5 3.3:0.5 2.8:0.5'
            '23:-3 19:-3 14:-2 10:-1.8 5:-0.5'
            '12:0 11:0 9:0 6:0 4:0'
            '2:0 2:0 2:0 2:0 2:0'
        )
        VasGM=@(63.5,63.6,63.3,62.5,61.5); AdsGM=@(53.5,54,56,57,57.5)
        FinGM=@(49,49,50,51,51.5); OtherGM=@(-12,-8,-2,3,4)
        Sales=@(5.9,5.8,5.6,5.5,5.5); RD=@(15.2,15.0,13.8,12.7,12)
        OH=@(5.6,5.6,5.5,5.5,5.7); Tax=@(18,18.5,19,19.5,20)
        CashCapex=@(0,22,15,12,11.1); DA=@(10.6,11.8,11.5,10.5,8.6)
        Lease=@(1,1,1,1,0.9); Media=@(2.8,2.8,2.9,3,3); Acq=@(0.9,0.9,0.85,0.8,0.75)
        WC=@(-21,-20.5,-19.5,-19,-18)
        Pool=@(0.60,0.25,0.03,0,0)
    }
    B = @{
        Name='Workflow Platform'; G=0.034d; R=0.125d; Interest=0.0365d
        CashCapexFY27=277200d; PoolToFixed=0.65d; PoolToService=0.35d
        Growth=@(
            '6.5:2 6:2 5:1.6 4:1.2 2.8:0.8'
            '7:2 8:2 6.5:1.7 5:1.3 3.3:1'
            '2.5:1 3:1.5 3:1.5 2:1.4 1.8:0.9'
            '10:4.5 11:5 8.5:4 6.2:3 3.6:1.5'
            '6.5:0.7 6.3:0.9 5.2:0.9 4:0.8 3:0.6'
            '36:-4 39:-4 30:-3 18:-2 6:-1'
            '14:0 18:1 15:1.5 10:1 5:0.5'
            '2:0 2:0 2:0 2:0 2:0'
        )
        VasGM=@(63.6,64,64.2,64,63); AdsGM=@(53.8,55,57.5,59,60)
        FinGM=@(47.5,47.9,51.5,54,54.8); OtherGM=@(-12,-7,-1,3,4)
        Sales=@(6.1,6.1,5.9,5.7,5.7); RD=@(16.2,16.7,16.1,15,13.5)
        OH=@(5.7,5.7,5.6,5.6,5.8); Tax=@(18,18.5,19.5,20,20.5)
        CashCapex=@(0,25,20,15.8,12.8); DA=@(11,12.6,12.8,12,9.6)
        Lease=@(1.1,1.2,1.2,1.2,1.05); Media=@(2.8,2.8,2.9,2.9,2.85); Acq=@(1.15,1.2,1.15,1.0,0.9)
        WC=@(-20,-19.2,-18,-17.5,-17)
        Pool=@(0.90,0.75,0.43,0.15,0)
    }
    C = @{
        Name='Compute Rationing'; G=0.026d; R=0.125d; Interest=0.039d
        CashCapexFY27=230400d; PoolToFixed=0.35d; PoolToService=0.30d
        Growth=@(
            '5.8:1.8 4.4:1.7 3.5:1.2 3.1:1 2.5:0.65'
            '5.5:1.3 5.8:1.2 4.7:1.1 3.8:0.9 2.8:0.75'
            '1.9:0.8 1.7:0.8 1.5:0.7 1.4:0.6 1.1:0.5'
            '8:3.6 6.5:3 5:2.4 4:1.5 2.8:0.7'
            '5.8:0.5 4.8:0.5 3.7:0.5 3:0.4 2.4:0.4'
            '16:-5 7:-6 8:-4 9:-3 4:-1.5'
            '9:0 7:0 6:0 5:0 3:0'
            '2:0 2:0 2:0 2:0 2:0'
        )
        VasGM=@(62.8,62.2,61.6,61,61); AdsGM=@(53,52,53.5,55,55.5)
        FinGM=@(46.5,44.5,46,48,49); OtherGM=@(-15,-10,-3,1,3)
        Sales=@(5.9,5.9,5.7,5.6,5.6); RD=@(16.1,16.2,14.5,13.4,12.1)
        OH=@(6,6.2,6.2,6,6); Tax=@(18,18.5,19.3,19.5,19.5)
        CashCapex=@(0,20,14.2,11,9.3); DA=@(10.4,11.5,11.3,10.2,8)
        Lease=@(1.05,1.15,1.1,1,0.85); Media=@(2.8,2.9,2.95,3,3); Acq=@(0.7,0.7,0.65,0.6,0.6)
        WC=@(-21,-20.5,-20,-19.5,-18.5)
        Pool=@(0.42,0.20,0.02,0,0)
    }
    D = @{
        Name='Distribution Bypass'; G=0.020d; R=0d; Interest=0.0425d
        CashCapexFY27=255600d; PoolToFixed=0.50d; PoolToService=0.35d
        Growth=@(
            '5.5:1.8 4:1.2 3:0.9 2.8:0.6 2.5:0.5'
            '5.5:1.5 5.5:1.3 4.5:1 3.5:0.8 2.7:0.6'
            '1.2:0.4 0:-0.6 -1:-0.5 0.5:0 1:0.3'
            '7:1.5 2:-3 0:-2 1.5:-0.5 2:0.4'
            '4.4:0 1.5:-1 1:-0.8 1.9:-0.3 2.2:0'
            '21:-4 16:-4 11:-3 7:-2 4:-0.8'
            '9:0 3:-1 0:-1 2:0 3:0'
            '2:0 1:0 1:0 1:0 1:0'
        )
        VasGM=@(62.3,60.8,59.6,59.4,59); AdsGM=@(52,48.5,45,45,46)
        FinGM=@(48.5,46.5,45,45.2,46); OtherGM=@(-13,-10,-5,0,2)
        Sales=@(6.1,6.6,7,6.8,6.5); RD=@(15.7,15.5,14,12.3,11.2)
        OH=@(5.9,6.2,6.5,6.4,6.3); Tax=@(18.3,19,20,21,21)
        CashCapex=@(0,20.5,14,10,8.4); DA=@(10.5,11.7,11.6,10,7.8)
        Lease=@(1,1.05,1,0.95,0.8); Media=@(2.8,2.85,2.9,2.9,2.8); Acq=@(0.75,0.7,0.65,0.6,0.55)
        WC=@(-20.2,-18.5,-15.5,-14,-13)
        Pool=@(0.60,0.23,0.02,0,0)
    }
}

function Sum-Decimal {
    param([decimal[]]$Values)
    $Total = 0d
    foreach ($Value in $Values) { $Total += $Value }
    return $Total
}

function To-Usd {
    param([decimal]$CnyMillions)
    return $CnyMillions / $Fx / 1000d
}

function Anchor-Value {
    param([decimal[]]$Values, [int]$Period)
    for ($Anchor = 1; $Anchor -lt $Anchors.Count; $Anchor++) {
        if ($Period -le $Anchors[$Anchor]) {
            $Span = [decimal]($Anchors[$Anchor] - $Anchors[$Anchor - 1])
            $Fraction = [decimal]($Period - $Anchors[$Anchor - 1]) / $Span
            return $Values[$Anchor - 1] + ($Values[$Anchor] - $Values[$Anchor - 1]) * $Fraction
        }
    }
    throw 'Forecast period outside the anchor schedule.'
}

function Product-Growth {
    param([string]$Pairs, [int]$Period)
    $Volume = @()
    $Yield = @()
    foreach ($Pair in $Pairs.Split(' ')) {
        $Rates = $Pair.Split(':')
        $Volume += [decimal]$Rates[0]
        $Yield += [decimal]$Rates[1]
    }
    $VolumeGrowth = (Anchor-Value $Volume $Period) / 100d
    $YieldGrowth = (Anchor-Value $Yield $Period) / 100d
    return (1d + $VolumeGrowth) * (1d + $YieldGrowth)
}

function Get-Segments {
    param([decimal[]]$ProductRevenues)
    return @(
        ($ProductRevenues[0] + $ProductRevenues[1] + $ProductRevenues[2]),
        $ProductRevenues[3],
        ($ProductRevenues[4] + $ProductRevenues[5] + $ProductRevenues[6]),
        $ProductRevenues[7]
    )
}

function Gross-Profit {
    param([decimal[]]$SegmentRevenues, [decimal[]]$MarginPercentages)
    $Gross = 0d
    for ($Index = 0; $Index -lt $SegmentRevenues.Count; $Index++) {
        $Gross += $SegmentRevenues[$Index] * $MarginPercentages[$Index] / 100d
    }
    return $Gross
}

function Get-BookBalances {
    param([hashtable]$Snapshot)
    $Fixed = To-Usd (Sum-Decimal $Snapshot.Fixed)
    $WC = To-Usd ((Sum-Decimal $Snapshot.OperatingAssets) - (Sum-Decimal $Snapshot.OperatingLiabilities))
    $Cash = (To-Usd $Snapshot.Revenue) * $OpCashRate
    $Other = To-Usd ($Snapshot.DTA - $Snapshot.DTL)
    $Debt = To-Usd ($Snapshot.Debt + $Snapshot.Lease)
    $BookEquity = To-Usd $Snapshot.Equity
    return @{
        Fixed=$Fixed; WC=$WC; Cash=$Cash; Other=$Other; Debt=$Debt
        OperatingCapital=($Fixed + $WC + $Cash + $Other)
        FundedCapital=($Debt + $BookEquity); BookEquity=$BookEquity
    }
}

if ($Rate -ne 0.0934d -or (To-Usd 6708d) -ne 1d) { throw 'Rate or FX check failed.' }
$KnownFactor = 1d
for ($Period = 1; $Period -le 2; $Period++) { $KnownFactor *= 1.1d }
if (121d / $KnownFactor -ne 100d) { throw 'Discount factor check failed.' }
if ((Sum-Decimal @($Probabilities.Values)) -ne 1d) { throw 'Probabilities must add to one.' }
if ((Sum-Decimal $NineMonths26) -ne 608579d) { throw 'Nine-month revenue fails to reconcile.' }

$Dec24 = Get-BookBalances $Snapshots.Dec24
$Dec25 = Get-BookBalances $Snapshots.Dec25
$Sep25 = Get-BookBalances $Snapshots.Sep25
$September = Get-BookBalances $Snapshots.Sep26
$L = $September.Debt / $September.FundedCapital

$Q4RevenueByProduct = @($FourthQuarter26 | ForEach-Object { To-Usd $_ })
$Q4Revenue = Sum-Decimal $Q4RevenueByProduct
$Q4Gross = Gross-Profit (Get-Segments $Q4RevenueByProduct) $Q4GrossMargins
$Q4EBIT = $Q4Gross - $Q4Revenue * (Sum-Decimal $Q4OpEx) / 100d
$FY26 = @()
$Dec26 = @()
for ($j = 0; $j -lt $Products.Count; $j++) {
    $FY26 += (To-Usd ([decimal]$NineMonths26[$j] + [decimal]$FourthQuarter26[$j]))
    $Dec26 += $Q4RevenueByProduct[$j] / 3d
}
$SepLTM = To-Usd $Snapshots.Sep26.Revenue
$FY26Revenue = Sum-Decimal $FY26
$PoolStart = To-Usd $ProcurementPoolCny
$SepCore = $September.WC - $PoolStart
$RollFraction = 2d / 3d
$OpeningLTMRevenue = $SepLTM + ($FY26Revenue - $SepLTM) * $RollFraction
$CoreMove = $SepCore * ($OpeningLTMRevenue / $SepLTM - 1d)
$MinimumCash = $OpCashRate * $OpeningLTMRevenue
$FloorMove = $MinimumCash - $September.Cash
$NewNotes = $OctoberUsdNotes + (To-Usd $OctoberCnyNotes)
$OpeningDebt = $September.Debt + $NewNotes
$StubInterest = ($September.Debt + $NewNotes / 2d) * $Q4AnnualInterest / 6d
$StubNI = ($Q4EBIT * $RollFraction - $StubInterest) * (1d - $Q4Tax)
$StubDA = (To-Usd $Q4DA) * $RollFraction
$StubCashCapex = (To-Usd $Q4CashCapex) * $RollFraction
$StubLease = (To-Usd $Q4LeaseAdds) * $RollFraction
$StubOther = (To-Usd ($Q4Media + $Q4BoltOns)) * $RollFraction
# Gross lease replacements and principal offset in the stub. Debt remains flat
# for the lease component and lease additions do not affect the stub cash line.
$StubCash = $StubNI + $StubDA - $StubCashCapex - $StubLease - $StubOther - $CoreMove
$OpeningTreasury = (To-Usd $SeptemberTreasury) + $NewNotes + $StubCash - $OctNovDistributions
$OpeningFixed = $September.Fixed + $StubCashCapex + $StubLease + $StubOther - $StubDA
$OpeningCore = $SepCore + $CoreMove
$OpeningWC = $OpeningCore + $PoolStart + $MinimumCash
$OpeningOther = $September.Other
$OpeningCapital = $OpeningFixed + $OpeningWC + $OpeningOther
$OpeningEquity = $OpeningCapital - $OpeningDebt

$TrappedCash = To-Usd ($OnshoreCashAndDeposits2025 - $OnshoreRestrictedCash2025)
$CashAvailable = $OpeningTreasury - $TrappedCash - $MinimumCash
$ParentAvailableCash = $CashAvailable * $ParentShare
$ListedNet = (To-Usd $SeptemberListed) * $ListedRealization
$PrivateNet = (To-Usd $SeptemberPrivate) * $PrivateRealization
$OtherFinancingClaim = To-Usd ($SeptemberOtherFinancialLiabilities - $SeptemberOtherFinancialAssets)
$Excess = $ParentAvailableCash + $ListedNet + $PrivateNet - $OtherFinancingClaim

function Run-Case {
    param([hashtable]$Case, [decimal]$DiscountRate, [switch]$NoBorrowing, $Frozen)
    $Schedule = @()
    $RevenueByProduct = $null
    $PreviousRevenue = $OpeningLTMRevenue
    $PreviousWC = $OpeningWC
    $PreviousPool = $PoolStart
    $Fixed = $OpeningFixed
    $Debt = $OpeningDebt
    $Equity = $OpeningEquity
    $DiscountFactor = 1d
    $PeriodPV = 0d
    $FundingShare = $L
    if ($NoBorrowing) { $FundingShare = 0d }

    for ($Period = 1; $Period -le 10; $Period++) {
        $RevenueByProductNext = @()
        for ($j = 0; $j -lt $Products.Count; $j++) {
            $GrowthFactor = Product-Growth $Case.Growth[$j] $Period
            if ($Period -eq 1) {
                # FY2027 = FY2026 times the product growth factor. Remove the
                # December 2027 seasonally based estimate and add December 2026.
                $RevenueByProductNext += $Dec26[$j] + ($FY26[$j] - $Dec26[$j]) * $GrowthFactor
            } else {
                $RevenueByProductNext += $RevenueByProduct[$j] * $GrowthFactor
            }
        }
        $RevenueByProduct = $RevenueByProductNext
        $Segments = Get-Segments $RevenueByProduct
        $Revenue = Sum-Decimal $Segments
        $GrossRates = @(
            (Anchor-Value $Case.VasGM $Period), (Anchor-Value $Case.AdsGM $Period),
            (Anchor-Value $Case.FinGM $Period), (Anchor-Value $Case.OtherGM $Period)
        )
        $SalesRate = (Anchor-Value $Case.Sales $Period) / 100d
        $RDRate = (Anchor-Value $Case.RD $Period) / 100d
        $OHRate = (Anchor-Value $Case.OH $Period) / 100d
        $TaxRate = (Anchor-Value $Case.Tax $Period) / 100d
        $DARate = (Anchor-Value $Case.DA $Period) / 100d
        $LeaseRate = (Anchor-Value $Case.Lease $Period) / 100d
        $MediaRate = (Anchor-Value $Case.Media $Period) / 100d
        $AcqRate = (Anchor-Value $Case.Acq $Period) / 100d
        $CoreRate = (Anchor-Value $Case.WC $Period) / 100d
        if ($Period -eq 1) {
            $StubRevenue = $Q4Revenue / 3d
            $ElevenRevenue = $Revenue - $StubRevenue
            $DecSegments = Get-Segments $Dec26
            $ElevenSegments = @()
            for ($j = 0; $j -lt $Segments.Count; $j++) { $ElevenSegments += $Segments[$j] - $DecSegments[$j] }
            $Gross = $Q4Gross / 3d + (Gross-Profit $ElevenSegments $GrossRates)
            $Sales = $StubRevenue * [decimal]$Q4OpEx[0] / 100d + $ElevenRevenue * $SalesRate
            $RD = $StubRevenue * [decimal]$Q4OpEx[1] / 100d + $ElevenRevenue * $RDRate
            $OH = $StubRevenue * [decimal]$Q4OpEx[2] / 100d + $ElevenRevenue * $OHRate
            $DA = (To-Usd $Q4DA) / 3d + $ElevenRevenue * $DARate
            $CashCapex = (To-Usd $Q4CashCapex) / 3d + (To-Usd $Case.CashCapexFY27) * 11d / 12d
            $LeaseAdds = (To-Usd $Q4LeaseAdds) / 3d + $ElevenRevenue * $LeaseRate
            $Media = (To-Usd $Q4Media) / 3d + $ElevenRevenue * $MediaRate
            $Acquisitions = (To-Usd $Q4BoltOns) / 3d + $ElevenRevenue * $AcqRate
        } else {
            $Gross = Gross-Profit $Segments $GrossRates
            $Sales = $Revenue * $SalesRate
            $RD = $Revenue * $RDRate
            $OH = $Revenue * $OHRate
            $DA = $Revenue * $DARate
            $CashCapex = $Revenue * (Anchor-Value $Case.CashCapex $Period) / 100d
            $LeaseAdds = $Revenue * $LeaseRate
            $Media = $Revenue * $MediaRate
            $Acquisitions = $Revenue * $AcqRate
        }
        $Pool = $PoolStart * (Anchor-Value $Case.Pool $Period)
        $PoolDraw = $PreviousPool - $Pool
        $PoolToFixed = $PoolDraw * [decimal]$Case.PoolToFixed
        $WC = $Revenue * ($CoreRate + $OpCashRate) + $Pool
        $Capex = $CashCapex + $LeaseAdds + $PoolToFixed
        if ($null -ne $Frozen -and $Period -gt 2) {
            # Freeze the full P2 gross/expense, aggregate capex/D&A and WC
            # ratios. Discrete advances are embedded in those frozen ratios.
            $Gross = $Revenue * $Frozen.GrossRate
            $Sales = $Revenue * $Frozen.SalesRate
            $RD = $Revenue * $Frozen.RateRD
            $OH = $Revenue * $Frozen.OHRate
            $DA = $Revenue * $Frozen.DARate
            $Capex = $Revenue * $Frozen.CapexRate
            $CashCapex = $Revenue * $Frozen.CashCapexRate
            $WC = $Revenue * $Frozen.WCRate
            $Pool = 0d
        }
        $OtherInvestment = $Media + $Acquisitions
        $DeltaWC = $WC - $PreviousWC
        $EBIT = $Gross - $Sales - $RD - $OH
        $OpeningPeriodDebt = $Debt
        $Interest = $OpeningPeriodDebt * [decimal]$Case.Interest
        $EBT = $EBIT - $Interest
        $Taxes = $EBT * $TaxRate
        $NI = $EBT - $Taxes
        $NetInvestment = $Capex - $DA + $DeltaWC + $OtherInvestment
        $Borrow = $FundingShare * $NetInvestment
        $OwnerGroup = $NI - $NetInvestment + $Borrow
        $OwnerCommon = $OwnerGroup * $ParentShare
        $Debt += $Borrow
        $Fixed += $Capex + $OtherInvestment - $DA
        # Paying positive owner cash flow or receiving a cash contribution
        # for a shortfall closes owners' equity without creating new shares.
        $Equity += $NI - $OwnerGroup
        $Capital = $Fixed + $WC + $OpeningOther
        if ([math]::Abs($Capital - $Debt - $Equity) -gt 0.000000001d) {
            throw "Unbalanced operating capital at P$Period."
        }
        if ($Capital -le 0d -or $Debt -le 0d) { throw "Non-positive funded balances at P$Period." }
        $DiscountFactor *= 1d + $DiscountRate
        $PV = $OwnerCommon / $DiscountFactor
        $PeriodPV += $PV
        $Schedule += [pscustomobject]@{
            Period=$Period; Date=$BaseDate.AddYears($Period).ToString('yyyy-MM-dd'); Products=$RevenueByProduct
            Segments=$Segments; Revenue=$Revenue; Growth=($Revenue / $PreviousRevenue - 1d)
            Gross=$Gross; GrossRate=($Gross / $Revenue); Sales=$Sales; SalesRate=($Sales / $Revenue)
            RD=$RD; RateRD=($RD / $Revenue); OH=$OH; OHRate=($OH / $Revenue)
            EBIT=$EBIT; Margin=($EBIT / $Revenue); Interest=$Interest; Taxes=$Taxes; TaxRate=$TaxRate
            NICommon=($NI * $ParentShare); NOPAT=($EBIT * (1d - $TaxRate))
            DA=$DA; DARate=($DA / $Revenue); Capex=$Capex; CapexRate=($Capex / $Revenue)
            CashCapex=$CashCapex; CashCapexRate=($CashCapex / $Revenue)
            LeaseAdds=$LeaseAdds; PoolToFixed=$PoolToFixed; Pool=$Pool
            PoolServices=($PoolDraw * [decimal]$Case.PoolToService)
            PoolRefund=($PoolDraw * (1d - [decimal]$Case.PoolToFixed - [decimal]$Case.PoolToService))
            WC=$WC; WCRate=($WC / $Revenue); DeltaWC=$DeltaWC; Fixed=$Fixed
            Media=$Media; Acquisitions=$Acquisitions; OtherInvestment=$OtherInvestment
            NetInvestment=$NetInvestment; Borrow=$Borrow; OpeningDebt=$OpeningPeriodDebt; Debt=$Debt
            Capital=$Capital; Equity=$Equity; OwnerCommon=$OwnerCommon; PV=$PV; Factor=$DiscountFactor
        }
        $PreviousRevenue = $Revenue
        $PreviousWC = $WC
        $PreviousPool = $Pool
    }
    $Last = $Schedule[-1]
    $G = [decimal]$Case.G
    $Return = [decimal]$Case.R
    if ($Return -eq 0d) { $Return = $DiscountRate }
    if ($G -ge $DiscountRate) { throw 'Terminal growth must be below the discount rate.' }
    if ([math]::Abs($Last.Growth - $G) -gt 0.02d) { throw 'Period-10 growth is too far from terminal growth.' }
    $TRevenue = $Last.Revenue * (1d + $G)
    $TEBIT = $TRevenue * $Last.Margin
    $TNOPAT = $TEBIT * (1d - $Last.TaxRate)
    $TInterest = $Last.Debt * [decimal]$Case.Interest
    $TNI = ($TEBIT - $TInterest) * (1d - $Last.TaxRate) * $ParentShare
    $ReinvestRate = $G / $Return
    $TInvestment = $TNOPAT * $ReinvestRate
    $TBorrow = $TInvestment * $FundingShare
    $TFCFE = $TNI + ($TBorrow - $TInvestment) * $ParentShare
    $Terminal = $TFCFE / ($DiscountRate - $G)
    $TerminalPV = $Terminal / $Last.Factor
    $EquityValue = $PeriodPV + $TerminalPV + $Excess
    $Unfloored = $EquityValue / $Shares
    $Value = [math]::Max(0d, $Unfloored)
    # Gross capital additions implied by required terminal net investment
    # if depreciation, recurring WC and other investment keep P10 ratios.
    $TDARatio = $Last.DARate
    $TWCDelta = $Last.WC * $G
    $TOther = $Last.OtherInvestment * (1d + $G)
    $TCapex = $TInvestment + $TRevenue * $TDARatio - $TWCDelta - $TOther
    return [pscustomobject]@{
        Periods=$Schedule; R=$Return; G=$G; ReinvestmentRate=$ReinvestRate
        TRevenue=$TRevenue; TEBIT=$TEBIT; TNOPAT=$TNOPAT; TInterest=$TInterest; TNI=$TNI
        TInvestment=$TInvestment; TBorrow=$TBorrow; TCapitalAddRatio=($TCapex / $TRevenue)
        TFCFE=$TFCFE; Terminal=$Terminal; TerminalPV=$TerminalPV; PeriodPV=$PeriodPV
        Equity=$EquityValue; Unfloored=$Unfloored; Value=$Value
    }
}

'Discount {0:P2} | L {1:P4} | shares {2:F3} | excess {3:F4}' -f $Rate,$L,$Shares,$Excess
'Sept funded capital {0:F4} | debt {1:F4} | op capital {2:F4} | working capital {3:F4} | minimum cash {4:F4}' -f $September.FundedCapital,$September.Debt,$September.OperatingCapital,$September.WC,$September.Cash
'Sept fixed {0:F4} | net deferred tax asset {1:F4} | base procurement pool {2:F4} | core WC {3:F4}' -f $September.Fixed,$September.Other,$PoolStart,$SepCore
'Q4 FY26 product revenue ' + (($Q4RevenueByProduct | ForEach-Object { '{0:F3}' -f $_ }) -join '/')
'Q4 FY26 revenue {0:F4} vs Q425 {1:F4}; normalized EBIT {2:F4}; cash capex {3:F4}' -f $Q4Revenue,(To-Usd $FourthQuarter25),$Q4EBIT,(To-Usd $Q4CashCapex)
'FY26 products ' + (($FY26 | ForEach-Object { '{0:F3}' -f $_ }) -join '/')
'FY26 revenue {0:F4} | Q4 December revenue {1:F4} | Nov LTM {2:F4}' -f $FY26Revenue,($Q4Revenue / 3d),$OpeningLTMRevenue
'Oct-Nov group NI {0:F4} | D&A {1:F4} | cash capex {2:F4} | lease principal proxy {3:F4} | other {4:F4} | core WC change {5:F4} | cash generation {6:F4} | min cash change {7:F4}' -f $StubNI,$StubDA,$StubCashCapex,$StubLease,$StubOther,$CoreMove,$StubCash,$FloorMove
'Opening debt {0:F4} | fixed {1:F4} | working capital including min cash {2:F4} | other {3:F4} | capital {4:F4} | operating equity {5:F4}' -f $OpeningDebt,$OpeningFixed,$OpeningWC,$OpeningOther,$OpeningCapital,$OpeningEquity
'Cash bridge Sept treasury {0:F4} + new notes {1:F4} + retained cash generation {2:F4} - distributions {3:F4} = Nov treasury {4:F4}' -f (To-Usd $SeptemberTreasury),$NewNotes,$StubCash,$OctNovDistributions,$OpeningTreasury
'Excess parent cash {0:F4}; trapped cash {1:F4}; minimum balance {2:F4}; listed {3:F4}; private {4:F4}; other financial claim {5:F4}' -f $ParentAvailableCash,$TrappedCash,$MinimumCash,$ListedNet,$PrivateNet,$OtherFinancingClaim
foreach ($Item in $HistoricTax.GetEnumerator()) {
    $Amounts = $Item.Value
    $EffectiveRate = [decimal]$Amounts[1] / $Amounts[0]
    if ($Amounts.Count -eq 3) {
        'Tax {0}: effective {1:P2} cash/pre-tax {2:P2}' -f $Item.Key,$EffectiveRate,([decimal]$Amounts[2]/$Amounts[0])
    } else {
        'Tax {0}: effective {1:P2}; cash/pre-tax unavailable' -f $Item.Key,$EffectiveRate
    }
}
'Unrecognized losses {0:F3}, related unrecognized DTA {1:F3}, recognized loss DTA {2:F3}' -f (To-Usd $UnrecognizedTaxLossesFY25),(To-Usd $UnrecognizedLossDTAFY25),(To-Usd $RecognizedLossDTAFY25)
$FY25TaxRate = [decimal]$HistoricTax.FY25[1] / $HistoricTax.FY25[0]
$LTMTaxRate = [decimal]$HistoricTax.LTM[1] / $HistoricTax.LTM[0]
$FY25Nopat = (To-Usd $HistNormalizedEbitFY25) * (1d - $FY25TaxRate)
$LTMNopat = (To-Usd $HistNormalizedEbitLTM) * (1d - $LTMTaxRate)
'FY25 nominal interest/funded debt {0:P2}' -f ((To-Usd $HistFY25Interest) / (($Dec24.Debt + $Dec25.Debt) / 2d))
'FY25 ROIC funded {0:P2} and operating {1:P2} | avg bases {2:F3}/{3:F3} | NOPAT {4:F3}' -f ($FY25Nopat / (($Dec24.FundedCapital+$Dec25.FundedCapital)/2d)),($FY25Nopat / (($Dec24.OperatingCapital+$Dec25.OperatingCapital)/2d)),(($Dec24.FundedCapital+$Dec25.FundedCapital)/2d),(($Dec24.OperatingCapital+$Dec25.OperatingCapital)/2d),$FY25Nopat
'LTM ROIC using Sep25/Sep26 average capital funded {0:P2} and operating {1:P2} | avg bases {2:F3}/{3:F3} | NOPAT {4:F3}' -f ($LTMNopat / (($Sep25.FundedCapital+$September.FundedCapital)/2d)),($LTMNopat / (($Sep25.OperatingCapital+$September.OperatingCapital)/2d)),(($Sep25.FundedCapital+$September.FundedCapital)/2d),(($Sep25.OperatingCapital+$September.OperatingCapital)/2d),$LTMNopat

$Meta24 = 182637d + 28826d + 1942d + 18292d - 43889d - 33926d - 6070d
$Meta25 = 217243d + 58744d + 2213d + 22940d - 35873d - 45719d - 27524d
$MetaNopat = 83276d * (1d - 25474d / 85932d)
'Meta FY25 operating ROIC proxy {0:P2}, capital bases USDm {1:F0}/{2:F0}, NOPAT USDm {3:F2}' -f ($MetaNopat / (($Meta24+$Meta25)/2d)),$Meta24,$Meta25,$MetaNopat

$ValueWeighted = 0d
foreach ($Entry in $Cases.GetEnumerator()) {
    $Id = $Entry.Key
    $Case = $Entry.Value
    $Base = Run-Case $Case $Rate -Frozen $null
    $Minus = Run-Case $Case ($Rate - 0.01d) -Frozen $null
    $Plus = Run-Case $Case ($Rate + 0.01d) -Frozen $null
    $NoDebt = Run-Case $Case $Rate -NoBorrowing -Frozen $null
    $Frozen = Run-Case $Case $Rate -Frozen $Base.Periods[1]
    $ValueWeighted += $Base.Value * [decimal]$Probabilities[$Id]
    ''
    '{0} {1} | PV11 {2:F4} | PV10 yr {3:F4} | equity {4:F4} | raw {5:F4} | floored {6:F4}' -f $Id,$Case.Name,$Base.TerminalPV,$Base.PeriodPV,$Base.Equity,$Base.Unfloored,$Base.Value
    'P11 revenue {0:F3}, EBIT {1:F3}, NOPAT {2:F3}, interest {3:F3}, common NI {4:F3}, net invest {5:F3}, borrowing {6:F3}, common FCFE {7:F3}, TV {8:F3}, g {9:P2}, R {10:P2}, reinvest {11:P2}, implied gross capex {12:P2}' -f $Base.TRevenue,$Base.TEBIT,$Base.TNOPAT,$Base.TInterest,$Base.TNI,$Base.TInvestment,$Base.TBorrow,$Base.TFCFE,$Base.Terminal,$Base.G,$Base.R,$Base.ReinvestmentRate,$Base.TCapitalAddRatio
    'P10 gross capex {0:P2}; pre-fade P2 EBIT {1:P2}, gross capex {2:P2}, D&A {3:P2}, WC {4:P2}; sensitivities -100 {5:F4}, +100 {6:F4}, zero borrowing {7:F4}, pre-fade {8:F4}' -f $Base.Periods[9].CapexRate,$Base.Periods[1].Margin,$Base.Periods[1].CapexRate,$Base.Periods[1].DARate,$Base.Periods[1].WCRate,$Minus.Value,$Plus.Value,$NoDebt.Value,$Frozen.Value
    $P1Revenue = $Base.Periods[0].Revenue
    'P1 December/January-November revenue {0:F3}/{1:F3}; direct cash capex {2:F3}' -f ($Q4Revenue/3d),($P1Revenue - $Q4Revenue/3d),$Base.Periods[0].CashCapex
    'Income | P | VAS | Ads | FBS | Other | Sales | YoY | GM/S&M/R&D/OH % | EBIT | EBIT% | Interest | Tax | NI common |'
    foreach ($Row in $Base.Periods) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F1}% | {7:F1}/{8:F1}/{9:F1}/{10:F1} | {11:F2} | {12:F2}% | {13:F2} | {14:F2} | {15:F2} |' -f $Row.Period,$Row.Segments[0],$Row.Segments[1],$Row.Segments[2],$Row.Segments[3],$Row.Revenue,($Row.Growth*100d),($Row.GrossRate*100d),($Row.SalesRate*100d),($Row.RateRD*100d),($Row.OHRate*100d),$Row.EBIT,($Row.Margin*100d),$Row.Interest,$Row.Taxes,$Row.NICommon
    }
    'Cash flow / book | P | DA | capex | delta WC | other | borrowing | FCFE common | PV | fixed | WC incl cash | capital | debt | equity |'
    foreach ($Row in $Base.Periods) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} |' -f $Row.Period,$Row.DA,$Row.Capex,$Row.DeltaWC,$Row.OtherInvestment,$Row.Borrow,$Row.OwnerCommon,$Row.PV,$Row.Fixed,$Row.WC,$Row.Capital,$Row.Debt,$Row.Equity
    }
    'Annual cash capex / lease additions / pool applies to capex / refunds / services / other media / bolt-ons:'
    foreach ($Row in $Base.Periods) {
        'P{0} {1:F2}/{2:F2}/{3:F2}/{4:F2}/{5:F2}/{6:F2}/{7:F2}' -f $Row.Period,$Row.CashCapex,$Row.LeaseAdds,$Row.PoolToFixed,$Row.PoolRefund,$Row.PoolServices,$Row.Media,$Row.Acquisitions
    }
}

$EAssets = $CashAvailable + (To-Usd $SeptemberListed) * $EListedRecovery + (To-Usd $SeptemberPrivate) * $EPrivateRecovery
$EPriorClaims = $OpeningDebt + $OtherFinancingClaim + $ERestructuringCosts
$EResidual = $EAssets - $EPriorClaims
$ERaw = $EResidual / $Shares
$EFloored = [math]::Max(0d,$ERaw)
$ValueWeighted += $EFloored * [decimal]$Probabilities.E
''
'E assets {0:F4} | prior claims {1:F4} | residual {2:F4} | unfloored per share {3:F4} | recovery {4:F4}' -f $EAssets,$EPriorClaims,$EResidual,$ERaw,$EFloored
'Probability-weighted value {0:F4}' -f $ValueWeighted
