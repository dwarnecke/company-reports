param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'

# Source inputs, USD millions. Karman September 2026 10-Q, FY25 10-K and November 5 release.
$asOf = [datetime]'2026-12-11'
$caseInputs = Import-PowerShellDataFile -LiteralPath (Join-Path $PSScriptRoot '03-refute-case-drivers.psd1')
$ids = 'A','B','C','E','D'
$treasury = 0.0493d
$riskPremium = 0.0462d
$r = $treasury + $riskPremium
$shares = 132.533708d + 0.295d
$g = 0.035d
$normalTax = 0.26d
$federal = 0.21d
$termDebt = 861.803d
$notes = 4.420d
$financeLease = 125.567d + 5.204d
$grossDebt = $termDebt + $notes + $financeLease
$reportedCash = 68.168d
$reserve = 45d
$filedNetPlant = 199.505d - 51.146d + 110.147d
$filedIntangible = 497.631d - 143.612d
$goodwill = 550.638d
$netOther = 18.673d + 8.832d - 2.970d - 16.500d - 13.288d - 48.485d
$startingWc = 122.613d + 208.275d + 32.660d + 20.820d - 59.916d - 18.595d - 42.495d - 9.617d
$baseInterestAsset = 13.208d
$capital = $grossDebt + 441.760d - 7.416d - ($reportedCash - $reserve)
$leverage = $grossDebt / $capital
$fyGuide = (755d + 760d)/2d
$q4Ebitda = (225d+227d)/2d - 159.875d
$q4Sales = [decimal[]]@(54d,77d,44d,47.604d)
$q4Historic = $fyGuide - 534.896d
$lastFiledQuarterSales = 201.623d
$q4Ebit = $q4Ebitda - 7.5d - 10d - 2d - 2d
$q4CashEarned = ($q4Ebit - $grossDebt*0.065d/4d)*(1d-$normalTax)+7.5d+10d+2d-12d-4d
$elapsed = [decimal]($asOf - [datetime]'2026-09-30').Days / 92d
$q4Stub = [decimal]([datetime]'2026-12-31' - $asOf).Days / 92d
$fy27Stub = [decimal]($asOf.AddYears(1) - [datetime]'2026-12-31').Days / 365d
$decemberCash = $reportedCash+$q4CashEarned*$elapsed
$decemberWc = $startingWc+4d*$elapsed
$decemberPlant = $filedNetPlant+(12d-7.5d)*$elapsed
$decemberIntangible = $filedIntangible-10d*$elapsed
$startingAsset = $reserve+$decemberWc+$decemberPlant+$decemberIntangible+$goodwill+$netOther
$excess = $decemberCash-$reserve

# Reconstruct from operating inputs rather than the prior model's schedules or functions.
$developmentShare = 0.25d,0.12d,0.12d,0.10d
$laborShare = 0.247d,0.221d,0.244d,0.274d
$materialShare = 0.260d,0.298d,0.274d,0.245d
$plantShare = 0.061d,0.053d,0.067d,0.064d
$missileLost = 0d,0d,0d,0d,0d,0.18d,0.3627d,0.16d,0d,0d
$spaceLost = 0d,0d,0d,0d,0d,0.07d,0.1424d,0.06d,0d,0d
$idle = 0d,0d,0d,0d,0d,0.012d,0.024d,0.012d,0.003d,0d
$oldAmortization = 40d,38d,36d,34d,32d,30d,28d,26d,24d,22d
$legacyFiscalAmort = @{2027=23.896d;2028=22.618d;2029=22.609d;2030=22.609d}
$acquisitionIntangibles = @(
    @{Start=[datetime]'2026-02-03';Value=2d;Life=3d},
    @{Start=[datetime]'2026-02-03';Value=18d;Life=10d},
    @{Start=[datetime]'2026-02-03';Value=17.5d;Life=8d},
    @{Start=[datetime]'2026-02-03';Value=23.5d;Life=5.1d},
    @{Start=[datetime]'2026-08-28';Value=6.779d;Life=10d},
    @{Start=[datetime]'2026-08-28';Value=27.118d;Life=18d},
    @{Start=[datetime]'2026-08-28';Value=4.068d;Life=4.3d}
)
$deductibleGoodwill = @(
    @{Start=[datetime]'2024-02-01';Value=7.872d},
    @{Start=[datetime]'2025-04-01';Value=45.019d},
    @{Start=[datetime]'2025-05-01';Value=31.843d},
    @{Start=[datetime]'2026-02-01';Value=145.635d}
)
$sbcRatio = 0.008d
$physicalDepRatio = 0.112d
$lateIncrementalCost = 0.005d
$capacityCapexAdjustment = 0.005d
$bookP5 = @{A=1400d;B=2050d;C=950d;E=1020d}
$bookP10 = @{A=2200d;B=4100d;C=1200d;E=1350d}

