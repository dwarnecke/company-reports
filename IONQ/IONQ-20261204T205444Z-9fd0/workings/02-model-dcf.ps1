param([ValidateSet('Report','Rank','Both')] [string]$Mode = 'Both', [switch]$BeforeEvidence)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-Inputs($names, $values) {
    $item = @{}
    for ($i = 0; $i -lt $names.Count; $i++) { $item[$names[$i]] = [decimal]$values[$i] }
    return $item
}

function Get-Revenue($inputRow, $assumptions, [int]$period) {
    $adoption = [Math]::Min([decimal]1, [decimal]$period / 10)
    $system = $inputRow.Systems * $inputRow.SystemPrice
    $system *= 1 + ($assumptions.SystemPrice - 1) * $adoption
    $usage = $inputRow.ComputeEstates * $inputRow.UseRate
    $usage *= 1 + ($assumptions.MatureQuantumUse - 1) * $adoption
    $security = $inputRow.SecurityEstates * $inputRow.SecurityRate
    $security *= 1 + ($assumptions.MatureSecurity - 1) * $adoption
    $adj = $inputRow.Adjacent * (1 + ($assumptions.OtherAdj - 1) * $adoption)
    return [ordered]@{
        System = $system
        Use = $usage
        Program = $inputRow.Programs
        Adjacent = $adj
        Security = $security
        Wafer = $inputRow.Wafers * $inputRow.WaferPrice
        Development = $inputRow.Development
        Tools = $inputRow.Tools
    }
}

function Get-Sum($values) {
    $sum = [decimal]0
    foreach ($v in $values) { $sum += [decimal]$v }
    return $sum
}

function Get-GrossCost($rev, $costs, $assumptions, $period) {
    $mature = [Math]::Min([decimal]1, [decimal]$period / 10)
    $computeCost = $rev.System * $costs.HwCost + $rev.Use * ($costs.UseCost + $assumptions.MatureQuantumCost * $mature) + $rev.Program * $costs.ProgCost
    $adjCost = $rev.Adjacent * $costs.AdjCost + $rev.Security * $costs.SecCost
    $fabCost = $rev.Wafer * ($costs.WaferCost + $assumptions.FoundryEconomics) + $rev.Development * ($costs.DevCost + $assumptions.FoundryEconomics) + $rev.Tools * $costs.ToolCost + $costs.FabFixed
    return @($computeCost, $adjCost, $fabCost)
}

function Get-CashTaxes([decimal]$pretax, [decimal]$nol, [decimal]$credit, [bool]$terminal) {
    $taxPaid = $usedNol = $usedCredit = $addedNol = [decimal]0
    if ($pretax -gt 0) {
        $taxPaid = $pretax * $taxRate
        if (!$terminal) {
            $usedNol = [Math]::Min($nol, [Math]::Min($annualNolLimit, $pretax * $taxableShare))
            $taxPaid -= $usedNol * $federalRate
            $usedCredit = [Math]::Min($credit, [Math]::Min($annualCreditLimit, $taxPaid * [decimal]0.50))
            $taxPaid -= $usedCredit
        }
    } elseif (!$terminal) {
        $addedNol = -$pretax * $lossEligibleShare
    }
    return @($taxPaid, ($nol + $addedNol - $usedNol), ($credit - $usedCredit))
}

