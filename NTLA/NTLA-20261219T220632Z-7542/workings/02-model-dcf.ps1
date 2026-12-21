param(
    [hashtable]$Override = @{},
    [switch]$Sweep,
    [switch]$ExportSchedules
)
$ErrorActionPreference = 'Stop'

# USD millions, millions of shares, and individual treatment starts.
# Treasury December 18 10-year par yield; Damodaran December 1 adjusted-payout ERP.
$treasury = [decimal]'0.0498'
$equityPremium = [decimal]'0.0462'
$baseRate = $treasury + $equityPremium
$shares = [decimal]'146.638568'
$asOf = [datetime]'2026-12-19'
$quarterStart = [datetime]'2026-09-30'
$quarterEnd = [datetime]'2026-12-31'
$yearOneEnd = $asOf.AddYears(1)
$quarterFractionElapsed = [decimal]($asOf - $quarterStart).Days / ($quarterEnd - $quarterStart).Days
$quarterFractionRemaining = 1 - $quarterFractionElapsed
$fy27Fraction = [decimal]($yearOneEnd - $quarterEnd).Days / 365
$startOfMarket = [datetime]'2027-03-31'
$fy27PaidFraction = [decimal]($yearOneEnd - $startOfMarket).Days / ($quarterEnd.AddYears(1) - $startOfMarket).Days
$opening = @{
    Liquid = [decimal]'614.807'; Stakes = [decimal]'11.497'; OperatingCash = [decimal]50
    DebtFace = [decimal]75; DebtBook = [decimal]'73.731'; Equity = [decimal]'613.089'
    Ar = [decimal]'7.499'; Inventory = [decimal]0; Prepaids = [decimal]'24.741'
    Ap = [decimal]'12.553'; Accrued = [decimal]'46.774'; Deferred = [decimal]0
    Ppe = [decimal]'13.919'; Rou = [decimal]'212.489'; Lease = [decimal]'156.413'
    Other = [decimal]'17.608'
}
$q4 = @{
    Collaboration = [decimal]'7.60'; Rd = [decimal]84; Ga = [decimal]49; Sbc = [decimal]'14.5'
    InterestExpense = [decimal]'2.05'; InterestIncome = [decimal]'5.8'; Dna = [decimal]'2.1'
    Capex = [decimal]'1.2'; WorkingInvestment = [decimal]'2.5'
}
$fy2025BookCapital = [decimal]'671.394' - [decimal]'605.134' - [decimal]'22.458' + $opening.OperatingCash
$q3BookCapital = $opening.Equity + $opening.DebtBook - $opening.Liquid - $opening.Stakes + $opening.OperatingCash
$debtShare = $opening.DebtBook / $q3BookCapital
$historicalRoic = [decimal]'-434.327' / (($fy2025BookCapital + $q3BookCapital) / 2)
$q4Cash = $q4.Collaboration - $q4.Rd - $q4.Ga - $q4.InterestExpense + $q4.InterestIncome +
    $q4.Sbc + $q4.Dna - $q4.Capex - $q4.WorkingInvestment
$valuationCash = $opening.Liquid + $q4Cash * $quarterFractionElapsed
$baseExcess = $valuationCash - $opening.OperatingCash + $opening.Stakes
$opPpe = $opening.Ppe + ($q4.Capex - $q4.Dna) * $quarterFractionElapsed
$opPrepaids = $opening.Prepaids + $q4.WorkingInvestment * $quarterFractionElapsed
$opNwc = $opening.Ar + $opPrepaids - $opening.Ap - $opening.Accrued
$opAssets = $opening.OperatingCash + $opening.Ar + $opPrepaids + $opPpe + $opening.Rou + $opening.Other
$opLiabilities = $opening.Ap + $opening.Accrued + $opening.Lease
$opEquity = $opAssets - $opLiabilities - $opening.DebtFace

