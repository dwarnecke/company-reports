param(
    [string]$Assumption,
    [decimal]$Value,
    [switch]$Json,
    [switch]$AllRanges
)
$ErrorActionPreference = 'Stop'

# Money and share count are in billions. Rates and fractions are decimals.
$treasury = [decimal]0.0508
$equityRiskPremium = [decimal]0.0462
$discountRate = $treasury + $equityRiskPremium
$shares = [decimal]0.613125724
$excessAssets = [decimal]0
$filedDebt = [decimal]46.873 + [decimal]0.649
$filedEquity = [decimal]4.025
$investedCapital = $filedDebt + $filedEquity
$bookLeverage = $filedDebt / $investedCapital
$cashReserve = [decimal]4.184
$restrictedCash = [decimal]2.282
$operatingLeaseROU = [decimal]18.922
$operatingLeaseLiability = [decimal]18.697
$filedPPE = [decimal]56.778
$filedNwc = [decimal]4.280 + [decimal]0.937 - [decimal]2.928 - [decimal]1.165 - [decimal]10.002 - [decimal]1.915
$filedOtherNet = $investedCapital - $filedPPE - $filedNwc - $cashReserve - $restrictedCash - ($operatingLeaseROU - $operatingLeaseLiability)
$federalTax = [decimal]0.21
$stateTax = [decimal]0.03
$startingNol = [decimal]5
$startingStateNol = [decimal]0.905
$startingFederalCredit = [decimal]0.063
$startingStateCredit = [decimal]0.013
# Replacement is phased as underlying cohorts become eligible. An early
# growth fleet has fewer eligible units than a steady-state fleet.
$replacementEligibility = [decimal[]]@(0.20, 0.30, 0.42, 0.52, 0.63, 0.73, 0.82, 0.90, 0.96, 1.00)
$septemberToValuationFraction = [decimal]65 / 92
$q4Remainder = [decimal]27 / 92
$fy27ToPeriodEnd = [decimal]338 / 365
$q4 = @{ Revenue = [decimal]4.836; Ebit = [decimal]0.575; Interest = [decimal]1.1; Da = [decimal]2.50; Capex = [decimal]7.3; Other = [decimal]0.35; Nwc = [decimal]-6; Borrowing = [decimal]3.2; CashTax = [decimal]0.03 }

