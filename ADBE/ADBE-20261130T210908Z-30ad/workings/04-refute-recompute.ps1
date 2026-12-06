$ErrorActionPreference = 'Stop'

# Filed amounts in USD millions. Columns are FY2025, 9M FY2026, 9M FY2025.
$history = [ordered]@{
    Revenue = @(23769,19776,17575)
    SubscriptionRevenue = @(22904,19196,16915)
    Creative = @(16303,13577,12058)
    Business = @(6495,5540,4777)
    GrossProfit = @(21218,17634,15673)
    OperatingIncome = @(8706,7010,6445)
    Pretax = @(8734,7017,6470)
    Provision = @(1604,1589,1196)
    NetIncome = @(7130,5428,5274)
    Da = @(818,582,634)
    Sbc = @(1942,1582,1453)
    Capex = @(179,180,145)
    Acquisitions = @(17,1560,17)
    MixedInvestmentPurchases = @(134,80,216)
    IntangibleAmort = @(310,159,248)
    Rd = @(4294,3596,3196)
    OperatingCash = @(10031,7646,6871)
    DebtIssued = @(1997,493,1997)
    DebtRepaid = @(1500,250,1500)
    Buybacks = @(11281,6821,8807)
    AwardTax = @(475,306,381)
    CashTax = @(2219,1529,1705)
}
# Cash effects of the five non-income-tax operating asset/liability lines.
$wcHistory = @(
    @(-275,-90,64,180,771),
    @(278,-497,67,-196,71),
    @(-25,-157,-23,-195,275)
)
$filed = @{
    Cash=4359; Securities=1280; Debt=6363; DebtPrincipal=6400; Equity=11764
    Receivables=2081; Prepaid=1438; Payables=529; Accruals=2516; DeferredCurrent=7094
    Ppe=1870; Goodwill=14037; Intangibles=956; Commissions=815
    RightOfUse=286; DeferredTaxAsset=1928; OtherAssets=1746
    LeaseDebt=399; TaxClaims=630; DeferredLong=110; OtherLiabilities=576
}
$terminalDiscount = [decimal]'0.0493' + [decimal]'0.0441'
$shares = [decimal]389
$q4 = @{
    SalesLow=6800; SalesHigh=6850; CreativeLow=4665; CreativeHigh=4695
    BusinessLow=1930; BusinessHigh=1950; EpsLow=[decimal]'4.65'; EpsHigh=[decimal]'4.70'
    RetainedCash=1000; CurrentCommissions=290; SbComp=540; PpeDep=60; IntangibleAmort=67
    CommAmort=70; CommOutlay=85; WorkingCapitalRelease=625; PpeAdd=55
    Acquisition=340; Buyback=2200; TaxWithholding=100; PostCloseCashMovement=0
}
$otherRevenueGrowth = '-3 -3 -2 -2 -1 0 1 1 1 1'
$otherRevenueGrossMargin = [decimal]'0.45'
$existingIntangibleYears = @(214,153,147,142,55,50,45,38,25,20)
$intangibleShare = [decimal]'0.35'
$intangibleLife = 8
$anchorPeriods = @(1,3,5,10)
$freezeYear = 5
# Inputs transcribed from the written Model assumption tables, in percent.
# The four space-separated values correspond to periods 1, 3, 5, and 10.
$settings = [ordered]@{
    A=@{
        Weight='0.55'; Growth='2.75'; Return='16'
        CreativeActivity='5.5 4 2.9 1.8'; CreativeYield='3.5 2.5 1.6 1.2'
        BusinessActivity='9 6.4 4.8 2.3'; BusinessYield='3 2.1 1.7 1.2'
        Delivery='10.25 10.5 10.3 10'; Rd='18.6 18.3 18 17.4'
        Sales='27.4 27 26.5 26'; Admin='7.2 7.25 7.2 7.1'
        Capex='.95 .98 1 1'; Dep='.88 .86 .85 .85'; Working='-27.8 -27.5 -27.25 -27'
        CommissionCash='1.20 1.20 1.20 1.20'; CommissionAmort='1.13 1.13 1.13 1.13'
        Acquisitions='.50 .45 .40 .40'; Interest='4.50 5.00 5.35 5.50'; Tax='22 22 22 22'
    }
    B=@{
        Weight='0.20'; Growth='3.25'; Return='19'
        CreativeActivity='6 7 6 2'; CreativeYield='4.5 6 5 2'
        BusinessActivity='9.5 10.5 8.5 2.8'; BusinessYield='3.5 5.5 4.5 1.7'
        Delivery='10.65 11.5 10.85 10.4'; Rd='19.15 19.35 18.8 17.6'
        Sales='27.6 27.4 26.6 25.3'; Admin='7.25 7.3 7.1 6.8'
        Capex='1.10 1.25 1.25 1.10'; Dep='.90 .93 .95 .90'; Working='-26.5 -25 -24 -23.5'
        CommissionCash='1.35 1.40 1.35 1.25'; CommissionAmort='1.13 1.15 1.18 1.18'
        Acquisitions='.80 .90 .80 .60'; Interest='4.50 5.00 5.35 5.50'; Tax='22 22 22 22'
    }
    C=@{
        Weight='0.20'; Growth='2.00'; Return=''
        CreativeActivity='4 -2 -3 1.2'; CreativeYield='1 -1 -1 .8'
        BusinessActivity='8 3.2 1.5 1.2'; BusinessYield='2 .8 .5 .8'
        Delivery='10.5 12.2 13.2 12.5'; Rd='18.75 19.5 19 18'
        Sales='28 29.4 30 28.5'; Admin='7.3 8 8 7.4'
        Capex='.95 .93 .90 1.02'; Dep='.90 .88 .85 .90'; Working='-26 -23.5 -21.5 -22.5'
        CommissionCash='1.05 .98 .95 1.03'; CommissionAmort='1.13 1.12 1.09 1.03'
        Acquisitions='.25 .23 .20 .20'; Interest='4.50 5.30 5.90 6.25'; Tax='22 22.5 22.5 22.5'
    }
    D=@{
        Weight='0.04'; Growth='2.50'; Return='12'
        CreativeActivity='5.25 4 3 1.8'; CreativeYield='3.25 2.5 1.5 1.2'
        BusinessActivity='8.5 6.3 4.5 2.1'; BusinessYield='3 2.2 1.5 1.1'
        Delivery='11.2 14.4 16 15.5'; Rd='19.4 20 20.5 19.2'
        Sales='27.4 27.4 27 26.5'; Admin='7.3 7.4 7.35 7.1'
        Capex='1.05 1.20 1.25 1.10'; Dep='.90 .93 .97 .93'; Working='-27.6 -27 -26.6 -26.4'
        CommissionCash='1.20 1.20 1.20 1.20'; CommissionAmort='1.13 1.13 1.13 1.13'
        Acquisitions='.55 .55 .50 .45'; Interest='4.50 5.15 5.65 6.00'; Tax='22 22 22 22'
    }
}
$recovery = @{ Weight='0.01'; Ar='0.70'; Ppe='0.40'; Franchise=3000; ProcessCost=300; Cash=0 }
$tolerance = [decimal]'0.000000001'

