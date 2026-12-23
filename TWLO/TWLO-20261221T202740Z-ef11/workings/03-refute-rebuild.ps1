param([switch]$WriteTables)

$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [cultureinfo]'en-US'

# Inputs in USD millions. Q3 10-Q (cover, balance sheet, Notes 4/6/8/10–13),
# quarterly exhibits (actuals and midpoint), Treasury and Damodaran.
$year = 2026
$discount = 0.0960
$g = 0.03
$diluted = 154.734032 + 7.367844
$fiscalAnchor = 1406.907 + 1499.089 + 1559.536 + 1600
$liquid = 1061.531 + 1829.940 + (82/92) * (1195 - (914.755 - 60.136) - 127.2 + 37.293/3)
$excess = $liquid - 400 - 100 + 25
$openingBookCapital = 11106.939 - (1061.531+1829.940+225.180+1059.490) + 400 - (1936.346-993.606)
$fractionDebt = 1000 / $openingBookCapital
$fixedNet = 5291.893 + 25.740 - 63.394 - 14.431
$seedSales = @(3950.0,375.0,1394.532,100.0,246.0)
$reportedFeeGuide = 245.0
$reportedQ3RunRate = 4*1559.536
$fyConsensus = @(6070,6776,7509)
$fyConsensusNI = @(1420,555.6,738)
$q4Consensus = @(1604,1769,(7509-1765-1839-1900))
$q4ConsensusNI = @(108.4,146.7,(738-166.6-187.8-201.4))
$openingPlant = 183.870
$openingWorking = 400 + 755.015 + 338.971 - 61.624 - 646.245 - 157.046
$openingOther = 230.008
$purchasedAmort = @(7.851,27.796,21.520,17.353,16.614,5.500,3.452,0,0,0,0)
$openingPurchased = 105.301 - $purchasedAmort[0] * 82/92
$payback = 1 - (0.82 * (0.05 + 0.95*0.21) + 0.18*0.23)

# Read only the existing assumptions. No functions, exported schedules, or values
# from Model are loaded by this script. The expected printed values are a cross-check.
$priorText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$startInputs = $priorText.IndexOf('$cases = [ordered]@{')
$endInputs = $priorText.IndexOf('$rate = [double]')
. ([scriptblock]::Create($priorText.Substring($startInputs,$endInputs-$startInputs)))
$priorPrice = [ordered]@{ A=100.16; B=160.18; C=59.89; D=83.23; E=59.20; F=0.00 }

function At-Year($knots, $p) {
    if ($p -le 7) { return ($knots[0]*(7-$p) + $knots[1]*($p-1))/6 }
    return ($knots[1]*(10-$p) + $knots[2]*($p-7))/3
}

# Pools are modeled available dollars. Cash taxes include the revenue-based floor.
function Tax-Cash($profit, $sales, $pools) {
    $domestic = 0.82 * $profit
    $foreign = $profit - $domestic
    $stateDeduction = 0.0; $federalDeduction = 0.0; $foreignDeduction = 0.0
    $stateCredit = 0.0; $federalCredit = 0.0
    if ($null -ne $pools) {
        $pools.StateLoss *= 0.98; $pools.StateCredit *= 0.97
        $pools.StateLoss -= [Math]::Min($domestic,0)
        $pools.FederalLoss -= [Math]::Min($domestic,0)
        $pools.ForeignLoss -= [Math]::Min($foreign,0)
        $stateDeduction = [Math]::Min($pools.StateLoss,0.65*[Math]::Max($domestic,0))
        $foreignDeduction = [Math]::Min($pools.ForeignLoss,0.50*[Math]::Max($foreign,0))
    }
    $stateGross = 0.05*[Math]::Max($domestic-$stateDeduction,0)
    if ($null -ne $pools) { $stateCredit = [Math]::Min($pools.StateCredit,0.33*$stateGross) }
    $federalBase = [Math]::Max($domestic-($stateGross-$stateCredit),0)
    if ($null -ne $pools) { $federalDeduction = [Math]::Min($pools.FederalLoss,0.80*$federalBase) }
    $federalGross = 0.21*($federalBase-$federalDeduction)
    if ($null -ne $pools) {
        $federalCredit = [Math]::Min($pools.FederalCredit,0.5*$federalGross)
        $pools.FederalLoss -= $federalDeduction; $pools.FederalCredit -= $federalCredit
        $pools.StateLoss -= $stateDeduction; $pools.StateCredit -= $stateCredit
        $pools.ForeignLoss -= $foreignDeduction
    }
    return $stateGross - $stateCredit + $federalGross - $federalCredit + [Math]::Max(0.0035*$sales,0.23*($foreign-$foreignDeduction))
}