# Base inputs and locally testable bounds. The research file records why each bound was chosen.
$inputs = @{
    MaturePrice = [decimal]1; CapexPerGW = [decimal]1; DeliveryCosts = [decimal]1; RefiRate = [decimal]0.083
    EarlyCapacity = [decimal]1; PurchaseRenewal = [decimal]1; AdvanceRetention = [decimal]1
    HardwareLife = [decimal]6; TerminalGrowth = [decimal]0.03; MoatReturn = [decimal]0.135
    NearBorrowing = [decimal]0.60; Q4Advance = [decimal]6; TaxNol = $startingNol; CyclePrice = [decimal]0.48
    FleetRefresh = [decimal]1; SiteRent = [decimal]1; PowerCost = [decimal]1
    CommercialOverhead = [decimal]1; TradeCapital = [decimal]1; OtherInvestment = [decimal]1; StateTax = $stateTax
}
$ranges = [ordered]@{
    MaturePrice = @(0.86, 1.12); CapexPerGW = @(0.82, 1.21); DeliveryCosts = @(0.82, 1.18); RefiRate = @(0.065, 0.102)
    EarlyCapacity = @(0.87, 1.14); PurchaseRenewal = @(0.89, 1.08); AdvanceRetention = @(0.65, 1.22)
    HardwareLife = @(5, 7); TerminalGrowth = @(0.02, 0.038); MoatReturn = @(0.112, 0.16)
    NearBorrowing = @(0.43, 0.72); Q4Advance = @(3, 8); TaxNol = @(4.3, 7); CyclePrice = @(0.34, 0.55)
    FleetRefresh = @(0.74, 1.19); SiteRent = @(0.88, 1.12); PowerCost = @(0.80, 1.20)
    CommercialOverhead = @(0.88, 1.12); TradeCapital = @(0.75, 1.25); OtherInvestment = @(0.65, 1.35); StateTax = @(0.015, 0.05)
}
$cases = [ordered]@{
    A = @{
        P = [decimal]0.15; Name = 'Platform Adoption'; Moat = $true
        Gw = @(2.80, 4.25, 5.30, 6.40, 7.50, 8.80, 10.05, 11.25, 12.25, 13.0)
        Price = @(9.30, 9.35, 9.30, 9.20, 9.0, 8.90, 8.75, 8.65, 8.60, 8.50)
        GrowthCost = @(31, 26, 24, 23, 22, 21, 20, 19, 18, 17)
        Refresh = @(2.6, 3.2, 3.65, 3.9, 4.2, 4.1, 4.0, 3.95, 3.9, 3.85)
        Advances = @(22, 25, 25, 26, 27, 29, 33, 36, 38, 39)
        Engineering = @(0.98, 1.10, 1.16, 1.10, 1.05, 1.01, 0.99, 0.96, 0.95, 0.94)
        Overhead = @(0.051, 0.050, 0.054, 0.049, 0.048, 0.047, 0.046, 0.045, 0.045, 0.045)
        Sbc = @(0.039, 0.038, 0.039, 0.037, 0.036, 0.035, 0.034, 0.033, 0.032, 0.032)
        Rent = @(1.52, 1.47, 1.42, 1.37, 1.33, 1.30, 1.26, 1.23, 1.20, 1.16)
        Power = [decimal]0.57; Exposed = [decimal]0.25; Recovery = [decimal]0.96
        WcRatio = [decimal]0.15; LenderAdjustment = [decimal]0; RateAdjustment = [decimal]0
        Other = @(0.95, 1.15, 1.15, 1.10, 1.00, 0.90, 0.86, 0.83, 0.80, 0.80)
    }
    B = @{
        P = [decimal]0.40; Name = 'Contracted Specialist'; Moat = $true
        Gw = @(2.65, 3.80, 4.85, 5.40, 6.0, 7.0, 8.10, 8.90, 9.55, 10.0)
        Price = @(9.05, 8.8, 8.65, 8.10, 7.50, 7.40, 7.30, 7.23, 7.20, 7.20)
        GrowthCost = @(32, 27, 25, 24, 23, 22, 21, 21, 20, 19)
        Refresh = @(2.7, 3.3, 3.8, 4.0, 4.1, 4.05, 4.0, 3.95, 3.90, 3.85)
        Advances = @(21, 24, 23, 21, 20, 21, 22, 23, 24, 25)
        Engineering = @(0.96, 1.05, 1.08, 1.02, 1.00, 0.98, 0.96, 0.95, 0.94, 0.93)
        Overhead = @(0.052, 0.049, 0.056, 0.051, 0.050, 0.049, 0.048, 0.047, 0.047, 0.047)
        Sbc = @(0.040, 0.037, 0.039, 0.035, 0.034, 0.033, 0.032, 0.031, 0.030, 0.030)
        Rent = @(1.54, 1.50, 1.46, 1.42, 1.37, 1.33, 1.29, 1.26, 1.24, 1.22)
        Power = [decimal]0.58; Exposed = [decimal]0.40; Recovery = [decimal]0.94
        WcRatio = [decimal]0.16; LenderAdjustment = [decimal]-0.02; RateAdjustment = [decimal]0.002
        Other = @(0.85, 1.0, 0.90, 0.80, 0.74, 0.68, 0.64, 0.60, 0.57, 0.55)
    }
    C = @{
        P = [decimal]0.25; Name = 'Commodity Provider'; Moat = $false
        Gw = @(2.50, 3.30, 4.25, 4.40, 4.50, 4.55, 4.65, 4.75, 4.90, 5.0)
        Price = @(8.85, 7.50, 6.40, 5.80, 5.50, 5.45, 5.35, 5.30, 5.15, 5.20)
        # When C stops offering frontier economics, capacity is replaced with
        # standardized, lower-cost inference gear as the original fleet ages out.
        GrowthCost = @(31, 24, 18, 17, 16, 15, 15, 14, 14, 13)
        Refresh = @(2.9, 3.1, 3.1, 3.0, 2.95, 2.70, 2.45, 2.30, 2.20, 2.15)
        Advances = @(20, 18, 12, 9, 7, 6, 5, 4.5, 4, 4)
        Engineering = @(0.97, 0.93, 0.91, 0.86, 0.81, 0.79, 0.77, 0.75, 0.74, 0.73)
        Overhead = @(0.055, 0.055, 0.068, 0.061, 0.055, 0.052, 0.050, 0.049, 0.048, 0.047)
        Sbc = @(0.042, 0.039, 0.046, 0.037, 0.032, 0.030, 0.028, 0.027, 0.026, 0.026)
        Rent = @(1.52, 1.49, 1.45, 1.39, 1.34, 1.31, 1.29, 1.28, 1.26, 1.25)
        Power = [decimal]0.55; Exposed = [decimal]0.60; Recovery = [decimal]0.90
        WcRatio = [decimal]0.17; LenderAdjustment = [decimal]-0.14; RateAdjustment = [decimal]0.008
        Other = @(0.72, 0.55, 0.38, 0.30, 0.24, 0.23, 0.22, 0.21, 0.20, 0.20)
    }
}

