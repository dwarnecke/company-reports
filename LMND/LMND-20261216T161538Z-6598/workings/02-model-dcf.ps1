param([switch]$Screen, [switch]$Export, [string]$Assumption, [decimal]$Amount, [switch]$Initial)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Limit([decimal]$Value, [decimal]$Low, [decimal]$High) {
    if ($Value -lt $Low) { return $Low }
    if ($Value -gt $High) { return $High }
    return $Value
}

function Total($Values) {
    $result = 0d
    foreach ($value in $Values) { $result += [decimal]$value }
    return $result
}

function Get-Inputs($Changes, [bool]$UseInitial) {
    $inputs = @{}
    foreach ($name in $assumptions.Keys) { $inputs[$name] = $assumptions[$name].Base }
    if (!$UseInitial) { foreach ($name in $revisions.Keys) { $inputs[$name] = $revisions[$name] } }
    foreach ($name in $Changes.Keys) { $inputs[$name] = $Changes[$name] }
    return $inputs
}

function Get-Opening($Inputs) {
    $float = $filing.Claims + $filing.UEP + $filing.FundsHeld + $filing.DeferredCommission + $filing.CededPayable - $filing.PremiumReceivable - $filing.Recoverable - $filing.Prepaid - $filing.DAC
    $admin = $filing.AdminLiabilities - $filing.OtherAssets
    $excessSep = $filing.Cash + $filing.Investments - $filing.RestrictedCash - $filing.RestrictedInvestments - $filing.RegulatedLiquidity - $Inputs.MinimumCash
    $capitalSep = $filing.Debt + $filing.Equity - $excessSep
    $otherBuffer = $filing.Cash + $filing.Investments - $excessSep - $float - $admin - $filing.CarrierSurplus - $Inputs.MinimumCash
    $q4Net = $quarter4.AdjEbitda - $quarter4.SBC - $quarter4.DA - $quarter4.Interest + $quarter4.InvestmentIncome - $quarter4.Tax
    $q4Borrow = $quarter4.GrowthDraw - $quarter4.GrowthRepayment
    $q4Investment = $quarter4.Capex - $quarter4.DA + $quarter4.CarrierCapitalChange
    $excessDate = $excessSep + ($q4Net + $q4Borrow - $q4Investment) * $q4Elapsed
    $open = @{
        Float = $float + $quarter4.FloatChange * $q4Elapsed; Admin = $admin + $quarter4.AdminFundingChange * $q4Elapsed
        Carrier = $filing.CarrierSurplus + $otherBuffer + $quarter4.CarrierCapitalChange * $q4Elapsed
        Parent = $Inputs.MinimumCash; PPE = $filing.PPE + ($quarter4.Capex - $quarter4.DA) * $q4Elapsed
        Intangibles = $filing.Goodwill + $filing.Intangibles; Debt = $filing.Debt + $q4Borrow * $q4Elapsed
        UEP = $filing.UEP + 19d * $q4Elapsed; Excess = $excessDate; L = $filing.Debt / $capitalSep; LatestCapital = $capitalSep
        QuarterNet = $q4Net; QuarterBorrow = $q4Borrow; QuarterInvestment = $q4Investment; SepExcess = $excessSep
    }
    $open.Investments = $open.Float + $open.Admin + $open.Carrier + $open.Parent
    $open.Equity = $open.PPE + $open.Intangibles + $open.Investments - $open.Float - $open.Admin - $open.Debt
    $checkEquity = $filing.Equity + $q4Net * $q4Elapsed - $excessDate
    if ([decimal]::Round($open.Equity - $checkEquity, 8) -ne 0d) { throw 'Opening bridge does not balance' }
    return $open
}

