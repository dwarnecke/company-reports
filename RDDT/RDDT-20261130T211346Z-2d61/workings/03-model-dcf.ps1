# All dollar inputs are USD millions and all shares are in millions.
$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]'0.0493'
$erp = [decimal]'0.0441'
$shares = [decimal]'206.292906'
$probability = @{ A = [decimal]'0.65'; B = [decimal]'0.09'; C = [decimal]'0.25'; D = [decimal]'0.01' }

# Reddit 3Q26 10-Q balance sheet and the research-stage historical cash bridge.
$sept = @{
    Cash = ([decimal]1357.583); Securities = ([decimal]1675.849); AR = ([decimal]730.083); Prepaids = ([decimal]93.009)
    AP = ([decimal]110.246); Accruals = ([decimal]238.598); ProductiveAssets = ([decimal]21.575)
    ROU = ([decimal]28.030); Leases = ([decimal]31.409); Goodwill = ([decimal]42.174)
    OtherAssets = ([decimal]13.726); OtherLiabilities = ([decimal]0.068); Debt = ([decimal]0)
}
$ttmSepSales = ([decimal]3088.880)
$priorQ4Sales = ([decimal]725.607)
$priorQ4WorkingCapital = ([decimal]68.306)
$nineMonths26Sales = ([decimal]2363.273)
$nineMonths26Ads = ([decimal]2233.291)
$nineMonths26Other = ([decimal]129.982)

