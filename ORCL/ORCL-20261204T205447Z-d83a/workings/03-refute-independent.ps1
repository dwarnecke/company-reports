param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'

# Read only the authored driver tables. Never invoke the previous model or import its schedules.
$previousPath = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$tree = [System.Management.Automation.Language.Parser]::ParseFile($previousPath, [ref]$tokens, [ref]$parseErrors)
if ($parseErrors.Count) { throw 'Cannot parse prior driver source' }
$driverNames = 'stubQuarters','anchorPrice','merchantPrice','unitPriceGrowth','origin'
foreach ($assignment in $tree.EndBlock.Statements) {
    if ($assignment -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $assignment.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
        $driverNames -contains $assignment.Left.VariablePath.UserPath) {
        . ([scriptblock]::Create($assignment.Extent.Text))
    }
}

# Balance-sheet amounts in USD billions and shares in billions.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$rate = $treasury + $erp
$g = [decimal]0.035
$weights = [decimal[]](0.25,0.45,0.20,0.07,0.03)
$ids = 'A','B','C','D','E'
$names = 'Enterprise Platform','Contracted Utility','Contract Reset','Franchise Erosion','Financial Restructuring'
$published = [decimal[]](190.77,89.87,5.02,24.13,0)
$sizeTargets = @{ A = 260,425; B = 205,280; C = 115,160; D = 175,210 }
$assetFloor = [decimal]8
$trapped = [decimal]3
$augCash = [decimal]36.369 + [decimal]0.708
$augDebt = [decimal]7.625 + [decimal]117.712 + [decimal]9.185 +
    [decimal]4.592 + [decimal]11.363 + [decimal]0.256
$augCapital = $augDebt + [decimal]67.196 - ($augCash-$assetFloor-$trapped)
$capitalDebtWeight = $augDebt/$augCapital
$originDebt = $augDebt + [decimal]10 + [decimal]5
$originCash = $augCash + [decimal]9.9 + [decimal]9.95 + [decimal]13 + [decimal]5 - [decimal]30 - [decimal]1.6
$extraCash = $originCash-$assetFloor-$trapped
$augPpe = [decimal]127.845
$augIntangible = [decimal]3.027
$originPpe = $augPpe + [decimal]30 - [decimal]3.4
$originCip = [decimal]48.546 + [decimal]8
$originIntangible = $augIntangible-[decimal]0.2
$originNwc = [decimal]11.394+[decimal]7.159-[decimal]2.565-[decimal]11.063-[decimal]1.760-([decimal]14.686-[decimal]5)
$otherOpening = $augCapital-$augPpe-$originNwc-$augIntangible-$assetFloor
$originIc = $originPpe+$originIntangible+$originNwc+$assetFloor+$otherOpening
$prefShares = [decimal]50000 * (([decimal]499.8126+[decimal]624.7657)/2)
$denominator = ([decimal]3031501149+[decimal]86206897+[decimal]34000000+$prefShares)/1000000000
$remainingPref = [decimal](([datetime]'2029-01-15' - [datetime]'2026-12-04').Days)/365
$latestRevenue = [decimal]67.357 + [decimal]19.345 - [decimal]14.926
$latestOci = [decimal]18.101 + [decimal]7.388 - [decimal]3.347
$normTax = [decimal]0.21
$priceEdit = [decimal]0.97
$terminalMoatReturn = [decimal]0.14
$decayPeriod = 7
$oldAmort = [decimal[]](0.39,0.25,0.16,0.12,0.08)
$temporaryTax = [decimal[]](0.028,0.022,0.015,0.008,0.003,0,0,0,0,0)

if ([decimal]3*[decimal]1.1*[decimal]1.1 -ne [decimal]3.63) { throw 'Decimal control failed' }
$totalWeight = [decimal]0
foreach ($w in $weights) { $totalWeight += $w }
if ([math]::Abs($totalWeight-1) -gt [decimal]0.000000001) { throw 'Incorrect probability total' }