function Get-Discount([decimal]$Rate,[int]$Years) {
    $factor = 1d
    for ($n=0; $n -lt $Years; $n++) { $factor *= 1d+$Rate }
    1d/$factor
}

function Get-Amort([int]$Period,[datetime]$Start,[datetime]$End) {
    if ($Period -ge 5) { return $oldAmortization[$Period-1] }
    $total = 0d
    for ($year=$Start.Year; $year -le $End.Year; $year++) {
        $fiscalStart = [datetime]::new($year,1,1)
        $fiscalEnd = $fiscalStart.AddYears(1)
        $lo = $Start.AddDays(1)
        if ($fiscalStart -gt $lo) { $lo = $fiscalStart }
        $hi = $End.AddDays(1)
        if ($fiscalEnd -lt $hi) { $hi = $fiscalEnd }
        if ($year -eq 2026) {
            $total += 10d * [decimal]($hi-$lo).Days / 92d
            continue
        }
        $annualized = [decimal]$legacyFiscalAmort[$year]
        $fiscalDays = [decimal]($fiscalEnd-$fiscalStart).Days
        $total += $annualized * [decimal]($hi-$lo).Days / $fiscalDays
        foreach ($asset in $acquisitionIntangibles) {
            $endLife = $asset.Start.AddTicks([long]($asset.Life*365.25d*[TimeSpan]::TicksPerDay))
            $amortEnd = $hi
            if ($endLife -lt $amortEnd) { $amortEnd = $endLife }
            $days = [math]::Max(0d,[decimal]($amortEnd-$lo).Ticks/[TimeSpan]::TicksPerDay)
            $total += ($asset.Value/$asset.Life)*$days/$fiscalDays
        }
    }
    $total
}

function Get-GoodwillDeduction([datetime]$Start,[datetime]$End) {
    $deduction = 0d
    foreach ($acquired in $deductibleGoodwill) {
        $expiry = $acquired.Start.AddYears(15)
        $from = $Start.AddDays(1)
        if ($acquired.Start -gt $from) { $from = $acquired.Start }
        $until = $End.AddDays(1)
        if ($expiry -lt $until) { $until = $expiry }
        $month = [datetime]::new($from.Year,$from.Month,1)
        while ($month -lt $until) {
            $startOfSlice = $month
            if ($from -gt $startOfSlice) { $startOfSlice = $from }
            $nextMonth = $month.AddMonths(1)
            $endOfSlice = $nextMonth
            if ($until -lt $endOfSlice) { $endOfSlice = $until }
            $deduction += $acquired.Value/180d * [decimal]($endOfSlice-$startOfSlice).Days/([decimal]($nextMonth-$month).Days)
            $month = $nextMonth
        }
    }
    $deduction
}

