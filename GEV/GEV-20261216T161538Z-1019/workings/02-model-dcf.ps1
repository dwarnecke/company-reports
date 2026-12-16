param([switch]$WriteSchedules, [switch]$VolumesOnly, [string]$TestKey, [decimal]$TestValue)
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/02-model-inputs.ps1"

function D($value) { [decimal]$value }
function AbsDecimal([decimal]$value) { if ($value -lt 0) { return -$value }; return $value }
function At($table,[string]$key,[int]$index,[decimal]$fallback=0) {
    if ($table.ContainsKey($key)) { return [decimal]$table[$key][$index] }
    return $fallback
}
function Setting($changes,[string]$key,[decimal]$fallback) {
    if ($changes.ContainsKey($key)) { return [decimal]$changes[$key] }
    return $fallback
}
function WC($state) { (D $state.AR) + $state.Inventory + $state.ContractAsset + (D $state.TaxTiming) - $state.AP - $state.Advance }
function NetAssets($state) {
    return (WC $state) + (D $state.OpCash) + $state.PPE + $state.Intangible + $state.Goodwill + $state.Other
}
function ValueFloor([decimal]$value) { if ($value -lt 0) { return [decimal]0 }; return $value }

$check = [decimal]1
foreach ($period in 1..2) { $check *= [decimal]1.1 }
if ([decimal]121 / $check -ne [decimal]100) { throw 'Decimal discount check failed.' }
$discountRate = $constants.Treasury + $constants.ERP
$before = [decimal]$constants.BeforeValuationDays / $constants.Q4Days
$after = 1 - $before
$ry27 = [decimal]$constants.RemainingFY27Days / $constants.FY27Days
if ($stub.Power+$stub.Grid+$stub.Wind-$stub.Elim -ne $constants.FY26Revenue-$constants.NineMonthRevenue) { throw 'Stub revenue mismatch.' }

function Get-Opening($changes) {
    $minimum = Setting $changes Cash $constants.OperatingCash
    $q4Fcf = $constants.FY26CFOlessCapex-$constants.NineMonthFCF
    $dividend = $constants.PaidDividendPerShare * $constants.NovDividendShares / 1000
    $todaysCash = $constants.SepCash + $q4Fcf*$before - $constants.BuybacksAfterQuarter - $dividend
    $excess = $todaysCash - $minimum - $constants.Restricted
    $sepExcess = $constants.SepCash - $minimum - $constants.Restricted
    $investedCapital = $constants.SepEquity + $constants.SepDebt + $constants.LegacyPension - $sepExcess
    $leverage = $constants.SepDebt / $investedCapital
    $otherOpening = $constants.SepEquity+$constants.SepDebt+$constants.LegacyPension-$constants.SepCash-(WC $sep)-$sep.PPE-$sep.Intangible-$sep.Goodwill
    $stubNet = ($stub.EBIT-$constants.SepDebt*$constants.ExistingRate/4)*(1-$constants.Tax)-$stub.NCI
    $wcMovement = ($stubNet+$stub.DA-$stub.Capex-$stub.Other-$q4Fcf)*$before
    $advMovement = ($stub.AR+$stub.Inventory+$stub.ContractAsset-$stub.AP)*$before-$wcMovement
    $opening = @{
        AR=$sep.AR+$stub.AR*$before; Inventory=$sep.Inventory+$stub.Inventory*$before
        ContractAsset=$sep.ContractAsset+$stub.ContractAsset*$before; AP=$sep.AP+$stub.AP*$before
        Advance=$sep.Advance+$advMovement; OpCash=$minimum+$constants.Restricted
        PPE=$sep.PPE+($stub.Capex-$stub.DA*[decimal]0.55)*$before
        Intangible=$sep.Intangible-$stub.DA*[decimal]0.45*$before; Goodwill=$sep.Goodwill
        TaxTiming=$constants.OpeningTaxTimingAsset
        Other=$otherOpening+$stub.Other*$before-$constants.OpeningTaxTimingAsset; Debt=$constants.SepDebt; NCI=$constants.NCI; Pension=$constants.LegacyPension
    }
    $opening.Equity=(NetAssets $opening)-$opening.Debt-$opening.Pension-$opening.NCI
    [pscustomobject]@{ State=$opening; TodayCash=$todaysCash; Excess=$excess; NetExcess=$excess-$constants.LegacyPension; L=$leverage; IC=$investedCapital; SepExcess=$sepExcess; Minimum=$minimum; StubWC=$wcMovement; StubAdvance=$advMovement; Q4Fcf=$q4Fcf }
}

