param([switch]$Export)

$ErrorActionPreference = 'Stop'
# Reuse the stated exogenous inputs only. No model functions or forecast schedules are imported.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$published = [ordered]@{ A = 30.55d; B = 145.77d; C = 4.41d; D = 0d; E = 7.66d }
$estimate = @{}
foreach ($entry in $assumptions.GetEnumerator()) { $estimate[$entry.Key] = $entry.Value.Base }
foreach ($entry in $revisions.GetEnumerator()) { $estimate[$entry.Key] = $entry.Value }
$filed = @{ NineMonthNetWritten = 960d; UnpaidCeded = 98.7d; RenewedCession = .18d; NetUnpaid = 222.5d; PriorFiscalLoss = 347d; PriorYtdLoss = 252.5d; LatestYtdLoss = 474.7d }
$fourthWritten = 422.5d
$q4Fraction = 15d / 92d
$q4ClosingUEP = $filing.UEP + $fourthWritten - $quarter4.GEP
$q4EarnedCeded = ($quarter4.GEP + $quarter4.Fees + $quarter4.InvestmentIncome - $quarter4.Revenue) / (1d - $quarter4.CedingCommission)
$q4NormalizedNI = $quarter4.AdjEbitda + $quarter4.InvestmentIncome - $quarter4.DA - $quarter4.SBC - $quarter4.Interest - $quarter4.Tax

function Clamp([decimal]$Value, [decimal]$Min, [decimal]$Max) {
    return [math]::Max($Min,[math]::Min($Max,$Value))
}

function Sum-Decimal($Series) {
    $total = 0d
    foreach ($entry in $Series) { $total += [decimal]$entry }
    return $total
}

function Confirm-Close([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt .00000005d) { throw "$Label differs: $Actual versus $Expected" }
}

function Blend-Period([decimal]$Current,[decimal]$Previous,[decimal]$CurrentWeight,[decimal]$PreviousWeight) {
    return $Current * $CurrentWeight + $Previous * $PreviousWeight
}

