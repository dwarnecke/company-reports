param(
    [ValidateSet('Initial','Final')][string]$Version = 'Final',
    [switch]$Export,
    [switch]$SkipRanges,
    [string[]]$RangeKeys
)
$ErrorActionPreference = 'Stop'

# USD millions, shares in millions, decimal rates. Amounts with no filed analogue are estimates.
$treasury = [decimal]0.0484
$equityPremium = [decimal]0.0462
$baseRate = $treasury + $equityPremium
$shares = [decimal]531.286892
$terminalGrowth = [decimal]0.030
$statutoryTax = [decimal]0.24
$fedTax = [decimal]0.21
$operatingCash = [decimal]120
$quarterDays = [decimal]92
$oldQuarterDays = [decimal]15
$elapsedQuarterDays = $quarterDays - $oldQuarterDays
$firstQuarterGuidanceStub = [decimal]510 - [decimal]318.549
$cashUseQ4 = [decimal]240
$cashSept = [decimal]1662.394
$offering = [decimal]1990
$strategicGross = [decimal]249.732
$strategicRecovery = [decimal]0.50
$interestReceivable = [decimal]14.126
$pension = [decimal]7.269
$oldAcquisitionClaims = [decimal]3.984
$septFinanceDebt = [decimal]67.114 + [decimal]28.392
$debtStart = $septFinanceDebt - [decimal]1.998 * $elapsedQuarterDays / $quarterDays
$oldBorrowCost = [decimal]0.070
$refinanceSpread = [decimal]0.020
$debtRefiRate = $treasury + $refinanceSpread
$pretaxNol = [decimal]450
$taxCredits = [decimal]25
$oldNolAnnualLimit = [decimal]100
$newNolConversion = [decimal]0.65
$localTaxFloor = [decimal]1
$offMarketOpening = [decimal]60
$offMarketRelease = [decimal[]](25,25,10)
$otherOperatingAssets = [decimal]156.541
$otherOperatingLiabilities = [decimal]71.604
$openingPpe = [decimal]833.423
$openingIntangibles = [decimal]1330.061
$openingGoodwill = [decimal]4122.103
$openingOperatingLeaseNet = [decimal]76.899 - [decimal]60.252
$openingReceivables = [decimal]165.076
$openingContractAssets = [decimal]57.230
$openingMaterials = [decimal]156.144
$openingPrepaids = [decimal]76.051
$openingTradeLiabilities = [decimal]225.368
$openingCustomerAdvances = [decimal]181.810
$otherOperatingAssets = [decimal]168.712
$otherOperatingLiabilities = [decimal]71.604
$openingNwc = $openingReceivables + $openingContractAssets + $openingMaterials + $openingPrepaids -
    $openingTradeLiabilities - $openingCustomerAdvances - $offMarketOpening
$latestInvestedCapital = $operatingCash + $openingNwc + [decimal]859.423 + [decimal]1145.061 +
    [decimal]3222.103 + $openingOperatingLeaseNet + $otherOperatingAssets - $otherOperatingLiabilities
$debtShare = $septFinanceDebt / $latestInvestedCapital
$cashUseBeforeValuation = $cashUseQ4 * $elapsedQuarterDays / $quarterDays
$openingExcessAssets = $cashSept + $offering - $cashUseBeforeValuation - $operatingCash +
    $strategicGross * $strategicRecovery + $interestReceivable - $pension - $oldAcquisitionClaims
$historicalCapital2024 = [decimal]383.862+[decimal]70.688-[decimal]54.393-[decimal]285.896-[decimal]23.545+30
$historicalCapital2025 = [decimal]3813.692+[decimal]2471.577-[decimal]3336.799-[decimal]91-[decimal]18.494+75
$historicalRoic2025 = [decimal]-633.715 / (($historicalCapital2024+$historicalCapital2025)/2)
$historicalRoicTtm = [decimal]-1270.456 / (($historicalCapital2025+$latestInvestedCapital)/2)
$distress = [ordered]@{ Cash=105; Receivables=45; Inventory=18; FabsAndEquipment=130; OtherAssets=20
    SecuredAndLease=110; EmployeeTaxAndTrade=112; CustomerClaims=80; WindDown=78 }
$distressYear = 5