function Get-Operating($case, [int]$index, [decimal]$fleet, $changes) {
    $ramp = [decimal]$index/9
    $unitChange = (Setting $changes GasVolume 25)-25
    $priceChange = (Setting $changes GasPrice 0.54)-[decimal]0.54
    $gw = (At $case GasGW $index (At $base GasGW $index)) + $unitChange*$ramp
    $price = (At $base GasPrice $index) + (At $case GasPriceAdd $index) + $ramp*$priceChange
    $gasEquipment = $gw * $price
    # Represent covered service exposure with an index normalized to 800 GW equivalent.
    $utilization = At $base FleetUse $index
    $monetization = At $base FleetPrice $index
    $retention = At $case PowerServices $index 1
    $serviceGas = [decimal]11.9 * ($fleet+$gw/2) / 800 * $utilization * $monetization * $retention
    $serviceOther = [decimal]2.28*(1+[decimal]0.028*$index)
    $service = $serviceGas+$serviceOther
    $otherPower = (At $base OtherPowerEquipment $index)+(At $case OtherPower $index)
    $nuclear = At $case Nuclear $index
    $power = $gasEquipment+$service+$otherPower+$nuclear

    $gridShift = (Setting $changes GridScale 1)-1
    $gridCapacity = (At $case GridScale $index 1)*(1+$ramp*$gridShift)
    $transformer = [decimal]0.070*(At $base Transformer $index)*(At $base TransformerPrice $index)*$gridCapacity
    $gridProjects = [decimal]0.052*(At $base GridProjects $index)*(At $base ProjectPrice $index)*$gridCapacity
    $gridOther = (At $base OtherGrid $index)*$gridCapacity + (At $case GridExtra $index)
    $trench = [decimal]0
    if (!$case.Block) { $trench=At $base Trench $index }
    $grid = $transformer+$gridProjects+$gridOther+$trench

    $windGW = (At $base USWindGW $index)+(At $base OtherWindGW $index)
    $windPrice = At $base WindASP $index
    $windReplacement = (At $base Repowers $index)*[decimal]0.00095
    $windEquipment = $windGW*$windPrice+$windReplacement+(At $base Offshore $index)+(At $case WindAdd $index)
    $windService = At $base WindService $index
    $wind = $windEquipment+$windService
    $elim = ($power+$grid+$wind)*[decimal]0.012
    $revenue = $power+$grid+$wind-$elim

    # Equipment margin differences incorporate direct parts, raw materials, labor, field costs and routine warranty.
    $gasCm = (At $base GasCM $index) + (D $case.GasCostAdd)*$ramp
    $serviceCm = (At $base ServiceCM $index)+((Setting $changes ServiceCM 0.416)-[decimal]0.416+(D $case.ServiceCostAdd))*$ramp
    $gridCm = (At $base GridCM $index)+((Setting $changes GridCM 0.352)-[decimal]0.352)*$ramp
    $windCm = At $base WindCM $index
    $nuclearCm = [decimal]0.15+[decimal]0.14*$ramp
    $powerContribution=$gasEquipment*$gasCm+$service*$serviceCm+$otherPower*[decimal]0.22+$nuclear*$nuclearCm
    $gridContribution=($grid-$trench)*$gridCm+$trench*[decimal]0.483
    $windContribution=$windEquipment*$windCm+$windService*[decimal]0.372
    $powerFactory=$power*(At $base PowerFactory $index)
    $gridFactory=$grid*(At $base GridFactory $index)
    $windFactory=$wind*(At $base WindFactory $index)
    $powerSGA=$power*(At $base PowerSGA $index)
    $gridSGA=$grid*(At $base GridSGA $index)
    $windSGA=$wind*(At $base WindSGA $index)
    $powerRD=$power*(At $base PowerRD $index)
    $gridRD=$grid*(At $base GridRD $index)
    $windRD=$wind*(At $base WindRD $index)
    $windLoss=At $base WindProjectLoss $index
    $corporate=At $base Corporate $index
    $powerEbitda=$powerContribution-$powerFactory-$powerSGA-$powerRD
    $gridEbitda=$gridContribution-$gridFactory-$gridSGA-$gridRD
    $windEbitda=$windContribution-$windFactory-$windSGA-$windRD-$windLoss
    # SBC is already embedded in direct and SG&A cost pools. Shown only for disclosure.
    $sbc = $revenue*[decimal]0.0058
    $capexShift = ((Setting $changes Capex 0.039)-[decimal]0.039)*$ramp + (D $case.CapexAdd)*$ramp
    $capexPower=$power*((At $base CapexPower $index)+$capexShift)
    $capexGrid=$grid*((At $base CapexGrid $index)+$capexShift)
    $capexWind=$wind*((At $base CapexWind $index)+$capexShift)

    [pscustomobject]@{
        Revenue=$revenue; Power=$power; Grid=$grid; Wind=$wind; Elim=$elim; GasGW=$gw; GasPrice=$price; GasEquipment=$gasEquipment
        PowerServices=$service; OtherPowerEquipment=$otherPower; NuclearAdded=$nuclear; Fleet=$fleet; CoveredUsage=$utilization; ServicePriceIndex=$monetization
        Transformers=$transformer; GridProjects=$gridProjects; GridOther=$gridOther; TrenchRevenue=$trench; WindGW=$windGW; WindPrice=$windPrice
        WindEquipment=$windEquipment; WindServices=$windService; Repowers=(At $base Repowers $index); SBC=$sbc
        PowerDirectCost=$power-$powerContribution; GridDirectCost=$grid-$gridContribution; WindDirectCost=$wind-$windContribution
        PowerFactory=$powerFactory; GridFactory=$gridFactory; WindFactory=$windFactory
        PowerSGA=$powerSGA; GridSGA=$gridSGA; WindSGA=$windSGA; PowerRD=$powerRD; GridRD=$gridRD; WindRD=$windRD
        PowerEbitda=$powerEbitda; GridEbitda=$gridEbitda; WindEbitda=$windEbitda; Corporate=$corporate; WindLoss=$windLoss
        Capex=$capexPower+$capexGrid+$capexWind+(At $base CentralCapex $index); PowerCapex=$capexPower; GridCapex=$capexGrid; WindCapex=$capexWind
        OtherInvestment=(At $base OtherInvested $index); TaxShield=(At $base TaxShield $index)
    }
}

