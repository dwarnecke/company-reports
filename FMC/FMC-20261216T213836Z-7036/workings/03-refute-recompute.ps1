param([switch]$Export)
$ErrorActionPreference = 'Stop'
if (121d / (1.1d * 1.1d) -ne 100d) { throw 'Decimal discount check failed' }

# Import only the documented assumptions and driver arrays. No prior valuation functions or output enter this calculation.
$source = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$first = $source.IndexOf('$inputs =')
$last = $source.IndexOf('# Bounds')
if ($first -lt 0 -or $last -le $first) { throw 'Cannot locate forecast inputs' }
. ([scriptblock]::Create($source.Substring($first, $last - $first)))
$ids = @('A','B','C','D')
$refutedProbabilities = [ordered]@{ A=0.45d; B=0.25d; C=0.10d; D=0.20d }
$filedDebtDiscount = 1.3d
$filedDeferredFinancingFees = 43.7d
$quarterStub = 15d / 92d
$nextYearShare = 350d / 365d
$r = 0.0490d + 0.0462d
$openingCore = 1723.1d + 1326.5d + 472.6d - 723.9d - 67.8d - 811.9d - 51.6d
$openingCash = 735.8d + (288.9d - 250d) * 77d / 92d - 12.6d
$openingWc = $openingCore - 100d * 77d / 92d
$openingCapital = 491.9d + 1995.9d
$saleBook = 319.4d - 36.8d
$carryingDebt = 4177.7d
$bookEquity = 9.5d
$L = $carryingDebt / ($carryingDebt + $bookEquity)
$cashPremium = [math]::Max(0d, $openingCash - 486.1d - 275d)
$cashReserve = $openingCash - $cashPremium
$retainedOpening = $carryingDebt + $bookEquity - 735.8d - $openingCore - $openingCapital - $saleBook
$salesAtYearZero = 3434.8d
$historicalMinority = 3d
$taxRate = $inputs.Tax
$g = $inputs.Growth
$shares = $inputs.Shares
$launchConsumption = @{
    BC = @(0d,0d,0.10d,0.20d,0.28d,0.22d,0.12d,0.08d,0d,0d)
    C = @(0d,0d,0d,0.05d,0.10d,0.15d,0.20d,0.20d,0.15d,0.15d)
}
$cohorts = @('Legacy','Existing','Partner','Launch')
$priceSeries = @{ Legacy=$legacyPrice; Existing=$existingPrice; Partner=$partnerPrice; Launch=$launchPrice }
$costSeries = @{ Legacy=$legacyUnitCost; Existing=$existingUnitCost; Partner=$partnerUnitCost; Launch=$launchUnitCost }

