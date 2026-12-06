$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Independent BBWI audit. USD millions unless indicated. Filed values and prior stage assumptions.
$valuation = [datetime]'2026-11-30'
$rate = [decimal]0.0493 + [decimal]0.0441
$shares = [decimal]198.824759
$tax = [decimal]0.255
$holidayTax = [decimal]0.257
$creditCap = [decimal]2.8
$minimumCash = [decimal]250
$face = [decimal]3382
$financeLease = [decimal]20
$bookDebt = [decimal]3367
$equity = [decimal]-1109
$cash = [decimal]318
$eastonBook = [decimal]81
$eastonProceeds = [decimal]65
$novemberBuybacks = [decimal]20
$dividendPriorOwners = [decimal]0.20 * [decimal]197.824759
$nci = [decimal]2
$novemberHistoryShare = [decimal]0.34
$novemberTime = [decimal]30 / [decimal]91
$annualFY26CapexGuidance = [decimal]215
$holidayDA = [decimal]61
$holidayExpenseRatios = @(0.426,0.150,0.157,0.040,0.053)
$facilityExpiry = [datetime]'2030-05-22'
$undrawn = [decimal]741
$lettersOfCredit = [decimal]9
$commitmentFee = [decimal]0.003
$letterFee = [decimal]0.0125

# Source rows: FY25 10-K consolidated statements; Q3 FY26 10-Q, current/prior 39 weeks.
# Rows store FY25, 2026 current YTD and 2025 prior YTD in that order.
$history = [ordered]@{
    Revenue=@(7291,4469,4567); Gross=@(3189,1917,1945); EBIT=@(1126,555,527); NI=@(649,339,246)
    CompanyAdjEBIT=@(1156,497,542); CompanyAdjNI=@(669,242,254); DA=@(254,177,191)
    Capex=@(237,155,174); SBC=@(31,17,25); CFO=@(1102,251,225); OtherInvesting=@(1,1,-2)
    ARC=@(25,3,36); InventoryC=@(37,-582,-516); PayableC=@(111,475,390); OtherWC=@(-3,-44,-23)
    Stores=@(5582,3363,3529); Direct=@(1395,827,815); Other=@(314,279,223)
}
$bondInputs = @(
    @{Face=444; Coupon=0.0525; Legacy='2028-02-01'; Maturity='2028-02-01'}
    @{Face=232; Coupon=0.0750; Legacy='2029-06-01'; Maturity='2029-06-15'}
    @{Face=844; Coupon=0.06625; Legacy='2030-10-01'; Maturity='2030-10-01'}
    @{Face=284; Coupon=0.0695; Legacy='2033-03-01'; Maturity='2033-03-01'}
    @{Face=802; Coupon=0.06875; Legacy='2035-11-01'; Maturity='2035-11-01'}
    @{Face=575; Coupon=0.0675; Legacy='2036-07-01'; Maturity='2036-07-01'}
    @{Face=201; Coupon=0.0760; Legacy='2037-07-01'; Maturity='2037-07-15'}
    @{Face=20; Coupon=0.0700; Legacy='2028-11-30'; Maturity='2028-11-30'}
)
$caseInputs = [ordered]@{
 A=@{
  P=0.35; G=0.020; Refi=0.0675; Return=0.18; NovPenalty=0
  Growth=@(
   @(0.005,0.025,0.035,0.035,0.030,0.0275,0.025,0.0235,0.0215,0.020),
   @(0.040,0.045,0.048,0.045,0.040,0.035,0.030,0.0275,0.023,0.020),
   @(0.14,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.0275)
  )
  First=@(0.394,1.020,1.010,0.0465,0.980)
  Costs=@(@(0.397,0.163,0.170,0.045,0.073),@(0.392,0.158,0.169,0.044,0.071),@(0.396,0.160,0.169,0.044,0.072))
  Working=@(@(0.160,0.708,0.085),@(0.155,0.700,0.083),@(0.152,0.690,0.083))
  Capex=@(0.0330,0.0345,0.0370); DA=@(0.0340,0.0335,0.0320,0.0310)
 }
 B=@{
  P=0.15; G=0.0225; Refi=0.0700; Return=0.18; NovPenalty=0
  Growth=@(
   @(-0.030,-0.020,-0.010,0,0.005,0.010,0.0125,0.015,0.0175,0.0175),
   @(0.020,0.030,0.030,0.028,0.026,0.025,0.024,0.023,0.0225,0.0225),
   @(0.28,0.25,0.22,0.19,0.16,0.13,0.10,0.08,0.07,0.05)
  )
  First=@(0.399,1.010,1.005,0.046,0.990)
  Costs=@(@(0.4035,0.164,0.173,0.0445,0.0745),@(0.408,0.157,0.163,0.046,0.0745),@(0.416,0.154,0.160,0.045,0.075))
  Working=@(@(0.172,0.695,0.084),@(0.171,0.680,0.082),@(0.166,0.675,0.081))
  Capex=@(0.0320,0.0330,0.0335); DA=@(0.0340,0.0330,0.0295,0.0270)
 }
 C=@{
  P=0.45; G=0.010; Refi=0.0775; Return=0.18; NovPenalty=0
  Growth=@(
   @(-0.055,-0.050,-0.045,-0.035,-0.025,-0.015,-0.0075,0,0.005,0.0075),
   @(0,0,0.0025,0.005,0.0075,0.010,0.010,0.010,0.010,0.010),
   @(0.12,0.09,0.08,0.06,0.05,0.04,0.03,0.025,0.020,0.015)
  )
  First=@(0.405,1.005,1.005,0.046,0.985)
  Costs=@(@(0.406,0.173,0.180,0.045,0.076),@(0.410,0.177,0.176,0.0435,0.0765),@(0.409,0.175,0.174,0.043,0.076))
  Working=@(@(0.166,0.704,0.085),@(0.159,0.695,0.083),@(0.155,0.690,0.082))
  Capex=@(0.0310,0.0295,0.0315); DA=@(0.0340,0.0340,0.0335,0.0325)
 }
 D=@{
  P=0.04; G=0.0075; Refi=0.085; Return=$null; NovPenalty=0.020
  Growth=@(
   @(-0.040,-0.055,-0.040,-0.0275,-0.015,-0.0075,0,0.0025,0.005,0.005),
   @(-0.030,-0.020,-0.010,0,0.0025,0.005,0.0075,0.010,0.010,0.010),
   @(0.10,0.05,0.04,0.04,0.03,0.02,0.02,0.015,0.015,0.015)
  )
  First=@(0.422,1.010,1.010,0.045,1.010)
  Costs=@(@(0.425,0.173,0.178,0.044,0.077),@(0.4265,0.176,0.176,0.043,0.0765),@(0.424,0.175,0.176,0.043,0.076))
  Working=@(@(0.187,0.650,0.083),@(0.178,0.660,0.082),@(0.171,0.670,0.082))
  Capex=@(0.0425,0.0425,0.0365); DA=@(0.0340,0.0355,0.0350,0.0325)
 }
}
$pE = [decimal]0.01