$test = [decimal]100 * ([decimal]1 / [decimal]1.25) * ([decimal]1 / [decimal]1.25)
if ($test -ne [decimal]64) { throw 'Known-value discount test failed.' }

$ttm = [ordered]@{}
foreach ($metric in $history.GetEnumerator()) {
    $v = $metric.Value
    $ttm[$metric.Key] = [decimal]($v[0] + $v[1] - $v[2])
}
$wcCash = foreach ($period in $wcHistory) {
    $sum = [decimal]0
    foreach ($part in $period) { $sum += $part }
    $sum
}
$ttm.WcInvestment = -($wcCash[0] + $wcCash[1] - $wcCash[2])
$ttm.Borrowing = $ttm.DebtIssued - $ttm.DebtRepaid

$date = [datetime]'2026-11-30'
$fiscalStart = [datetime]'2026-11-28'
$fiscalNextStart = [datetime]'2027-12-04'
$fiscalDays = [decimal]($fiscalNextStart - $fiscalStart).Days
$calendarDays = [decimal]($date.AddYears(1) - $date).Days
if ($fiscalDays -ne 371 -or $calendarDays -ne 365) { throw 'Calendar bridge failed.' }

$liq = [decimal]($filed.Cash + $filed.Securities)
$augOpCapital = [decimal]($filed.Equity + $filed.Debt + $q4.RetainedCash) - $liq
$debtFraction = [decimal]$filed.Debt / $augOpCapital
$initialSales = [decimal]$history.Revenue[1] + ([decimal]$q4.SalesLow + $q4.SalesHigh) / 2
$initialCreative = [decimal]$history.Creative[1] + ([decimal]$q4.CreativeLow + $q4.CreativeHigh) / 2
$initialBusiness = [decimal]$history.Business[1] + ([decimal]$q4.BusinessLow + $q4.BusinessHigh) / 2
$initialOther = $initialSales - $initialCreative - $initialBusiness
$q4Income = ($q4.EpsLow + $q4.EpsHigh) * $shares / 2
$q4ActualCashEstimate = $q4Income + $q4.SbComp + $q4.PpeDep + $q4.IntangibleAmort + $q4.CommAmort + $q4.WorkingCapitalRelease - $q4.CommOutlay
$excess = $liq + $q4ActualCashEstimate - $q4.Acquisition - $q4.PpeAdd - $q4.Buyback - $q4.TaxWithholding + $q4.PostCloseCashMovement - $q4.RetainedCash
$startReportedEquity = $filed.Equity + $q4Income + $q4.SbComp - $q4.Buyback - $q4.TaxWithholding
$currentAssetsRatio = [decimal]($filed.Receivables + $filed.Prepaid - $q4.CurrentCommissions) / $ttm.Revenue
$fixedOtherAssets = [decimal]($filed.RightOfUse + $filed.DeferredTaxAsset + $filed.OtherAssets - ($filed.Commissions - $q4.CurrentCommissions))
$fixedOtherClaims = [decimal]($filed.LeaseDebt + $filed.TaxClaims + $filed.DeferredLong + $filed.OtherLiabilities)
$topazAmortizable = $q4.Acquisition * $intangibleShare
$openingNetWorking = [decimal]($filed.Receivables + $filed.Prepaid - $q4.CurrentCommissions - $filed.Payables - $filed.Accruals - $filed.DeferredCurrent - $q4.WorkingCapitalRelease)