function New-Calendar($CaseId) {
    $case = $cases[$CaseId]
    $annual = [System.Collections.Generic.List[object]]::new()
    $quarterGrossLoss = $quarter4.GEP * $quarter4.GrossLossRatio
    $quarterOther = $quarter4.GEP * .105d - .12d * $q4EarnedCeded
    $quarterMarketing = 66d + .047d * $quarter4.GEP
    $quarterOverhead = $quarter4.Revenue - $quarter4.InvestmentIncome - ($quarterGrossLoss - $q4EarnedCeded * $quarter4.GrossLossRatio) - $quarterOther - $quarterMarketing - $quarter4.AdjEbitda
    $annual.Add(@{
        GEP = $quarter4.GEP; Written = $fourthWritten; UEP = $q4ClosingUEP
        NetLoss = $quarterGrossLoss - $q4EarnedCeded * $quarter4.GrossLossRatio
        CededLoss = $q4EarnedCeded * $quarter4.GrossLossRatio; CededEarned = $q4EarnedCeded
        CedingIncome = $q4EarnedCeded * $quarter4.CedingCommission; FeeIncome = $quarter4.Fees
        Direct = 66d; Marketing = $quarterMarketing; Other = $quarterOther; Overhead = $quarterOverhead
        Stock = $quarter4.SBC; Capex = $quarter4.Capex
    })
    $counts = for ($product=0; $product -lt 5; $product++) { $startingIfp[$product] / $initialPrice[$product] }
    $prices = $initialPrice.Clone()
    $priorPremium = $startingIfp.Clone()
    $priorGEP = $filing.GEP9M + $quarter4.GEP
    $priorUEP = $q4ClosingUEP
    $fixed = 125d
    $expenseIndex = 1d
    $g = $estimate.Growth
    for ($p=1; $p -le $case.Years; $p++) {
        $step = [Math]::Min(10,$p) - 1
        $phase = Clamp (($p - 1d) / 9d) 0d 1d
        $postTen = 1d - (Clamp (($p - 10d) / 10d) 0d 1d)
        $expenseIndex *= 1d + $g
        $riskEarned = @()
        $grossPure = 0d; $writtenDeferred = 0d; $placement = 0d; $directCost = 0d
        for ($product=0; $product -lt 5; $product++) {
            $quantityRate = $case.Volume[$product][$step] * $postTen
            if ($p -le 10 -and $product -eq 1) { $quantityRate *= $estimate.PetGrowth }
            if ($p -le 10 -and $product -eq 2 -and $CaseId -in @('A','B')) { $quantityRate *= $estimate.AutoScale }
            $oldCount = $counts[$product]
            $counts[$product] = $oldCount * (1d + $quantityRate)
            $priceChange = $baselinePrice[$product] * (1d - $phase) + $g * $phase
            if ($product -ne 2) { $priceChange += $estimate.InitialNonautoPrice * (1d - $phase) }
            if ($CaseId -eq 'C' -and $product -eq 0 -and $p -ge 2 -and $p -le 5) { $priceChange -= .035d }
            if ($product -eq 2) {
                if ($p -eq 2) { $priceChange = -.02d }
                if ($p -eq 3) { $priceChange += .018d }
                if ($CaseId -eq 'E' -and $p -ge 6) { $priceChange -= .028d }
            }
            $prices[$product] *= 1d + $priceChange
            $newPremium = $counts[$product] * $prices[$product]
            if ($product -eq 2) {
                $mixAtYearEnd = $initialAssistedMilesShare + ($case.Mix - $initialAssistedMilesShare) * (Clamp ($p / 10d) 0d 1d)
                $variableDiscount = (1d - $autoFixedShare) * $estimate.AssistedDiscount
                $newPremium *= (1d - $variableDiscount * $mixAtYearEnd) / (1d - $variableDiscount * $initialAssistedMilesShare)
            }
            $midpoint = ($priorPremium[$product] + $newPremium) / 2d
            $priorPremium[$product] = $newPremium
            $riskEarned += $midpoint * (1d - $placed[$product])
            $writtenDeferred += $newPremium * (1d - $placed[$product]) * $uepRate[$product]
            $placement += $midpoint * $placed[$product]
            $pure = $initialLoss[$product] + ($case.LossShift[$product] + $estimate.Loss - .009d) * $phase
            if ($CaseId -eq 'C' -and $product -eq 0) {
                if ($p -in @(2,3,4)) { $pure += .105d }
                if ($p -eq 5) { $pure += .050d }
            }
            if ($CaseId -eq 'E' -and $product -eq 2 -and $p -in @(5,6,7)) { $pure += .022d }
            $grossPure += $riskEarned[$product] * $pure
            $lapseRate = $churn[$product] + ($estimate.Lapse - .02d) * $phase
            if ($CaseId -eq 'B' -and $product -eq 2) { $lapseRate -= .028d * $phase }
            if ($CaseId -eq 'C' -and $product -eq 0 -and $p -in @(2,3)) { $lapseRate += .09d }
            $quantityBought = Clamp ($counts[$product] - $oldCount * (1d - $lapseRate)) 0d $counts[$product]
            $grossAddFactor = 1d + ($estimate.Acquisition * $case.Marketing - 1d) * (Clamp ($p / 5d) 0d 1d)
            $directCost += $quantityBought * $acquisitionCost[$product] * $expenseIndex * $grossAddFactor
        }
        $gross = Sum-Decimal $riskEarned
        $cededRate = .195d + ($case.Cede + $estimate.Cession - .195d) * (Clamp ($p / 5d) 0d 1d)
        $catRate = .036d + ($estimate.Catastrophe - .036d) * $phase
        if ($CaseId -eq 'C' -and $p -in @(2,3,4)) { $cededRate += .065d; $catRate += .022d }
        $losses = $grossPure + $gross * ($catRate + .055d + ($estimate.LAE - .055d) * $phase)
        $cededEarned = $cededRate * $gross
        $fixed *= 1d + (Clamp ($g + .22d * ($gross / $priorGEP - 1d - $g)) 0d .13d)
        $priorGEP = $gross
        $annual.Add(@{
            GEP = $gross; Product = $riskEarned; UEP = $writtenDeferred; Written = $gross + $writtenDeferred - $priorUEP
            CedeRate = $cededRate; NetLoss = $losses * (1d - $cededRate); CededLoss = $losses * $cededRate
            CededEarned = $cededEarned; CedingIncome = .25d * $cededEarned; FeeIncome = .026d * $gross + .20d * $placement
            Direct = $directCost; Marketing = $directCost + $gross * (.047d - .014d * $phase)
            Other = $gross * (.105d + ($estimate.OperatingExpense - .105d) * $phase) - .12d * $cededEarned
            Overhead = ($fixed + .044d * $gross) * (1d + ($estimate.Overhead - 1d) * $phase)
            Stock = $gross * (.052d + ($estimate.StockComp + $case.SBC - .052d) * (Clamp (($p - 1d) / 7d) 0d 1d))
            Capex = $gross * (.0125d + ($estimate.Capex - .0125d) * $phase)
        })
        $priorUEP = $writtenDeferred
    }
    return ,$annual
}