function Total([array]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += [decimal]$value }
    $sum
}
function Check([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs($Actual-$Expected) -gt [decimal]0.000001) { throw "$Label deviates by $($Actual-$Expected)." }
}
function Mix([decimal]$Left,[decimal]$Right,[decimal]$Weight) {
    $Left * (1-$Weight) + $Right * $Weight
}
function Date-OfClose([int]$Year) {
    $jan = [datetime]::new($Year,1,31)
    $offset = ((6-[int]$jan.DayOfWeek+10)%7)-3
    $jan.AddDays($offset)
}
function DiscountFactor([decimal]$R,[int]$Periods) {
    $factor = [decimal]1
    for ($year=1; $year -le $Periods; $year++) { $factor *= 1+$R }
    $factor
}
Check (([decimal]121)/(DiscountFactor ([decimal]0.10) 2)) 100 'Known discount check'
Check (Mix 10 30 ([decimal]0.25)) 15 'Known growth fade check'

$trail = [ordered]@{}
foreach ($name in $history.Keys) {
    $year,$current,$prior = $history[$name]
    $trail[$name] = [decimal]$year + [decimal]$current - [decimal]$prior
}
$trail['CoreInvestment'] = -($trail.ARC+$trail.InventoryC+$trail.PayableC)
$trail['BroadInvestment'] = $trail.CoreInvestment-$trail.OtherWC
$trail['EBITWithoutGains'] = $trail.EBIT-88-80
$trail['AdjEBITWithoutRefund'] = $trail.CompanyAdjEBIT-80
Check ($trail.Stores+$trail.Direct+$trail.Other) $trail.Revenue 'Trailing channel total'