function Get-Forecast($Id, $Inputs, [decimal]$Rate, [bool]$NoBorrow, [bool]$HoldRatios) {
    $case = $cases[$Id]
    if ($Id -eq 'D') {
        $distressOpening = Get-Opening $Inputs
        $factor = 1d
        for ($year = 1; $year -le $distress.Year; $year++) { $factor *= 1d + $Rate }
        $carrierResidual = Limit ($distress.CarrierRealizations - $distress.PolicyholderAndRunoffClaims) 0d 999999d
        $rawParent = $distress.ParentRealizations + $carrierResidual - $distressOpening.Debt - $distress.OtherSeniorParentClaims
        if ($Inputs.Recovery -gt 0d) { $rawParent = $Inputs.Recovery }
        $perShare = $Inputs.Recovery / $factor / $shares
        return [pscustomobject]@{ Id = $Id; Value = $perShare; Unfloored = $rawParent / $factor / $shares; ExplicitPV = $perShare * $shares; TerminalPV = 0d; Rows = @() }
    }

    if ($case.Volume.Count -ne 5) { throw "Missing product schedules for $Id" }
    foreach ($series in $case.Volume) { if ($series.Count -ne 10) { throw "Wrong product schedule length for $Id" } }

    $open = Get-Opening $Inputs
    $debtShare = $open.L
    if ($NoBorrow) { $debtShare = 0d }
    $g = $Inputs.Growth
    if ($g -ge $Rate) { throw 'Terminal growth must remain below the discount rate' }
    $units = @(); $price = @(); $ifp = @()
    for ($line = 0; $line -lt 5; $line++) {
        $units += $startingIfp[$line] / $initialPrice[$line]
        $price += $initialPrice[$line]
        $ifp += $startingIfp[$line]
    }
    $oldUEP = 767.2d
    $oldNetWritten = 1150d
    $oldMix = $initialAssistedMilesShare
    $oldGEP = $filing.GEP9M + $quarter4.GEP
    $priorPeriodRevenue = $filing.Revenue9M + $quarter4.Revenue
    $previous = $open
    $taxNol = $Inputs.NOL
    $fixedTech = 65d
    $fixedAdmin = 60d
    $costInflator = 1d
    $discountDivisor = 1d
    $explicitPV = 0d
    $rows = @()
    $freeze = $null
    $quarterScale = 4d * $p1Remainder
    $firstYearWeight = 1d - $p1Remainder
    $q4Ceded = ($quarter4.GEP + $quarter4.Fees + $quarter4.InvestmentIncome - $quarter4.Revenue) / (1d - $quarter4.CedingCommission)

    for ($year = 1; $year -le $case.Years; $year++) {
        $anchoredYear = [Math]::Min($year, 10)
        $fade = Limit (($year - 1d) / 9d) 0d 1d
        $longFade = Limit (($year - 10d) / 10d) 0d 1d
        $costInflator *= 1d + $g
        $newMix = $initialAssistedMilesShare + ($case.Mix - $initialAssistedMilesShare) * (Limit ($year / 10d) 0d 1d)
        $riskIfp = @(); $calendarGEPByLine = @(); $grossAdds = @(); $otherPremium = 0d; $calendarUEP = 0d; $calendarGrossLoss = 0d; $directMarketing = 0d
        for ($line = 0; $line -lt 5; $line++) {
            $growth = $case.Volume[$line][$anchoredYear - 1] * (1d - $longFade)
            if ($line -eq 1 -and $year -le 10) { $growth *= $Inputs.PetGrowth }
            if ($line -eq 2 -and $Id -in @('A','B') -and $year -le 10) { $growth *= $Inputs.AutoScale }
            $priorUnits = $units[$line]
            $units[$line] *= 1d + $growth
            $priceRate = ($baselinePrice[$line] * (1d - $fade)) + ($g * $fade)
            if ($line -ne 2) { $priceRate += $Inputs.InitialNonautoPrice * (1d - $fade) }
            if ($Id -eq 'C' -and $line -eq 0 -and $year -ge 2 -and $year -le 5) { $priceRate -= .035d }
            if ($line -eq 2 -and $year -eq 2) { $priceRate = -.020d }
            if ($line -eq 2 -and $year -eq 3) { $priceRate += .018d }
            if ($line -eq 2 -and $Id -eq 'E' -and $year -ge 6) { $priceRate -= .028d }

            $price[$line] *= 1d + $priceRate
            $annualPrice = $price[$line]
            if ($line -eq 2) {
                $baseCharge = $annualPrice * $autoFixedShare
                $humanMileRate = $annualPrice * (1d - $autoFixedShare) / $autoMileage
                $modeAdjusted = $baseCharge + $autoMileage * $humanMileRate * (1d - $Inputs.AssistedDiscount * $newMix)
                $annualPrice = $modeAdjusted / (1d - (1d - $autoFixedShare) * $Inputs.AssistedDiscount * $initialAssistedMilesShare)
            }
            $endIfp = $units[$line] * $annualPrice
            $earned = ($ifp[$line] + $endIfp) / 2d
            $ifp[$line] = $endIfp
            $riskIfp += $endIfp * (1d - $placed[$line])
            $calendarGEPByLine += $earned * (1d - $placed[$line])
            $calendarUEP += $riskIfp[$line] * $uepRate[$line]
            $otherPremium += $earned * $placed[$line]

            $attritional = $initialLoss[$line] - .009d * $fade + ($case.LossShift[$line] + $Inputs.Loss) * $fade
            if ($Id -eq 'C' -and $year -in @(2,3,4) -and $line -eq 0) { $attritional += .105d }
            if ($Id -eq 'C' -and $year -eq 5 -and $line -eq 0) { $attritional += .050d }
            if ($Id -eq 'E' -and $line -eq 2 -and $year -in @(5,6,7)) { $attritional += .022d }
            $calendarGrossLoss += $calendarGEPByLine[$line] * $attritional

            $lapse = $churn[$line] + ($Inputs.Lapse - .020d) * $fade
            if ($Id -eq 'B' -and $line -eq 2) { $lapse -= .028d * $fade }
            if ($Id -eq 'C' -and $line -eq 0 -and $year -in @(2,3)) { $lapse += .09d }
            $newUnits = Limit ($units[$line] - $priorUnits * (1d - $lapse)) 0d $units[$line]
            $grossAdds += $newUnits
            $channelCost = 1d + ($Inputs.Acquisition * $case.Marketing - 1d) * (Limit ($year / 5d) 0d 1d)
            $directMarketing += $newUnits * $acquisitionCost[$line] * $costInflator * $channelCost
        }

        $calendarGEP = Total $calendarGEPByLine
        $calendarGWP = $calendarGEP + $calendarUEP - $oldUEP
        $oldUEP = $calendarUEP
        $cession = .195d + ($case.Cede + $Inputs.Cession - .195d) * (Limit ($year / 5d) 0d 1d)
        if ($Id -eq 'C' -and $year -in @(2,3,4)) { $cession += .065d }
        $catRate = .036d + ($Inputs.Catastrophe - .036d) * $fade
        if ($Id -eq 'C' -and $year -in @(2,3,4)) { $catRate += .022d }
        $laeRate = .055d + ($Inputs.LAE - .055d) * $fade
        $grossLoss = $calendarGrossLoss + $calendarGEP * ($catRate + $laeRate)
        $ceded = $calendarGEP * $cession
        $recoveries = $grossLoss * $cession
        $writtenNet = $calendarGWP * (1d - $cession)
        $geP = $calendarGEP
        $gwp = $calendarGWP
        $byLine = $calendarGEPByLine
        $cedingCommissions = .25d * $ceded
        $fees = $calendarGEP * .026d + $otherPremium * .20d

        # The first earnings period includes 15 days of the guided December quarter.
        if ($year -eq 1) {
            $geP = $calendarGEP * $firstYearWeight + $quarter4.GEP * $quarterScale
            $gwp = $calendarGWP * $firstYearWeight + 422.5d * $quarterScale
            $byLine = @()
            for ($line = 0; $line -lt 5; $line++) { $byLine += $calendarGEPByLine[$line] * $geP / $calendarGEP }
            $grossLoss = $grossLoss * $firstYearWeight + $quarter4.GEP * $quarter4.GrossLossRatio * $quarterScale
            $recoveries = $recoveries * $firstYearWeight + $q4Ceded * $quarter4.GrossLossRatio * $quarterScale
            $ceded = $ceded * $firstYearWeight + $q4Ceded * $quarterScale
            $cedingCommissions = $ceded * $quarter4.CedingCommission
            $fees = $fees * $firstYearWeight + $quarter4.Fees * $quarterScale
            $directMarketing = $directMarketing * $firstYearWeight + 66d * $quarterScale
        }
        $netLoss = $grossLoss - $recoveries

        # Exposure-based operating assets and liabilities. Exposures and reserves bring matching float assets.
        $lateCalendarWeight = $p1Remainder
        $capitalWritten = $writtenNet * (1d - $lateCalendarWeight) + $oldNetWritten * $lateCalendarWeight
        $oldNetWritten = $writtenNet
        $premiumReceivable = $gwp * (.381d - .022d * $fade)
        $unearnedPremium = $calendarUEP - ($calendarGWP - $calendarGEP) * $lateCalendarWeight
        $claimReserve = $netLoss * (.475d + .56d * ($byLine[2] / $geP))
        $recoverable = .77d * $recoveries
        $prepaidReinsurance = .82d * $unearnedPremium * $cession
        $dac = $gwp * (.0125d + .0015d * $fade)
        $fundsHeld = .85d * $unearnedPremium * $cession
        $deferredCeding = .25d * $prepaidReinsurance
        $cededPayable = .15d * $ceded
        $float = $claimReserve + $unearnedPremium + $fundsHeld + $deferredCeding + $cededPayable - $premiumReceivable - $recoverable - $prepaidReinsurance - $dac
        $adminAssets = .030d * $geP
        $adminFunding = (.064d - .012d * $fade) * $geP
        $adminLiabilities = $adminAssets + $adminFunding
        $capitalRatio = .325d + ($case.Capital + $Inputs.Capital - .325d) * (Limit ($year / 6d) 0d 1d)
        $carrier = $capitalWritten * $capitalRatio
        $parent = $previous.Parent * (1d + $g)
        $capex = $geP * (.0125d + ($Inputs.Capex - .0125d) * $fade)
        $da = $previous.PPE * .39d
        if ($year -eq 1) { $da = $da * $firstYearWeight + $quarter4.DA * $quarterScale }

        if ($HoldRatios -and $null -ne $freeze) {
            $premiumReceivable = $freeze.PremiumRec * $geP; $unearnedPremium = $freeze.UEP * $geP
            $claimReserve = $freeze.Claims * $geP; $recoverable = $freeze.Recoverable * $geP
            $prepaidReinsurance = $freeze.Prepaid * $geP; $dac = $freeze.DAC * $geP
            $fundsHeld = $freeze.FundsHeld * $geP; $deferredCeding = $freeze.DefCeding * $geP; $cededPayable = $freeze.CededPayable * $geP
            $float = $freeze.Float * $geP; $adminAssets = $freeze.AdminAssets * $geP
            $adminFunding = $freeze.Admin * $geP; $adminLiabilities = $adminAssets + $adminFunding
            $capex = $freeze.Capex * $geP; $da = $freeze.DA * $geP
        }
        $ppe = $previous.PPE + $capex - $da
        if ($ppe -lt 0d) { throw "Negative plant balance $Id period $year" }
        $investments = $float + $adminFunding + $carrier + $parent
        $wcInvestment = $previous.Float + $previous.Admin - $float - $adminFunding
        $otherInvestment = $investments - $previous.Investments
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment

        $borrow = Limit ($debtShare * $netInvestment) (-$previous.Debt) 999999d
        if ($year -le 2) { $borrow = Limit $borrow (-$previous.Debt) $newDebtLimits[$year - 1] }
        $debt = $previous.Debt + $borrow
        $debtRate = $Inputs.DebtRate + $case.Spread
        if ($year -eq 1) { $debtRate = .14d + $case.Spread * .5d }
        if ($year -eq 2) { $debtRate = .115d + $case.Spread * .8d }
        if ($year -eq 3) { $debtRate = .10d + $case.Spread }
        $interest = $previous.Debt * $debtRate

        $investmentIncome = ($previous.Investments + $investments) / 2d * $Inputs.Yield
        if ($year -eq 1) {
            $quarterOperatingYield = $quarter4.InvestmentIncome - $open.Excess * $Inputs.Yield / 4d
            $investmentIncome = $investmentIncome * $firstYearWeight + $quarterOperatingYield * $quarterScale
        }
        $revenue = $geP - $ceded + $cedingCommissions + $fees + $investmentIncome
        $insuranceExpense = $geP * (.105d + ($Inputs.OperatingExpense - .105d) * $fade) - .12d * $ceded
        $marketing = $directMarketing + $geP * (.047d - .014d * $fade)
        $premiumGrowth = $calendarGEP / $oldGEP - 1d
        $oldGEP = $calendarGEP
        $fixedGrowth = Limit ($g + .22d * ($premiumGrowth - $g)) 0d .13d
        $fixedTech *= 1d + $fixedGrowth
        $fixedAdmin *= 1d + $fixedGrowth
        $overheadMultiplier = 1d + ($Inputs.Overhead - 1d) * $fade
        $tech = ($fixedTech + .020d * $geP) * $overheadMultiplier
        $admin = ($fixedAdmin + .024d * $geP) * $overheadMultiplier
        $sbcRatio = .052d + ($Inputs.StockComp + $case.SBC - .052d) * (Limit (($year - 1d) / 7d) 0d 1d)
        $sbc = $sbcRatio * $geP
        if ($year -eq 1) { $sbc = $sbc * $firstYearWeight + $quarter4.SBC * $quarterScale }
        $operating = $revenue - $netLoss - $insuranceExpense - $marketing - $tech - $admin - $sbc - $da
        $marginOverride = 0d
        if ($HoldRatios -and $null -ne $freeze) {
            $marginOverride = $revenue * $freeze.Margin - $operating
            $operating += $marginOverride
        }
        $pretax = $operating - $interest
        $positive = Limit $pretax 0d 999999d
        $federalProfit = .90d * $positive
        $nolUsed = Limit (.80d * $federalProfit) 0d $taxNol
        $newNol = .75d * (Limit (-$pretax) 0d 999999d)
        $taxNol += $newNol - $nolUsed
        # Local cash taxes remain in initial loss periods. Positive income pays statutory-blended rates.
        $taxFloor = 3d * $costInflator
        $tax = Limit ($positive * $Inputs.Taxes - .21d * $nolUsed) $taxFloor 999999d
        $net = $pretax - $tax
        $ocf = $net - $netInvestment + $borrow
        $discountDivisor *= 1d + $Rate
        $present = $ocf / $discountDivisor
        $explicitPV += $present

        $operatingAssets = $investments + $premiumReceivable + $recoverable + $prepaidReinsurance + $dac + $adminAssets + $ppe + $open.Intangibles
        $operatingLiabilities = $claimReserve + $unearnedPremium + $fundsHeld + $deferredCeding + $cededPayable + $adminLiabilities
        $equity = $previous.Equity + $net - $ocf
        $netCapital = $operatingAssets - $operatingLiabilities
        if ([decimal]::Round($operatingAssets - $operatingLiabilities - $debt - $equity, 7) -ne 0d) { throw "Balance failure $Id period $year" }
        if ([decimal]::Round($netCapital - $previous.Debt - $previous.Equity - $netInvestment, 7) -ne 0d) { throw "Investment reconciliation failure $Id period $year" }

        $row = [pscustomobject][ordered]@{
            ID = $Id; P = $year; Date = $valuationDate.AddYears($year).ToString('yyyy-MM-dd'); IFP = (Total $ifp); HomeGEP = $byLine[0]; PetGEP = $byLine[1]; AutoGEP = $byLine[2]; EuropeGEP = $byLine[3]; OtherGEP = $byLine[4]
            HomeUnits = $units[0]; PetUnits = $units[1]; AutoUnits = $units[2]; EuropeUnits = $units[3]; OtherUnits = $units[4]; GrossAdds = (Total $grossAdds)
            GWP = $gwp; GEP = $geP; Ceded = $ceded; CedingCommission = $cedingCommissions; Fees = $fees; YieldIncome = $investmentIncome; Revenue = $revenue; Growth = $revenue / $priorPeriodRevenue - 1d
            GrossLoss = $grossLoss; Recovery = $recoveries; LossLAE = $netLoss; OtherInsurance = $insuranceExpense; Marketing = $marketing; Technology = $tech; GAndA = $admin; SBC = $sbc; DA = $da; MarginOverride = $marginOverride
            Operating = $operating; Margin = $operating / $revenue; Interest = $interest; Pretax = $pretax; Tax = $tax; NOLUsed = $nolUsed; NOLEnd = $taxNol; NetIncome = $net
            Capex = $capex; WCInvestment = $wcInvestment; OtherInvestment = $otherInvestment; NetInvestment = $netInvestment; Borrowing = $borrow; OwnerCF = $ocf; PV = $present
            InvestedAssets = $investments; PremiumRec = $premiumReceivable; Recoverable = $recoverable; Prepaid = $prepaidReinsurance; DAC = $dac; AdminAssets = $adminAssets; PPE = $ppe; Intangibles = $open.Intangibles
            Claims = $claimReserve; UEP = $unearnedPremium; FundsHeld = $fundsHeld; DefCeding = $deferredCeding; CededPayable = $cededPayable; AdminLiabilities = $adminLiabilities; InsuranceFloat = $float; AdminFunding = $adminFunding
            CarrierCapital = $carrier; ParentMinimum = $parent; Debt = $debt; Equity = $equity; Assets = $operatingAssets; OperatingLiabilities = $operatingLiabilities; InvestedCapital = $netCapital; DebtRate = $debtRate
            MarketAutoIndex = if ($year -eq 1) { 100d } elseif ($year -eq 2) { 98d } elseif ($year -eq 3) { 100d } elseif ($year -eq 4) { 103d }
        }
        $rows += $row
        if ($year -eq $case.Freeze) {
            $freeze = @{ Float = $float / $geP; Admin = $adminFunding / $geP; Capex = $capex / $geP; DA = $da / $geP; Margin = $operating / $revenue }
            foreach ($key in @('PremiumRec','UEP','Claims','Recoverable','Prepaid','DAC','FundsHeld','DefCeding','CededPayable','AdminAssets')) { $freeze[$key] = $row.$key / $geP }
        }
        $previous = @{ Float = $float; Admin = $adminFunding; InvestedCapital = $netCapital; Investments = $investments; Parent = $parent; PPE = $ppe; Debt = $debt; Equity = $equity }
        $priorPeriodRevenue = $revenue
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * (1d + $g)
    $terminalOp = $terminalRevenue * $last.Margin
    $terminalInterest = $last.Debt * $last.DebtRate
    $nopat = $terminalOp * (1d - $Inputs.Taxes)
    $terminalNet = ($terminalOp - $terminalInterest) * (1d - $Inputs.Taxes)
    $terminalInvestment = $g / $Rate * $nopat
    $terminalBorrow = $debtShare * $terminalInvestment
    $terminalOCF = $terminalNet - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOCF / ($Rate - $g)
    $terminalPV = $terminalValue / $discountDivisor
    $unfloored = ($explicitPV + $terminalPV + $open.Excess) / $shares
    $value = Limit $unfloored 0d 999999d
    return [pscustomobject]@{
        Id = $Id; Rows = $rows; Value = $value; Unfloored = $unfloored; ExplicitPV = $explicitPV; TerminalPV = $terminalPV; TerminalValue = $terminalValue
        Excess = $open.Excess; TerminalRevenue = $terminalRevenue; TerminalNOPAT = $nopat; TerminalInterest = $terminalInterest; TerminalNet = $terminalNet
        TerminalInvestment = $terminalInvestment; TerminalBorrow = $terminalBorrow; TerminalOCF = $terminalOCF; R = $Rate; ReinvestShare = $g / $Rate
    }
}

function Get-Set($Inputs, [decimal]$Rate, [bool]$NoBorrow = $false, [bool]$HoldRatios = $false) {
    $values = @{}
    $weighted = 0d
    foreach ($id in $cases.Keys) {
        $result = Get-Forecast $id $Inputs $Rate $NoBorrow $HoldRatios
        $values[$id] = $result
        $weighted += $result.Value * $cases[$id].Prob
    }
    return [pscustomobject]@{ Cases = $values; Weighted = $weighted }
}

$decimalCheck = 100d / ((1d + .10d) * (1d + .10d))
if ($decimalCheck -isnot [decimal] -or [decimal]::Round($decimalCheck * 1.21d, 8) -ne 100d) { throw 'Decimal discount check failed' }
if ((Total @($cases.Values | ForEach-Object { $_.Prob })) -ne 1d) { throw 'Probabilities must sum to one' }
$overrides = @{}
if ($Assumption) {
    if (!$assumptions.Contains($Assumption)) { throw "Unknown assumption: $Assumption" }
    $overrides[$Assumption] = $Amount
}
$parameters = Get-Inputs $overrides $Initial.IsPresent
$base = Get-Set $parameters $discountRate
$opening = Get-Opening $parameters
$historyRoic = $filing.FY25Op / (($filing.FY25Debt + $filing.FY25Equity + $filing.FY24Debt + $filing.FY24Equity) / 2d)
'r={0:P2}; g={1:P2}; L={2:P6}; latest invested capital={3:F2}; Sep excess={4:F2}; Dec excess={5:F2}; Dec debt={6:F2}; FY25 ROIC={7:P2}; shares={8}; weighted={9:F4}' -f $discountRate,$parameters.Growth,$opening.L,$opening.LatestCapital,$opening.SepExcess,$opening.Excess,$opening.Debt,$historyRoic,$shares,$base.Weighted

if ($Screen) {
    $ranking = foreach ($key in $assumptions.Keys) {
        $definition = $assumptions[$key]
        $lowInput = $parameters.Clone(); $lowInput[$key] = $definition.Low
        $highInput = $parameters.Clone(); $highInput[$key] = $definition.High
        $low = (Get-Set $lowInput $discountRate).Weighted
        $high = (Get-Set $highInput $discountRate).Weighted
        $swing = $high - $low
        if ($swing -lt 0d) { $swing = -$swing }
        [pscustomobject]@{ Input = $key; Value = $parameters[$key]; Low = $definition.Low; High = $definition.High; WeightedLow = $low; WeightedHigh = $high; Swing = $swing }
    }
    $ranking = @($ranking | Sort-Object Swing -Descending)
    $ranking | Format-Table -AutoSize
    if ($Export) { $ranking | Export-Csv -LiteralPath (Join-Path $PSScriptRoot $(if ($Initial) { '02-model-screen-initial.csv' } else { '02-model-screen-final.csv' })) -NoTypeInformation }
}

$down = Get-Set $parameters ($discountRate - .01d)
$up = Get-Set $parameters ($discountRate + .01d)
$noDebt = Get-Set $parameters $discountRate $true
$hold = Get-Set $parameters $discountRate $false $true
$summary = foreach ($id in $cases.Keys) {
    $item = $base.Cases[$id]
    [pscustomobject][ordered]@{
        ID = $id; Name = $cases[$id].Name; Probability = $cases[$id].Prob; Value = $item.Value; Unfloored = $item.Unfloored
        Minus100 = $down.Cases[$id].Value; Plus100 = $up.Cases[$id].Value; NoBorrow = $noDebt.Cases[$id].Value; PreFade = $hold.Cases[$id].Value
        PVYears = $item.ExplicitPV; PVTerminal = $item.TerminalPV; Excess = $item.Excess; TerminalRevenue = $item.TerminalRevenue
        TerminalNOPAT = $item.TerminalNOPAT; TerminalNI = $item.TerminalNet; TerminalInterest = $item.TerminalInterest; TerminalInvestment = $item.TerminalInvestment
        TerminalBorrow = $item.TerminalBorrow; TerminalOCF = $item.TerminalOCF; TerminalValue = $item.TerminalValue; R = $item.R; ReinvestShare = $item.ReinvestShare
    }
}
$summary | Select-Object ID,Probability,Value,Unfloored,Minus100,Plus100,NoBorrow,PreFade | Format-Table -AutoSize
foreach ($id in @('A','B','C','E')) {
    $item = $base.Cases[$id]
    $last = $item.Rows[-1]
    '{0}: rev1 {1:F1}; rev5 {2:F1}; rev10 {3:F1}; final growth {4:P2}; final margin {5:P2}; final year {6}; final net inv {7:F1}' -f $id,$item.Rows[0].Revenue,$item.Rows[4].Revenue,$item.Rows[9].Revenue,$last.Growth,$last.Margin,$last.P,$last.NetInvestment
    if ($Export) { $item.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv") -NoTypeInformation }
}
if ($Export) { $summary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation }
