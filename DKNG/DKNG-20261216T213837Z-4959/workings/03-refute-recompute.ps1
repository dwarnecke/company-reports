param(
    [ValidateSet('Original','Timing','Losses','Corrected')] [string]$Stage = 'Corrected',
    [ValidateSet('Values','Forecast','Bridge','Changes','All')] [string]$Section = 'Values'
)
$ErrorActionPreference = 'Stop'

# Read only the stated drivers. No forecast output or valuation functions are imported.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$startDate = [datetime]'2026-12-16'
$reportDate = [datetime]'2026-09-30'
$fiscalYearEnd = [datetime]'2026-12-31'
$noteMaturity = [datetime]'2028-03-15'
$p1End = $startDate.AddYears(1)
$p2End = $startDate.AddYears(2)
$q4Days = ($fiscalYearEnd - $reportDate).Days
$elapsed = [decimal]($startDate - $reportDate).Days / $q4Days
$stub = [decimal]($fiscalYearEnd - $startDate).Days / $q4Days
$p2Days = ($p2End - $p1End).Days
$noteDrawDays = ($p2End - $noteMaturity).Days
if ($Stage -eq 'Original') { $noteDrawDays = 275 }

$principal = 945d + 591d + 700d
$fundingShare = $principal / ($principal + 179.636d)
$rate = .0484d + .0462d
$longGrowth = .035d
$dilutedShares = 498.291090d + 47.087d
$openCash = 500d
$nonoperatingAssets = 1100.921d + (225d - (-34.449d)) * $elapsed - (59d + 17d + 5d + 47d + 9d) - $openCash + 46.572d
$userBalance = (557.020d + 11.402d) - 1029.824d
$openingWc = 100.449d + 121.519d - 858.953d - 17.997d + 47d
$openingLong = 90.734d + 809.503d + 1597.647d + 76.790d + 98.839d - (8.762d + 80.965d + 100.079d + 141.700d)
$openingEquity = $openCash + $openingWc + $openingLong + $userBalance - $principal
$incomeTax = .26d
$startFederal = 3700d
$startLegacy = 600d
$startState = 1700d
# Note 12 shows $38.992m of R&D-credit deferred assets and up to
# $13.9m of gross state credits. Use only the conservatively allocated federal portion.
$existingFederalCredit = 38.992d - 13.9d
$checkpoint = 7
$baseReported = @{ A=30.24d; B=51.08d; C=24.72d; D=10.47d; E=0d }

function Value-Anchor([hashtable]$Path, [string]$Name, [int]$Period) {
    $series = $Path[$Name]
    $right = 0
    while ($AnchorYears[$right] -lt $Period) { $right++ }
    if ($AnchorYears[$right] -eq $Period) { return [decimal]$series[$right] }
    $left = $right - 1
    $distanceLeft = $Period - $AnchorYears[$left]
    $distanceRight = $AnchorYears[$right] - $Period
    ([decimal]$series[$left] * $distanceRight + [decimal]$series[$right] * $distanceLeft) / ($distanceLeft + $distanceRight)
}