# Management guidance midpoints and model bridge assumptions.
$q4Sales = ([decimal]1015)
$q4AdjEbitda = ([decimal]495)
$q4License = ([decimal]47)
$q4Direct = ([decimal]2)
$q4Sbc = ([decimal]148)
$q4SbcPayroll = ([decimal]8)
$q4DA = ([decimal]4.5)
$q4Interest = ([decimal]27)
$q4CashTaxRate = ([decimal]0.025)
$q4OpsSplit = [decimal[]]@(8.5, 28.5, 21.9, 0)
$q4CapexRate = ([decimal]0.0025)
$dateFractionOctNov = ([decimal]0.65)
$futureDecemberFraction = ([decimal]0.115)
$cashFloorRate = ([decimal]0.05)
$foreignCashHoldback = ([decimal]0.03)
$prepaidRate = ([decimal]0.030)
$payablesRate = ([decimal]0.036)
$accrualRate = ([decimal]0.077)
$depreciationRate = ([decimal]0.33)
$debtRate = ([decimal]0.06)
$cashTax = @{
    US = ([decimal]0.95); Federal = ([decimal]0.21); State = ([decimal]0.04); Foreign = ([decimal]0.24)
    FederalNolFraction = ([decimal]0.80); StateNolFraction = ([decimal]0.50); CreditLimit = ([decimal]0.50)
}
$openingTax = @{ FederalNOL = ([decimal]1150); StateNOL = ([decimal]425); FederalCredits = ([decimal]125); StateCredits = ([decimal]35) }
# Growth is FY27-FY36, licensing/direct revenue is in millions. Opex and asset
# drivers are percentages for P1-P10, with P1 operating expenses/capex blended
# with the known 4Q26 guidance bridge. SBC is a memo item embedded in expenses.
$profiles = [ordered]@{
    A = @{
        Volume = [decimal[]]@(9, 11, 10, 8, 6, 5, 4, 3.5, 3, 2.5)
        Yield = [decimal[]]@(19, 13, 10, 8, 6, 5, 4, 3, 2.5, 1.5)
        License = [decimal[]]@(145, 148, 150, 153, 157, 161, 165, 169, 173, 177)
        Direct = [decimal[]]@(8, 9, 10, 11, 12, 13, 14, 15, 16, 17)
        COR = [decimal[]]@(8.8, 8.7, 8.6, 8.5, 8.5, 8.6, 8.7, 8.8, 8.9, 9)
        RD = [decimal[]]@(28, 26.5, 25, 23.8, 23, 23, 23.2, 23.4, 23.6, 23.8)
        SM = [decimal[]]@(23.3, 22.6, 21.7, 20.7, 20, 20.2, 20.5, 20.8, 21.1, 21.5)
        GA = [decimal[]]@(9.4, 9.1, 8.8, 8.5, 8.2, 8.3, 8.4, 8.5, 8.6, 8.7)
        SBC = [decimal[]]@(13, 12.5, 12, 11.5, 11, 10.75, 10.5, 10.25, 10, 10)
        Capex = [decimal[]]@(0.26, 0.29, 0.32, 0.34, 0.36, 0.36, 0.35, 0.35, 0.35, 0.35)
        Other = [decimal[]]@(0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08)
        WC = [decimal[]]@(16.2, 16.1, 16, 15.8, 15.6, 15.4, 15.2, 15, 14.8, 14.7)
        G = ([decimal]0.0325); R = ([decimal]0.22); PreFade = 5
    }
    B = @{
        Volume = [decimal[]]@(-3, -4, -2, -1, 0, 0.5, 0.5, 0.5, 0.5, 0.5)
        Yield = [decimal[]]@(16, 9, 6, 4, 3, 2.5, 2, 1.75, 1.5, 1.5)
        License = [decimal[]]@(245, 385, 545, 735, 920, 1080, 1210, 1320, 1410, 1480)
        Direct = [decimal[]]@(7, 7, 8, 8, 9, 9, 10, 10, 11, 11)
        COR = [decimal[]]@(9.1, 9.3, 9.5, 9.6, 9.6, 9.7, 9.8, 9.8, 9.9, 10)
        RD = [decimal[]]@(29.3, 28.8, 27.8, 26.8, 26, 25.8, 25.7, 25.8, 26, 26.3)
        SM = [decimal[]]@(23.5, 23, 22.4, 21.7, 21.1, 20.9, 20.8, 20.8, 20.9, 21)
        GA = [decimal[]]@(9.8, 9.9, 10, 10, 10, 10, 10, 10, 10, 10)
        SBC = [decimal[]]@(13.4, 13.2, 12.8, 12.4, 12, 11.8, 11.5, 11.3, 11, 10.8)
        Capex = [decimal[]]@(0.25, 0.30, 0.38, 0.43, 0.48, 0.50, 0.50, 0.50, 0.50, 0.50)
        Other = [decimal[]]@(0.16, 0.16, 0.16, 0.16, 0.16, 0.16, 0.16, 0.16, 0.16, 0.16)
        WC = [decimal[]]@(16.4, 16.5, 16.4, 16.2, 16, 15.8, 15.6, 15.3, 15.1, 15)
        G = ([decimal]0.0275); R = ([decimal]0.16); PreFade = 7
    }
    C = @{
        Volume = [decimal[]]@(-8, -10, -8, -5, -2, -1, 0, 0, 0.25, 0.25)
        Yield = [decimal[]]@(9, -3, -3, -1, 1, 1.5, 1.5, 1.5, 1.5, 1.5)
        License = [decimal[]]@(85, 65, 55, 50, 45, 43, 42, 42, 43, 44)
        Direct = [decimal[]]@(7, 6, 6, 6, 5, 5, 5, 5, 5, 5)
        COR = [decimal[]]@(10.2, 12.5, 14.4, 15, 14.8, 14.3, 13.8, 13.5, 13.3, 13.2)
        RD = [decimal[]]@(30, 33, 35, 33.5, 32.7, 32.5, 32.3, 32.2, 32.1, 32)
        SM = [decimal[]]@(24.5, 26, 26.5, 25.8, 25.7, 25.7, 25.8, 26, 26.1, 26.2)
        GA = [decimal[]]@(10.8, 11.8, 12.5, 12.5, 12.8, 13, 13.1, 13.2, 13.3, 13.4)
        SBC = [decimal[]]@(13.8, 14, 14.2, 13.8, 13.3, 12.8, 12.3, 12, 11.8, 11.6)
        Capex = [decimal[]]@(0.24, 0.22, 0.20, 0.19, 0.19, 0.19, 0.19, 0.19, 0.19, 0.19)
        Other = [decimal[]]@(0.05, 0.05, 0.05, 0.025, 0, 0, 0, 0, 0, 0)
        WC = [decimal[]]@(17.3, 18, 18, 17.7, 17.4, 17, 16.7, 16.4, 16.1, 16)
        G = ([decimal]0.015); R = ([decimal]0); PreFade = 1
    }
}

