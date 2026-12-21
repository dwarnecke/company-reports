param([ValidateSet('Preliminary','Final')] [string]$Stage = 'Final', [switch]$Brief)
$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-16'
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$r = $treasury + $erp
$shares = [decimal]0.385                      # billions
$fy26Revenue = [decimal]26.642
$balance = @{ Cash = 5.947; Accounts = 2.381; Prepaid = 1.657; PPE = 1.862; ROU = .337; Goodwill = 14.273; Intangibles = .954; DTA = 1.839; OtherAssets = 1.751; Payables = .518; Accruals = 3.098; Debt = 6.092; DeferredCurrent = 7.350; TaxesCurrent = .053; LeaseCurrent = .092; DeferredLong = .102; TaxesLong = .597; LeaseLong = .359; OtherLiabilities = .579; Equity = 12.161 }
$openingCommission = [decimal]0.721
$currentCommission = [decimal]0.257
$fixedAccruedTax = [decimal]0.053
$preValuation = @{ Days = 19; Q4Days = 91; CFO = 2.802; Capex = .050; Repurchases = 2.024; Settlement = .106 }
$historical = @(
    @{Year=2024; Equity=14.105; Debt=5.629; Cash=7.886; EBIT=7.804},
    @{Year=2025; Equity=11.623; Debt=6.210; Cash=6.595; EBIT=8.706},
    @{Year=2026; Equity=12.161; Debt=6.092; Cash=5.947; EBIT=9.681}
)
$fy27Q1 = [decimal]7.325
$fy27Days = 371
$fy27Q1Days = 98
$fy28Q1Days = 91
$licenseMixOther = [decimal]0.43
$baseSeatShare = @([decimal]0.90,[decimal]0.86,[decimal]0.88)
$baseUnitPrices = @([decimal]450,[decimal]170,[decimal]280000)
$baseUsagePrice = @([decimal]10,[decimal]3,[decimal]0.10)
$unitRetention = @(
    @{ A=@(.91,.95,.92); B=@(.93,.96,.94); C=@(.84,.93,.88) }
)[0]
$historicalCostShare = @([decimal]0.066,[decimal]0.032,[decimal]0.195,[decimal]0.61)
$existingAmort = @(.180,.185,.172,.142,.108,.078,.059,.030,0,0)
$scenario = [ordered]@{
 A = @{
    Probability=.50; Name='Professional Workflow Retention'; Years=10; Guide=@(11.89,8.09,7.08,.94); NextQ=7.23; Size=@(35,48); Prefade=7; R=.17
    Seat2=@(.022,.045,.060); Seat10=@(.013,.030,.038); Seat20=@(.01,.013,.014)
    Price2=@(.016,.024,.022); Price10=@(.018,.014,.014); Price20=@(.015,.014,.014)
    Use2=@(.12,.15,.20); Use10=@(.069,.071,.072); Use20=@(.036,.039,.040)
    RD=@(.178,.190,.177,.175,.175); Sales=@(.258,.261,.253,.247,.247); GA=@(.066,.069,.066,.064,.064)
    Direct=@(.003,.008,.006,.007,.007); Capex=@(.010,.012,.012,.011,.011); Software=@(.003,.005,.005,.004,.004); Billings=.98
 }
 B = @{
    Probability=.25; Name='Adobe Workflow Automation'; Years=20; Guide=@(12.02,8.14,7.16,.92); NextQ=7.40; Size=@(43,70); Prefade=10; R=.20
    Seat2=@(.045,.058,.067); Seat10=@(.031,.038,.045); Seat20=@(.014,.016,.019)
    Price2=@(.022,.021,.023); Price10=@(.018,.017,.016); Price20=@(.013,.013,.013)
    Use2=@(.49,.23,.37); Use10=@(.177,.117,.167); Use20=@(.041,.041,.048)
    RD=@(.182,.210,.203,.183,.176); Sales=@(.254,.270,.257,.236,.230); GA=@(.066,.067,.062,.060,.060)
    Direct=@(.004,.015,.014,.013,.012); Capex=@(.011,.017,.019,.016,.014); Software=@(.004,.009,.010,.007,.006); Billings=.90
 }
 C = @{
    Probability=.25; Name='External Workflow Substitution'; Years=10; Guide=@(11.39,7.94,6.91,.82); NextQ=6.89; Size=@(25,29); Prefade=7; R=0
    Seat2=@(-.060,.031,.025); Seat10=@(-.020,.027,.032); Seat20=@(.00,.015,.017)
    Price2=@(-.019,.010,.011); Price10=@(.002,.014,.010); Price20=@(.005,.011,.012)
    Use2=@(-.07,.087,.10); Use10=@(.048,.058,.066); Use20=@(.033,.036,.039)
    RD=@(.181,.210,.198,.187,.187); Sales=@(.265,.310,.290,.276,.276); GA=@(.072,.080,.077,.072,.072)
    Direct=@(.007,.020,.017,.015,.015); Capex=@(.010,.011,.010,.009,.009); Software=@(.003,.004,.003,.003,.003); Billings=.85
 }
}