function Get-Taxes([decimal]$Ebit,[decimal]$Da,[decimal]$Interest,[decimal]$Carry,[decimal]$GoodwillDeduction=0d) {
    $taxable = $Ebit-$Interest
    $capacity = [math]::Max(0d,($Ebit+$Da)*0.30d)
    $federalExtra = [math]::Max(0d,$Interest-$capacity)
    $federalDue = [math]::Max(0d,($taxable+$federalExtra-$GoodwillDeduction)*$federal)
    $stateAndCredits = [math]::Max(0d,$taxable*($normalTax-$federal))
    $limitRelief = [math]::Max(0d,($capacity-$Interest)*$federal)
    $relief = [math]::Min($Carry,[math]::Min($limitRelief,$federalDue))
    [pscustomobject]@{Tax=$federalDue+$stateAndCredits-$relief;Carry=$Carry+$federalExtra*$federal-$relief;Relief=$relief}
}

function Measure-Case([string]$Id,[decimal]$Discount,[int]$Findings,[bool]$Hold,[bool]$ZeroBorrow) {
    if ($Id -eq 'D') {
        $recover = (120d*6d-$grossDebt-30d)*(Get-Discount $Discount 4)/$shares
        return [pscustomobject]@{Id='D';Name='Balance Sheet Failure';P=0.05d;Value=[math]::Max(0d,$recover);Raw=$recover}
    }
    $spec = $caseInputs[$Id]
    $probability = [decimal]$spec.P
    if ($Findings -ge 5) {
        # December 10 awarded multi-program L3Harris agreement strengthens B relative to A.
        if ($Id -eq 'A') { $probability -= 0.05d }
        if ($Id -eq 'B') { $probability += 0.05d }
    }
    $markets = 'Strategic','Tactical','Space','Maritime'
    $wc = $decemberWc
    $openingExcess = $excess
    if ($Findings -ge 4) { $openingExcess += $federal*(Get-GoodwillDeduction ([datetime]'2026-09-30') $asOf) }
    $cash = $reserve
    $assets = $decemberPlant
    $intangibles = $decemberIntangible
    $debt = $grossDebt
    $equity = $startingAsset-$grossDebt
    $taxAsset = $baseInterestAsset
    $oldOpportunity = 0d
    $fixed = [decimal]$spec.GnaFixed
    $pv = 0d
    $cycleDelta = 0d
    $loanFraction = $leverage
    if ($ZeroBorrow) { $loanFraction = 0d }
    $preTerminalCapacityR = $r
    $terminalR = $Discount
    if ($Id -eq 'B') {
        $preTerminalCapacityR = 0.12d
        if ($Findings -lt 2) { $terminalR = $preTerminalCapacityR }
    }
    $schedule = [System.Collections.Generic.List[object]]::new()

    for ($k=0; $k -lt 10; $k++) {
        $period = $k+1
        $endDate = $asOf.AddYears($period)
        $ramp = [math]::Max(0d,($period-5d)/5d)
        $negotiatedCost = [decimal]$spec.PriceConcession[$k]+$lateIncrementalCost*$ramp
        $sector = [decimal[]]::new(4)
        $lost = [decimal[]]::new(4)
        $engineering = 0d
        $wages = 0d
        $inputs = 0d
        $factory = 0d
        $avoidedDirect = 0d
        $price = 1d/(Get-Discount $spec.Price $k)
        for ($i=0; $i -lt $markets.Count; $i++) {
            $fySales = [decimal]$spec.Fy27[$i]
            $baseDesign = $fySales*$developmentShare[$i]
            if ($period -eq 1) {
                $sector[$i] = $fySales*$fy27Stub + $q4Sales[$i]*$q4Stub
                $engineering += $baseDesign*$fy27Stub+$q4Sales[$i]*$developmentShare[$i]*$q4Stub
            } else {
                $design = $baseDesign*[decimal]$spec.Development[$k]
                $made = ($fySales-$baseDesign)*$price*[decimal]$spec[$markets[$i]][$k]
                $contraction = $missileLost[$k]
                if ($i -eq 2) { $contraction = $spaceLost[$k] }
                $lost[$i] = $made*$contraction*[decimal]$spec.Exposure[$i]
                $sector[$i] = $design+$made-$lost[$i]
                $engineering += $design
            }
            $payRate = $laborShare[$i]*[decimal]$spec.Labor[$k]
            $partRate = $materialShare[$i]*[decimal]$spec.Supply[$k]
            $wages += $sector[$i]*$payRate
            $inputs += $sector[$i]*$partRate
            $factory += $sector[$i]*$plantShare[$i]
            $avoidedDirect += $lost[$i]*($payRate+$partRate+$plantShare[$i])
        }
        $sales = $sector[0]+$sector[1]+$sector[2]+$sector[3]
        $lostSales = $lost[0]+$lost[1]+$lost[2]+$lost[3]
        $opportunity = $sales+$lostSales
        if ($period -gt 1) { $fixed += $fixed*0.028d+($opportunity-$oldOpportunity)*[decimal]$spec.GnaCapacity }
        $factory += $engineering*0.032d+$sales*($negotiatedCost+$idle[$k])
        $corporate = $fixed+$sales*([decimal]$spec.GnaVariable+0.006d)
        $sbc = $sales*$sbcRatio
        $amortPlan = $oldAmortization[$k]
        if ($Findings -ge 1) { $amortPlan = Get-Amort $period $endDate.AddYears(-1) $endDate }
        $amort = [math]::Min($intangibles,$amortPlan)
        $physicalDep = $assets*$physicalDepRatio
        $da = $amort+$physicalDep
        $ebit = $sales-$wages-$inputs-$factory-$corporate-$sbc-$da
        if (!$Hold -and $period -ge 5 -and $period -le 9) {
            $directSaving = $avoidedDirect+$lostSales*([decimal]$spec.GnaVariable+0.006d+$sbcRatio+$negotiatedCost)
            $uncycledProfit = $ebit+$lostSales-$directSaving+$sales*$idle[$k]
            $cycleDelta += $uncycledProfit/$opportunity-$ebit/$sales
        }
        if (!$Hold -and $period -eq 10) {
            $steadyIdle = $sales*$cycleDelta/5d
            $factory += $steadyIdle
            $ebit -= $steadyIdle
        }
        $receivables = $sales*[decimal]$spec.Receivables
        $unbilled = $sales*[decimal]$spec.ContractAssets[$k]
        $stock = $sales*[decimal]$spec.Inventory
        $prepaid = $sales*0.025d
        $payables = $sales*0.080d
        $payroll = $sales*0.025d
        $billings = $sales*[decimal]$spec.ContractLiabilities
        $currentOther = $sales*0.013d
        $wcNext = $receivables+$unbilled+$stock+$prepaid-$payables-$payroll-$billings-$currentOther
        $cashNext = $reserve+[math]::Max(0d,$sales-$fyGuide)*0.035d
        $physicalSpend = $sales*([decimal]$spec.Capex[$k]+$capacityCapexAdjustment)
        if ($Hold -and $period -gt 5) {
            $before = $schedule[4]
            $fixedWc = $sales*$before.WC/$before.Sales
            $unbilled += $fixedWc-$wcNext
            $wcNext = $fixedWc
            $physicalSpend = $sales*$before.Capex/$before.Sales
            $da = $sales*$before.DA/$before.Sales
            $physicalDep = $da-$amort
            $fixedEbit = $sales*$before.EBIT/$before.Sales
            $factory = $sales-$wages-$inputs-$corporate-$sbc-$da-$fixedEbit
            $ebit = $fixedEbit
        }
        if (!$Hold -and $period -ge 8) {
            $weight = ($period-7d)/3d
            $nextWc = ($wcNext+$cashNext)*$g/(1d+$g)
            $capacityR = $preTerminalCapacityR
            if ($Id -eq 'B' -and $Findings -ge 2 -and $period -eq 10) { $capacityR = $r }
            $required = $g/$capacityR*$ebit*(1d-$normalTax)
            $physicalSpend += $weight*($da+$required-$nextWc-$physicalSpend)
        }
        $interestRate = 0.065d+([decimal]$spec.EndCoupon-0.065d)*[math]::Min(1d,$k*1.8d/9d)
        if ($period -ge 6) { $interestRate += 0.001d }
        $interest = $interestRate*$debt
        $goodwillTax = 0d
        if ($Findings -ge 4) { $goodwillTax = Get-GoodwillDeduction $endDate.AddYears(-1) $endDate }
        $taxInfo = Get-Taxes $ebit $da $interest $taxAsset $goodwillTax
        $taxMovement = $taxInfo.Carry-$taxAsset
        $taxAsset = $taxInfo.Carry
        $netIncome = $ebit-$interest-$taxInfo.Tax
        $wcInvestment = ($wcNext+$cashNext)-($wc+$cash)
        $investment = $physicalSpend+$wcInvestment-$da
        $borrow = [math]::Max(-$debt,$loanFraction*$investment)
        $debt += $borrow
        $assets += $physicalSpend-$physicalDep
        $intangibles -= $amort
        $flow = $netIncome-$investment+$borrow
        $equity += $netIncome+$taxMovement-$flow
        $invested = $wcNext+$cashNext+$assets+$intangibles+$goodwill+$netOther+$taxAsset-$baseInterestAsset
        $balance = $invested-$debt-$equity
        if ([math]::Abs($balance) -gt 0.000000001d) { throw "$Id P$period balance-sheet mismatch: $balance" }
        $present = $flow*(Get-Discount $Discount $period)
        $pv += $present
        $schedule.Add([pscustomobject][ordered]@{
            Id=$Id;Period=$period;Date=$endDate.ToString('yyyy-MM-dd');Strategic=$sector[0];Tactical=$sector[1];Space=$sector[2];Maritime=$sector[3]
            Sales=$sales;Labor=$wages;Materials=$inputs;Plant=$factory;Corporate=$corporate;SBC=$sbc;DA=$da;Amort=$amort;EBIT=$ebit;Interest=$interest;Tax=$taxInfo.Tax;NI=$netIncome;GoodwillTaxDeduction=$goodwillTax
            Capex=$physicalSpend;WCInvestment=$wcInvestment;NetBorrowing=$borrow;OwnerCF=$flow;PV=$present
            Cash=$cashNext;AR=$receivables;ContractAssets=$unbilled;Inventory=$stock;Prepaid=$prepaid;AP=$payables;Payroll=$payroll;ContractLiabilities=$billings;OtherCurrent=$currentOther
            WC=$wcNext;PPE=$assets;Intangible=$intangibles;TaxAsset=$taxAsset;NetOperating=$invested;Debt=$debt;Equity=$equity;Balance=$balance
        })
        $wc = $wcNext
        $cash = $cashNext
        $oldOpportunity = $opportunity
    }

    $final = $schedule[9]
    $sales11 = $final.Sales*(1d+$g)
    $ebit11 = $final.EBIT*(1d+$g)
    $da11 = $final.DA*(1d+$g)
    $terminalInterest = $debt*([decimal]$spec.EndCoupon+0.001d)
    $steadyTax = Get-Taxes $ebit11 $da11 $terminalInterest 0d
    $net11 = $ebit11-$terminalInterest-$steadyTax.Tax
    $nopat11 = $ebit11*(1d-$normalTax)
    $invest11 = $g*$nopat11/$terminalR
    $newDebt11 = $loanFraction*$invest11
    $flow11 = $net11-$invest11+$newDebt11
    $terminalValue = $flow11/($Discount-$g)
    $discount10 = Get-Discount $Discount 10
    $terminalPv = $terminalValue*$discount10

    # Keep the prescribed Gordon formula and value any usable finite tax shield separately.
    $carryValue = 0d
    $goodwillValue = 0d
    if ($Findings -ge 3) {
        $left = $taxAsset
        for ($year=11; $year -le 20; $year++) {
            $factor = 1d/(Get-Discount $g ($year-11))
            $deduction = 0d
            if ($Findings -ge 4) { $deduction = Get-GoodwillDeduction ($asOf.AddYears($year-1)) ($asOf.AddYears($year)) }
            $withoutRelief = Get-Taxes ($ebit11*$factor) ($da11*$factor) ($terminalInterest*$factor) 0d
            $taxEffect = Get-Taxes ($ebit11*$factor) ($da11*$factor) ($terminalInterest*$factor) $left $deduction
            $yearDiscount = Get-Discount $Discount $year
            $carryValue += $taxEffect.Relief*$yearDiscount
            $goodwillValue += ($withoutRelief.Tax-$taxEffect.Tax-$taxEffect.Relief)*$yearDiscount
            $left -= $taxEffect.Relief
        }
    }
    $raw = ($pv+$terminalPv+$carryValue+$goodwillValue+$openingExcess)/$shares
    $terminalWc = ($final.WC+$final.Cash)*$g
    $terminalCapex = $invest11+$da11-$terminalWc
    if (!$Hold -and $Discount -eq $r -and [math]::Abs($final.Capex/$final.Sales-$terminalCapex/$sales11) -gt 0.000000001d) {
        throw "$Id terminal capex ratio changed unexpectedly"
    }
    [pscustomobject][ordered]@{
        Id=$Id;Name=$spec.Name;P=$probability;Value=[math]::Max(0d,$raw);Raw=$raw;Rows=$schedule
        ExplicitPV=$pv;TerminalPV=$terminalPv;BalanceTaxPV=$carryValue;GoodwillTaxPV=$goodwillValue;OpeningExcess=$openingExcess;TerminalValue=$terminalValue;R=$terminalR
        Sales11=$sales11;EBIT11=$ebit11;DA11=$da11;Interest11=$terminalInterest;Tax11=$steadyTax.Tax;NI11=$net11;NOPAT11=$nopat11
        Investment11=$invest11;Capex11=$terminalCapex;WC11=$terminalWc;DebtIncrease11=$newDebt11;CF11=$flow11
    }
}

