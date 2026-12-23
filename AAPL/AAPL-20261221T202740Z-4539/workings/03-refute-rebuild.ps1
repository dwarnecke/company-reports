param([switch]$WriteTables, [ValidateSet('Original','Settlement','Corrected')][string]$Version = 'Corrected')
$ErrorActionPreference = 'Stop'

# Import published driver inputs only. Do not execute the model or load its
# forecast schedules. Recalculate balances, cash flows, and terminal values.
$driverSource = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
function Read-DriverBlock([string]$key) {
    $pattern = '(?ms)^\$' + $key + ' = @''\r?\n(.*?)\r?\n''@'
    $matched = [regex]::Match($driverSource, $pattern)
    if (!$matched.Success) { throw "Missing raw drivers: $key" }
    $matched.Groups[1].Value | ConvertFrom-Csv
}
$salesInputs = @(Read-DriverBlock 'scale')
$expenseInputs = @(Read-DriverBlock 'costs')
$outcomeInputs = @(Read-DriverBlock 'cases')

# Re-keyed reported balances, quarter bridge, and interpretation of model terms.
$decisionDate = [datetime]'2026-12-21'
$riskFree = [decimal]'0.0498'
$riskPremium = [decimal]'0.0462'
$costOfEquity = [double]($riskFree + $riskPremium)
$diluted = 14.532182 + (14.630318 - 14.570195)
$cashFloor = 25.0
$filedLiquidity = 36.305 + 20.417 + 80.213
$balanceDebt = 9.906 + 68.208 + 1.997 + 0.700 + 0.756
$netFunding = $balanceDebt / (112.093 + $balanceDebt - ($filedLiquidity - $cashFloor))
$closingFixedAssets = 52.084
$closingRights = 25.700
$elapsed = 86/91
$tail = 5/91
$openingNextHoliday = 87/91
$redemption = 1.4*1.0707
$forecastDebt = $balanceDebt + 7.5 - $redemption
$surplus = $filedLiquidity - $cashFloor + $elapsed * (52-2.6-1-24-3) + 7.47 - 14.532182*0.27 - $redemption
$forecastStartWC = $cashFloor + 43.817 + 39.896 + 14.541 - 82.252 - 9.636 - 9*$elapsed
$filedNetDTA = 19.528
$netOperatingLease = 11.636 - 12.912
$otherNetOperating = $balanceDebt/$netFunding-($forecastStartWC+9*$elapsed+$closingFixedAssets+$closingRights+$filedNetDTA+$netOperatingLease)
$forecastStartPPE = $closingFixedAssets + (2.6-2.15)*$elapsed
$amortizationFiled = @(6.617,6.044,5.517,3.815,0.756,0.470,0.470,0.472,0,0,0)
$forecastStartRights = $closingRights+(1-$amortizationFiled[0]/4)*$elapsed
$forecastStartDTA = $filedNetDTA-0.30*$elapsed
$taxAssetRunoff = @(1.2,1.1,1.0,0.7,0.4,0,0,0,0,0)
$firstHoliday = @(94,9.3,8.7,11.45,32.55)
$threeQuarters = @(147,24.2,17.4,22,95)
$secondHolidayAt13Weeks = @(94,8.7,8.5,10.7,34.9)
$fy28Q1Start = [datetime]'2027-09-25'
$fy28Q1End = [datetime]'2028-01-01'
$fy28Q1Days = ($fy28Q1End-$fy28Q1Start).TotalDays
$fy28Q1Elapsed = ($decisionDate.AddYears(1)-$fy28Q1Start).TotalDays
$firstSales = for ($i=0; $i -lt 5; $i++) {
    $partial = if ($Version -eq 'Corrected') { ($secondHolidayAt13Weeks[$i]*$fy28Q1Days/91)*($fy28Q1Elapsed/$fy28Q1Days) }
    else { $secondHolidayAt13Weeks[$i]*$openingNextHoliday }
    $firstHoliday[$i]*$tail+$threeQuarters[$i]+$partial
}
$settlementCash = 0.250000000-0.005444056
$p1Drivers = [pscustomobject]@{
    P=1; PhoneUnits=237; PhoneASP=$firstSales[0]*1000/237; MacUnits=25.1; MacASP=$firstSales[1]*1000/25.1
    PadUnits=54.9; PadASP=$firstSales[2]*1000/54.9; Wear=$firstSales[3]; StoreGMV=131; StoreRate=.185
    Discovery=28; OtherServices=($firstSales[4]-131*.185-28)
}
$driverFields = @('PhoneUnits','PhoneASP','MacUnits','MacASP','PadUnits','PadASP','Wear','StoreGMV','StoreRate','Discovery','OtherServices')
$expenseFields = @('Chip','Competition','AI','RD','Sales','GA','Tooling','Compute','Rights','TradeDays','VendorDays','InvDays','PayDays','Interest')
$hardwareCostFractions = @(0.60,0.68,0.66,0.59)
$componentExposure = @(1,1.25,1,0.35)