function Get-DiscountFactor([decimal]$Rate, [int]$Year) {
    $factor = [decimal]1
    for ($n = 0; $n -lt $Year; $n++) { $factor *= (1 + $Rate) }
    return 1 / $factor
}
if ((Get-DiscountFactor ([decimal]0.25) 2) -ne [decimal]0.64) { throw 'Discount check failed.' }

function Get-OpeningState($In) {
    $part = $septemberToValuationFraction
    $opening = @{
        Debt = $filedDebt + $q4.Borrowing * $part
        PPE = $filedPPE + ($q4.Capex - $q4.Da) * $part
        Nwc = $filedNwc - $In.Q4Advance * $part
        OtherNet = $filedOtherNet + $q4.Other * $part
        RentAsset = $operatingLeaseROU + [decimal]1.9 * $part
        RentLiability = $operatingLeaseLiability + [decimal]1.9 * $part
    }
    $opening.FcffBeforeFinancing = ($q4.Ebit - $q4.Interest - $q4.CashTax + $q4.Da - $q4.Capex + $In.Q4Advance - $q4.Other) * $part
    $opening.Cash = $cashReserve + $opening.FcffBeforeFinancing + $q4.Borrowing * $part
    $opening.Equity = $opening.PPE + $opening.Nwc + $opening.OtherNet + $opening.RentAsset - $opening.RentLiability + $opening.Cash + $restrictedCash - $opening.Debt
    return $opening
}