function Build-Path($id, $borrowFraction, $peakRow, $seed) {
    $case = $cases[$id]
    $pools = @{FederalLoss=2450.0;StateLoss=2000.0;ForeignLoss=750.0;FederalCredit=160.0;StateCredit=110.0}
    $plant=$openingPlant; $purchased=$openingPurchased
    $oldNet = $openingWorking+$openingOther+$plant+$purchased+$fixedNet
    $totalDebt = 1000.0
    $operatingEquity = $oldNet-$totalDebt
    $oldFace = [double[]]@(500,500)
    $lastSales = $seed.Clone()
    $stub = 10/92
    $salesWeight = $stub*1600/$fiscalAnchor
    $stubDA = 18.4+7.851
    $stubGP = 0.485*1600+0.55*$stubDA+0.025*155
    $stubEbit = 305-155-7.851-12
    $stubGA = $stubGP-208-183-155-$stubDA-$stubEbit

    for ($p=1; $p -le 10; $p++) {
        $i=$p-1
        $factors = @(
            ((1+$case.Transport[$i]/100)*(1+$case.TransportPrice[$i]/100))
            ((1+$case.Verify[$i]/100)*(1+$case.VerifyPrice[$i]/100))
            ((1+$case.Apps[$i]/100)*(1+$appPriceGrowth))
            ((1+$case.AI[$i]/100)*(1+$aiPriceChange))
            ((1+$case.Transport[$i]/100-$case.FeeLeakage)*(1+$inflationInFees))
        )
        $fiscal = for ($j=0; $j -lt 5; $j++) { $lastSales[$j]*$factors[$j] }
        $periodSales = for ($j=0; $j -lt 5; $j++) { $fiscal[$j]*(1-$salesWeight)+$lastSales[$j]*$salesWeight }
        $revenue = ($periodSales | Measure-Object -Sum).Sum
        $lastSales = $fiscal

        $contribution = -$cycleGross[$i]*$revenue/100
        for ($j=0; $j -lt 4; $j++) {
            $knots = @($case.GrossP1[$j],$case.GrossP7[$j],$case.GrossP10[$j])
            $contribution += $periodSales[$j]*(At-Year $knots $p)/100
        }
        $spend = for ($j=0; $j -lt 4; $j++) {
            $knots = @($case.OpexP1[$j],$case.OpexP7[$j],$case.OpexP10[$j])
            $revenue*(At-Year $knots $p)/100
        }
        $special = 0.0
        if ($id -eq 'E') {
            $contribution -= $revenue*$caseEExtraGross[$i]/100
            $spend[2] += $revenue*$caseECompliance[$i]/100
            $special = $caseECashCharges[$i]
        }
        $capex = $revenue*(At-Year $case.Capex $p)/100
        $ownedAmort=0.32*$plant+0.16*$capex
        $oldDays = 365 + [int][DateTime]::IsLeapYear($year+$p-1)
        $newDays = 365 + [int][DateTime]::IsLeapYear($year+$p)
        $priorSlice = 10/$oldDays
        if ($p -eq 1) { $priorSlice = $stub }
        $acqAmort = [Math]::Min($purchased,$priorSlice*$purchasedAmort[$i]+(1-10/$newDays)*$purchasedAmort[$p])
        if ($p -eq 1) {
            $f = 1 - 1600*$stub/$revenue
            $contribution = $contribution*$f + $stubGP*$stub
            $stubSpend = @(208,183,$stubGA,155)
            for ($j=0; $j -lt 4; $j++) { $spend[$j] = $spend[$j]*$f+$stub*$stubSpend[$j] }
            $capex = $capex*$f+20*$stub
            $ownedAmort = $ownedAmort*(1-10/$newDays)+18.4*$stub
        }
        if ($null -ne $peakRow -and $p -ge $peakRow.P) {
            $scale = $revenue/$peakRow.Revenue
            $contribution = $peakRow.Contribution*$scale
            $spend = @($peakRow.Spend | ForEach-Object { $_*$scale })
            $capex = $peakRow.Capex*$scale
            $ownedAmort = $peakRow.DA*$scale-$acqAmort
            $special = $peakRow.Special*$scale
        }
        $directCost = $revenue-$contribution
        $da = $ownedAmort+$acqAmort
        $opex = $spend[0]+$spend[1]+$spend[2]
        $ebit = $contribution-$opex-$spend[3]-$da-$special
        $interest = $oldFace[0]*0.03625+$oldFace[1]*0.03875+($totalDebt-$oldFace[0]-$oldFace[1])*$case.Refi
        $ni = $ebit-$interest-(Tax-Cash ($ebit-$interest) $revenue $pools)

        $stress = 0.0
        if ($p -in @(2,3)) { $stress = $case.CapitalStress }
        $working = (30/365-0.192)*$opex+(30/365+0.109+$stress-0.02-0.09)*$directCost + (755.015/$fiscalAnchor+$stress)*$revenue-0.105*($periodSales[2]+$periodSales[3])
        $other = 0.08*($periodSales[2]+$periodSales[3]) + (0.0365*$case.LongAssetMultiplier+$stress/2)*$directCost
        if ($null -ne $peakRow -and $p -ge $peakRow.P) {
            $working = $peakRow.Working*$scale; $other = $peakRow.Other*$scale
        }
        $plant += $capex-$ownedAmort
        $purchased -= $acqAmort
        $newNet = $working+$other+$plant+$purchased+$fixedNet
        $invest = $newNet-$oldNet
        $oldNet = $newNet
        $newBorrow = [Math]::Max(-$totalDebt,$borrowFraction*$invest)
        if ($p -eq 3) { $oldFace[0] = 0 }
        if ($p -eq 5) { $oldFace[1] = 0 }
        $totalDebt += $newBorrow
        $oldFace[0] = [Math]::Min($totalDebt-$oldFace[1],$oldFace[0])
        if ($oldFace[0] -lt 0) { $oldFace[0]=0; $oldFace[1]=$totalDebt }
        $owner = $ni-$invest+$newBorrow
        $operatingEquity += $ni-$owner
        if ([Math]::Abs($newNet-$totalDebt-$operatingEquity) -gt 0.000001) { throw "Unbalanced year $p in $id" }
        [pscustomobject]@{
            P=$p; Revenue=$revenue; ForecastFiscal=($fiscal | Measure-Object -Sum).Sum; CoreFees=$periodSales[4]
            Contribution=$contribution; Spend=$spend; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; NI=$ni; Special=$special
            Capex=$capex; DA=$da; AcquiredDA=$acqAmort; Working=$working; Other=$other; NetCapital=$newNet; Invest=$invest
            Debt=$totalDebt; Equity=$operatingEquity; Borrow=$newBorrow; Owner=$owner
        }
    }
}