function Expand-Anchors([string]$InputRates) {
    $values = [decimal[]]($InputRates.Split(' '))
    $expanded = [decimal[]]::new(11)
    for ($section=0; $section -lt $anchorPeriods.Count-1; $section++) {
        $first=$anchorPeriods[$section]
        $last=$anchorPeriods[$section+1]
        for ($p=$first; $p -le $last; $p++) {
            $expanded[$p] = ($values[$section]*($last-$p) + $values[$section+1]*($p-$first)) / (100*($last-$first))
        }
    }
    return ,$expanded
}

function Measure-Outcome($Assumptions, [decimal]$Rate, [decimal]$Funding, [bool]$Freezing) {
    $series = @{}
    foreach ($input in $Assumptions.GetEnumerator()) {
        if ($input.Key -notin @('Weight','Growth','Return')) { $series[$input.Key] = Expand-Anchors $input.Value }
    }
    $otherRates = [decimal[]]$otherRevenueGrowth.Split(' ')
    $records = [object[]]::new(11)
    $newIntangibles = [decimal[]]::new(11)
    $creative = $initialCreative
    $business = $initialBusiness
    $other = $initialOther
    $debt = [decimal]$filed.Debt
    $equity = $startReportedEquity - $excess
    $working = $openingNetWorking
    $property = [decimal]($filed.Ppe+$q4.PpeAdd-$q4.PpeDep)
    $commission = [decimal]($filed.Commissions + $q4.CommOutlay - $q4.CommAmort)
    $intangible = [decimal]($filed.Intangibles - $q4.IntangibleAmort) + $topazAmortizable
    $goodwill = $filed.Goodwill + $q4.Acquisition - $topazAmortizable
    $payoutPv = [decimal]0
    $cumulativeInvestment = [decimal]0
    $errorMax = [decimal]0
    $discountStep = 1 / (1 + $Rate)
    $pvFactor = [decimal]1
    for ($p=1; $p -le 10; $p++) {
        $creative += $creative * ($series.CreativeActivity[$p] + $series.CreativeYield[$p])
        $business += $business * ($series.BusinessActivity[$p] + $series.BusinessYield[$p])
        $other += $other * $otherRates[$p-1] / 100
        $calendarScale = [decimal]1
        if ($p -eq 1) { $calendarScale = $calendarDays / [decimal]364 }
        $revenue = ($creative + $business + $other) * $calendarScale
        $gross = $revenue - (($creative+$business)*$series.Delivery[$p]+$other*(1-$otherRevenueGrossMargin))*$calendarScale
        $opCostRatio = $series.Rd[$p] + $series.Sales[$p] + $series.Admin[$p]
        $ebit = $gross - $revenue*$opCostRatio
        $capitalExpenditures = $revenue*$series.Capex[$p]
        $physicalDepreciation = $revenue*$series.Dep[$p]
        $newWorking = $revenue*$series.Working[$p]
        $acquisition = $revenue*$series.Acquisitions[$p]
        $commissionPaid = $revenue*$series.CommissionCash[$p]
        $commissionExp = $revenue*$series.CommissionAmort[$p]
        $newIntangibles[$p] = $acquisition*$intangibleShare
        $intangibleExp = [decimal]$existingIntangibleYears[$p-1]
        if ($p -eq 1) { $intangibleExp = $intangibleExp*$calendarDays/$fiscalDays }
        if ($p -eq 2) { $intangibleExp += [decimal]$existingIntangibleYears[0]*($fiscalDays-$calendarDays)/$fiscalDays }
        if ($p -le $intangibleLife) { $intangibleExp += $topazAmortizable/$intangibleLife }
        $lastEligible = $p-$intangibleLife
        if ($lastEligible -lt 1) { $lastEligible = 1 }
        for ($v=$lastEligible; $v -le $p; $v++) {
            $lifeFraction = [decimal]1
            if ($v -eq $p -or $v -eq $p-$intangibleLife) { $lifeFraction = [decimal]0.5 }
            $intangibleExp += $newIntangibles[$v]*$lifeFraction/$intangibleLife
        }
        if ($Freezing -and $p -gt $freezeYear) {
            $lock = $records[$freezeYear]
            $scale = $revenue/$lock.Revenue
            $ebit = $lock.Ebit*$scale
            $capitalExpenditures = $lock.Capex*$scale
            $physicalDepreciation = $lock.PpeDep*$scale
            $newWorking = $lock.Working*$scale
            $amortization = $lock.Da*$scale-$physicalDepreciation
            $intangibleLimit = $intangible+$newIntangibles[$p]
            if ($intangibleExp -gt $intangibleLimit) { $intangibleExp = $intangibleLimit }
            $commissionExp = $amortization-$intangibleExp
            $commissionLimit = $commission+$commissionPaid
            if ($commissionExp -gt $commissionLimit) {
                $commissionExp = $commissionLimit
                $intangibleExp = $amortization-$commissionExp
            }
        }
        $da = $physicalDepreciation + $commissionExp + $intangibleExp
        $workingDelta = $newWorking-$working
        $uses = $capitalExpenditures+$acquisition+$commissionPaid+$workingDelta
        $netReinvestment = $uses-$da
        $interest = $debt*$series.Interest[$p]
        $tax = ($ebit-$interest)*$series.Tax[$p]
        $netIncome = $ebit-$interest-$tax
        $debtInjection = $netReinvestment*$Funding
        $payout = $netIncome + $da + $debtInjection - $uses
        $cumulativeInvestment += $netReinvestment
        $property += $capitalExpenditures-$physicalDepreciation
        $commission += $commissionPaid-$commissionExp
        $intangible += $newIntangibles[$p]-$intangibleExp
        $goodwill += $acquisition-$newIntangibles[$p]
        $working = $newWorking
        $equity += $netIncome-$payout
        $debt = $filed.Debt+$cumulativeInvestment*$Funding
        $nonCashCurrentAssets = $currentAssetsRatio*$revenue
        $assets = $q4.RetainedCash+$nonCashCurrentAssets+$property+$commission+$intangible+$goodwill+$fixedOtherAssets
        $operatingLiabilities = $nonCashCurrentAssets-$working+$fixedOtherClaims
        $imbalance = [math]::Abs([decimal]($assets-$operatingLiabilities-$debt-$equity))
        if ($imbalance -gt $errorMax) { $errorMax = $imbalance }
        if ($imbalance -gt $tolerance -or $property -lt 0 -or $commission -lt 0 -or $intangible -lt 0) {
            throw "Independently rolled balance sheet fails at period $p."
        }
        $pvFactor *= $discountStep
        $payoutPv += $payout*$pvFactor
        $records[$p] = @{
            Revenue=$revenue; Creative=$creative*$calendarScale; Business=$business*$calendarScale
            OtherRevenue=$other*$calendarScale; Rd=$revenue*$series.Rd[$p]; SalesCost=$revenue*$series.Sales[$p]
            Admin=$gross-$revenue*($series.Rd[$p]+$series.Sales[$p])-$ebit
            Gross=$gross; Ebit=$ebit; NetIncome=$netIncome; Interest=$interest; Tax=$tax; Working=$working
            Capex=$capitalExpenditures; PpeDep=$physicalDepreciation; Da=$da; Other=$acquisition+$commissionPaid
            CommissionPaid=$commissionPaid; Acquisition=$acquisition; Property=$property; Intangible=$intangible
            CommissionAsset=$commission; Goodwill=$goodwill; Pv=$payout*$pvFactor
            DeltaWorking=$workingDelta; Invest=$netReinvestment; Borrow=$debtInjection; Payout=$payout
            Debt=$debt; Equity=$equity; InvestedCapital=$assets-$operatingLiabilities
        }
    }
    $g = [decimal]$Assumptions.Growth/100
    $R = $Rate
    if ($Assumptions.Return) { $R = [decimal]$Assumptions.Return/100 }
    $nopat = $records[10].Ebit*(1+$g)*(1-$series.Tax[10])
    $termInvest = $nopat*$g/$R
    $termBorrow = $termInvest*$Funding
    $afterTaxInterest = $debt*$series.Interest[10]*(1-$series.Tax[10])
    $finalPayout = $nopat-$afterTaxInterest-$termInvest+$termBorrow
    $terminal = $finalPayout/($Rate-$g)
    $terminalPv = $terminal*$pvFactor
    $rawEquity = $payoutPv+$terminalPv+$excess
    $floorEquity = $rawEquity
    if ($floorEquity -lt 0) { $floorEquity = 0 }
    return [pscustomobject]@{
        Rows=$records; BalanceError=$errorMax; Rate=$Rate; R=$R; G=$g
        Nopat=$nopat; TermInvestment=$termInvest; TermBorrowing=$termBorrow
        TermNi=$nopat-$afterTaxInterest; TermPayout=$finalPayout; TermValue=$terminal; TermPv=$terminalPv
        ExplicitPv=$payoutPv; RawEquity=$rawEquity; Value=$floorEquity/$shares
        TerminalPriorDebt=$debt; DebtForProportionalGrowth=$termBorrow/$g
        GordonPeriod12Interest=$debt*$series.Interest[10]*(1+$g)
        ActualPeriod12Interest=($debt+$termBorrow)*$series.Interest[10]
        Period10DiscountFactor=$pvFactor
    }
}