function Get-CashTax([decimal]$Revenue, [decimal]$Ebit, [decimal]$Da, [decimal]$Interest, [decimal]$TaxDepTiming, [decimal]$Nol, [decimal]$InterestCarry, [decimal]$OtherTaxRate, [decimal]$StateNol = 0, [decimal]$FedCredit = 0, [decimal]$StateCredit = 0, [switch]$Terminal) {
    $limit = [decimal]0.30 * [decimal][math]::Max([decimal]0, ($Ebit + $Da))
    $allow = [decimal][math]::Min($limit, ($Interest + $InterestCarry))
    $taxBase = $Ebit - $TaxDepTiming - $allow
    $used = [decimal][math]::Min($Nol, [decimal]0.80 * [decimal][math]::Max([decimal]0, $taxBase))
    if ($Terminal) { $used = 0 }
    $minimumOtherTax = [decimal]0.0015 * $Revenue
    $stateIncome = [decimal][math]::Max([decimal]0, ($Ebit - $Interest))
    $stateNolUsed = [decimal][math]::Min($StateNol, [decimal]0.80 * $stateIncome)
    $stateTaxBeforeCredit = $OtherTaxRate * ($stateIncome - $stateNolUsed)
    $stateCreditUsed = [decimal][math]::Min($StateCredit, [decimal][math]::Max([decimal]0, ($stateTaxBeforeCredit - $minimumOtherTax)))
    $otherCashTax = [decimal][math]::Max($minimumOtherTax, ($stateTaxBeforeCredit - $stateCreditUsed))
    $federalTaxBeforeCredit = $federalTax * [decimal][math]::Max([decimal]0, ($taxBase - $used))
    $fedCreditUsed = [decimal][math]::Min($FedCredit, $federalTaxBeforeCredit)
    return @{
        Tax = $otherCashTax + $federalTaxBeforeCredit - $fedCreditUsed
        Nol = $Nol - $used + [decimal][math]::Max([decimal]0, (-$taxBase))
        Carry = [decimal][math]::Max([decimal]0, ($InterestCarry + $Interest - $allow))
        StateNol = $StateNol - $stateNolUsed
        FedCredit = $FedCredit - $fedCreditUsed
        StateCredit = $StateCredit - $stateCreditUsed
    }
}

# Cohorts are midpoint-timed. Legacy book assets are amortized by remaining life.
function Get-Depreciation([int]$Year, [decimal]$NewCapex, [decimal[]]$OldCapex, [decimal]$HardwareLife, [decimal]$OpeningPPe) {
    $legacyLife = [decimal[]]@(10.0, 10.0, 9.8, 9.5, 8.8, 7.0, 3.0, 1.2, 0.6, 0.25)
    $legacyScale = $OpeningPPe / [decimal]60.165
    $expense = $legacyLife[$Year - 1] * $legacyScale
    for ($vintage = 1; $vintage -le $Year; $vintage++) {
        $amount = $NewCapex
        if ($vintage -lt $Year) { $amount = $OldCapex[$vintage - 1] }
        $age = [decimal]($Year - $vintage) - [decimal]0.5
        $hardwareYears = [decimal][math]::Max([decimal]0, [decimal][math]::Min($age + 1, $HardwareLife) - [decimal][math]::Max([decimal]0, $age))
        $siteYears = [decimal][math]::Max([decimal]0, [decimal][math]::Min($age + 1, [decimal]12) - [decimal][math]::Max([decimal]0, $age))
        $expense += $amount * ([decimal]0.78 * $hardwareYears / $HardwareLife + [decimal]0.22 * $siteYears / 12)
    }
    return $expense
}