# Historical noncash operating capital = assets less cash, securities and liabilities.
$history = @{
    FY24Revenue = ([decimal]1300.205); FY25Revenue = ([decimal]2202.506)
    FY24Assets = ([decimal]2336.595); FY24Liabilities = ([decimal]205.846); FY24Liquidity = ([decimal]1840.809)
    FY25Assets = ([decimal]3239.173); FY25Liabilities = ([decimal]310.135); FY25Liquidity = ([decimal]2476.811)
    FY24EBIT = -([decimal]560.568); FY24IpoSBC = ([decimal]534.700); FY25EBIT = ([decimal]441.984); TtmEBIT = ([decimal]908.042)
}
# Indicative distressed transfer at P4. Available credit before failure is uncertain.
$distress = @{
    Period = 4; Cash = ([decimal]45); ARRemainingFraction = ([decimal]0.35); ARRecoveryRate = ([decimal]0.60)
    EquipmentRecovery = ([decimal]5); PlatformAndIP = ([decimal]150); DrawnDebt = ([decimal]0)
    TradeLeaseEmployee = ([decimal]210); CloudAndLegal = ([decimal]170); Administration = ([decimal]30)
}

function Get-DiscountDivisor([decimal]$rate, [int]$period) {
    $factor = ([decimal]1)
    for ($i = 0; $i -lt $period; $i++) {
        $factor *= (([decimal]1) + $rate)
    }
    return $factor
}

if ((Get-DiscountDivisor ([decimal]0.10) 2) -ne ([decimal]1.21) -or (([decimal]121) / (Get-DiscountDivisor ([decimal]0.10) 2)) -ne ([decimal]100)) {
    throw 'Known discount calculation failed.'
}
$r = $treasury + $erp
$taxRateFullyTaxed = $cashTax.US * ($cashTax.Federal + $cashTax.State) + (([decimal]1) - $cashTax.US) * $cashTax.Foreign
$sepWC = $sept.AR + $sept.Prepaids - $sept.AP - $sept.Accruals
$sepCash = $sept.Cash + $sept.Securities
$sepCapital = $sepWC + $ttmSepSales * $cashFloorRate + $sept.ProductiveAssets + $sept.ROU +
    $sept.Goodwill + $sept.OtherAssets - $sept.Leases - $sept.OtherLiabilities
$L = $sept.Debt / $sepCapital
$q4EBIT = $q4AdjEbitda - $q4Sbc - $q4SbcPayroll - $q4DA
# Allocate the balance of Q4 operating expense to G&A at the EBITDA bridge.
$q4OpsSplit[3] = ([decimal]100) * (([decimal]1) - $q4EBIT / $q4Sales) - $q4OpsSplit[0] - $q4OpsSplit[1] - $q4OpsSplit[2]
$q4Capex = $q4Sales * $q4CapexRate
$q4WC = $priorQ4WorkingCapital * $q4Sales / $priorQ4Sales
$stubNetIncome = ($q4EBIT + $q4Interest) * (([decimal]1) - $q4CashTaxRate) * $dateFractionOctNov
$stubWC = $q4WC * $dateFractionOctNov
$stubCapex = $q4Capex * $dateFractionOctNov
$stubDA = $q4DA * $dateFractionOctNov
$stubCashFlow = $stubNetIncome + $stubDA - $stubCapex - $stubWC
$novRollingSales = $ttmSepSales + ($q4Sales - $priorQ4Sales) * $dateFractionOctNov
$novMinimumCash = $novRollingSales * $cashFloorRate
$excess = $sepCash + $stubCashFlow - $novMinimumCash - $sepCash * $foreignCashHoldback
$opening = @{
    AR = $sept.AR + $stubWC; Prepaids = $sept.Prepaids; AP = $sept.AP; Accruals = $sept.Accruals
    WC = $sepWC + $stubWC; Cash = $novMinimumCash; Productive = $sept.ProductiveAssets + $stubCapex - $stubDA
    Debt = $sept.Debt
}
$otherFixedAssets = $sept.ROU + $sept.Goodwill + $sept.OtherAssets
$otherFixedLiabilities = $sept.Leases + $sept.OtherLiabilities
$openingEquity = $opening.WC + $opening.Cash + $opening.Productive + $otherFixedAssets - $otherFixedLiabilities - $opening.Debt
$decWeight26 = ([decimal]1) - $dateFractionOctNov
$q4Ads = $q4Sales - $q4License - $q4Direct