# Adjustable economic inputs and exploratory endpoints. A range applies once across all linked cases.
$assumptions = @{
    HaeStarts5 = [decimal]900; HaeNet5 = [decimal]'0.90'; CmStarts5 = [decimal]2500; CmNet5 = [decimal]'0.30'
    PnStarts5 = [decimal]600; PnNet5 = [decimal]'0.55'; HaeDoseCost10 = [decimal]'0.060'
    HaeField10 = [decimal]90; DualSharedRd10 = [decimal]105; UnlaunchedAttrRd = [decimal]100
    Growth = [decimal]'0.02'; TerminalReturn = [decimal]'0.12'; CapexSalesRatio = [decimal]'0.022'
    ProductArRatio = [decimal]'0.10'; InventoryCogsRatio = [decimal]'0.30'; StateTax = [decimal]'0.05'
    LicenseRoyalty = [decimal]'0.10'; LicenseUpfront = [decimal]40; ApprovalDraw = [decimal]75
    StakeValue = [decimal]'7.982'; FederalCredit = [decimal]'175.5'; StateCredit = [decimal]'86.4'; New2026Loss = [decimal]300
}
$ranges = [ordered]@{
    HaeStarts5 = @(480, 1200); HaeNet5 = @('0.55', '1.20'); CmStarts5 = @(1000, 4200)
    CmNet5 = @('0.16', '0.40'); PnStarts5 = @(250,900); PnNet5 = @('0.33','0.68')
    HaeDoseCost10 = @('0.035','0.10'); HaeField10 = @(55,125); DualSharedRd10 = @(60,170)
    UnlaunchedAttrRd = @(80,150); Growth = @('0.003','0.028'); TerminalReturn = @($baseRate,'0.17')
    CapexSalesRatio = @('0.012','0.04'); ProductArRatio = @('0.06','0.17'); InventoryCogsRatio = @('0.18','0.50')
    StateTax = @('0.025','0.075'); LicenseRoyalty = @('0.07','0.22'); LicenseUpfront = @(15,70)
    ApprovalDraw = @(0,75); StakeValue = @(0,'11.497'); FederalCredit = @(0,'175.5'); StateCredit = @(0,'86.4'); New2026Loss = @(180,425)
}
$federalTax = [decimal]'0.21'
$oldFederalLoss = [decimal]'36.9'
$newFederalLoss = [decimal]'1634.4'
$stateLoss = [decimal]1678
$partner = [decimal]'0.25'
$termLoanCoupon = [decimal]'0.1025'
$borrowExitFee = [decimal]'0.0475'
$refinanceFee = [decimal]'0.01'
$commitFee = [decimal]'0.005'
$conditionalCredit = [decimal]225
$feeCreditShare = @([decimal]1,[decimal]1,[decimal]'0.25')
$probabilities = [ordered]@{A='0.30';B='0.25';C='0.20';D='0.10';E='0.06';F='0.04';G='0.05'}
$names = @{A='HAE franchise';B='Dual franchise';C='Neuropathy approval';D='Licensed HAE';E='Cardiac rescue';F='Neuropathy rescue';G='Creditor wind-down'}
$hae = @{
    Units = @(150,425,675,850,900,805,660,575,540,550)
    Price = @('0.95','0.95','0.93','0.92','0.90','0.855','0.82','0.80','0.785','0.78')
    Dose = @('0.090','0.082','0.074','0.069','0.065','0.063','0.061','0.060','0.060','0.060')
    Rd = @(50,38,34,32,33,33,32,31,30,30); Field = @(103,100,95,90,95,90,84,81,78,75)
}
$cm = @{
    Units = @(0,0,0,600,2500,3800,5000,5650,5875,6000)
    Price = @(0,0,0,'0.31','0.30','0.29','0.278','0.265','0.244','0.24')
    Dose = @(0,0,0,'0.085','0.070','0.065','0.059','0.054','0.052','0.050')
    Rd = @(74,85,92,85,78,70,65,63,60,60); Field = @(6,14,50,106,125,136,145,150,150,151)
}
$pn = @{
    Units = @(0,0,145,350,600,675,715,725,695,700)
    Price = @(0,0,'0.60','0.57','0.55','0.52','0.50','0.465','0.45','0.45')
    Dose = @(0,0,'0.092','0.086','0.077','0.071','0.066','0.062','0.060','0.060')
    Rd = @(26,38,43,40,37,35,33,32,31,31); Field = @(2,12,32,44,48,50,50,49,48,48)
}
$license = @{
    OwnUnits = @(55,85,0,0,0,0,0,0,0,0); OwnPrice = @('0.85','0.82',0,0,0,0,0,0,0,0)
    PartnerUnits = @(0,30,200,300,350,305,265,240,226,230)
    PartnerPrice = @(0,'0.76','0.77','0.76','0.75','0.72','0.70','0.67','0.66','0.65')
    Rd = @(48,22,4,3,3,3,3,3,3,3); Field = @(82,59,0,0,0,0,0,0,0,0)
}
$profiles = @{
    A = @{H=$true; C=$false; P=$false; CmFail=@(74,81,45,18,4,0,0,0,0,0); PnFail=@(26,35,15,0,0,0,0,0,0,0); Shared=@(118,107,83,63,51,48,44,42,41,41); Corporate=@(80,76,70,67,70,68,63,62,61,61); RefiRate='0.081'; Fade=7; Lease='Core'}
    B = @{H=$true; C=$true; P=$true; Shared=@(118,125,132,137,132,126,119,112,108,105); Corporate=@(80,88,93,98,104,106,104,103,102,102); RefiRate='0.073'; Fade=7; Lease='Core'}
    C = @{H=$true; C=$false; P=$true; CmFail=@(74,81,52,20,4,0,0,0,0,0); Shared=@(118,111,99,84,74,70,66,64,62,62); Corporate=@(80,80,78,80,82,80,76,74,74,74); RefiRate='0.078'; Fade=7; Lease='Core'}
    D = @{H=$false; C=$false; P=$false; CmFail=@(68,29,0,0,0,0,0,0,0,0); PnFail=@(24,15,0,0,0,0,0,0,0,0); Shared=@(104,64,12,5,4,3,3,3,3,3); Corporate=@(74,55,18,9,6,5,4,4,4,4); RefiRate='0.095'; Fade=5; Lease='License'}
    E = @{H=$false; C=$true; P=$true; Shared=@(106,110,114,117,115,108,105,101,98,96); Corporate=@(74,66,72,79,88,93,93,93,90,90); RefiRate='0.077'; Fade=7; Lease='Core'}
    F = @{H=$false; C=$false; P=$true; CmFail=@(58,51,28,8,0,0,0,0,0,0); Shared=@(96,75,49,37,30,27,25,24,23,23); Corporate=@(70,52,41,43,46,46,45,44,43,43); RefiRate='0.086'; Fade=7; Lease='Lean'}
}
$leases = @{
    Core = @{ Rou=@(201,184,167,152,140,129,118,112,106,100); Lease=@(152,150,146,140,133,126,117,112,106,100); Other=@(18,18,17,16,15,14,14,14,14,14) }
    Lean = @{ Rou=@(197,171,138,108,90,77,66,58,52,49); Lease=@(150,143,124,105,88,75,65,57,52,49); Other=@(18,17,15,12,10,9,8,8,8,8) }
    License = @{ Rou=@(196,157,73,44,28,24,20,18,17,16); Lease=@(151,143,87,53,33,26,22,19,17,16); Other=@(18,16,11,9,8,7,6,6,6,6) }
}
$windDown = @{ Burn1=[decimal]300; Burn2=[decimal]120; Recoveries=[decimal]19; TradeClaims=[decimal]35; LeaseClaims=[decimal]58; Closure=[decimal]18; ExitYear=2 }