$fy26Close = Date-OfClose 2027
$fy27Close = Date-OfClose 2028
$finish = $valuation.AddYears(1)
$fy27Q4Start = $fy26Close.AddDays(274)
$trueStubDays = ($finish-$fy27Q4Start).Days+1
Check (Total @((($fy26Close-$valuation).Days),273,$trueStubDays)) (($finish-$valuation).Days) '365-day period'
$fy27Q4Days = ($fy27Close-$fy27Q4Start).Days+1

$octIC = $bookDebt+$financeLease+$equity-($cash-$minimumCash)-$eastonBook
$L = ($bookDebt+$financeLease)/$octIC
$openingDebt = $face+$financeLease
$firstInterest = Total @($bondInputs | ForEach-Object { [decimal]$_.Face*[decimal]$_.Coupon })
Check (Total @($bondInputs | ForEach-Object { $_.Face })) $openingDebt 'Opening debt'
$priorQ4 = @(
    ([decimal]$history.Stores[0]-[decimal]$history.Stores[2])
    ([decimal]$history.Direct[0]-[decimal]$history.Direct[2])
    ([decimal]$history.Other[0]-[decimal]$history.Other[2])
)
$holidaySales = (Total $priorQ4) * (1-[decimal]0.0375)
$holidayDirect = [decimal]$priorQ4[1] * (1+[decimal]0.02)
$holidayPartner = [decimal]$priorQ4[2] * (1+[decimal]0.15)
$holidayChannel = @(($holidaySales-$holidayDirect-$holidayPartner),$holidayDirect,$holidayPartner)
$holidayMargin = 1-(Total $holidayExpenseRatios)
$holidayCapex = $annualFY26CapexGuidance-[decimal]$history.Capex[1]
$novNWC = [decimal]6-150+115-12
$novNI = ($holidaySales*$holidayMargin*$novemberHistoryShare-$firstInterest*$novemberTime/4)*(1-$holidayTax)
$cashAfterClaims = $cash+$novNI+($holidayDA-$holidayCapex)*$novemberTime-$novNWC-$dividendPriorOwners-$novemberBuybacks
$extraAssets = $cashAfterClaims-$minimumCash+$eastonProceeds

$startingFixed = [decimal]1103+($holidayCapex-$holidayDA)*$novemberTime
$startingROU = [decimal]996
$fixedOtherAssets = [decimal]793+108+93
$otherOperatingDebt = [decimal]118+84-8
$leaseGap = [decimal]1112-996
$startWorking = $minimumCash+183+1131+139-801-601
$startCommon = $startWorking+$startingFixed+$fixedOtherAssets-$leaseGap-$otherOperatingDebt-$openingDebt-$nci

function Coupon-Cost([decimal]$OpeningDebt,[decimal]$SuccessorRate,[datetime]$From,[datetime]$To,[bool]$ActualRefi) {
    $eligible = foreach ($note in $bondInputs) {
        $date = [datetime]$note.Legacy
        if ($ActualRefi) { $date = [datetime]$note.Maturity }
        if ($date -gt $From) {
            $frac = [decimal]1
            if ($ActualRefi -and $date -lt $To) {
                $days = (360*($date.Year-$From.Year))+(30*($date.Month-$From.Month))+[math]::Min(30,$date.Day)-[math]::Min(30,$From.Day)
                $frac = [decimal]$days/[decimal]360
            }
            [pscustomobject]@{ Face=[decimal]$note.Face; Margin=([decimal]$note.Coupon-$SuccessorRate)*$frac }
        }
    }
    $eligibleFace = Total @($eligible | ForEach-Object { $_.Face })
    $scale = [decimal]1
    if ($eligibleFace -gt $OpeningDebt) { $scale = $OpeningDebt/$eligibleFace }
    $legacyPremium = Total @($eligible | ForEach-Object { $_.Face*$_.Margin })
    $OpeningDebt*$SuccessorRate+$scale*$legacyPremium
}

function Known-FacilityFees([datetime]$From,[datetime]$To) {
    if ($From -ge $facilityExpiry) { return [decimal]0 }
    if ($To -gt $facilityExpiry) { $To=$facilityExpiry }
    ($undrawn*$commitmentFee+$lettersOfCredit*$letterFee)*[decimal]($To-$From).Days/[decimal]360
}