function Get-CurrentTax([decimal]$pretax, [hashtable]$pool, [decimal]$stateNolFraction) {
    if ($pretax -le ([decimal]0)) { return ([decimal]0) }

    $domestic = $pretax * $cashTax.US
    $deductFederal = [Math]::Min([decimal]$pool.FederalNOL, ($domestic * $cashTax.FederalNolFraction))
    $deductState = [Math]::Min([decimal]$pool.StateNOL, ($domestic * $stateNolFraction))
    $pool.FederalNOL -= $deductFederal
    $pool.StateNOL -= $deductState
    $federal = ($domestic - $deductFederal) * $cashTax.Federal
    $state = ($domestic - $deductState) * $cashTax.State
    $federalCredit = [Math]::Min([decimal]$pool.FederalCredits, ($federal * $cashTax.CreditLimit))
    $stateCredit = [Math]::Min([decimal]$pool.StateCredits, ($state * $cashTax.CreditLimit))
    $pool.FederalCredits -= $federalCredit
    $pool.StateCredits -= $stateCredit
    return ($federal - $federalCredit + $state - $stateCredit + ($pretax - $domestic) * $cashTax.Foreign)
}

function Invoke-GoingConcern([string]$id, [decimal]$rate, [decimal]$borrowingShare, [bool]$holdRatios) {
    $p = $profiles[$id]
    $openingTaxPool = $openingTax.Clone()
    $wc = $opening.WC
    $cash = $opening.Cash
    $productive = $opening.Productive
    $debt = $opening.Debt
    $equity = $openingEquity
    $adsFY = $nineMonths26Ads + $q4Ads
    $carryAds = $q4Ads * $decWeight26
    $carryLicense = $q4License * $decWeight26
    $carryDirect = $q4Direct * $decWeight26
    $previousSales = $novRollingSales
    $pvOperations = ([decimal]0)
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($i = 0; $i -lt 10; $i++) {
        $adsFY *= (([decimal]1) + $p.Volume[$i] / ([decimal]100)) * (([decimal]1) + $p.Yield[$i] / ([decimal]100))
        $janToNov = ([decimal]1) - $futureDecemberFraction
        $ads = $carryAds + $adsFY * $janToNov
        $license = $carryLicense + $p.License[$i] * $janToNov
        $direct = $carryDirect + $p.Direct[$i] * $janToNov
        $sales = $ads + $license + $direct
        $carryAds = $adsFY * $futureDecemberFraction
        $carryLicense = $p.License[$i] * $futureDecemberFraction
        $carryDirect = $p.Direct[$i] * $futureDecemberFraction

        $cor = $sales * $p.COR[$i] / ([decimal]100)
        $rd = $sales * $p.RD[$i] / ([decimal]100)
        $sm = $sales * $p.SM[$i] / ([decimal]100)
        $ga = $sales * $p.GA[$i] / ([decimal]100)
        $sbcMemo = $sales * $p.SBC[$i] / ([decimal]100)
        $capex = $sales * $p.Capex[$i] / ([decimal]100)
        if ($i -eq 0) {
            $decSales = $q4Sales * $decWeight26
            $firstSales = $sales - $decSales
            $cor = ($decSales * $q4OpsSplit[0] + $firstSales * $p.COR[$i]) / ([decimal]100)
            $rd = ($decSales * $q4OpsSplit[1] + $firstSales * $p.RD[$i]) / ([decimal]100)
            $sm = ($decSales * $q4OpsSplit[2] + $firstSales * $p.SM[$i]) / ([decimal]100)
            $ga = ($decSales * $q4OpsSplit[3] + $firstSales * $p.GA[$i]) / ([decimal]100)
            $sbcMemo = $q4Sbc * $decWeight26 + $firstSales * $p.SBC[$i] / ([decimal]100)
            $capex = $q4Capex * $decWeight26 + $firstSales * $p.Capex[$i] / ([decimal]100)
        }

        $other = $sales * $p.Other[$i] / ([decimal]100)
        $da = ($productive + ($capex + $other) / ([decimal]2)) * $depreciationRate
        if ($i -eq 0) {
            $decCapex = $q4Capex * $decWeight26
            $decDA = $q4DA * $decWeight26
            $janNet = $productive + $decCapex - $decDA
            $da = $decDA + ($janNet + ($capex - $decCapex + $other) / ([decimal]2)) * $depreciationRate * ([decimal]11) / ([decimal]12)
        }
        $newWC = $sales * $p.WC[$i] / ([decimal]100)
        if ($holdRatios -and $i -ge $p.PreFade) {
            $preFade = $rows[$p.PreFade - 1]
            $scale = $sales / $preFade.Sales
            $cor = $preFade.COR * $scale
            $rd = $preFade.RD * $scale
            $sm = $preFade.SM * $scale
            $ga = $preFade.GA * $scale
            $capex = $preFade.Capex * $scale
            $da = $preFade.DA * $scale
            $newWC = $preFade.WC * $scale
        }
        $newCash = $sales * $cashFloorRate
        $wcInvestment = $newWC - $wc + $newCash - $cash
        $netInvestment = $capex - $da + $wcInvestment + $other
        $newBorrowing = [Math]::Max(-$debt, ($borrowingShare * $netInvestment))
        $interest = $debt * $debtRate
        $ebit = $sales - $cor - $rd - $sm - $ga
        if ($i -eq 0) {
            $decPretax = $q4EBIT * $decWeight26 - $interest / ([decimal]12)
            $tax = (Get-CurrentTax $decPretax $openingTaxPool ([decimal]0)) +
                (Get-CurrentTax ($ebit - $interest - $decPretax) $openingTaxPool $cashTax.StateNolFraction)
        } else {
            $tax = Get-CurrentTax ($ebit - $interest) $openingTaxPool $cashTax.StateNolFraction
        }
        $net = $ebit - $interest - $tax
        $fcfe = $net - $netInvestment + $newBorrowing

        $newProductive = $productive + $capex + $other - $da
        $newAP = $sales * $payablesRate
        $newAccruals = $sales * $accrualRate
        $newPrepaids = $sales * $prepaidRate
        $newAR = $newWC + $newAP + $newAccruals - $newPrepaids
        $assets = $newCash + $newAR + $newPrepaids + $newProductive + $otherFixedAssets
        $opLiabilities = $newAP + $newAccruals + $otherFixedLiabilities
        $newDebt = $debt + $newBorrowing
        $newEquity = $equity + $net - $fcfe
        if ([Math]::Abs($assets - $opLiabilities - $newDebt - $newEquity) -gt ([decimal]0.000001) -or $newProductive -lt ([decimal]0)) {
            throw "Invalid operating balance sheet for $id in period $($i + 1)."
        }
        $pv = $fcfe / (Get-DiscountDivisor $rate ($i + 1))
        $pvOperations += $pv
        $rows.Add([pscustomobject][ordered]@{
            P = $i + 1; End = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            FYImpressionsGrowth = $p.Volume[$i]; FYEffectiveYieldGrowth = $p.Yield[$i]
            Ads = $ads; Licensing = $license; Direct = $direct; Sales = $sales
            Growth = $sales / $previousSales - ([decimal]1)
            COR = $cor; RD = $rd; SM = $sm; GA = $ga; SBC = $sbcMemo
            EBIT = $ebit; Margin = $ebit / $sales; Interest = $interest; Tax = $tax; Net = $net
            DA = $da; Capex = $capex; TradeWC = $newWC - $wc; CashIncrease = $newCash - $cash
            Other = $other; Borrow = $newBorrowing; FCFE = $fcfe; PV = $pv
            Cash = $newCash; AR = $newAR; Prepaids = $newPrepaids
            Productive = $newProductive; FixedOtherAssets = $otherFixedAssets
            AP = $newAP; Accruals = $newAccruals; FixedOtherLiabilities = $otherFixedLiabilities
            Debt = $newDebt; Assets = $assets; OpLiabilities = $opLiabilities; Equity = $newEquity
            NetInvestment = $netInvestment; WC = $newWC
            FedNOL = $openingTaxPool.FederalNOL; StateNOL = $openingTaxPool.StateNOL
            FedCredits = $openingTaxPool.FederalCredits; StateCredits = $openingTaxPool.StateCredits
        })
        $wc = $newWC
        $cash = $newCash
        $productive = $newProductive
        $debt = $newDebt
        $equity = $newEquity
        $previousSales = $sales
    }
    $last = $rows[9]
    $g = $p.G
    if ($rate -le $g -or [Math]::Abs($last.Growth - $g) -gt ([decimal]0.02)) {
        throw "Invalid terminal convergence for $id at $rate."
    }
    $return = $rate
    if ($p.R -gt ([decimal]0)) { $return = $p.R }

    $nextSales = $last.Sales * (([decimal]1) + $g)
    $nextEBIT = $nextSales * $last.Margin
    $nextNOPAT = $nextEBIT * (([decimal]1) - $taxRateFullyTaxed)
    $nextNet = ($nextEBIT - $debt * $debtRate) * (([decimal]1) - $taxRateFullyTaxed)
    $nextReinvestment = ($g / $return) * $nextNOPAT
    $ratioInvestment = ($last.Capex - $last.DA + $last.Other) * (([decimal]1) + $g) + ($last.WC + $last.Cash) * $g
    $nextBorrowing = $borrowingShare * $nextReinvestment
    $nextFCFE = $nextNet - $nextReinvestment + $nextBorrowing
    $terminal = $nextFCFE / ($rate - $g)
    $pvTerminal = $terminal / (Get-DiscountDivisor $rate 10)
    $equityValue = $pvOperations + $pvTerminal + $excess
    return [pscustomobject][ordered]@{
        ID = $id; Rows = $rows
        R = $return; g = $g; ReinvestmentFraction = $g / $return
        TerminalSales = $nextSales; TerminalEBIT = $nextEBIT; TerminalNOPAT = $nextNOPAT
        TerminalNI = $nextNet; TerminalInvestment = $nextReinvestment; TerminalRatioInvestment = $ratioInvestment
        TerminalFCFE = $nextFCFE; Terminal = $terminal; PVTerminal = $pvTerminal; PVOperations = $pvOperations
        UnflooredEquity = $equityValue; UnflooredPS = $equityValue / $shares
        ValuePS = [Math]::Max(([decimal]0), ($equityValue / $shares))
    }
}