function Get-Path($id, $assumptions, [decimal]$rate, [bool]$noBorrow, [bool]$holdRatios) {
    $excessAssets = $reportedLiquidity + $offering - $assumptions.StubUse - $minimumCash + $assumptions.StrategicValue - $openingPension
    if ($id -eq 'D') {
        # End of P4. The cash balance reflects the assumed burn and shutdown spending to that date.
        # Fair recoveries and claims are case judgments in the same enterprise perimeter.
        $liquidation = [ordered]@{
            RemainingCash=300; Strategic=75; ReceivablesAndInventory=145; PlantAndTools=360
            TransferableContractsAndIP=220; DebtAndFinanceLease=-125; OtherSeniorAndTrade=-465
            ShutdownAndCustomerClaims=-545; OtherPriorityAndMinority=-45
        }
        $signedRecovery = Get-Sum $liquidation.Values
        $factor = [decimal]1
        for ($i = 1; $i -le 4; $i++) { $factor *= 1 + $rate }
        return [pscustomobject]@{
            Id=$id; Price=[Math]::Max([decimal]0, $signedRecovery / $factor / $shares)
            Unfloored=$signedRecovery / $factor / $shares; Liquidation=$liquidation
            PriceEquity=[Math]::Max([decimal]0, $signedRecovery / $factor)
            RawEquity=$signedRecovery / $factor; PvFlows=[decimal]0; PvTerminal=[decimal]0
            Excess=[decimal]0; PreFade=0; Rows=@()
        }
    }

    $horizon = $revenuePlan[$id].Count + 1
    $perpetualReturn = $rate
    if ($id -eq 'A') { $perpetualReturn = $assumptions.DurableReturn }
    $ratio = $assumptions.LongGrowth / $perpetualReturn
    $leverage = $L
    if ($noBorrow) { $leverage = [decimal]0 }

    $plant = $openingPlatformPpe
    $fab = $openingFoundryPpe
    $software = $openingSoftware
    $intang = $openingIntangible - $openingSoftware
    $goodwill = $openingGoodwill
    $otherAssets = $openingOtherNetOperating
    $otherLiabilities = $openingPension
    $wc = $openingWc
    $debt = $openingDebt
    $nol = $assumptions.Nols
    $credit = $initialCredit
    $bookEquity = $minimumCash + $wc + $plant + $fab + $software + $intang + $goodwill + $otherAssets - $otherLiabilities - $debt
    $factor = [decimal]1
    $pvFlows = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $priorSales = [decimal]0
    $lock = $null
    for ($p = 1; $p -le $horizon; $p++) {
        if ($p -eq 1) {
            $fQ4 = $restOfQ4Days / $q4Days
            $fFY27 = $fy27DaysInP1 / $fy27Days
            $q = Get-Revenue (Get-Inputs $revColumns $q4Revenue) $assumptions $p
            $y = Get-Revenue (Get-Inputs $revColumns $fy27Revenue) $assumptions $p
            $qc = Get-Inputs $costColumns $q4Costs
            $yc = Get-Inputs $costColumns $fy27Costs
            $qGross = Get-GrossCost $q $qc $assumptions $p
            $yGross = Get-GrossCost $y $yc $assumptions $p
            $gross = for ($i = 0; $i -lt 3; $i++) { $qGross[$i] * $fQ4 + $yGross[$i] * $fFY27 }
            $salesParts = [ordered]@{}
            foreach ($k in $q.Keys) { $salesParts[$k] = $q[$k] * $fQ4 + $y[$k] * $fFY27 }
            $c = @{}
            foreach ($k in $costColumns) { $c[$k] = $qc[$k] * $fQ4 + $yc[$k] * $fFY27 }
            $c.WcRate = $yc.WcRate
        } else {
            $driverRow = Get-Inputs $revColumns $revenuePlan[$id][$p - 2]
            $salesParts = Get-Revenue $driverRow $assumptions $p
            $c = Get-Inputs $costColumns $costPlan[$id][$p - 2]
            $gross = Get-GrossCost $salesParts $c $assumptions $p
        }

        $sales = Get-Sum $salesParts.Values
        $normalGrossCost = Get-Sum $gross
        $spendWeight = [decimal]0
        if ($p -le 3) { $spendWeight = 1 }
        if ($p -eq 4) { $spendWeight = [decimal]0.60 }
        if ($p -eq 5) { $spendWeight = [decimal]0.25 }
        $spendFactor = 1 + ($assumptions.EarlySpend - 1) * $spendWeight
        $rd = $c.RD * $spendFactor
        $sga = $c.SGA * $spendFactor
        $sbc = $c.SBC * $spendFactor
        $plantCapex = $c.PlatformCapex * $assumptions.QuantumCapex
        $fabCapex = $c.FoundryCapex
        $capex = $plantCapex + $fabCapex
        $endWc = $c.WcRate * $assumptions.WorkingCapital * $sales
        $organicOther = $c.Other
        $softwareAdds = $organicOther * $softwareFraction
        $otherCapitalAdds = $organicOther - $softwareAdds
        $plantDep = $plant * $parentPpeDepRate
        $fabDep = $fab * $foundryPpeDepRate
        $softwareDep = [Math]::Min($software, $software / 3)
        $acqAmort = [Math]::Min($intang, $c.AcqAmort)
        $da = $plantDep + $fabDep + $softwareDep + $acqAmort
        $op = $sales - $normalGrossCost - $rd - $sga - $sbc - $da
        if ($holdRatios -and $null -ne $lock) {
            $plantCapex = $sales * $lock.PlantRate
            $fabCapex = $sales * $lock.FabRate
            $capex = $plantCapex + $fabCapex
            $endWc = $sales * $lock.WcRate
            $da = $sales * $lock.DaRate
            # Allocate the locked D&A by available book assets as acquired intangibles run off.
            $extraDep = $da - $plantDep - $fabDep - $softwareDep - $acqAmort
            $plantDep += $extraDep
            $op = $sales * $lock.Margin
        }

        $sale = $assetsSold = [decimal]0
        $endPlant = $plant + $plantCapex - $plantDep
        $endFab = $fab + $fabCapex - $fabDep
        $endSoftware = $software + $softwareAdds - $softwareDep
        $endAcquired = $intang - $acqAmort
        $endGoodwill = $goodwill
        $endOtherAssets = $otherAssets + $otherCapitalAdds
        $wcMovement = $endWc - $wc
        if ($id -eq 'E' -and $p -eq 4) {
            $sale = $assumptions.Sale
            $fabGoodwillSold = [decimal]1029.1
            $fabIntangibleSold = [decimal]180
            $fabDeferredTaxReleased = [decimal]40
            $remainingWc = [decimal]40
            $assetsSold = $endFab + $fabGoodwillSold + $fabIntangibleSold - $fabDeferredTaxReleased + ($endWc - $remainingWc)
            $endFab = [decimal]0
            $endGoodwill -= $fabGoodwillSold
            $endAcquired -= $fabIntangibleSold
            $endOtherAssets += $fabDeferredTaxReleased
            $endWc = $remainingWc
        }

        if ($p -eq $horizon -and !$holdRatios) {
            # Final maintenance spending plus the investment needed to grow at g.
            # Retain D&A and working capital economics and put the alignment delta into plant.
            $steadyNopat = $op - ([Math]::Max([decimal]0, $op) * $taxRate)
            $steadyInvestment = $steadyNopat * $ratio
            $capexAdjustment = $steadyInvestment - ($capex - $da + $wcMovement + $organicOther)
            if ($fabCapex -gt 0) {
                $fabAdjustment = $capexAdjustment * $fabCapex / $capex
                $fabCapex += $fabAdjustment
                $endFab += $fabAdjustment
                $plantCapex += $capexAdjustment - $fabAdjustment
                $endPlant += $capexAdjustment - $fabAdjustment
            } else {
                $plantCapex += $capexAdjustment
                $endPlant += $capexAdjustment
            }
            $capex += $capexAdjustment
        }

        $otherUse = $organicOther - $sale
        $netInvestment = $capex - $da + $wcMovement + $otherUse
        $netBorrow = [Math]::Max(-$debt, $leverage * $netInvestment)
        $interest = $debt * $assumptions.NetDebtRate
        $pretax = $op - $interest
        $cashTaxes, $nol, $credit = Get-CashTaxes $pretax $nol $credit $false
        # Normalize NCI earnings for the profitable foundry and remaining controlled subsidiaries.
        $minority = [Math]::Max([decimal]0, ([decimal]0.003 * $sales))
        $net = $pretax - $cashTaxes - $minority
        $cf = $net - $netInvestment + $netBorrow
        $factor *= 1 + $rate
        $pv = $cf / $factor
        $pvFlows += $pv
        $endDebt = $debt + $netBorrow
        $endEquity = $bookEquity + $net - $cf + $sale - $assetsSold
        $netOperatingAssets = $minimumCash + $endWc + $endPlant + $endFab + $endSoftware + $endAcquired + $endGoodwill + $endOtherAssets - $otherLiabilities
        if ([Math]::Abs($netOperatingAssets - $endDebt - $endEquity) -gt [decimal]0.00000001) {
            throw "Unbalanced operating accounts for $id period ${p}: $($netOperatingAssets - $endDebt - $endEquity)"
        }
        if ($endPlant -lt 0 -or $endFab -lt 0 -or $endAcquired -lt 0 -or $capex -lt 0) {
            throw "Negative fixed asset or capex for $id period $p."
        }
        $margin = $op / $sales
        if ($p -eq $fadeYear[$id]) {
            $lock = @{
                Margin=$margin; WcRate=$endWc/$sales; DaRate=$da/$sales
                PlantRate=$plantCapex/$sales; FabRate=$fabCapex/$sales
            }
        }
        $salesGrowth = [decimal]0
        if ($priorSales -gt 0) { $salesGrowth = $sales / $priorSales - 1 }
        $rows.Add([pscustomobject]@{
            Id=$id; Period=$p; Date=$valuationDate.AddYears($p); Sales=$sales; Growth=$salesGrowth
            System=$salesParts.System; Usage=$salesParts.Use; Programs=$salesParts.Program
            Adjacent=$salesParts.Adjacent; Security=$salesParts.Security; Wafer=$salesParts.Wafer
            Dev=$salesParts.Development; Tools=$salesParts.Tools
            ComputeCogs=$gross[0]; AdjCogs=$gross[1]; FabCogs=$gross[2]; Cogs=$normalGrossCost
            RD=$rd; SGA=$sga; SBC=$sbc; DA=$da; Op=$op; Margin=$margin
            Interest=$interest; Pretax=$pretax; Tax=$cashTaxes; NCI=$minority; Net=$net
            PlatformCapex=$plantCapex; FoundryCapex=$fabCapex; Capex=$capex; WcChange=$wcMovement
            Other=$otherUse; Sale=$sale; AssetsSold=$assetsSold; NetInvestment=$netInvestment
            Borrow=$netBorrow; CF=$cf; Pv=$pv; DiscountFactor=1/$factor
            MinimumCash=$minimumCash; Wc=$endWc; PlatformPpe=$endPlant; FoundryPpe=$endFab
            Software=$endSoftware; AcquiredIntangible=$endAcquired; Goodwill=$endGoodwill
            OtherNetOperating=$endOtherAssets; NOL=$nol; Credit=$credit; Debt=$endDebt
            Equity=$endEquity; NetOperatingAssets=$netOperatingAssets
        })
        $priorSales = $sales
        $plant, $fab, $software, $intang, $goodwill = $endPlant, $endFab, $endSoftware, $endAcquired, $endGoodwill
        $otherAssets, $wc, $debt, $bookEquity = $endOtherAssets, $endWc, $endDebt, $endEquity
    }

    $last = $rows[$rows.Count - 1]
    $g = $assumptions.LongGrowth
    if ($g -ge $rate) { throw 'Perpetual growth must be below the discount rate.' }
    $terminalSales = $last.Sales * (1 + $g)
    $terminalEbit = $last.Margin * $terminalSales
    $terminalNopat = $terminalEbit - [Math]::Max([decimal]0, $terminalEbit) * $taxRate
    $terminalInvestment = $ratio * $terminalNopat
    $terminalBorrow = $leverage * $terminalInvestment
    $terminalInterest = $debt * $assumptions.NetDebtRate
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax, $unusedNol, $unusedCredit = Get-CashTaxes $terminalPretax 0 0 $true
    $terminalMinority = $terminalSales * [decimal]0.003
    $terminalNet = $terminalPretax - $terminalTax - $terminalMinority
    $terminalCF = $terminalNet - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCF / ($rate - $g)
    $pvTerminal = $terminalValue / $factor
    $rawEquity = $pvFlows + $pvTerminal + $excessAssets
    $equityValue = [Math]::Max([decimal]0, $rawEquity)
    return [pscustomobject]@{
        Id=$id; Rows=$rows; Price=$equityValue/$shares; Unfloored=$rawEquity/$shares
        PriceEquity=$equityValue; RawEquity=$rawEquity; PvFlows=$pvFlows; PvTerminal=$pvTerminal
        Excess=$excessAssets; PreFade=$fadeYear[$id]; Growth=$g; Return=$perpetualReturn
        ReinvestmentShare=$ratio; TerminalSales=$terminalSales; TerminalEbit=$terminalEbit
        TerminalNopat=$terminalNopat; TerminalInt=$terminalInterest; TerminalTax=$terminalTax
        TerminalNCI=$terminalMinority; TerminalNet=$terminalNet; TerminalWc=$wc * (1 + $g)
        TerminalDA=$last.DA * (1 + $g); TerminalOther=$last.Other * (1 + $g)
        TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF
        TerminalValue=$terminalValue; DiscountFactor=1/$factor
    }
}