function Read-Value($id, $rows, $r, $borrowFraction) {
    $last = $rows[-1]
    $case = $cases[$id]
    $pvOperating = 0.0
    foreach ($row in $rows) { $pvOperating += $row.Owner/[Math]::Pow(1+$r,$row.P) }
    $sales11 = $last.Revenue*(1+$g)
    $ebit11 = $last.EBIT*(1+$g)
    $nopat11 = $ebit11-(Tax-Cash $ebit11 $sales11 $null)
    $int11 = $last.Debt*$case.Refi
    $ni11 = $ebit11-$int11-(Tax-Cash ($ebit11-$int11) $sales11 $null)
    $invest11 = $g/$r*$nopat11
    $borrow11 = $borrowFraction*$invest11
    $owner11 = $ni11-$invest11+$borrow11
    $tv = $owner11/($r-$g)

    # Diagnostic: compare the requested Gordon convention with a debt schedule that
    # charges contractual opening-debt interest indefinitely. Keep it separate.
    $steadyDebt = $borrow11/$g
    $adjustment = -$payback*$case.Refi*($steadyDebt-$last.Debt)*(1/($r-$g)-1/$r)
    $pvCheck = 0.0; $debtCheck = $last.Debt; $scale = 1.0; $factor = 1+$r
    for ($p=1; $p -le 650; $p++) {
        $cashTax = Tax-Cash ($ebit11*$scale-$debtCheck*$case.Refi) ($sales11*$scale) $null
        $pvCheck += (($ebit11-$invest11+$borrow11)*$scale-$debtCheck*$case.Refi-$cashTax)/$factor
        $debtCheck += $borrow11*$scale
        $factor *= 1+$r; $scale *= 1+$g
    }
    if ([Math]::Abs($pvCheck-$tv-$adjustment) -gt 0.00001) { throw "Terminal debt audit failed: $id" }
    $endDiscount = [Math]::Pow(1+$r,10)
    $value = ($excess+$pvOperating+$tv/$endDiscount)/$diluted
    [pscustomobject]@{
        Value=$value; ContractDebtValue=$value+$adjustment/$endDiscount/$diluted; Explicit=$pvOperating
        TerminalPV=$tv/$endDiscount; Debt10=$last.Debt; Debt11=$last.Debt+$borrow11
        Interest11=$int11; Borrow11=$borrow11; Interest12=($last.Debt+$borrow11)*$case.Refi
        PctDebtGrowth=$borrow11/$last.Debt; TerminalCheckPV=$adjustment/$endDiscount; NI11=$ni11
        Invest11=$invest11; Owner11=$owner11
    }
}