function Get-DistressedRecovery([decimal]$rate) {
    $arb = $sept.AR * $distress.ARRemainingFraction * $distress.ARRecoveryRate
    $proceeds = $arb + $distress.Cash + $distress.EquipmentRecovery + $distress.PlatformAndIP
    $claims = $distress.TradeLeaseEmployee + $distress.CloudAndLegal + $distress.Administration + $distress.DrawnDebt
    $unfloored = ($proceeds - $claims) / (Get-DiscountDivisor $rate $distress.Period)
    return [pscustomobject]@{
        ARProceeds = $arb; Proceeds = $proceeds; Claims = $claims; Unfloored = $unfloored
        ValuePS = [Math]::Max(([decimal]0), ($unfloored / $shares)); UnflooredPS = $unfloored / $shares
    }
}

$fy24Capital = $history.FY24Assets - $history.FY24Liabilities - $history.FY24Liquidity + $history.FY24Revenue * $cashFloorRate
$fy25Capital = $history.FY25Assets - $history.FY25Liabilities - $history.FY25Liquidity + $history.FY25Revenue * $cashFloorRate
$fy25AverageCapital = ($fy24Capital + $fy25Capital) / ([decimal]2)
[pscustomobject][ordered]@{
    Treasury = $treasury; ERP = $erp; Rate = $r; Shares = $shares; BorrowingShare = $L
    SepInvestedCapital = $sepCapital; SepLiquidity = $sepCash; Q4EBIT = $q4EBIT; Q4WC = $q4WC
    Q4GAPct = $q4OpsSplit[3]; FY26Sales = $nineMonths26Sales + $q4Sales
    SepWC = $sepWC; StubNetIncome = $stubNetIncome; StubDA = $stubDA; StubCapex = $stubCapex
    StubWC = $stubWC; StubCashFlow = $stubCashFlow; DateLiquidity = $sepCash + $stubCashFlow
    ForeignHoldback = $sepCash * $foreignCashHoldback; DateMinCash = $novMinimumCash; Excess = $excess
    DateRollingSales = $novRollingSales; DateWC = $opening.WC; DateAR = $opening.AR; DateProductive = $opening.Productive
    DateOpAssets = $opening.Cash + $opening.AR + $opening.Prepaids + $opening.Productive + $otherFixedAssets
    DateOpLiabilities = $opening.AP + $opening.Accruals + $otherFixedLiabilities; DateOpEquity = $openingEquity
    FY24Capital = $fy24Capital; FY25Capital = $fy25Capital; FullyTaxedRate = $taxRateFullyTaxed
    FY24NormalizedClosingROIC = ($history.FY24EBIT + $history.FY24IpoSBC) * (([decimal]1) - $taxRateFullyTaxed) / $fy24Capital
    FY25AverageROIC = $history.FY25EBIT * (([decimal]1) - $taxRateFullyTaxed) / $fy25AverageCapital
    TTMClosingROIC = $history.TtmEBIT * (([decimal]1) - $taxRateFullyTaxed) / $sepCapital
} | Format-List

