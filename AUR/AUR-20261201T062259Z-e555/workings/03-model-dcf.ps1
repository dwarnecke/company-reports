param([switch]$Markdown, [scriptblock]$AdjustInputs, [switch]$AsResult, [switch]$IncludeSensitivities)
$ErrorActionPreference = 'Stop'

# Dollars and shares in millions, except rates, per-mile prices and truck counts.
$treasury = [decimal]0.0493
$equityRiskPremium = [decimal]0.0462
$r = $treasury + $equityRiskPremium
$shares = [decimal]2206.447857
$rateShock = [decimal]0.01
$minimumCash = [decimal]100
$cashRatio = [decimal]0.02
$septemberCash = [decimal]141
$septemberInvestments = [decimal]893
$restrictedCash = [decimal]17
$septemberPpe = [decimal]189
$septemberIp = [decimal]617
$septemberOtherAssets = [decimal[]]@(31, 55)
$septemberOtherLiabilities = [decimal[]]@(100, 8)
$septemberRou = [decimal]81
$septemberLeaseDebt = [decimal]80
$openingDebt = [decimal]0
$debtRate = [decimal]0

# FY2026 Q4 cash and operating bridge. October–November is two thirds of the
# modeled outflows. Revenue is weighted toward December as fleet builds ramp.
$q4 = @{ Revenue = [decimal]3; DecemberRevenue = [decimal]1.5; Cogs = [decimal]12
    Rnd = [decimal]208; Sga = [decimal]51; Sbc = [decimal]55; Da = [decimal]9
    PortfolioIncome = [decimal]9; Capex = [decimal]65; ChangeWc = [decimal]-10
    AwardTaxCash = [decimal]20; AtmNetOctNov = [decimal]0; DecemberRate = [decimal]2 }
$beforeDate = [decimal]2 / 3
$fiscal2027Fraction = [decimal]11 / 12
$firstMonth = [decimal]1 / 3
$legacyFinalPeriod = 9
$legacyFinalWeight = [decimal]0.5
$grossDaShare = [decimal]0.60
$ppeDepreciation = [decimal]0.22
$newCapexDepreciation = [decimal]0.10
$operatingAccrualShare = [decimal]0.07
$freezePeriod = 7

# FY2025 Form 10-K, income tax note. Blended state rates, usable fractions,
# additions, expiry provisions, and CAMT estimation are explained in the report.
$tax = @{ FedRate = [decimal]0.21; StateRate = [decimal]0.04; NolLimit = [decimal]0.80
    FedNol = [decimal]2688; StateNol = [decimal]3142; FedCredit = [decimal]248
    StateCredit = [decimal]63; UseFedNol = [decimal]0.80; UseStateNol = [decimal]0.40
    UseFedCredit = [decimal]0.50; UseStateCredit = [decimal]0.25
    Loss9M2026 = [decimal]727; Recognize2026LossPct = [decimal]0.75
    StateNewLossPct = [decimal]0.60; FedCreditThreshold = [decimal]0.025
    FedCreditLimitOffset = [decimal]0.25; StateCreditUse = [decimal]0.50
    LegacyStateNolExpiryStart = 3; StateCreditExpiryStart = 6
    AnnualStateExpiryFraction = [decimal]0.15; CamtThreshold = [decimal]1000
    CamtRate = [decimal]0.15; CamtInitialFsNol = [decimal]2300 }