$known = 100d*(Get-Discount 0.10d 2)
if ([decimal]::Round($known,4) -ne 82.6446d) { throw 'Basic discount check failed' }
if ($capital -ne ($filedNetPlant+$filedIntangible+$goodwill+$netOther+$startingWc+$reserve)) { throw 'Filed capital did not balance' }
if ($q4Historic -ne ($q4Sales[0]+$q4Sales[1]+$q4Sales[2]+$q4Sales[3])) { throw 'Q4 revenue components did not add up' }
Write-Output ('Rate {0:P4}, L {1:P8}, shares {2:F6}, December cash/excess {3:F6}/{4:F6}, Q4 revenue {5:F3} and above Q3 by {6:P2}' -f $r,$leverage,$shares,$decemberCash,$excess,$q4Historic,($q4Historic/$lastFiledQuarterSales-1d))
$stages = 'Published','Amortization','Moat','Carryforward','Goodwill','Final'
$caseResults = @{}
for ($stage=0; $stage -lt $stages.Count; $stage++) {
    $cases = foreach ($id in $ids) { Measure-Case $id $r $stage $false $false }
    $caseResults[$stages[$stage]] = @($cases)
    $p = 0d
    $w = 0d
    foreach ($case in $cases) { $p += $case.P; $w += $case.P*$case.Value }
    if ($p -ne 1d) { throw 'Probabilities fail to sum to 1' }
    Write-Output ('{0} weighted value {1:F10}' -f $stages[$stage],$w)
    foreach ($case in $cases) { Write-Output ('{0} {1:F10} raw {2:F10}, carry PV {3:F6}' -f $case.Id,$case.Value,$case.Raw,$case.BalanceTaxPV) }
}
$sensitivities = foreach ($id in $ids) {
    $minus = Measure-Case $id ($r-0.01d) 5 $false $false
    $plus = Measure-Case $id ($r+0.01d) 5 $false $false
    $noDebt = Measure-Case $id $r 5 $false $true
    $hold = Measure-Case $id $r 5 $true $false
    [pscustomobject][ordered]@{Id=$id;Minus=$minus.Value;Plus=$plus.Value;NoNewDebt=$noDebt.Value;PreFade=$hold.Value}
}
foreach ($scenario in $caseResults.Final) {
    if ($scenario.Id -eq 'D') { continue }
    $p5 = $scenario.Rows[4]
    $p10 = $scenario.Rows[9]
    $size5 = $p5.Sales / $bookP5[$scenario.Id] - 1d
    $size10 = $p10.Sales / $bookP10[$scenario.Id] - 1d
    if ([math]::Abs($size5) -gt 0.25d -or [math]::Abs($size10) -gt 0.25d) { throw 'A size difference requires resolution' }
    if ([math]::Abs($scenario.Investment11-$g/$scenario.R*$scenario.NOPAT11) -gt 0.000000001d) { throw 'Terminal reinvestment mismatch' }
    $p1 = $scenario.Rows[0]
    $p2 = $scenario.Rows[1]
    $incrementalMargin = ($p5.EBIT-$p1.EBIT)/($p5.Sales-$p1.Sales)
    Write-Output ('{0} P1 sales/NI {1:F4}/{2:F4}, P2 {3:F4}/{4:F4}, P1-P5 incremental EBIT {5:P2}, P5/P10 sales offset {6:P2}/{7:P2}, P10 interest cover {8:F2}, P10 carry {9:F4}' -f $scenario.Id,$p1.Sales,$p1.NI,$p2.Sales,$p2.NI,$incrementalMargin,$size5,$size10,($p10.EBIT/$p10.Interest),$p10.TaxAsset)
}
$sensitivities | Format-Table -AutoSize | Out-String | Write-Output