function Build-Line([string]$Id, [hashtable]$Path, [int]$Period) {
    $a = @{}
    foreach ($name in $Path.Keys) {
        if ($Path[$name] -is [array] -and $name -ne 'Earnout') { $a[$name] = Value-Anchor $Path $name $Period }
    }
    $phase = [math]::Min(1d, [decimal]($Period - 1) / 6d)
    $sportStake = $a.SportUsers * $a.SportSpend
    $casinoStake = $a.CasinoUsers * $a.CasinoSpend
    $exchangeStake = $a.PredUsers * $a.PredSpend
    $fee = $a.PredFee
    if ($Id -eq 'B') { $fee -= .004d * $phase }
    $sales = @(
        ($sportStake * $a.SportHold), ($casinoStake * $a.CasinoHold), ($exchangeStake * $fee + $a.Maker),
        (1.8d * $a.Fantasy + 4.1d * $a.Lottery + $a.Misc)
    )
    $fySales = $sales[0] + $sales[1] + $sales[2] + $sales[3]
    $exchangeMarketing = $a.PredMarketing
    if ($Period -eq 1) {
        $q4 = @(1410d,485d,38d,(6450d-4418.374d-1410d-485d-38d))
        $weights = @(.355d,.278d,.340d,.325d)
        $preStubExchange = $sales[2]
        for ($i = 0; $i -lt 4; $i++) { $sales[$i] = (1d - $weights[$i] * $stub) * $sales[$i] + $q4[$i] * $stub }
        $sportStake = $sales[0] / $a.SportHold
        $casinoStake = $sales[1] / $a.CasinoHold
        $exchangeStake *= $sales[2] / $preStubExchange
        $exchangeMarketing = (1d - .29d * $stub) * $exchangeMarketing + 215d * $stub
    }
    $turnover = $sales[0] + $sales[1] + $sales[2] + $sales[3]
    $sportsTaxes = $a.SportTax * $sales[0] + $sportStake * (.023d * $a.SportTax + .0029d)
    $casinoTaxes = $sales[1] * ($a.CasinoTax - .015d * $phase) * 1.12d
    $taxesOnPlay = $sportsTaxes + $casinoTaxes + .016d * $sales[2] + .075d * $sales[3]
    $directCost = .0031d * $sportStake + .116d * $sales[0] + .193d * $sales[1] + .0025d * $exchangeStake + .177d * $sales[2] + .355d * $sales[3]
    $marketing = $a.CoreMarketing * ($sales[0] + $sales[1]) + $exchangeMarketing + .16d * $sales[3]
    $sbc = $turnover * (.046d * (10 - $Period) + .027d * ($Period - 1)) / 9d
    $da = $turnover * $a.DAratio + $LegacyDa[$Period - 1]
    $ebit = $turnover - ($taxesOnPlay + $directCost + $marketing + $a.Tech + $a.Admin + $sbc + $da)
    $payment = 0d
    if ($Period -le $Path.Earnout.Count) { $payment = $Path.Earnout[$Period-1] }
    @{
        Revenue=$turnover; Period=$Period; FYSales=$fySales; Ebit=$ebit; Da=$da; Capex=$turnover*$a.Capex;
        WcRate=$a.Wc; Collateral=$a.Collateral; Earnout=$payment; Sports=$sales[0]; Casino=$sales[1]; Predictions=$sales[2]; Misc=$sales[3]
    }
}