function Working-Sheet([array]$SalesByChannel,[array]$Ratios) {
    $sales = Total $SalesByChannel
    $inventory = $sales*[decimal]$Ratios[0]
    $currentAssets = ([decimal]0.035+[decimal]0.0193)*$sales+$inventory+
        ([decimal]$SalesByChannel[0]+[decimal]$SalesByChannel[1])*[decimal]0.014+[decimal]$SalesByChannel[2]*[decimal]0.18
    $currentLiabilities = $inventory*[decimal]$Ratios[1]+$sales*[decimal]$Ratios[2]
    [pscustomobject]@{ CA=$currentAssets; CL=$currentLiabilities; Net=$currentAssets-$currentLiabilities }
}

function Estimate([hashtable]$CaseData,[decimal]$Discount,[bool]$ActualRefi,[bool]$FullCalendar,[bool]$Hold,[bool]$NoBorrow,[bool]$IncludeFacility=$false) {
    $g = [decimal]$CaseData.G
    $R = $Discount
    if ($null -ne $CaseData.Return) { $R = [decimal]$CaseData.Return }
    $quarters = [decimal]$novemberHistoryShare
    if ($FullCalendar) { $quarters += [decimal]($trueStubDays-30)/[decimal]$fy27Q4Days }

    $sales39ByChannel = @(for ($i=0; $i -lt 3; $i++) {
        ([decimal]@($history.Stores[1],$history.Direct[1],$history.Other[1])[$i])*(1+[decimal]$CaseData.Growth[$i][0])
    })
    $futureQ4Stub = @(for ($i=0; $i -lt 3; $i++) {
        [decimal]$holidayChannel[$i]*(1+[decimal]$CaseData.Growth[$i][0])*$quarters
    })
    $lastChannel = @(for ($i=0; $i -lt 3; $i++) {
        [decimal]$holidayChannel[$i]*(1-$novemberHistoryShare)+[decimal]$sales39ByChannel[$i]+[decimal]$futureQ4Stub[$i]
    })
    $forecast = [System.Collections.Generic.List[object]]::new()
    $forecast.Add($lastChannel)
    for ($year=1; $year -lt 10; $year++) {
        $lastChannel = @(for ($i=0; $i -lt 3; $i++) { [decimal]$lastChannel[$i]*(1+[decimal]$CaseData.Growth[$i][$year]) })
        $forecast.Add($lastChannel)
    }
    $lastSales = Total $lastChannel
    $endAnchor = 2
    $dAnchor = 3
    if ($Hold) { $endAnchor=1; $dAnchor=2 }
    $endMargin = 1-(Total $CaseData.Costs[$endAnchor])
    $endWorking = (Working-Sheet $lastChannel $CaseData.Working[$endAnchor]).Net
    $p11Sales = $lastSales*(1+$g)
    $p11Nopat = $p11Sales*$endMargin*(1-$tax)
    $requiredInvestment = $g/$R*$p11Nopat
    $endDepreciationRate = [decimal]$CaseData.DA[$dAnchor]
    $endCapexRate = $endDepreciationRate+($requiredInvestment-$endWorking*$g)/$p11Sales
    if ($Hold) { $endCapexRate=[decimal]$CaseData.Capex[2] }

    $debt = $openingDebt
    $fixed = $startingFixed
    $working = $startWorking
    $common = $startCommon
    $pv = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $excessAtDate = $extraAssets
    if ($IncludeFacility) {
        $excessAtDate -= (Known-FacilityFees ($valuation.AddDays(-30)) $valuation)*(1-$holidayTax)
    }
    for ($year=1; $year -le 10; $year++) {
        $channel = @($forecast[$year-1])
        $sales = Total $channel
        $begin = $valuation.AddYears($year-1)
        $ending = $valuation.AddYears($year)
        $interest = Coupon-Cost $debt ([decimal]$CaseData.Refi) $begin $ending $ActualRefi
        $periodFacility = [decimal]0
        if ($IncludeFacility) { $periodFacility=Known-FacilityFees $begin $ending }
        $financingCost = $interest+$periodFacility

        if ($year -eq 1) {
            $sales39 = Total $sales39ByChannel
            $nextStubSales = Total $futureQ4Stub
            $combinedHoliday = $holidaySales*(1-$novemberHistoryShare)+$nextStubSales
            $base = $CaseData.First
            $priorYearSales = [decimal]$history.Revenue[1]
            $firstExpenses = @(
                ($sales39*[decimal]$base[0]+$nextStubSales*[decimal]$CaseData.NovPenalty)
                (857*[decimal]$base[1])
                (832*([decimal]0.60*$sales39/$priorYearSales+[decimal]0.40*[decimal]$base[2]))
                ($sales39*[decimal]$base[3])
                (388*[decimal]$base[4])
            )
            $expenses = @(for ($i=0; $i -lt 5; $i++) {
                [decimal]$firstExpenses[$i]+$combinedHoliday*[decimal]$holidayExpenseRatios[$i]
            })
            $capex = $holidayCapex*(1-$novemberTime)+($sales39+$nextStubSales)*[decimal]$CaseData.Capex[0]
            $da = $holidayDA*(1-$novemberTime)+($sales39+$nextStubSales)*[decimal]$CaseData.DA[0]
            $wcRatios = $CaseData.Working[0]
        } else {
            if ($year -le 5) {
                $weight = [decimal]($year-2)/3
                $wcWeight = [decimal]($year-1)/4
                $expenses = @(for ($i=0; $i -lt 5; $i++) {
                    $sales*(Mix $CaseData.Costs[0][$i] $CaseData.Costs[1][$i] $weight)
                })
                $wcRatios = @(for ($i=0; $i -lt 3; $i++) { Mix $CaseData.Working[0][$i] $CaseData.Working[1][$i] $wcWeight })
                $capex = $sales*(Mix $CaseData.Capex[1] $CaseData.Capex[2] $weight)
                $da = $sales*(Mix $CaseData.DA[1] $CaseData.DA[2] $weight)
            } else {
                $weight = [decimal]($year-5)/5
                $expenses = @(for ($i=0; $i -lt 5; $i++) {
                    $sales*(Mix $CaseData.Costs[1][$i] $CaseData.Costs[$endAnchor][$i] $weight)
                })
                $wcRatios = @(for ($i=0; $i -lt 3; $i++) { Mix $CaseData.Working[1][$i] $CaseData.Working[$endAnchor][$i] $weight })
                $capex = $sales*(Mix $CaseData.Capex[2] $endCapexRate $weight)
                $da = $sales*(Mix $CaseData.DA[2] $CaseData.DA[$dAnchor] $weight)
            }
        }

        $ebit = $sales-(Total $expenses)
        $pretax = $ebit-$financingCost
        $provision = [math]::Max([decimal]0,$pretax*$tax)
        if ($year -eq 1) {
            $holidayPretax = $holidayMargin*$holidaySales*(1-$novemberHistoryShare)-$interest*(1-$novemberTime)/4
            if ($IncludeFacility) { $holidayPretax -= Known-FacilityFees $valuation $fy26Close }
            $provision = [math]::Max([decimal]0,$holidayPretax*$holidayTax)+
                [math]::Max([decimal]0,($pretax-$holidayPretax)*$tax)
        }
        $ni = $pretax-$provision
        $sheet = Working-Sheet $channel $wcRatios
        $workingChange = $sheet.Net-$working
        $invest = $capex-$da+$workingChange
        $credit = [math]::Max([decimal]0,$creditCap*($ebit+$da)-$debt)
        if ($NoBorrow) { $credit=0 }
        $deltaDebt = [math]::Min($invest*$L,$credit)
        $owner = $ni+$da-$capex-$workingChange+$deltaDebt
        $debt += $deltaDebt
        $fixed += $capex-$da
        $rou = $startingROU*(1+[decimal]0.60*([decimal]$channel[0]/$trail.Stores-1))
        $assets = $sheet.CA+$fixed+$rou+$fixedOtherAssets
        $liabilities = $sheet.CL+$rou+$leaseGap+$otherOperatingDebt
        $common += $ni-$owner
        Check $assets ($liabilities+$debt+$common+$nci) "Balance year $year"
        $present = $owner/(DiscountFactor $Discount $year)
        $pv += $present
        $rows.Add([pscustomobject]@{
            Sales=$sales; EBIT=$ebit; Expenses=$expenses; Interest=$interest; Facility=$periodFacility; Tax=$provision; NI=$ni
            DA=$da; Capex=$capex; WC=$workingChange; DebtFlow=$deltaDebt; Debt=$debt; Owner=$owner; PV=$present
            Assets=$assets; Liabilities=$liabilities; Common=$common
        })
        $working = $sheet.Net
    }

    $lastEBIT = $p11Sales*$endMargin
    $lastInterest = Coupon-Cost $debt ([decimal]$CaseData.Refi) ($valuation.AddYears(10)) ($valuation.AddYears(11)) $ActualRefi
    $lastNI = ($lastEBIT-$lastInterest)*(1-$tax)
    $targetBorrow = $requiredInvestment*$L
    $room = [math]::Max([decimal]0,$creditCap*($lastEBIT+$p11Sales*$endDepreciationRate)-$debt)
    $p11Borrow = [math]::Min($targetBorrow,[math]::Min($room,$debt*$g))
    if ($NoBorrow) { $p11Borrow = 0 }
    $p11Capex = $p11Sales*$endCapexRate
    $p11DA = $p11Sales*$endDepreciationRate
    $p11WC = $working*$g
    $terminalOther = $requiredInvestment-($p11Capex-$p11DA+$p11WC)
    if (!$Hold) { Check $terminalOther 0 'Terminal net investment vs g/R' }
    $p11Owner = $lastNI-$requiredInvestment+$p11Borrow
    $tv = $p11Owner/($Discount-$g)
    $tvPv = $tv/(DiscountFactor $Discount 10)
    $value = ($pv+$tvPv+$excessAtDate)/$shares
    [pscustomobject]@{
        Rows=$rows; Raw=$value; Value=[math]::Max([decimal]0,$value); PV=$pv; TV=$tv; TVPV=$tvPv
        P11NI=$lastNI; P11Interest=$lastInterest; NOPAT=$p11Nopat; Need=$requiredInvestment; P11Other=$terminalOther
        P11Debt=$p11Borrow; TargetDebt=$targetBorrow; P11Owner=$p11Owner; R=$R; G=$g; CapexRate=$endCapexRate
        BookInterestLimitScreen=$lastInterest-[decimal]0.30*($lastEBIT+$p11DA)
        ImpliedSteadyGrossLeverage=($targetBorrow/$g)/($lastEBIT+$p11DA)
        First39=(Total $sales39ByChannel); LastStub=(Total $futureQ4Stub)
    }
}