function Get-AuditOperatingRows([string]$id, [switch]$Freeze) {
    $s = $turns[$id]
    $operating = [System.Collections.Generic.List[object]]::new()
    for ($j=0; $j -lt 10; $j++) {
        $sales = @{}
        $variable = 0d
        foreach ($cohort in $cohorts) {
            $units = $reference[$cohort] * $s[$cohort][$j] * $channelCycle[$j]
            $sales[$cohort] = $units * $priceSeries[$cohort][$j]
            $unitCost = $costSeries[$cohort][$j]
            if ($cohort -eq 'Legacy') { $unitCost += $s.CostShift }
            $variable += $units * $unitCost
        }
        $annualSales = $sales.Legacy + $sales.Existing + $sales.Partner + $sales.Launch
        $closeCostBlend = [math]::Max(0d, ($j - 7d) / 2d)
        $remainingScale = 1d - (1d - $s.Scale) * [math]::Min(1d, 0.2d + 0.25d * $j)
        $plant = $manufacturingFixed[$j] * $remainingScale + $s.FixedShift + $inputs.StineLeaseCash
        $plant += $annualSales * $inputs.TerminalCycleCost * $closeCostBlend - $inputs.CostSavings * $costPlanCapture[$j]
        $cost = $variable + $plant
        $selling = $sgFixed[$j] * $remainingScale + $s.Sg * $annualSales
        $development = $s.Rnd * $annualSales
        $stockPay = (19.2d + 4.8d * $annualSales / 3500d) * (1d + 0.025d * $j)
        $env = $inputs.EnvironmentAnnual + $inputs.EnvironmentAnnual * 0.015d * $j
        $dep = $daRatio[$j] * $annualSales
        $capRate = $capexRatio[$j] + $s.CapexShift
        if ($id -eq 'C') { $capRate -= 0.008d * $closeCostBlend }
        $cap = $capRate * $annualSales
        if ($j -eq 0) {
            foreach ($cohort in $cohorts) {
                $sales[$cohort] = $nextYearShare * $sales[$cohort] + $quarterStub * $guidanceStub[$cohort]
            }
            $stubEbit = 220d - 43d - 10d
            $stubCost = 1090d - 170d - 64d - 6d - 10d - $stubEbit
            $cost = $nextYearShare * $cost + $quarterStub * $stubCost
            $selling = $nextYearShare * $selling + $quarterStub * 170d
            $development = $nextYearShare * $development + $quarterStub * 64d
            $stockPay = $nextYearShare * $stockPay + $quarterStub * 6d
            $env = $nextYearShare * $env + $quarterStub * 10d
            $dep = $nextYearShare * $dep + $quarterStub * 43d
            $cap = $nextYearShare * $cap + $quarterStub * 20d
        }
        $revenue = $sales.Legacy + $sales.Existing + $sales.Partner + $sales.Launch
        $ar = $s.Dso[$j] / 365d * $revenue
        $stock = $s.Dio[$j] / 365d * $cost
        $ap = $s.Dpo[$j] / 365d * $cost
        $otherWc = $s.OtherWc[$j] * $revenue
        if ($Freeze -and $j -gt 4) {
            # Freeze the components as well as the subtotals so the sensitivity's schedules reconcile.
            $anchor = $operating[4]
            $scale = $revenue / $anchor.Revenue
            $cost = $anchor.Cogs * $scale
            $selling = $anchor.Sga * $scale
            $development = $anchor.Rd * $scale
            $stockPay = $anchor.Sbc * $scale
            $env = $anchor.Environmental * $scale
            $dep = $anchor.DA * $scale
            $cap = $anchor.Capex * $scale
            $ar = $anchor.Ar * $scale
            $stock = $anchor.Inventory * $scale
            $ap = $anchor.Payables * $scale
            $otherWc = $anchor.OtherCore * $scale
        }
        $operating.Add([pscustomobject]@{
            ID=$id; Period=$j+1; Legacy=$sales.Legacy; Existing=$sales.Existing; Partner=$sales.Partner; Launch=$sales.Launch
            Revenue=$revenue; Cogs=$cost; Sga=$selling; Rd=$development; Sbc=$stockPay; Environmental=$env
            Ebit=$revenue-$cost-$selling-$development-$stockPay-$env; DA=$dep; Capex=$cap
            Ar=$ar; Inventory=$stock; Payables=$ap; OtherCore=$otherWc; WC=$ar+$stock-$ap+$otherWc
        })
    }
    $operating.ToArray()
}