function Get-Opening {
    $opCash = $filing.Cash + $filing.Investments
    $netFloat = ($filing.Claims + $filing.UEP + $filing.FundsHeld + $filing.DeferredCommission + $filing.CededPayable) - ($filing.PremiumReceivable + $filing.Recoverable + $filing.Prepaid + $filing.DAC)
    $netAdmin = $filing.AdminLiabilities - $filing.OtherAssets
    $sepExcess = $opCash - $filing.RestrictedCash - $filing.RestrictedInvestments - $filing.RegulatedLiquidity - $estimate.MinimumCash
    $q4NetBorrow = $quarter4.GrowthDraw - $quarter4.GrowthRepayment
    $q4CapexNet = $quarter4.Capex - $quarter4.DA
    $excess = $sepExcess + $q4Elapsed * ($q4NormalizedNI + $q4NetBorrow - $q4CapexNet - $quarter4.CarrierCapitalChange)
    $float = $netFloat + $q4Elapsed * $quarter4.FloatChange
    $admin = $netAdmin + $q4Elapsed * $quarter4.AdminFundingChange
    $invested = $opCash - $sepExcess + $q4Elapsed * ($quarter4.FloatChange + $quarter4.AdminFundingChange + $quarter4.CarrierCapitalChange)
    $ppe = $filing.PPE + $q4Elapsed * $q4CapexNet
    $intang = $filing.Goodwill + $filing.Intangibles
    $debt = $filing.Debt + $q4Elapsed * $q4NetBorrow
    $equity = $filing.Equity + $q4Elapsed * $q4NormalizedNI - $excess
    Confirm-Close ($invested + $ppe + $intang - $float - $admin) ($debt + $equity) 'Opening invested capital'
    return @{ Float = $float; Admin = $admin; Invested = $invested; PPE = $ppe; Intang = $intang; Debt = $debt; Equity = $equity; Excess = $excess; Minimum = $estimate.MinimumCash; L = $filing.Debt / ($filing.Debt + $filing.Equity - $sepExcess) }
}