$tables = [ordered]@{}
$newSeed = $seedSales.Clone()
$newSeed[0] += $seedSales[4] - $reportedFeeGuide
$newSeed[4] = $reportedFeeGuide
foreach ($id in $cases.Keys) {
    $original = @(Build-Path $id $fractionDebt $null $seedSales)
    $path = @(Build-Path $id $fractionDebt $null $newSeed)
    $peak = $path | Sort-Object @{Expression='Margin';Descending=$true}, 'P' | Select-Object -First 1
    $tables[$id] = @{
        Rows=$path; Main=(Read-Value $id $path $discount $fractionDebt)
        Low=(Read-Value $id $path ($discount-0.01) $fractionDebt)
        High=(Read-Value $id $path ($discount+0.01) $fractionDebt)
        NoBorrow=(Read-Value $id @(Build-Path $id 0 $null $newSeed) $discount 0)
        Peak=(Read-Value $id @(Build-Path $id $fractionDebt $peak $newSeed) $discount $fractionDebt)
        PeakPeriod=$peak.P
        Original=(Read-Value $id $original $discount $fractionDebt)
    }
    $check = $tables[$id].Original.Value
    if ([math]::Round($check,2) -ne $priorPrice[$id]) { throw "Failed independent reproduction for $id ($check)." }
}
$cashF = [Math]::Max(0.0,$liquid-100-$distress.CashPaidOnEarlyClaims-$distress.OperatingAndTransitionCashUse)
$grossF = $cashF+$distress.Receivables+$distress.Equipment+$distress.InstalledContractsAndIP+$distress.OtherRecovery
$claimsF = $distress.Notes+$distress.TradeAndPayroll+$distress.ResidualClaims+$distress.WindDown+$distress.LeaseCures
$rawF = ($grossF-$claimsF)/([Math]::Pow(1+$discount,$distress.Year)*$diluted)