function Get-Path([string]$Id, $Spec, $In, [decimal]$Rate, [switch]$NoNewBorrowing, [switch]$PreFade) {
    $opening = Get-OpeningState $In
    $previousGw = [decimal]1.78
    $previousNwc = $opening.Nwc
    $previousRevenue = [decimal]20.5
    $capexHistory = [System.Collections.Generic.List[decimal]]::new()
    $operating = [System.Collections.Generic.List[object]]::new()
    $preFadeRatios = $null
    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        $gw = [decimal]$Spec.Gw[$i]
        if ($year -le 3) { $gw *= $In.EarlyCapacity }
        if ($year -ge 4) { $gw *= $In.PurchaseRenewal }
        $price = [decimal]$Spec.Price[$i]
        if ($year -ge 4) { $price *= 1 + ($In.MaturePrice - 1) * [decimal][math]::Min([decimal]1, ([decimal]($year - 3) / 3)) }
        $revenue = $gw * $price
        $billedGw = $gw
        if ($year -eq 3) {
            $revenue *= 1 - $Spec.Exposed * (1 - ([decimal]1 - $In.CyclePrice) * [decimal]0.80)
            $billedGw *= 1 - $Spec.Exposed * [decimal]0.20
        }
        if ($year -eq 4) { $revenue *= $Spec.Recovery }

        $rent = $gw * [decimal]$Spec.Rent[$i] * $In.SiteRent
        $energy = ($gw * [decimal]0.40 + $billedGw * [decimal]0.60) * $Spec.Power * $In.PowerCost
        $engineering = $gw * [decimal]$Spec.Engineering[$i] * $In.DeliveryCosts
        $oh = $revenue * [decimal]$Spec.Overhead[$i] * $In.CommercialOverhead
        $sbc = $revenue * [decimal]$Spec.Sbc[$i] * $In.CommercialOverhead
        $otherInvestment = [decimal]$Spec.Other[$i] * $In.OtherInvestment
        $growthCapex = [decimal][math]::Max([decimal]0, ($gw - $previousGw)) * [decimal]$Spec.GrowthCost[$i] * $In.CapexPerGW
        $refreshCapex = $previousGw * [decimal]$Spec.Refresh[$i] * $replacementEligibility[$i] * $In.FleetRefresh * $In.CapexPerGW
        $capex = $growthCapex + $refreshCapex
        $interestGuideRevenue = $null
        if ($year -eq 1) {
            $interestGuideRevenue = $revenue
            $revenue = $interestGuideRevenue * $fy27ToPeriodEnd + $q4.Revenue * $q4Remainder
            $capex = $capex * $fy27ToPeriodEnd + $q4.Capex * $q4Remainder
            $otherInvestment = $otherInvestment * $fy27ToPeriodEnd + $q4.Other * $q4Remainder
        }
        $da = Get-Depreciation $year $capex ($capexHistory.ToArray()) $In.HardwareLife $opening.PPE
        if ($year -eq 1) { $da = $da * $fy27ToPeriodEnd + $q4.Da * $q4Remainder }
        $advance = [decimal]$Spec.Advances[$i]
        if ($year -ge 2) { $advance *= $In.AdvanceRetention }
        $nwc = $revenue * $Spec.WcRatio * $In.TradeCapital - $advance
        $ebit = $revenue - $rent - $energy - $engineering - $oh - $sbc - $da
        if ($year -eq 1) {
            $estimatedQ4DirectTotal = $q4.Revenue - $q4.Da - $q4.Ebit
            $stubCashOperatingCosts = $estimatedQ4DirectTotal * $q4Remainder
            $cashOperatingCosts = $rent + $energy + $engineering + $oh + $sbc
            $fyCashCosts = $cashOperatingCosts * $fy27ToPeriodEnd
            $blend = ($fyCashCosts + $stubCashOperatingCosts) / $cashOperatingCosts
            $rent *= $blend; $energy *= $blend; $engineering *= $blend; $oh *= $blend; $sbc *= $blend
            $ebit = $revenue - $rent - $energy - $engineering - $oh - $sbc - $da
        }
        if ($PreFade -and $year -gt 6) {
            $capex = $preFadeRatios.Capex * $revenue
            $da = $preFadeRatios.Da * $revenue
            $nwc = $preFadeRatios.Nwc * $revenue
            $recastCash = $revenue - $da - $preFadeRatios.Margin * $revenue
            $scale = $recastCash / ($rent + $energy + $engineering + $oh + $sbc)
            $rent *= $scale; $energy *= $scale; $engineering *= $scale; $oh *= $scale; $sbc *= $scale
            $ebit = $revenue - $recastCash - $da
        }
        if ($year -eq 6) {
            $preFadeRatios = @{ Capex = $capex / $revenue; Da = $da / $revenue; Nwc = $nwc / $revenue; Margin = $ebit / $revenue }
        }
        $deltaWorkingCapital = $nwc - $previousNwc
        if ($year -eq 1) { $deltaWorkingCapital += $cashReserve - $opening.Cash }
        $operating.Add([pscustomobject]@{
            Year = $year; End = "12-04-$([int]2026 + $year)"; Gw = $gw; PaidGw = $billedGw; Price = $price; Revenue = $revenue
            Growth = $revenue / $previousRevenue - 1; Rent = $rent; Energy = $energy; Engineering = $engineering; Overhead = $oh; SBC = $sbc
            Da = $da; EBIT = $ebit; Margin = $ebit / $revenue; Capex = $capex; GrowthCapex = $growthCapex; RefreshCapex = $refreshCapex; Advances = $advance; Nwc = $nwc
            DeltaNwc = $deltaWorkingCapital; OtherInvestment = $otherInvestment; Fy27Revenue = $interestGuideRevenue
        })
        $capexHistory.Add($capex)
        $previousGw = $gw
        $previousNwc = $nwc
        $previousRevenue = $revenue
    }

    $g = $In.TerminalGrowth
    $last = $operating[9]
    $returnOnNewCapital = $Rate
    if ($Spec.Moat) { $returnOnNewCapital = $In.MoatReturn }
    if ($Id -eq 'B') { $returnOnNewCapital = [decimal][math]::Max($Rate, ($In.MoatReturn - [decimal]0.015)) }
    $terminalEbit = $last.EBIT * (1 + $g)
    $terminalNopat = $terminalEbit - [decimal][math]::Max([decimal]0, ($federalTax + $In.StateTax) * $terminalEbit)
    $terminalNetInvestment = $g / $returnOnNewCapital * $terminalNopat
    if ($terminalNetInvestment -lt 0) { $terminalNetInvestment = [decimal]0 }
    $steadyStateDebt = $bookLeverage * $terminalNetInvestment / $g
    $debt = $opening.Debt
    $equity = $opening.Equity
    $ppe = $opening.PPE
    $otherNet = $opening.OtherNet
    $rentLiab = $opening.RentLiability
    $rentAsset = $opening.RentAsset
    $nol = $In.TaxNol
    $stateNol = $startingStateNol
    $fedCredit = $startingFederalCredit
    $stateCredit = $startingStateCredit
    $carry = [decimal]0
    $unreversedTaxDep = [decimal]0
    $discountedFlows = [decimal]0
    $debtAtP5 = [decimal]0
    $debtRate = $In.RefiRate + $Spec.RateAdjustment
    $forecasts = foreach ($row in $operating) {
        $yr = $row.Year
        $netInvestment = $row.Capex - $row.Da + $row.DeltaNwc + $row.OtherInvestment
        $interest = $debt * $debtRate
        if ($yr -eq 1) { $interest = $interest * $fy27ToPeriodEnd + $q4.Interest * $q4Remainder }
        $borrow = [decimal]0
        if (-not $NoNewBorrowing) {
            if ($yr -le 5) {
                $borrow = ($In.NearBorrowing + $Spec.LenderAdjustment) * $netInvestment
            } else {
                $step = [decimal]($yr - 5) / 5
                $borrow = $debtAtP5 + ($steadyStateDebt - $debtAtP5) * $step - $debt
            }
        }
        $acceleratedTaxDep = [decimal]0.25 * [decimal][math]::Max([decimal]0, ($row.Capex - $row.Da))
        if ($yr -gt 5) { $acceleratedTaxDep *= [decimal](10 - $yr) / 5 }
        $taxDepTiming = $acceleratedTaxDep - [decimal]0.15 * $unreversedTaxDep
        $unreversedTaxDep += $taxDepTiming
        $tax = Get-CashTax $row.Revenue $row.EBIT $row.Da $interest $taxDepTiming $nol $carry $In.StateTax $stateNol $fedCredit $stateCredit
        $nol = $tax.Nol
        $carry = $tax.Carry
        $stateNol = $tax.StateNol
        $fedCredit = $tax.FedCredit
        $stateCredit = $tax.StateCredit
        $income = $row.EBIT - $interest - $tax.Tax
        $ownerCash = $income - $netInvestment + $borrow
        $df = Get-DiscountFactor $Rate $yr
        $presentValue = $ownerCash * $df
        $discountedFlows += $presentValue
        $endDebt = $debt + $borrow
        if ($yr -eq 5) { $debtAtP5 = $endDebt }
        $ppe += $row.Capex - $row.Da
        $otherNet += $row.OtherInvestment
        $rentLiabNew = [decimal]10 * $row.Rent
        $rentAsset += $rentLiabNew - $rentLiab
        $rentLiab = $rentLiabNew
        $equity += $income - $ownerCash
        $grossOperAssets = $ppe + $row.Nwc + $otherNet + $rentAsset + $cashReserve + $restrictedCash
        $invested = $grossOperAssets - $rentLiab
        $balanceCheck = $invested - $endDebt - $equity
        if ([decimal][math]::Abs($balanceCheck) -gt [decimal]0.000000001) { throw "Balance error $Id period $yr $balanceCheck" }
        $opNopat = $row.EBIT - [decimal][math]::Max([decimal]0, $row.EBIT * ($federalTax + $In.StateTax))
        $p = [ordered]@{}
        foreach ($prop in $row.PSObject.Properties) { $p[$prop.Name] = $prop.Value }
        $p.Interest = $interest; $p.Tax = $tax.Tax; $p.NetIncome = $income; $p.Nol = $nol; $p.InterestCarry = $carry
        $p.OpenDebt = $debt; $p.Borrow = $borrow; $p.Debt = $endDebt; $p.NetInv = $netInvestment; $p.OwnerCash = $ownerCash; $p.Df = $df; $p.PV = $presentValue
        $p.PPE = $ppe; $p.OtherNet = $otherNet; $p.ROU = $rentAsset; $p.Lease = $rentLiab
        $p.Cash = $cashReserve; $p.Restricted = $restrictedCash; $p.Equity = $equity; $p.IC = $invested; $p.Balance = $balanceCheck
        $p.ROIC = $opNopat / $invested
        $debt = $endDebt
        [pscustomobject]$p
    }
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalDa = $last.Da * (1 + $g)
    $terminalInterest = $debt * $debtRate
    $terminalTax = Get-CashTax $terminalRevenue $terminalEbit $terminalDa $terminalInterest 0 0 0 $In.StateTax -Terminal
    $terminalIncome = $terminalEbit - $terminalInterest - $terminalTax.Tax
    $terminalBorrow = $bookLeverage * $terminalNetInvestment
    if ($NoNewBorrowing) { $terminalBorrow = 0 }
    $terminalCash = $terminalIncome - $terminalNetInvestment + $terminalBorrow
    $terminalValue = $terminalCash / ($Rate - $g)
    $pvTerminal = $terminalValue * (Get-DiscountFactor $Rate 10)
    $unfloored = ($discountedFlows + $pvTerminal + $excessAssets) / $shares
    return [pscustomobject]@{
        Id = $Id; Name = $Spec.Name; P = $Spec.P; Value = [decimal][math]::Max([decimal]0, $unfloored); Unfloored = $unfloored
        PVInterim = $discountedFlows; PVTerminal = $pvTerminal; Rate = $Rate; R = $returnOnNewCapital; ReinvestPct = $g / $returnOnNewCapital
        TerminalRevenue = $terminalRevenue; TerminalEBIT = $terminalEbit; TerminalNOPAT = $terminalNopat
        TerminalInterest = $terminalInterest; TerminalTax = $terminalTax.Tax; TerminalIncome = $terminalIncome; TerminalBorrow = $terminalBorrow
        TerminalInvestment = $terminalNetInvestment; TerminalOwner = $terminalCash; TerminalValue = $terminalValue
        TerminalCapex = $terminalDa + $terminalNetInvestment - $last.Nwc * $g - $last.OtherInvestment * (1 + $g)
        Opening = $opening; Rows = $forecasts
    }
}