# Each row is a single rerun variable, with final values changed only after review.
$assumptions = [ordered]@{
    Growth=@(.0325,.025,.040); RetentionAB=@(0,-.022,.014); RetentionC=@(0,-.040,.021)
    WorkflowB=@(1,.68,1.30); Document=@(0,-.024,.022); CXO=@(0,-.020,.018)
    SalesEfficiency=@(0,-.025,.039); ProductEfficiency=@(0,-.022,.022); Inference=@(.34,.22,.54)
    CashTax=@(.211,.190,.245); MoatReturn=@(0,-.04,.06); Refinance=@(.054,.047,.066)
    Billing=@(1,.88,1.06); CapexScale=@(1,.70,1.60); SoftwareScale=@(1,.50,1.70)
    CommissionScale=@(1,.75,1.35); CoreCash=@(1,.65,1.45); CashStub=@(1,0,1.6)
    Shock=@(.08,.045,.12); FY27=@(0,-.32,.28); Shares=@(.385,.382,.389)
}

function New-Inputs([string]$version) {
    $inputs = @{}
    foreach ($key in $assumptions.Keys) { $inputs[$key] = [decimal]$assumptions[$key][0] }
    if ($version -eq 'Final') { $inputs.ProductEfficiency = [decimal]-0.004 }
    return $inputs
}

function Interpolate($knots, $values, [int]$year) {
    for ($j=1; $j -lt $knots.Count; $j++) {
        if ($year -le $knots[$j]) {
            return [decimal]$values[$j-1] + ([decimal]$values[$j]-[decimal]$values[$j-1]) * ([decimal]($year-$knots[$j-1])/($knots[$j]-$knots[$j-1]))
        }
    }
    return [decimal]$values[-1]
}

function Sum-Amounts($amounts) {
    [decimal]$sum = 0
    foreach ($amount in $amounts) { $sum += [decimal]$amount }
    return $sum
}

function Opening-Balances($inputs) {
    $stub = ([decimal]$preValuation.CFO - [decimal]$preValuation.Capex - [decimal]$preValuation.Repurchases - [decimal]$preValuation.Settlement) * ([decimal]$preValuation.Days / $preValuation.Q4Days) * $inputs.CashStub
    $excessAtBalance = [decimal]$balance.Cash - $inputs.CoreCash
    $invested = [decimal]$balance.Equity + [decimal]$balance.Debt - $excessAtBalance
    $excludedAssets = $excessAtBalance + $stub
    return @{ Invested=$invested; L=([decimal]$balance.Debt/$invested); Excess=$excludedAssets; Stub=$stub }
}