foreach ($id in $cases.Keys) {
    $t = $tables[$id]; $x = $t.Main; $p1=$t.Rows[0]; $p2=$t.Rows[1]
    '{0}: P1 {1:F3} sales / {2:F3} NI / {3:F3} fiscal 2027 sales / {4:F2} fees; P2 {5:F3} sales / {6:F3} NI; P5/P10 {7:F3}/{8:F3}; margin {9:P3}/peak P{10}' -f $id,$p1.Revenue,$p1.NI,$p1.ForecastFiscal,$p1.CoreFees,$p2.Revenue,$p2.NI,$t.Rows[4].Revenue,$t.Rows[9].Revenue,$t.Rows[9].Margin,$t.PeakPeriod
    '{0}: PV cash {1:F4}, PV terminal {2:F4}; Gordon {3:F6}, debt diagnostic {4:F6}; D10 {5:F3}, P11 borrow {6:F3}, I11/P12 {7:F3}/{8:F3}; P11 NI/inv/OCF {9:F3}/{10:F3}/{11:F3}' -f $id,$x.Explicit,$x.TerminalPV,$x.Value,$x.ContractDebtValue,$x.Debt10,$x.Borrow11,$x.Interest11,$x.Interest12,$x.NI11,$x.Invest11,$x.Owner11
    '{0}: sensitivities original {1:F2}/{2:F2}/{3:F2}/{4:F2}; debt diagnostic {5:F2}/{6:F2}/{7:F2}/{8:F2}' -f $id,$t.Low.Value,$t.High.Value,$t.NoBorrow.Value,$t.Peak.Value,$t.Low.ContractDebtValue,$t.High.ContractDebtValue,$t.NoBorrow.ContractDebtValue,$t.Peak.ContractDebtValue
    '{0}: P1 EBIT {1:F3}; adjusted proxy {2:F3}; growth vs Q3 run rate {3:P2}; P5/P10 vs size {4:P2}/{5:P2}' -f $id,$p1.EBIT,($p1.EBIT+$p1.Spend[3]+$p1.AcquiredDA+48),($p1.Revenue/$reportedQ3RunRate-1),($t.Rows[4].Revenue/$cases[$id].Size[0]-1),($t.Rows[9].Revenue/$cases[$id].Size[1]-1)
}
'F: cash {0:F3}; gross {1:F3}; claims {2:F3}; raw {3:F6}; floor {4:F2}' -f $cashF,$grossF,$claimsF,$rawF,([Math]::Max(0,$rawF))
'Liquid {0:F3}; excess {1:F3}; L {2:P6}; shares {3:F6}' -f $liquid,$excess,$fractionDebt,$diluted