function Rebuild($Id,[int]$Stage,[decimal]$Rate,[string]$Sensitivity) {
    $case = $cases[$Id]
    $opening = Get-Opening
    if ($Id -eq 'D') {
        $netEstate = $distress.ParentRealizations + [math]::Max(0d,$distress.CarrierRealizations - $distress.PolicyholderAndRunoffClaims) - $opening.Debt - $distress.OtherSeniorParentClaims
        $factor = 1d
        for ($p=1; $p -le $distress.Year; $p++) { $factor *= 1d + $Rate }
        return @{ Value = [math]::Max(0d,$netEstate) / $factor / $shares; Raw = $netEstate / $factor / $shares; Rows = @() }
    }
    $annual = New-Calendar $Id
    $g = $estimate.Growth
    $prev = $opening
    $priorUEP = $filing.UEP + $q4Elapsed * ($fourthWritten - $quarter4.GEP)
    $legacyUEP = 767.2d
    $legacyNetWritten = 1150d
    $priorRevenue = $filing.Revenue9M + $quarter4.Revenue
    $taxLoss = $estimate.NOL
    $inflation = 1d
    $factor = 1d
    $discounted = 0d
    $freezeRow = $null
    $output = [System.Collections.Generic.List[object]]::new()
    for ($p=1; $p -le $case.Years; $p++) {
        $currentCalendar = $annual[$p]; $previousCalendar = $annual[$p - 1]
        $phase = Clamp (($p - 1d) / 9d) 0d 1d
        $end = $valuationDate.AddYears($p)
        $currentDays = ([datetime]::new($end.Year + 1,1,1) - [datetime]::new($end.Year,1,1)).Days
        $previousDays = ([datetime]::new($end.Year,1,1) - [datetime]::new($end.Year - 1,1,1)).Days
        $w = ([decimal]$currentDays - 15d) / $currentDays
        $oldW = 15d / $previousDays
        if ($p -eq 1) { $oldW = $q4Fraction }
        if ($Stage -lt 2) {
            $w = 1d; $oldW = 0d
            if ($p -eq 1) { $w = 1d - $p1Remainder; $oldW = 4d * $p1Remainder }
        }
        $gp = Blend-Period $currentCalendar.GEP $previousCalendar.GEP $w $oldW
        $cededEarned = Blend-Period $currentCalendar.CededEarned $previousCalendar.CededEarned $w $oldW
        $cedingIncome = Blend-Period $currentCalendar.CedingIncome $previousCalendar.CedingIncome $w $oldW
        $fees = Blend-Period $currentCalendar.FeeIncome $previousCalendar.FeeIncome $w $oldW
        $loss = Blend-Period $currentCalendar.NetLoss $previousCalendar.NetLoss $w $oldW
        $cededLoss = Blend-Period $currentCalendar.CededLoss $previousCalendar.CededLoss $w $oldW
        $autoEarned = $currentCalendar.Product[2] / $currentCalendar.GEP * $gp
        if ($Stage -ge 2 -and $p -gt 1) { $autoEarned = Blend-Period $currentCalendar.Product[2] $previousCalendar.Product[2] $w $oldW }
        $stock = Blend-Period $currentCalendar.Stock $previousCalendar.Stock $w $oldW
        if ($p -eq 1 -and $Stage -lt 3) { $stock = Blend-Period (.052d * $gp) $quarter4.SBC $w $oldW }
        $recoveryAsset = .77d * $cededLoss
        $reserveFactor = .475d + .56d * $autoEarned / $gp
        if ($Stage -ge 5 -and $p -lt 4) {
            $ttmLoss = $filed.PriorFiscalLoss - $filed.PriorYtdLoss + $filed.LatestYtdLoss
            $filedReserveFactor = $filed.NetUnpaid / $ttmLoss
            $reserveFactor = $filedReserveFactor + ($reserveFactor - $filedReserveFactor) * ($p - 1d) / 3d
        }
        $claimLiability = $loss * $reserveFactor
        if ($Stage -ge 1) { $claimLiability += $recoveryAsset * $filed.UnpaidCeded / $filing.Recoverable }

        $quota = $currentCalendar.CedeRate
        if ($Stage -lt 2) {
            $writtenYear = $currentCalendar.GEP + $currentCalendar.UEP - $legacyUEP
            $uep = $currentCalendar.UEP - ($currentCalendar.UEP - $legacyUEP) * $p1Remainder
            $legacyUEP = $currentCalendar.UEP
            $written = Blend-Period $writtenYear $fourthWritten $w $oldW
            $carrierBase = Blend-Period ($writtenYear * (1d - $quota)) $legacyNetWritten (1d - $p1Remainder) $p1Remainder
            $legacyNetWritten = $writtenYear * (1d - $quota)
        } else {
            $previousClosingUEP = $previousCalendar.UEP
            $uep = $previousClosingUEP + ($currentCalendar.UEP - $previousClosingUEP) * $w
            $written = $gp + $uep - $priorUEP
            $priorUEP = $uep
            $previousWrittenRate = $previousCalendar.CedeRate
            if ($p -eq 1) { $previousWrittenRate = $filed.RenewedCession }
            $cededWritten = Blend-Period ($currentCalendar.Written * $quota) ($previousCalendar.Written * $previousWrittenRate) $w $oldW
            $carrierBase = $written - $cededWritten
        }
        $working = @{
            PremiumRec = $written * (.381d - .022d * $phase); UEP = $uep; Claim = $claimLiability; RecoveryAsset = $recoveryAsset
            Prepaid = .82d * $uep * $quota; DAC = $written * (.0125d + .0015d * $phase)
            Funds = .85d * $uep * $quota; Deferred = .25d * .82d * $uep * $quota; CededPayable = .15d * $cededEarned
            AdminAsset = .03d * $gp; AdminFunding = (.064d - .012d * $phase) * $gp
        }
        $da = .39d * $prev.PPE
        if ($p -eq 1) { $da = Blend-Period $da $quarter4.DA $w $oldW }
        $capex = $gp * (.0125d + ($estimate.Capex - .0125d) * $phase)
        if ($Stage -ge 2) { $capex = Blend-Period $currentCalendar.Capex $previousCalendar.Capex $w $oldW }
        if ($Sensitivity -eq 'Hold' -and $null -ne $freezeRow) {
            foreach ($key in @($working.Keys)) { $working[$key] = $freezeRow.Working[$key] / $freezeRow.GEP * $gp }
            $capex = $freezeRow.Capex / $freezeRow.GEP * $gp
            $da = $freezeRow.DA / $freezeRow.GEP * $gp
        }
        $riskAssets = $working.PremiumRec + $working.RecoveryAsset + $working.Prepaid + $working.DAC
        $riskLiabilities = $working.Claim + $working.UEP + $working.Funds + $working.Deferred + $working.CededPayable
        $netFloat = $riskLiabilities - $riskAssets
        $adminFunding = $working.AdminFunding
        $insurerEquity = $carrierBase * (.325d + ($case.Capital + $estimate.Capital - .325d) * (Clamp ($p / 6d) 0d 1d))
        $minimum = $prev.Minimum * (1d + $g)
        $portfolio = $netFloat + $adminFunding + $insurerEquity + $minimum
        $property = $prev.PPE + $capex - $da
        $totalAssets = $portfolio + $riskAssets + $working.AdminAsset + $property + $opening.Intang
        $opLiability = $riskLiabilities + $working.AdminAsset + $adminFunding
        $wc = ($prev.Float + $prev.Admin) - ($netFloat + $adminFunding)
        $otherInvestment = $portfolio - $prev.Invested
        $netInv = $capex - $da + $wc + $otherInvestment

        $newBorrow = [math]::Max(-$prev.Debt, $opening.L * $netInv)
        if ($p -le 2) { $newBorrow = [math]::Min($newBorrow,$newDebtLimits[$p - 1]) }
        if ($Sensitivity -eq 'NoBorrow') {
            $newBorrow = if ($Stage -ge 6) { [math]::Min(0d,$newBorrow) } else { 0d }
        }
        $debt = $prev.Debt + $newBorrow
        $loanRate = $estimate.DebtRate + $case.Spread
        if ($p -eq 1) { $loanRate = .14d + .5d * $case.Spread }
        if ($p -eq 2) { $loanRate = .115d + .8d * $case.Spread }
        if ($p -eq 3) { $loanRate = .10d + $case.Spread }
        $interest = $prev.Debt * $loanRate
        $investmentIncome = ($prev.Invested + $portfolio) / 2d * $estimate.Yield
        if ($p -eq 1) { $investmentIncome = Blend-Period $investmentIncome ($quarter4.InvestmentIncome - $opening.Excess * $estimate.Yield / 4d) $w $oldW }
        $revenue = $gp - $cededEarned + $cedingIncome + $fees + $investmentIncome
        $other = $gp * (.105d + ($estimate.OperatingExpense - .105d) * $phase) - .12d * $cededEarned
        $marketing = (Blend-Period $currentCalendar.Direct $previousCalendar.Direct $w $oldW) + $gp * (.047d - .014d * $phase)
        $overhead = ($currentCalendar.Overhead - .044d * $currentCalendar.GEP * (1d + ($estimate.Overhead - 1d) * $phase)) + .044d * $gp * (1d + ($estimate.Overhead - 1d) * $phase)
        if ($Stage -ge 2 -and ($p -gt 1 -or $Stage -ge 3)) {
            $other = Blend-Period $currentCalendar.Other $previousCalendar.Other $w $oldW
            $marketing = Blend-Period $currentCalendar.Marketing $previousCalendar.Marketing $w $oldW
            $overhead = Blend-Period $currentCalendar.Overhead $previousCalendar.Overhead $w $oldW
        }
        $op = $revenue - $loss - $other - $marketing - $overhead - $stock - $da
        if ($Sensitivity -eq 'Hold' -and $null -ne $freezeRow) { $op = $revenue * $freezeRow.Margin }
        $preTax = $op - $interest
        $positive = [math]::Max(0d,$preTax)
        $taxLossUsed = [math]::Min(.72d * $positive,$taxLoss)
        $taxLoss += .75d * [math]::Max(0d,-$preTax) - $taxLossUsed
        $inflation *= 1d + $g
        $tax = [math]::Max(3d * $inflation,$positive * $estimate.Taxes - .21d * $taxLossUsed)
        $ni = $preTax - $tax
        $fc = $ni + $da - $capex - $wc - $otherInvestment + $newBorrow
        $equity = $totalAssets - $opLiability - $debt
        Confirm-Close ($prev.Equity + $ni - $fc) $equity "$Id/$p cash equity bridge"
        Confirm-Close ($totalAssets - $opLiability - $prev.Debt - $prev.Equity) $netInv "$Id/$p invested capital"
        if ($Stage -ge 2 -and $Sensitivity -ne 'Hold') {
            $openingUEP = if ($p -eq 1) { $filing.UEP + $q4Elapsed * ($fourthWritten - $quarter4.GEP) } else { $output[$p - 2].UEP }
            Confirm-Close ($written - $gp) ($working.UEP - $openingUEP) "$Id/$p gross premium bridge"
        }
        $factor *= 1d + $Rate
        $discounted += $fc / $factor
        $row = [pscustomobject][ordered]@{
            ID = $Id; P = $p; Date = $end.ToString('yyyy-MM-dd'); GEP = $gp; Revenue = $revenue; Growth = $revenue / $priorRevenue - 1d
            Operating = $op; Margin = $op / $revenue; NetIncome = $ni; Interest = $interest; Tax = $tax; NOLEnd = $taxLoss; LoanRate = $loanRate
            NetClaimsExpense = $loss; OtherInsurance = $other; Marketing = $marketing; CashOverhead = $overhead; SBC = $stock; InvestmentIncome = $investmentIncome
            DandA = $da; Capex = $capex; WC = $wc; Other = $otherInvestment; NetInvestment = $netInv; Borrow = $newBorrow; OwnerCF = $fc; PV = $fc / $factor
            GWP = $written; UEP = $working.UEP; Claims = $working.Claim; Recoverable = $recoveryAsset; Invested = $portfolio; Capital = $insurerEquity
            LeaseAndOtherOpLiabilities = $working.AdminAsset + $adminFunding; Assets = $totalAssets; OperatingLiabilities = $opLiability; Debt = $debt; Equity = $equity
        }
        $output.Add($row)
        if ($p -eq $case.Freeze) { $freezeRow = @{ Working = $working.Clone(); GEP = $gp; Capex = $capex; DA = $da; Margin = $row.Margin } }
        $prev = @{ Float = $netFloat; Admin = $adminFunding; Invested = $portfolio; PPE = $property; Minimum = $minimum; Debt = $debt; Equity = $equity }
        $priorRevenue = $revenue
    }
    $last = $output[$output.Count - 1]
    $termOp = $last.Operating * (1d + $g)
    $nopat = $termOp * (1d - $estimate.Taxes)
    $termNI = $nopat - $last.Debt * $last.LoanRate * (1d - $estimate.Taxes)
    $termInvest = $g / $Rate * $nopat
    $termBorrow = $opening.L * $termInvest
    if ($Sensitivity -eq 'NoBorrow') { $termBorrow = 0d }
    $termCF = $termNI - $termInvest + $termBorrow
    $termPV = $termCF / ($Rate - $g) / $factor
    $shieldPV = 0d
    if ($Stage -ge 4 -and $taxLoss -gt 0d) {
        $carry = $taxLoss
        $annualTaxBase = $termOp - $last.Debt * $last.LoanRate
        $minimumTax = 3d * $inflation * (1d + $g)
        $shieldFactor = $factor * (1d + $Rate)
        while ($carry -gt 0d -and $annualTaxBase -gt 0d) {
            $used = [math]::Min(.72d * $annualTaxBase, $carry)
            $grossTax = $estimate.Taxes * $annualTaxBase
            $shield = [math]::Max($minimumTax, $grossTax) - [math]::Max($minimumTax, $grossTax - .21d * $used)
            $shieldPV += $shield / $shieldFactor
            $carry -= $used
            $annualTaxBase *= 1d + $g
            $minimumTax *= 1d + $g
            $shieldFactor *= 1d + $Rate
        }
    }
    $unfloored = ($discounted + $termPV + $shieldPV + $opening.Excess) / $shares
    return @{ Value = [math]::Max(0d,$unfloored); Raw = $unfloored; AnnualPV = $discounted; TerminalPV = $termPV; ShieldPV = $shieldPV; TerminalRevenue = $last.Revenue * (1d + $g); NOPAT = $nopat; TerminalNI = $termNI; TerminalInvest = $termInvest; TerminalBorrow = $termBorrow; TerminalCF = $termCF; Rows = $output }
}