function Get-Portfolio($assumptions, [decimal]$rate, [bool]$noBorrow = $false, [bool]$holdRatios = $false) {
    $weighted = [decimal]0
    $results = [ordered]@{}
    foreach ($id in $pathWeights.Keys) {
        $result = Get-Path $id $assumptions $rate $noBorrow $holdRatios
        $results[$id] = $result
        $weighted += $pathWeights[$id] * $result.Price
    }
    return [pscustomobject]@{Weighted=$weighted; Results=$results}
}

$r = $treasury + $erp
$sepInvested = $minimumCash + $sepWorkingCapital + $sepPpe + $sepIntangible + $sepGoodwill + $sepOtherNetOperating
$L = $openingDebt / $sepInvested
$pastRoic = $reportedTrailingEBIT / (($priorInvested + $sepInvested) / 2)
if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21) { throw 'Decimal test failed.' }
if ((Get-Sum $pathWeights.Values) -ne [decimal]1) { throw 'Probability total differs from one.' }
$q4Check = Get-Revenue (Get-Inputs $revColumns $q4Revenue) $initialAssumptions 0
if ((Get-Sum $q4Check.Values) -ne ($fy26GuidanceMid - $ytd26Sales)) { throw 'Q4 revenue bridge failed.' }

$assumptions = [ordered]@{}
foreach ($key in $initialAssumptions.Keys) { $assumptions[$key] = $initialAssumptions[$key] }
if (!$BeforeEvidence) {
    foreach ($key in $finalOverrides.Keys) { $assumptions[$key] = $finalOverrides[$key] }
}

