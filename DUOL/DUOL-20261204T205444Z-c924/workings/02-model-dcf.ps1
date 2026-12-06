param([string]$Assumption, [decimal]$Level, [switch]$CheckRanges, [switch]$ExportSchedules)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$r = $treasury + $erp
$knownFactor = (1d + .1d) * (1d + .1d)
if ($knownFactor -ne 1.21d -or [decimal]::Round(100d / $knownFactor, 6) -ne 82.644628d) {
    throw 'Known decimal discount calculation failed.'
}
$probabilitySum = 0d
foreach ($probability in $probabilities.Values) { $probabilitySum += $probability }
if ($probabilitySum -ne 1d) { throw 'Probability sum.' }
if ($Assumption) {
    if (!$levers.Contains($Assumption)) { throw "Unknown assumption $Assumption" }
    $levers[$Assumption] = $Level
}

function Read-Anchors([string]$Raw) {
    foreach ($line in $Raw.Trim() -split '\r?\n') {
        $numbers = @($line.Trim() -split '\s+' | ForEach-Object {
            [decimal]::Parse($_, [Globalization.CultureInfo]::InvariantCulture)
        })
        [pscustomobject]@{ Year=[int]$numbers[0]; Values=$numbers[1..($numbers.Count - 1)] }
    }
}
function Get-Anchor($Rows, [int]$Year) {
    $previous = $Rows[0]
    foreach ($next in $Rows) {
        if ($next.Year -eq $Year) { return $next.Values }
        if ($next.Year -gt $Year) {
            $fraction = [decimal]($Year - $previous.Year) / [decimal]($next.Year - $previous.Year)
            for ($i = 0; $i -lt $next.Values.Count; $i++) {
                $previous.Values[$i] + ($next.Values[$i] - $previous.Values[$i]) * $fraction
            }
            return
        }
        $previous = $next
    }
    return $previous.Values
}
function Get-WorkingCapital($Sheet) {
    $Sheet.Cash + $Sheet.AR + $Sheet.DCR + $Sheet.Prepaid - $Sheet.AP - $Sheet.Accrued - $Sheet.Deferred
}
function Get-Components($Numbers) {
    $mau, $attach, $yield, $impressions, $ecpm, $buyers, $orders, $orderPrice, $tests, $testPrice, $residual = $Numbers
    $paying = $mau * $attach
    @{
        MAU=$mau; Payers=$paying; Sub=$paying * $yield; Ad=($mau - $paying) * $impressions * $ecpm / 1000d
        Test=$tests * $testPrice; Tests=$tests; IAP=$mau * $buyers * $orders * $orderPrice; Other=$residual
    }
}
function Get-OpenBalance($Levers) {
    $cashFloor = $Levers.OpCash
    $netQ4WC = $q4.AR + $q4.DCR + $q4.Prepaid - $q4.AP - $q4.Accrued - $q4.Deferred
    $q4EBIT = $q4.Ada - $q4Sbc - $q4.DA - $q4.Adjustment
    $q4OldOwner = $q4EBIT - $q4.CashTax + $q4.DA - $q4.Capex - $netQ4WC
    $elapsed = [decimal]($valuationDate - [datetime]'2026-09-30').Days /
        [decimal]([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
    $cashMove = ($q4OldOwner + $q4Sbc + $q4.Interest) * $elapsed - $incrementalBuybackCash
    $sheet = @{
        Cash=$cashFloor; AR=$historic.AR + $q4.AR * $elapsed
        DCR=$historic.DCR + $q4.DCR * $elapsed; Prepaid=$historic.Prepaid + $q4.Prepaid * $elapsed
        AP=$historic.AP + $q4.AP * $elapsed; Accrued=$historic.Accrued + $q4.Accrued * $elapsed
        Deferred=$historic.Deferred + $q4.Deferred * $elapsed
        PPE=$historic.PPE + ($q4.Capex * .75d - $q4.DA * .48d) * $elapsed
        Intan=$historic.Intan + ($q4.Capex * .25d - $q4.DA * .52d) * $elapsed
        Goodwill=$historic.Goodwill; ROU=$historic.ROU; Lease=$historic.Lease
        Restricted=$historic.Restricted; FixedOther=$historic.FixedOther; Debt=$historic.Debt;
        TaxPool=$Levers.TaxPool
    }
    $sheet.Assets = $sheet.Cash + $sheet.AR + $sheet.DCR + $sheet.Prepaid + $sheet.PPE + $sheet.Intan +
        $sheet.Goodwill + $sheet.ROU + $sheet.Restricted + $sheet.FixedOther + $sheet.TaxPool
    $sheet.Liabilities = $sheet.Deferred + $sheet.AP + $sheet.Accrued + $sheet.Lease + $sheet.Debt
    $sheet.Equity = $sheet.Assets - $sheet.Liabilities
    $sheet.Excess = $historic.Cash + $cashMove - $cashFloor
    $sheet.WC = Get-WorkingCapital $sheet
    $sheet.Q4EBIT = $q4EBIT
    $sheet.Q4CashGeneration = $q4OldOwner + $q4Sbc + $q4.Interest
    $sheet.ActualCashMove = $cashMove
    $sheet.Stub = 1d - $elapsed
    $sheet
}

$language = @{}
$costs = @{}
foreach ($id in @('A','C','E')) {
    $language[$id] = @(Read-Anchors $languageInput[$id])
    $costs[$id] = @(Read-Anchors $costInput[$id])
}
$adjacent = @(Read-Anchors $adjacentInput)
$horizon = @{A=20; B=20; C=10; E=10}
$preFade = @{A=10; B=10; C=5; E=6}
$historicIC = $historic.Equity + $historic.Debt - ($historic.Cash - $minimumCash) -
    ($historic.DTA + $historic.TaxAR - $historic.TaxAP - $historic.DTL)
$debtShare = $historic.Debt / $historicIC

function Get-OperatingFlows([string]$Id, [int]$Year, $Levers) {
    $coreId = $Id
    if ($Id -eq 'B') { $coreId = 'A' }
    $use = @(Get-Anchor $language[$coreId] $Year)
    $cost = @(Get-Anchor $costs[$coreId] $Year)
    $y10Weight = [Math]::Min(1d,[decimal]($Year - 1) / 9d)
    $longWeight = [decimal]($Year - 1) / [decimal]($horizon[$Id] - 1)
    if ($coreId -eq 'A') {
        $use[0] *= 1d + ($Levers.CoreReach / 420d - 1d) * $y10Weight
        $use[1] += ($Levers.CoreAttach - .115d) * $y10Weight
        $use[2] *= 1d + ($Levers.CoreYield / 89d - 1d) * $y10Weight
        $cost[6] += ($Levers.ProductRD - .18d) * $longWeight
        $cost[9] += ($Levers.CoreSBC - .09d) * $longWeight
    } elseif ($Id -eq 'C') {
        $use[0] *= 1d + ($Levers.SubstitutionReach / 135d - 1d) * $y10Weight
    } else {
        $use[0] *= 1d + ($Levers.DistributionReach / 205d - 1d) * $y10Weight
    }
    $use[4] *= 1d + ($Levers.AdYield / 3.82d - 1d) * $y10Weight
    $use[5] *= 1d + ($Levers.IAPBuyers / .040d - 1d) * $y10Weight
    $use[8] *= 1d + ($Levers.TestVolume - 1d) * $y10Weight
    $use[9] *= 1d + ($Levers.TestPrice / 72d - 1d) * $y10Weight
    $core = Get-Components $use
    $total = $core.Clone()
    $adjacentRevenue = 0d
    if ($Id -eq 'B') {
        $newUse = @(Get-Anchor $adjacent $Year)
        $newUse[0] *= 1d + ($Levers.AdjacentReach / 170d - 1d) * $y10Weight
        $newUse[1] += ($Levers.AdjacentAttach - .10d) * $y10Weight
        $newUse[2] *= 1d + ($Levers.AdjacentYield / 85d - 1d) * $y10Weight
        $new = Get-Components $newUse
        foreach ($key in $core.Keys) { $total[$key] += $new[$key] }
        $adjacentRevenue = $new.Sub + $new.Ad + $new.IAP
    }
    $paymentRate = $cost[0] + ($Levers.Billing - .145d) * $longWeight
    $hostingRate = $cost[1] * (1d + ($Levers.Hosting / .64d - 1d) * $longWeight)
    $aiRate = $cost[2] * (1d + ($Levers.AI / .37d - 1d) * $longWeight)
    $supportRate = $cost[3] * (1d + ($Levers.Support / .158d - 1d) * $longWeight)
    $revenue = $total.Sub + $total.Ad + $total.Test + $total.IAP + $total.Other
    $expense = @{
        Processing=($total.Sub + $total.IAP) * $paymentRate
        Hosting=$total.MAU * $hostingRate; AI=$total.MAU * $aiRate; Support=$total.MAU * $supportRate
        Ads=$total.Ad * $cost[4]; Test=$total.Tests * $cost[5]
        RD=$revenue * $cost[6] + $adjacentRevenue * $Levers.AdjacentRD
        Sales=$revenue * ($cost[7] + ($Levers.Sales - .122d) * $longWeight)
        Admin=$revenue * ($cost[8] + ($Levers.Admin - .086d) * $longWeight)
        SBC=$revenue * $cost[9]; DA=$revenue * ($cost[10] + ($Levers.Amort - .013d) * $longWeight)
    }
    $capexRatio = ($cost[11] + $cost[12]) * (1d + ($Levers.Capex / .019d - 1d) * $longWeight)
    $acqRatio = $cost[13] * (1d + ($Levers.Acquisitions / .002d - 1d) * $longWeight)
    $deferRatio = $cost[14] + ($Levers.Deferred - .44d) * $longWeight
    $arRatio = $cost[15] + ($Levers.AR - .112d) * $longWeight
    $directCost = $expense.Processing + $expense.Hosting + $expense.AI + $expense.Support + $expense.Ads + $expense.Test
    $ebit = $revenue - $directCost - $expense.RD - $expense.Sales - $expense.Admin - $expense.SBC - $expense.DA
    @{
        Revenue=$revenue; CoreMau=$core.MAU; NewMau=$total.MAU - $core.MAU; Payers=$total.Payers
        Sub=$total.Sub; Ad=$total.Ad; IAP=$total.IAP; Other=$total.Other; Test=$total.Test
        EBIT=$ebit; SBC=$expense.SBC; DA=$expense.DA; Capex=$revenue * $capexRatio
        OtherInvest=$revenue * $acqRatio; PhysicalShare=$cost[11] / ($cost[11] + $cost[12])
        PaymentRate=$paymentRate; DeferRatio=$deferRatio; ARRatio=$arRatio
        Direct=$directCost; Expense=$expense
    }
}

function Get-GoingConcern([string]$Id, $Levers, [decimal]$Rate, [switch]$NoBorrow, [switch]$Freeze) {
    $opening = Get-OpenBalance $Levers
    $prev = $opening
    $priorRevenue = 899.428d + 322d
    $factor = 1d
    $pv = 0d
    $rows = [Collections.Generic.List[object]]::new()
    $activeDebtShare = $debtShare
    if ($NoBorrow) { $activeDebtShare = 0d }
    for ($year = 1; $year -le $horizon[$Id]; $year++) {
        $fiscal = Get-OperatingFlows $Id $year $Levers
        $flows = $fiscal.Clone()
        if ($year -eq 1) {
            $year1Portion = 1d - $q4Fraction2027 * $opening.Stub
            foreach ($key in @('Sub','Ad','Test','IAP','Other')) {
                $flows[$key] = $fiscal[$key] * $year1Portion + $q4[$key] * $opening.Stub
            }
            $flows.Revenue = $flows.Sub + $flows.Ad + $flows.Test + $flows.IAP + $flows.Other
            $flows.EBIT = $fiscal.EBIT * $year1Portion + $opening.Q4EBIT * $opening.Stub
            $flows.SBC = $fiscal.SBC * $year1Portion + $q4Sbc * $opening.Stub
            $flows.DA = $fiscal.DA * $year1Portion + $q4.DA * $opening.Stub
            $flows.Capex = $fiscal.Capex * $year1Portion + $q4.Capex * $opening.Stub
            $flows.OtherInvest = $fiscal.OtherInvest * $year1Portion + $q4.OtherReinvestment * $opening.Stub
        }
        $rev = $flows.Revenue
        $deferred = $flows.Sub * $fiscal.DeferRatio + $flows.Test * .15d
        $bs = @{
            Cash=$rev * $cashPct * $Levers.OpCash / 60d; AR=$rev * $fiscal.ARRatio
            DCR=$deferred * .20d * (.75d + .25d * $fiscal.PaymentRate / .176d)
            Prepaid=$rev * .024d; AP=$fiscal.Direct * .043d; Accrued=$rev * .058d
            Deferred=$deferred; Goodwill=$prev.Goodwill + $flows.OtherInvest; ROU=$opening.ROU
            Lease=$opening.Lease; Restricted=$opening.Restricted; FixedOther=$opening.FixedOther
        }
        if ($Freeze -and $year -gt $preFade[$Id]) {
            $fixed = $rows[$preFade[$Id] - 1]
            $scale = $rev / $fixed.Revenue
            $flows.EBIT = $fixed.EBIT * $scale
            $flows.Capex = $fixed.Capex * $scale
            $flows.DA = $fixed.DA * $scale
            foreach ($key in @('Cash','AR','DCR','Prepaid','AP','Accrued','Deferred')) {
                $bs[$key] = $fixed.$key * $scale
            }
        }
        $netFixedInvestment = $flows.Capex - $flows.DA
        $bs.PPE = $prev.PPE + $netFixedInvestment * $fiscal.PhysicalShare
        $bs.Intan = $prev.Intan + $netFixedInvestment * (1d - $fiscal.PhysicalShare)
        if ($bs.PPE -lt 0d -or $bs.Intan -lt 0d) { throw "Negative fixed asset balance, $Id year $year" }
        $bs.WC = Get-WorkingCapital $bs
        $deltaWC = $bs.WC - $prev.WC
        $netInvest = $flows.Capex - $flows.DA + $deltaWC + $flows.OtherInvest
        $borrowed = $activeDebtShare * $netInvest
        $bs.Debt = $prev.Debt + $borrowed
        $interest = $prev.Debt * $treasury
        $pretax = $flows.EBIT - $interest
        $bookTax = [Math]::Max(0d, $pretax * $Levers.Tax)
        $availableTaxOffset = [Math]::Max(0d, $bookTax - $pretax * $cashTaxFloor)
        $taxUsed = [Math]::Min($prev.TaxPool, [Math]::Min($taxUseCeiling, $availableTaxOffset))
        $bs.TaxPool = $prev.TaxPool - $taxUsed
        $cashTax = $bookTax - $taxUsed
        $netIncome = $pretax - $bookTax
        $cashIncome = $pretax - $cashTax
        $ownerCF = $cashIncome - $netInvest + $borrowed
        $bs.Assets = $bs.Cash + $bs.AR + $bs.DCR + $bs.Prepaid + $bs.PPE + $bs.Intan + $bs.Goodwill +
            $bs.ROU + $bs.Restricted + $bs.FixedOther + $bs.TaxPool
        $bs.Liabilities = $bs.AP + $bs.Accrued + $bs.Deferred + $bs.Lease + $bs.Debt
        $bs.Equity = $prev.Equity + $netIncome - $ownerCF
        $balanceError = $bs.Assets - $bs.Liabilities - $bs.Equity
        if ([Math]::Abs($balanceError) -gt .0000001d) { throw "Operating balance sheet, $Id year $year, $balanceError" }
        $factor *= 1d + $Rate
        $pv += $ownerCF / $factor
        $expense = $fiscal.Expense
        $rows.Add([pscustomobject]@{
            ID=$Id; Year=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Revenue=$rev; Growth=$rev / $priorRevenue - 1d; MAU=$fiscal.CoreMau; NewMAU=$fiscal.NewMau
            Payers=$fiscal.Payers; Sub=$flows.Sub; Ad=$flows.Ad; Test=$flows.Test; IAP=$flows.IAP; Other=$flows.Other
            EBIT=$flows.EBIT; Margin=$flows.EBIT / $rev; SBC=$flows.SBC; DA=$flows.DA; Capex=$flows.Capex
            OperatingCash=$bs.Cash; Cash=$bs.Cash; AR=$bs.AR; DCR=$bs.DCR; Prepaid=$bs.Prepaid
            AP=$bs.AP; Accrued=$bs.Accrued; Deferred=$bs.Deferred; PPE=$bs.PPE; Intan=$bs.Intan
            Goodwill=$bs.Goodwill; TaxAsset=$bs.TaxPool; ROU=$bs.ROU; Lease=$bs.Lease; Restricted=$bs.Restricted
            FixedOther=$bs.FixedOther; Assets=$bs.Assets; Liabilities=$bs.Liabilities; Equity=$bs.Equity
            WC=$bs.WC; dWC=$deltaWC; OtherInvest=$flows.OtherInvest; Debt=$bs.Debt; Borrowed=$borrowed
            OwnerCF=$ownerCF; Interest=$interest; BookTax=$bookTax; CashTax=$cashTax; NetIncome=$netIncome
            CashIncome=$cashIncome; PV=$ownerCF / $factor; BalanceError=$balanceError
            FiscalProcessing=$expense.Processing; FiscalHosting=$expense.Hosting; FiscalAI=$expense.AI
            FiscalSupport=$expense.Support; FiscalAds=$expense.Ads; FiscalTest=$expense.Test
            FiscalRD=$expense.RD; FiscalSales=$expense.Sales; FiscalAdmin=$expense.Admin; FiscalRevenue=$fiscal.Revenue
        })
        $priorRevenue = $rev
        $prev = $bs
    }
    $g = $Levers.MatureGrowth
    if ($g -ge $Rate) { throw 'Terminal growth exceeds discount rate.' }
    # No surviving company-wide moat is underwritten beyond each path's explicit horizon.
    $roc = $Rate
    $last = $rows[$rows.Count - 1]
    $terminalRevenue = $last.Revenue * (1d + $g)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalNOPAT = $terminalEBIT * (1d - $Levers.Tax)
    $terminalNetIncome = $terminalNOPAT - $last.Debt * $treasury * (1d - $Levers.Tax)
    $terminalReinvestment = $g / $roc * $terminalNOPAT
    $terminalOwnerCF = $terminalNetIncome - $terminalReinvestment + $activeDebtShare * $terminalReinvestment
    $tv = $terminalOwnerCF / ($Rate - $g)
    $pvTV = $tv / $factor
    $unfloored = ($pv + $pvTV + $opening.Excess) / $shares
    [pscustomobject]@{
        ID=$Id; Share=[Math]::Max(0d,$unfloored); Unfloored=$unfloored; PVFlows=$pv; PVTerminal=$pvTV
        Excess=$opening.Excess; TerminalRevenue=$terminalRevenue; TerminalNOPAT=$terminalNOPAT
        TerminalNI=$terminalNetIncome; TerminalReinvestment=$terminalReinvestment
        TerminalOwnerCF=$terminalOwnerCF; TV=$tv; R=$roc; ReinvestmentShare=$g / $roc
        Opening=$opening; Rows=$rows
    }
}

function Get-Failure([decimal]$Rate) {
    $assets = $recover.Cash + $recover.AR + $recover.PPESale + $recover.IPSale
    $claims = $recover.Refunds + $recover.OtherTrade + $recover.LeaseExit + $recover.WindDown
    $factor = 1d
    for ($y=1; $y -le $recover.FailureYear; $y++) { $factor *= 1d + $Rate }
    $raw = ($assets - $claims) / $factor / $shares
    [pscustomobject]@{ ID='D'; Share=[Math]::Max(0d,$raw); Unfloored=$raw; Assets=$assets; Claims=$claims }
}
function Get-OutcomeValues($Levers, [decimal]$Rate) {
    foreach ($id in @('A','B','C','E')) { Get-GoingConcern $id $Levers $Rate }
    Get-Failure $Rate
}
function Get-WeightedValue($Outcomes) {
    $value = 0d
    foreach ($outcome in $Outcomes) { $value += $probabilities[$outcome.ID] * $outcome.Share }
    $value
}

$results = @(Get-OutcomeValues $levers $r)
$weighted = Get-WeightedValue $results
$open = $results[0].Opening
"Discount rate=$r ($treasury + $erp). Growth=$($levers.MatureGrowth). Shares=$shares. Debt share=$debtShare."
"Historical September GAAP operating invested capital=$historicIC. Excess=$($open.Excess). Pre-date cash move=$($open.ActualCashMove). Q4 EBIT=$($open.Q4EBIT)."
"Weighted USD/share=$weighted."
$summary = foreach ($case in $results) {
    $minus = $null
    $plus = $null
    $without = $case
    $frozen = $case
    if ($case.ID -eq 'D') {
        $minus = Get-Failure ($r - .01d)
        $plus = Get-Failure ($r + .01d)
    } else {
        $minus = Get-GoingConcern $case.ID $levers ($r - .01d)
        $plus = Get-GoingConcern $case.ID $levers ($r + .01d)
        $without = Get-GoingConcern $case.ID $levers $r -NoBorrow
        $frozen = Get-GoingConcern $case.ID $levers $r -Freeze
    }
    [pscustomobject]@{
        ID=$case.ID; Probability=$probabilities[$case.ID]; Share=$case.Share; Unfloored=$case.Unfloored
        PVFlows=$case.PVFlows; PVTerminal=$case.PVTerminal; Excess=$case.Excess
        Minus100=$minus.Share; Plus100=$plus.Share; NoBorrow=$without.Share; Freeze=$frozen.Share
    }
}
$summary | Format-Table -AutoSize

if ($CheckRanges) {
    $sensitivities = foreach ($name in $ranges.Keys) {
        $adjusted = @{}
        foreach ($key in $levers.Keys) { $adjusted[$key] = $levers[$key] }
        $low, $high = $ranges[$name]
        $adjusted[$name] = $low
        $valueLow = Get-WeightedValue @(Get-OutcomeValues $adjusted $r)
        $adjusted[$name] = $high
        $valueHigh = Get-WeightedValue @(Get-OutcomeValues $adjusted $r)
        [pscustomobject]@{
            Assumption=$name; Base=$levers[$name]; Low=$low; High=$high
            LowShare=$valueLow; HighShare=$valueHigh; Swing=[Math]::Abs($valueHigh - $valueLow)
        }
    }
    $sensitivities | Sort-Object Swing -Descending | Format-Table -AutoSize
}

if ($ExportSchedules) {
    $summary | Export-Csv (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
    $results | Where-Object ID -ne 'D' | ForEach-Object {
        $_.Rows | Export-Csv (Join-Path $PSScriptRoot "02-model-$($_.ID)-schedule.csv") -NoTypeInformation
    }
    $results | Select-Object ID,TerminalRevenue,TerminalNOPAT,TerminalNI,TerminalReinvestment,TerminalOwnerCF,TV,R,ReinvestmentShare |
        Export-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation
    if ($CheckRanges) {
        $sensitivities | Sort-Object Swing -Descending | Export-Csv (Join-Path $PSScriptRoot '02-model-ranges.csv') -NoTypeInformation
    }
}
