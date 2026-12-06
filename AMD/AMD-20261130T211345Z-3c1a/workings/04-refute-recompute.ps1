param([switch]$Detail)
$ErrorActionPreference = 'Stop'
# Read the prior stage's published driver judgments only. Every valuation and check below is independent.
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

# AMD FY2025 Form 10-K statements of operations and cash flows, and Q3 2026 Form 10-Q.
# FY2025, 9M2025, 9M2026. Signs on the five WC rows are those in the cash flow statements.
$reported = [ordered]@{
    Revenue        = [decimal[]]@(34639,24369,35166)
    GrossProfit    = [decimal[]]@(17152,11575,18829)
    EBIT           = [decimal[]]@(3694,1942,6298)
    NetIncome      = [decimal[]]@(4335,2824,6108)
    ContinuingNI   = [decimal[]]@(4269,2649,6105)
    CoreDA         = [decimal[]]@(750,556,666)
    AcquiredDA     = [decimal[]]@(2254,1697,1629)
    Capex          = [decimal[]]@(974,752,1845)
    SBC            = [decimal[]]@(1638,1152,1513)
    RD             = [decimal[]]@(8091,5761,7728)
    Acquisitions   = [decimal[]]@(1760,1716,129)
    Investments    = [decimal[]]@(502,432,1082)
    ContinuingCFO  = [decimal[]]@(6493,4189,6523)
    Receivables    = [decimal[]]@(-121,-7,-2894)
    Inventory      = [decimal[]]@(-2189,-1579,-3543)
    Prepaids       = [decimal[]]@(-11,-259,-2061)
    Payables       = [decimal[]]@(410,998,4483)
    OtherAccrued   = [decimal[]]@(-467,-998,384)
    DataCenter     = [decimal[]]@(16635,11255,21039)
    Client         = [decimal[]]@(10640,7543,8896)
    Gaming         = [decimal[]]@(3910,3067,2272)
    Embedded       = [decimal[]]@(3454,2504,2959)
    DataCenterEBIT = [decimal[]]@(3603,1851,6584)
    CAndGEBIT      = [decimal[]]@(2855,2130,1730)
    EmbeddedEBIT   = [decimal[]]@(1243,886,1177)
    AllOtherEBIT   = [decimal[]]@(-4007,-2925,-3193)
}
# Rate, share and opening statement inputs independently transcribed from the cited releases.
[decimal]$riskFree = 0.0493
[decimal]$premium = 0.0441
[decimal]$discountRate = $riskFree + $premium
[decimal]$valuationShares = (1656317509 + 466267 + 25000000) / [decimal]1000000
$asOf = [datetime]'2026-11-30'
$september = [datetime]'2026-09-26'
$december = [datetime]'2026-12-26'
[decimal]$earnoutCarrying = 348
[decimal]$earnoutFairValue = 261 # Sanmina FY2026 Form 10-K, Note 16, payer's latest fair value.
$noteTerms = @(
    @{Principal=[decimal]625; Coupon=[decimal]0.04319; Due=[datetime]'2028-03-24'}
    @{Principal=[decimal]1250; Coupon=[decimal]0.04600; Due=[datetime]'2029-08-17'}
    @{Principal=[decimal]750; Coupon=[decimal]0.02375; Due=[datetime]'2030-06-01'}
    @{Principal=[decimal]1500; Coupon=[decimal]0.05000; Due=[datetime]'2031-08-17'}
    @{Principal=[decimal]500; Coupon=[decimal]0.03924; Due=[datetime]'2032-06-01'}
    @{Principal=[decimal]1000; Coupon=[decimal]0.05250; Due=[datetime]'2033-08-17'}
    @{Principal=[decimal]1000; Coupon=[decimal]0.05500; Due=[datetime]'2036-08-17'}
    @{Principal=[decimal]500; Coupon=[decimal]0.04393; Due=[datetime]'2052-06-01'}
)
[decimal]$face = 0
[decimal]$couponTotal = 0
foreach ($note in $noteTerms) {
    $face += $note.Principal
    $couponTotal += $note.Principal*$note.Coupon
}