$known = 1d; for ($p=1; $p -le 2; $p++) { $known *= 1.1d }
Confirm-Close (121d / $known) 100d 'Known two-year discount calculation'
Confirm-Close (Sum-Decimal @($cases.Values | ForEach-Object { $_.Prob })) 1d 'Probability sum'
Confirm-Close ($treasury10 + $equityRiskPremium) .0946d 'Discount rate'
Confirm-Close ((Get-Opening).Excess) 81.91956521739130434782608696d 'Excess assets'
Confirm-Close ($q4NormalizedNI) (-18.4d) 'Fourth-quarter bridge'

$results = [System.Collections.Generic.List[object]]::new()
$weights = [ordered]@{}
for ($stage=0; $stage -le 6; $stage++) {
    $weight = 0d
    foreach ($id in $cases.Keys) {
        $base = Rebuild $id $stage $discountRate ''
        $rounded = [decimal]::Round($base.Value,2)
        if ($stage -eq 0) {
            Confirm-Close $rounded $published[$id] "$id published value"
            if ($Export -and $base.Rows.Count -gt 0) { $base.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "03-refute-reproduced-$id.csv") }
        }
        $weight += $cases[$id].Prob * $rounded
        $results.Add([pscustomobject]@{ Stage = $stage; ID = $id; Value = $rounded; ExactValue = $base.Value; Raw = $base.Raw })
    }
    $weights[$stage.ToString()] = [decimal]::Round($weight, 2)
}
$results | Format-Table -AutoSize
$weights | Format-Table -AutoSize

