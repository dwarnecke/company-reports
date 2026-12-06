param(
    [string]$Assumption,
    [decimal]$TrialValue,
    [switch]$RunTests,
    [switch]$Export
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-assumptions.ps1')

function Get-DiscountFactor([decimal]$Rate, [int]$Years) {
    $factor = [decimal]1
    for ($year = 1; $year -le $Years; $year++) { $factor *= ([decimal]1 / (1 + $Rate)) }
    return $factor
}

function Read-Quarter([object]$Row) {
    $q = [int]$Row.Q - 1
    $dcCapacityQuarter = @(24,26,28,30,32)
    $edgeCapacityQuarter = @(.42,.44,.46,.49,.51)
    $consCapacityQuarter = @(.26,.27,.28,.29,.30)
    # Company base volumes are capacity judgments. Convert to equivalent physical units
    # at each specified packing density, then form price per device from price per TB.
    $dcUnits = [decimal]$Row.DcEb / [decimal]$dcCapacityQuarter[$q]
    $edgeDevices = [decimal]$Row.EdgeEb / ([decimal]$edgeCapacityQuarter[$q] * $edgeAttach)
    $consUnits = [decimal]$Row.ConsEb / [decimal]$consCapacityQuarter[$q]
    $dcEb = $dcUnits * [decimal]$dcCapacityQuarter[$q]
    $edgeEb = $edgeDevices * $edgeAttach * [decimal]$edgeCapacityQuarter[$q]
    $consEb = $consUnits * [decimal]$consCapacityQuarter[$q]
    $dcProduct = [decimal]15
    $edgeProduct = [decimal]7
    if ($q -eq 0) { $dcProduct = 10; $edgeProduct = 6 }
    [pscustomobject]@{
        ID=$Row.ID; Q=[int]$Row.Q
        DcUnits=$dcUnits; EdgeBuild=$edgeDevices; ConsUnits=$consUnits
        DcEb=$dcEb; EdgeEb=$edgeEb; ConsEb=$consEb
        DcRev=$dcEb * [decimal]$Row.DcPrice / 1000
        EdgeRev=$edgeEb * [decimal]$Row.EdgePrice / 1000
        ConsRev=$consEb * [decimal]$Row.ConsPrice / 1000
        Wafer=($dcEb + $edgeEb + $consEb) * [decimal]$Row.Wafer / 1000
        Product=($dcEb * $dcProduct + $edgeEb * $edgeProduct + $consEb * [decimal]7) / 1000
        Fixed=[decimal]$Row.Fixed; RD=[decimal]$Row.RD; SG=[decimal]$Row.SG; SBC=[decimal]$Row.SBC
    }
}

function Get-Q1Bridge([string]$Id) {
    $sourceId = $Id
    if ($Id -eq 'D') { $sourceId = 'A' }
    $quarters = @($quarterRows | Where-Object { $_.ID -in @('All',$sourceId) } |
        Sort-Object { [int]$_.Q } | ForEach-Object { Read-Quarter $_ })
    $figures = @('DcUnits','EdgeBuild','ConsUnits','DcEb','EdgeEb','ConsEb','DcRev','EdgeRev','ConsRev','Wafer','Product','Fixed','RD','SG','SBC')
    $days = @(28,91,91,91,64)
    $totals = @{}
    foreach ($name in $figures) {
        $totals[$name] = [decimal]0
        for ($i = 0; $i -lt $days.Count; $i++) {
            $totals[$name] += $quarters[$i].$name * ([decimal]$days[$i] / 91)
        }
    }
    $exit = $quarters[4]
    $totals.ExitRevenue = 4 * ($exit.DcRev + $exit.EdgeRev + $exit.ConsRev)
    $totals.ExitCogs = 4 * ($exit.Wafer + $exit.Product + $exit.Fixed)
    return $totals
}

function Get-Exposure([string]$Id, [int]$Year) {
    switch ($Id) {
        'A' { return [decimal](@(.58,.60,.62,.58,.57,.56,.56,.56,.56,.56)[$Year - 1]) }
        'B' { return [decimal](@(.58,.60,.51,.30,.15,.04,.02,0,0,0)[$Year - 1]) }
        'C' { return [decimal](@(.58,.61,.64,.64,.63,.62,.62,.62,.62,.62)[$Year - 1]) }
        'D' { return [decimal](@(.58,.60,.62,.58,.55,.48,.30,.18,.05,.05)[$Year - 1]) }
    }
}

function Get-EarningsInputs([string]$Id,[int]$Year,[hashtable]$Assumptions) {
    $inputId = $Id
    if ($Id -eq 'D' -and $Year -le 4) { $inputId = 'A' }
    $i = $Year - 1
    $result = @{}
    if ($Year -eq 1) {
        $result = Get-Q1Bridge $Id
        $result.Capex = $firstCapex[$Id]
        $result.DA = [decimal]0.19
        $result.Other = [decimal]0.32
        $result.ARDays = [decimal]55
        $result.InvDays = [decimal]153
        $result.APDays = [decimal]70
        $result.Contract = [decimal]0.040
        $result.Coverage = Get-Exposure $Id $Year
    }
    else {
        $row = $periodRows | Where-Object { $_.ID -eq $inputId -and [int]$_.P -eq $Year }
        if (@($row).Count -ne 1) { throw "Missing or duplicate forecast input for $Id year $Year." }
        $ramp = [decimal]$lateRamp[$i]
        $volumeFactor = 1 + ($Assumptions.LateVolume - 1) * $ramp
        if ($Id -eq 'D' -and $Year -ge 9) { $volumeFactor *= $Assumptions.JVAlternate }
        $result.DcUnits = [decimal]$row.DcUnits * $volumeFactor
        $result.EdgeBuild = [decimal]$row.EdgeBuild * $volumeFactor
        $result.ConsUnits = [decimal]$row.ConsUnits * $volumeFactor
        $dc = $result.DcUnits * [decimal]$dcCapacity[$i]
        $edge = $result.EdgeBuild * $edgeAttach * [decimal]$edgeCapacity[$i]
        $cons = $result.ConsUnits * [decimal]$consCapacity[$i]
        $transferFromEdge = $edge * $Assumptions.EnterpriseMix * $ramp
        $transferFromCons = $cons * $Assumptions.EnterpriseMix * $ramp
        $result.DcEb = $dc + $transferFromEdge + $transferFromCons
        $result.EdgeEb = $edge - $transferFromEdge
        $result.ConsEb = $cons - $transferFromCons
        $result.DcUnits = $result.DcEb / [decimal]$dcCapacity[$i]
        $result.EdgeBuild = $result.EdgeEb / ($edgeAttach * [decimal]$edgeCapacity[$i])
        $result.ConsUnits = $result.ConsEb / [decimal]$consCapacity[$i]
        $coverage = Get-Exposure $Id $Year
        $result.Coverage = $coverage
        # Base blend decomposes into spot, a collar uplift, and covered shipment weight.
        # The coverage is for eligible Datacenter and Edge bits. Consumer is market-priced.
        $uplift = [decimal]14
        if ($Id -eq 'C') { $uplift = [decimal]17 }
        if ($Id -eq 'B' -and $Year -ge 5) { $uplift = [decimal]4 }
        $coverageYear = $coverage
        $renewalDelta = [decimal]0
        if ($Id -in @('A','C')) { $renewalDelta = $Assumptions.Renewal * $ramp }
        $spotDelta = $Assumptions.SpotPrice * $ramp
        $trough = 1 + ($Assumptions.Trough - 1) * [decimal]$troughRamp[$i]
        $dcSpot = [decimal]$row.DcPrice - $coverageYear * $uplift
        $edgeSpot = [decimal]$row.EdgePrice - $coverageYear * $uplift
        $dcContract = $dcSpot + $uplift
        $edgeContract = $edgeSpot + $uplift
        $dcPrice = (($dcSpot + $spotDelta) * (1 - $coverageYear) +
            ($dcContract + [decimal]0.35 * $spotDelta + $renewalDelta) * $coverageYear) * $trough
        $edgePrice = (($edgeSpot + $spotDelta) * (1 - $coverageYear) +
            ($edgeContract + [decimal]0.35 * $spotDelta + $renewalDelta) * $coverageYear) * $trough
        $consPrice = ([decimal]$row.ConsPrice + $spotDelta) * $trough
        $result.DcRev = $result.DcEb * $dcPrice / 1000
        $result.EdgeRev = $result.EdgeEb * $edgePrice / 1000
        $result.ConsRev = $result.ConsEb * $consPrice / 1000
        $eb = $result.DcEb + $result.EdgeEb + $result.ConsEb
        $result.Wafer = $eb * ([decimal]$row.Wafer + $Assumptions.LateWafer * $ramp) / 1000
        $result.Product = ($result.DcEb * [decimal]$dcBackEnd[$i] +
            $result.EdgeEb * [decimal]$edgeBackEnd[$i] + $result.ConsEb * [decimal]$consBackEnd[$i]) / 1000
        foreach ($name in @('Fixed','RD','SG','SBC','Capex','DA','Other','ARDays','InvDays','APDays','Contract')) {
            $result[$name] = [decimal]$row.$name
        }
    }
    $result.Product *= $Assumptions.Product
    $result.Fixed *= $Assumptions.Fixed
    foreach ($name in @('RD','SG','SBC')) { $result[$name] *= $Assumptions.Corporate }
    $result.Capex *= $Assumptions.Capex
    $result.DA *= $Assumptions.DA
    return $result
}

function Get-Balance([hashtable]$Items) {
    $assets = $Items.Cash + $Items.AR + $Items.Inventory + $Items.OtherCurrent +
        $Items.Capital + $Items.Site + $Items.Strategic + $Items.Goodwill + $Items.LeaseAsset
    $liabilities = $Items.AP + $Items.Accruals + $Items.Contract + $Items.TaxPayable + $Items.LeaseLiability + $Items.Debt
    $wc = $Items.Cash + $Items.AR + $Items.Inventory + $Items.OtherCurrent -
        $Items.AP - $Items.Accruals - $Items.Contract - $Items.TaxPayable
    [pscustomobject]@{ Assets=$assets; Liabilities=$liabilities; WC=$wc; Net=$assets-$liabilities }
}

function Get-EquityBridge([hashtable]$Inputs,[decimal]$Rate) {
    $freeCash = $opening.Cash + $opening.TimeDeposits + $Inputs.StubNetCash - $Inputs.OpCash - $opening.RefundableReserve
    $markedNanya = $opening.NanyaMark * $Inputs.NanyaRealization
    $taxableGain = [math]::Max([decimal]0,$markedNanya - $opening.NanyaCost)
    $nanya = ($markedNanya - $opening.NanyaGainsTax * $taxableGain) * (Get-DiscountFactor $Rate 3)
    $net = $freeCash + $opening.DivestitureReceivable + $nanya - $opening.NonCurrentTaxPayable
    [pscustomobject]@{ FreeCash=$freeCash; NanyaPV=$nanya; Other=$opening.DivestitureReceivable-$opening.NonCurrentTaxPayable; Net=$net }
}

function Get-Outcome([string]$Id,[hashtable]$Inputs,[decimal]$Rate,[bool]$NoBorrow,[bool]$HoldRatios) {
    if ($Id -eq 'E') {
        $proceeds = $recovery.Cash + $recovery.Other + $Inputs.DistressProceeds *
            ($recovery.AR * $recovery.ARRate + $recovery.Inventory * $recovery.InventoryRate +
             $recovery.ToolAssets * $recovery.ToolRate + $opening.NanyaMark * $recovery.NanyaRate)
        $claims = $recovery.TradeAndAccruals + $recovery.Guarantee + $recovery.Deposit +
            $recovery.Revolver + $recovery.PriorityClaims
        if ($NoBorrow) { $claims -= $recovery.Revolver }
        $raw = $proceeds - $claims
        $pv = $raw * (Get-DiscountFactor $Rate $recovery.Year)
        return [pscustomobject]@{ ID=$Id; RecoveryAssets=$proceeds; Claims=$claims; RecoveryRaw=$raw
            Equity=$pv; Unfloored=$pv/$sharesBillions; Value=[math]::Max([decimal]0,$pv/$sharesBillions); Schedule=@() }
    }

    $balances = @{
        Cash=$Inputs.OpCash; AR=$opening.AR; Inventory=$opening.Inventory
        OtherCurrent=$opening.OtherCurrent; AP=$opening.TradeAP; Accruals=$opening.Accruals
        Contract=$opening.ContractLiability; TaxPayable=$opening.CurrentTaxPayable
        Capital=($opening.PPENet+$opening.JVCapital); Site=$opening.SiteAdvances
        Strategic=$opening.StrategicOperating; Goodwill=$opening.Goodwill
        LeaseAsset=$opening.LeaseAsset; LeaseLiability=$opening.LeaseLiability; Debt=$opening.Debt
    }
    $start = Get-Balance $balances
    $equity = $start.Net
    $investedCapital = $start.Net + $opening.Debt
    $leverage = $opening.Debt / $investedCapital
    if ($NoBorrow) { $leverage = [decimal]0 }
    $lossPool = $Inputs.TaxLoss
    $creditPool = $Inputs.TaxCredits
    $pvFlows = [decimal]0
    $previousWc = $start.WC
    $previousDebt = $balances.Debt
    $periods = @()
    $facilityFee = [decimal]1.5 * [decimal]0.00175
    $quarterAnchor = [decimal]11.031 * 4

    for ($year = 1; $year -le 10; $year++) {
        $periodInput = Get-EarningsInputs $Id $year $Inputs
        $rev = $periodInput.DcRev + $periodInput.EdgeRev + $periodInput.ConsRev
        $held = $HoldRatios -and ($year -gt $preFade[$Id])
        if ($held) {
            $anchor = $periods[$preFade[$Id] - 1]
            $ratioFactor = $rev / $anchor.Rev
            foreach ($name in @('Wafer','Product','Fixed','RD','SG','SBC','Capex','DA')) {
                $periodInput[$name] = $anchor.$name * $ratioFactor
            }
        }
        $cogs = $periodInput.Wafer + $periodInput.Product + $periodInput.Fixed
        $ebit = $rev - $cogs - $periodInput.RD - $periodInput.SG - $periodInput.SBC
        $interest = $previousDebt * $opening.DebtCoupon + $facilityFee
        $pretax = $ebit - $interest
        $taxRate = [decimal]$taxPath[$year - 1] + ($Inputs.CashTax - [decimal]0.19) * ([decimal]$year / 10)
        $taxBase = [math]::Max([decimal]0,$pretax)
        $lossUse = [math]::Min($lossPool,$taxBase)
        $lossPool -= $lossUse
        # No credit for future negative book income from unspecified jurisdictions.
        $taxBeforeCredits = ($taxBase - $lossUse) * $taxRate
        $creditUse = [math]::Min($creditPool,$taxBeforeCredits)
        $creditPool -= $creditUse
        $tax = $taxBeforeCredits - $creditUse
        $net = $pretax - $tax
        $revenueBasis = $rev
        $costBasis = $cogs
        if ($year -eq 1) {
            $revenueBasis = $periodInput.ExitRevenue
            $costBasis = $periodInput.ExitCogs
        }
        $balances.Cash = [math]::Max([decimal]0.55,$Inputs.OpCash * $revenueBasis / $quarterAnchor)
        $balances.AR = $revenueBasis * ($periodInput.ARDays + $Inputs.WCDays) / 365
        $balances.Inventory = $costBasis * ($periodInput.InvDays + $Inputs.WCDays) / 365
        $balances.AP = $costBasis * $periodInput.APDays / 365
        $balances.OtherCurrent = $revenueBasis * [decimal]0.009
        $balances.Accruals = $revenueBasis * [decimal]0.018
        $balances.Contract = $revenueBasis * $periodInput.Contract
        $balances.TaxPayable = $tax * [decimal]0.19
        if ($held) {
            foreach ($name in @('Cash','AR','Inventory','AP','OtherCurrent','Accruals','Contract','TaxPayable')) {
                $balances[$name] = $anchor.$name * $ratioFactor
            }
        }
        $balances.Capital += $periodInput.Capex - $periodInput.DA
        $balances.Site += $periodInput.Other
        $impairment = [decimal]0
        if ($Id -eq 'D' -and $year -eq 9) {
            $balances.Goodwill -= [decimal]2.5
            $balances.Capital -= [decimal]1.5
            $impairment = [decimal]4
        }
        $temp = Get-Balance $balances
        $deltaWc = $temp.WC - $previousWc
        $investment = $periodInput.Capex - $periodInput.DA + $deltaWc + $periodInput.Other
        $borrowing = $leverage * $investment
        $balances.Debt += $borrowing
        $fcfe = $net - $investment + $borrowing
        $equity += $net - $impairment - $fcfe
        $computed = Get-Balance $balances
        $balanceError = $computed.Net - $equity
        if ([math]::Abs($balanceError) -gt [decimal]0.000000001) { throw "Balance fails for $Id year $year, error $balanceError" }
        $discount = Get-DiscountFactor $Rate $year
        $pvFlows += $fcfe * $discount
        $periods += [pscustomobject]@{
            ID=$Id; P=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            DcUnits=$periodInput.DcUnits; EdgeBuild=$periodInput.EdgeBuild; ConsUnits=$periodInput.ConsUnits
            DcEB=$periodInput.DcEb; EdgeEB=$periodInput.EdgeEb; ConsEB=$periodInput.ConsEb
            DcPrice=1000*$periodInput.DcRev/$periodInput.DcEb; EdgePrice=1000*$periodInput.EdgeRev/$periodInput.EdgeEb; ConsPrice=1000*$periodInput.ConsRev/$periodInput.ConsEb
            Dc=$periodInput.DcRev; Edge=$periodInput.EdgeRev; Cons=$periodInput.ConsRev; Rev=$rev; Covered=$periodInput.Coverage
            Wafer=$periodInput.Wafer; Product=$periodInput.Product; Fixed=$periodInput.Fixed; Cogs=$cogs
            RD=$periodInput.RD; SG=$periodInput.SG; SBC=$periodInput.SBC
            EBIT=$ebit; Margin=$ebit/$rev; Interest=$interest; Tax=$tax; TaxRate=$taxRate; NOPAT=$ebit*(1-$taxRate)
            NI=$net; BookNI=$net-$impairment; DA=$periodInput.DA; Capex=$periodInput.Capex; DeltaWC=$deltaWc
            Other=$periodInput.Other; Investment=$investment; Borrow=$borrowing; FCFE=$fcfe; Discount=$discount; PV=$fcfe*$discount
            Cash=$balances.Cash; AR=$balances.AR; Inventory=$balances.Inventory
            OtherCurrent=$balances.OtherCurrent; AP=$balances.AP; Accruals=$balances.Accruals
            Contract=$balances.Contract; TaxPayable=$balances.TaxPayable; WC=$computed.WC
            Capital=$balances.Capital; Site=$balances.Site; Strategic=$balances.Strategic; Goodwill=$balances.Goodwill
            LeaseAsset=$balances.LeaseAsset; LeaseLiability=$balances.LeaseLiability; Debt=$balances.Debt
            Assets=$computed.Assets; Liabilities=$computed.Liabilities; Equity=$equity; BalanceError=$balanceError
        }
        $previousDebt = $balances.Debt
        $previousWc = $computed.WC
    }
    $last = $periods[9]
    $g = $Inputs.Growth
    $return = $Rate
    if ($Id -eq 'A') { $return = [math]::Max($Rate,$Inputs.TerminalMoatA) }
    if ($Id -eq 'C') { $return = [math]::Max($Rate,$Inputs.TerminalMoatC) }
    $terminalRev = $last.Rev * (1 + $g)
    $terminalEb = $terminalRev * $last.Margin
    $taxRate = $Inputs.CashTax
    $terminalNOPAT = $terminalEb * (1 - $taxRate)
    $terminalNI = $terminalNOPAT - ($last.Debt * $opening.DebtCoupon + $facilityFee) * (1 - $taxRate)
    $terminalReinvestment = $terminalNOPAT * $g / $return
    $terminalDA = $last.DA * (1 + $g)
    $terminalWCInvestment = $last.WC * $g
    $terminalOther = $last.Other * (1 + $g)
    $terminalCapex = $terminalReinvestment + $terminalDA - $terminalWCInvestment - $terminalOther
    $terminalBorrow = $leverage * $terminalReinvestment
    $terminalFCFE = $terminalNI - $terminalReinvestment + $terminalBorrow
    $terminalValue = $terminalFCFE / ($Rate - $g)
    $pvTerminal = $terminalValue * (Get-DiscountFactor $Rate 10)
    $bridge = Get-EquityBridge $Inputs $Rate
    $equityValue = $pvFlows + $pvTerminal + $bridge.Net
    $raw = $equityValue / $sharesBillions
    [pscustomobject]@{
        ID=$Id; Rate=$Rate; L=$leverage; OpeningNet=$start.Net; OpeningWC=$start.WC
        Growth=$g; R=$return; TerminalMargin=$last.Margin; TerminalSales=$terminalRev
        TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNI; ReinvestmentShare=$g/$return
        TerminalInvestment=$terminalReinvestment; TerminalDA=$terminalDA; TerminalDeltaWC=$terminalWCInvestment
        TerminalOther=$terminalOther; TerminalCapex=$terminalCapex; TerminalBorrow=$terminalBorrow
        TerminalFCFE=$terminalFCFE; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; PVFlows=$pvFlows
        Excess=$bridge.Net; Equity=$equityValue; Unfloored=$raw; Value=[math]::Max([decimal]0,$raw)
        Revenue5=$periods[4].Rev; Revenue10=$last.Rev; FinalGrowth=$last.Rev/$periods[8].Rev-1
        Schedule=$periods
    }
}

function Get-Model([hashtable]$Inputs,[decimal]$Rate,[bool]$NoBorrow=$false,[bool]$HoldRatios=$false) {
    if ($Inputs.Growth -ge $Rate) { throw 'Terminal growth must be less than discount rate.' }
    $values = @{}
    $weighted = [decimal]0
    $probabilitySum = [decimal]0
    foreach ($id in $probabilities.Keys) {
        $value = Get-Outcome $id $Inputs $Rate $NoBorrow $HoldRatios
        $values[$id] = $value
        $probabilitySum += $probabilities[$id]
        $weighted += $probabilities[$id] * $value.Value
    }
    if ($probabilitySum -ne 1) { throw 'The probability sum must equal one.' }
    [pscustomobject]@{ Weighted=$weighted; Outcomes=$values }
}

if ((Get-DiscountFactor ([decimal]0.25) 2) -ne [decimal]0.64) { throw 'Discount check failed.' }
$checkQuarter = Read-Quarter ($quarterRows | Where-Object { $_.Q -eq '1' })
if ([math]::Abs($checkQuarter.DcRev + $checkQuarter.EdgeRev + $checkQuarter.ConsRev - [decimal]12.4) -gt [decimal]0.00000001) {
    throw 'Guidance revenue quarter check failed.'
}
$r = $treasury + $premium
if ($Assumption) {
    if (-not $base.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption" }
    $base[$Assumption] = $TrialValue
}
$model = Get-Model $base $r

if ($RunTests) {
    $tests = foreach ($name in $ranges.Keys) {
        $low = $base.Clone()
        $high = $base.Clone()
        $low[$name] = [decimal]$ranges[$name][0]
        $high[$name] = [decimal]$ranges[$name][1]
        $lowResult = Get-Model $low $r
        $highResult = Get-Model $high $r
        [pscustomobject]@{
            Assumption=$name; Base=$base[$name]; Low=$low[$name]; High=$high[$name]
            WeightedLow=[decimal]::Round($lowResult.Weighted,2); WeightedHigh=[decimal]::Round($highResult.Weighted,2)
            RangeEffect=[decimal]::Round([math]::Abs($highResult.Weighted-$lowResult.Weighted),2)
        }
    }
    $tests = $tests | Sort-Object RangeEffect -Descending
    if ($Export) { $tests | Export-Csv (Join-Path $PSScriptRoot '02-model-tests.csv') -NoTypeInformation -Encoding UTF8 }
    $tests | ConvertTo-Csv -NoTypeInformation
}
else {
    $lowerRate = Get-Model $base ($r - [decimal]0.01)
    $higherRate = Get-Model $base ($r + [decimal]0.01)
    $withoutBorrowing = Get-Model $base $r $true
    $preFadeRatios = Get-Model $base $r $false $true
    $summaries = foreach ($id in $probabilities.Keys) {
        $value = $model.Outcomes[$id]
        [pscustomobject]@{
            ID=$id; Probability=$probabilities[$id]; Value=$value.Value; Unfloored=$value.Unfloored; Equity=$value.Equity
            Minus100=$lowerRate.Outcomes[$id].Value; Plus100=$higherRate.Outcomes[$id].Value
            NoBorrow=$withoutBorrowing.Outcomes[$id].Value; HoldRatios=$preFadeRatios.Outcomes[$id].Value
        }
    }
    "Base discount: $r; valuation date: $($valuationDate.ToString('yyyy-MM-dd')); shares: $sharesBillions billion"
    $bridge = Get-EquityBridge $base $r
    "Excess assets $($bridge.Net); excess cash $($bridge.FreeCash); Nanya PV $($bridge.NanyaPV); other $($bridge.Other)"
    "Weighted value (base / minus 100 / plus 100 / no borrow / pre-fade): $($model.Weighted) / $($lowerRate.Weighted) / $($higherRate.Weighted) / $($withoutBorrowing.Weighted) / $($preFadeRatios.Weighted)"
    $summaries | ConvertTo-Csv -NoTypeInformation
    $terminal = foreach ($id in @('A','B','C','D')) {
        $model.Outcomes[$id] | Select-Object -Property * -ExcludeProperty Schedule
    }
    $terminal | ConvertTo-Csv -NoTypeInformation
    "Distress proceeds $($model.Outcomes.E.RecoveryAssets), claims $($model.Outcomes.E.Claims), unfloored recovery $($model.Outcomes.E.RecoveryRaw)."
    if ($Export) {
        foreach ($id in @('A','B','C','D')) {
            $model.Outcomes[$id].Schedule | Export-Csv (Join-Path $PSScriptRoot "02-model-$id.csv") -NoTypeInformation -Encoding UTF8
        }
        $summaries | Export-Csv (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation -Encoding UTF8
        $terminal | Export-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation -Encoding UTF8
    }
}