function Invoke-Outcome([string]$id, $inputs, [decimal]$rate, [switch]$NoNewDebt, [switch]$Freeze) {
    $s = $scenario[$id]
    $initial = Opening-Balances $inputs
    $L = $initial.L
    if ($NoNewDebt) { $L = [decimal]0 }
    $g = $inputs.Growth
    $baseR = [decimal]$s.R
    if ($baseR -eq 0) { $terminalR = $rate } else { $terminalR = $baseR + $inputs.MoatReturn }
    $priorRevenue = $fy26Revenue
    $debt = [decimal]$balance.Debt
    $equity = $initial.Invested - $debt
    $ppe = [decimal]$balance.PPE
    $legacy = [decimal]$balance.Intangibles
    $software = [decimal]0
    $commission = $openingCommission
    $dta = [decimal]$balance.DTA
    $fixedOtherAssets = [decimal]$balance.ROU + [decimal]$balance.Goodwill + [decimal]$balance.OtherAssets - ($openingCommission - $currentCommission)
    $fixedOtherLiabilities = Sum-Amounts @($balance.LeaseCurrent,$balance.LeaseLong,$balance.TaxesLong,$balance.OtherLiabilities)
    $openingNonCommPrepaid = [decimal]$balance.Prepaid - $currentCommission
    $openingDeferred = [decimal]$balance.DeferredCurrent + [decimal]$balance.DeferredLong
    $priorWC = [decimal]$balance.Accounts + $openingNonCommPrepaid - [decimal]$balance.Payables - [decimal]$balance.Accruals - $openingDeferred - $fixedAccruedTax
    $revenue = [decimal[]]@(0,0,0,0)
    $seats = [decimal[]]@(0,0,0)
    $seatPrices = [decimal[]]$baseUnitPrices.Clone()
    $unitPrices = [decimal[]]$baseUsagePrice.Clone()
    $usage = [decimal[]]@(0,0,0)
    $qualifiedUnits = [decimal[]]@(0,0,0)
    $balances = [System.Collections.Generic.List[object]]::new()
    $rows = [System.Collections.Generic.List[object]]::new()
    $factor = [decimal]1
    $sumPV = [decimal]0
    $prefade = $null
    $last = $null
    $yearEnd = ([datetime]'2026-11-27').AddDays($fy27Days)
    $nextDays = ($valuationDate.AddYears(1) - $yearEnd).Days
    $dropQ1 = $fy27Q1 * ([decimal]$preValuation.Days / $fy27Q1Days)
    $addNext = [decimal]$s.NextQ * ([decimal]$nextDays / $fy28Q1Days)
    $coreCash = $inputs.CoreCash
    $openingAssets = $coreCash + [decimal]$balance.Accounts + $openingNonCommPrepaid + $commission + $ppe + $legacy + $dta + $fixedOtherAssets
    $openingLiabilities = [decimal]$balance.Payables + [decimal]$balance.Accruals + $openingDeferred + $fixedAccruedTax + $fixedOtherLiabilities
    if ([math]::Abs($openingAssets - $openingLiabilities - $debt - $equity) -gt .00000001) { throw 'Opening balance failed' }

    for ($year=1; $year -le $s.Years; $year++) {
        $demand = [decimal]1
        if ($year -eq 4) { $demand -= $inputs.Shock * [decimal]0.375 }
        if ($year -eq 5) { $demand -= $inputs.Shock }
        if ($year -eq 6) { $demand -= $inputs.Shock * [decimal]0.3125 }
        for ($i=0; $i -lt 3; $i++) {
            if ($year -eq 1) {
                $annualMix = [decimal]$s.Guide[$i] / (Sum-Amounts $s.Guide)
                $revenue[$i] = [decimal]$s.Guide[$i] + ($addNext-$dropQ1+$inputs.FY27)*$annualMix
                $seats[$i] = $revenue[$i] * $baseSeatShare[$i] / $seatPrices[$i] * 1000
                $usage[$i] = $revenue[$i] * (1-$baseSeatShare[$i]) / $unitPrices[$i] * 1000
            } else {
                $seatGrowth = Interpolate @(2,10,20) @($s.Seat2[$i],$s.Seat10[$i],$s.Seat20[$i]) $year
                $seatPrice = Interpolate @(2,10,20) @($s.Price2[$i],$s.Price10[$i],$s.Price20[$i]) $year
                $useGrowth = Interpolate @(2,10,20) @($s.Use2[$i],$s.Use10[$i],$s.Use20[$i]) $year
                $cohortAdjustment = $inputs.CXO
                if ($i -eq 1) { $cohortAdjustment = $inputs.Document }
                if ($i -eq 0) {
                    if ($id -eq 'C') { $cohortAdjustment = $inputs.RetentionC } else { $cohortAdjustment = $inputs.RetentionAB }
                }
                $fade = [decimal]1
                if ($year -gt ($s.Years-4)) { $fade = [decimal]1 - [decimal]0.125 * ($year-($s.Years-4)) }
                $retained = [decimal]$unitRetention[$id][$i] + $cohortAdjustment * $fade
                $added = 1 - [decimal]$unitRetention[$id][$i] + $seatGrowth
                $seats[$i] *= ($retained + $added)
                $seatPrices[$i] *= (1 + $seatPrice)
                $usageRate = $useGrowth
                if ($id -eq 'B') { $usageRate *= ($inputs.WorkflowB-1)*$fade + 1 }
                $priceChange = [decimal]-0.012
                $usage[$i] *= (1 + $usageRate - $priceChange)
                $unitPrices[$i] *= (1 + $priceChange)
                $revenue[$i] = ($seats[$i]*$seatPrices[$i] + $usage[$i]*$unitPrices[$i]) * $demand / 1000
            }
            $qualifiedUnits[$i] = $usage[$i]*$unitPrices[$i]*$demand/1000
        }
        $annualMix = [decimal]$s.Guide[3] / (Sum-Amounts $s.Guide)
        $other = [decimal]$s.Guide[3] + ($addNext-$dropQ1+$inputs.FY27)*$annualMix
        $other = $other * ($licenseMixOther * (1-[decimal]0.025*($year-1)) + (1-$licenseMixOther)*(1+[decimal]0.037*($year-1))) * $demand
        $revenue[3] = $other
        $sales = Sum-Amounts $revenue
        $mix = $sales / $fy26Revenue
        $operatingCash = $inputs.CoreCash * $mix
        $accounts = [decimal]$balance.Accounts * $mix
        $prepaid = $openingNonCommPrepaid * $mix
        $payables = [decimal]$balance.Payables * $mix
        $accruals = [decimal]$balance.Accruals * $mix
        $defScale = (Interpolate @(1,4,10,20) @(1,.99,$s.Billings,$s.Billings) $year) * (1-(1-$inputs.Billing)*[decimal]$year/($year+3))
        $deferred = $openingDeferred * $mix * $defScale
        $newWC = $accounts+$prepaid-$payables-$accruals-$deferred-$fixedAccruedTax
        $commissionAdd = [decimal]0.29 * ([decimal]0.68*$revenue[2]/[decimal]6.39 + [decimal]0.32*$revenue[0]/[decimal]11.89) * $inputs.CommissionScale
        $commissionAmort = $commission * [decimal]0.38 + $commissionAdd * [decimal]0.04
        $ppeDep = $ppe * [decimal]0.132
        $legacyAmort = [decimal]0
        if ($year -le $existingAmort.Count) { $legacyAmort = [decimal]$existingAmort[$year-1] }
        $softwareAdd = $sales * (Interpolate @(1,5,10,15,20) $s.Software $year) * $inputs.SoftwareScale
        $softwareAmort = $software*[decimal]0.22 + $softwareAdd*[decimal]0.07
        $capex = $sales * (Interpolate @(1,5,10,15,20) $s.Capex $year) * $inputs.CapexScale
        $da = $ppeDep+$legacyAmort+$softwareAmort+$commissionAmort
        $directBase = [decimal]0
        for ($i=0; $i -lt 4; $i++) { $directBase += $revenue[$i] * $historicalCostShare[$i] }
        $incrementalUsage = (Sum-Amounts $qualifiedUnits) - [decimal]2.95*$mix
        if ($incrementalUsage -lt 0) { $incrementalUsage = [decimal]0 }
        $inference = (Interpolate @(1,5,10,15,20) $s.Direct $year)*$sales + $inputs.Inference*$incrementalUsage*[decimal]0.52
        $rd = ((Interpolate @(1,5,10,15,20) $s.RD $year)-$inputs.ProductEfficiency*[decimal]($year-1)/($s.Years-1))*$sales
        $sell = ((Interpolate @(1,5,10,15,20) $s.Sales $year)-$inputs.SalesEfficiency*[decimal]($year-1)/($s.Years-1))*$sales
        $ga = (Interpolate @(1,5,10,15,20) $s.GA $year)*$sales
        $cycleOverhead = ($sales/$demand-$sales) * [decimal]0.29
        $ebit = $sales-$directBase-$inference-$rd-$sell-$ga-$cycleOverhead-$da
        if ($Freeze -and $year -gt $s.Prefade) {
            $newWC = $prefade.WC * $sales
            $deferred = $accounts+$prepaid-$payables-$accruals-$fixedAccruedTax-$newWC
            $capex = $prefade.Capex * $sales
            $oldDA = $da
            $da = $prefade.DA * $sales
            # Adjust the asset pools proportionately to carry the frozen depreciation through the balance sheet.
            $ppeDep *= $da/$oldDA
            $legacyAmort *= $da/$oldDA
            if ($legacyAmort -gt $legacy) { $legacyAmort = $legacy }
            $commissionAmort *= $da/$oldDA
            $softwareAmort = $da-$ppeDep-$legacyAmort-$commissionAmort
            $ebit = $prefade.Margin * $sales
        }
        $interestRate = Interpolate @(1,5) @(.043,$inputs.Refinance) $year
        $interest = $debt*$interestRate
        $pretax = $ebit-$interest
        $taxRate = Interpolate @(1,5) @(.205,$inputs.CashTax) $year
        $tax = $pretax*$taxRate
        $income = $pretax-$tax
        $carryUse = Interpolate @(1,2,3,4,5) @(.065,.055,.045,.025,0) $year
        $cashTax = $tax-$carryUse
        $wcFlow = $newWC-$priorWC+$operatingCash-$coreCash
        $otherInvestment = $softwareAdd+$commissionAdd-$carryUse
        $netInvest = $capex-$da+$wcFlow+$otherInvestment
        $borrow = $L*$netInvest
        if ($debt+$borrow -lt 0) { $borrow = -$debt }
        $owner = $income-$netInvest+$borrow
        $factor /= (1+$rate)
        $pv = $owner*$factor
        $sumPV += $pv
        $ppe += $capex-$ppeDep
        $legacy -= $legacyAmort
        $software += $softwareAdd-$softwareAmort
        $commission += $commissionAdd-$commissionAmort
        $dta -= $carryUse
        $debt += $borrow
        $equity += $income-$owner
        $assets = $operatingCash+$accounts+$prepaid+$commission+$ppe+$legacy+$software+$dta+$fixedOtherAssets
        $opLiabilities = $payables+$accruals+$deferred+$fixedAccruedTax+$fixedOtherLiabilities
        $balanceError = $assets-$opLiabilities-$debt-$equity
        if ([math]::Abs($balanceError) -gt .00000001) { throw "Balance failed $id/$year/$balanceError" }
        if ($year -eq $s.Prefade) { $prefade = @{ WC=($newWC/$sales); Capex=($capex/$sales); DA=($da/$sales); Margin=($ebit/$sales) } }
        $row = [pscustomobject][ordered]@{ ID=$id; Year=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Creative=$revenue[0]; Productivity=$revenue[1]; CXO=$revenue[2]; Other=$revenue[3]; Revenue=$sales; Growth=($sales/$priorRevenue-1); BaseDirect=$directBase; Inference=$inference; RD=$rd; Sell=$sell; GA=$ga; CycleExpense=$cycleOverhead; DA=$da; EBIT=$ebit; Margin=($ebit/$sales); Interest=$interest; Tax=$tax; CashTax=$cashTax; NetIncome=$income; Capex=$capex; WCI=$wcFlow; OtherInvestment=$otherInvestment; NetInvestment=$netInvest; Borrowing=$borrow; Owner=$owner; Factor=$factor; PV=$pv; CreativeSeats=($seats[0]*$demand); CreativeARPU=$seatPrices[0]; CreativeUsage=$qualifiedUnits[0]; DocSeats=($seats[1]*$demand); DocARPU=$seatPrices[1]; DocUsage=$qualifiedUnits[1]; CXOAccounts=($seats[2]*$demand); CXOACV=$seatPrices[2]; CXOUsage=$qualifiedUnits[2] }
        $rows.Add($row)
        $balances.Add([pscustomobject][ordered]@{ ID=$id; Year=$year; Cash=$operatingCash; AR=$accounts; Prepaid=$prepaid; Commission=$commission; PPE=$ppe; Intangibles=($legacy+$software); OtherAssets=($dta+$fixedOtherAssets); OAssets=$assets; Payables=$payables; Accruals=$accruals; Deferred=$deferred; OtherOL=($fixedAccruedTax+$fixedOtherLiabilities); OLiabilities=$opLiabilities; Debt=$debt; Equity=$equity; Check=$balanceError })
        $priorRevenue = $sales
        $priorWC = $newWC
        $coreCash = $operatingCash
        $last = $row
    }
    $terminalRevenue = $last.Revenue*(1+$g)
    $terminalEBIT = $terminalRevenue*$last.Margin
    $terminalInterest = $debt*$inputs.Refinance
    $terminalNOPAT = $terminalEBIT*(1-$inputs.CashTax)
    $terminalIncome = ($terminalEBIT-$terminalInterest)*(1-$inputs.CashTax)
    $terminalInvestment = $g/$terminalR*$terminalNOPAT
    $terminalBorrow = $L*$terminalInvestment
    $terminalOwner = $terminalIncome-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalOwner/($rate-$g)
    $pvTerminal = $terminalValue*$factor
    $raw = ($sumPV+$pvTerminal+$initial.Excess)/$inputs.Shares
    $value = $raw
    if ($value -lt 0) { $value = [decimal]0 }
    return [pscustomobject][ordered]@{ ID=$id; Value=$value; Unfloored=$raw; Weight=[decimal]$s.Probability; PVExplicit=$sumPV; PVTerminal=$pvTerminal; TerminalValue=$terminalValue; Excess=$initial.Excess; R=$terminalR; g=$g; ReinvestmentRate=($g/$terminalR); TermRevenue=$terminalRevenue; TermEBIT=$terminalEBIT; TermNOPAT=$terminalNOPAT; TermNI=$terminalIncome; TermInterest=$terminalInterest; TermInvestment=$terminalInvestment; TermBorrow=$terminalBorrow; TermOwner=$terminalOwner; Rows=$rows; Balances=$balances; Prefade=$prefade }
}