function Get-PeriodOne {
    for ($category=0; $category -lt 6; $category++) {
        $amount = [decimal]0
        foreach ($fiscalQuarter in $stubQuarters) {
            $amount += $fiscalQuarter.Sales[$category] * $fiscalQuarter.Included / $fiscalQuarter.Days
        }
        $amount
    }
}

function Invoke-IndependentCase([string]$id,[decimal]$r,[bool]$priceCorrection,[bool]$disableBorrowing,[bool]$freezeRatios) {
    if ($id -eq 'E') {
        $gross = [decimal]89 + [decimal]30 + $originCash
        $claims = $originDebt + [decimal]18 + [decimal]15 + [decimal]5
        $unfloored = ($gross-$claims)/((1+$r)*(1+$r))/$denominator
        return [pscustomobject]@{ ID='E'; Value=[math]::Max([decimal]0,$unfloored); Unfloored=$unfloored }
    }
    $case = $origin[$id]
    $byProduct = [decimal[]](Get-PeriodOne)
    $initialProductive = $originPpe - $originCip
    # Independent depreciation waterfall of the initial asset pool plus later capex vintages.
    $deprBands = @(
        @(($initialProductive*[decimal]0.55),1,3),@(($initialProductive*[decimal]0.22),1,5),
        @(($initialProductive*[decimal]0.23),1,20),@(($originCip*[decimal]0.55),1,5),
        @(($originCip*[decimal]0.25),2,5),@(($originCip*[decimal]0.15),1,20),@(($originCip*[decimal]0.05),2,20)
    )
    $rows = [System.Collections.Generic.List[object]]::new()
    $runningD = $originDebt
    $runningEquity = $originIc-$originDebt
    $runningPpe = $originPpe
    $runningIntang = $originIntangible
    $runningOther = [decimal]0
    $beforeWc = $originNwc
    $beforeCash = $assetFloor
    $priorQuantityRevenue = $latestOci
    $priorSales = $latestRevenue
    $inverseDiscount = [decimal]1
    $explicitPv = [decimal]0
    for ($p=1; $p -le 10; $p++) {
        $i = $p-1
        if ($p -eq 1) {
            $plainOci = $byProduct[0] * [decimal]$case.Oci1
            $billedOciBeforeCycle = $plainOci
            for ($k=1; $k -le 5; $k++) { $byProduct[$k] *= [decimal]$case.Other1 }
        } else {
            $contractBaseline = $case.Anchor[$i]*$anchorPrice[$i]
            $merchantBaseline = $case.Merch[$i]*$merchantPrice[$i]
            $plainOci = $contractBaseline + $merchantBaseline + $case.Db[$i]
            $priceChange = ($priceEdit-1)*$i/9
            $billedOciBeforeCycle = $contractBaseline*(1+[decimal]0.55*$priceChange) +
                $merchantBaseline*(1+$priceChange) + $case.Db[$i]
            $productGrowth = $case.SaaS[$i],$case.Support[$i],$case.Other[0],$case.Other[1],$case.Other[2]
            for ($k=1; $k -le 5; $k++) { $byProduct[$k] *= 1+[decimal]$productGrowth[$k-1] }
        }
        $digestion = if ($p -eq 5) { [decimal]0.12*[decimal]$case.Cycle } else { [decimal]0 }
        $lostSales = $billedOciBeforeCycle*$digestion
        $oci = $billedOciBeforeCycle-$lostSales
        $rest = [decimal]0
        for ($k=1; $k -le 5; $k++) { $rest += $byProduct[$k] }
        $sales = $oci+$rest
        $quantityRevenue = if ($priceCorrection) { $plainOci } else { $billedOciBeforeCycle }
        $delivery = $quantityRevenue*$case.OciCash[$i] - $quantityRevenue*$digestion*[decimal]0.20
        $legacyDirect = [decimal]0
        $legacyRatios = [decimal[]](0.22,0.11,0.08,0.30,0.75)
        for ($k=1; $k -le 5; $k++) { $legacyDirect += $byProduct[$k]*$legacyRatios[$k-1] }
        $fixedCost = if ($id -eq 'C') { [decimal]10.3 } else { [decimal]10.85 }
        $corporate = $fixedCost + [decimal]0.088*$oci + [decimal]0.183*$rest
        $reset = [decimal]0.35
        if ($id -eq 'C' -and $p -le 4) { $reset = ([decimal[]](1,4,5,2))[$i] }
        if ($id -eq 'D' -and $p -ge 2 -and $p -le 7) { $reset += [decimal]1.1 }
        $depr = [decimal]0
        foreach ($b in $deprBands) {
            if ($p -ge $b[1] -and $p -lt ($b[1]+$b[2])) { $depr += $b[0]/$b[2] }
        }
        $amort = if ($p -le 5) { $originIntangible*$oldAmort[$i] } else { [decimal]0 }
        $da = $depr+$amort
        $ebit = $sales-($delivery+$case.Rent[$i]+$legacyDirect+$corporate+$reset+$da)
        $cash = [math]::Max($assetFloor,([decimal]0.025*$sales))
        $nwc = [decimal]0.084*$oci+[decimal]0.14*$rest-[decimal]0.051*$sales -
            [decimal]0.19*($byProduct[1]+$byProduct[2])
        $reinvestOther = [decimal]0.003*$sales
        $capex = if ($p -le 4) { $case.Cap[$i] } else {
            $depr + [math]::Max([decimal]0,($quantityRevenue-$priorQuantityRevenue))*[decimal]$case.GrowthCapital
        }
        if ($freezeRatios -and $p -gt $decayPeriod) {
            $benchmark = $rows[$decayPeriod-1]
            $scale = $sales/$benchmark.Sales
            $capex = $benchmark.Capex*$scale
            $depr = $benchmark.Depreciation*$scale
            $amort = $benchmark.Amortization*$scale
            $da = $depr+$amort
            $ebit = $benchmark.Ebit*$scale
            $nwc = $benchmark.Nwc*$scale
            $cash = $benchmark.Cash*$scale
        }
        $changeWc = ($nwc+$cash)-($beforeWc+$beforeCash)
        $netInvest = $capex+$changeWc+$reinvestOther-$da
        $loan = if ($disableBorrowing) { [decimal]0 } else {
            [math]::Min($capitalDebtWeight*$netInvest,$case.Funds[$i])
        }
        $interest = $runningD*$case.Spread[$i]
        $tax = ($normTax-$temporaryTax[$i])*[math]::Max([decimal]0,($ebit-$interest))
        $pref = [decimal]0.325*[math]::Min([decimal]1,[math]::Max([decimal]0,($remainingPref-$i)))
        $commonProfit = $ebit-$interest-$tax-$pref-[decimal]0.004*$rest
        $owner = $commonProfit+$da-$capex-$changeWc-$reinvestOther+$loan
        $inverseDiscount *= 1+$r
        $explicitPv += $owner/$inverseDiscount
        $runningPpe += $capex-$depr
        $runningIntang -= $amort
        $runningOther += $reinvestOther
        $runningD += $loan
        $runningEquity += $commonProfit-$owner
        $currIc = $runningPpe+$runningIntang+$runningOther+$nwc+$cash+$otherOpening
        if ([math]::Abs($currIc-$runningD-$runningEquity) -gt [decimal]0.000000001) {
            throw "Operating balance is out in $id P$p"
        }
        $rows.Add([pscustomobject][ordered]@{
            P=$p; Sales=$sales; OCI=$oci; SaaS=$byProduct[1]; Software=($byProduct[2]+$byProduct[3]); Hardware=$byProduct[4]; Services=$byProduct[5]
            Support=$byProduct[2]; License=$byProduct[3]; EnterpriseDb=$case.Db[$i]; Rent=$case.Rent[$i]
            Ebit=$ebit; Margin=($ebit/$sales); Interest=$interest; Taxes=$tax; Net=$commonProfit
            DA=$da; Capex=$capex; WC=$changeWc; Other=$reinvestOther; NetBorrow=$loan; Owner=$owner
            Ppe=$runningPpe; Nwc=$nwc; Cash=$cash; IC=$currIc; Debt=$runningD; Equity=$runningEquity
            Depreciation=$depr; Amortization=$amort; DeliveryCost=$delivery; OcCycleLoss=$lostSales
            Growth=($sales/$priorSales-1); Pv=($owner/$inverseDiscount)
        })
        $deprBands += ,@(($capex*[decimal]0.76),($p+1),5)
        $deprBands += ,@(($capex*[decimal]0.24),($p+1),20)
        $priorQuantityRevenue = $quantityRevenue
        $priorSales = $sales
        $beforeWc = $nwc
        $beforeCash = $cash
    }
    $f = $rows[9]
    $newReturn = if ($id -eq 'D') { $r } else { $terminalMoatReturn }
    $forwardEbit = $f.Ebit*(1+$g)
    $nopat = $forwardEbit*(1-$normTax)
    $terminalReinvest = $g*$nopat/$newReturn
    if ($freezeRatios) {
        $terminalReinvest = ($f.Capex-$f.DA+$f.Other)*(1+$g)+($f.Nwc+$f.Cash)*$g
    }
    $steadyLoan = if ($disableBorrowing) { [decimal]0 } else {
        [math]::Min($capitalDebtWeight*$terminalReinvest,$runningD*$g)
    }
    $terminalPreTax = $forwardEbit-$runningD*$case.Spread[9]
    $terminalNet = $terminalPreTax-$normTax*[math]::Max([decimal]0,$terminalPreTax) -
        [decimal]0.004*($f.Sales-$f.OCI)*(1+$g)
    $terminalOwner = $terminalNet-$terminalReinvest+$steadyLoan
    $terminalPv = $terminalOwner/($r-$g)/$inverseDiscount
    $residual = ($explicitPv+$terminalPv+$extraCash)/$denominator
    [pscustomobject]@{
        ID=$id; Rows=$rows; Value=[math]::Max([decimal]0,$residual); Unfloored=$residual
        Nopat=$nopat; R=$newReturn; Reinvestment=$terminalReinvest; TermBorrow=$steadyLoan
        TermGrowthDebt=($runningD*$g); TermAugustDebt=($capitalDebtWeight*$terminalReinvest)
        TermOwner=$terminalOwner; PV=$explicitPv; PVTV=$terminalPv
    }
}