# Calendar quarter and fiscal-year inputs in order: computing, adjacent platform, external foundry.
$q4_26 = [decimal[]](55,21.451,115)
$fy27 = [decimal[]](300,165,480)
$q4_27 = [decimal[]](95,48,127)
# Revenue drivers by product. Each pair holds revenue-recognized units and USDm per unit.
# Compute: systems, hosted QPU equivalents, installed support, funded development.
# Adjacent: security customers, network/sensor programs, space/data programs.
# Foundry: annual capacity in thousands of wafers, utilization, yield, USD thousands per wafer,
# followed by ATS/packaging count and price, and tools revenue in USDm.
$computing = @{
    A = @{ First=(11,14.5,6,5,27,1.2,6,12); Five=(30,19,85,6,100,1.8,20,12); Ten=(72,22,460,7,380,2.1,32,12.5) }
    B = @{ First=(11,14.5,6,5,27,1.2,6,12); Five=(17,18,30,6,50,1.8,12,12); Ten=(37,17.5,105,6,120,1.8,18,11.5) }
    C1 = @{ First=(11,14.5,6,5,27,1.2,6,12); Five=(5,20,5,4.5,20,1.2,8,11.5); Ten=(5,20,6,4.5,25,1.2,8,11.5) }
    C2 = @{ First=(11,14.5,6,5,27,1.2,6,12); Five=(3,18,3,4,13,1,6,12); Ten=(3,18,4,4,15,1,6,11) }
}
$adjacent = @{
    A = @{ First=(250,.20,24,2,21,3); Five=(1000,.30,50,2.5,42,3); Ten=(1800,.32,72,2.5,48,3) }
    B = @{ First=(250,.20,24,2,21,3); Five=(680,.28,40,2.3,32,3); Ten=(1300,.30,56,2.5,40,3) }
    C1 = @{ First=(250,.20,24,2,21,3); Five=(620,.26,32,2.5,23,3); Ten=(950,.28,44,2.5,25,3) }
    C2 = @{ First=(250,.20,24,2,21,3); Five=(1190,.27,32,2.25,19,3); Ten=(2000,.30,36,2.5,20,3) }
}
$firstFab = @(950,.72,.91,.49,33,4.5,25)
$foundry = @{
    A1 = @{ First=$firstFab; Five=(1320,.81,.92,.51,45,5,25); Ten=(1750,.86,.94,.52,68,5,25) }
    A2 = @{ First=$firstFab; Five=(390,.75,.92,.50,18,4.5,16); Ten=(520,.82,.93,.52,28,4.5,18) }
    B1 = @{ First=$firstFab; Five=(1130,.80,.92,.50,40,4.9,25); Ten=(1350,.85,.94,.51,56,4.9,25) }
    B2 = @{ First=$firstFab; Five=(390,.75,.92,.50,18,4.5,16); Ten=(450,.80,.93,.51,25,4.5,17) }
    C1 = @{ First=$firstFab; Five=(1130,.80,.92,.50,40,4.9,25); Ten=(1250,.84,.94,.51,55,4.9,27) }
    C2 = @{ First=$firstFab; Five=(275,.72,.92,.50,15,4.5,15); Ten=(210,.76,.93,.51,13,4.5,16) }
}
$cases = @(
    @{ Id='A1'; Name='Platform Leader'; Family='A'; P=[decimal]0.15; Years=20; Five=2700; Ten=8000; Retains=$true },
    @{ Id='A2'; Name='Leader Retrenches'; Family='A'; P=[decimal]0.05; Years=20; Five=2250; Ten=7250; Retains=$false },
    @{ Id='B1'; Name='Specialist Supplier'; Family='B'; P=[decimal]0.25; Years=20; Five=1650; Ten=3200; Retains=$true },
    @{ Id='B2'; Name='Specialist Retrenches'; Family='B'; P=[decimal]0.05; Years=20; Five=1300; Ten=2650; Retains=$false },
    @{ Id='C1'; Name='Programs Persist'; Family='C1'; P=[decimal]0.35; Years=10; Five=1100; Ten=1500; Retains=$true },
    @{ Id='C2'; Name='Security Pivot'; Family='C2'; P=[decimal]0.10; Years=10; Five=750; Ten=1050; Retains=$false }
)
$distressProbability = [decimal]0.05

# Operating assumptions. Terminal purchases and depreciation are built from assets and sales.
$firstComputeDirect = @(0.65,0.66,0.50,0.76)
$steadyComputeDirect = @{
    A=(.56,.33,.36,.65); B=(.61,.43,.42,.70); C1=(.66,.51,.44,.73); C2=(.69,.53,.46,.76)
}
$firstAdjacentDirect = @(.47,.72,.78)
$steadyAdjacentDirect = @(.32,.62,.66)
# Non-SBC engineering expense by stream. P1 dollars, P5 and later ratios.
$computeRd = @{ A=(255,.23,.145,.12); B=(255,.25,.15,.13); C1=(255,.32,.18,.18); C2=(255,.31,.16,.16) }
$adjRd = @{ A=(72,.22,.17,.145); B=(72,.21,.16,.14); C1=(72,.21,.12,.12); C2=(72,.22,.14,.14) }
$centralSell = @{ A=(95,.107,.088,.084); B=(95,.10,.085,.075); C1=(95,.09,.055,.055); C2=(95,.145,.12,.12) }
$centralAdmin = @{ A=(205,.115,.075,.064); B=(205,.11,.075,.055); C1=(205,.105,.055,.055); C2=(205,.12,.075,.075) }
$sbc = @{ A=(445,355,520,.055); B=(445,195,208,.050); C1=(445,83,53,.035); C2=(445,73,48,.046) }
$fabricationCostPerWafer = [decimal]0.265
$atsDirectCost = [decimal]0.62
$toolsDirectCost = [decimal]0.94
$foundryFixedPerCapacity = [decimal]0.050
$fixedOverheadEarly = [decimal]29
$otherCapexRates = [decimal[]](.025,.11,.19)
$baseComputeCapex = [decimal]0.070
$baseFabCapex = [decimal]0.105
$growthComputeCapex = [decimal]0.34
$growthFabCapex = [decimal]0.18
$capitalizedSoftwareRatio = [decimal]0.018
$ppeDepRate = [decimal]0.165
$softwareDepRate = [decimal]0.31
$ppeStepUp = [decimal[]](165,110,62,24,0)
$amortization = [decimal[]](190,190,185,170,165,145,125,100,60,0,0,0,0,0,0,0,0,0,0,0)
$cashIntegrationAndBuild = [decimal[]](45,33,24,17,10,5,0)
$cycle = @{ 4=[decimal]0.964; 5=[decimal]0.864; 6=[decimal]0.94; 13=[decimal]0.955; 14=[decimal]0.864; 15=[decimal]0.94 }
$latestPayouts = [decimal]0.0075
$receivableRatio = [decimal]0.13
$contractAssetRatio = [decimal]0.053
$materialsDirectRatio = [decimal]0.17
$prepaidSalesRatio = [decimal]0.050
$tradeCostRatio = [decimal]0.185
$customerAdvanceRatio = [decimal]0.17
$asymptoticGrowth = [decimal]0.036

