param(
    [ValidateSet(0,1,2,3)][int]$Stage = 3,
    [ValidateSet('Base','RateDown','RateUp','NoDebt','NoFade')][string]$Run = 'Base',
    [switch]$Raw
)
$ErrorActionPreference = 'Stop'
# USD billions. Read the previous stage's raw driver grid only. Execute no prior valuation logic.
$inputText = Get-Content -Raw -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$driverRows = [regex]::Match($inputText, '(?ms)^\$inputRows = @''\r?\n(.*?)\r?\n''@').Groups[1].Value
$fields = 'Case,Year,Units737,UnitsWide,Price737,PriceWide,Cost737,CostWide,Factory,AirResearch,AircraftCharges,Production,Development,PlatformSupport,DefenseResearch,DefenseCharges,Fleet,Utilization,Yield,PublicSupport,ServiceOverhead,Central,Eliminations,Capex,Depreciation,InventoryFloor,InventoryRatio,Advances,OtherInvestment,Coupon'
$rows = $driverRows | ConvertFrom-Csv -Header ($fields -split ',')
if (@($rows).Count -ne 31) { throw 'Expected 31 calendar driver rows.' }

[decimal]$rate = .0484d + .0462d
if ($Run -eq 'RateDown') { $rate -= .01d }
if ($Run -eq 'RateUp') { $rate += .01d }
[decimal]$g = .035d
[decimal]$cashFloor = 12d
[decimal]$equityTax = .24d
[decimal]$cashTaxMinimum = .2d
[decimal]$federalShieldRate = .195d * .80d
[decimal]$shares = .792449940d + .0369d
[decimal]$debtFiled = 4.569d + 41.351d
[decimal]$retirement = 4.018d + 1.995d
[decimal]$minority = .015d
[decimal]$cashRestricted = .043d
[decimal]$excessSeptember = 9.498d + 11.216d - $cashRestricted - $cashFloor
[decimal]$capitalSeptember = $debtFiled + 6.562d + $retirement - $excessSeptember
[decimal]$debtShare = $debtFiled / $capitalSeptember
if ($Run -eq 'NoDebt') { $debtShare = 0d }
[decimal]$debtStart = $debtFiled - .230d
[decimal]$cashEarned = .400d
[decimal]$divestedBook = .688d - .161d
[decimal]$archerReserve = .055d
if ($Stage -ge 2) { $archerReserve = 0d }
[decimal]$excess = $excessSeptember + $cashEarned + $divestedBook - $archerReserve
[decimal]$bridge = $excess - $retirement - $minority
[decimal]$wcStart = 4.069d + 10.179d + 90.948d + 2.674d - 15.288d - 26.441d - 67.502d + .550d
[decimal]$ppeStart = 16.685d + .320d
[decimal]$otherStart = $capitalSeptember - $cashFloor - ($wcStart - .550d) - 16.685d - $divestedBook + .060d
[decimal]$q4Payables = 42.5d
if ($Stage -ge 1) {
    # Remove the purchase-accounting contract liability and the corresponding goodwill gross-up.
    # The December trade-accrual anchor excludes the balance after the disclosed remainder-of-2026 runoff.
    $wcStart += 1.890d
    $otherStart -= 1.890d
    $q4Payables -= 1.890d - .034d
}
[decimal]$firstSpiritCoupon = 0d
[decimal]$secondSpiritCoupon = 0d
if ($Stage -ge 3) {
    # Two semiannual contractual cash payments fall in each of P1 and P2.
    # As-converted shares and principal treatment are retained.
    $firstSpiritCoupon = .230d * .0325d
    $secondSpiritCoupon = $firstSpiritCoupon
}
$prob = [ordered]@{A=.65d; B=.20d; C=.10d; D=.05d}
$test = 1d
foreach ($year in 1..2) { $test *= 1.10d }
if ([decimal]::Round(100d / $test,6) -ne 82.644628d) { throw 'Discount arithmetic failed.' }
$probSum = $prob.A + $prob.B + $prob.C + $prob.D
if ([Math]::Abs([decimal]($probSum - 1d)) -gt .000000001d) { throw 'Probabilities do not sum to one.' }