$preFloor = $recovery.Cash + $filed.Receivables*[decimal]$recovery.Ar + $filed.Ppe*[decimal]$recovery.Ppe + $recovery.Franchise - $filed.DebtPrincipal - $filed.Payables - $filed.TaxClaims - $recovery.ProcessCost
$distress = [decimal]0
if ($preFloor -gt 0) { $distress = $preFloor/(1+$terminalDiscount)/$shares }
$weights = [decimal]$recovery.Weight
$weightedValue = [decimal]$recovery.Weight*$distress
$baseResults = @{}
'Filed trailing bridge, FY25 + 9M26 - 9M25'
foreach ($metric in $ttm.GetEnumerator()) { '{0}: {1}' -f $metric.Key,$metric.Value }
'R={0}; cash={1}; excess={2}; August IC={3}; L={4}; Q4 OCF={5}; date periods fiscal/calendar={6}/{7}' -f $terminalDiscount,($excess+$q4.RetainedCash),$excess,$augOpCapital,$debtFraction,$q4ActualCashEstimate,$fiscalDays,$calendarDays
'FY26 base overall/creative/business/other: {0}/{1}/{2}/{3}' -f $initialSales,$initialCreative,$initialBusiness,$initialOther
$q3Revenue = [decimal]6760
$q3Ebit = [decimal]2354
$q4Revenue = $initialSales-$history.Revenue[1]
$q4PriorYear = [decimal]($history.Revenue[0]-$history.Revenue[2])
'Q3 annual revenue={0}; Q3 GAAP EBIT margin={1:P3}; Q4 guide YoY growth={2:P3}; prior Q4 CFO={3}; prior Q4 buyback={4}; prior Q4 award tax={5}' -f (4*$q3Revenue),($q3Ebit/$q3Revenue),($q4Revenue/$q4PriorYear-1),($history.OperatingCash[0]-$history.OperatingCash[2]),($history.Buybacks[0]-$history.Buybacks[2]),($history.AwardTax[0]-$history.AwardTax[2])
'Trailing GAAP and identified-item-adjusted EBIT margins: {0:P4}/{1:P4}; latest quarterly incremental EBIT per revenue dollar: {2:P4}' -f ($ttm.OperatingIncome/$ttm.Revenue),(($ttm.OperatingIncome+92+70+25)/$ttm.Revenue),(($q3Ebit-2173)/($q3Revenue-5988))
$fy24Capital = [decimal](14105+5628-7886+$q4.RetainedCash)
$fy25Capital = [decimal](11623+6210-6595+$q4.RetainedCash)
'ROIC FY25={0:P4}' -f ($history.OperatingIncome[0]*(1-[decimal]$history.Provision[0]/$history.Pretax[0])/(($fy24Capital+$fy25Capital)/2))
foreach ($item in $settings.GetEnumerator()) {
    $id = $item.Key
    $v = $item.Value
    $base = Measure-Outcome $v $terminalDiscount $debtFraction $false
    $baseResults[$id] = $base
    $lower = Measure-Outcome $v ($terminalDiscount - [decimal]'.01') $debtFraction $false
    $higher = Measure-Outcome $v ($terminalDiscount + [decimal]'.01') $debtFraction $false
    $noNew = Measure-Outcome $v $terminalDiscount 0 $false
    $locked = Measure-Outcome $v $terminalDiscount $debtFraction $true
    $weights += [decimal]$v.Weight
    $weightedValue += [decimal]$v.Weight*$base.Value
    ''
    'CASE {0}: base {1:N5}; r-100 {2:N5}; r+100 {3:N5}; zero funding {4:N5}; freeze {5:N5}' -f $id,$base.Value,$lower.Value,$higher.Value,$noNew.Value,$locked.Value
    $r1=$base.Rows[1]; $r5=$base.Rows[5]; $r10=$base.Rows[10]
    'P1: revenue {0:N3}; EBIT {1:N3}; NI {2:N3}; DA {3:N3}; capex {4:N3}; WC {5:N3}; other {6:N3}; debt {7:N3}; FCFE {8:N3}; FY27 fiscal sales {9:N3}' -f $r1.Revenue,$r1.Ebit,$r1.NetIncome,$r1.Da,$r1.Capex,$r1.DeltaWorking,$r1.Other,$r1.Borrow,$r1.Payout,($r1.Revenue*$fiscalDays/$calendarDays)
    'P5 lock: margin {0:P4}; capex {1:P4}; Da {2:P4}; WC {3:P4}' -f ($r5.Ebit/$r5.Revenue),($r5.Capex/$r5.Revenue),($r5.Da/$r5.Revenue),($r5.Working/$r5.Revenue)
    'P10: revenue {0:N3}; growth {1:P4}; gross margin {2:P4}; margin {3:P4}; capex {4:P4}; DA {5:P4}; net investment {6:N3}; debt {7:N3}; IC {8:N3}; P1-10 incremental EBIT/sales {9:P4}' -f $r10.Revenue,($r10.Revenue/$base.Rows[9].Revenue-1),($r10.Gross/$r10.Revenue),($r10.Ebit/$r10.Revenue),($r10.Capex/$r10.Revenue),($r10.Da/$r10.Revenue),$r10.Invest,$r10.Debt,$r10.InvestedCapital,(($r10.Ebit-$r1.Ebit)/($r10.Revenue-$r1.Revenue))
    'P5-P10 total operating cost change={0:N3}; P5 debt/EBIT={1:N4}' -f (($r10.Gross-$r10.Ebit)-($r5.Gross-$r5.Ebit)),($r5.Debt/$r5.Ebit)
    'Terminal: NOPAT {0:N3}; R {1:P4}; g/R {2:P4}; NI {3:N3}; net investment {4:N3}; borrowing {5:N3}; payout {6:N3}; TV {7:N3}; PV term {8:N3}; PV explicit {9:N3}; raw equity {10:N3}' -f $base.Nopat,$base.R,($base.G/$base.R),$base.TermNi,$base.TermInvestment,$base.TermBorrowing,$base.TermPayout,$base.TermValue,$base.TermPv,$base.ExplicitPv,$base.RawEquity
    'Debt tail: actual P10 close {0:N3}; debt required to grow in proportion at g {1:N3}; hypothetical Gordon P12 interest {2:N3}; P12 with debt roll {3:N3}' -f $base.TerminalPriorDebt,$base.DebtForProportionalGrowth,$base.GordonPeriod12Interest,$base.ActualPeriod12Interest
    'PV factor year10 {0:N10}; max balance difference USD millions (base, lower, higher, zero funding, freeze) {1} / {2} / {3} / {4} / {5}' -f $base.Period10DiscountFactor,$base.BalanceError,$lower.BalanceError,$higher.BalanceError,$noNew.BalanceError,$locked.BalanceError
    'Year | Sales (USD m) | EBIT | NI | FCFE | Debt | Operating equity | Invested capital'
    for ($p=1; $p -le 10; $p++) {
        $a = $base.Rows[$p]
        '{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3}' -f $p,$a.Revenue,$a.Ebit,$a.NetIncome,$a.Payout,$a.Debt,$a.Equity,$a.InvestedCapital
    }
}
if ($weights -ne 1) { throw 'Scenario weights do not sum to one.' }
'E pre-floor residual={0}; PV raw per share={1:N6}; recovery per share={2:N4}' -f $preFloor,($preFloor/(1+$terminalDiscount)/$shares),$distress
'E franchise proceeds required for first dollar to common={0:N3}' -f ($recovery.Franchise-$preFloor)
'Weighted value {0:N6}; weights={1}' -f $weightedValue,$weights