$weightBefore=[decimal]0; $weightAfter=[decimal]0; $weightExact=[decimal]0; $debtAlternative=[decimal]0
$probabilitySum = [decimal]$distress.Probability
$json = @('[')
$scheduleTable = @('| P | A | B | C | D | E |','|---:|---|---|---|---|---|')
$sensitivityTable = @('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
$workingsTable = @('| Outcome | Modeled value | Recomputed value with F6 |','|---|---:|---:|')
$terminalTable = @('| ID | P11 NI | P11 net investment | P11 net borrowing | P11 owner cash flow | PV of P1 to P10 | PV terminal |','|---|---:|---:|---:|---:|---:|---:|')
$outcomeTable = @('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$changeTable = @('| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---:|---:|')
foreach ($id in $cases.Keys) {
    $prob = [decimal]$cases[$id].Probability
    $probabilitySum += $prob
    $rounded = [decimal]([Math]::Round($tables[$id].Main.Value,2))
    $weightBefore += $prob*[decimal]$priorPrice[$id]
    $weightAfter += $prob*$rounded
    $weightExact += $prob*[decimal]$tables[$id].Main.Value
    $debtAlternative += $prob*[decimal]$tables[$id].Main.ContractDebtValue
    $fields = '"name": "{0}", "probability": {1:F2}, "fair_value": {2:F2}' -f $cases[$id].Name,$prob,$rounded
    $json += '  {'+$fields+'},'
    $outcomeTable += '| {0} | {1} | {2:F2} | {3:F2} |' -f $id,$cases[$id].Name,$prob,$rounded
    $changeTable += '| F6 | {0} | {1:F2} -> {1:F2} | {2:F2} -> {3:F2} |' -f $id,$prob,$priorPrice[$id],$rounded
    $row = $tables[$id]
    $term = $row.Main
    $terminalTable += '| {0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} |' -f $id,$term.NI11,$term.Invest11,$term.Borrow11,$term.Owner11,$term.Explicit,$term.TerminalPV
    $sensitivityTable += '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $id,$row.Low.Value,$row.High.Value,$row.NoBorrow.Value,$row.Peak.Value
    $workingsTable += '| {0} {1} | {2:F2} | {3:F2} |' -f $id,$cases[$id].Name,$priorPrice[$id],$rounded
}
$json += '  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}'
$json += ']'
$outcomeTable += '| F | Creditor Restructuring | 0.01 | 0.00 |'
$sensitivityTable += '| F | 0.00 | 0.00 | 0.00 | 0.00 |'
$workingsTable += '| F Creditor Restructuring | 0.00 | 0.00 |'
$parsed = $json -join "`n" | ConvertFrom-Json
$jsonValue = [decimal]0; $jsonProb = [decimal]0
foreach ($row in $parsed) { $jsonValue += [decimal]$row.probability*[decimal]$row.fair_value; $jsonProb += [decimal]$row.probability }
if ($probabilitySum -ne 1 -or $jsonValue -ne $weightAfter -or $jsonProb -ne 1 -or [math]::Round($weightAfter,2) -ne [math]::Round($weightExact,2)) { throw 'Probability or printed value audit failed.' }
'Weights before {0:F5}, after {1:F5}, exact {2:F5}, effect {3:+0.00000;-0.00000;0.00000}, diagnostic debt value {4:F4}' -f $weightBefore,$weightAfter,$weightExact,($weightAfter-$weightBefore),$debtAlternative

$diagnosticTable = @('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
for ($i=0; $i -lt 2; $i++) {
    $p=$i+1
    $revenue=$fyConsensus[$p]+(10/92)*($q4Consensus[$i]-$q4Consensus[$p])
    $income=$fyConsensusNI[$p]+(10/92)*($q4ConsensusNI[$i]-$q4ConsensusNI[$p])
    $diagnosticTable += '| P{0} | Street GAAP | {1:N1} | {2:N1} | {3:F2} |' -f $p,$revenue,$income,($income/$diluted)
    $revenue=0.0; $income=0.0
    foreach ($id in $cases.Keys) {
        $revenue += [double]$cases[$id].Probability*$tables[$id].Rows[$i].Revenue
        $income += [double]$cases[$id].Probability*$tables[$id].Rows[$i].NI
    }
    $diagnosticTable += '| P{0} | Weighted model | {1:N1} | {2:N1} | {3:F2} |' -f $p,$revenue,$income,($income/$diluted)
    $a=$tables.A.Rows[$i]
    $diagnosticTable += '| P{0} | A, most likely | {1:N1} | {2:N1} | {3:F2} |' -f $p,$a.Revenue,$a.NI,($a.NI/$diluted)
}
for ($i=0; $i -lt 10; $i++) {
    $cells = foreach ($id in $cases.Keys) {
        $x = $tables[$id].Rows[$i]
        '{0:F1} / {1:F1} / {2:F1} / {3:F1}' -f $x.Revenue,$x.EBIT,$x.NI,$x.Owner
    }
    $scheduleTable += '| '+($i+1)+' | '+($cells -join ' | ')+' |'
}
$diagnosticTable
$scheduleTable
$changeTable
$outcomeTable
$json

if ($WriteTables) {
    & {
        foreach ($id in $cases.Keys) {
            foreach ($row in $tables[$id].Rows) {
                [pscustomobject]@{ID=$id;P=$row.P;Probability=$cases[$id].Probability;Revenue=$row.Revenue;Fees=$row.CoreFees;DirectContribution=$row.Contribution;RD=$row.Spend[0];SM=$row.Spend[1];GA=$row.Spend[2];SBC=$row.Spend[3];EBIT=$row.EBIT;NI=$row.NI;Debt=$row.Debt;Equity=$row.Equity;Interest=$row.Interest;Capex=$row.Capex;DA=$row.DA;WorkingCapital=$row.Working;Other=$row.Other;Invest=$row.Invest;Borrow=$row.Borrow;Owner=$row.Owner;NetCapital=$row.NetCapital}
            }
        }
    } | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-independent-paths.csv')
    @($scheduleTable)+''+$terminalTable | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md')
    @($workingsTable)+''+$diagnosticTable+''+$sensitivityTable+''+$changeTable+''+('Weighted fair value {0:F2}' -f $weightAfter)+''+$outcomeTable+''+'```json'+$json+'```' | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-results.md')
}