function Get-CalendarFlow($driver) {
    $year = [int]$driver.Year
    $narrowSales = [decimal]$driver.Units737 * [decimal]$driver.Price737 / 1000d
    $wideSales = [decimal]$driver.UnitsWide * [decimal]$driver.PriceWide / 1000d
    $commercialAircraft = $narrowSales + $wideSales
    $unitCost = $narrowSales * [decimal]$driver.Cost737 + $wideSales * [decimal]$driver.CostWide
    $cycleWeight = 0d
    if ($year -eq 9) { $cycleWeight = .25d }
    if ($year -eq 10) { $cycleWeight = 1d }
    $disruption = @{A=1d;B=.8d;C=.9d;Q=0d}[$driver.Case]
    $cycleCost = (($commercialAircraft - $unitCost) * .25d + $disruption) * $cycleWeight * 1.5d / 8d
    $commercialProfit = $commercialAircraft - $unitCost - [decimal]$driver.Factory - [decimal]$driver.AirResearch - [decimal]$driver.AircraftCharges - $cycleCost
    $defenseSales = [decimal]$driver.Production + [decimal]$driver.Development + [decimal]$driver.PlatformSupport
    $defenseProfit = [decimal]$driver.Production * .125d + [decimal]$driver.Development * .04d + [decimal]$driver.PlatformSupport * .11d - [decimal]$driver.DefenseResearch - [decimal]$driver.DefenseCharges
    $commercialService = [decimal]$driver.Fleet * [decimal]$driver.Utilization * [decimal]$driver.Yield
    $serviceSales = $commercialService + [decimal]$driver.PublicSupport
    $serviceProfit = $commercialService * .22d + [decimal]$driver.PublicSupport * .18d - [decimal]$driver.ServiceOverhead
    $sales = $commercialAircraft + $defenseSales + $serviceSales - [decimal]$driver.Eliminations
    $ebit = $commercialProfit + $defenseProfit + $serviceProfit - [decimal]$driver.Central
    [ordered]@{
        Sales=$sales; EBIT=$ebit; BCA=$commercialAircraft; BCAProfit=$commercialProfit; BDS=$defenseSales
        BDSProfit=$defenseProfit; BGS=$serviceSales; BGSProfit=$serviceProfit
        Capex=[decimal]$driver.Capex; DA=[decimal]$driver.Depreciation; Other=[decimal]$driver.OtherInvestment
        Receivables=$sales * (.15d - .013d * ([decimal][Math]::Min([Math]::Max(0,$year-1),6) / 6d))
        Inventory=[decimal]$driver.InventoryFloor + $commercialAircraft * [decimal]$driver.InventoryRatio
        MiscCurrent=$sales * .028d; Payables=17d + .20d * ($sales - $ebit); Advances=[decimal]$driver.Advances
        Narrow=[decimal]$driver.Units737; Wide=[decimal]$driver.UnitsWide
    }
}