function Get-Case($case,[decimal]$rate,$changes,[switch]$NoBorrow,[switch]$Hold) {
    if ($case.ID -eq 'G') {
        # A 2032 stress liquidation. Cash is post-burn. Intangible/operating franchise proceeds
        # are incremental to tangible recoveries. Customer cash claims net of delivered work.
        $gross = [decimal]5.0 + $sep.AR*[decimal]0.70 + $sep.Inventory*[decimal]0.45 + $sep.ContractAsset*[decimal]0.40 + $sep.PPE*[decimal]0.55 + [decimal]4.0 + [decimal]2.0
        $claims = $sep.AP + [decimal]20.0 + [decimal]6.8 + [decimal]4.5
        $df = [decimal]1
        foreach ($year in 1..6) { $df /= (1+$rate) }
        $unfloored = ($gross-$claims)*$df*1000/$constants.Shares
        return [pscustomobject]@{ ID='G'; Name=$case.Name; Probability=$case.Probability; Value=(ValueFloor $unfloored); Raw=$unfloored; RecoveryGross=$gross; Claims=$claims; Rows=@() }
    }
    $opening=Get-Opening $changes
    $state=$opening.State
    $g=Setting $changes Growth $constants.Growth
    $taxRate=Setting $changes Tax $constants.Tax
    $L=$opening.L
    if ($NoBorrow) { $L=[decimal]0 }
    $records=[System.Collections.Generic.List[object]]::new()
    $df=[decimal]1
    $pv=[decimal]0
    $fleet=[decimal]800
    $priorRevenue = $constants.FY26Revenue
    $held=$null
    for ($i=0; $i -lt 10; $i++) {
        $period=$i+1
        $row = Get-Operating $case $i $fleet $changes
        $fleet += $row.GasGW - 8
        $debt0 = $state.Debt
        $deal = [decimal]0
        $dealPPE = [decimal]0
        $dealIntangible = [decimal]0
        $dealGoodwill = [decimal]0
        $dealDebt = [decimal]0
        $breakFee = [decimal]0
        if ($period -eq 2) {
            if ($case.Block) { $breakFee=$constants.RegulatoryBreakFee }
            else {
                $deal=$constants.TrenchCost
                $dealPPE=$constants.TrenchPPE
                $dealIntangible=$constants.TrenchIntangible
                $dealGoodwill=$deal-$dealPPE-$dealIntangible
                if (!$NoBorrow) { $dealDebt=$constants.TrenchDebt }
            }
        }
        $capex=$row.Capex
        $depr=($state.PPE+$dealPPE)*[decimal]0.105+$capex*[decimal]0.055
        $amort= At $base LegacyAmort $i
        if (!$case.Block -and $period -ge 2) { $amort += [decimal]0.275 }
        $intangibleAvailable=$state.Intangible+$dealIntangible
        if ($amort -gt $intangibleAvailable) { $amort=$intangibleAvailable }
        $da=$depr+$amort
        $revenue=$row.Revenue
        $power=$row.Power; $grid=$row.Grid; $wind=$row.Wind; $elim=$row.Elim
        $ebit=$row.PowerEbitda+$row.GridEbitda+$row.WindEbitda-$row.Corporate-$da
        $stubFactor=[decimal]0
        if ($period -eq 1) {
            $stubFactor=$after
            $power=$power*$ry27+$stub.Power*$after; $grid=$grid*$ry27+$stub.Grid*$after
            $wind=$wind*$ry27+$stub.Wind*$after; $elim=$elim*$ry27+$stub.Elim*$after
            $revenue=$power+$grid+$wind-$elim
            $capex=$capex*$ry27+$stub.Capex*$after
            $depr=$depr*$ry27+$stub.DA*[decimal]0.55*$after
            $amort=$amort*$ry27+$stub.DA*[decimal]0.45*$after
            $da=$depr+$amort
            $ebit=$ebit*$ry27+$stub.EBIT*$after
        }
        $advanceSpread=(Setting $changes Advance 0.570)-[decimal]0.570
        $advanceRatio=(At $base AdvanceRatio $i)+(($advanceSpread+(D $case.AdvanceAdd))*([decimal]$i/9))
        $endState = @{
            AR=$revenue*(At $base Receivables $i); Inventory=$revenue*(At $base Inventory $i)
            ContractAsset=$revenue*(At $base ContractAsset $i); AP=$revenue*(At $base Payable $i)
            Advance=$revenue*$advanceRatio; OpCash=$opening.Minimum+$constants.Restricted+($revenue-$constants.FY26Revenue)*[decimal]0.035
            Pension=$state.Pension; NCI=$state.NCI
        }
        if ($Hold -and $null -ne $held) {
            $capex=$revenue*$held.Capex/$held.Revenue
            $da=$revenue*$held.DA/$held.Revenue
            $amort=$da*$held.Amort/$held.DA
            if ($amort -gt $intangibleAvailable) { $amort=$intangibleAvailable }
            $depr=$da-$amort
            $ebit=$revenue*$held.EBIT/$held.Revenue
            foreach ($key in @('AR','Inventory','ContractAsset','AP','Advance','OpCash')) { $endState[$key]=$revenue*$held.$key/$held.Revenue }
        }
        $advanceTaxTiming=Setting $changes TaxTiming $constants.AdvanceTaxTiming
        $endState.TaxTiming=ValueFloor ($opening.State.TaxTiming+($endState.Advance-$opening.State.Advance)*$advanceTaxTiming)
        $endState.PPE=$state.PPE+$capex+$dealPPE-$depr
        $endState.Intangible=$intangibleAvailable-$amort
        $endState.Goodwill=$state.Goodwill+$dealGoodwill
        $otherOrganic=$row.OtherInvestment
        if ($period -eq 1) { $otherOrganic=$otherOrganic*$ry27+$stub.Other*$stubFactor }
        $endState.Other=$state.Other+$otherOrganic
        $workingCapital=(WC $endState)-(WC $state)+$endState.OpCash-$state.OpCash
        $netOrganic=$capex-$da+$workingCapital+$otherOrganic
        $organicBorrow=$L*$netOrganic
        if ($organicBorrow -lt -($debt0+$dealDebt)) { $organicBorrow=-($debt0+$dealDebt) }
        $borrow=$organicBorrow+$dealDebt
        $endState.Debt=$debt0+$borrow
        $debtRate=$constants.ExistingRate
        if ($period -ge 5) { $debtRate=$constants.RefundingRate }
        $interest=$debt0*$debtRate+$dealDebt*$constants.RefundingRate
        $taxable=$ebit-$interest
        $tax=(ValueFloor ($taxable*$taxRate-$row.TaxShield))
        $paidTax=(ValueFloor (($taxable-$breakFee)*$taxRate-$row.TaxShield))
        $afterTaxBreak=$breakFee-($tax-$paidTax)
        $nci=[decimal]0.040+$revenue*[decimal]0.0005
        $netCommon=$taxable-$tax-$nci
        $ocf=$netCommon+$da-$capex-$workingCapital-$otherOrganic-$deal-$afterTaxBreak+$borrow
        $endState.Equity=$state.Equity+$netCommon-$afterTaxBreak-$ocf
        $balance=(NetAssets $endState)-($endState.Equity+$endState.Debt+$endState.NCI+$endState.Pension)
        if ((AbsDecimal $balance) -gt [decimal]'0.000000001') { throw "Unbalanced operating sheet for $($case.ID), period $period, $balance" }
        if ($endState.Intangible -lt 0 -or $endState.PPE -lt 0 -or $endState.Debt -lt 0) { throw 'Unfunded asset or debt roll-forward.' }
        $df /= (1+$rate)
        $periodPV=$ocf*$df
        $pv += $periodPV
        $denom=$power+$grid+$wind
        $segmentP=$row.PowerEbitda-$da*$power/$denom
        $segmentGrid=$row.GridEbitda-$da*$grid/$denom
        $segmentW=$row.WindEbitda-$da*$wind/$denom
        if ($period -eq 1) {
            $segmentP=$row.PowerEbitda*$ry27+$stub.PowerEbitda*$after-$da*$power/$denom
            $segmentGrid=$row.GridEbitda*$ry27+$stub.GridEbitda*$after-$da*$grid/$denom
            $segmentW=$row.WindEbitda*$ry27+$stub.WindEbitda*$after-$da*$wind/$denom
        }
        $rec = [pscustomobject]@{
            ID=$case.ID; Period=$period; Year=(2026+$period); Revenue=$revenue; Growth=$revenue/$priorRevenue-1; Power=$power; Grid=$grid; Wind=$wind; Elim=$elim
            PowerEBIT=$segmentP; GridEBIT=$segmentGrid; WindEBIT=$segmentW; CorporateEBIT=$ebit-$segmentP-$segmentGrid-$segmentW
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; CashTax=$paidTax+$endState.TaxTiming-$state.TaxTiming; CommonNI=$netCommon; Minority=$nci
            DA=$da; Depreciation=$depr; Amort=$amort; Capex=$capex; WCI=$workingCapital; OtherInvestment=$otherOrganic+$deal+$afterTaxBreak; Deal=$deal; BreakFee=$breakFee; DebtChange=$borrow
            OCF=$ocf; DF=$df; PV=$periodPV; GasGW=$row.GasGW; GasASP=$row.GasPrice; GasEquipment=$row.GasEquipment; PowerServ=$row.PowerServices; PowerOther=$row.OtherPowerEquipment; Nuclear=$row.NuclearAdded
            GridTransformers=$row.Transformers; GridSystems=$row.GridProjects; GridOther=$row.GridOther; TrenchRev=$row.TrenchRevenue
            WindGW=$row.WindGW; WindASP=$row.WindPrice; Repowers=$row.Repowers; WindEq=$row.WindEquipment; WindServ=$row.WindServices
            PowerDirect=$row.PowerDirectCost; GridDirect=$row.GridDirectCost; WindDirect=$row.WindDirectCost; PowerFactory=$row.PowerFactory; GridFactory=$row.GridFactory; WindFactory=$row.WindFactory; WindLoss=$row.WindLoss
            PowerSGA=$row.PowerSGA; GridSGA=$row.GridSGA; WindSGA=$row.WindSGA; PowerRD=$row.PowerRD; GridRD=$row.GridRD; WindRD=$row.WindRD; SBC=$row.SBC
            OpCash=$endState.OpCash; AR=$endState.AR; Inventory=$endState.Inventory; ContractAsset=$endState.ContractAsset; AP=$endState.AP; Advance=$endState.Advance
            NWC=(WC $endState); TaxTiming=$endState.TaxTiming; PPE=$endState.PPE; Intangible=$endState.Intangible; Goodwill=$endState.Goodwill; OtherNet=$endState.Other
            NetOpAssets=(NetAssets $endState); OpeningDebt=$debt0; Debt=$endState.Debt; Pension=$endState.Pension; NCI=$endState.NCI; OpEquity=$endState.Equity; Balance=$balance
        }
        if ($period -eq $case.Fade) { $held=$rec }
        $records.Add($rec)
        $state=$endState
        $priorRevenue=$revenue
    }
    $last=$records[9]
    $terminalReturn=$rate
    if ($case.Moat) { $terminalReturn=Setting $changes MoatReturn $constants.MoatReturn }
    $terminalRevenue=$last.Revenue*(1+$g)
    $terminalEBIT=$last.Margin*$terminalRevenue
    $nopat=$terminalEBIT*(1-$taxRate)
    $terminalInvestment=$g/$terminalReturn*$nopat
    $terminalInterest=$last.Debt*$constants.RefundingRate
    $terminalNI=($terminalEBIT-$terminalInterest)*(1-$taxRate)-$last.Minority*(1+$g)
    $terminalOCF=$terminalNI-$terminalInvestment+$L*$terminalInvestment
    $terminalValue=$terminalOCF/($rate-$g)
    $terminalPV=$terminalValue*$df
    $raw=($pv+$terminalPV+$opening.NetExcess)*1000/$constants.Shares
    [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Rows=$records; Value=(ValueFloor $raw); Raw=$raw
        PV=$pv; TerminalPV=$terminalPV; TerminalValue=$terminalValue; Excess=$opening.NetExcess; TerminalRev=$terminalRevenue
        R=$terminalReturn; ReinvestRate=$g/$terminalReturn; NOPAT=$nopat; TerminalNetInvestment=$terminalInvestment; TerminalNI=$terminalNI; TerminalInterest=$terminalInterest; TerminalOCF=$terminalOCF; L=$L
        Gap5=$records[4].Revenue/$case.Research5-1; Gap10=$last.Revenue/$case.Research10-1
    }
}