function Invoke-Audit([string]$id, [decimal]$discountRate=$r, [switch]$NoNewDebt, [switch]$Freeze,
    [switch]$FaceRecovery, [switch]$SettleDividend) {
    if ($id -eq 'D') {
        $recoverable = $inputs.DistressEbitda * $inputs.DistressMultiple + $inputs.DistressCash + $inputs.IndiaCash + $inputs.StineCash
        $claims = $carryingDebt + $inputs.DistressClaims
        if ($FaceRecovery) { $claims += $filedDebtDiscount + $filedDeferredFinancingFees }
        $raw = ($recoverable - $claims) / ((1d + $discountRate) * (1d + $discountRate)) / $shares
        return [pscustomobject]@{ID=$id; Value=[math]::Max(0d,$raw); Raw=$raw; Recoverable=$recoverable; Claims=$claims; Rows=@()}
    }
    $s = $turns[$id]
    $basis = @(Get-AuditOperatingRows $id -Freeze:$Freeze)
    $otherAssetsNet = $retainedOpening
    if ($SettleDividend) { $otherAssetsNet += 12.6d }
    $cash = $cashReserve
    $previousWc = $openingWc
    $fixedAssets = $openingCapital
    $divestAssets = $saleBook
    $debt = $carryingDebt
    $book = $cash + $previousWc + $fixedAssets + $divestAssets + $otherAssetsNet - $debt
    $startingBook = $book
    $remainingCredits = $inputs.TaxCredits
    $unusedAdvance = $inputs.AdvanceCorteva
    $remainingFactor = 1d
    $earningPv = 0d
    $previousSales = $salesAtYearZero
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($j=0; $j -lt 10; $j++) {
        $row = $basis[$j]
        $debtAtStart = $debt
        $coupon = $inputs.FinancingCost + $s.InterestShift
        if ($j -eq 0) { $coupon = $inputs.OpeningCoupon }
        $int = $coupon * $debtAtStart
        $preTax = $row.Ebit - $int
        $grossTax = [math]::Max(0d, $preTax) * $taxRate
        $use = 0d
        if ($j -lt 8) { $use = [math]::Min($remainingCredits, 0.45d * $grossTax) }
        $remainingCredits -= $use
        $tax = $grossTax - $use
        $ni = $preTax - $tax - $historicalMinority
        $movement = $row.WC - $previousWc
        $project = $inputs.OtherLongTermReinvestment * $row.Revenue
        if ($id -eq 'C' -and $j -ge 8) { $project *= (10d - $j) / 3d }
        $transition = $restructuringCash[$j] * $s.Scale
        $claims = $legacyRunoff[$j] * $inputs.LegacyCash
        $delivery = $launchConsumption.BC[$j] * $inputs.AdvanceCorteva
        if ($id -eq 'C') { $delivery = $launchConsumption.C[$j] * $inputs.AdvanceCorteva }
        $proceeds = 0d
        $assetRemoved = 0d
        if ($j -eq 0) {
            $transition = $nextYearShare * $transition + $quarterStub * $inputs.Q4Restructuring
            $proceeds = $inputs.IndiaCash + $inputs.StineCash
            $assetRemoved = $divestAssets
        }
        $physicalInvestment = $row.Capex - $row.DA + $movement + $project
        $otherReinvest = $project + $transition + $claims + $delivery - $proceeds
        $netInvestment = $row.Capex - $row.DA + $movement + $otherReinvest
        $undrawnOwnerFlow = $ni + $row.DA - $row.Capex - $movement - $otherReinvest
        $sweep = $inputs.DebtSweep * [math]::Max(0d, $undrawnOwnerFlow - $proceeds)
        $repay = [math]::Min([math]::Max(0d, $debtAtStart - $s.DebtFloor),
            $proceeds + [math]::Max($s.Cure[$j], $sweep))
        $draw = 0d
        if (!$NoNewDebt -and $j -ge 2 -and $j -le 5) {
            $draw = [math]::Min(75d, $s.NewFunding * [math]::Max(0d, $physicalInvestment))
        }
        $debt = $debtAtStart - $repay + $draw
        $owner = $undrawnOwnerFlow + $draw - $repay
        $remainingFactor *= 1d + $discountRate
        $pv = $owner / $remainingFactor
        $earningPv += $pv
        $fixedAssets += $row.Capex + $project - $row.DA
        $otherAssetsNet += $claims + $delivery
        $divestAssets -= $assetRemoved
        $unusedAdvance -= $delivery
        $netAssets = $cash + $row.WC + $fixedAssets + $divestAssets + $otherAssetsNet
        $book += $ni - $transition + $proceeds - $assetRemoved - $owner
        $errors = @(($netAssets - $debt - $book),
            ($row.Ar + $row.Inventory - $row.Payables + $row.OtherCore - $row.WC),
            ($row.Legacy + $row.Existing + $row.Partner + $row.Launch - $row.Revenue),
            ($ni - $netInvestment + $draw - $repay - $owner))
        foreach ($errorAmount in $errors) {
            if ([math]::Abs($errorAmount) -gt 0.000000001d) { throw "Roll test failed: $id P$($j+1), $errorAmount" }
        }
        $extra = [ordered]@{
            Growth=$row.Revenue/$previousSales-1d; Margin=$row.Ebit/$row.Revenue; Ebitda=$row.Ebit+$row.DA
            Interest=$int; Tax=$tax; Credit=$use; NI=$ni; WCInvestment=$movement; OtherInvestment=$otherReinvest
            NetBorrowing=$draw-$repay; OwnerCF=$owner; Pv=$pv; Capital=$fixedAssets; OtherNet=$otherAssetsNet
            Held=$divestAssets; Cash=$cash; NetAssets=$netAssets; Debt=$debt; Equity=$book; DebtOpening=$debtAtStart
            LoanDraw=$draw; PrincipalRepay=$repay; Claims=$claims; Restructure=$transition; AdvanceConsumed=$delivery
            DeferredAdvance=$unusedAdvance; SaleProceeds=$proceeds; GrowthOutlay=$project; Discount=$remainingFactor
        }
        foreach ($name in $extra.Keys) { $row | Add-Member -NotePropertyName $name -NotePropertyValue $extra[$name] }
        $rows.Add($row)
        $previousWc = $row.WC
        $previousSales = $row.Revenue
    }
    $close = $rows[9]
    $tebit = $close.Ebit * (1d + $g)
    $tinterest = $debt * ($inputs.FinancingCost + $s.InterestShift)
    $tpretax = $tebit - $tinterest
    $tni = $tpretax - [math]::Max(0d, $tpretax) * $taxRate - $historicalMinority * (1d + $g)
    $nopat = $tebit * (1d - $taxRate)
    $tnet = $nopat * ($g / $discountRate)
    $tloan = 0d
    if (!$NoNewDebt) { $tloan = $tnet * $L }
    $terminalCash = $tni - $tnet + $tloan
    $terminal = $terminalCash / ($discountRate - $g)
    $terminalPv = $terminal / $remainingFactor
    $raw = ($earningPv + $terminalPv + $cashPremium) / $shares
    [pscustomobject]@{
        ID=$id; Value=[math]::Max(0d,$raw); Raw=$raw; Rows=$rows.ToArray()
        OpeningBook=$startingBook; PvExplicit=$earningPv; PvTerminal=$terminalPv; TerminalValue=$terminal
        TerminalDiscount=$remainingFactor; TerminalSales=$close.Revenue*(1d+$g); TerminalEbit=$tebit
        TerminalInterest=$tinterest; TerminalNopat=$nopat; TerminalNi=$tni; TerminalInvestment=$tnet
        TerminalBorrow=$tloan; TerminalCashFlow=$terminalCash; R=$discountRate
    }
}