# Tested ranges are individual inputs. The key research changes, if any, use the final map.
$initial = @{
    AHostedPrice=[decimal]7; AHostedCost=[decimal]0.33; ComputeRD=[decimal]1; SBC=[decimal]1
    PreDateCashUse=[decimal]240; FabWaferCost=[decimal]0.265; C1Central=[decimal]1
    PlatformCapex=[decimal]1; CustomerFunding=[decimal]0.17; TerminalGrowth=[decimal]0.03
    StrategicRecovery=[decimal]0.50; TaxLossUse=[decimal]0.65; P1Revenue=[decimal]1; BCashSell=[decimal]1
    BFleetUsage=[decimal]1; FoundryUtilization=[decimal]1; ShareCount=$shares
    C2SecurityPrice=[decimal]0.30; DebtRate=$debtRefiRate; OtherSpend=[decimal]1
}
$final = $initial.Clone()
$final.PlatformCapex = [decimal]1.10
$final.SBC = [decimal]1.08
$final.FabWaferCost = [decimal]0.275
$testRanges = [ordered]@{
    AHostedPrice=@(4.75,8.25); AHostedCost=@(.24,.52); ComputeRD=@(.83,1.25); SBC=@(.75,1.29)
    PreDateCashUse=@(165,335); FabWaferCost=@(.23,.32); C1Central=@(.83,1.23)
    PlatformCapex=@(.72,1.44); CustomerFunding=@(.10,.21); TerminalGrowth=@(.024,.04)
    StrategicRecovery=@(.25,.75); TaxLossUse=@(.35,.85); P1Revenue=@(.86,1.09); BCashSell=@(.87,1.23)
    BFleetUsage=@(.67,1.24); FoundryUtilization=@(.88,1.05); ShareCount=@(522.58,535.553)
    C2SecurityPrice=@(.20,.37); DebtRate=@(.063,.111); OtherSpend=@(.6,1.55)
}