# Check the actual published table entries after the independent recomputation.
$modelReport = Join-Path $PSScriptRoot '../03-model.md'
$publishedRows = 0
$publishedCells = 0
$mismatches = 0
$sectionId = $null
$tableNumber = -1
foreach ($line in Get-Content -LiteralPath $modelReport -Encoding UTF8) {
    if ($line -match '^### ([A-E])\s') {
        $sectionId = $Matches[1]
        $tableNumber = -1
    }
    if ($sectionId -notin $baseResults.Keys -or $line -notmatch '^\|\s*(\d+)\s*\|') { continue }
    $p = [int]$Matches[1]
    if ($p -eq 1) { $tableNumber++ }
    if ($tableNumber -lt 0 -or $tableNumber -gt 2) { continue }
    $record = $baseResults[$sectionId].Rows[$p]
    $previousRevenue = $initialSales
    if ($p -gt 1) { $previousRevenue = $baseResults[$sectionId].Rows[$p-1].Revenue }
    $shown = @(switch ($tableNumber) {
        0 {
            $record.Creative/1000; $record.Business/1000; $record.OtherRevenue/1000; $record.Revenue/1000
            100*($record.Revenue/$previousRevenue-1)
            $record.Gross/1000; $record.Rd/1000; $record.SalesCost/1000; $record.Admin/1000
            $record.Ebit/1000; 100*$record.Ebit/$record.Revenue
            $record.Interest/1000; $record.Tax/1000; $record.NetIncome/1000
        }
        1 {
            $record.Da/1000; $record.Capex/1000; $record.DeltaWorking/1000; $record.CommissionPaid/1000
            $record.Acquisition/1000; $record.Invest/1000; $record.Borrow/1000; $record.Payout/1000; $record.Pv/1000
        }
        2 {
            $record.Working/1000; $record.Property/1000; $record.Intangible/1000; $record.CommissionAsset/1000
            $record.Goodwill/1000; $record.InvestedCapital/1000; $record.Debt/1000; $record.Equity/1000
        }
    })
    $cells = $line.Trim().Trim('|').Split('|')
    if ($cells.Count -ne $shown.Count+1) { throw "Unexpected table width for $sectionId/$tableNumber/$p." }
    for ($j=0; $j -lt $shown.Count; $j++) {
        $published = [decimal]($cells[$j+1].Trim().Replace([char]0x2212, [char]0x002D))
        $rounding = [decimal]'0.0005'
        if ($tableNumber -eq 0 -and $j -in @(4,10)) { $rounding = [decimal]'0.005' }
        if ([math]::Abs([decimal]($published-$shown[$j])) -gt $rounding) {
            $mismatches++
            'Printed discrepancy {0}/{1}/{2}, field {3}: published {4}, recomputed {5}' -f $sectionId,$tableNumber,$p,($j+1),$published,$shown[$j]
        }
        $publishedCells++
    }
    $publishedRows++
}
'Compared {0} annual rows and {1} displayed amounts; discrepancies beyond rounding: {2}.' -f $publishedRows,$publishedCells,$mismatches
if ($publishedRows -ne 120) { throw 'Did not compare all published annual rows.' }
