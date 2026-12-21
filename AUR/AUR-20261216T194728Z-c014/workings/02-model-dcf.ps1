param(
    [ValidateSet('Base','Screen','Sensitivities','All')][string]$Run = 'All',
    [switch]$Export
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$baseRate = $treasury + $erp
$q4Elapsed = $q4Days - $q4Remaining
$q4Stub = $q4Remaining / $q4Days
$fy27Weight = ([decimal]365 - $q4Remaining) / 365
$openingCash = $cashSep - $q4CashSpend * $q4Elapsed / $q4Days
$excessAssets = $openingCash - $minimumCash
$ppeAtValuation = $balanceSep.PPE + ($q4Capex - $q4Dep) * $q4Elapsed / $q4Days
$openingWorkingCapital = $balanceSep.CurrentOperatingAssets - $balanceSep.CurrentOperatingLiabilities
$initialOperatingCapital = $minimumCash + $ppeAtValuation + $balanceSep.IP + $openingWorkingCapital + $balanceSep.LeaseAsset - $balanceSep.LeaseLiability
$latestInvestedCapital = $minimumCash + $balanceSep.PPE + $balanceSep.IP + $openingWorkingCapital + $balanceSep.LeaseAsset - $balanceSep.LeaseLiability
$priorInvestedCapital = $minimumCash + $priorBalance.PPE + $priorBalance.IP + $priorBalance.CurrentOperatingAssets - $priorBalance.CurrentOperatingLiabilities + $priorBalance.LeaseAsset - $priorBalance.LeaseLiability
$historicalROIC = $trailingEBIT / (($latestInvestedCapital + $priorInvestedCapital) / 2)
$debtShare = $balanceSep.FinancingDebt / $latestInvestedCapital

# One input is varied per run. Offsets reach full effect in P5 unless noted.
$tests = [ordered]@{
 FeeShift = @{ Low=-.12d; High=.10d }
 DCostShift = @{ Low=-.075d; High=.09d }
 TruckScale = @{ Low=.72d; High=1.36d }
 MilesShift = @{ Low=-38d; High=30d }
 OverheadScale = @{ Low=.84d; High=1.21d }
 FirstFourScale = @{ Low=.70d; High=1.22d }
 FacilityScale = @{ Low=.65d; High=1.50d }
 InstallCapex = @{ Low=.010d; High=.045d }
 WCShift = @{ Low=-.025d; High=.035d }
 CashSpendQ4 = @{ Low=205d; High=290d }
 G = @{ Low=.021d; High=.039d }
 TaxCapacity = @{ Low=.55d; High=1.15d }
 DistressedValue = @{ Low=-85d; High=90d }
}

function Get-Input([hashtable]$Overrides, [string]$Name, [decimal]$Base) {
    if ($Overrides.ContainsKey($Name)) { return [decimal]$Overrides[$Name] }
    return $Base
}

function Get-OwnerFlow([decimal]$NI, [decimal]$DA, [decimal]$Capex, [decimal]$WorkingCapital, [decimal]$Other, [decimal]$Borrowing) {
    return $NI + $DA - $Capex - $WorkingCapital - $Other + $Borrowing
}

if ((Get-OwnerFlow 15 4 6 2 1 3) -ne 13 -or (100d / (1.1d * 1.1d)) -ne (100d / 1.21d)) {
    throw 'Known owner-flow or discount-factor check failed.'
}

function Get-Forecast([string]$ID, [decimal]$DiscountRate, [decimal]$L, [hashtable]$Overrides, [bool]$Freeze) {
    $profile = $profiles[$ID]
    $growth = Get-Input $Overrides 'G' $gBase
    $feeShift = Get-Input $Overrides 'FeeShift' $baseDaaSFeeShift
    $dcShift = Get-Input $Overrides 'DCostShift' $baseDaaSCashCostShift
    $truckScale = Get-Input $Overrides 'TruckScale' $baseDaaSTruckScale
    $milesShift = Get-Input $Overrides 'MilesShift' $basePaidMilesShift
    $overheadScale = Get-Input $Overrides 'OverheadScale' $baseOverheadScale
    $firstFourScale = Get-Input $Overrides 'FirstFourScale' 1
    $facilityScale = Get-Input $Overrides 'FacilityScale' 1
    $install = Get-Input $Overrides 'InstallCapex' $unit.IncrementalDaaSInstall
    $wcShift = Get-Input $Overrides 'WCShift' 0
    $taxCapacity = Get-Input $Overrides 'TaxCapacity' 1
    $cashSpend = Get-Input $Overrides 'CashSpendQ4' $q4CashSpend
    $pathExcess = $cashSep - $cashSpend * $q4Elapsed / $q4Days - $minimumCash

    $driverRows = for ($year = 1; $year -le 20; $year++) {
        $i = [math]::Min($year - 1,18)
        $ramp = [math]::Min([decimal]1,[decimal]$year / 5)
        $transitionOnly = [math]::Max([decimal]0, (5d - $year) / 4)
        $owned = $profile.TT[$i]
        $daas = $profile.DT[$i] * (1 + ($truckScale - 1) * $ramp) * (1 + ($firstFourScale - 1) * $transitionOnly)
        if ($year -eq 20) {
            $owned *= 1 + $growth
            $daas *= 1 + $growth
        }

        $ownedMiles = $owned * $profile.TM[$i] / 1000 * $cycleMiles[$year-1]
        $daasMiles = $daas * ($profile.DM[$i] + $milesShift * $ramp) / 1000 * $cycleMiles[$year-1]
        $ownedYield = $taasLinehaulYield * $cycleFreight[$year-1] + $taasFuelSurcharge
        $daasYield = $profile.Fee[$i] + $feeShift * $ramp
        $ownedRevenue = $ownedMiles * $ownedYield
        $daaSRevenue = $daasMiles * $daasYield
        # Conventional-equivalent costs include fuel, equipment support and field costs.
        # Software costs per paid mile cover remote support, warranty, cloud and liability.
        $ownedCashCost = $ownedMiles * (1.64d + 0.003d * [math]::Min($year - 1,18))
        $daasCashCost = $daasMiles * ($profile.DC[$i] + $dcShift * $ramp)
        $fixed = $profile.Fixed[$i]
        $rd = $profile.RD[$i] * $overheadScale
        $ga = $profile.GA[$i] * $overheadScale
        $sbc = $profile.SBC[$i] * $overheadScale
        if ($year -eq 20) {
            $fixed *= 1 + $growth
            $rd *= 1 + $growth
            $ga *= 1 + $growth
            $sbc *= 1 + $growth
        }
        if ($year -eq 1) {
            $ownedRevenue = $ownedRevenue * $fy27Weight + $q4.TRev * $q4Stub
            $ownedMiles = $ownedMiles * $fy27Weight + $q4.Tm * $q4Stub
            $daaSRevenue *= $fy27Weight
            $daasMiles *= $fy27Weight
            $ownedCashCost = $ownedCashCost * $fy27Weight + $q4.TCash * $q4Stub
            $daasCashCost *= $fy27Weight
            $fixed *= $fy27Weight
            $rd = $rd * $fy27Weight + $q4.RD * $q4Stub
            $ga = $ga * $fy27Weight + $q4.GA * $q4Stub
            $sbc = $sbc * $fy27Weight + $q4.SBC * $q4Stub
        }
        [pscustomobject]@{
            P=$year; YearEnd=$valuation.AddYears($year).ToString('yyyy-MM-dd')
            Owned=$owned; DaaSTrucks=$daas; OwnedMiles=$ownedMiles; DaaSMiles=$daasMiles
            TRev=$ownedRevenue; DRev=$daaSRevenue; Rev=$ownedRevenue+$daaSRevenue
            DFee=$daasYield; DaaSUnitCost=$profile.DC[$i]+$dcShift*$ramp; TCash=$ownedCashCost; DCash=$daasCashCost
            Fixed=$fixed; RD=$rd; GA=$ga; SBC=$sbc
        }
    }

    $amortBase = [decimal]0
    foreach ($driver in $driverRows | Select-Object -First 9) {
        $eligible = [decimal]1
        if ($driver.P -eq 9) { $eligible = .54d }
        $amortBase += $driver.Rev * $eligible
    }
    $poolFed = ($federalNOL2025 + $fy26TaxLoss * (1 - $q4Stub)) * $taxCapacity
    $poolState = ($stateNOL2025 + $fy26TaxLoss * (1 - $q4Stub)) * $stateNOLAvailability * $taxCapacity
    $poolFC = $federalCredits * $taxCapacity
    $poolSC = $stateCredits * $taxCapacity
    $fedCreditsApplied = 0d
    $fedCreditsExpired = 0d
    $ppe = $ppeAtValuation
    $ip = $balanceSep.IP
    $workingCapital = $openingWorkingCapital
    $commonEquity = $initialOperatingCapital - $balanceSep.FinancingDebt
    $debt = $balanceSep.FinancingDebt
    $pastOwned = 70d
    $pastDaaS = 0d
    $discount = 1d
    $pvForecast = 0d
    $totalCash = 0d
    $cashTrough = 0d
    $pvTrough = 0d
    $previousRev = 0d
    $grossRatios = $null

    $records = foreach ($row in $driverRows) {
        $year = $row.P
        $depreciation = $ppe * $unit.PPEOpeningDepRate
        $amortization = 0d
        if ($year -le 9) {
            $eligible = 1d
            if ($year -eq 9) { $eligible = .54d }
            $amortization = [math]::Min($ip,$balanceSep.IP * $row.Rev * $eligible / $amortBase)
        }
        $newWorkingAssets = $balanceSep.CurrentOperatingAssets * [math]::Max(0d,(5d-$year)/5) + .155d * $row.Rev
        $newWorkingLiabs = $balanceSep.CurrentOperatingLiabilities * [math]::Max(0d,(5d-$year)/5) + (.155d - $profile.WC - $wcShift) * $row.Rev
        $endWorkingCapital = $newWorkingAssets - $newWorkingLiabs
        $workingInvestment = $endWorkingCapital - $workingCapital

        $newOwned = [math]::Max(0d, $row.Owned - $pastOwned)
        $newDaaS = [math]::Max(0d, $row.DaaSTrucks - $pastDaaS)
        $facility = $earlyFacilityCapex[$year-1] * $facilityScale
        if ($ID -eq 'C') { $facility *= .60d }
        $capex = ($newOwned + $row.Owned / $unit.TractorYears) * $unit.TractorCapex + $newDaaS * $install + $facility + $depreciation * $unit.ReplacementCoverage
        if ($year -eq 1) {
            $capex = $capex * $fy27Weight + $q4Capex * $q4Stub
            $depreciation = $depreciation * $fy27Weight + $q4Dep * $q4Stub
        }
        $da = $depreciation + $amortization
        $grossProfit = $row.Rev - $row.TCash - $row.DCash - $row.Fixed - $da
        $ebit = $grossProfit - $row.RD - $row.GA - $row.SBC
        $operatingTaxNormalized = $ebit * ($federalRate+$stateRateNet)
        $otherReinvestment = 0d

        # At mature growth, phase from incremental physical purchasing to the
        # required deployment capital budget. Discount-rate stress preserves
        # explicit-year hardware and expansion capital from the base rate.
        if ($year -ge 16 -and -not $Freeze) {
            $phase = ($year - 15d) / 5
            $longRunInvestment = [math]::Max(0d, ($growth / $baseRate) * ($ebit - $operatingTaxNormalized))
            $netPhysicalInvestment = $capex - $da + $workingInvestment
            $matureCapex = $capex + $longRunInvestment - $netPhysicalInvestment
            $capex = $capex + ($matureCapex - $capex) * $phase
        }
        if ($year -eq 10) {
            $grossRatios = @{
                EBIT=$ebit/$row.Rev; Capex=$capex/$row.Rev; DA=$da/$row.Rev; WorkingCapital=$endWorkingCapital/$row.Rev
            }
        }
        if ($Freeze -and $year -gt 10) {
            $ebit = $row.Rev * $grossRatios.EBIT
            $capex = $row.Rev * $grossRatios.Capex
            $da = $row.Rev * $grossRatios.DA
            $depreciation = $da - $amortization
            $endWorkingCapital = $row.Rev * $grossRatios.WorkingCapital
            $newWorkingLiabs = $newWorkingAssets - $endWorkingCapital
            $workingInvestment = $endWorkingCapital - $workingCapital
        }
        $interest = $debt * $pretaxDebtRate
        $pretax = $ebit - $interest
        $taxable = $pretax + $amortization
        if ($year -eq 10) { $poolFed = [math]::Max(0d, $poolFed - $fedNOLVintageAtRisk * $taxCapacity) }
        if ($year -eq 3) { $poolState *= .90d }
        if ($year -eq 6) { $poolState *= .85d; $poolSC *= .75d }
        if ($federalCreditCumulativeExpiry.ContainsKey($year)) {
            $expiry = $federalCreditCumulativeExpiry[$year] * $taxCapacity
            $increment = [math]::Min($poolFC,[math]::Max(0d,$expiry-$fedCreditsApplied-$fedCreditsExpired))
            $poolFC -= $increment
            $fedCreditsExpired += $increment
        }
        if ($year -eq 20) { $poolSC = 0d }
        $usedFed = 0d; $usedState = 0d; $usedFC = 0d; $usedSC = 0d
        $tax = 0d
        if ($taxable -le 0) {
            $poolFed -= $taxable * $taxCapacity
            $poolState -= $taxable * $stateNOLAvailability * $taxCapacity
        } else {
            $usedFed = [math]::Min($poolFed,$taxable*$fedNOLAnnualCap)
            $usedState = [math]::Min($poolState,$taxable*$stateNOLAnnualCap)
            $fedTax = ($taxable - $usedFed) * $federalRate
            $stateTax = ($taxable - $usedState) * $stateRateNet
            $usedFC = [math]::Min($poolFC,$fedTax*$fedCreditUse)
            $usedSC = [math]::Min($poolSC,$stateTax*$stateCreditUse)
            $tax = $fedTax + $stateTax - $usedFC - $usedSC
            $poolFed -= $usedFed; $poolState -= $usedState
            $poolFC -= $usedFC; $poolSC -= $usedSC
            $fedCreditsApplied += $usedFC
        }
        $ni = $pretax - $tax
        $investment = $capex - $da + $workingInvestment + $otherReinvestment
        $borrow = [math]::Max(-$debt,$L*$investment)
        $ocf = Get-OwnerFlow $ni $da $capex $workingInvestment $otherReinvestment $borrow
        $openingPPE = $ppe
        $ppe += $capex - $depreciation
        $ip -= $amortization
        $debt += $borrow
        $workingCapital = $endWorkingCapital
        $leaseAsset = $balanceSep.LeaseAsset
        $leaseLiab = $balanceSep.LeaseLiability
        $operatingAssets = $minimumCash + $newWorkingAssets + $ppe + $ip + $leaseAsset
        $operatingLiabs = $newWorkingLiabs + $leaseLiab
        $commonEquity += $ni - $ocf
        $check = $operatingAssets - $operatingLiabs - $debt - $commonEquity
        if ([math]::Abs($check) -gt .00000001d -or $ppe -lt 0) { throw "Operating balance sheet failed in $ID period $year." }

        $discount *= 1 + $DiscountRate
        $pv = $ocf / $discount
        $pvForecast += $pv
        $totalCash += $ocf
        $cashTrough = [math]::Min($cashTrough, $totalCash)
        $pvTrough = [math]::Min($pvTrough, $pvForecast)
        $periodGrowth = $null
        if ($previousRev -gt 0) { $periodGrowth = $row.Rev / $previousRev - 1 }
        [pscustomobject]@{
            ID=$ID; P=$year; End=$row.YearEnd; Owned=$row.Owned; DaaSTrucks=$row.DaaSTrucks
            Tm=$row.OwnedMiles; Dm=$row.DaaSMiles; DFee=$row.DFee; DUnitCost=$row.DaaSUnitCost
            TRev=$row.TRev; DRev=$row.DRev; Rev=$row.Rev; Growth=$periodGrowth
            TCash=$row.TCash; DCash=$row.DCash; Fixed=$row.Fixed; Gross=$grossProfit; RD=$row.RD; GA=$row.GA; SBC=$row.SBC
            EBIT=$ebit; Margin=$ebit/$row.Rev; Interest=$interest; Tax=$tax; Taxable=$taxable; NI=$ni
            Dep=$depreciation; Amort=$amortization; DA=$da; Capex=$capex; WCUse=$workingInvestment; Other=$otherReinvestment
            Borrow=$borrow; Owner=$ocf; PV=$pv; Discount=$discount
            OperatingCash=$minimumCash; CurrentOpAssets=$newWorkingAssets; CurrentOpLiabs=$newWorkingLiabs
            OpeningPPE=$openingPPE; PPE=$ppe; IP=$ip; LeaseAsset=$leaseAsset; LeaseLiability=$leaseLiab
            WC=$workingCapital; OpAssets=$operatingAssets; OpLiabs=$operatingLiabs; Debt=$debt; Equity=$commonEquity
            NetInvestment=$investment; BSCheck=$check; FedNOL=$poolFed; StateNOL=$poolState; FedCredit=$poolFC; StateCredit=$poolSC
            FedUsed=$usedFed; StateUsed=$usedState; FedCreditUsed=$usedFC; StateCreditUsed=$usedSC
        }
        $pastOwned = $row.Owned
        $pastDaaS = $row.DaaSTrucks
        $previousRev = $row.Rev
    }

    $last = $records[-1]
    $R = $DiscountRate
    $terminalEBIT = $last.EBIT * (1 + $growth)
    $terminalNOPAT = $terminalEBIT * (1 - $federalRate - $stateRateNet)
    $terminalInterest = $last.Debt * $pretaxDebtRate
    $terminalNetIncome = $terminalNOPAT - $terminalInterest * (1 - $federalRate - $stateRateNet)
    $terminalInvestment = ($growth / $R) * $terminalNOPAT
    $terminalBorrow = $L * $terminalInvestment
    $terminalOwner = $terminalNetIncome - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOwner / ($DiscountRate - $growth)
    $pvTerminal = $terminalValue / $last.Discount
    # Remaining post-2017 NOLs are finite and do not lower perpetual cash taxes.
    $shieldDiscount = $last.Discount
    $shieldTaxBase = $terminalEBIT - $terminalInterest
    $taxShieldPV = 0d
    $shieldRows = for ($extra = 1; $extra -le 20; $extra++) {
        if ($poolFed -le 0 -and $poolState -le 0) { break }
        if ($shieldTaxBase -le 0) { break }
        $shieldDiscount *= 1 + $DiscountRate
        $deductionF = [math]::Min($poolFed,$shieldTaxBase*$fedNOLAnnualCap)
        $deductionS = [math]::Min($poolState,$shieldTaxBase*$stateNOLAnnualCap)
        $poolFed -= $deductionF
        $poolState -= $deductionS
        $shieldCash = $deductionF*$federalRate + $deductionS*$stateRateNet
        $shieldPV = $shieldCash / $shieldDiscount
        $taxShieldPV += $shieldPV
        [pscustomobject]@{ Period=20+$extra; TaxSavings=$shieldCash; PV=$shieldPV }
        $shieldTaxBase *= 1 + $growth
    }
    $unfloored = ($pvForecast + $pvTerminal + $taxShieldPV + $pathExcess) / $shareMillions
    return [pscustomobject]@{
        ID=$ID; Name=$profile.Name; Probability=$profile.Probability; Forecast=$records; Value=[math]::Max(0d,$unfloored)
        Unfloored=$unfloored; PVForecast=$pvForecast; PVTV=$pvTerminal; PVFiniteTaxShield=$taxShieldPV; TaxShieldSchedule=$shieldRows
        Excess=$pathExcess; CashTrough=$cashTrough; PVTrough=$pvTrough
        TerminalRevenue=$last.Rev*(1+$growth); TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNetIncome
        TerminalInvest=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; TV=$terminalValue; R=$R; Reinvest=$growth/$R
        GrowthLast=$last.Growth; MarginLast=$last.Margin; Size5=$records[4].Rev; Size10=$records[9].Rev
        Research5=$profile.Research5; Research10=$profile.Research10
    }
}

function Get-Portfolio([decimal]$DiscountRate, [decimal]$L, [hashtable]$Overrides, [bool]$Freeze=$false) {
    $results = foreach ($id in $profiles.Keys) { Get-Forecast $id $DiscountRate $L $Overrides $Freeze }
    $distressOpening = $cashSep - (Get-Input $Overrides 'CashSpendQ4' $q4CashSpend) * $q4Elapsed / $q4Days
    $residualCash = [math]::Max(0d,$distressOpening - $distress.PreExitBurn)
    $saleAssets = $distress.RestrictionsReleased + $distress.NetReceivables + $distress.FleetAndEquipment + $distress.IPAndData
    $claims = $distress.TradeAndEmployeeAccruals + $distress.LeaseClaims + $distress.SupplierClaims + $distress.ExitAdminAndSeverance + $distress.OtherClaims
    $shortfall = Get-Input $Overrides 'DistressedValue' ($residualCash + $saleAssets - $claims)
    $discount = 1d
    for ($year = 1; $year -le $distress.Year; $year++) { $discount *= 1 + $DiscountRate }
    $unfloored = $shortfall / $discount / $shareMillions
    $results += [pscustomobject]@{
        ID='D'; Name=$distress.Name; Probability=$distress.Probability; Value=[math]::Max(0d,$unfloored)
        Unfloored=$unfloored; Recovery=$shortfall; CashAtExit=$residualCash; SaleAssets=$saleAssets; Claims=$claims; RecoveryYear=$distress.Year
    }
    $weighted = 0d
    $sum = 0d
    foreach ($result in $results) {
        $weighted += $result.Probability * $result.Value
        $sum += $result.Probability
    }
    if ($sum -ne 1) { throw 'Probabilities must sum to one.' }
    return [pscustomobject]@{ Outcomes=$results; Weighted=$weighted }
}

$base = Get-Portfolio $baseRate $debtShare @{}
$base.Outcomes | Select-Object ID,Value,Unfloored,PVForecast,PVTV,Excess,Size5,Size10,MarginLast,GrowthLast,CashTrough | Format-Table -AutoSize
"Weighted fair value: $($base.Weighted)"
"Discount rate: $baseRate, excess assets: $excessAssets, financing debt share: $debtShare, opening operating capital: $initialOperatingCapital"
"Trailing ROIC proxy: $historicalROIC, capital base: $priorInvestedCapital and $latestInvestedCapital"

$screen = @()
if ($Run -in @('All','Screen')) {
    $screen = foreach ($name in $tests.Keys) {
        $range = $tests[$name]
        $atLow = Get-Portfolio $baseRate $debtShare @{ $name=$range.Low }
        $atHigh = Get-Portfolio $baseRate $debtShare @{ $name=$range.High }
        [pscustomobject]@{ Assumption=$name; Low=$range.Low; High=$range.High; WeightedLow=$atLow.Weighted; WeightedHigh=$atHigh.Weighted; Spread=[math]::Abs($atHigh.Weighted-$atLow.Weighted) }
    }
    $screen = @($screen | Sort-Object Spread -Descending)
    $screen | Format-Table -AutoSize
}

$sens = @()
if ($Run -in @('All','Sensitivities')) {
    $lowRate = Get-Portfolio ($baseRate-.01d) $debtShare @{}
    $highRate = Get-Portfolio ($baseRate+.01d) $debtShare @{}
    $noDebt = Get-Portfolio $baseRate 0d @{}
    $frozen = Get-Portfolio $baseRate $debtShare @{} $true
    $sens = for ($i=0; $i -lt $base.Outcomes.Count; $i++) {
        [pscustomobject]@{
            ID=$base.Outcomes[$i].ID; LowRate=$lowRate.Outcomes[$i].Value; HighRate=$highRate.Outcomes[$i].Value
            NoNewBorrowing=$noDebt.Outcomes[$i].Value; FrozenAtP10=$frozen.Outcomes[$i].Value
            FrozenUnfloored=$frozen.Outcomes[$i].Unfloored
        }
    }
    $sens | Format-Table -AutoSize
    "Weighted rate low/high, no new borrowing, frozen: $($lowRate.Weighted), $($highRate.Weighted), $($noDebt.Weighted), $($frozen.Weighted)"
}

if ($Export) {
    foreach ($outcome in $base.Outcomes | Where-Object ID -ne 'D') {
        $outcome.Forecast | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$($outcome.ID).csv") -NoTypeInformation -Encoding UTF8
    }
    $base.Outcomes | Select-Object * -ExcludeProperty Forecast | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-results.json') -Encoding UTF8
    if ($screen.Count) { $screen | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-screen.csv') -NoTypeInformation -Encoding UTF8 }
    if ($sens.Count) { $sens | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation -Encoding UTF8 }
}