function Solve-Case([string]$Id, [decimal]$Discount, [string]$Test = 'Base') {
    $path = $Cases[$Id]
    if ($Id -eq 'E') {
        $raw = ($path.Sale + $path.Cash + $path.OtherAssets - $path.FinancialClaims - $path.PriorityClaims) / ((1d + $Discount) * (1d + $Discount)) / $dilutedShares
        return @{ Value=[math]::Max(0d,$raw); Raw=$raw }
    }
    $debt = $principal
    $operatingEquity = $openingEquity
    $wc = $openingWc
    $cash = $openCash
    $netLong = $openingLong
    $heldCollateral = 0d
    $federalCarry = $startFederal
    $legacyCarry = $startLegacy
    $stateCarry = $startState
    $creditCarry = 0d
    if ($Stage -eq 'Corrected') { $creditCarry = $existingFederalCredit }
    $pvFlows = 0d
    $discountPower = 1d
    $checkP7 = $null
    $baselineRevenue = 0d
    $lastRevenue = 6450d
    $rows = @(
        for ($t = 1; $t -le 10; $t++) {
            $line = Build-Line $Id $path $t
            $sales = $line.Revenue
            if ($t -eq 1) { $baselineRevenue = $sales }
            if ($t -eq $checkpoint) { $checkP7 = $line.Clone() }
            if ($Test -eq 'Freeze' -and $t -gt $checkpoint) {
                $multiple = $sales / $checkP7.Revenue
                $line.Ebit = $checkP7.Ebit * $multiple
                $line.Capex = $checkP7.Capex * $multiple
                $line.Da = $checkP7.Da * $multiple
                $line.WcRate = $checkP7.WcRate
            }
            $interest = $debt * $path.Price + 2.4d
            if ($t -eq 1) { $interest = 591d * .0554d + 700d * .0567d + 2.4d }
            if ($t -eq 2) { $interest -= 945d * $path.Price * (1d - [decimal]$noteDrawDays / $p2Days) }
            $pretax = $line.Ebit - $interest
            $positive = [math]::Max(0d,$pretax)
            if ($t -ge 6) { $legacyCarry = [math]::Max(0d,$legacyCarry - 100d) }
            $legacyUse = [math]::Min($positive,$legacyCarry)
            $legacyCarry -= $legacyUse
            $federalUse = [math]::Min($federalCarry, .8d * ($positive - $legacyUse))
            $federalCarry -= $federalUse + [math]::Min(0d,$pretax)
            $stateUse = [math]::Min($stateCarry,.35d * $positive)
            $stateCarry -= $stateUse
            $regularFederal = .21d * ($positive - $legacyUse - $federalUse)
            $creditLimit = $regularFederal - .25d * [math]::Max(0d,$regularFederal - .025d)
            $creditUse = [math]::Min($creditCarry,$creditLimit)
            $creditCarry -= $creditUse
            $tax = $regularFederal - $creditUse + [math]::Max(.05d * ($positive - $stateUse), .00135d * $sales)
            $earnings = $pretax - $tax

            $updatedWc = $sales * $line.WcRate
            $updatedCash = $openCash + .035d * ($sales - $baselineRevenue)
            $wcOutlay = ($updatedWc + $updatedCash) - ($wc + $cash)
            $otherOutlay = $line.Collateral - $heldCollateral + $line.Earnout
            $plainInvestment = $line.Capex + $wcOutlay + $otherOutlay - $line.Da
            $investmentNorm = [math]::Max(0d,$line.Ebit * (1d - $incomeTax) * $longGrowth / $Discount)
            if ($t -gt $checkpoint) { $otherOutlay += ([decimal]($t - $checkpoint) / (10 - $checkpoint)) * [math]::Max(0d,$investmentNorm - $plainInvestment) }
            $investment = $line.Capex - $line.Da + $wcOutlay + $otherOutlay
            $loan = [math]::Max(-$debt,$fundingShare * $investment)
            if ($Test -eq 'NoBorrow') { $loan = [math]::Min(0d,$loan) }
            $owner = $earnings + $line.Da - $line.Capex - $wcOutlay - $otherOutlay + $loan

            $debt += $loan
            $netLong += $investment - $wcOutlay
            $operatingEquity += $earnings - $owner
            $netAssets = $updatedWc + $updatedCash + $userBalance + $netLong
            if ([math]::Abs($netAssets - $debt - $operatingEquity) -gt .000000001d) { throw "Balance sheet fails: $Id/$t" }
            if ([math]::Abs($owner - ($earnings - $investment + $loan)) -gt .000000001d) { throw "Owner flow fails: $Id/$t" }
            if ([math]::Abs($sales - $line.Sports - $line.Casino - $line.Predictions - $line.Misc) -gt .000000001d) { throw "Revenue does not add: $Id/$t" }
            $discountPower *= 1d + $Discount
            $pvFlows += $owner / $discountPower
            $wc = $updatedWc
            $cash = $updatedCash
            $heldCollateral = $line.Collateral
            [pscustomobject]@{
                P=$t; Sales=$sales; Fiscal=$line.FYSales; Growth=$sales/$lastRevenue-1d; Ebit=$line.Ebit; Margin=$line.Ebit/$sales;
                Interest=$interest; Tax=$tax; NI=$earnings; FCFE=$owner; Debt=$debt; Equity=$operatingEquity; NetAssets=$netAssets;
                NOL=$federalCarry+$legacyCarry; StateNOL=$stateCarry; CreditUsed=$creditUse; Reinvestment=$investment; Borrow=$loan; Present=$owner/$discountPower
            }
            $lastRevenue = $sales
        }
    )
    $end = $rows[-1]
    $termEbit = $end.Ebit * (1d + $longGrowth)
    $termNopat = $termEbit * (1d - $incomeTax)
    $termNetInvestment = $termNopat / $Discount * $longGrowth
    if ([math]::Abs($termNetInvestment - ($longGrowth / $Discount) * $termNopat) -gt .000000001d) { throw 'Terminal check fails.' }
    $termInterest = $debt * $path.Price + 2.4d
    $termPretax = $termEbit - $termInterest
    $termSales = $end.Sales * (1d+$longGrowth)
    $termNi = $termPretax - [math]::Max($termPretax * $incomeTax, .00135d * $termSales)
    $termDebt = $fundingShare * $termNetInvestment
    if ($Test -eq 'NoBorrow') { $termDebt = 0d }
    $termFlow = $termNi - $termNetInvestment + $termDebt
    $pvTail = $termFlow / ($Discount - $longGrowth) / $discountPower

    # Value the finite federal shield separately from the full-tax perpetuity.
    # The remaining indefinite carry is an existing operating tax attribute.
    $shield = 0d
    $tailEarnings = $termPretax
    $postExplicitPower = $discountPower
    $taxYears = @(
        if ($Stage -in @('Corrected','Losses')) {
            for ($yr = 11; $yr -le 35 -and $federalCarry -gt 0d -and $tailEarnings -gt 0d; $yr++) {
                $appliedNol = [math]::Min($federalCarry,.80d * $tailEarnings)
                $federalCarry -= $appliedNol
                $postExplicitPower *= 1d + $Discount
                $taxBenefit = .21d * $appliedNol
                $shield += $taxBenefit / $postExplicitPower
                [pscustomobject]@{ P=$yr; Pretax=$tailEarnings; NOLUsed=$appliedNol; Saving=$taxBenefit; PV=$taxBenefit/$postExplicitPower }
                $tailEarnings *= 1d + $longGrowth
            }
        }
    )
    $raw = ($pvFlows + $pvTail + $nonoperatingAssets + $shield) / $dilutedShares
    @{
        Value=[math]::Max(0d,$raw); Raw=$raw; Periods=$rows; PV=$pvFlows; PVTerminal=$pvTail; Shield=$shield; TaxYears=$taxYears;
        TermNopat=$termNopat; TermInvest=$termNetInvestment; TermFlow=$termFlow; TermNI=$termNi; TermBorrow=$termDebt;
        TermDebtGrowth=$termDebt/$debt; Discount=$Discount; End=$end; DiscountPower=$discountPower
    }
}