function Get-Factor([decimal]$rate,[int]$years) {
    [decimal]$factor = 1
    for ($i = 0; $i -lt $years; $i++) { $factor *= ([decimal]1+$rate) }
    return $factor
}
function Get-FiscalClose([int]$year) {
    $day = [datetime]::new($year,12,31)
    while ($day.DayOfWeek -ne [DayOfWeek]::Saturday) { $day = $day.AddDays(-1) }
    return $day
}
function Get-Driver([decimal[]]$settings,[int]$year) {
    $checkpoints = @(1,3,5,10)
    for ($i = 1; $i -lt $checkpoints.Count; $i++) {
        if ($year -le $checkpoints[$i]) {
            [decimal]$fraction = ($year-$checkpoints[$i-1]) / [decimal]($checkpoints[$i]-$checkpoints[$i-1])
            return $settings[$i-1]*([decimal]1-$fraction)+$settings[$i]*$fraction
        }
    }
    throw 'Invalid period.'
}
function Get-FiscalSales($inputs,[int]$year) {
    $growth = @($inputs.CPU,$inputs.AI,$inputs.Client,$inputs.Gaming,$inputs.Embedded)
    for ($segment=0; $segment -lt 5; $segment++) {
        [decimal]$revenue = $inputs.FirstFiscal[$segment]
        for ($i=2028; $i -le $year; $i++) { $revenue *= ([decimal]1+$growth[$segment][$i-2028]) }
        $revenue
    }
}
function Get-Interest([decimal]$debt,[datetime]$from,[datetime]$to,[decimal]$newCoupon,[bool]$prorate) {
    # All opening principal pays the new coupon except while an original note's terms still apply.
    [decimal]$original = 0
    [decimal]$adjustment = 0
    foreach ($note in $noteTerms) {
        if ($note.Due.Year -lt $to.Year) { continue }
        $original += $note.Principal
        [decimal]$fraction = 1
        if ($prorate -and $note.Due -lt $to) {
            # The annual windows run Nov. 30 to Nov. 30. The notes' 30/360 convention
            # makes the maturity split a count of 30-day months plus residual days.
            [decimal]$oldDays = ($note.Due.Year-$from.Year)*360 + ($note.Due.Month-$from.Month)*30 + $note.Due.Day-$from.Day
            $fraction = $oldDays / [decimal]360
        }
        $adjustment += $note.Principal * ($note.Coupon-$newCoupon) * $fraction
    }
    if ($original -gt $debt) { $adjustment *= $debt / $original }
    return $debt*$newCoupon+$adjustment
}
function Get-CashTax([decimal]$ebit,[decimal]$interest,[decimal]$amort,[decimal]$rate,[decimal]$credit) {
    [decimal]$charge = ($ebit-$interest+$amort*$nondeductibleAmort)*$rate-$credit
    return [math]::Max([decimal]0,$charge)
}
function Get-Opening([bool]$reclassEarnout) {
    # September balance by account, with all asset classes and classifications checked to filed balances.
    [decimal]$working = 9209+11463+3023-7756-6231-499-100+4000
    [decimal]$other = 10020-1348-1900-306-1837-2726+1179+905
    [decimal]$book = 68389+7079-15776+4000-3654-(821-295)+1179+905
    [decimal]$initial = $working+3929+25470+15101+$other
    if ($initial -ne $book) { throw 'Independent opening book-capital check failed.' }
    [decimal]$dealGoodwill = 8200+1500-2200
    [decimal]$elapsedFraction = ($asOf-$september).Days/[decimal]($december-$september).Days
    [decimal]$stubInterest = $couponTotal * ($december-$september).Days / [decimal]365
    [decimal]$stubEBIT = 17000*[decimal]0.55-2500-1250-560-527
    [decimal]$stubTax = Get-CashTax $stubEBIT $stubInterest 527 $taxRate[0] 0
    [decimal]$deltaLiquid = $elapsedFraction*($stubEBIT-$stubInterest-$stubTax+270+527+560-850-2500-300-450)
    [decimal]$liquid = 15776+$deltaLiquid-1000-2500-1350
    [decimal]$separateAssets = 248+1100*[decimal]0.85+1900*[decimal]0.55+306*[decimal]0.85+100*[decimal]0.90+1000*[decimal]0.95+2500*[decimal]0.80
    [decimal]$earnoutPV = 0
    if ($reclassEarnout) {
        $initial -= $earnoutCarrying
        $other -= $earnoutCarrying
        $earnoutPV = $earnoutFairValue
    }
    $result = @{
        Working=$working+$elapsedFraction*2500
        PPE=3929+$elapsedFraction*(850-270)
        Goodwill=25470+$dealGoodwill
        Intangibles=15101+2200-$elapsedFraction*527
        Other=$other+$elapsedFraction*300
        Equity=[decimal]0
        Debt=$face
        Leverage=$face/$initial
        Excess=$liquid-4000+$separateAssets-905+$earnoutPV
        Liquid=$liquid
        EarnoutPV=$earnoutPV
        LatestCapital=$initial
    }
    $result.Equity = $result.Working+$result.PPE+$result.Goodwill+$result.Intangibles+$result.Other-$face
    return $result
}
function Invoke-IndependentValue($inputs,$startBalance,[decimal]$rate,[bool]$prorate,[bool]$noBorrow,[bool]$hold,[bool]$removePremium) {
    [decimal]$debt = $startBalance.Debt
    [decimal]$ppe = $startBalance.PPE
    [decimal]$intangible = $startBalance.Intangibles
    [decimal]$working = $startBalance.Working
    [decimal]$otherCapital = $startBalance.Other
    [decimal]$equity = $startBalance.Equity
    [decimal]$divisor = 1
    [decimal]$sumPV = 0
    [decimal]$previousRevenue = 0
    [decimal]$maximumBalanceError = 0
    $rows = @()
    $grossMarginDrivers = @($inputs.CPUGross,$inputs.AIGross,$inputs.ClientGross,$inputs.GamingGross,$inputs.EmbeddedGross)
    for ($period=1; $period -le 10; $period++) {
        $periodFrom = $asOf.AddYears($period-1)
        $periodTo = $asOf.AddYears($period)
        $fiscalEndPrevious = Get-FiscalClose ($periodTo.Year-1)
        $fiscalEndCurrent = Get-FiscalClose $periodTo.Year
        [decimal]$daysPreviousFiscal = ($fiscalEndPrevious-(Get-FiscalClose ($periodTo.Year-2))).Days
        [decimal[]]$earlierFiscal = @(6500,6319,2350,533,1298)
        if ($period -eq 1) {
            $daysPreviousFiscal = ($december-$september).Days
        } else {
            $earlierFiscal = @(Get-FiscalSales $inputs ($periodTo.Year-1))
        }
        [decimal[]]$currentFiscal = @(Get-FiscalSales $inputs $periodTo.Year)
        [decimal]$a = ($fiscalEndPrevious-$periodFrom).Days / $daysPreviousFiscal
        [decimal]$b = ($periodTo-$fiscalEndPrevious).Days / [decimal]($fiscalEndCurrent-$fiscalEndPrevious).Days
        [decimal]$rawRevenue = 0
        [decimal]$grossIncome = 0
        [decimal]$laterRevenue = 0
        [decimal[]]$segments = @(0,0,0,0,0)
        for ($segment=0; $segment -lt 5; $segment++) {
            [decimal]$later = $currentFiscal[$segment]*$b
            $laterRevenue += $later
            $segments[$segment] = $earlierFiscal[$segment]*$a+$later
            $rawRevenue += $segments[$segment]
            [decimal]$grossRevenueBasis = $segments[$segment]
            if ($period -eq 1) { $grossRevenueBasis = $later }
            $grossIncome += $grossRevenueBasis*(Get-Driver $grossMarginDrivers[$segment] $period)
        }
        [decimal]$operatingResearch = $rawRevenue*(Get-Driver $inputs.Research $period)
        [decimal]$overheadCost = $rawRevenue*(Get-Driver $inputs.Overhead $period)
        [decimal]$sbcCost = $rawRevenue*(Get-Driver $inputs.SBC $period)
        [decimal]$capex = $rawRevenue*(Get-Driver $inputs.Capex $period)
        [decimal]$dep = $rawRevenue*(Get-Driver $inputs.Dep $period)
        [decimal]$amort = $legacyAcquiredAmortFY27to36[$period-1]
        [decimal]$other = $rawRevenue*(Get-Driver $inputs.Other $period)
        if ($period -eq 1) {
            $grossIncome += 9350*$a
            $operatingResearch = 2500*$a+$laterRevenue*$inputs.Research[0]
            $overheadCost = 1250*$a+$laterRevenue*$inputs.Overhead[0]
            $sbcCost = 560*$a+$laterRevenue*$inputs.SBC[0]
            $capex = 850*$a+$laterRevenue*$inputs.Capex[0]
            $dep = 270*$a+$laterRevenue*$inputs.Dep[0]
            $amort = 527*$a+2042*$b
            $other = 300*$a+$laterRevenue*$inputs.Other[0]
        }
        if ($period -le 8) { $amort += 275 }
        $other += $inputs.Support[$period-1]
        $segments[1] -= $inputs.Warrant[$period-1]
        [decimal]$revenue = $rawRevenue-$inputs.Warrant[$period-1]
        [decimal]$grossAfterCosts = $grossIncome-$inputs.Idle[$period-1]-$inputs.Warrant[$period-1]
        [decimal]$ebit = $grossAfterCosts-$operatingResearch-$overheadCost-$sbcCost-$amort
        [decimal]$targetWorking = $rawRevenue*(Get-Driver $inputs.WC $period)+[math]::Max([decimal]4000,$revenue*$cashReserveRatio)
        if ($hold -and $period -gt $inputs.PreFade) {
            $anchor = $rows[$inputs.PreFade-1]
            $ebit = $revenue*($anchor.EBIT/$anchor.Revenue)
            $capex = $revenue*($anchor.Capex/$anchor.Revenue)
            $dep = $revenue*($anchor.DA/$anchor.Revenue)-$amort
            $targetWorking = $revenue*($anchor.Working/$anchor.Revenue)
        } else {
            $dep = [math]::Min($dep,($ppe+$capex/2)*$maximumDepreciationOfAvailablePPE)
        }
        [decimal]$da = $dep+$amort
        [decimal]$workingDelta = $targetWorking-$working
        [decimal]$investmentNet = ($capex+$workingDelta+$other)-$da
        [decimal]$newDebt = [math]::Max(-$debt,$startBalance.Leverage*$investmentNet)
        if ($noBorrow -and $newDebt -gt 0) { $newDebt = 0 }
        [decimal]$interest = Get-Interest $debt $periodFrom $periodTo $inputs.DebtRate $prorate
        [decimal]$tax = Get-CashTax $ebit $interest $amort $taxRate[$period-1] $legacyCredits[$period-1]
        [decimal]$netIncome = $ebit-$interest-$tax
        [decimal]$cashToOwners = $netIncome+$da-$capex-$workingDelta-$other+$newDebt
        $divisor *= [decimal]1+$rate
        $sumPV += $cashToOwners/$divisor
        $equity += $netIncome-$cashToOwners
        $debt += $newDebt
        $ppe += $capex-$dep
        $intangible -= $amort
        $working = $targetWorking
        $otherCapital += $other
        [decimal]$capital = $ppe+$intangible+$working+$otherCapital+$startBalance.Goodwill
        [decimal]$error = [math]::Abs($capital-$debt-$equity)
        $maximumBalanceError = [math]::Max($maximumBalanceError,$error)
        if ($error -gt [decimal]0.000001 -or $ppe -lt 0 -or $intangible -lt 0) { throw 'Forecast operating balance failed.' }
        [decimal]$revenueTotal = 0
        foreach ($segmentRevenue in $segments) { $revenueTotal += $segmentRevenue }
        if ([math]::Abs($revenueTotal-$revenue) -gt [decimal]0.000001) { throw 'Segment revenue reconciliation failed.' }
        [decimal]$periodGrowth = 0
        if ($period -gt 1) { $periodGrowth = $revenue/$previousRevenue-1 }
        $rows += [pscustomobject]@{
            Revenue=$revenue; EBIT=$ebit; Capex=$capex; DA=$da; Working=$working
            NI=$netIncome; Owner=$cashToOwners; Interest=$interest; Tax=$tax; Growth=$periodGrowth
            Capital=$capital; Debt=$debt; Equity=$equity; NetInvestment=$investmentNet; Amort=$amort
        }
        $previousRevenue = $revenue
    }
    $last = $rows[9]
    [decimal]$g = $inputs.Growth
    [decimal]$returnOnNewCapital = $inputs.Return
    if ($returnOnNewCapital -eq 0 -or $removePremium) { $returnOnNewCapital = $rate }
    $end10 = $asOf.AddYears(10)
    [decimal]$nextEbit = $last.EBIT*([decimal]1+$g)
    [decimal]$nextAmort = $last.Amort*([decimal]1+$g)
    [decimal]$nextInterest = Get-Interest $debt $end10 $end10.AddYears(1) $inputs.DebtRate $prorate
    [decimal]$nopat = $nextEbit-(Get-CashTax $nextEbit 0 $nextAmort $taxRate[9] 0)
    [decimal]$terminalNI = $nextEbit-$nextInterest-(Get-CashTax $nextEbit $nextInterest $nextAmort $taxRate[9] 0)
    [decimal]$requiredInvestment = $g/$returnOnNewCapital*$nopat
    [decimal]$terminalBorrowing = $startBalance.Leverage*$requiredInvestment
    if ($noBorrow) { $terminalBorrowing = 0 }
    [decimal]$terminalCF = $terminalNI-$requiredInvestment+$terminalBorrowing
    [decimal]$valueAt10 = $terminalCF/($rate-$g)
    [decimal]$raw = ($startBalance.Excess+$sumPV+$valueAt10/$divisor)/$valuationShares
    if ([math]::Abs($last.Growth-$g) -gt [decimal]0.02 -or $g -ge $rate) { throw 'Terminal convergence failed.' }
    return [pscustomobject]@{
        Raw=$raw; Share=[math]::Max([decimal]0,$raw); Rows=$rows; NOPAT=$nopat; Inv11=$requiredInvestment
        PVOwner=$sumPV; TV=$valueAt10; PVTV=$valueAt10/$divisor; Return=$returnOnNewCapital
        MaxBalanceError=$maximumBalanceError
    }
}