$summary = foreach ($id in $profiles.Keys) {
    $base = Invoke-GoingConcern $id $r $L $false
    $minus = Invoke-GoingConcern $id ($r - ([decimal]0.01)) $L $false
    $plus = Invoke-GoingConcern $id ($r + ([decimal]0.01)) $L $false
    $debtFree = Invoke-GoingConcern $id $r ([decimal]0) $false
    $held = Invoke-GoingConcern $id $r $L $true
    "OPERATING AND BALANCE-SHEET SCHEDULE $id"
    $base.Rows | ConvertTo-Csv -NoTypeInformation
    [pscustomobject][ordered]@{
        ID = $id; R = $base.R; g = $base.g; Reinvest = $base.ReinvestmentFraction
        P11Sales = $base.TerminalSales; P11EBIT = $base.TerminalEBIT; P11NOPAT = $base.TerminalNOPAT
        P11Net = $base.TerminalNI; P11Investment = $base.TerminalInvestment; P11RatioInvestment = $base.TerminalRatioInvestment
        P11FCFE = $base.TerminalFCFE; Terminal = $base.Terminal
        PVForecast = $base.PVOperations; PVTerminal = $base.PVTerminal
        Equity = $base.UnflooredEquity; UnflooredPS = $base.UnflooredPS; ValuePS = $base.ValuePS
        Minus100 = $minus.ValuePS; Plus100 = $plus.ValuePS; NoNewBorrowing = $debtFree.ValuePS; PreFade = $held.ValuePS
        PreFadeYear = $profiles[$id].PreFade; Weight = $probability[$id]; WeightedValuePS = $probability[$id] * $base.ValuePS
    }
}
$results = $summary | Where-Object { $_ -isnot [string] }
$summary | Where-Object { $_ -is [string] }
$results | Format-List
$waterfall = Get-DistressedRecovery $r
"D DISTRESSED RECOVERY"
$waterfall | Format-List
[pscustomobject][ordered]@{
    Minus100 = (Get-DistressedRecovery ($r - ([decimal]0.01))).ValuePS
    Plus100 = (Get-DistressedRecovery ($r + ([decimal]0.01))).ValuePS
    NoNewBorrowing = $waterfall.ValuePS
    PreFade = $waterfall.ValuePS
} | Format-List
$weightSum = ([decimal]0)
$weighted = $probability.D * $waterfall.ValuePS
foreach ($id in $probability.Keys) { $weightSum += $probability[$id] }
if ($weightSum -ne ([decimal]1)) { throw 'Outcome probabilities do not sum to one.' }
foreach ($row in $results) { $weighted += $row.WeightedValuePS }
"Probability-weighted value per share: $weighted"