$final = foreach ($id in $cases.Keys) {
    $base = Rebuild $id 6 $discountRate ''
    $lower = Rebuild $id 6 ($discountRate - .01d) ''
    $upper = Rebuild $id 6 ($discountRate + .01d) ''
    $noDebt = Rebuild $id 6 $discountRate 'NoBorrow'
    $freeze = Rebuild $id 6 $discountRate 'Hold'
    if ($base.Rows.Count -gt 0 -and $Export) { $base.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv") }
    [pscustomobject][ordered]@{
        ID = $id; Name = $cases[$id].Name; Probability = $cases[$id].Prob
        FairValue = [decimal]::Round($base.Value,2); ExactValue = $base.Value; Raw = $base.Raw
        Minus100 = $lower.Value; Plus100 = $upper.Value; NoBorrow = $noDebt.Value; Hold = $freeze.Value
        AnnualPV = $base.AnnualPV; TerminalPV = $base.TerminalPV; FiniteNOLPV = $base.ShieldPV; TerminalNOPAT = $base.NOPAT
        TerminalRevenue = $base.TerminalRevenue; TerminalIncome = $base.TerminalNI; TerminalNetInvest = $base.TerminalInvest
        TerminalBorrowing = $base.TerminalBorrow; TerminalOwnerCF = $base.TerminalCF
    }
}
$final | Format-Table ID,Probability,FairValue,Minus100,Plus100,NoBorrow,Hold -AutoSize
if ($Export) {
    $results | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-waterfall.csv')
    $final | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
}