if ((Get-Factor 0.10 2) -ne [decimal]1.21 -or (Get-Driver @(0.10,0.20,0.30,0.40) 2) -ne [decimal]0.15) {
    throw 'Known-value checks failed.'
}
$trailing = @{}
foreach ($key in $reported.Keys) {
    $vector = $reported[$key]
    $trailing[$key] = $vector[0]-$vector[1]+$vector[2]
    'TTM {0} | {1}' -f $key,$trailing[$key]
}
[decimal]$ttmWorkingInvestment = -($trailing.Receivables+$trailing.Inventory+$trailing.Prepaids+$trailing.Payables+$trailing.OtherAccrued)
'TTM totals: D&A {0} | WC investment {1} | CFO less capex {2} | Gross margin {3:P4} | GAAP EBIT margin {4:P4}' -f ($trailing.CoreDA+$trailing.AcquiredDA),$ttmWorkingInvestment,($trailing.ContinuingCFO-$trailing.Capex),($trailing.GrossProfit/$trailing.Revenue),($trailing.EBIT/$trailing.Revenue)
if ($trailing.EBIT -ne ($trailing.DataCenterEBIT+$trailing.CAndGEBIT+$trailing.EmbeddedEBIT+$trailing.AllOtherEBIT) -or
    $trailing.Revenue -ne ($trailing.DataCenter+$trailing.Client+$trailing.Gaming+$trailing.Embedded)) {
    throw 'Reported segment totals do not reconcile.'
}