function Get-Failure([decimal]$Rate) {
    # Reference recovery at end of period 2. Claims use verified principal and carrying amounts as applicable.
    $equipment = [decimal]56.778 * [decimal]0.58
    $workingCapital = [decimal]4.280 * [decimal]0.70 + [decimal]1.0
    $cash = $cashReserve + $restrictedCash
    $other = [decimal]2.0
    $claims = [decimal]47.505 + [decimal]0.649 + [decimal]2.928 + [decimal]5.641 + [decimal]1.915 + [decimal]8 + [decimal]2
    $residual = $equipment + $workingCapital + $cash + $other - $claims
    return [pscustomobject]@{
        Id = 'D'; Name = 'Balance Sheet Restructuring'; P = [decimal]0.20; Value = [decimal]0
        Unfloored = $residual * (Get-DiscountFactor $Rate 2) / $shares
        GrossRecovery = $equipment + $workingCapital + $cash + $other; Claims = $claims; Residual = $residual
    }
}

function Get-Value($In, [decimal]$Rate, [switch]$NoNewBorrowing, [switch]$PreFade) {
    $paths = foreach ($case in $cases.GetEnumerator()) {
        Get-Path $case.Key $case.Value $In $Rate -NoNewBorrowing:$NoNewBorrowing -PreFade:$PreFade
    }
    $paths = @($paths) + @(Get-Failure $Rate)
    $weighted = [decimal]0
    foreach ($path in $paths) { $weighted += $path.P * $path.Value }
    return @{ Weighted = $weighted; Cases = $paths }
}