# P1 truck and unit inputs describe Jan–Nov 2027. P2–P10 are full years.
# Columns: TaaS average trucks, DaaS ending trucks, paid miles/truck in thousands
# (TaaS, DaaS), price/mile (TaaS, DaaS), direct cost/mile (TaaS, DaaS), fixed
# cost of revenue, R&D before plant depreciation, fixed SG&A, capex, trade WC
# rate, and SBC share of controllable R&D/SG&A. P1 budgets are annualized.
$cases = @(
    @{ Id = 'A'; Name = 'Preferred Platform'; Probability = [decimal]0.15
       OpeningRunRateDaaS = [decimal]230; G = [decimal]0.0325; MoatReturn = [decimal]0.14
       SgaRate = [decimal]0.055; ExtraLeasePerTruck = [decimal]0.03; LeaseTruckBase = [decimal]300
       Weigh5 = [decimal]3600; Weigh10 = [decimal]11000; Data = @'
340 650 170 180 2.00 .86 2.18 1.10 27 840 200 150 .04 .21
450 2600 180 188 2.01 .89 1.96 .70 35 880 205 143 .05 .21
475 7800 185 195 2.03 .92 1.79 .53 44 930 205 140 .06 .20
475 15800 187 200 2.05 .94 1.66 .455 53 980 200 132 .065 .20
460 24800 190 205 2.07 .94 1.59 .415 62 1020 195 104 .065 .19
440 34000 190 210 2.10 .93 1.56 .394 70 1060 190 102 .067 .19
420 42000 190 215 2.12 .92 1.55 .382 77 1100 185 106 .068 .18
410 48000 190 218 2.14 .92 1.55 .376 83 1150 180 108 .070 .18
400 51000 190 220 2.16 .92 1.56 .374 86 1200 175 112 .070 .17
400 52800 190 220 2.18 .92 1.57 .373 89 1250 175 118 .070 .17
'@ }
    @{ Id = 'B'; Name = 'Competitive Licensing'; Probability = [decimal]0.35
       OpeningRunRateDaaS = [decimal]135; G = [decimal]0.0275; MoatReturn = $null
       SgaRate = [decimal]0.065; ExtraLeasePerTruck = [decimal]0.03; LeaseTruckBase = [decimal]300
       Weigh5 = [decimal]1350; Weigh10 = [decimal]4200; Data = @'
310 350 152 155 2.00 .80 2.24 1.14 26 780 187 124 .045 .21
375 1350 162 168 2.01 .81 2.04 .74 34 785 183 125 .05 .21
400 3700 170 178 2.03 .80 1.91 .55 42 800 178 119 .06 .20
375 7900 175 185 2.04 .78 1.80 .47 50 805 160 112 .07 .20
320 12500 178 190 2.05 .76 1.71 .43 55 810 146 99 .075 .19
265 17900 180 195 2.07 .74 1.68 .405 59 810 133 88 .077 .18
215 22600 180 198 2.09 .72 1.66 .390 62 815 120 83 .08 .18
180 26100 180 200 2.10 .71 1.66 .382 65 820 115 84 .08 .17
165 28500 180 200 2.12 .70 1.66 .375 67 830 112 86 .08 .17
165 29300 180 200 2.13 .69 1.67 .371 68 840 112 89 .08 .17
'@ }
    @{ Id = 'C'; Name = 'Dedicated Freight'; Probability = [decimal]0.20
       OpeningRunRateDaaS = [decimal]15; G = [decimal]0.025; MoatReturn = $null
       SgaRate = [decimal]0.045; ExtraLeasePerTruck = [decimal]0.08; LeaseTruckBase = [decimal]225
       Weigh5 = [decimal]700; Weigh10 = [decimal]1200; Data = @'
225 40 140 140 1.98 .80 2.21 1.17 24 590 160 99 .045 .21
470 140 145 150 2.05 .80 1.96 .81 24 410 120 105 .05 .20
720 310 150 155 2.06 .80 1.75 .66 24 260 100 108 .065 .19
1050 610 155 160 2.08 .79 1.60 .59 25 180 80 112 .075 .18
1550 800 160 165 2.11 .79 1.50 .54 25 150 68 113 .08 .17
2050 1010 165 170 2.13 .78 1.46 .51 26 142 59 112 .085 .16
2490 1190 169 172 2.15 .77 1.43 .49 26 144 54 111 .09 .15
2810 1330 171 175 2.17 .77 1.43 .48 27 146 51 105 .095 .15
2960 1390 171 175 2.19 .77 1.43 .475 28 148 51 100 .095 .14
3010 1440 171 175 2.20 .77 1.43 .47 28 150 52 98 .095 .14
'@ }
)
$distress = @{ Probability = [decimal]0.30; Period = 2; Cash = [decimal]100
    PpeRecoveryRate = [decimal]0.25; IpProceeds = [decimal]60; Payables = [decimal]100
    LeaseClaims = [decimal]55; PurchaseClaims = [decimal]30; WindDown = [decimal]75 }

# Historical book capital: equity + equity-settled derivatives less excess cash.
# Values from FY2024/25 Form 10-K balance sheets and derivatives notes.
$fy2023 = @{ Equity = [decimal]1985; Liquid = [decimal]1348; Derivatives = [decimal]24 }
$fy2024 = @{ Equity = [decimal]1875; Liquid = [decimal]1223; Derivatives = [decimal]48; Ebit = [decimal]-786 }
$fy2025 = @{ Equity = [decimal]2140; Liquid = [decimal]1459; Derivatives = [decimal]23; Ebit = [decimal]-901 }
$investorDayGrossGoal = [decimal]0.60
$investorDaySgaGoal = [decimal]0.07
$investorDaySalesPerRnd = [decimal]7

if ($AdjustInputs) { . $AdjustInputs }

function Get-DiscountFactor([decimal]$rate, [int]$years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $years; $year++) { $factor *= 1 + $rate }
    $factor
}

if ((Get-DiscountFactor 0.10 2) -ne [decimal]1.21 -or $r -ne [decimal]0.0955) {
    throw 'Discount arithmetic check failed.'
}

$q4Ebit = $q4.Revenue - $q4.Cogs - $q4.Rnd - $q4.Sga
$q4OperatingCash = $q4Ebit + $q4.Sbc + $q4.Da + $q4.PortfolioIncome - $q4.ChangeWc
$q4CashUse = $q4.Capex - $q4OperatingCash
$openingLiquid = $septemberCash + $septemberInvestments - $beforeDate * ($q4CashUse + $q4.AwardTaxCash) + $q4.AtmNetOctNov
$excessAssets = $openingLiquid - $minimumCash
$septemberWc = $septemberOtherAssets[0] + $septemberOtherAssets[1] - $restrictedCash -
    $septemberOtherLiabilities[0] - $septemberOtherLiabilities[1]
$septemberIc = $minimumCash + $restrictedCash + $septemberPpe + $septemberIp + $septemberRou -
    $septemberLeaseDebt + $septemberWc
$l = $openingDebt / $septemberIc
$initialPpe = $septemberPpe + $beforeDate * ($q4.Capex - $q4.Da)
$initialWc = $septemberWc + $beforeDate * $q4.ChangeWc
$initialEquity = $minimumCash + $restrictedCash + $initialPpe + $septemberIp + $septemberRou -
    $septemberLeaseDebt + $initialWc - $openingDebt
$cashTaxRate = $tax.FedRate + $tax.StateRate
$preDate2026Loss = ($tax.Loss9M2026 - $beforeDate * ($q4Ebit + $q4.PortfolioIncome)) * $tax.Recognize2026LossPct

function New-TaxLedger {
    @{ FederalLoss = $tax.FedNol * $tax.UseFedNol + $preDate2026Loss; LegacyState = $tax.StateNol * $tax.UseStateNol
       NewState = $preDate2026Loss * $tax.StateNewLossPct; FederalCredit = $tax.FedCredit * $tax.UseFedCredit
       StateCredit = $tax.StateCredit * $tax.UseStateCredit; FsLoss = $tax.CamtInitialFsNol + $preDate2026Loss
       AfsIncome = [System.Collections.Generic.List[decimal]]::new(); Camt = $false }
}

function Update-Taxes($ledger, [decimal]$income, [int]$year) {
    if ($year -ge $tax.LegacyStateNolExpiryStart) { $ledger.LegacyState *= 1 - $tax.AnnualStateExpiryFraction }
    if ($year -ge $tax.StateCreditExpiryStart) { $ledger.StateCredit *= 1 - $tax.AnnualStateExpiryFraction }
    if ($ledger.AfsIncome.Count -ge 3) {
        $i = $ledger.AfsIncome.Count - 1
        $pastThree = ($ledger.AfsIncome[$i] + $ledger.AfsIncome[$i - 1] + $ledger.AfsIncome[$i - 2]) / 3
        $ledger.Camt = $ledger.Camt -or ($pastThree -gt $tax.CamtThreshold)
    }
    $ledger.AfsIncome.Add($income)
    if ($income -le 0) {
        $ledger.FederalLoss -= $income
        $ledger.NewState -= $income * $tax.StateNewLossPct
        $ledger.FsLoss -= $income
        return [decimal]0
    }
    $lossLimit = $income * $tax.NolLimit
    $federalUsed = [math]::Min($ledger.FederalLoss, $lossLimit)
    $stateLegacyUsed = [math]::Min($ledger.LegacyState, $lossLimit)
    $stateNewUsed = [math]::Min($ledger.NewState, $lossLimit - $stateLegacyUsed)
    $fsUsed = [math]::Min($ledger.FsLoss, $lossLimit)
    $ledger.FederalLoss -= $federalUsed
    $ledger.LegacyState -= $stateLegacyUsed
    $ledger.NewState -= $stateNewUsed
    $ledger.FsLoss -= $fsUsed

    $stateTax = ($income - $stateLegacyUsed - $stateNewUsed) * $tax.StateRate
    $stateCredit = [math]::Min($ledger.StateCredit, $stateTax * $tax.StateCreditUse)
    $ledger.StateCredit -= $stateCredit
    $federalTax = ($income - $federalUsed) * $tax.FedRate
    if ($ledger.Camt) { $federalTax = [math]::Max($federalTax, ($income - $fsUsed) * $tax.CamtRate) }
    $creditCapacity = $federalTax - $tax.FedCreditLimitOffset * [math]::Max([decimal]0, $federalTax - $tax.FedCreditThreshold)
    $federalCredit = [math]::Min($ledger.FederalCredit, $creditCapacity)
    $ledger.FederalCredit -= $federalCredit
    $federalTax - $federalCredit + $stateTax - $stateCredit
}

function Get-RevenueSchedule($case) {
    $endDaaS = [decimal]0
    $index = 0
    foreach ($line in $case.Data -split '\r?\n') {
        $index++
        $c = [decimal[]]($line.Trim() -split '\s+')
        $daasTrucks = ($endDaaS + $c[1]) / 2
        $periodLength = [decimal]1
        $decemberTaasMiles = [decimal]0
        if ($index -eq 1) {
            $daasTrucks = $case.OpeningRunRateDaaS
            $periodLength = $fiscal2027Fraction
            $decemberTaasMiles = $q4.DecemberRevenue / $q4.DecemberRate
        }
        $endDaaS = $c[1]
        $taasMiles = $c[0] * $c[2] / 1000 * $periodLength
        $daasMiles = $daasTrucks * $c[3] / 1000 * $periodLength
        $taasRevenue = $taasMiles * $c[4] + $decemberTaasMiles * $q4.DecemberRate
        $daasRevenue = $daasMiles * $c[5]
        [pscustomobject]@{
            Year = $index; TaasTrucks = $c[0]; DaasTrucks = $daasTrucks; EndDaaS = $endDaaS
            TaasPaid = $taasMiles + $decemberTaasMiles; DaasPaid = $daasMiles
            TaasRevenue = $taasRevenue; DaasRevenue = $daasRevenue; Revenue = $taasRevenue + $daasRevenue
            TaasAnnualMilesPerTruckK = $c[2]; DaasAnnualMilesPerTruckK = $c[3]; TaasPrice = $c[4]; DaasPrice = $c[5]
            RunTaasCost = $taasMiles * $c[6]; RunDaasCost = $daasMiles * $c[7]; P = $periodLength
            DirectFixed = $c[8]; RndBudget = $c[9]; FixedSga = $c[10]
            CapexBudget = $c[11]; WcRate = $c[12]; SbcRate = $c[13]
        }
    }
}

function Get-Forecast($case, [decimal]$debtShare, [switch]$Freeze) {
    $revenues = @(Get-RevenueSchedule $case)
    $eligibleRevenue = [decimal]0
    foreach ($item in $revenues) {
        if ($item.Year -lt $legacyFinalPeriod) { $eligibleRevenue += $item.Revenue }
    }
    $eligibleRevenue += $legacyFinalWeight * $revenues[$legacyFinalPeriod - 1].Revenue

    $taxLedger = New-TaxLedger
    $cash = $minimumCash
    $ppe = $initialPpe
    $ip = $septemberIp
    $equity = $initialEquity
    $netWc = $initialWc
    $debt = $openingDebt
    $lastRevenue = [decimal]0
    $freezeBase = $null

    foreach ($item in $revenues) {
        $year = $item.Year
        $rev = $item.Revenue
        $runRevenue = $rev
        $stubCogsBeforeDa = [decimal]0
        $stubRndBeforeDa = [decimal]0
        $stubSga = [decimal]0
        $stubSbc = [decimal]0
        $stubCapex = [decimal]0
        if ($year -eq 1) {
            $runRevenue -= $q4.DecemberRevenue
            $stubCogsBeforeDa = ($q4.Cogs - $grossDaShare * $q4.Da) * $firstMonth
            $stubRndBeforeDa = ($q4.Rnd - (1 - $grossDaShare) * $q4.Da) * $firstMonth
            $stubSga = $q4.Sga * $firstMonth
            $stubSbc = $q4.Sbc * $firstMonth
            $stubCapex = $q4.Capex * $firstMonth
        }

        $legacyAmort = [decimal]0
        if ($year -lt $legacyFinalPeriod) { $legacyAmort = $septemberIp * $rev / $eligibleRevenue }
        if ($year -eq $legacyFinalPeriod) { $legacyAmort = $ip }
        $capex = $item.CapexBudget * $item.P + $stubCapex
        $plantDa = $ppe * $ppeDepreciation + $capex * $newCapexDepreciation
        if ($year -eq 1) {
            $stubDa = $q4.Da * $firstMonth
            $plantDa = $stubDa + ($ppe + $stubCapex - $stubDa) * $ppeDepreciation * $item.P +
                ($capex - $stubCapex) * $newCapexDepreciation
        }
        $rndBeforeDa = $item.RndBudget * $item.P + $stubRndBeforeDa
        $sga = $item.FixedSga * $item.P + $case.SgaRate * $runRevenue + $stubSga
        $sbc = ($rndBeforeDa - $stubRndBeforeDa + $sga - $stubSga) * $item.SbcRate + $stubSbc
        $endWc = $rev * $item.WcRate - $operatingAccrualShare * ($rndBeforeDa + $sga)
        if ($Freeze -and $year -gt $freezePeriod) {
            $capex = $rev * $freezeBase.Capex / $freezeBase.Revenue
            $plantDa = $rev * $freezeBase.Da / $freezeBase.Revenue - $legacyAmort
            $endWc = $rev * $freezeBase.Wc / $freezeBase.Revenue
        }
        $da = $plantDa + $legacyAmort
        $cogs = $item.RunTaasCost + $item.RunDaasCost + $item.DirectFixed * $item.P +
            $stubCogsBeforeDa + $grossDaShare * $plantDa + $legacyAmort
        $gross = $rev - $cogs
        $rnd = $rndBeforeDa + (1 - $grossDaShare) * $plantDa
        if ($Freeze -and $year -gt $freezePeriod) { $rnd = $gross - $sga - $rev * $freezeBase.Margin }
        $ebit = $gross - $rnd - $sga

        $interest = $debt * $debtRate
        $pretax = $ebit - $interest
        $cashTax = Update-Taxes $taxLedger $pretax $year
        $ni = $pretax - $cashTax
        $endCash = [math]::Max($minimumCash, $rev * $cashRatio)
        $changeWc = ($endWc - $netWc) + ($endCash - $cash)
        $netInvestment = $capex - $da + $changeWc
        $netBorrowing = $debtShare * $netInvestment
        $ownerCf = $ni - $netInvestment + $netBorrowing
        $debt += $netBorrowing
        $equity += $ni - $ownerCf
        $ppe += $capex - $plantDa
        $ip -= $legacyAmort
        $leaseLiability = $septemberLeaseDebt + $case.ExtraLeasePerTruck * [math]::Max([decimal]0, $item.TaasTrucks - $case.LeaseTruckBase)
        $rou = $leaseLiability + $septemberRou - $septemberLeaseDebt
        $assets = $endCash + $restrictedCash + $ppe + $ip + $rou + [math]::Max([decimal]0, $endWc)
        $opLiabilities = $leaseLiability + [math]::Max([decimal]0, -$endWc)
        $balanceError = $assets - $opLiabilities - $debt - $equity
        if ([math]::Abs($balanceError) -gt [decimal]0.000001) { throw "Unbalanced $($case.Id) P$year." }
        if ($ppe -lt 0 -or $ip -lt 0 -or $plantDa -lt 0) { throw "Negative fixed asset input $($case.Id) P$year." }

        $growth = $null
        if ($lastRevenue -gt 0) { $growth = $rev / $lastRevenue - 1 }
        $row = [pscustomobject]@{
            P = $year; TaasTrucks = $item.TaasTrucks; DaasTrucks = $item.DaasTrucks; EndDaas = $item.EndDaaS
            TaasPaid = $item.TaasPaid; DaasPaid = $item.DaasPaid; TaasRevenue = $item.TaasRevenue
            DaasRevenue = $item.DaasRevenue; Revenue = $rev; Growth = $growth; Cogs = $cogs
            TaasAnnualMilesPerTruckK = $item.TaasAnnualMilesPerTruckK; DaasAnnualMilesPerTruckK = $item.DaasAnnualMilesPerTruckK
            TaasPrice = $item.TaasPrice; DaasPrice = $item.DaasPrice
            Gross = $gross; Rnd = $rnd; Sga = $sga; Ebit = $ebit; Margin = $ebit / $rev
            Sbc = $sbc; Interest = $interest; Pretax = $pretax; CashTax = $cashTax; NI = $ni
            Da = $da; PlantDa = $plantDa; LegacyAmort = $legacyAmort; Capex = $capex; ChangeWc = $changeWc
            NetInvestment = $netInvestment; Borrowing = $netBorrowing; OwnerCf = $ownerCf
            Cash = $endCash; Ppe = $ppe; Ip = $ip; Rou = $rou; LeaseLiab = $leaseLiability
            Wc = $endWc; Assets = $assets; OpLiab = $opLiabilities; Debt = $debt; Equity = $equity
            BalanceError = $balanceError; FedNol = $taxLedger.FederalLoss
            StateNol = $taxLedger.LegacyState + $taxLedger.NewState; FedCredit = $taxLedger.FederalCredit
            StateCredit = $taxLedger.StateCredit; Camt = $taxLedger.Camt
        }
        if ($year -eq $freezePeriod) { $freezeBase = $row }
        $cash = $endCash
        $netWc = $endWc
        $lastRevenue = $rev
        $row
    }
}

function Get-Value($case, $rows, [decimal]$rate, [decimal]$debtShare) {
    $last = $rows[-1]
    $newReturn = $rate
    if ($null -ne $case.MoatReturn) { $newReturn = $case.MoatReturn }
    if ($rate -le $case.G -or $newReturn -le 0) { throw 'Invalid perpetuity inputs.' }
    $pv = [decimal]0
    foreach ($row in $rows) { $pv += $row.OwnerCf / (Get-DiscountFactor $rate $row.P) }
    $nextRevenue = $last.Revenue * (1 + $case.G)
    $nextEbit = $nextRevenue * $last.Margin
    $nextNopat = $nextEbit * (1 - $cashTaxRate)
    $nextNi = ($nextEbit - $last.Debt * $debtRate) * (1 - $cashTaxRate)
    $reinvestmentRate = $case.G / $newReturn
    $investment = $reinvestmentRate * $nextNopat
    $borrowing = $debtShare * $investment
    $nextOwnerCf = $nextNi - $investment + $borrowing
    $terminal = $nextOwnerCf / ($rate - $case.G)
    $pvTerminal = $terminal / (Get-DiscountFactor $rate $last.P)
    $unflooredEquity = $pv + $pvTerminal + $excessAssets
    $nextRequiredCash = [math]::Max($minimumCash, $nextRevenue * $cashRatio)
    $ratioInvestment = ($last.Capex - $last.Da) * (1 + $case.G) + $last.Wc * $case.G + $nextRequiredCash - $last.Cash
    [pscustomobject]@{
        R = $newReturn; G = $case.G; PV10 = $pv; P11Revenue = $nextRevenue; P11Ebit = $nextEbit
        P11Nopat = $nextNopat; P11NI = $nextNi; ReinvestmentRate = $reinvestmentRate
        P11Investment = $investment; InvestAtRatios = $ratioInvestment
        P11Borrow = $borrowing; P11Owner = $nextOwnerCf; Terminal = $terminal; PvTerminal = $pvTerminal
        Equity = $unflooredEquity; UnflooredPerShare = $unflooredEquity / $shares
        PerShare = [math]::Max([decimal]0, $unflooredEquity / $shares)
    }
}

function F([decimal]$value, [int]$places = 1) {
    $value.ToString("F$places", [Globalization.CultureInfo]::InvariantCulture)
}

function Write-Schedule($rows, [string[]]$names, [string[]]$labels, [string[]]$ratioNames) {
    if (-not $Markdown) { $rows | Select-Object -Property $names | Format-Table -AutoSize; return }
    '| ' + ($labels -join ' | ') + ' |'
    '| ' + ((':--' + (' | --:' * ($labels.Count - 1)))) + ' |'
    foreach ($row in $rows) {
        $entries = foreach ($name in $names) {
            $value = $row.$name
            if ($null -eq $value) { '-' }
            elseif ($name -in $ratioNames) { (F ($value * 100)) + '%' }
            elseif ($name -in 'P', 'TaasTrucks', 'DaasTrucks') { F $value 0 }
            else { F $value }
        }
        '| ' + ($entries -join ' | ') + ' |'
    }
}

if ($AsResult) {
    $structuredCases = [ordered]@{}
    $weighted = [decimal]0
    $totalProbability = $distress.Probability
    foreach ($case in $cases) {
        $rows = @(Get-Forecast $case $l)
        $value = Get-Value $case $rows $r $l
        $entry = [ordered]@{ Probability = $case.Probability; Value = $value; Rows = $rows }
        if ($IncludeSensitivities) {
            $entry.Low = Get-Value $case $rows ($r - $rateShock) $l
            $entry.High = Get-Value $case $rows ($r + $rateShock) $l
            $entry.NoDebt = Get-Value $case @(Get-Forecast $case 0) $r 0
            $entry.Frozen = Get-Value $case @(Get-Forecast $case $l -Freeze) $r $l
        }
        $structuredCases[$case.Id] = [pscustomobject]$entry
        $weighted += $case.Probability * $value.PerShare
        $totalProbability += $case.Probability
    }
    $recovery = $distress.Cash + $restrictedCash + $initialPpe * $distress.PpeRecoveryRate + $distress.IpProceeds -
        $distress.Payables - $distress.LeaseClaims - $distress.PurchaseClaims - $distress.WindDown
    $distressValue = $recovery / (Get-DiscountFactor $r $distress.Period) / $shares
    $structuredCases.D = [pscustomobject]@{
        Probability = $distress.Probability; Value = [pscustomobject]@{
            UnflooredPerShare = $distressValue; PerShare = [math]::Max([decimal]0, $distressValue)
        }
    }
    $weighted += $distress.Probability * $structuredCases.D.Value.PerShare
    if ($totalProbability -ne [decimal]1) { throw "Unexpected probability total $totalProbability." }
    [pscustomobject]@{ Weighted = $weighted; Cases = $structuredCases; Excess = $excessAssets; Rate = $r; Shares = $shares }
    return
}

$ic2023 = $fy2023.Equity + $fy2023.Derivatives - $fy2023.Liquid + $minimumCash
$ic2024 = $fy2024.Equity + $fy2024.Derivatives - $fy2024.Liquid + $minimumCash
$ic2025 = $fy2025.Equity + $fy2025.Derivatives - $fy2025.Liquid + $minimumCash
[pscustomobject]@{
    DiscountRate = $r; DebtShare = $l; SeptemberInvestedCapital = $septemberIc
    Q4Ebit = $q4Ebit; Q4CashUseBeforeAwardTax = $q4CashUse; OpeningLiquid = $openingLiquid
    Excess = $excessAssets; Shares = $shares; OpeningPpe = $initialPpe; OpeningIp = $septemberIp
    EstimatedUsable2026PreValuationFederalNol = $preDate2026Loss
    OpeningWc = $initialWc; OpeningOperatingEquity = $initialEquity; FY2023Ic = $ic2023
    FY2024Ic = $ic2024; FY2025Ic = $ic2025; FY2024Roic = $fy2024.Ebit / (($ic2023 + $ic2024) / 2)
    FY2025Roic = $fy2025.Ebit / (($ic2024 + $ic2025) / 2)
    InvestorDayImpliedEbitMargin = $investorDayGrossGoal - $investorDaySgaGoal - 1 / $investorDaySalesPerRnd
} | Format-List

$probabilityTotal = $distress.Probability
$weightedPerShare = [decimal]0
foreach ($case in $cases) {
    $probabilityTotal += $case.Probability
    $forecast = @(Get-Forecast $case $l)
    $value = Get-Value $case $forecast $r $l
    $low = Get-Value $case $forecast ($r - $rateShock) $l
    $high = Get-Value $case $forecast ($r + $rateShock) $l
    $noDebt = Get-Value $case @(Get-Forecast $case 0) $r 0
    $frozen = Get-Value $case @(Get-Forecast $case $l -Freeze) $r $l
    $cumulativeOwnerCf = [decimal]0
    $peakOwnerDeficit = [decimal]0
    foreach ($period in $forecast) {
        $cumulativeOwnerCf += $period.OwnerCf
        $peakOwnerDeficit = [math]::Max($peakOwnerDeficit, -$cumulativeOwnerCf)
    }
    $p2 = $forecast[1]
    $fy2027RevenueCheck = $forecast[0].Revenue - $q4.DecemberRevenue +
        ($p2.TaasTrucks * $p2.TaasAnnualMilesPerTruckK * $p2.TaasPrice +
        $forecast[0].EndDaas * $p2.DaasAnnualMilesPerTruckK * $p2.DaasPrice) / 12000
    $weightedPerShare += $case.Probability * $value.PerShare
    if ([math]::Abs($forecast[-1].Growth - $case.G) -gt [decimal]0.02) { throw "Growth has not faded for $($case.Id)." }

    "Outcome $($case.Id) $($case.Name)"
    Write-Schedule $forecast @('P','TaasTrucks','DaasTrucks','TaasRevenue','DaasRevenue','Revenue','Growth','Cogs','Rnd','Sga','Ebit','Margin') @('P','T trucks','D trucks','T rev','D rev','Revenue','Growth','Cost of rev','R&D','SG&A','EBIT','EBIT %') @('Growth','Margin')
    $cashRows = foreach ($row in $forecast) {
        $row | Add-Member -NotePropertyName PvOwnerCf -NotePropertyValue ($row.OwnerCf / (Get-DiscountFactor $r $row.P)) -PassThru
    }
    Write-Schedule $cashRows @('P','Sbc','CashTax','NI','Da','Capex','ChangeWc','OwnerCf','PvOwnerCf') @('P','SBC in costs','Tax','NI','D&A','Capex','WC invest.','Owner CF','PV') @()
    Write-Schedule $forecast @('P','Cash','Ppe','Ip','Rou','LeaseLiab','Wc','Assets','OpLiab','Equity') @('P','Min. cash','PP&E','IP','ROU','Lease liab.','Other net WC','Assets','Op. liab.','Equity') @()
    Write-Schedule $forecast @('P','TaasPaid','DaasPaid','EndDaas','PlantDa','LegacyAmort','FedNol','StateNol','FedCredit','StateCredit') @('P','T miles','D miles','End D trucks','Plant D&A','IP amort.','Fed NOL','State NOL','Fed credit','State credit') @()
    $value | Format-List
    [pscustomobject]@{
        P5VsWeigh = $forecast[4].Revenue / $case.Weigh5 - 1; P10VsWeigh = $forecast[9].Revenue / $case.Weigh10 - 1
        RMinus100bp = $low.PerShare; RPlus100bp = $high.PerShare; WithoutNewDebt = $noDebt.PerShare
        UnflooredMinus100bp = $low.UnflooredPerShare; UnflooredPlus100bp = $high.UnflooredPerShare
        PeakCumulativeOwnerDeficit = $peakOwnerDeficit; DeficitAboveExcess = $peakOwnerDeficit - $excessAssets
        FY2027RevenueCheck = $fy2027RevenueCheck
        P10GrossMargin = $forecast[-1].Gross / $forecast[-1].Revenue
        P10RndRatio = $forecast[-1].Rnd / $forecast[-1].Revenue; P10SgaRatio = $forecast[-1].Sga / $forecast[-1].Revenue
        P10CapexRatio = $forecast[-1].Capex / $forecast[-1].Revenue
        PreFadeRatios = $frozen.PerShare; PreFadeUnfloored = $frozen.UnflooredPerShare
        P7OperatingMargin = $forecast[6].Margin; P7CapexRatio = $forecast[6].Capex / $forecast[6].Revenue
        P7DaRatio = $forecast[6].Da / $forecast[6].Revenue; P7WcRatio = $forecast[6].Wc / $forecast[6].Revenue
    } | Format-List
}

if ($probabilityTotal -ne [decimal]1) { throw "Unexpected probability total $probabilityTotal." }
$grossRecovery = $distress.Cash + $restrictedCash + $initialPpe * $distress.PpeRecoveryRate + $distress.IpProceeds
$claims = $distress.Payables + $distress.LeaseClaims + $distress.PurchaseClaims + $distress.WindDown
$distressUnfloored = ($grossRecovery - $claims) / (Get-DiscountFactor $r $distress.Period) / $shares
$distressPerShare = [math]::Max([decimal]0, $distressUnfloored)
$weightedPerShare += $distress.Probability * $distressPerShare
[pscustomobject]@{
    DistressAssets = $grossRecovery; DistressClaims = $claims; DistressSurplus = $grossRecovery - $claims
    DistressUnfloored = $distressUnfloored; DistressPerShare = $distressPerShare
    ProbabilityTotal = $probabilityTotal; WeightedPerShare = $weightedPerShare
} | Format-List