function Limit-Min([decimal]$a,[decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function Limit-Max([decimal]$a,[decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function Cash-Tax([decimal]$income, [int]$year, [hashtable]$carry, [decimal]$localRate) {
    if ($year -gt 2034) { $carry.Pre = [decimal]0 }
    if ($year -gt 2035) { $carry.Credit = [decimal]0 }
    if ($year -gt 2032) { $carry.StateCredit = [decimal]0 }
    if ($income -lt 0) {
        $carry.Post -= $income
        $carry.State -= $income
        return [decimal]0
    }
    $stateUsed = Limit-Min $carry.State ($income * [decimal]'0.80')
    $carry.State -= $stateUsed
    $stateCash = ($income - $stateUsed) * $localRate
    $stateCreditLimit = $stateCash - (Limit-Max 0 ($stateCash - [decimal]'0.025')) * [decimal]'0.25'
    $stateCreditUsed = Limit-Min $carry.StateCredit $stateCreditLimit
    $carry.StateCredit -= $stateCreditUsed
    $stateCash -= $stateCreditUsed
    $federalBase = $income - $stateCash
    $preUsed = Limit-Min $carry.Pre $federalBase
    $carry.Pre -= $preUsed
    $federalBase -= $preUsed
    $postUsed = Limit-Min $carry.Post ($federalBase * [decimal]'0.80')
    $carry.Post -= $postUsed
    $regularFederal = ($federalBase - $postUsed) * $federalTax
    $usableCredit = $regularFederal - (Limit-Max 0 ($regularFederal - [decimal]'0.025')) * [decimal]'0.25'
    $creditUsed = Limit-Min $carry.Credit $usableCredit
    $carry.Credit -= $creditUsed
    return $regularFederal - $creditUsed + $stateCash
}

function Invoke-Outcome([string]$id, [hashtable]$inputSet, [decimal]$rate, [bool]$noNewDebt, [bool]$freeze) {
    [decimal]$excess = $baseExcess + $inputSet.StakeValue - $opening.Stakes
    if ($id -eq 'G') {
        $grossResidual = $valuationCash - $windDown.Burn1 - $windDown.Burn2 + $windDown.Recoveries -
            $windDown.TradeClaims - $windDown.LeaseClaims - $windDown.Closure - $opening.DebtFace * (1 + $borrowExitFee)
        $discount = (1 + $rate) * (1 + $rate)
        return [pscustomobject]@{ID=$id; Unfloored=$grossResidual / $discount / $shares; PerShare=(Limit-Max 0 $grossResidual) / $discount / $shares; Waterfall=$grossResidual; Rows=@()}
    }
    $p = $profiles[$id]
    $leasePath = $leases[$p.Lease]
    $carry = @{ Pre=$oldFederalLoss; Post=$newFederalLoss + $inputSet.New2026Loss; State=$stateLoss + $inputSet.New2026Loss; Credit=$inputSet.FederalCredit; StateCredit=$inputSet.StateCredit }
    $growth = $inputSet.Growth
    $returnOnCapital = $inputSet.TerminalReturn
    if ($returnOnCapital -eq 0) { $returnOnCapital = $rate }
    $taxRate = $federalTax + $inputSet.StateTax * (1 - $federalTax)
    $reinvestFraction = $growth / $returnOnCapital
    $debt = $opening.DebtFace
    $cash = $opening.OperatingCash
    $ppe = $opPpe
    $nwc = $opNwc
    $netLease = $opening.Rou - $opening.Lease
    $other = $opening.Other
    $growthRights = [decimal]0
    $equity = $opEquity
    [decimal]$discount = 1
    [decimal]$pv = 0
    $prefade = $null
    $rows = for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $year = $asOf.Year + $period
        $fiscalWeight = [decimal]1
        $paidWeight = [decimal]1
        $q4Weight = [decimal]0
        if ($i -eq 0) { $fiscalWeight = $fy27Fraction; $paidWeight = $fy27PaidFraction; $q4Weight = $quarterFractionRemaining }
        $hUnits = [decimal]0; $hSales = [decimal]0; $hRd = [decimal]0; $hField = [decimal]0; $hCogs = [decimal]0
        if ($p.H) {
            $hUnits = [decimal]$hae.Units[$i] * $inputSet.HaeStarts5 / 900 * $paidWeight
            $hSales = $hUnits * [decimal]$hae.Price[$i] * $inputSet.HaeNet5 / [decimal]'0.90'
            $hRd = [decimal]$hae.Rd[$i] * $fiscalWeight
            $hField = [decimal]$hae.Field[$i] * $inputSet.HaeField10 / 75 * $fiscalWeight + $hSales * [decimal]'0.045'
            $hCogs = $hUnits * [decimal]$hae.Dose[$i] * $inputSet.HaeDoseCost10 / [decimal]'0.060' + 10 * $fiscalWeight + $hSales * [decimal]'0.025'
        } elseif ($id -eq 'D') {
            $hUnits = [decimal]$license.OwnUnits[$i] * $paidWeight
            $hSales = $hUnits * [decimal]$license.OwnPrice[$i]
            $hRd = [decimal]$license.Rd[$i] * $fiscalWeight
            $hField = [decimal]$license.Field[$i] * $inputSet.HaeField10 / 75 * $fiscalWeight
            if ($i -lt 2) { $hCogs = $hUnits * [decimal]'0.10' * $inputSet.HaeDoseCost10 / [decimal]'0.060' + 8 * $fiscalWeight }
        } else {
            if ($i -eq 0) { $hRd = 28 * $fiscalWeight; $hField = 42 * $fiscalWeight }
            if ($i -eq 1) { $hRd = [decimal]5 }
        }
        $licenseIncome = [decimal]0; $upfront = [decimal]0
        if ($id -eq 'D') {
            $licenseIncome = [decimal]$license.PartnerUnits[$i] * [decimal]$license.PartnerPrice[$i] * $inputSet.LicenseRoyalty
            if ($i -eq 1) { $upfront = $inputSet.LicenseUpfront }
        }
        $cUnits = [decimal]0; $cSales = [decimal]0; $cField = [decimal]0; $cCogs = [decimal]0
        if ($p.C) {
            $cUnits = [decimal]$cm.Units[$i] * $inputSet.CmStarts5 / 2500 * $fiscalWeight
            $cSales = $cUnits * [decimal]$cm.Price[$i] * $inputSet.CmNet5 / [decimal]'0.30'
            $cRd = [decimal]$cm.Rd[$i] * $fiscalWeight
            $cField = [decimal]$cm.Field[$i] * $inputSet.HaeField10 / 75 * $fiscalWeight + $cSales * [decimal]'0.042'
            if ($cUnits -gt 0) { $cCogs = $cUnits * [decimal]$cm.Dose[$i] * $inputSet.HaeDoseCost10 / [decimal]'0.060' + 12 + $cSales * [decimal]'0.025' }
        } else { $cRd = [decimal]$p.CmFail[$i] * $fiscalWeight }
        $nUnits = [decimal]0; $nSales = [decimal]0; $nField = [decimal]0; $nCogs = [decimal]0
        if ($p.P) {
            $nUnits = [decimal]$pn.Units[$i] * $inputSet.PnStarts5 / 600 * $fiscalWeight
            $nSales = $nUnits * [decimal]$pn.Price[$i] * $inputSet.PnNet5 / [decimal]'0.55'
            $nRd = [decimal]$pn.Rd[$i] * $fiscalWeight
            $nField = [decimal]$pn.Field[$i] * $inputSet.HaeField10 / 75 * $fiscalWeight + $nSales * [decimal]'0.044'
            if ($nUnits -gt 0) { $nCogs = $nUnits * [decimal]$pn.Dose[$i] * $inputSet.HaeDoseCost10 / [decimal]'0.060' + 7 + $nSales * [decimal]'0.025' }
        } else { $nRd = [decimal]$p.PnFail[$i] * $fiscalWeight }
        if ($cUnits -eq 0) { $cRd *= $inputSet.UnlaunchedAttrRd / 100 }
        if ($nUnits -eq 0) { $nRd *= $inputSet.UnlaunchedAttrRd / 100 }
        $sharedRd = [decimal]$p.Shared[$i] * $fiscalWeight
        if ($period -ge 5) { $sharedRd *= $inputSet.DualSharedRd10 / 105 }
        $cogs = $hCogs + $cCogs + $nCogs
        $rd = $hRd + $cRd + $nRd + $sharedRd + $q4.Rd * $q4Weight
        $ga = [decimal]$p.Corporate[$i] * $fiscalWeight + $hField + $cField + $nField + $q4.Ga * $q4Weight
        $collaboration = $partner * ($cRd + $nRd) + $q4.Collaboration * $q4Weight
        $partnerShare = [decimal]0
        if ($cSales -gt 0) { $partnerShare += $partner * ($cSales - $cCogs - $cField) }
        if ($nSales -gt 0) { $partnerShare += $partner * ($nSales - $nCogs - $nField) }
        $sales = $hSales + $cSales + $nSales
        $revenue = $sales + $collaboration + $licenseIncome + $upfront
        $ebit = $revenue - $cogs - $rd - $ga - $partnerShare

        # Owned lab/equipment vs. operating rent and lease liabilities. SBC is embedded above.
        $sbc = ($rd + $ga) * [decimal]'0.115'
        $capex = 5 * $fiscalWeight + $sales * $inputSet.CapexSalesRatio + $q4.Capex * $q4Weight
        if ($id -eq 'D' -and $i -ge 2) { $capex = [decimal]'0.7' }
        $dnaRate = [decimal]'0.20'
        if ($i -lt 2) { $dnaRate = [decimal]'0.40' }
        $dna = ($ppe * $dnaRate + $capex * $dnaRate / 2) * $fiscalWeight + $q4.Dna * $q4Weight
        $ar = $sales * $inputSet.ProductArRatio + $collaboration * [decimal]'0.25' + $licenseIncome * [decimal]'0.20'
        $inventory = $cogs * $inputSet.InventoryCogsRatio
        $cashExpense = $rd + $ga + $cogs - $sbc - $dna
        $prepaid = $cashExpense * [decimal]'0.055'
        $ap = $cashExpense * [decimal]'0.035'
        $accrued = $cashExpense * [decimal]'0.085'
        $closingNwc = $ar + $inventory + $prepaid - $ap - $accrued
        if ($period -eq $p.Fade) {
            $prefade = @{ Margin=$ebit/$revenue; Capex=$capex/$revenue; Dna=$dna/$revenue; Nwc=$closingNwc/$revenue }
        }
        if ($freeze -and $period -gt $p.Fade) {
            $capex = $prefade.Capex * $revenue
            $dna = $prefade.Dna * $revenue
            $targetNwc = $prefade.Nwc * $revenue
            $prepaid += Limit-Max 0 ($targetNwc - $closingNwc)
            $accrued += Limit-Max 0 ($closingNwc - $targetNwc)
            $closingNwc = $targetNwc
            $targetEbit = $prefade.Margin * $revenue
            $ga += $ebit - $targetEbit
            $ebit = $targetEbit
        }
        $closingCash = $opening.OperatingCash
        if ($id -in @('E','F') -and $period -le 4) { $closingCash = $opening.DebtFace }
        if ($id -eq 'F' -and $period -ge 5) { $closingCash = [decimal]25 }
        if ($id -eq 'D' -and $period -ge 3) { $closingCash = [decimal]25 }
        $rightOfUse = [decimal]$leasePath.Rou[$i]
        $leaseLiability = [decimal]$leasePath.Lease[$i]
        $closingOther = [decimal]$leasePath.Other[$i]
        $otherInvestment = ($rightOfUse - $leaseLiability - $netLease) + ($closingOther - $other) + ($closingCash - $cash)
        $wcInvestment = $closingNwc - $nwc
        $investment = $capex - $dna + $wcInvestment + $otherInvestment
        $growthOutlay = [decimal]0
        if ($period -ge 8) {
            # Capitalized purchases or prepayments for rights that support post-forecast growth.
            # Recurring internal research is already expensed. This conditional allocation
            # phases cash reinvestment toward the terminal requirement without expensing it twice.
            $normalizedInvestment = (Limit-Max 0 $ebit) * (1 - $taxRate) * $reinvestFraction
            $growthOutlay = (Limit-Max 0 ($normalizedInvestment - $investment)) * ([decimal]($period - 7) / 3)
            $growthRights += $growthOutlay
            $otherInvestment += $growthOutlay
            $investment += $growthOutlay
        }

        $openingDebt = $debt
        $cashInterest = $openingDebt * $termLoanCoupon
        if ($period -gt 5) { $cashInterest = $openingDebt * [decimal]$p.RefiRate }
        $financingFees = [decimal]0
        $newDebt = [decimal]0
        if ($period -le 3) {
            $undrawn = $conditionalCredit - (Limit-Max 0 ($openingDebt - $opening.DebtFace))
            $financingFees = $undrawn * $commitFee * $feeCreditShare[$i]
        }
        if ($period -eq 1 -and $p.H -and -not $noNewDebt) { $newDebt = $inputSet.ApprovalDraw }
        if ($period -eq 5) {
            if ($id -eq 'D') { $newDebt = [decimal]25 - $openingDebt }
            $financingFees += $openingDebt * $borrowExitFee + ($openingDebt + $newDebt) * $refinanceFee
        }
        if ($period -gt 5 -and $id -ne 'D' -and -not $noNewDebt) { $newDebt = Limit-Max (-$openingDebt) ($debtShare * $investment) }
        $debt = $openingDebt + $newDebt
        $pretax = $ebit - $cashInterest - $financingFees
        $tax = Cash-Tax $pretax $year $carry $inputSet.StateTax
        $netIncome = $pretax - $tax
        $ownerCf = $netIncome - $investment + $newDebt
        $discount *= 1 + $rate
        $pv += $ownerCf / $discount

        $ppe += $capex - $dna
        $equity += $netIncome - $ownerCf
        $assets = $closingCash + $ar + $inventory + $prepaid + $ppe + $rightOfUse + $closingOther + $growthRights
        $liabilities = $ap + $accrued + $leaseLiability
        $balance = $assets - $liabilities - $debt - $equity
        if ([math]::Abs([decimal]$balance) -gt [decimal]'0.00000001') { throw "Operating balance mismatch $id $period $balance" }

        [pscustomobject]@{
            ID=$id; P=$period; Year=$year; HaeStarts=$hUnits; CmStarts=$cUnits; PnStarts=$nUnits
            Hae=$hSales; Cm=$cSales; Pn=$nSales; Collab=$collaboration; License=$licenseIncome; Upfront=$upfront; Revenue=$revenue
            Cogs=$cogs; HaeRd=$hRd; CmRd=$cRd; PnRd=$nRd; SharedRd=$sharedRd; Rd=$rd; HaeField=$hField; CmField=$cField; PnField=$nField
            Ga=$ga; SbcIncluded=$sbc; Regeneron=$partnerShare; Ebit=$ebit; Margin=$ebit/$revenue; Interest=$cashInterest; Fees=$financingFees; CashTax=$tax; Net=$netIncome
            Dna=$dna; Capex=$capex; WorkingInvestment=$wcInvestment; OtherInvestment=$otherInvestment; GrowthRightsOutlay=$growthOutlay; Borrowing=$newDebt; OwnerCf=$ownerCf; PV=$ownerCf/$discount
            Cash=$closingCash; Ar=$ar; Inventory=$inventory; Prepaid=$prepaid; Nwc=$closingNwc; Ppe=$ppe; Rou=$rightOfUse; Other=$closingOther
            Ap=$ap; Accrued=$accrued; Lease=$leaseLiability; GrowthRights=$growthRights; OpAssets=$assets; OpLiabilities=$liabilities; Debt=$debt; Equity=$equity; Check=$balance
            OldFederalNol=$carry.Pre; FederalNol=$carry.Post; StateNol=$carry.State; FederalCredit=$carry.Credit; StateCredit=$carry.StateCredit
        }
        $cash = $closingCash; $nwc = $closingNwc; $netLease = $rightOfUse - $leaseLiability; $other = $closingOther
    }
    $last = $rows[-1]
    $terminalEbit = $last.Ebit * (1 + $growth)
    $terminalInterest = $debt * [decimal]$p.RefiRate
    $terminalNet = ($terminalEbit - $terminalInterest) * (1 - $taxRate)
    $terminalNopat = $terminalEbit * (1 - $taxRate)
    $terminalInvestment = $reinvestFraction * $terminalNopat
    $terminalBorrowing = [decimal]0
    if (-not $noNewDebt) { $terminalBorrowing = $debtShare * $terminalInvestment }
    $terminalCf = $terminalNet - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalCf / ($rate - $growth)
    $pvTerminal = $terminalValue / $discount

    # Value only the carryforwards that remain after the explicit forecast. The
    # perpetual operating value uses ordinary statutory tax, so there is no
    # permanent capitalization of these finite shields or double counting.
    [decimal]$pvTaxShield = 0
    $taxDiscount = $discount
    $terminalPretax = $terminalEbit - $terminalInterest
    $postYear = $asOf.Year + 10
    for ($t=1; $t -le 100 -and $terminalPretax -gt 0; $t++) {
        if ($carry.Post + $carry.State + $carry.Pre + $carry.Credit + $carry.StateCredit -le 0) { break }
        $postYear++
        $taxDiscount *= 1 + $rate
        $temporaryTax = Cash-Tax $terminalPretax $postYear $carry $inputSet.StateTax
        $pvTaxShield += ($terminalPretax * $taxRate - $temporaryTax) / $taxDiscount
        $terminalPretax *= 1 + $growth
    }
    $unfloored = ($pv + $pvTerminal + $pvTaxShield + $excess) / $shares
    [decimal]$cumulativeCash = 0
    [decimal]$minimumCash = 0
    foreach ($row in $rows) {
        $cumulativeCash += $row.OwnerCf
        $minimumCash = Limit-Min $minimumCash $cumulativeCash
    }
    return [pscustomobject]@{
        ID=$id; Unfloored=$unfloored; PerShare=(Limit-Max 0 $unfloored); Excess=$excess; PVPeriods=$pv; PVTerminal=$pvTerminal; PVTaxShield=$pvTaxShield; TerminalValue=$terminalValue
        TerminalSales=$last.Revenue*(1+$growth); TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest; TerminalNet=$terminalNet
        TerminalNopat=$terminalNopat; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing; TerminalCf=$terminalCf
        R=$returnOnCapital; ReinvestFraction=$reinvestFraction; Fade=$p.Fade; PeakUndiscountedNeed=-$minimumCash
        NeedBeyondExcess=(Limit-Max 0 (-$minimumCash-$excess)); Rows=$rows
    }
}

function Get-WeightedValue([hashtable]$inputSet) {
    [decimal]$weighted = 0
    foreach ($id in $probabilities.Keys) {
        $result = Invoke-Outcome $id $inputSet $baseRate $false $false
        $weighted += $result.PerShare * [decimal]$probabilities[$id]
    }
    return $weighted
}

$testFactor = ([decimal]1 + [decimal]'0.10') * ([decimal]1 + [decimal]'0.10')
if ([decimal]121 / $testFactor -ne [decimal]100) { throw 'Discount arithmetic failed.' }
$probCheck = [decimal]0
foreach ($probability in $probabilities.Values) { $probCheck += [decimal]$probability }
if ($probCheck -ne 1) { throw 'Probabilities do not sum to one.' }
foreach ($key in $Override.Keys) {
    if (-not $assumptions.ContainsKey($key)) { throw "Unknown assumption $key" }
    $assumptions[$key] = [decimal]$Override[$key]
}

"Checks: 121 discounted twice at 10% = 100; probability sum $probCheck."
"r=$baseRate | shares=$shares | quarter cash flow=$q4Cash | valuation cash=$valuationCash | excess=$($valuationCash - $opening.OperatingCash + $assumptions.StakeValue) | IC=$q3BookCapital | L=$debtShare | ROIC=$historicalRoic"
"Opening economic operating balance: assets=$opAssets | operating liabilities=$opLiabilities | debt=$($opening.DebtFace) | equity=$opEquity"
$base = @{}
$summary = foreach ($id in $probabilities.Keys) {
    $result = Invoke-Outcome $id $assumptions $baseRate $false $false
    $base[$id] = $result
    [pscustomobject]@{
        ID=$id; Name=$names[$id]; Probability=$probabilities[$id]; Value=$result.PerShare; Unfloored=$result.Unfloored
        PVPeriods=$result.PVPeriods; PVTerminal=$result.PVTerminal; PVTaxShield=$result.PVTaxShield; TerminalSales=$result.TerminalSales; TerminalEbit=$result.TerminalEbit
        TerminalNopat=$result.TerminalNopat; TerminalInterest=$result.TerminalInterest; TerminalNet=$result.TerminalNet
        TerminalInvestment=$result.TerminalInvestment; TerminalBorrowing=$result.TerminalBorrowing; TerminalCf=$result.TerminalCf
        R=$result.R; ReinvestFraction=$result.ReinvestFraction; Waterfall=$result.Waterfall
        PeakUndiscountedNeed=$result.PeakUndiscountedNeed; NeedBeyondExcess=$result.NeedBeyondExcess
    }
}
$summary | ConvertTo-Csv -NoTypeInformation
[decimal]$weighted = 0
foreach ($line in $summary) { $weighted += [decimal]$line.Probability * $line.Value }
"Weighted equity value per share: $weighted"

$sensitivities = foreach ($id in $probabilities.Keys) {
    [pscustomobject]@{
        ID=$id; Minus100=(Invoke-Outcome $id $assumptions ($baseRate - [decimal]'0.01') $false $false).PerShare
        Plus100=(Invoke-Outcome $id $assumptions ($baseRate + [decimal]'0.01') $false $false).PerShare
        NoNewBorrowing=(Invoke-Outcome $id $assumptions $baseRate $true $false).PerShare
        Freeze=(Invoke-Outcome $id $assumptions $baseRate $false $true).PerShare
    }
}
$sensitivities | ConvertTo-Csv -NoTypeInformation
if ($ExportSchedules) {
    $base.Values | ForEach-Object { $_.Rows } | Where-Object { $_ } | Sort-Object ID,P |
        Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation
    $summary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation
    $sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
}
if ($Sweep) {
    $evidence = foreach ($key in $ranges.Keys) {
        $low = $assumptions.Clone()
        $high = $assumptions.Clone()
        $low[$key] = [decimal]$ranges[$key][0]
        $high[$key] = [decimal]$ranges[$key][1]
        $lowValue = Get-WeightedValue $low
        $highValue = Get-WeightedValue $high
        [pscustomobject]@{ Assumption=$key; Base=$assumptions[$key]; Low=$low[$key]; High=$high[$key]; LowValue=$lowValue; HighValue=$highValue; Spread=[math]::Abs([decimal]($highValue - $lowValue)) }
    }
    $evidence | Sort-Object Spread -Descending | ConvertTo-Csv -NoTypeInformation
    if ($ExportSchedules) {
        $evidence | Sort-Object Spread -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-range-tests.csv') -NoTypeInformation
    }
}