function Display([array]$Values,[string]$Format='0.0000') {
    ($Values | ForEach-Object { ([decimal]$_).ToString($Format,[cultureinfo]::InvariantCulture) }) -join ' | '
}

"Rates: $rate. L=$L. Excess assets=$extraAssets. October invested capital=$octIC."
"Excess assets after accrued facility fees = $($extraAssets-(Known-FacilityFees ($valuation.AddDays(-30)) $valuation)*(1-$holidayTax))."
"Annual facility fees at current exposure, 360-day dollars = $($undrawn*$commitmentFee+$lettersOfCredit*$letterFee)."
"Dates: FY26=$($fy26Close.ToString('yyyy-MM-dd')) FY27=$($fy27Close.ToString('yyyy-MM-dd')) first fiscal Q4 day=$($fy27Q4Start.ToString('yyyy-MM-dd')); FY27 Q4 days=$fy27Q4Days; P1 needs $trueStubDays fiscal Q4 days."
"Q4 sales $holidaySales and EBIT $($holidaySales*$holidayMargin). Q4 capex $holidayCapex. Opening annual cash interest $firstInterest."
$trail.GetEnumerator() | ForEach-Object { "TTM $($_.Key) $($_.Value)" }

$weights = $pE
$weightedOld = [decimal]0
$weightedRefinance = [decimal]0
$weightedCalendar = [decimal]0
$weightedFixed = [decimal]0
foreach ($id in $caseInputs.Keys) {
    $inputCase = $caseInputs[$id]
    $old = Estimate $inputCase $rate $false $false $false $false
    $refinance = Estimate $inputCase $rate $true $false $false $false
    $calendar = Estimate $inputCase $rate $true $true $false $false
    $fixedResult = Estimate $inputCase $rate $true $true $false $false $true
    $lower = Estimate $inputCase ($rate-[decimal]0.01) $true $true $false $false $true
    $upper = Estimate $inputCase ($rate+[decimal]0.01) $true $true $false $false $true
    $noDebt = Estimate $inputCase $rate $true $true $false $true $true
    $noFade = Estimate $inputCase $rate $true $true $true $false $true
    $weight = [decimal]$inputCase.P
    if ($weight -ge [decimal]0.10 -and ($weight % [decimal]0.05) -ne 0) { throw 'Probability step check failed.' }
    $weights += $weight
    $weightedOld += $old.Value*$weight
    $weightedRefinance += $refinance.Value*$weight
    $weightedCalendar += $calendar.Value*$weight
    $weightedFixed += $fixedResult.Value*$weight
    "${id}: original, after maturity, after calendar, after fees, r-100, r+100, no borrowing, pre-fade hold."
    Display @($old.Value,$refinance.Value,$calendar.Value,$fixedResult.Value,$lower.Value,$upper.Value,$noDebt.Value,$noFade.Value) '0.000000'
    'Terminal: NOPAT, required investment, P11 interest (old / corrected), NI, funded debt, FCFE, TV, PV TV, PV explicit, normalized book-L gross leverage'
    Display @($fixedResult.NOPAT,$fixedResult.Need,$old.P11Interest,$fixedResult.P11Interest,$fixedResult.P11NI,
        $fixedResult.P11Debt,$fixedResult.P11Owner,$fixedResult.TV,$fixedResult.TVPV,$fixedResult.PV,$fixedResult.ImpliedSteadyGrossLeverage)
    'Period 1: revenue, EBIT, NI, D&A, capex, WC change, net borrowing, FCFE, FY27 Q4-stub sales'
    Display @($fixedResult.Rows[0].Sales,$fixedResult.Rows[0].EBIT,$fixedResult.Rows[0].NI,$fixedResult.Rows[0].DA,
        $fixedResult.Rows[0].Capex,$fixedResult.Rows[0].WC,$fixedResult.Rows[0].DebtFlow,$fixedResult.Rows[0].Owner,$fixedResult.LastStub)
    'P1 missing day sales and P2 coupon before and after maturity correction'
    Display @(($calendar.LastStub-$refinance.LastStub),$old.Rows[1].Interest,$refinance.Rows[1].Interest)
    'Cost bridge P1-to-P2: delta sales, delta EBIT, merchandise, occupancy, selling, marketing, G&A'
    $costChanges = for ($j=0; $j -lt 5; $j++) { [decimal]$fixedResult.Rows[1].Expenses[$j]-[decimal]$fixedResult.Rows[0].Expenses[$j] }
    Display (@(($fixedResult.Rows[1].Sales-$fixedResult.Rows[0].Sales),($fixedResult.Rows[1].EBIT-$fixedResult.Rows[0].EBIT)) + $costChanges)
    'Incremental EBIT per revenue dollar P1–P2 / P5–P10, and P11 interest less 30% of consolidated book EBITDA'
    Display @(
        (($fixedResult.Rows[1].EBIT-$fixedResult.Rows[0].EBIT)/($fixedResult.Rows[1].Sales-$fixedResult.Rows[0].Sales))
        (($fixedResult.Rows[9].EBIT-$fixedResult.Rows[4].EBIT)/($fixedResult.Rows[9].Sales-$fixedResult.Rows[4].Sales))
        $fixedResult.BookInterestLimitScreen
    )
    'Corrected explicit: period, interest, facility fees, owner CF, present CF, assets, op liabilities, debt, common equity.'
    for ($j=0; $j -lt 10; $j++) {
        $row=$fixedResult.Rows[$j]
        Display @(($j+1),$row.Interest,$row.Facility,$row.Owner,$row.PV,$row.Assets,$row.Liabilities,$row.Debt,$row.Common)
    }
}
$recoverable = [decimal]318+177*[decimal]0.90+1281*[decimal]0.60+139*[decimal]0.20+
    1103*[decimal]0.45+81*[decimal]0.80+93*[decimal]0.20+500
$claims = $openingDebt+916+(601-12)+100
$Eraw = ($recoverable-$claims)/($shares*(DiscountFactor $rate 2))
Check $weights 1 'Probabilities'
"Distress recoverable $recoverable claims $claims raw $Eraw floor $([math]::Max([decimal]0,$Eraw))."
"Weighted old $weightedOld; maturity $weightedRefinance; calendar $weightedCalendar; corrected $weightedFixed."
"Finding effects (full precision): maturity $($weightedRefinance-$weightedOld); calendar $($weightedCalendar-$weightedRefinance); fees $($weightedFixed-$weightedCalendar)."