function Round-Cent([decimal]$Number) { [decimal]::Round($Number,2,[MidpointRounding]::AwayFromZero) }
if ([math]::Abs(121d / ((1d+.10d)*(1d+.10d)) - 100d) -gt .000000001d) { throw 'Discount test failed.' }

$results = [ordered]@{}
$probability = 0d
$fromRaw = 0d
$fromPrinted = 0d
foreach ($id in $Cases.Keys) {
    $v = Solve-Case $id $rate
    if ($Stage -eq 'Original' -and (Round-Cent $v.Value) -ne $baseReported[$id]) { throw "Independent model does not reproduce $id." }
    $results[$id] = $v
    $probability += $Cases[$id].P
    $fromRaw += $v.Value * $Cases[$id].P
    $fromPrinted += (Round-Cent $v.Value) * $Cases[$id].P
}
if ([math]::Abs($probability - 1d) -gt .000000001d) { throw 'Probability sum fails.' }

if ($Section -in @('Values','All')) {
    'Stage {0}; discount {1:P4}; post-maturity fraction {2}/{3}; excess {4:F6}; debt share {5:P6}; opening equity {6:F6}' -f $Stage,$rate,$noteDrawDays,$p2Days,$nonoperatingAssets,$fundingShare,$openingEquity
    '| ID | Prior | Rebuilt | Rebuilt raw | -100bp | +100bp | No new | Freeze | Explicit PV | Terminal PV | Tax shield PV | P10 margin | P10 growth | P10 NOL | P10 state NOL |'
    '|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|'
    foreach ($id in $Cases.Keys) {
        $v = $results[$id]
        $minus = (Solve-Case $id ($rate-.01d)).Value
        $plus = (Solve-Case $id ($rate+.01d)).Value
        $cashOnly = (Solve-Case $id $rate 'NoBorrow').Value
        $freeze = (Solve-Case $id $rate 'Freeze').Value
        '| {0} | {1:F2} | {2:F2} | {3:F8} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F3} | {9:F3} | {10:F3} | {11:P2} | {12:P2} | {13:F2} | {14:F2} |' -f $id,$baseReported[$id],$v.Value,$v.Raw,$minus,$plus,$cashOnly,$freeze,$v.PV,$v.PVTerminal,$v.Shield,$v.End.Margin,$v.End.Growth,$v.End.NOL,$v.End.StateNOL
    }
    'Raw weighted {0:F10}; printed weighted exact {1:F10}; printed-weight answer {2:F2}; probability {3:F10}' -f $fromRaw,$fromPrinted,(Round-Cent $fromPrinted),$probability
    foreach ($id in $Cases.Keys) {
        foreach ($tail in $results[$id].TaxYears) { 'Federal shield {0} P{1}: pretax {2:F3}; NOL {3:F3}; saving {4:F3}; PV {5:F3}' -f $id,$tail.P,$tail.Pretax,$tail.NOLUsed,$tail.Saving,$tail.PV }
    }
}