function Blend([decimal]$From,[decimal]$To,[decimal]$Weight) {
    return $From + ($To - $From) * $Weight
}
function Sum-Decimal($Values) {
    $answer = [decimal]0
    foreach ($v in $Values) { $answer += [decimal]$v }
    return $answer
}
function Get-Track([string]$kind,[int]$year,[bool]$retains) {
    if ($year -le 5) {
        if ($kind -eq 'Foundry' -and -not $retains) { return [decimal](@(0,.08,.25,.65,1)[$year-1]) }
        return [decimal](@(0,.17,.38,.65,1)[$year-1])
    }
    if ($year -le 10) {
        if ($kind -in 'C1','C2','Foundry') { return [decimal](@(.26,.50,.71,.88,1)[$year-6]) }
        return [decimal](@(.12,.29,.50,.75,1)[$year-6])
    }
    return ($year - [decimal]10) / 10
}
function Get-Inputs($anchor,[int]$year,[string]$kind,[bool]$retains) {
    if ($year -le 5) { $from=$anchor.First; $to=$anchor.Five }
    else { $from=$anchor.Five; $to=$anchor.Ten }
    $weight = Get-Track $kind $year $retains
    $out = for ($j=0; $j -lt $from.Count; $j++) { Blend $from[$j] $to[$j] $weight }
    return ,([decimal[]]$out)
}
function Get-Revenue($case,[int]$year,$inputSet) {
    $family = $case.Family
    $id = $case.Id
    $anchorYear = [Math]::Min(10,$year)
    $q = Get-Inputs $computing[$family] $anchorYear $family $case.Retains
    $a = Get-Inputs $adjacent[$family] $anchorYear $family $case.Retains
    $f = Get-Inputs $foundry[$id] $anchorYear 'Foundry' $case.Retains
    $uptakeWeight=[Math]::Min([decimal]1,([decimal]$year-1)/9)
    if ($family -eq 'A') { $q[3] += ($inputSet.AHostedPrice-[decimal]7)*$uptakeWeight }
    if ($family -eq 'B') { $q[2] *= Blend 1 $inputSet.BFleetUsage $uptakeWeight }
    if ($id -eq 'C2') { $a[1] += ($inputSet.C2SecurityPrice-[decimal]0.30)*$uptakeWeight }
    $f[1] *= Blend 1 $inputSet.FoundryUtilization $uptakeWeight
    for ($late=11; $late -le $year; $late++) {
        $lateWeight = ([decimal]$late-11)/9
        $computeGrowthStart = if ($family -eq 'A') {[decimal]0.16} else {[decimal]0.094}
        $adjacentGrowthStart = if ($family -eq 'A') {[decimal]0.075} else {[decimal]0.060}
        $computeScale = 1 + (Blend $computeGrowthStart $asymptoticGrowth $lateWeight)
        $adjacentScale = 1 + (Blend $adjacentGrowthStart $asymptoticGrowth $lateWeight)
        $fabScale = 1 + (Blend ([decimal]0.052) $asymptoticGrowth $lateWeight)
        foreach ($j in 0,2,4,6) { $q[$j] *= $computeScale }
        foreach ($j in 0,2,4) { $a[$j] *= $adjacentScale }
        foreach ($j in 0,4,6) { $f[$j] *= $fabScale }
    }
    $quant = [decimal[]](($q[0]*$q[1]),($q[2]*$q[3]),($q[4]*$q[5]),($q[6]*$q[7]))
    $other = [decimal[]](($a[0]*$a[1]),($a[2]*$a[3]),($a[4]*$a[5]))
    $trough = if ($cycle.ContainsKey($year)) {$cycle[$year]} else {[decimal]1}
    if ($year -gt $case.Years-3) {
        # The P4-P6 and P13-P15 template implies a 2.32% average reduction over ten years.
        # Normalize the last three years across the cycle for the terminal cost base.
        $trough *= 1 - [decimal]0.0232 * ($year-($case.Years-3))/3
    }
    $fUnits=$f[0]*$f[1]*$f[2]*$trough
    $fab = [decimal[]](($fUnits*$f[3]),($f[4]*$f[5]*$trough),($f[6]*$trough))
    if ($year -eq 1) {
        $amount = for ($j=0; $j -lt 3; $j++) { $fy27[$j]+($q4_26[$j]-$q4_27[$j])*$oldQuarterDays/$quarterDays }
        $qscale=$amount[0]/(Sum-Decimal $quant)*$inputSet.P1Revenue
        $ascale=$amount[1]/(Sum-Decimal $other)*$inputSet.P1Revenue
        $fscale=$amount[2]/(Sum-Decimal $fab)*$inputSet.P1Revenue
        for ($j=0;$j -lt $quant.Count;$j++) { $quant[$j] *= $qscale }
        for ($j=0;$j -lt $other.Count;$j++) { $other[$j] *= $ascale }
        for ($j=0;$j -lt $fab.Count;$j++) { $fab[$j] *= $fscale }
        $fUnits *= $fscale
    }
    return [pscustomobject]@{ Compute=$quant; Adjacent=$other; Foundry=$fab; WaferUnits=$fUnits
        Capacity=$f[0]; Load=$f[1]*$trough; Yield=$f[2]; QpuCount=$q[2]; QpuRate=$q[3]
        SystemCount=$q[0]; SecurityCustomers=$a[0]; WaferPrice=$f[3] }
}
function Get-Expense($periodWeights,[decimal]$sales,[int]$year) {
    if ($year -le 5) { return Blend $periodWeights[0] ($periodWeights[1]*$sales) (([decimal]$year-1)/4) }
    if ($year -le 10) { return $sales * (Blend $periodWeights[1] $periodWeights[2] (([decimal]$year-5)/5)) }
    return $sales * (Blend $periodWeights[2] $periodWeights[3] (([decimal]$year-10)/10))
}
function Get-Dcf($case,$inputSet,[decimal]$rate,[bool]$noBorrow=$false,[bool]$freeze=$false) {
    $g = [decimal]$inputSet.TerminalGrowth
    if ($g -ge $rate) { throw 'Terminal growth must be less than the discount rate.' }
    $l = if ($noBorrow) {[decimal]0} else {$debtShare}
    $fabId = $case.Id
    $family = $case.Family
    $debt = $debtStart
    $goodwill = $openingGoodwill
    $netPpe = $openingPpe
    $intangibles = $openingIntangibles
    $software = [decimal]0
    $nwc = $openingNwc
    $oldNol = $pretaxNol
    $generatedNol = [decimal]0
    $credits = $taxCredits
    $offmarket = $offMarketOpening
    $otherLongAssets=$otherOperatingAssets+$openingOperatingLeaseNet
    $opCapital=$operatingCash+$nwc+$netPpe+$intangibles+$goodwill+$otherLongAssets-$otherOperatingLiabilities
    $ownerEquity=$opCapital-$debt
    $previousCompute = [decimal]260
    $previousCapacity = [decimal]950
    $previousSales = [decimal]0
    $factor=[decimal]1
    $present=[decimal]0
    $freezeYear = if ($case.Years -eq 20) {10} else {7}
    $reference=$null
    $rows=for ($year=1; $year -le $case.Years; $year++) {
        $mix=Get-Revenue $case $year $inputSet
        $compute=Sum-Decimal $mix.Compute
        $adj=Sum-Decimal $mix.Adjacent
        $fab=Sum-Decimal $mix.Foundry
        $sales=$compute+$adj+$fab
        $weight=[Math]::Min([decimal]1,([decimal]$year-1)/12)
        $computeDirect=[decimal]0
        $adjDirect=[decimal]0
        for ($j=0;$j -lt 4;$j++) {
            $steady=[decimal]$steadyComputeDirect[$family][$j]
            if ($j -eq 1 -and $family -eq 'A') { $steady=$inputSet.AHostedCost }
            $computeDirect += $mix.Compute[$j]*(Blend $firstComputeDirect[$j] $steady $weight)
        }
        for ($j=0;$j -lt 3;$j++) {
            $adjDirect += $mix.Adjacent[$j]*(Blend $firstAdjacentDirect[$j] $steadyAdjacentDirect[$j] $weight)
        }
        $resizeWeight=[Math]::Min([decimal]1,([decimal]$year-1)/6)
        $fixedFabEnd = if ($case.Retains) {[decimal]24} else {[decimal]13}
        $fabFixed=$mix.Capacity*$foundryFixedPerCapacity+(Blend $fixedOverheadEarly $fixedFabEnd $resizeWeight)
        $fabDirect=$mix.WaferUnits*$inputSet.FabWaferCost+$mix.Foundry[1]*$atsDirectCost+$mix.Foundry[2]*$toolsDirectCost+$fabFixed
        $rndQ=(Get-Expense $computeRd[$family] $compute $year) * $inputSet.ComputeRD
        $rndA=Get-Expense $adjRd[$family] $adj $year
        $rndF=$fab * [decimal]0.054+(Blend 9 7 $resizeWeight)
        $sell=Get-Expense $centralSell[$family] $sales $year
        $admin=Get-Expense $centralAdmin[$family] $sales $year
        $cashOpExScale=[decimal]1
        if ($fabId -eq 'C1') { $cashOpExScale=Blend 1 $inputSet.C1Central $resizeWeight }
        if ($family -eq 'B') { $sell *= Blend 1 $inputSet.BCashSell $resizeWeight }
        $sell *= $cashOpExScale
        $admin *= $cashOpExScale
        if ($fabId -in 'A2','B2','C2' -and $year -in 4,5,6) { $admin += [decimal]20*$inputSet.OtherSpend }
        $sbcValues=$sbc[$family]
        if ($year -le 5) { $stock=Blend $sbcValues[0] $sbcValues[1] (([decimal]$year-1)/4) }
        elseif ($year -le 10) { $stock=Blend $sbcValues[1] $sbcValues[2] (([decimal]$year-5)/5) }
        else { $stock=Blend ($sbcValues[2]/$reference.TenSales) ($sbcValues[3]) (([decimal]$year-10)/10); $stock *= $sales }
        $stock *= Blend 1 $inputSet.SBC ([Math]::Min([decimal]1,([decimal]$year-1)/4))
        $capCompute=($compute*$baseComputeCapex+[Math]::Max([decimal]0,$compute-$previousCompute)*$growthComputeCapex)*$inputSet.PlatformCapex
        $capFab=$fab*$baseFabCapex+[Math]::Max([decimal]0,$mix.Capacity-$previousCapacity)*$growthFabCapex
        $capAdj=[decimal]0
        for ($j=0;$j -lt 3;$j++) { $capAdj += $mix.Adjacent[$j]*$otherCapexRates[$j] }
        $softCap=($compute+$adj)*$capitalizedSoftwareRatio
        $capPpe=$capCompute+$capFab+$capAdj
        $capex=$capPpe+$softCap
        $extraDep=if ($year -le $ppeStepUp.Count) {$ppeStepUp[$year-1]} else {[decimal]0}
        $dep=[Math]::Min($netPpe+$capPpe,$netPpe*$ppeDepRate+$capPpe*$ppeDepRate/2+$extraDep)
        $amort=[Math]::Min($intangibles,[decimal]$amortization[$year-1])
        $softDep=[Math]::Min($software+$softCap,($software+$softCap/2)*$softwareDepRate)
        $da=$dep+$amort+$softDep
        $cashDirect=$computeDirect+$adjDirect+$fabDirect
        $ebit=$sales-$cashDirect-$rndQ-$rndA-$rndF-$sell-$admin-$stock-$da
        if ($year -le $offMarketRelease.Count) { $offmarket -= $offMarketRelease[$year-1] }
        $receivables=$sales*(Blend ([decimal]0.174) $receivableRatio $resizeWeight)
        $contractAssets=$sales*(Blend ([decimal]0.065) $contractAssetRatio $resizeWeight)
        $materials=$cashDirect*(Blend ([decimal]0.205) $materialsDirectRatio $resizeWeight)
        $prepaids=$sales*(Blend ([decimal]0.085) $prepaidSalesRatio $resizeWeight)
        $tradeLiabilities=($cashDirect+$rndQ+$rndA+$rndF+$sell+$admin)*(Blend ([decimal]0.192) $tradeCostRatio $resizeWeight)
        $advances=$sales*(Blend ([decimal]0.198) $inputSet.CustomerFunding $resizeWeight)
        $newNwc=$receivables+$contractAssets+$materials+$prepaids-$tradeLiabilities-$advances-$offmarket
        $other=if ($year -le $cashIntegrationAndBuild.Count) { [decimal]$cashIntegrationAndBuild[$year-1]*$inputSet.OtherSpend } else {[decimal]0}
        if ($freeze -and $year -gt $freezeYear) {
            $capex=$sales*$reference.CapexRatio
            $capPpe=$capex-$softCap
            $da=$sales*$reference.DaRatio
            $dep=$da-$amort-$softDep
            $ebit=$sales*$reference.Margin
            $receivables=$sales*$reference.ReceivablesRatio
            $contractAssets=$sales*$reference.ContractAssetsRatio
            $materials=$sales*$reference.MaterialsRatio
            $prepaids=$sales*$reference.PrepaidsRatio
            $tradeLiabilities=$sales*$reference.TradeLiabilitiesRatio
            $advances=$sales*$reference.AdvancesRatio
            $offmarket=$sales*$reference.OffMarketRatio
            $newNwc=$receivables+$contractAssets+$materials+$prepaids-$tradeLiabilities-$advances-$offmarket
        }
        if ($year -eq $freezeYear) {
            $reference=@{ Margin=$ebit/$sales; CapexRatio=$capex/$sales; DaRatio=$da/$sales
                ReceivablesRatio=$receivables/$sales; ContractAssetsRatio=$contractAssets/$sales
                MaterialsRatio=$materials/$sales; PrepaidsRatio=$prepaids/$sales
                TradeLiabilitiesRatio=$tradeLiabilities/$sales; AdvancesRatio=$advances/$sales
                OffMarketRatio=$offmarket/$sales; TenSales=$sales }
        }
        if ($year -eq 10) { $reference.TenSales=$sales }
        $newPpe=$netPpe+$capPpe-$dep
        $newSoftware=$software+$softCap-$softDep
        $newIntangibles=$intangibles-$amort
        $newOtherLongAssets=$otherLongAssets+$other
        $deltaNwc=$newNwc-$nwc
        $investment=$capex-$da+$deltaNwc+$other
        $newDebt=$l*$investment
        $interestRate=if ($year -le 4) {$oldBorrowCost} else {$inputSet.DebtRate}
        $interest=$interestRate*$debt
        $pretax=$ebit-$interest
        $taxable=$pretax+$amort*[decimal]0.25
        $currentTax=$localTaxFloor
        $nolUsed=[decimal]0
        $creditUsed=[decimal]0
        if ($taxable -gt 0) {
            $oldUsed=[Math]::Min($oldNol,[Math]::Min($oldNolAnnualLimit,[decimal]0.8*$taxable))
            $oldNol -= $oldUsed
            $newUsed=[Math]::Min($generatedNol,[decimal]0.8*$taxable-$oldUsed)
            $generatedNol -= $newUsed
            $nolUsed=$oldUsed+$newUsed
            $federalBeforeCredit=($taxable-$nolUsed)*$fedTax
            $creditUsed=[Math]::Min($credits,[Math]::Min([decimal]5,$federalBeforeCredit))
            $credits-=$creditUsed
            $currentTax=[Math]::Max($localTaxFloor,$federalBeforeCredit-$creditUsed+$taxable*($statutoryTax-$fedTax))
        } else { $generatedNol += -$taxable*$inputSet.TaxLossUse }
        $minority=$fab*$latestPayouts
        $netIncome=$pretax-$currentTax-$minority
        $ownerCf=$netIncome-$investment+$newDebt
        $ownersNewEquity=$ownerEquity+$netIncome-$ownerCf
        $newDebtBalance=$debt+$newDebt
        $newOpCapital=$operatingCash+$newNwc+$newPpe+$newIntangibles+$newSoftware+$goodwill+$newOtherLongAssets-$otherOperatingLiabilities
        $errorAmount=$newOpCapital-$ownersNewEquity-$newDebtBalance
        if ([Math]::Abs($errorAmount) -gt [decimal]0.000000001) { throw "Balance sheet failure for ${fabId}, P${year}: $errorAmount" }
        $factor *= 1+$rate
        $pv=$ownerCf/$factor
        $present += $pv
        $growth=if ($previousSales -gt 0) {$sales/$previousSales-1} else {$null}
        [pscustomobject]@{ ID=$fabId; Period=$year; Date=('12/16/'+(2026+$year)); Revenue=$sales; Growth=$growth
            SystemRevenue=$mix.Compute[0]; HostedRevenue=$mix.Compute[1]; SupportRevenue=$mix.Compute[2]; ComputeDevelopment=$mix.Compute[3]
            SecurityRevenue=$mix.Adjacent[0]; SensingNetworkRevenue=$mix.Adjacent[1]; SpaceRevenue=$mix.Adjacent[2]
            WaferRevenue=$mix.Foundry[0]; FabDevelopment=$mix.Foundry[1]; ToolRevenue=$mix.Foundry[2]
            Compute=$compute; Adjacent=$adj; Foundry=$fab; Systems=$mix.SystemCount; HostedQpus=$mix.QpuCount
            HostedYield=$mix.QpuRate; SecurityCustomers=$mix.SecurityCustomers; FabCapacity=$mix.Capacity
            FabLoad=$mix.Load; FabYield=$mix.Yield; FabWaferPrice=$mix.WaferPrice
            ComputeDirectCost=$computeDirect; AdjacentDirectCost=$adjDirect; FabDirectCost=$fabDirect; FabFixedCost=$fabFixed
            ComputeRD=$rndQ; AdjacentRD=$rndA; FoundryRD=$rndF; CashSelling=$sell; CashAdmin=$admin; SBC=$stock
            Depreciation=$dep; SoftwareAmort=$softDep; AcquisitionAmort=$amort; DA=$da; OperatingIncome=$ebit; Margin=$ebit/$sales
            OpeningDebt=$debt; CashInterest=$interest; Pretax=$pretax; CashTax=$currentTax; NOLUsed=$nolUsed
            CreditsUsed=$creditUsed; ClosingOldNOL=$oldNol; ClosingNewNOL=$generatedNol; MinorityIncome=$minority; NetCommon=$netIncome
            ComputeCapex=$capCompute; FabCapex=$capFab; AdjacentCapex=$capAdj; SoftwareCapex=$softCap
            Capex=$capex; WCInvestment=$deltaNwc; OtherInvestment=$other; NetInvestment=$investment
            NetBorrowing=$newDebt; OCF=$ownerCf; DiscountFactor=1/$factor; PresentOCF=$pv
            OperatingCash=$operatingCash; Receivables=$receivables; ContractAssets=$contractAssets
            Materials=$materials; Prepaids=$prepaids; TradeLiabilities=$tradeLiabilities; CustomerAdvances=$advances
            NoncashContractLiability=$offmarket; NWC=$newNwc; PPE=$newPpe; Intangibles=$newIntangibles; Software=$newSoftware
            Goodwill=$goodwill; OtherOperatingAssets=$newOtherLongAssets; OtherOperatingLiabilities=$otherOperatingLiabilities
            InvestedCapital=$newOpCapital; Debt=$newDebtBalance; OwnerEquity=$ownersNewEquity; BalanceCheck=$errorAmount }
        $netPpe=$newPpe; $intangibles=$newIntangibles; $software=$newSoftware; $nwc=$newNwc
        $otherLongAssets=$newOtherLongAssets; $debt=$newDebtBalance; $ownerEquity=$ownersNewEquity
        $previousCompute=$compute; $previousCapacity=$mix.Capacity; $previousSales=$sales
    }
    $last=$rows[-1]
    $terminalSales=$last.Revenue*(1+$g)
    $terminalEbit=$terminalSales*$last.Margin
    $taxedEbit=$terminalEbit*(1-$statutoryTax)
    $terminalInterest=$last.Debt*$inputSet.DebtRate
    $termMinority=$last.Foundry*(1+$g)*$latestPayouts
    $terminalTax=[Math]::Max($localTaxFloor,($terminalEbit-$terminalInterest)*$statutoryTax)
    $terminalNet=$terminalEbit-$terminalInterest-$terminalTax-$termMinority
    $investmentShare=$g/$rate
    $terminalInvest=$investmentShare*$taxedEbit
    $terminalBorrow=$l*$terminalInvest
    $terminalCf=$terminalNet-$terminalInvest+$terminalBorrow
    $terminalValue=$terminalCf/($rate-$g)
    $valueOfTerminal=$terminalValue/$factor
    $excess=$openingExcessAssets+($cashUseQ4-$inputSet.PreDateCashUse)*$elapsedQuarterDays/$quarterDays+
        $strategicGross*($inputSet.StrategicRecovery-$strategicRecovery)
    $equity=$present+$valueOfTerminal+$excess
    return [pscustomobject]@{ ID=$fabId; Name=$case.Name; Probability=$case.P; Years=$case.Years; Rows=$rows
        Grow=$g; Rate=$rate; R=$rate; BorrowShare=$l; ReinvestmentShare=$investmentShare
        TerminalSales=$terminalSales; TerminalEbit=$terminalEbit; TerminalNopat=$taxedEbit; TerminalTax=$terminalTax
        TerminalInterest=$terminalInterest; TerminalNet=$terminalNet; TerminalInvest=$terminalInvest
        TerminalBorrow=$terminalBorrow; TerminalCf=$terminalCf; TerminalValue=$terminalValue
        PvTerminal=$valueOfTerminal; PvPeriods=$present; Excess=$excess; UnflooredEq=$equity; UnflooredPerShare=$equity/$inputSet.ShareCount
        Value=[Math]::Max([decimal]0,$equity/$inputSet.ShareCount); LastMargin=$last.Margin; LastGrowth=$last.Growth
        P5=$rows[4].Revenue; P10=$rows[9].Revenue; FreezeYear=$freezeYear }
}
function Get-Distress([decimal]$Rate,[decimal]$Shares) {
    $assets=Sum-Decimal @($distress.Cash,$distress.Receivables,$distress.Inventory,$distress.FabsAndEquipment,$distress.OtherAssets)
    $claims=Sum-Decimal @($distress.SecuredAndLease,$distress.EmployeeTaxAndTrade,$distress.CustomerClaims,$distress.WindDown)
    $factor=[decimal]1
    for ($i=1;$i -le $distressYear;$i++) { $factor*=1+$Rate }
    $raw=($assets-$claims)/$factor
    return [pscustomobject]@{ ID='D'; Name='Financial Restructuring'; Probability=$distressProbability; Years=$distressYear
        UnflooredEq=$raw; UnflooredPerShare=$raw/$Shares; Value=[Math]::Max([decimal]0,$raw/$Shares)
        Assets=$assets; Claims=$claims }
}
function Get-Weighted($results) {
    $total=[decimal]0
    foreach ($item in $results) { $total += $item.Value*$item.Probability }
    return $total
}
function Get-All($parameters,[decimal]$rate,[bool]$noBorrow=$false,[bool]$freeze=$false) {
    foreach ($case in $cases) { Get-Dcf $case $parameters $rate $noBorrow $freeze }
    Get-Distress $rate $parameters.ShareCount
}
$testDiscount=[decimal]1
for ($n=0;$n -lt 2;$n++) { $testDiscount *= [decimal]1.1 }
if ($testDiscount -ne [decimal]1.21 -or [decimal]121/$testDiscount -ne 100) { throw 'Discount unit check failed.' }
$probabilityTotal=$distressProbability
foreach ($case in $cases) { $probabilityTotal += $case['P'] }
if ($probabilityTotal -ne 1) { throw "Probability check failed: $probabilityTotal" }
if ((Sum-Decimal $q4_26) -ne $firstQuarterGuidanceStub) { throw 'FY2026 stub revenue check failed.' }
$parameters = if ($Version -eq 'Initial') {$initial} else {$final}
$results=@(Get-All $parameters $baseRate)
$lowerRate=@(Get-All $parameters ($baseRate-[decimal]0.01))
$higherRate=@(Get-All $parameters ($baseRate+[decimal]0.01))
$noBorrowing=@(Get-All $parameters $baseRate $true $false)
$frozen=@(Get-All $parameters $baseRate $false $true)
$sens=for ($i=0; $i -lt $results.Count; $i++) {
    [pscustomobject]@{ ID=$results[$i].ID; LowRate=$lowerRate[$i].Value; HighRate=$higherRate[$i].Value
        NoBorrow=$noBorrowing[$i].Value; PreFade=$frozen[$i].Value }
}
$rangeResults=foreach ($key in $testRanges.Keys) {
    if ($SkipRanges) { break }
    if ($RangeKeys -and $key -notin $RangeKeys) { continue }
    $a=$parameters.Clone(); $b=$parameters.Clone()
    $a[$key]=[decimal]$testRanges[$key][0]
    $b[$key]=[decimal]$testRanges[$key][1]
    $x=Get-Weighted @(Get-All $a $baseRate)
    $y=Get-Weighted @(Get-All $b $baseRate)
    [pscustomobject]@{ Assumption=$key; Low=$a[$key]; Central=$parameters[$key]; High=$b[$key]
        LowValue=$x; HighValue=$y; AbsoluteSpread=[Math]::Abs($y-$x) }
}
foreach ($case in $cases) {
    $out=$results | Where-Object ID -eq $case.Id
    if ([Math]::Abs($out.P5/$case.Five-1) -gt [decimal]0.25 -or [Math]::Abs($out.P10/$case.Ten-1) -gt [decimal]0.25) {
        throw "Revenue size check failed for $($case.Id)."
    }
    if ([Math]::Abs($out.LastGrowth-$terminalGrowth) -gt [decimal]0.02) { throw "Terminal growth convergence failed for $($case.Id)." }
}
[pscustomobject]@{ Version=$Version; T10=$treasury; ERP=$equityPremium; Discount=$baseRate; Shares=$shares
    LatestCapital=$latestInvestedCapital; FinancingDebt=$septFinanceDebt; L=$debtShare; OpeningFinancing=$debtStart
    PreValuationCashUsed=$cashUseBeforeValuation; ExcessAssets=$openingExcessAssets
    HistoricalCapital2024=$historicalCapital2024; HistoricalCapital2025=$historicalCapital2025
    ROIC2025=$historicalRoic2025; RoicTTM=$historicalRoicTtm
    WeightedValue=(Get-Weighted $results) } | Format-List
$results | Select-Object ID,P5,P10,LastGrowth,LastMargin,PvPeriods,PvTerminal,UnflooredPerShare,Value | Format-Table -AutoSize
$sens | Format-Table -AutoSize
$rangeResults | Sort-Object AbsoluteSpread -Descending | Format-Table -AutoSize
if ($Export) {
    $directory=Split-Path -Parent $PSCommandPath
    $tag=$Version.ToLowerInvariant()
    $results.Rows | Where-Object {$_} | Export-Csv (Join-Path $directory "02-model-${tag}-schedules.csv") -NoTypeInformation -Encoding UTF8
    $results | Select-Object -Property * -ExcludeProperty Rows | Export-Csv (Join-Path $directory "02-model-${tag}-valuation.csv") -NoTypeInformation -Encoding UTF8
    $sens | Export-Csv (Join-Path $directory "02-model-${tag}-sensitivity.csv") -NoTypeInformation -Encoding UTF8
    $rangeResults | Sort-Object AbsoluteSpread -Descending | Export-Csv (Join-Path $directory "02-model-${tag}-ranges.csv") -NoTypeInformation -Encoding UTF8
}