$originalOpening = Get-Opening $false
$correctedOpening = Get-Opening $true
'As-of {0:yyyy-MM-dd} | 10-year {1} | ERP {2} | r {3} | shares {4}' -f $asOf,$riskFree,$premium,$discountRate,$valuationShares
'Opening: liquid {0:F6} | earnout PV {1:F6} | operating capital {2} -> {3} | L {4:F12} -> {5:F12} | excess {6:F6} -> {7:F6}' -f $originalOpening.Liquid,$correctedOpening.EarnoutPV,$originalOpening.LatestCapital,$correctedOpening.LatestCapital,$originalOpening.Leverage,$correctedOpening.Leverage,$originalOpening.Excess,$correctedOpening.Excess
[decimal]$weightedBase = 0
[decimal]$weightedEarnout = 0
[decimal]$weightedMaturity = 0
[decimal]$weightedMoat = 0
[decimal]$probabilitySum = $distress.Probability
$published = @{A=[decimal]854.3749; B=[decimal]393.2751; C=[decimal]178.5647; D=[decimal]205.4842; E=[decimal]226.4067}
$publishedSensitivities = @{
    A=[decimal[]]@(1037.4278,721.9218,835.9824,890.9917)
    B=[decimal[]]@(467.6420,338.5041,382.8770,424.5310)
    C=[decimal[]]@(210.9396,154.4667,174.5436,180.8618)
    D=[decimal[]]@(241.5127,178.6398,201.4573,205.2799)
    E=[decimal[]]@(259.2488,200.4253,220.9367,240.7102)
}
foreach ($id in $scenarios.Keys) {
    $terms = $scenarios[$id]
    $probabilitySum += $terms.Probability
    $base = Invoke-IndependentValue $terms $originalOpening $discountRate $false $false $false $false
    if ([math]::Abs($base.Share-$published[$id]) -gt [decimal]0.0001) { throw "Published independent value mismatch for $id." }
    $withEarnout = Invoke-IndependentValue $terms $correctedOpening $discountRate $false $false $false $false
    $withMaturity = Invoke-IndependentValue $terms $correctedOpening $discountRate $true $false $false $false
    $stripPremium = $id -in @('B','C','D')
    $corrected = Invoke-IndependentValue $terms $correctedOpening $discountRate $true $false $false $stripPremium
    $low = Invoke-IndependentValue $terms $correctedOpening ($discountRate-[decimal]0.01) $true $false $false $stripPremium
    $high = Invoke-IndependentValue $terms $correctedOpening ($discountRate+[decimal]0.01) $true $false $false $stripPremium
    $noBorrow = Invoke-IndependentValue $terms $correctedOpening $discountRate $true $true $false $stripPremium
    $hold = Invoke-IndependentValue $terms $correctedOpening $discountRate $true $false $true $stripPremium
    $baseLow = Invoke-IndependentValue $terms $originalOpening ($discountRate-[decimal]0.01) $false $false $false $false
    $baseHigh = Invoke-IndependentValue $terms $originalOpening ($discountRate+[decimal]0.01) $false $false $false $false
    $baseNoBorrow = Invoke-IndependentValue $terms $originalOpening $discountRate $false $true $false $false
    $baseHold = Invoke-IndependentValue $terms $originalOpening $discountRate $false $false $true $false
    [decimal[]]$originalSensitivities = @($baseLow.Share,$baseHigh.Share,$baseNoBorrow.Share,$baseHold.Share)
    for ($check=0;$check -lt $originalSensitivities.Count;$check++) {
        if ([math]::Abs($originalSensitivities[$check]-$publishedSensitivities[$id][$check]) -gt [decimal]0.0001) {
            throw "Published sensitivity mismatch for $id at $check."
        }
    }
    $weightedBase += $terms.Probability*$base.Share
    $weightedEarnout += $terms.Probability*$withEarnout.Share
    $weightedMaturity += $terms.Probability*$withMaturity.Share
    $weightedMoat += $terms.Probability*$corrected.Share
    'AUDIT {0} | base {1:F6} | earnout {2:F6} | maturity {3:F6} | corrected {4:F6} | old freeze {5:F6}' -f $id,$base.Share,$withEarnout.Share,$withMaturity.Share,$corrected.Share,$baseHold.Share
    'SENS {0} | {1:F6} | {2:F6} | {3:F6} | {4:F6}' -f $id,$low.Share,$high.Share,$noBorrow.Share,$hold.Share
    'TERMINAL {0} | NOPAT {1:F6} | old invest {2:F6} | corrected invest {3:F6} | P10 detailed invest {4:F6} | R {5} | old PV owner {6:F6} | old PV TV {7:F6} | corrected PV owner {8:F6} | corrected PV TV {9:F6}' -f $id,$corrected.NOPAT,$base.Inv11,$corrected.Inv11,$corrected.Rows[9].NetInvestment,$corrected.Return,$base.PVOwner,$base.PVTV,$corrected.PVOwner,$corrected.PVTV
    'CHECK {0} | P1 revenue {1:F6} | P1 owner {2:F6} | P10 growth {3:P4} | P10 EBIT margin {4:P4} | P1-5 increment EBIT/revenue {5:P4} | max balance residual {6}' -f $id,$corrected.Rows[0].Revenue,$corrected.Rows[0].Owner,$corrected.Rows[9].Growth,($corrected.Rows[9].EBIT/$corrected.Rows[9].Revenue),(($corrected.Rows[4].EBIT-$corrected.Rows[0].EBIT)/($corrected.Rows[4].Revenue-$corrected.Rows[0].Revenue)),$corrected.MaxBalanceError
    if ($Detail) {
        for ($year=0;$year -lt 10;$year++) {
            $line=$corrected.Rows[$year]
            'YEAR {0} | {1} | Revenue {2:F6} | EBIT {3:F6} | Interest {4:F6} | NI {5:F6} | Net investment {6:F6} | Owner CF {7:F6} | capital {8:F6} | debt {9:F6} | equity {10:F6}' -f $id,($year+1),$line.Revenue,$line.EBIT,$line.Interest,$line.NI,$line.NetInvestment,$line.Owner,$line.Capital,$line.Debt,$line.Equity
        }
    }
}
if ($probabilitySum -ne 1) { throw 'Probabilities fail.' }
[decimal]$recovery = 3500+4800+2500+2100+9000
[decimal]$claims = 12000+6300+4700+1750
[decimal]$fValue = ($recovery-$claims)/(Get-Factor $discountRate 3)/$valuationShares
'AUDIT F | proceeds {0} | claims {1} | raw/share {2:F6} | floored {3:F6}' -f $recovery,$claims,$fValue,[math]::Max([decimal]0,$fValue)
'WEIGHT | original {0:F8} | earnout {1:F8} ({2:+0.00000000;-0.00000000}) | maturity {3:F8} ({4:+0.00000000;-0.00000000}) | moat {5:F8} ({6:+0.00000000;-0.00000000}) | probabilities {7}' -f $weightedBase,$weightedEarnout,($weightedEarnout-$weightedBase),$weightedMaturity,($weightedMaturity-$weightedEarnout),$weightedMoat,($weightedMoat-$weightedMaturity),$probabilitySum
'Historical normalization check | FY24 {0}; FY25 {1}; TTM {2}' -f (1900+186+65),(3694+440-67),($trailing.EBIT-360)
'Historical adjusted ROIC | FY24 {0:P4} | FY25 {1:P4} | TTM {2:P4}' -f (2151*[decimal]0.82/54186),(4067*[decimal]0.82/55697),(7690*[decimal]0.82/59738)
'Normalized incremental operating margin | FY25 vs FY24 {0:P4} | 9M26 vs 9M25 {1:P4}' -f ((4067-2151)/[decimal](34639-25785)),((6298-(1942+800-67))/[decimal](35166-24369))
'Broadcom proxy return | {0:P4}' -f (35306*[decimal]4/3*[decimal]0.80/(99690+61079-23975))
'Q3 EBIT margin {0:P4} | Q4 projected EBIT margin {1:P4} | filed TTM cash capex/revenue {2:P4}' -f (2832/[decimal]13377),(4513/[decimal]17000),($trailing.Capex/$trailing.Revenue)