$baseline = @(foreach ($id in $ids) { Invoke-Audit $id })
$fixed = @(foreach ($id in $ids) { Invoke-Audit $id -FaceRecovery -SettleDividend })
$sens = @(foreach ($id in $ids) {
    [pscustomobject]@{
        ID=$id; LowRate=(Invoke-Audit $id ($r - 0.01d) -FaceRecovery -SettleDividend).Value
        HighRate=(Invoke-Audit $id ($r + 0.01d) -FaceRecovery -SettleDividend).Value
        NoBorrow=(Invoke-Audit $id -FaceRecovery -SettleDividend -NoNewDebt).Value
        NoFade=(Invoke-Audit $id -FaceRecovery -SettleDividend -Freeze).Value
    }
})
$probabilityTotal = 0d
$weighted = 0d
$names = @{ A='Channel Repair'; B='Partner-led Adoption'; C='Generic Displacement'; D='Creditor Restructuring' }
$finalTable = @(foreach ($line in $fixed) {
    $p = $refutedProbabilities[$line.ID]
    if ($p -ge 0.10d -and $p % 0.05d -ne 0d) { throw 'Probability step failed' }
    $probabilityTotal += $p
    $cents = [decimal]::Round($line.Value,2)
    $weighted += $p * $cents
    [pscustomobject][ordered]@{ name=$names[$line.ID]; probability=$p; fair_value=$cents }
})
if ([math]::Abs($probabilityTotal - 1d) -gt 0.000000001d) { throw 'Probabilities do not sum to one' }

# Verify the original model outputs only after completing the independent runs.
$oldRows = @(Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv'))
$compareFields = @('Revenue','Cogs','Sga','Rd','Sbc','Environmental','Ebit','Interest','Tax','NI','DA',
    'Capex','WCInvestment','OtherInvestment','NetBorrowing','OwnerCF','Pv','Ar','Inventory','Payables',
    'OtherCore','WC','Capital','OtherNet','Held','Cash','NetAssets','Debt','Equity')
if ($oldRows.Count -ne 30) { throw 'Unexpected original row count' }
$checks = 0
foreach ($line in $baseline) {
    foreach ($row in $line.Rows) {
        $old = $oldRows | Where-Object { $_.ID -eq $row.ID -and [int]$_.Period -eq $row.Period }
        foreach ($field in $compareFields) {
            if ([math]::Abs([decimal]$old.$field - [decimal]$row.$field) -gt 0.000000001d) {
                throw "Mismatched original output $($row.ID) $($row.Period) $field"
            }
            $checks++
        }
    }
}
$serial = ConvertTo-Json -InputObject $finalTable -Depth 3
$decoded = ConvertFrom-Json -InputObject $serial
if ($decoded.Count -ne $finalTable.Count) { throw 'Wrong JSON length' }
for ($j=0; $j -lt $decoded.Count; $j++) {
    $actual = $decoded[$j]
    $expected = $finalTable[$j]
    if (($actual.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $actual.name -cne $expected.name -or [decimal]$actual.probability -ne $expected.probability -or
        [decimal]$actual.fair_value -ne $expected.fair_value) { throw 'JSON verification failed' }
}
'Opening cash {0:F8}, working capital {1:F8}, L {2:F12}, excess {3:F2}, r {4:F4}' -f $openingCash,$openingWc,$L,$cashPremium,$r
$baseline | Format-Table ID,Value,Raw,OpeningBook,PvExplicit,PvTerminal,TerminalInvestment,TerminalBorrow
$fixed | Format-Table ID,Value,Raw,OpeningBook,PvExplicit,PvTerminal,TerminalInvestment,TerminalBorrow
$sens | Format-Table
'Weighted using printed values: {0:F2} (unrounded {1:F4})' -f $weighted,$weighted
'Matched {0} original numerical schedule cells' -f $checks
$serial
if ($Export) {
    $baseline | Select-Object * -ExcludeProperty Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-original-values.csv') -NoTypeInformation
    $fixed | Select-Object * -ExcludeProperty Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $fixed.Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $sens | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
}