function Get-SeptemberClose([int]$fiscalYear) {
    $septemberEnd = [datetime]::new($fiscalYear,9,30)
    $septemberEnd.AddDays(-(([int]$septemberEnd.DayOfWeek+1)%7))
}

function Get-KnownRightsAmortization([int]$year) {
    if ($Version -ne 'Corrected') {
        return $amortizationFiled[$year-1]*(1-$elapsed/4)+$amortizationFiled[$year]*$openingNextHoliday/4
    }
    $start = $decisionDate.AddYears($year-1)
    $finish = $decisionDate.AddYears($year)
    $total = 0.0
    for ($index=0; $index -lt $amortizationFiled.Count; $index++) {
        $fyStart = Get-SeptemberClose (2026+$index)
        $fyEnd = Get-SeptemberClose (2027+$index)
        $intersectStart = if ($start -gt $fyStart) { $start } else { $fyStart }
        $intersectEnd = if ($finish -lt $fyEnd) { $finish } else { $fyEnd }
        if ($intersectStart -lt $intersectEnd) {
            $total += $amortizationFiled[$index]*($intersectEnd-$intersectStart).TotalDays/($fyEnd-$fyStart).TotalDays
        }
    }
    $total
}

function Interpolate-Deck($rows, [string[]]$fields, [int]$current, [switch]$Compound) {
    $left = $rows | Where-Object { [int]$_.P -le $current } | Select-Object -Last 1
    $right = $rows | Where-Object { [int]$_.P -ge $current } | Select-Object -First 1
    $leftYear = [int]$left.P
    $steps = [int]$right.P - $leftYear
    if (!$left -or !$right) { throw 'Driver window incomplete.' }
    $output = @{}
    foreach ($key in $fields) {
        $from = [double]$left.$key
        $to = [double]$right.$key
        $output[$key] = if ($steps -eq 0) { $from }
        elseif ($Compound -and $key -ne 'StoreRate') {
            [math]::Exp([math]::Log($from) + ([math]::Log($to)-[math]::Log($from))*($current-$leftYear)/$steps)
        } else { $from + ($to-$from)*($current-$leftYear)/$steps }
    }
    $output
}