$all = @{}
$valueRows = foreach ($id in $prob.Keys) {
    if ($id -eq 'D') {
        $saleProceeds = 11d + 11d + 43d + 11d + 13d + 4d
        $creditors = 6d + 46d + 5d + 22d + 25d
        $discount = 1d
        foreach ($year in 1..4) { $discount *= (1d + $rate) }
        $unfloored = ($saleProceeds - $creditors) / $discount / $shares
        [pscustomobject]@{ID=$id; Probability=$prob[$id]; Unfloored=$unfloored; Value=[decimal][Math]::Max(0d,$unfloored)}
        continue
    }
    $debt = $debtStart; $wc = $wcStart; $cash = $cashFloor; $ppe = $ppeStart; $other = $otherStart
    $equity = $wc + $cash + $ppe + $other - $debt
    $remainingShield = 1.8d; $newShield = 0d; $discount = 1d; $strong = 0; $explicit = 0d
    $lastCalendar = Get-CalendarFlow ($rows | Where-Object Case -eq Q)
    $quarterBalances = @{Receivables=14.7d;Inventory=91.9d;MiscCurrent=2.8d;Payables=$q4Payables;Advances=68.6d}
    $headroom = 10d
    if ($id -eq 'B') { $headroom -= 4.569d }
    $periods = foreach ($year in 1..10) {
        $d = $rows | Where-Object { $_.Case -eq $id -and [int]$_.Year -eq $year }
        $current = Get-CalendarFlow $d
        $calendarYear = 2026 + $year
        $daysThis = 365d + [int][datetime]::IsLeapYear($calendarYear)
        $daysPrior = 365d + [int][datetime]::IsLeapYear($calendarYear-1)
        if ($year -eq 1) { $daysPrior = 92d }
        $period = @{}
        foreach ($key in $current.Keys) {
            $period[$key] = $current[$key] * (1d - 16d / $daysThis) + $lastCalendar[$key] * 16d / $daysPrior
        }
        foreach ($key in @('Receivables','Inventory','MiscCurrent','Payables','Advances')) {
            $lastBalance = $lastCalendar[$key]
            if ($year -eq 1) { $lastBalance = $quarterBalances[$key] }
            $period[$key] = $current[$key] * (1d - 16d / $daysThis) + $lastBalance * 16d / $daysThis
        }
        $lastCalendar = $current
        $period['Cash'] = [decimal][Math]::Max($cashFloor, .08d * $period.Sales)
        $fadeItems = @('EBIT','Capex','DA','Receivables','Inventory','MiscCurrent','Payables','Advances','Cash')
        if ($year -eq 8) {
            $preFade = @{}
            foreach ($key in $fadeItems) { $preFade[$key] = $period[$key] / $period.Sales }
        } elseif ($year -gt 8 -and $Run -eq 'NoFade') {
            foreach ($key in $fadeItems) { $period[$key] = $preFade[$key] * $period.Sales }
        }
        $interest = $debt * [decimal]$d.Coupon
        if ($year -eq 1) { $interest += $firstSpiritCoupon }
        if ($year -eq 2) { $interest += $secondSpiritCoupon }
        $pretax = $period.EBIT - $interest
        $tax = $cashTaxMinimum
        if ($pretax -gt 0d) {
            $grossTax = [decimal][Math]::Max($cashTaxMinimum,$equityTax * $pretax)
            $used = [decimal][Math]::Min($remainingShield,[decimal][Math]::Min($grossTax - $cashTaxMinimum,$federalShieldRate * $pretax))
            $tax = $grossTax - $used
            $remainingShield -= $used
        } elseif ($newShield -lt 2d) {
            $extra = [decimal][Math]::Min(2d - $newShield,-$pretax * .105d)
            $remainingShield += $extra
            $newShield += $extra
        }
        $preferred = 0d
        if ($year -eq 1) { $preferred = 5.75d * .06d }
        $common = $pretax - $tax - $preferred
        $wcEnd = $period.Receivables + $period.Inventory + $period.MiscCurrent - $period.Payables - $period.Advances
        $wcInvestment = $wcEnd - $wc + $period.Cash - $cash
        $netInvestment = $period.Capex + $period.Other + $wcInvestment - $period.DA
        $borrow = $debtShare * $netInvestment
        if ($strong -lt 2 -and $borrow -gt 0d) { $borrow = [decimal][Math]::Min($borrow,[decimal][Math]::Max(0d,$debtStart + $headroom - $debt)) }
        $borrow = [decimal][Math]::Max(-$debt,$borrow)
        $ownerCash = $common - $netInvestment + $borrow
        $discount *= 1d + $rate
        $pv = $ownerCash / $discount
        $explicit += $pv
        $debt += $borrow
        $ppe += $period.Capex - .78d * $period.DA
        $other += $period.Other - .22d * $period.DA
        $equity += $common - $ownerCash
        $wc = $wcEnd; $cash = $period.Cash
        $ic = $ppe + $other + $wc + $cash
        $residual = $ic - $debt - $equity
        if ([Math]::Abs([decimal]$residual) -gt .00000001d) { throw "$id P$year is out of balance by $residual" }
        if ($period.EBIT -ge 2d * $interest -and $period.EBIT -gt 0d) { $strong++ } else { $strong=0 }
        [pscustomobject]@{
            P=$year; Sales=$period.Sales; EBIT=$period.EBIT; Interest=$interest; Tax=$tax; Preferred=$preferred; Common=$common
            DAndA=$period.DA; Capex=$period.Capex; WCInvestment=$wcInvestment; OtherInvestment=$period.Other; Investment=$netInvestment
            NetBorrow=$borrow; OwnerCash=$ownerCash; Discount=$discount; PV=$pv; Payables=$period.Payables; WorkingCapital=$wc
            Cash=$cash; PPE=$ppe; OtherAssets=$other; IC=$ic; Debt=$debt; Equity=$equity; Residual=$residual
            BCA=$period.BCA; BCAProfit=$period.BCAProfit; BDS=$period.BDS; BDSProfit=$period.BDSProfit; BGS=$period.BGS; BGSProfit=$period.BGSProfit
            Narrow=$period.Narrow; Wide=$period.Wide
        }
    }
    $all[$id] = $periods
    $last = $periods[-1]
    $incrementalReturn = $rate
    if ($id -eq 'A') { $incrementalReturn = .12d }
    $termEbit = $last.EBIT * (1d + $g)
    $termInterest = $last.Debt * [decimal]$d.Coupon
    $termPreTax = $termEbit - $termInterest
    $termTax = [decimal][Math]::Max($cashTaxMinimum,$equityTax * $termPreTax)
    $nopat = $termEbit * (1d - $equityTax)
    $investment = $g * $nopat / $incrementalReturn
    $termBorrow = $investment * $debtShare
    $termOwner = $termPreTax - $termTax - $investment + $termBorrow
    $termValue = $termOwner / ($rate - $g)
    $termPV = $termValue / $discount
    $shieldPV = 0d; $futurePretax = $termPreTax; $shieldDiscount = $discount
    foreach ($year in 11..19) {
        if ($remainingShield -le 0d -or $futurePretax -le 0d) { break }
        $taxCapacity = [decimal][Math]::Max(0d,$futurePretax * $equityTax - $cashTaxMinimum)
        $benefit = [decimal][Math]::Min($remainingShield,[decimal][Math]::Min($taxCapacity,$federalShieldRate * $futurePretax))
        $shieldDiscount *= 1d + $rate
        $shieldPV += $benefit / $shieldDiscount
        $remainingShield -= $benefit
        $futurePretax *= 1d + $g
    }
    $unfloored = ($explicit + $termPV + $shieldPV + $bridge) / $shares
    [pscustomobject]@{
        ID=$id; Probability=$prob[$id]; Unfloored=$unfloored; Value=[decimal][Math]::Max(0d,$unfloored); ExplicitPV=$explicit
        TerminalPV=$termPV; ShieldPV=$shieldPV; TerminalEBIT=$termEbit; TerminalInterest=$termInterest; NOPAT=$nopat
        R=$incrementalReturn; TerminalInvestment=$investment; TerminalBorrow=$termBorrow; TerminalFCFE=$termOwner; TerminalValue=$termValue
        P5=$periods[4].Sales; P10=$last.Sales
    }
}
[decimal]$weighted = 0d
foreach ($row in $valueRows) { $weighted += $row.Value * $row.Probability }
$result = [pscustomobject]@{
    Stage=$Stage; Run=$Run; Rate=$rate; Shares=$shares; Excess=$excess; Bridge=$bridge; L=$debtShare; StartWC=$wcStart
    StartOther=$otherStart; SpiritP1=$firstSpiritCoupon; SpiritP2=$secondSpiritCoupon; Weighted=$weighted; Cases=$valueRows; Schedules=$all
}
if ($Raw) { return $result }
$result | Select-Object -Property * -ExcludeProperty Cases,Schedules | Format-List
$valueRows | Format-Table ID,Probability,Value,Unfloored,ExplicitPV,TerminalPV,ShieldPV,TerminalInvestment
