param(
    [ValidateSet('Original','Cycle','Waterfall','Corrected')][string]$Edition='Corrected',
    [decimal]$RateChange=0,
    [switch]$WithoutNewDebt,
    [switch]$FreezeBeforeFade,
    [switch]$AsObject
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Load only the original literal forecast inputs, never its functions or calculated schedules.
$driverText = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$driverMatch = [regex]::Match($driverText,'(?s)(\$inputs = @\{.*?\r?\n\})\r?\nforeach.*?(\$paths = @\(.*?\r?\n\))\r?\n\[decimal\]\$restructuringProbability')
if (-not $driverMatch.Success) { throw 'Driver blocks missing.' }
$inputs = $null
$paths = $null
. ([scriptblock]::Create($driverMatch.Groups[1].Value + [Environment]::NewLine + $driverMatch.Groups[2].Value))
if ($null -eq $inputs -or $null -eq $paths) { throw 'Driver blocks incomplete.' }

function DecimalSum([decimal[]]$items) {
    [decimal]$sum=0
    foreach ($item in $items) { $sum += $item }
    $sum
}
function CheckClose([decimal]$difference, [string]$label) {
    if ($difference -gt [decimal]0.000000001 -or $difference -lt [decimal](-0.000000001)) {
        throw "$label, discrepancy $difference"
    }
}
function Cents([decimal]$value) { [decimal]::Round($value,2,[MidpointRounding]::AwayFromZero) }

# Filing and calendar inputs explicitly reconstructed. Dollar and share totals are in billions.
[decimal[]]$nineMonths = @(23.275,12.807,([decimal]19.796-[decimal]9.336),9.336,2.932,-0.170)
[decimal[]]$fourthQuarter = @(6.850,5.100,4.180,4.180,1.020,0.040)
[decimal[]]$fy = @(for ($j=0; $j -lt 6; $j++) { $nineMonths[$j]+$fourthQuarter[$j] })
[decimal]$fyIndustrial = (DecimalSum $fy) - $fy[4]
[decimal]$cut = [decimal]27/92
[decimal]$shares = ([decimal]457594174 - 400000 + 1800000)/1000000000
[decimal]$industrialDebt = [decimal]0.036+[decimal]10.614
[decimal]$financeDebt = [decimal]4.855+[decimal]8.144+[decimal]21.552
[decimal]$financialReceivables = [decimal]19.679+[decimal]16.338
[decimal]$baseLicenseIncome = [decimal]0.143-[decimal]0.105+[decimal]0.104
[decimal]$licenseGrowth = 0.01
[decimal]$noncurrentSecuritiesFraction = 0.50
[decimal]$reportedEquity = [decimal]21.482
[decimal]$securities = [decimal]1.572
[decimal]$cashHeld = $inputs.CashMinimum+$inputs.TrappedCash
[decimal]$septemberSurplus = [decimal]7.102+$securities-$cashHeld
[decimal]$leverage = $industrialDebt/($industrialDebt+$reportedEquity-$septemberSurplus)
[decimal]$dividend = [decimal]1.63*($shares-[decimal]0.0018)
[decimal]$excess = $septemberSurplus+(1-$cut)*($inputs.StubCfo-$inputs.StubQ4PlantCapex)-$dividend-$inputs.StubRepurchases-[decimal]1.240
[decimal]$equityAtDate = $reportedEquity+(1-$cut)*$inputs.StubQ4Profit-$dividend-$inputs.StubRepurchases-$excess
[decimal]$cashAtDate = $cashHeld+[decimal]0.827
[decimal]$ppeAtDate = [decimal]16.011+(1-$cut)*$inputs.StubQ4NetPpe
[decimal]$intangibleAtDate = [decimal]0.409+[decimal]5.905+[decimal]1.240
[decimal]$tradeLeftInIndustry = ([decimal]13.440+[decimal]3.348)-($financialReceivables-([decimal]11.051+[decimal]14.402))
[decimal]$ordinaryAccruals = [decimal]10.573+[decimal]6.038+[decimal]2.663
[decimal]$nwcAtDate = $tradeLeftInIndustry+[decimal]22.214-$ordinaryAccruals-[decimal]5.329+(1-$cut)*$inputs.StubQ4Nwc
[decimal]$operatingLoanNet = $financialReceivables-$financeDebt
[decimal]$remainingNetAssets = $equityAtDate+$industrialDebt-$cashAtDate-$ppeAtDate-$intangibleAtDate-$nwcAtDate-$operatingLoanNet
[decimal]$discountRate = [decimal]0.0508+[decimal]0.0462+$RateChange
[decimal]$growth = $inputs.Growth
[decimal]$taxRate = $inputs.Tax
[decimal]$discountStep = 1/(1+$discountRate)
CheckClose ((DecimalSum $nineMonths)-[decimal]58.640) 'FY2026 revenue inputs'
CheckClose ($shares-$inputs.Shares) 'Dilution bridge'
CheckClose (([decimal]121/([decimal]11*[decimal]11))-1) 'Decimal smoke test'

# Independently build the eight separate unit or service revenue streams.
$fade = @{ A=4; B=4; C=3; E=2; D=2 }
[decimal[]]$cycleWeights = @(0.40,0.17,0.42,0.15,0.25,0.10,0.33,0.13)
[decimal[]]$variableOverhead = @(0.046,0.058,0.058,0.052)
[decimal[]]$fixedOverhead = @(0.90,0.67,0.56,0.65)
[decimal[]]$serviceAdds = @(0,0.008,0.025,0)
$answers = @(foreach ($path in $paths) {
    [decimal[]]$trend = @(1,1,1,1,1,1,1,1)
    [decimal]$powerFleet = $inputs.PowerOpeningFleet
    [decimal]$priceGen = $inputs.PowerPrice
    [decimal]$elapsedInflation = 1
    [decimal]$lastIndustrial = $fyIndustrial
    [decimal]$lastSales = DecimalSum $fy
    [decimal]$loanBalance = $financialReceivables
    [decimal]$assetFunding = $financeDebt
    [decimal]$tradeCapital = $nwcAtDate
    [decimal]$requiredCash = $cashAtDate
    [decimal]$plant = $ppeAtDate
    [decimal]$acquisitionAssets = $intangibleAtDate
    [decimal]$debt = $industrialDebt
    [decimal]$equity = $equityAtDate
    [decimal]$pvYears = 0
    [decimal]$licenseIncome = 0
    [decimal]$df = 1
    $annual = [Collections.Generic.List[object]]::new()

    for ($n=1; $n -le 10; $n++) {
        $k = $n-1
        if ($Edition -eq 'Corrected') {
            if ($n -eq 1) { $licenseIncome = $baseLicenseIncome }
            else { $licenseIncome *= 1+$licenseGrowth }
        }
        [decimal]$age = [decimal]$n/10
        [decimal]$dealerLoss = [decimal]$path.Erosion*$age
        [decimal]$equipmentPriceGrowth = $inputs.UnitPriceGrowth+[decimal]$path.PriceDrift
        $elapsedInflation *= 1+$inputs.UnitPriceGrowth
        [decimal]$generationInflation = $inputs.UnitPriceGrowth
        if ($n -le 3) { $generationInflation = $inputs.PowerEarlyPriceGrowth }
        if ($path.ID -in @('C','E') -and $n -in 4..6) { $generationInflation -= [decimal]0.013 }
        $priceGen *= 1+$generationInflation
        [decimal[]]$growthDrivers = @(
            (1+[decimal]$path.CiUnits[$k])*(1+$equipmentPriceGrowth)
            1+[decimal]$path.CiService[$k]
            (1+[decimal]$path.RiUnits[$k])*(1+$equipmentPriceGrowth)
            1+[decimal]$path.RiService[$k]
            1+[decimal]$path.Rail[$k]+$equipmentPriceGrowth
            1+[decimal]$path.OtherPe[$k]-[decimal]0.003
            1+[decimal]$path.OtherPe[$k]+[decimal]0.004
            1+[decimal]0.021
        )
        for ($j=0; $j -lt 8; $j++) { $trend[$j] *= $growthDrivers[$j] }
        [decimal]$rail = $fy[1]*$inputs.RiRailFraction*$trend[4]
        [decimal]$otherPower = $inputs.Fiscal26OilGas*$trend[5]+($fy[2]-$inputs.Fiscal26OilGas)*$trend[6]
        [decimal]$pgUnit = $path.PowerGW[$k]
        [decimal]$linearPartsPricing = 1+$equipmentPriceGrowth*$n
        [decimal[]]$lines = @(
            $fy[0]*$inputs.CiNewRevenueFraction*$trend[0]
            $fy[0]*(1-$inputs.CiNewRevenueFraction)*$trend[1]*$linearPartsPricing+$inputs.FabickIncrementalSales*$trend[7]*(1-5*$dealerLoss)
            $fy[1]*$inputs.RiNewRevenueFraction*$trend[2]+[decimal]0.61*$rail
            $fy[1]*(1-$inputs.RiNewRevenueFraction-$inputs.RiRailFraction)*$trend[3]*$linearPartsPricing+[decimal]0.39*$rail
            $pgUnit*$priceGen
            $powerFleet*$inputs.PowerServiceYield*$elapsedInflation*[decimal]$path.PowerCapture[$k]
            $otherPower*$inputs.OtherPeHardwareFraction
            $otherPower*(1-$inputs.OtherPeHardwareFraction)
        )
        if ($n -eq 1) {
            [decimal[]]$fractions = @($inputs.CiNewRevenueFraction,[decimal]0.59,[decimal]0.66,$inputs.OtherPeHardwareFraction)
            [int[]]$quarterMap = @(0,1,3,2)
            for ($j=0; $j -lt 4; $j++) {
                $line = $j*2
                [decimal]$hold = $fourthQuarter[$quarterMap[$j]]
                [decimal]$keep = 1-$cut*$inputs.Fiscal27Q4Mix[$j]
                $lines[$line] = $lines[$line]*$keep+$hold*$cut*$fractions[$j]
                $lines[$line+1] = $lines[$line+1]*$keep+$hold*$cut*(1-$fractions[$j])
            }
        }
        [decimal]$ancillary = [decimal]0.04*$trend[7]
        [decimal]$beforeCycle = (DecimalSum $lines)+$ancillary
        [decimal]$financialFees = [decimal]0.92*$trend[7]*(1-2*$dealerLoss)
        [decimal]$loanBaseCoefficient = $loanBalance*$inputs.FinanceYield*[decimal]0.62/(2*$lastIndustrial)
        [decimal]$financeAtZeroIndustry = $loanBalance*$inputs.FinanceYield*(1+([decimal]0.013-[decimal]0.62)/2)+$financialFees
        [decimal]$cycle = 0
        if ($n -in 7,8) {
            [decimal]$dollarWeight = 0
            for ($j=0;$j -lt 8;$j++) { $dollarWeight += $cycleWeights[$j]*$lines[$j] }
            [decimal]$targetIndustrial = $beforeCycle*(1-$inputs.CycleDecline*[decimal]0.46)
            if ($n -eq 7) {
                $targetIndustrial = $lastIndustrial*(1-$inputs.CycleDecline)
                if ($Edition -ne 'Original') {
                    $targetIndustrial = ($lastSales*(1-$inputs.CycleDecline)-$financeAtZeroIndustry)/(1+$loanBaseCoefficient)
                }
            }
            $cycle = ($beforeCycle-$targetIndustrial)/$dollarWeight
            for ($j=0;$j -lt 8;$j++) { $lines[$j] *= 1-$cycleWeights[$j]*$cycle }
        }
        $powerFleet = $powerFleet*(1-$inputs.PowerRetire)+$pgUnit*(1-[decimal]0.25*$cycle)*[decimal]$path.PowerDuty
        [decimal]$industrial = (DecimalSum $lines)+$ancillary
        [decimal[]]$segmentSales = @(($lines[0]+$lines[1]),($lines[2]+$lines[3]),($lines[4]+$lines[5]),($lines[6]+$lines[7]))
        [decimal]$factoryDrag = $path.FactoryCost[$k]
        [decimal]$normalizingCost = [decimal]0.017*(1-$age)+$inputs.PriceCostRetained*$age
        [decimal]$absorb = [decimal]0.039*$cycle
        [decimal[]]$equipmentMargins = @(
            [decimal]0.220+$normalizingCost-$dealerLoss-$absorb
            [decimal]0.200+$normalizingCost-$dealerLoss-$absorb
            [decimal]0.274+$normalizingCost-$factoryDrag-[decimal]0.60*$absorb-[decimal]0.22*$dealerLoss
            [decimal]0.228+$normalizingCost-[decimal]0.26*$factoryDrag-[decimal]0.78*$absorb-[decimal]0.28*$dealerLoss
        )
        [decimal]$cogs = $industrial
        [decimal]$sgard = 0
        for ($j=0;$j -lt 4;$j++) {
            $cogs -= $segmentSales[$j]*$equipmentMargins[$j]+$lines[2*$j+1]*($inputs.ServiceGrossPremium+$serviceAdds[$j])
            $sgard += $segmentSales[$j]*$variableOverhead[$j]+$fixedOverhead[$j]*$trend[7]
        }
        [decimal]$industrialEbit = $industrial-$cogs-$sgard-($inputs.CorporateVariable+$inputs.BaseSbc)*$industrial-[decimal]0.745*$trend[7]-[decimal]0.24*$cycle-3*$dealerLoss
        [decimal]$loansNext = $loanBalance*([decimal]1.013+[decimal]0.62*($industrial/$lastIndustrial-1))
        [decimal]$financeSales = ($loanBalance+$loansNext)*$inputs.FinanceYield/2+$financialFees
        if ($n -eq 1) { $financeSales=$financeSales*(1-$cut*$inputs.Fiscal27Q4Mix[4])+$cut*$fourthQuarter[4] }
        [decimal]$sales = $industrial+$financeSales
        if ($Edition -ne 'Original' -and $n -eq 7) { CheckClose ($sales/$lastSales-(1-$inputs.CycleDecline)) "$($path.ID) cycle" }
        [decimal]$leaseDa = ($loanBalance+$loansNext)*[decimal]0.021/2
        [decimal]$captiveCost = $assetFunding*($inputs.FinanceInterest+[decimal]0.004*(1-$age)+[decimal]0.003*$cycle+[decimal]0.10*$dealerLoss)+$loanBalance*($inputs.FinanceCreditCost+[decimal]0.011*$cycle+[decimal]0.058*$dealerLoss)+$leaseDa+[decimal]0.205*$financeSales
        [decimal]$ebit = $industrialEbit+$financeSales-$captiveCost
        [decimal]$workingReceivables = [decimal]0.085*$industrial
        [decimal]$inventory = $cogs*($inputs.InventoryToCogs+[decimal]0.020*(1-$age)+[decimal]0.022*$cycle)
        [decimal]$accruals = [decimal]0.246*$industrial
        [decimal]$advances = [decimal]0.041*$industrial+$inputs.AdvanceToPg*$segmentSales[2]
        [decimal]$cashNext = $cashAtDate+[decimal]0.043*($industrial-$fyIndustrial)
        [decimal]$leasePurchases = ($loanBalance+$loansNext)*[decimal]0.035/2
        [decimal]$depreciation = $industrial*$inputs.IndustrialDaRate+($plant-$ppeAtDate)*[decimal]0.040+$leaseDa
        [decimal]$purchases = $industrial*$inputs.StableCapex+$leasePurchases+[decimal]$path.ExtraPlant[$k]
        $ebit += $licenseIncome
        if ($FreezeBeforeFade -and $n -gt $fade[$path.ID]) {
            $anchor = $annual[$fade[$path.ID]-1]
            [decimal]$multiple = $sales/$anchor.Revenue
            $ebit=$anchor.Ebit*$multiple
            $purchases=$anchor.Capex*$multiple
            $depreciation=$anchor.Da*$multiple
            $workingReceivables=$anchor.Receivables*$multiple
            $inventory=$anchor.Inventory*$multiple
            $accruals=$anchor.Accruals*$multiple
            $advances=$anchor.Advances*$multiple
        }
        [decimal]$tradeCapitalNext = $workingReceivables+$inventory-$accruals-$advances
        [decimal]$additions = $industrial*$inputs.OtherReinvestment
        if ($n -eq 1) { $additions += [decimal]0.165 }
        [decimal]$recoveries = [decimal]0.57*$leasePurchases+[decimal]0.0011*$industrial
        [decimal]$newAssetFunding = ($loansNext-$loanBalance)*$inputs.FinanceFundingShare
        [decimal]$otherNet = ($loansNext-$loanBalance)-$newAssetFunding+$additions-$recoveries
        [decimal]$deltaWc = ($tradeCapitalNext-$tradeCapital)+($cashNext-$requiredCash)
        [decimal]$net = $purchases-$depreciation+$deltaWc+$otherNet
        [decimal]$issue = $net*$leverage
        if ($WithoutNewDebt -and $issue -gt 0) { $issue = 0 }
        if ($issue -lt -$debt) { $issue = -$debt }
        [decimal]$pretax = $ebit-$inputs.DebtInterest*$debt
        [decimal]$tax = $pretax*$taxRate
        if ($n -le 4) { $tax -= [decimal]0.025 }
        [decimal]$ni = $pretax-$tax
        [decimal]$ownerCash = $ni+$depreciation-$purchases-$deltaWc-$otherNet+$issue
        $plant += $purchases-$depreciation-$recoveries
        $acquisitionAssets += $additions
        $assetFunding += $newAssetFunding
        $debt += $issue
        $equity += $ni-$ownerCash
        [decimal]$assets = $plant+$acquisitionAssets+$cashNext+$tradeCapitalNext+$loansNext-$assetFunding+$remainingNetAssets
        CheckClose ($assets-$equity-$debt) "$($path.ID) period $n balance"
        CheckClose ($sales-((DecimalSum $segmentSales)+$financeSales+$ancillary)) "$($path.ID) period $n revenue"
        CheckClose ($ownerCash-($ni-$net+$issue)) "$($path.ID) period $n cash"
        $df *= $discountStep
        $pvYears += $ownerCash*$df
        $annual.Add([pscustomobject]@{
            ID=$path.ID; Period=$n; Revenue=$sales; Growth=$sales/$lastSales-1
            Construction=$segmentSales[0]; Resource=$segmentSales[1]; Generation=$segmentSales[2]; OtherEnergy=$segmentSales[3]; Finance=$financeSales
            Ebit=$ebit; LicenseIncome=$licenseIncome; Margin=$ebit/$sales; Ni=$ni; Taxes=$tax; Da=$depreciation; Capex=$purchases; ChangeWc=$deltaWc; OtherReinvestment=$otherNet
            NetBorrowing=$issue; OwnerCash=$ownerCash; PV=$ownerCash*$df; Capital=$assets; Debt=$debt; OperatingEquity=$equity
            Receivables=$workingReceivables; Inventory=$inventory; Accruals=$accruals; Advances=$advances
            Cash=$cashNext; NoncashWc=$tradeCapitalNext; NetPpe=$plant; AcquisitionAssets=$acquisitionAssets
            Loans=$loansNext; AssetFunding=$assetFunding; OtherNetAssets=$remainingNetAssets
        })
        $loanBalance=$loansNext
        $tradeCapital=$tradeCapitalNext
        $requiredCash=$cashNext
        $lastIndustrial=$industrial
        $lastSales=$sales
    }
    [decimal]$returnRate=$inputs.DurableReturn
    if ($path.ID -eq 'D') { $returnRate=$discountRate }
    [decimal]$terminalEbit=$annual[9].Ebit*(1+$growth)
    [decimal]$nopat=$terminalEbit*(1-$taxRate)
    [decimal]$terminalNi=($terminalEbit-$debt*$inputs.DebtInterest)*(1-$taxRate)
    [decimal]$terminalInvest=$nopat*$growth/$returnRate
    [decimal]$terminalRaise=$terminalInvest*$leverage
    if ($WithoutNewDebt) { $terminalRaise=0 }
    [decimal]$terminalCash=$terminalNi-$terminalInvest+$terminalRaise
    [decimal]$pvTerminal=$terminalCash*$df/($discountRate-$growth)
    [decimal]$preFloor=($pvYears+$pvTerminal+$excess)/$shares
    [decimal]$fairValue=$preFloor
    if ($preFloor -lt 0) { $fairValue=0 }
    [pscustomobject]@{
        ID=$path.ID; Name=$path.Name; Probability=$path.P; Value=$fairValue; Printed=Cents $fairValue; Unfloored=$preFloor
        Periods=$annual; NOPAT=$nopat; R=$returnRate; TerminalInvest=$terminalInvest; TerminalNI=$terminalNi
        TerminalBorrow=$terminalRaise; TerminalCash=$terminalCash; ExplicitPV=$pvYears; TerminalPV=$pvTerminal
        Size5=$path.Research5; Size10=$path.Research10
    }
})
[decimal]$cashProceeds = [decimal]7.102+$securities
[decimal]$otherAssetBasis = 8.934
if ($Edition -in @('Waterfall','Corrected')) {
    $cashProceeds += [decimal]0.827
    # The issuer identifies the two accounts but gives no split. Use the midpoint of the overlap range.
    $otherAssetBasis -= $securities*$noncurrentSecuritiesFraction
}
[decimal]$waterfallAssets = $cashProceeds+[decimal]16.788*[decimal]0.70+[decimal]25.453*[decimal]0.78+[decimal]22.214*[decimal]0.47+[decimal]16.011*[decimal]0.53+$otherAssetBasis*[decimal]0.23+[decimal]0.20
[decimal]$claims = $industrialDebt+$financeDebt+34+[decimal]2.25
[decimal]$zValue = ($waterfallAssets-$claims)/$shares
$answers += [pscustomobject]@{
    ID='Z'; Name='Credit Restructuring'; Probability=[decimal]0.01; Value=[decimal]0; Printed=[decimal]0; Unfloored=$zValue
    LiquidationAssets=$waterfallAssets; Claims=$claims
}
[decimal]$weight = 0
[decimal]$publishedWeight = 0
[decimal]$probabilities = 0
foreach ($answer in $answers) {
    $probabilities += $answer.Probability
    $weight += $answer.Value*$answer.Probability
    $publishedWeight += $answer.Printed*$answer.Probability
}
CheckClose ($probabilities-1) 'Probability sum'
$result = [pscustomobject]@{
    Edition=$Edition; Rate=$discountRate; ShareCount=$shares; Excess=$excess; Leverage=$leverage; OpenCapital=$equityAtDate+$industrialDebt
    Outcomes=$answers; Weighted=$weight; FromPublishedTable=Cents $publishedWeight
}
if ($AsObject) { $result; return }
$result | Select-Object Edition,Rate,ShareCount,Excess,Leverage,OpenCapital,Weighted,FromPublishedTable | Format-List
$answers | Select-Object ID,Name,Probability,Printed,Unfloored | Format-Table -AutoSize