$base = Get-Portfolio $assumptions $r
$minus = Get-Portfolio $assumptions ($r - [decimal]0.01)
$plus = Get-Portfolio $assumptions ($r + [decimal]0.01)
$noBorrow = Get-Portfolio $assumptions $r $true
$hold = Get-Portfolio $assumptions $r $false $true

if ($Mode -in 'Report','Both') {
    'Constants: r={0:P2}; g={1:P2}; shares={2:F6}m; L={3:P6}; opening Sep capital={4:F3}; trailing historical ROIC={5:P2}' -f $r,$growth,$shares,$L,$sepInvested,$pastRoic
    '| ID | Probability | PV explicit | PV terminal | Excess assets | Raw equity | Raw per share | Per share | Minus 100bp | Plus 100bp | No new borrowing | Pre-fade ratios |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($id in $pathWeights.Keys) {
        $row = $base.Results[$id]
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F4} | {7:F4} | {8:F4} | {9:F4} | {10:F4} | {11:F4} |' -f $id,$pathWeights[$id],$row.PvFlows,$row.PvTerminal,$row.Excess,$row.RawEquity,$row.Unfloored,$row.Price,$minus.Results[$id].Price,$plus.Results[$id].Price,$noBorrow.Results[$id].Price,$hold.Results[$id].Price
    }
    'Weighted base/low rate/high rate/no borrowing/hold ratios: {0:F4} / {1:F4} / {2:F4} / {3:F4} / {4:F4}' -f $base.Weighted,$minus.Weighted,$plus.Weighted,$noBorrow.Weighted,$hold.Weighted

    foreach ($id in $pathWeights.Keys) {
        $result=$base.Results[$id]
        if ($id -eq 'D') {
            'D waterfall:'
            $result.Liquidation.GetEnumerator() | ForEach-Object { '{0} = {1:F2}' -f $_.Key, $_.Value }
            continue
        }
        ''
        "$id revenue and costs"
        '| P | Systems | Use/support | Programs | Adjacent | Security | Wafers | Dev | Tools | Sales | COGS | R&D | SGA | SBC | D&A | EBIT |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($x in $result.Rows) {
            '| {0} | {1:F0} | {2:F0} | {3:F0} | {4:F0} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F0} | {12:F0} | {13:F0} | {14:F0} | {15:F0} |' -f $x.Period,$x.System,$x.Usage,$x.Programs,$x.Adjacent,$x.Security,$x.Wafer,$x.Dev,$x.Tools,$x.Sales,$x.Cogs,$x.RD,$x.SGA,$x.SBC,$x.DA,$x.Op
        }
        "$id cash flow and ending balances"
        '| P | EBIT% | Interest | Cash tax | NCI | NI common | D&A | Capex | Change WC | Other | Net borrow | Owner CF | PV CF | WC | PP&E | Intang. | GW | Other net | Debt | Equity |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($x in $result.Rows) {
            '| {0} | {1:P1} | {2:F1} | {3:F1} | {4:F1} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F1} | {11:F0} | {12:F0} | {13:F0} | {14:F0} | {15:F0} | {16:F0} | {17:F0} | {18:F0} | {19:F0} |' -f $x.Period,$x.Margin,$x.Interest,$x.Tax,$x.NCI,$x.Net,$x.DA,$x.Capex,$x.WcChange,$x.Other,$x.Borrow,$x.CF,$x.Pv,$x.Wc,($x.PlatformPpe+$x.FoundryPpe),($x.Software+$x.AcquiredIntangible),$x.Goodwill,$x.OtherNetOperating,$x.Debt,$x.Equity
        }
        'Terminal {0}: sales={1:F2}; EBIT={2:F2}; NOPAT={3:F2}; interest={4:F2}; cash tax={5:F2}; NCI={6:F2}; NI={7:F2}; reinvest={8:F2}; borrow={9:F2}; owner CF={10:F2}; TV={11:F2}; DF={12:F6}; R={13:P2}; reinvest/NOPAT={14:P2}; last growth={15:P2}' -f $id,$result.TerminalSales,$result.TerminalEbit,$result.TerminalNopat,$result.TerminalInt,$result.TerminalTax,$result.TerminalNCI,$result.TerminalNet,$result.TerminalInvestment,$result.TerminalBorrow,$result.TerminalCF,$result.TerminalValue,$result.DiscountFactor,$result.Return,$result.ReinvestmentShare,$result.Rows[-1].Growth
        $details = $result.Rows
        $details | Export-Csv -Path (Join-Path $PSScriptRoot "02-model-outcome-$id.csv") -NoTypeInformation -Encoding UTF8
    }
}

if ($Mode -in 'Rank','Both') {
    $evidence = foreach ($key in $assumptionRange.Keys) {
        $lower = [ordered]@{}
        $upper = [ordered]@{}
        foreach ($k in $assumptions.Keys) {
            $lower[$k] = $assumptions[$k]
            $upper[$k] = $assumptions[$k]
        }
        $lower[$key] = [decimal]$assumptionRange[$key][0]
        $upper[$key] = [decimal]$assumptionRange[$key][1]
        $lo = Get-Portfolio $lower $r
        $hi = Get-Portfolio $upper $r
        [pscustomobject]@{
            Assumption=$key; Base=$assumptions[$key]; Low=$lower[$key]; High=$upper[$key]
            WeightedLow=$lo.Weighted; WeightedHigh=$hi.Weighted
            Swing=[Math]::Abs($hi.Weighted-$lo.Weighted)
        }
    }
    $evidence | Sort-Object Swing -Descending | ForEach-Object {
        '{0} | {1} | {2} | {3} | {4:F4} | {5:F4} | {6:F4}' -f $_.Assumption,$_.Base,$_.Low,$_.High,$_.WeightedLow,$_.WeightedHigh,$_.Swing
    }
}