function Invoke-Batch([bool]$fix,[decimal]$r,[bool]$noDebt,[bool]$freeze) {
    foreach ($tickerCase in $ids) { Invoke-IndependentCase $tickerCase $r $fix $noDebt $freeze }
}

function Get-WeightedPrinted($estimates) {
    $sum = [decimal]0
    for ($i=0; $i -lt $ids.Count; $i++) {
        $sum += $weights[$i]*[decimal]::Round([decimal]$estimates[$i],2,[MidpointRounding]::AwayFromZero)
    }
    [decimal]::Round($sum,2,[MidpointRounding]::AwayFromZero)
}

$baseline = @(Invoke-Batch $false $rate $false $false)
$fixed = @(Invoke-Batch $true $rate $false $false)
$lower = @(Invoke-Batch $true ($rate-[decimal]0.01) $false $false)
$higher = @(Invoke-Batch $true ($rate+[decimal]0.01) $false $false)
$noFunding = @(Invoke-Batch $true $rate $true $false)
$frozen = @(Invoke-Batch $true $rate $false $true)
$baselineFrozen = @(Invoke-Batch $false $rate $false $true)
$finalValues = [decimal[]]($fixed | ForEach-Object { $_.Value })
foreach ($index in 0..4) {
    if ([decimal]::Round($baseline[$index].Value,2) -ne $published[$index]) {
        throw "Prior valuation does not reproduce for $($ids[$index]): $($baseline[$index].Value)"
    }
    if ($index -lt 4) {
        foreach ($point in 0..1) {
            $periodIndex = (@(4,9))[$point]
            $guideline = $sizeTargets[$ids[$index]][$point]
            if ([math]::Abs($fixed[$index].Rows[$periodIndex].Sales/$guideline-1) -gt [decimal]0.25) {
                throw "Revenue-size inconsistency in $($ids[$index])"
            }
        }
        if ([math]::Abs($fixed[$index].Reinvestment/$fixed[$index].Nopat-$g/$fixed[$index].R) -gt [decimal]0.000000001) {
            throw "Terminal investment differs from formula in $($ids[$index])"
        }
    }
}
$oldWeighted = Get-WeightedPrinted $published
$newWeighted = Get-WeightedPrinted $finalValues
'Rate {0:F4}; shares {1:F10}; opening cash {2:N3}; excess {3:N3}; August financing debt {4:N3}; L {5:P4}; opening IC {6:N3}' -f $rate,$denominator,$originCash,$extraCash,$augDebt,$capitalDebtWeight,$originIc
'Weighted before {0:N2}; after {1:N2}; signed delta {2:N2}' -f $oldWeighted,$newWeighted,($newWeighted-$oldWeighted)
'| ID | Published | Recomputed before | Corrected | Unfloored | r-100bp | r+100bp | No borrowing | Pre-fade | Prior pre-fade |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
for ($i=0; $i -lt $ids.Count; $i++) {
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} |' -f $ids[$i],$published[$i],$baseline[$i].Value,$fixed[$i].Value,$fixed[$i].Unfloored,$lower[$i].Value,$higher[$i].Value,$noFunding[$i].Value,$frozen[$i].Value,$baselineFrozen[$i].Value
}
'| ID | P1 sales | P1 net | P2 sales | P2 net | P5 sales | P10 sales | P10 margin | Explicit PV | Terminal PV | P11 NOPAT | P11 invest | P11 net funding | P11 owner CF |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($x in $fixed | Where-Object ID -ne 'E') {
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:P2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:N2} |' -f $x.ID,$x.Rows[0].Sales,$x.Rows[0].Net,$x.Rows[1].Sales,$x.Rows[1].Net,$x.Rows[4].Sales,$x.Rows[9].Sales,$x.Rows[9].Margin,$x.PV,$x.PVTV,$x.Nopat,$x.Reinvestment,$x.TermBorrow,$x.TermOwner
}
'| ID | Opening terminal debt | 78.567% of P11 investment | 3.5% growth of debt | Chosen P11 loan |'
'|---|---:|---:|---:|---:|'
foreach ($x in $fixed | Where-Object ID -ne 'E') {
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} |' -f $x.ID,$x.Rows[9].Debt,$x.TermAugustDebt,$x.TermGrowthDebt,$x.TermBorrow
}
if ($WriteTables) {
    foreach ($x in $fixed | Where-Object ID -ne 'E') {
        $x.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "03-refute-schedule-$($x.ID).csv")
    }
    $wire = for ($i=0; $i -lt $ids.Count; $i++) {
        $v = [decimal]::Round($finalValues[$i],2,[MidpointRounding]::AwayFromZero)
        [ordered]@{name=$names[$i]; probability=$weights[$i]; fair_value=$v}
    }
    $json = ConvertTo-Json -InputObject @($wire) -Depth 3
    $parsed = ConvertFrom-Json -InputObject $json
    if ($parsed.Count -ne 5) { throw 'Invalid outcome JSON count' }
    for ($i=0; $i -lt $ids.Count; $i++) {
        if ((($parsed[$i].PSObject.Properties.Name) -join ',') -ne 'name,probability,fair_value' -or
            $parsed[$i].name -ne $names[$i] -or [decimal]$parsed[$i].probability -ne $weights[$i] -or
            [decimal]$parsed[$i].fair_value -ne $wire[$i].fair_value) { throw 'JSON does not match the outcome table' }
    }
    $json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json')
}