function Get-Run($inputs, [decimal]$discount, [switch]$NoNewDebt, [switch]$Freeze) {
    $results = foreach ($case in $scenario.Keys) { Invoke-Outcome $case $inputs $discount -NoNewDebt:$NoNewDebt -Freeze:$Freeze }
    $weighted = Sum-Amounts ($results | ForEach-Object { $_.Weight*$_.Value })
    return @{ Cases=$results; Weighted=$weighted }
}

$check = [decimal]121 / ((1+[decimal]0.1)*(1+[decimal]0.1))
if ($check -ne 100) { throw 'Present value check failed' }
if ((Sum-Amounts ($scenario.Values | ForEach-Object { $_.Probability })) -ne 1) { throw 'Probabilities do not sum to one' }
$inputs = New-Inputs $Stage
$base = Get-Run $inputs $r
$minus = Get-Run $inputs ($r-.01)
$plus = Get-Run $inputs ($r+.01)
$noDebt = Get-Run $inputs $r -NoNewDebt
$frozen = Get-Run $inputs $r -Freeze
$open = Opening-Balances $inputs
'Decimal check: 121/(1.10*1.10)=100'
'{0}: r={1:P2} g={2:P2} shares={3:F3}bn cash stub={4:F4} excess={5:F4} L={6:P6} IC={7:F3}' -f $Stage,$r,$inputs.Growth,$inputs.Shares,$open.Stub,$open.Excess,$open.L,$open.Invested
$historical | ForEach-Object { $_.IC = [decimal]$_.Equity+[decimal]$_.Debt-([decimal]$_.Cash-$inputs.CoreCash) }
for ($j=1; $j -lt $historical.Count; $j++) {
    $sample = $historical[$j]
    $avg = ($sample.IC+$historical[$j-1].IC)/2
    '{0} opening/closing average operating capital {1:F3}, normalized ROIC {2:P2}' -f $sample.Year,$avg,([decimal]$sample.EBIT*(1-$inputs.CashTax)/$avg)
}
for ($j=0; $j -lt $base.Cases.Count; $j++) {
    $c=$base.Cases[$j]
    '{0} Base {1:F4}, explicit PV {2:F4}, terminal PV {3:F4}, revenue P1/P5/P10/last {4:F3}/{5:F3}/{6:F3}/{7:F3}, margin {8:P2}, growth {9:P2}, R {10:P2}, low rate {11:F2}, high rate {12:F2}, no borrowing {13:F2}, freeze {14:F2}' -f $c.ID,$c.Value,$c.PVExplicit,$c.PVTerminal,$c.Rows[0].Revenue,$c.Rows[4].Revenue,$c.Rows[9].Revenue,$c.Rows[-1].Revenue,$c.Rows[-1].Margin,$c.Rows[-1].Growth,$c.R,$minus.Cases[$j].Value,$plus.Cases[$j].Value,$noDebt.Cases[$j].Value,$frozen.Cases[$j].Value
}
'Weighted: {0:F5} | low rate {1:F4} | high rate {2:F4} | no new borrowing {3:F4} | frozen {4:F4}' -f $base.Weighted,$minus.Weighted,$plus.Weighted,$noDebt.Weighted,$frozen.Weighted
$ranking = foreach ($key in $assumptions.Keys) {
    $low=$inputs.Clone(); $low[$key]=[decimal]$assumptions[$key][1]
    $high=$inputs.Clone(); $high[$key]=[decimal]$assumptions[$key][2]
    $lowValue=(Get-Run $low $r).Weighted
    $highValue=(Get-Run $high $r).Weighted
    [pscustomobject][ordered]@{ Assumption=$key; Base=$inputs[$key]; Low=$low[$key]; High=$high[$key]; LowValue=$lowValue; HighValue=$highValue; Range=[math]::Abs($highValue-$lowValue) }
}
$ranked = $ranking | Sort-Object Range -Descending
$ranked | Format-Table Assumption,Base,Low,High,@{L='LowValue';E={'{0:F2}' -f $_.LowValue}},@{L='HighValue';E={'{0:F2}' -f $_.HighValue}},@{L='Range';E={'{0:F2}' -f $_.Range}} -AutoSize
if (-not $Brief) {
    $base.Cases | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-forecast-$Stage.csv")
    $base.Cases | ForEach-Object { $_.Balances } | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-balances-$Stage.csv")
    $base.Cases | Select-Object ID,Weight,Value,Unfloored,PVExplicit,PVTerminal,TerminalValue,Excess,R,g,ReinvestmentRate,TermRevenue,TermEBIT,TermNOPAT,TermNI,TermInterest,TermInvestment,TermBorrow,TermOwner | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-valuation-$Stage.csv")
    $ranked | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-uncertainty-$Stage.csv")
    $sensitivities = for ($j=0; $j -lt $base.Cases.Count; $j++) {
        [pscustomobject]@{ ID=$base.Cases[$j].ID; LowR=$minus.Cases[$j].Value; HighR=$plus.Cases[$j].Value; NoNewDebt=$noDebt.Cases[$j].Value; Frozen=$frozen.Cases[$j].Value }
    }
    $sensitivities | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-sensitivities-$Stage.csv")
}



