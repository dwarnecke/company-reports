param([switch]$Export)
$ErrorActionPreference = 'Stop'
# The operating input judgments are the starting claims. This script recalculates
# the stub, financial statements and owner value without loading the model DCF.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$valuation = [datetime]'2026-12-04'
$fx = 1.0801d / 1.5412d
$r = .0508d + .0462d
$shareCount = 1.592d + .023d
$weights = [ordered]@{ A=.35d; B=.20d; C=.10d; D=.15d; E=.08d; F=.02d; G=.10d }

function Total($values) {
    $sum = 0d
    foreach ($number in $values) { $sum += [decimal]$number }
    $sum
}

function Annual($first, $fifth, $tenth, $year) {
    if ($year -gt 5) { return ((10 - $year) * $fifth + ($year - 5) * $tenth) / 5d }
    ((5 - $year) * $first + ($year - 1) * $fifth) / 4d
}

function Tax($pretax) {
    [math]::Max(0d, [decimal]$pretax) * .265d
}

if ([decimal]::Round(100d / 1.1d / 1.1d, 6) -ne 82.644628d) { throw 'PV check' }
if ((Total $weights.Values) -ne 1d) { throw 'Probability sum' }

$elapsed = ($valuation - [datetime]'2026-09-30').Days
$q4Days = ([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$futureQuarter = ($q4Days - $elapsed) / [decimal]$q4Days
$futureYear = ($valuation.AddYears(1) - [datetime]'2026-12-31').Days / 365d
$septDebt = (31.360d - .920d - .057d + .331d) * $fx
$septCash = 1.308d * $fx
$investments = (.773d + .253d) * $fx
$sepCapital = $septDebt + (14.251d + .296d) * $fx - ($septCash - .700d) - $investments
$debtFraction = $septDebt / $sepCapital
$septFixed = (18.115d + 19.799d + 8.097d) * $fx
$septWc = (3.569d + .280d + .458d + .441d + .330d + .512d + .571d -
    3.903d + .331d - .117d - .951d - .920d) * $fx
$septOther = $sepCapital - $septFixed - $septWc - .700d
$historicalMinority = .808d * $fx
$quarterNi = 1.265d - .100d - .700d - .265d
$quarterNi -= (Tax $quarterNi) + .013d
$quarterCash = $quarterNi + .700d - .545d - .033d
$cashAtVal = $septCash + (1d - $futureQuarter) * $quarterCash - .270d * $fx
$excess = $cashAtVal - .700d + .75d * $investments
$openingFixed = $septFixed + (1d - $futureQuarter) * (.545d - .700d)
$openingWc = $septWc + (1d - $futureQuarter) * .033d
$openingOperatingCapital = $openingFixed + $openingWc + $septOther + .700d
$cashTerms = 6.35d * $fx * $shareCount
$buyerDilutedShares = .074675960d + .148567521d + (.2294d - .2234d)

function OperatingDrivers([string]$path, [int]$year) {
    $a = $paths[$path]
    $t = ($year - 1) / 9d
    $phones = Annual $a[0] $a[1] $a[2] $year
    $phoneYield = (Annual $a[3] $a[4] $a[5] $year) - 1.25d * $t
    $internet = Annual $a[6] $a[7] $a[8] $year
    $internetYield = (Annual $a[9] $a[10] $a[11] $year) - 2d * $t
    $devicesRevenue = (Annual 1.45d 1.40d 1.39d $year) * $phones / 10.55d
    $iot = (Annual 5.65d 8.15d 10d $year) * (Annual 3.75d 3.42d 3.30d $year) * .012d
    $otherCore = (Annual .109d .117d .128d $year) * (Annual 12.9d 13d 13.2d $year) +
        (Annual 1.16d 1.04d .88d $year)
    $health = if ($year -le 3) { @(1.17d,.64d,.25d)[$year - 1] } else { 0d }
    $ag = if ($year -eq 3) { .07d } elseif ($year -lt 3) { (Annual .25d 0d 0d $year) } else { 0d }
    $digitalYield = Annual 1.89d 1.80d 1.6831683168316831683168316832d $year
    $digital = $digitalYield * (Annual .95d 1d 1.01d $year)
    $compute = Annual .04d .15d .30d $year
    $minorityIncome = .032d + .003d * $year
    $extraOverhead, $directPenalty, $ratePremium = 0d, 0d, 0d
    $extraCapex, $extraDa, $extraWc = 0d, 0d, 0d
    $digitalMargin = Annual .090d .115d .125d $year
    switch ($path) {
        'B' {
            $businessLoss = Annual 0d .08d .38d $year
            if ($year -ge 6) {
                $businessLoss = @(.17d,.25d,.33d,.38d,.38d)[$year-6]
                $phones -= @(.03d,.06d,.08d,.08d,0d)[$year-6]
                if ($year -eq 9) { $phoneYield -= .17d; $internetYield -= .20d }
            }
            $otherCore -= $businessLoss
            $directPenalty = Annual .002d .023d .029d $year
            $extraOverhead = Annual 0d .013d .016d $year
            $ratePremium, $extraCapex, $extraWc = .004d, -.055d, .060d
        }
        'C' {
            $compute = if ($year -le 5) { Annual .05d .70d 2.20d $year } else {
                .70d + 1.50d * @(.23d,.46d,.68d,.87d,1d)[$year-6]
            }
            $minorityIncome += [math]::Max(0d, $compute - .15d) * .035d
        }
        'D' {
            $ag = Annual .27d .32d .40d $year
            $health = (Annual 1.06d 1.14d 1.35d $year) * (Annual 1.36d 1.19d 1.30d $year) -
                (Annual .27d .10d .105d $year)
            $extraOverhead, $ratePremium = .004d, .002d
        }
        'E' {
            $iot *= 1.10d
            $otherCore += Annual 1.1d .90d .80d $year
            $devicesRevenue *= .94d
            $extraOverhead = Annual .010d .002d -.006d $year
            $directPenalty, $extraCapex, $extraDa, $extraWc, $ratePremium = .004d, .30d, .65d, .19d, .004d
        }
        'G' {
            $digital = $digitalYield * (Annual .91d .53d .35d $year)
            $digitalMargin = Annual .065d .046d .09d $year
            $extraOverhead = Annual .002d .006d .003d $year
            $ratePremium = .002d
        }
    }
    $mobile = $phones * $phoneYield * .012d - .23d
    $broadband = $internet * $internetYield * .012d
    $technology = $mobile + $broadband + $devicesRevenue + $iot + $otherCore
    $segmentSales = @($mobile,$broadband,($devicesRevenue+$iot+$otherCore+$ag),$health,$digital,$compute)
    $sales = Total $segmentSales
    $direct = ($mobile * .171d + $broadband * .275d + $devicesRevenue * .934d + $iot * .44d +
        $otherCore * .375d + ($mobile + $broadband) * $directPenalty)
    $overhead = ((Annual .249d .238d .244d $year) + $extraOverhead) * $technology + .031d
    $techEbitda = $technology - $direct - $overhead + .12d * $ag - (Annual .130d .065d .048d $year)
    $digitalEbitda = $digital * $digitalMargin - (Annual .045d .029d .026d $year)
    $ebitda = $techEbitda + $digitalEbitda + $health * (Annual .147d .155d .17d $year) +
        $compute * (Annual .10d .25d .32d $year)
    $networkDa = Annual 2.30d 2.19d 2.38d $year
    if ($path -ne 'E') { $networkDa *= ($phones + $internet) / (Annual 13.46d 14.50d 15.90d $year) }
    $dAndA = $networkDa + (Annual .28d .11d .047d $year) + .14d * $digital / 1.80d +
        .07d * $health + .20d * $compute + $extraDa
    $computeCapex = .40d * $compute
    if ($path -eq 'C') {
        $salesAdd = if ($year -le 5) { .16d } else { 1.50d * @(.23d,.23d,.22d,.19d,.13d)[$year-6] }
        $computeCapex = .29d * $compute + .90d * $salesAdd + (Annual .08d .12d 0d $year)
    }
    $investment = $phones * (Annual 68d 70d 76d $year) / 1000d +
        $internet * (Annual 185d 190d 202d $year) / 1000d +
        .680d * (Annual .100d .084d .090d $year) +
        (Annual .390d .325d .340d $year) + (Annual .170d .145d .160d $year) +
        (Annual .365d .330d .345d $year) + .065d * $digital + .09d * $health +
        .11d * $ag + $computeCapex + $extraCapex
    [pscustomobject]@{
        Segments=$segmentSales; Revenue=$sales; EBITDA=$ebitda; DA=$dAndA; Capex=$investment
        Wc=.028d * ($sales - $devicesRevenue) + .19d * $devicesRevenue + $extraWc
        Other=(Annual .050d .035d .035d $year); Nci=$minorityIncome
        Coupon=(Annual .049d .05095d .052d $year) + $ratePremium
        Direct=$direct; Overhead=$overhead; TechnologyEbitda=$techEbitda
    }
}

function Rebuild([string]$id, [decimal]$discountRate, [string]$mode, [int]$stage) {
    if ($id -eq 'F') {
        $assets = 1.59d / ($discountRate - .01d) + .46d + $excess
        $claims = $septDebt + .80d + 1.00d
        $raw = ($assets - $claims) / (1d + $discountRate) / (1d + $discountRate) / $shareCount
        return [pscustomobject]@{ID=$id; Value=[math]::Max(0d,$raw); Raw=$raw; Assets=$assets; Claims=$claims}
    }
    $debt = $septDebt
    $buyerShares = if ($stage -ge 2) { $buyerDilutedShares } else { .224d }
    $oldOwnerPart = .17d * $shareCount / ($buyerShares + .17d * $shareCount)
    $plant = $openingFixed
    $working = $openingWc
    $otherCapital = $septOther
    $operatingCash = .700d
    $retained = $openingOperatingCapital - $debt - $historicalMinority
    $factor, $sumAnnual, $dealPv = 1d, 0d, 0d
    $yearRows = [collections.generic.list[object]]::new()
    $baseYear = $null
    $operatingPlan = $null
    for ($period=1; $period -le 10; $period++) {
        $driverId = if ($id -eq 'E' -and $period -le 2) { 'A' } else { $id }
        $operatingPlan = OperatingDrivers $driverId $period
        if ($id -eq 'E' -and $period -eq 3) {
            $newDebt = 6.7814d * $fx + $cashTerms
            $debt += $newDebt
            $plant += 5.8d
            $retained += 5.8d - $newDebt
        }
        $revenue = $operatingPlan.Revenue
        $depreciation = $operatingPlan.DA
        $capex = $operatingPlan.Capex
        $ebitda = $operatingPlan.EBITDA
        $targetWorking = $operatingPlan.Wc
        $minority = $operatingPlan.Nci
        $financeCost = $debt * $operatingPlan.Coupon
        if ($period -eq 1) {
            $revenue = $futureQuarter * (Total @(1.217d,.456d,.498d,.050d,.480d,.064d,.370d,.459d,.008d)) +
                $futureYear * $revenue
            $depreciation = $futureQuarter * .700d + $futureYear * $depreciation
            $capex = $futureQuarter * .545d + $futureYear * $capex
            $ebitda = $futureQuarter * 1.165d + $futureYear * $ebitda
            $minority = $futureQuarter * .013d + $futureYear * $minority
            $targetWorking = .65d * $working + .35d * $targetWorking + .040d
            if ($stage -ge 1) { $financeCost = $futureQuarter * .265d + $futureYear * $financeCost }
        }
        $ebit = $ebitda - $depreciation
        if ($id -eq 'E' -and $period -eq 3) { $ebit -= .180d }
        $targetCash = .700d * $revenue / 14.05d
        if ($period -eq 5) {
            $baseYear = @($ebit,$depreciation,$capex,$targetWorking,$targetCash) | ForEach-Object { $_ / $revenue }
        }
        if ($mode -eq 'Frozen' -and $period -gt 5) {
            $ebit = $revenue * $baseYear[0]
            $depreciation = $revenue * $baseYear[1]
            $capex = $revenue * $baseYear[2]
            $targetWorking = $revenue * $baseYear[3]
            $targetCash = $revenue * $baseYear[4]
        }
        $sale, $saleBasis = 0d, 0d
        if ($period -eq 1) { $sale, $saleBasis = .450d, .450d }
        if ($id -ne 'D' -and $period -eq 2) { $sale, $saleBasis = 1.350d, 1d }
        if ($id -ne 'D' -and $period -eq 3) { $sale, $saleBasis = .450d, .250d }
        $ordinaryWcUse = $targetWorking + $targetCash - $working - $operatingCash
        $netUse = $capex + $ordinaryWcUse + $operatingPlan.Other - $depreciation
        $borrowing = $debtFraction * $netUse
        if ($mode -eq 'NoBorrow') { $borrowing = [math]::Min(0d,$borrowing) }
        $incomeTax = Tax ($ebit - $financeCost)
        $netIncome = $ebit - $financeCost - $incomeTax - $minority
        $fcfe = $netIncome + $borrowing - $netUse
        $working = $targetWorking
        $operatingCash = $targetCash
        $plant += $capex - $depreciation - $saleBasis
        $otherCapital += $operatingPlan.Other
        $debt += $borrowing - $sale
        $retained += $netIncome - $fcfe + ($sale - $saleBasis)
        $funding = $debt + $historicalMinority + $retained
        $capital = $plant + $working + $operatingCash + $otherCapital
        if ([math]::Abs($capital - $funding) -gt .000000001d) { throw "Balance $id/$period" }
        $factor *= 1d + $discountRate
        $portion = if ($id -eq 'E' -and $period -gt 2) { $oldOwnerPart } else { 1d }
        $ownerPv = $portion * $fcfe / $factor
        $sumAnnual += $ownerPv
        if ($id -eq 'E' -and $period -eq 2) { $dealPv = $cashTerms / $factor }
        $yearRows.Add([pscustomobject]@{
            ID=$id; Period=$period; Revenue=$revenue; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$financeCost; Tax=$incomeTax; Nci=$minority; NI=$netIncome; DA=$depreciation
            Capex=$capex; WcInvestment=$ordinaryWcUse; OtherInvestment=$operatingPlan.Other
            SalesProceeds=$sale; NetBorrow=$borrowing-$sale; FCFE=$fcfe; PV=$ownerPv
            Capital=$capital; Debt=$debt; Equity=$retained+$historicalMinority
            WorkingCapital=$working; OpCash=$operatingCash; OtherCapital=$otherCapital
            FixedCapital=$plant; BalanceError=$capital-$funding; DiscountFactor=$factor
            Direct=$operatingPlan.Direct; Overhead=$operatingPlan.Overhead; TechEbitda=$operatingPlan.TechnologyEbitda
        })
    }
    $tail = $yearRows[9]
    $g = .02d
    $terminalReturn = .1075d
    $terminalEbit = (1d + $g) * $tail.EBIT
    $nopat = $terminalEbit * .735d
    $terminalPretax = $terminalEbit - $debt * $operatingPlan.Coupon
    $terminalIncome = $terminalPretax - (Tax $terminalPretax) - (1d + $g) * $tail.Nci
    $terminalInvestment = $g * $nopat / $terminalReturn
    $terminalBorrowing = if ($mode -eq 'NoBorrow') { 0d } else { $debtFraction * $terminalInvestment }
    $terminalCash = $terminalIncome - $terminalInvestment + $terminalBorrowing
    $portion = if ($id -eq 'E') { $oldOwnerPart } else { 1d }
    $terminalPv = $portion * $terminalCash / ($discountRate - $g) / $factor
    $raw = ($sumAnnual + $terminalPv + $dealPv + $excess) / $shareCount
    [pscustomobject]@{
        ID=$id; Value=[math]::Max(0d,$raw); Raw=$raw; Rows=$yearRows
        PvYears=$sumAnnual; PvTerminal=$terminalPv; PvDeal=$dealPv; NOPAT=$nopat
        TerminalNI=$terminalIncome; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrowing
        TerminalFCFE=$terminalCash; P5=$yearRows[4].Revenue; P10=$tail.Revenue; Return=$terminalReturn
        P10Growth=$tail.Revenue/$yearRows[8].Revenue-1d
    }
}

$before = @(foreach ($id in $weights.Keys) { Rebuild $id $r 'Base' 0 })
$published = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
foreach ($item in $before) {
    $reference = $published | Where-Object ID -eq $item.ID
    if ([math]::Abs($item.Value - [decimal]$reference.Value) -gt .000000001d) { throw "Legacy discrepancy $($item.ID) $($item.Value) vs $($reference.Value)" }
}
$names = @{
    A='Telecom Refocus'; B='Bundle Erosion'; C='Contracted Compute'; D='Divestitures Stall'
    E=([string][char]0x51+[char]0x75+[char]0xE9+'becor Combination'); F='Creditor Restructuring'; G='Digital Runoff'
}
$afterInterest = @(foreach ($id in $weights.Keys) { Rebuild $id $r 'Base' 1 })
$after = @(foreach ($id in $weights.Keys) { Rebuild $id $r 'Base' 2 })
$outcomes = foreach ($old in $before) {
    $id = $old.ID
    $new = $after | Where-Object ID -eq $id
    $interestOnly = ($afterInterest | Where-Object ID -eq $id).Value
    [pscustomobject]@{
        ID=$id; Name=$names[$id]; Probability=$weights[$id]; Prior=$old.Value; ModelRebuild=$old.Value
        InterestOnly=$interestOnly; Corrected=$new.Value; Printed=[decimal]::Round($new.Value,2); Raw=$new.Raw
        Minus100=(Rebuild $id ($r-.01d) 'Base' 2).Value; Plus100=(Rebuild $id ($r+.01d) 'Base' 2).Value
        NoBorrow=(Rebuild $id $r 'NoBorrow' 2).Value; Frozen=(Rebuild $id $r 'Frozen' 2).Value
        P5=$new.P5; P10=$new.P10; P10Growth=$new.P10Growth
    }
}
$openingInfo = [pscustomobject]@{ Rate=$r; ShareCount=$shareCount; Debt=$septDebt; DebtFraction=$debtFraction
    SepCapital=$sepCapital; OpeningOperatingCapital=$openingOperatingCapital; CashAtValuation=$cashAtVal
    QuebecorShareAfter=(.17d*$shareCount)/($buyerDilutedShares+.17d*$shareCount)
    Excess=$excess; StubCash=$quarterCash; Q4Remaining=$futureQuarter; FY27Included=$futureYear }
$openingInfo | Format-List | Out-String
$outcomes | Format-Table -AutoSize | Out-String -Width 250
$rawWeighted = Total ($outcomes | ForEach-Object {$_.Probability*$_.Corrected})
$priorWeighted = Total ($outcomes | ForEach-Object {$_.Probability*$_.Prior})
$printedWeighted = Total ($outcomes | ForEach-Object {$_.Probability*$_.Printed})
$interimWeighted = Total ($outcomes | ForEach-Object {$_.Probability*$_.InterestOnly})
"Prior = $priorWeighted; after interest timing = $interimWeighted; corrected = $rawWeighted; from printed = $printedWeighted"
if ($Export) {
    $outcomes | Export-Csv 03-refute-outcomes.csv -NoTypeInformation -Encoding utf8
    $after | Where-Object ID -ne 'F' | ForEach-Object {$_.Rows} | Export-Csv 03-refute-schedules.csv -NoTypeInformation
    $after | Select-Object ID,Value,Raw,PvYears,PvTerminal,PvDeal,NOPAT,TerminalNI,TerminalInvestment,TerminalBorrow,TerminalFCFE,Assets,Claims,Return |
        Export-Csv 03-refute-terminal.csv -NoTypeInformation
    $before | Where-Object ID -ne 'F' | ForEach-Object {$_.Rows} | Export-Csv 03-refute-original-rebuild.csv -NoTypeInformation
}