function Rebuild-Outcome($item, [double]$requiredReturn, [switch]$RefinanceOnly, $peak) {
    $id = $item.ID
    $revenueDeck = @($p1Drivers) + @($salesInputs | Where-Object ID -eq $id)
    $expenseDeck = @($expenseInputs | Where-Object { $_.ID -in @('All',$id) })
    $debt = $forecastDebt
    $property = $forecastStartPPE
    $priorWC = $forecastStartWC
    $rightsBalance = $forecastStartRights
    $deferredTax = $forecastStartDTA
    $bookOperatingEquity = $priorWC+$property+$rightsBalance+$deferredTax+$otherNetOperating+$netOperatingLease-$debt
    $rightsGrants = @{$([int]0)=$elapsed}
    $pv = 0.0
    $schedule = foreach ($year in 1..10) {
        $d = Interpolate-Deck $revenueDeck $driverFields $year -Compound
        $c = Interpolate-Deck $expenseDeck $expenseFields $year
        $categorySales = @(
            ($d.PhoneUnits*$d.PhoneASP/1000), ($d.MacUnits*$d.MacASP/1000), ($d.PadUnits*$d.PadASP/1000), $d.Wear
        )
        $hardwareSales = ($categorySales | Measure-Object -Sum).Sum
        $appFees = $d.StoreGMV*$d.StoreRate
        $serviceSales = $appFees+$d.Discovery+$d.OtherServices
        $sales = $hardwareSales+$serviceSales
        $goods = 0.0
        for ($category=0; $category -lt 4; $category++) {
            $goods += $categorySales[$category]*($hardwareCostFractions[$category]+($c.Chip*$componentExposure[$category]+$c.Competition)/100)
        }
        $serviceCosts = $appFees*.12+$d.Discovery*.05+$d.OtherServices*(.34+$c.AI/100)
        $cashAndReceivables = $sales*(25/478.834+$c.TradeDays/365)+$hardwareSales*$c.VendorDays/365
        $wcClosing = $cashAndReceivables + $goods*$c.InvDays/365 - ($goods+$serviceCosts)*$c.PayDays/365 - .078*$serviceSales
        $capex = ($hardwareSales*$c.Tooling+$serviceSales*$c.Compute)/100
        $ppeDep = [math]::Min(.169*$property,$property+$capex-1)
        $rightsCash = $serviceSales*$c.Rights/100
        $rightsGrants[$year] = $rightsCash
        $rightsDep = 0.0
        foreach ($grant in $rightsGrants.GetEnumerator()) {
            $age = $year - [int]$grant.Key
            if ($age -lt 5 -and $age -gt 0) { $rightsDep += .20*$grant.Value }
            elseif ($age -in @(0,5)) { $rightsDep += .10*$grant.Value }
        }
        $filedRightsDep = Get-KnownRightsAmortization $year
        $rightsDep += $filedRightsDep
        $operating = $sales*(1-($c.RD+$c.Sales+$c.GA)/100)-$goods-$serviceCosts
        if ($peak -and $year -ge $peak.Year) {
            $multiple = $sales/$peak.Sales
            $operating = $multiple*$peak.EBIT
            $capex = $multiple*$peak.Capex
            $ppeDep = $multiple*$peak.PPEDep
            $rightsDep = $multiple*$peak.RightsDep
            $wcClosing = $multiple*$peak.WC
        }
        $taxRate = .185 + .01*[math]::Min(7,$year-1)/7
        $interestRate = $c.Interest/100
        $netIncome = ($operating-$debt*$interestRate)*(1-$taxRate)
        $workingCapitalInvestment = $wcClosing-$priorWC
        $otherInvestment = $rightsCash-$taxAssetRunoff[$year-1]
        $netInvestment = $capex-$ppeDep-$rightsDep+$workingCapitalInvestment+$otherInvestment
        $additionalDebt = if ($RefinanceOnly) { 0 } else { [math]::Max(-$debt,$netFunding*$netInvestment) }
        $oneTimeCash = if ($Version -ne 'Original' -and $year -eq 1) { $settlementCash } else { 0 }
        $owners = $netIncome-$netInvestment+$additionalDebt-$oneTimeCash
        $pv += $owners*[math]::Pow(1+$requiredReturn,-$year)
        $debt += $additionalDebt
        $property += $capex-$ppeDep
        $rightsBalance += $rightsCash-$rightsDep
        $deferredTax -= $taxAssetRunoff[$year-1]
        # The settlement reserve is outside the normalized operating balances.
        $bookOperatingEquity += $netIncome-$owners-$oneTimeCash
        $operatingCapital = $wcClosing+$property+$rightsBalance+$deferredTax+$otherNetOperating+$netOperatingLease
        $balanceError = $operatingCapital-$debt-$bookOperatingEquity
        if ([math]::Abs($balanceError) -gt 1e-8) { throw "Operating balance does not reconcile for $id, period $year." }
        $priorWC = $wcClosing
        [pscustomobject]@{
            ID=$id; Year=$year; Sales=$sales; EBIT=$operating; Margin=$operating/$sales; NetIncome=$netIncome
            Capex=$capex; PPEDep=$ppeDep; RightsDep=$rightsDep; FiledRightsDep=$filedRightsDep; WC=$wcClosing
            WCInvestment=$workingCapitalInvestment; OtherInvestment=$otherInvestment; NetInvest=$netInvestment
            Debt=$debt; NewDebt=$additionalDebt; OneTimeCash=$oneTimeCash; CashFlow=$owners; TaxRate=$taxRate; InterestRate=$interestRate
            PPE=$property; LicenseAssets=$rightsBalance; DeferredTax=$deferredTax; NetOperatingLease=$netOperatingLease
            OtherNetOperating=$otherNetOperating; OperatingCapital=$operatingCapital; BookOperatingEquity=$bookOperatingEquity; BalanceError=$balanceError
        }
    }
    $end = $schedule[-1]
    $g = [double]$item.G
    $marginalReturn = if ([double]$item.R -eq 0) { $requiredReturn } else { [double]$item.R }
    $endYearNOPAT = $end.EBIT*(1+$g)*(1-$end.TaxRate)
    $endYearInvestment = $endYearNOPAT*$g/$marginalReturn
    $endYearBorrow = if ($RefinanceOnly) { 0 } else { $netFunding*$endYearInvestment }
    $endYearEquityCash = $endYearNOPAT-$end.Debt*$end.InterestRate*(1-$end.TaxRate)-$endYearInvestment+$endYearBorrow
    $lastDiscountFactor = [math]::Pow(1+$requiredReturn,-10)
    $terminalPV = $lastDiscountFactor*$endYearEquityCash/($requiredReturn-$g)
    # Only a diagnostic. Hold growing borrowing and the actual opening debt in
    # perpetuity, so interest adjusts along the debt path instead of growing at g immediately.
    $steadyDebt = $endYearBorrow/$g
    $interestGrowthDrag = ($steadyDebt-$end.Debt)*$end.InterestRate*(1-$end.TaxRate)*(1/($requiredReturn-$g)-1/$requiredReturn)*$lastDiscountFactor
    [pscustomobject]@{
        Schedule=$schedule; Value=($pv+$terminalPV+$surplus)/$diluted; Explicit=$pv; TerminalPV=$terminalPV
        DebtAt10=$end.Debt; FirstTerminalBorrow=$endYearBorrow; SteadyDebt=$steadyDebt; DiagnosticAdjustment=-$interestGrowthDrag/$diluted
    }
}