if ($Assumption) {
    if (-not $inputs.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption" }
    $inputs[$Assumption] = $Value
    $override = Get-Value $inputs $discountRate
    [pscustomobject]@{ Assumption = $Assumption; Value = $Value; Weighted = $override.Weighted; Cases = $override.Cases | Select-Object Id, Value, Unfloored } |
        ConvertTo-Json -Depth 4
    return
}
$results = Get-Value $inputs $discountRate
if ($AllRanges) {
    $bounds = foreach ($entry in $ranges.GetEnumerator()) {
        $lo = $inputs.Clone(); $hi = $inputs.Clone()
        $lo[$entry.Key] = [decimal]$entry.Value[0]; $hi[$entry.Key] = [decimal]$entry.Value[1]
        $valueLow = (Get-Value $lo $discountRate).Weighted
        $valueHigh = (Get-Value $hi $discountRate).Weighted
        [pscustomobject]@{ Assumption = $entry.Key; Base = $inputs[$entry.Key]; Low = $lo[$entry.Key]; High = $hi[$entry.Key]; WeightedAtLow = $valueLow; WeightedAtHigh = $valueHigh; Span = [decimal][math]::Abs($valueHigh - $valueLow) }
    }
    $bounds | Sort-Object Span -Descending | ConvertTo-Json -Depth 4
    return
}
$minus = Get-Value $inputs ($discountRate - [decimal]0.01)
$plus = Get-Value $inputs ($discountRate + [decimal]0.01)
$cashOnly = Get-Value $inputs $discountRate -NoNewBorrowing
$flat = Get-Value $inputs $discountRate -PreFade
$sens = for ($i = 0; $i -lt 4; $i++) {
    [pscustomobject]@{
        Id = $results.Cases[$i].Id; Minus = $minus.Cases[$i].Value; Plus = $plus.Cases[$i].Value
        NoBorrow = $cashOnly.Cases[$i].Value; PreFade = $flat.Cases[$i].Value
    }
}
$output = [pscustomobject]@{
    Treasury = $treasury; ERP = $equityRiskPremium; Rate = $discountRate; Shares = $shares; Excess = $excessAssets; BookL = $bookLeverage
    LatestIC = $investedCapital; Weighted = $results.Weighted; Cases = $results.Cases; Sensitivities = $sens
}
if ($Json) { $output | ConvertTo-Json -Depth 8; return }
$output | Select-Object Treasury, ERP, Rate, Shares, Excess, BookL, LatestIC, Weighted | Format-List
$results.Cases | Select-Object Id, P, Value, Unfloored, PVInterim, PVTerminal, TerminalOwner, R | Format-Table -AutoSize
$sens | Format-Table -AutoSize
foreach ($case in $results.Cases) {
    if ($case.Id -ne 'D') {
        "** $($case.Id) $($case.Name) **"
        $case.Rows | Format-Table Year, Revenue, Margin, EBIT, Da, Capex, DeltaNwc, NetIncome, Borrow, OwnerCash, Debt, IC, Balance
    }
}