if ($Section -in @('Forecast','All')) {
    '| ID | P | Sales | FY-basis P1 | EBIT | Interest | Cash tax | NI | Owner cash | Debt | Net assets | Operating equity | Discounted cash |'
    '|---|---|---|---|---|---|---|---|---|---|---|---|---|'
    foreach ($id in @('A','B','C','D')) {
        foreach ($row in $results[$id].Periods) {
            '| {0} | {1} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} | {9:F3} | {10:F3} | {11:F3} | {12:F3} |' -f $id,$row.P,$row.Sales,$row.Fiscal,$row.Ebit,$row.Interest,$row.Tax,$row.NI,$row.FCFE,$row.Debt,$row.NetAssets,$row.Equity,$row.Present
        }
        $v = $results[$id]
        'Terminal {0}: NOPAT {1:F3}; investment {2:F3}; NI {3:F3}; borrow {4:F3}; owner flow {5:F3}; implied first debt growth {6:P2}' -f $id,$v.TermNopat,$v.TermInvest,$v.TermNI,$v.TermBorrow,$v.TermFlow,$v.TermDebtGrowth
    }
}

if ($Section -in @('Bridge','All')) {
    foreach ($p in 1..2) {
        $a = $results.A.Periods[$p-1]
        $weightedSales = 0d
        $weightedNi = 0d
        foreach ($id in @('A','B','C','D')) {
            $row = $results[$id].Periods[$p-1]
            $weightedSales += $Cases[$id].P * $row.Sales
            $weightedNi += $Cases[$id].P * $row.NI
        }
        # E is a recovery-only branch. No unsupported pre-event earnings are inserted.
        'P{0} A sales {1:F6} NI {2:F6} EPS {3:F6}; weighted ongoing contributions sales {4:F6} NI {5:F6} EPS {6:F6}; conditional on A-D sales {7:F6} NI {8:F6}' -f $p,$a.Sales,$a.NI,($a.NI/$dilutedShares),$weightedSales,$weightedNi,($weightedNi/$dilutedShares),($weightedSales/.98d),($weightedNi/.98d)
    }
}

if ($Section -in @('Changes','All') -and $Stage -eq 'Corrected') {
    $savedStage = $Stage
    $savedDays = $noteDrawDays
    $Stage = 'Original'
    $noteDrawDays = 275
    '| ID | Period | Interest | Federal credit used | Income tax | Net income | Owner flow | Delta in owner flow | Closing op equity | Federal NOL left |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($id in @('A','B','C','D')) {
        $unadjusted = Solve-Case $id $rate
        for ($i = 0; $i -lt 10; $i++) {
            $oldRow = $unadjusted.Periods[$i]
            $newRow = $results[$id].Periods[$i]
            $change = $newRow.FCFE - $oldRow.FCFE
            if ([math]::Abs($change) -lt .005d) { continue }
            '| {0} | {1} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} | {9:F3} |' -f $id,$newRow.P,$newRow.Interest,$newRow.CreditUsed,$newRow.Tax,$newRow.NI,$newRow.FCFE,$change,$newRow.Equity,$newRow.NOL
        }
    }
    $Stage = $savedStage
    $noteDrawDays = $savedDays
}