$fullSchedule = @()
$rebuilt = foreach ($case in $outcomeInputs) {
    if ($case.ID -eq 'F') {
        $remainingCash = if ($Version -eq 'Original') { 40 } else { 40-$settlementCash }
        $recovery = $remainingCash+43.817*.57+39.896*.47+14.541*.35+$forecastStartPPE*.45+30+15
        $claims = $forecastDebt+62+6+12+18+8
        $beforeFloor = ($recovery-$claims)*[math]::Pow(1+$costOfEquity,-3)/$diluted
        [pscustomobject]@{ ID='F'; Name=$case.Name; Probability=[decimal]$case.Probability; Value=[math]::Max(0,$beforeFloor); Unfloored=$beforeFloor; Minus=0; Plus=0; Flat=0; Peak=0 }
        continue
    }
    $base = Rebuild-Outcome $case $costOfEquity
    $fullSchedule += $base.Schedule
    $maxMargin = $base.Schedule | Sort-Object @{ Expression='Margin'; Descending=$true },Year | Select-Object -First 1
    $less = Rebuild-Outcome $case ($costOfEquity-.01)
    $more = Rebuild-Outcome $case ($costOfEquity+.01)
    $flat = Rebuild-Outcome $case $costOfEquity -RefinanceOnly
    $atPeak = Rebuild-Outcome $case $costOfEquity -Peak $maxMargin
    [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=[decimal]$case.Probability; Value=$base.Value; Minus=$less.Value; Plus=$more.Value
        Flat=$flat.Value; Peak=$atPeak.Value; P5=$base.Schedule[4].Sales; P10=$base.Schedule[9].Sales; ExplicitPV=$base.Explicit
        TerminalPV=$base.TerminalPV; P10Debt=$base.DebtAt10; NewTerminalDebt=$base.FirstTerminalBorrow; ImpliedSteadyDebt=$base.SteadyDebt
        InterestDiagnostic=$base.DiagnosticAdjustment
    }
}
$resultFields = @('ID','Name','Probability','Value','Unfloored','Minus','Plus','Flat','Peak','P5','P10','ExplicitPV','TerminalPV','P10Debt','NewTerminalDebt','ImpliedSteadyDebt','InterestDiagnostic')
$rebuilt | Format-Table ID,Value,P5,P10,Minus,Plus,Flat,Peak,InterestDiagnostic -AutoSize
"Excess assets {0:F6}; L {1:P6}; shares {2:F6}" -f $surplus,$netFunding,$diluted
$printedSum = [decimal]0
foreach ($r in $rebuilt) { $printedSum += $r.Probability*[decimal]([math]::Round($r.Value,2)) }
"Weighted from printed values {0:F4}, rounds to {0:F2}." -f $printedSum
"Interest diagnostic value adjustment {0:F2}." -f (($rebuilt | ForEach-Object { [double]$_.Probability*[double]$_.InterestDiagnostic } | Measure-Object -Sum).Sum)
if ($WriteTables) {
    $label = $Version.ToLowerInvariant()
    $rebuilt | Select-Object $resultFields | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$label-values.csv") -NoTypeInformation -Encoding UTF8
    $fullSchedule | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$label-schedules.csv") -NoTypeInformation -Encoding UTF8
}