if ($WriteFiles) {
    # Compare after reconstruction. The previous schedules are used solely as verification targets.
    $published = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-Final-schedules.csv')
    $mapping = @{Revenue='Sales';DA='DA';EBIT='EBIT';Interest='Interest';Tax='Tax';NetIncome='NI';Capex='Capex';WCInvestment='WCInvestment';NetBorrowing='NetBorrowing';OwnerCF='OwnerCF';PV='PV';Capital='NetOperating';CloseDebt='Debt';CommonEquity='Equity'}
    $count = 0
    foreach ($outcome in $caseResults.Published) {
        if ($outcome.Id -eq 'D') { continue }
        foreach ($row in $outcome.Rows) {
            $target = $published | Where-Object { $_.ID -eq $row.Id -and [int]$_.Period -eq $row.Period }
            foreach ($column in $mapping.Keys) {
                $difference = [decimal]$row.($mapping[$column])-[decimal]$target.$column
                if ([math]::Abs($difference) -gt 0.000000001d) { throw "Independent reproduction drift in $($row.Id) P$($row.Period) $column" }
                $count++
            }
        }
    }
    Write-Output "Published calculation rebuilt and verified in $count independently derived schedule cells."
    $rows = foreach ($outcome in $caseResults.Final) { if ($outcome.Id -ne 'D') { $outcome.Rows } }
    $rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-schedules.csv') -NoTypeInformation -Encoding UTF8
    $checks = foreach ($stage in $stages) {
        foreach ($card in $caseResults[$stage]) {
            $flat = $card | Select-Object * -ExcludeProperty Rows
            $flat | Add-Member -NotePropertyName Stage -NotePropertyValue $stage -PassThru
        }
    }
    $checks | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuation-checks.json') -Encoding UTF8
    $sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation -Encoding UTF8
}