function Get-Weighted($values) {
    $total=[decimal]0
    foreach ($item in $values) { $total += $item.Probability*$item.Value }
    return $total
}
$overrides=@{}
if ($TestKey) { $overrides[$TestKey]=$TestValue }
$opening=Get-Opening $overrides
$results=foreach ($case in $cases) { Get-Case $case $discountRate $overrides }
$totalP=[decimal]0
foreach ($case in $cases) { $totalP += $case.Probability }
if ($totalP -ne 1) { throw 'Probabilities must add to one.' }
'Verified: 121/(1.10*1.10)=100; r={0:P2}; L={1:P4}, invested capital={2:N3}; valuation cash={3:N3}; excess cash={4:N3}; pension-adjusted bridge={5:N3}; Q4 FCF={6:N3}' -f $discountRate,$opening.L,$opening.IC,$opening.TodayCash,$opening.Excess,$opening.NetExcess,$opening.Q4Fcf
foreach ($result in $results) {
    if ($result.ID -eq 'G') {
        'G: gross proceeds={0:N2}; claims={1:N2}; floor value={2:N2}; raw={3:N2}' -f $result.RecoveryGross,$result.Claims,$result.Value,$result.Raw
        continue
    }
    '{0}: PV explicit {1:N3}, PV terminal {2:N3}, $/sh {3:N2}; P1 {4:N2}, P5 {5:N2} ({6:P1}), P10 {7:N2} ({8:P1}), P10 margin {9:P1}, P10 growth {10:P1}, TV OCF {11:N2}' -f $result.ID,$result.PV,$result.TerminalPV,$result.Value,$result.Rows[0].Revenue,$result.Rows[4].Revenue,$result.Gap5,$result.Rows[9].Revenue,$result.Gap10,$result.Rows[9].Margin,$result.Rows[9].Growth,$result.TerminalOCF
}
'Probability-weighted value: {0:N4}' -f (Get-Weighted $results)
if ($VolumesOnly -or $TestKey) { return }
$sensitivities = foreach ($case in $cases) {
    [pscustomobject]@{
        ID=$case.ID; Minus100=(Get-Case $case ($discountRate-[decimal]0.01) @{}).Value; Plus100=(Get-Case $case ($discountRate+[decimal]0.01) @{}).Value
        NoNewBorrowing=(Get-Case $case $discountRate @{} -NoBorrow).Value; HoldRatios=(Get-Case $case $discountRate @{} -Hold).Value
    }
}
$screens = foreach ($test in $ranges) {
    $lo=@{}; $lo[$test.Key]=$test.Low
    $hi=@{}; $hi[$test.Key]=$test.High
    $lowerValue=Get-Weighted $(foreach ($case in $cases) { Get-Case $case $discountRate $lo })
    $upperValue=Get-Weighted $(foreach ($case in $cases) { Get-Case $case $discountRate $hi })
    [pscustomobject]@{ Key=$test.Key; Assumption=$test.Name; Low=$test.Low; Base=$test.Base; High=$test.High; LowValue=$lowerValue; HighValue=$upperValue; Span=(AbsDecimal ($lowerValue-$upperValue)) }
}
$sensitivities | Format-Table -AutoSize
$screens | Sort-Object Span -Descending | Format-Table Key,Low,Base,High,LowValue,HighValue,Span -AutoSize
if ($WriteSchedules) {
    $results | ForEach-Object { $_.Rows } | Export-Csv "$PSScriptRoot/02-model-periods.csv" -NoTypeInformation -Encoding UTF8
    $results | Select-Object -ExcludeProperty Rows -Property * | Export-Csv "$PSScriptRoot/02-model-valuation.csv" -NoTypeInformation -Encoding UTF8
    $sensitivities | Export-Csv "$PSScriptRoot/02-model-sensitivities.csv" -NoTypeInformation -Encoding UTF8
    $screens | Sort-Object Span -Descending | Export-Csv "$PSScriptRoot/02-model-evidence-screen.csv" -NoTypeInformation -Encoding UTF8
    $opening.State.GetEnumerator() | Sort-Object Name | Export-Csv "$PSScriptRoot/02-model-opening.csv" -NoTypeInformation -Encoding UTF8
}


