param(
    [string] $Assumption,
    [decimal] $Value,
    [switch] $Json
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

if ($Assumption) {
    if (-not $inputs.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption" }
    $inputs[$Assumption] = $Value
}
$requiredReturn = $inputs.Treasury + $inputs.ERP
$statTax = $inputs.USShare * ($inputs.FederalTax + $inputs.StateTax) + (1 - $inputs.USShare) * $inputs.ForeignTax
$reportedCapital = $inputs.ReportedEquity + $inputs.ReportedDebt - ($inputs.SeptemberLiquidity - $inputs.MinimumCash)
$observedL = $inputs.ReportedDebt / $reportedCapital
$cutoffFraction = $inputs.ElapsedQ4Days / $inputs.Q4Days
$liquidity = $inputs.SeptemberLiquidity + ($inputs.YearEndLiquidity - $inputs.SeptemberLiquidity) * $cutoffFraction
$excess = $liquidity - $inputs.MinimumCash - $inputs.UnavailableCash
$fy26 = $inputs.Fiscal25Sales * (1 + $inputs.Fiscal26Growth)
$tail26 = ($fy26 - $inputs.NineMonth26Sales) * (1 - $cutoffFraction)
$front27 = $inputs.Fiscal27Q1toQ3 + $inputs.Fiscal27Q4 * $cutoffFraction
$firstRevenue = $tail26 + $front27
$recoveryAssets = [decimal] 2250
$recoveryPriority = [decimal] 500
$recoveryDebt = $inputs.Ares + $inputs.Notes
$distressEquity = $recoveryAssets - $recoveryPriority - $recoveryDebt

if (([decimal] '.1' + [decimal] '.2') -ne [decimal] '.3') { throw 'Decimal check failed' }
$checkFactor = [decimal] 1 / ([decimal] '1.10' * [decimal] '1.10')
if (([decimal] 121 * $checkFactor) -ne 100) { throw 'Discount calculation check failed' }

function Get-CashTax($pretax, $pool, $foreignFloor, $period) {
    $domestic = $pretax * $inputs.USShare
    $foreignTax = [Math]::Max([decimal] $foreignFloor, $pretax * (1 - $inputs.USShare) * $inputs.ForeignTax)
    if ($period -ge 6) { $pool.StateFinite = [decimal] 0 }
    if ($domestic -le 0) {
        $pool.Federal -= $domestic
        $pool.StateIndefinite -= $domestic
        return $foreignTax
    }
    $fedUsed = [Math]::Min($pool.Federal, $domestic * $inputs.FedNOLLimit)
    $pool.Federal -= $fedUsed
    $fedTax = ($domestic - $fedUsed) * $inputs.FederalTax
    $creditUsed = [Math]::Min($pool.Credits, $fedTax * $inputs.CreditUseLimit)
    $pool.Credits -= $creditUsed
    $stateLimit = $domestic * $inputs.StateNOLLimit
    $finiteUsed = [Math]::Min($pool.StateFinite, $stateLimit)
    $pool.StateFinite -= $finiteUsed
    $indefiniteUsed = [Math]::Min($pool.StateIndefinite, $stateLimit - $finiteUsed)
    $pool.StateIndefinite -= $indefiniteUsed
    return $foreignTax + $fedTax - $creditUsed + ($domestic - $finiteUsed - $indefiniteUsed) * $inputs.StateTax
}

function Get-Outcome($id, [decimal] $rate, [bool] $noBorrow, [bool] $holdPreFade) {
    $discountStep = [decimal] 1 / (1 + $rate)
    if ($id -eq 'E') {
        $factor = [decimal] 1
        for ($period = 1; $period -le 6; $period++) { $factor *= $discountStep }
        return [pscustomobject]@{
            ID = 'E'; Name = 'Financial Restructuring'; Probability = [decimal] '.05'
            FlowPV = [decimal] 0; TerminalPV = [decimal] 0; Excess = [decimal] 0
            Unfloored = $distressEquity * $factor / $inputs.Shares; PerShare = [decimal] 0
        }
    }
    $p = $portfolios[$id]
    $caseExcess = $inputs.SeptemberLiquidity + ($inputs.YearEndLiquidity - $inputs.SeptemberLiquidity) * $cutoffFraction - $inputs.MinimumCash - $inputs.UnavailableCash
    $pool = @{ Federal = $inputs.FederalNOL; Credits = $inputs.FederalCredits
        StateFinite = $inputs.StateFiniteNOL; StateIndefinite = $inputs.StateIndefiniteNOL }
    $debt = $inputs.Ares + $inputs.Notes
    $wc = $inputs.OpeningNWC
    $ppe = $inputs.OpeningPPE
    $license = $inputs.OpeningLicense
    $equity = $inputs.MinimumCash + $wc + $ppe + $license + $inputs.OtherNetOperatingAssets - $debt
    $discount = [decimal] 1
    $flowPV = [decimal] 0
    $previousRevenue = $fy26
    $prefade = $null
    $rows = @(foreach ($period in 1..10) {
        $i = $period - 1
        $commercialRamp = [decimal] $i / 9
        $launchRamp = [Math]::Min([decimal] 1, ([decimal] $i / 6))
        $active = [decimal] 1
        if ($id -eq 'D') { $active = [decimal] 0 }
        $doses = [decimal] $p.Doses[$i] + $active * $commercialRamp * $inputs.VaccineVolumeChange
        $dosePrice = [decimal] $p.VaccinePrice[$i] + $commercialRamp * $inputs.VaccinePriceChange
        $readiness = [decimal] $p.Ready[$i]
        $otherRevenue = [decimal] $p.Other[$i]
        if ($period -eq 1) { $doses = ($firstRevenue - $readiness - $otherRevenue) / $dosePrice }
        $productRevenue = $doses * $dosePrice
        $resp = $productRevenue + $readiness
        $melanoma = [decimal] $p.Melanoma[$i] * (1 + $inputs.MelanomaStartsShift / 22)
        $lung = [decimal] $p.Lung[$i] * (1 + $inputs.LungStartsShift / 102)
        $courses = $melanoma + $lung
        $onc = $courses * $inputs.OncologyPrice / 2
        $revenue = $resp + $onc + $otherRevenue
        $mfgMilestone = [decimal] 0
        if ($id -eq 'C' -and $period -in @(4,6)) { $mfgMilestone = [decimal] 75 }
        if ($id -in @('A','B') -and $period -eq 5) { $mfgMilestone = [decimal] 50 }
        $vaxCosts = $doses * ([decimal] $p.VaccineUnit[$i] + $commercialRamp * $inputs.VaccineUnitCostChange) + [decimal] $p.VaccineFixed[$i] + $productRevenue * [decimal] '.045' + $mfgMilestone
        $earlyProduction = [Math]::Max([decimal] 0, ([decimal] (6 - $period) / 4))
        $oncCosts = $courses * ($inputs.OncologyUnitCost + $earlyProduction * $inputs.OncologyLaunchPremium) / 2
        $rd = [decimal] $p.RD[$i] + $active * $launchRamp * $inputs.MatureRDChange
        $sga = [decimal] $p.SGA[$i] + $active * $launchRamp * $inputs.MatureSGAChange
        $sbc = [decimal] 440 - [decimal] $i * 12
        if ($id -eq 'B') { $sbc = [decimal] 440 + [decimal] $i * 14 }
        if ($id -eq 'D') { $sbc = [Math]::Max([decimal] 39, [decimal] 440 - [decimal] $i * 100) }
        $ebit = $revenue - $vaxCosts - $oncCosts - $rd - $sga
        $margin = $ebit / $revenue
        $nopat = $ebit - [Math]::Max([decimal] 0, $ebit * $statTax)
        $receivables = [decimal] '.16' * $productRevenue + [decimal] '.08' * $onc
        $inventory = [decimal] '.24' * $vaxCosts + [decimal] '.08' * $oncCosts
        $prepaids = [decimal] '.045' * ($rd + $vaxCosts)
        $payables = [decimal] '.11' * ($vaxCosts + $oncCosts)
        $accruals = [decimal] '.11' * ($rd + $sga)
        $deferrals = [decimal] '.04' * $productRevenue + [decimal] '.12' * $readiness
        $nextWC = $receivables + $inventory + $prepaids - $payables - $accruals - $deferrals + $revenue * $commercialRamp * $inputs.WCChange
        $retirement = [decimal] $p.Retirements[$i]
        $daPPE = ($ppe - $retirement) * [decimal] '.11'
        $licenseDA = $license * [decimal] '.25'
        $da = $daPPE + $licenseDA
        $rights = [decimal] $p.Rights[$i]
        $capex = [decimal] $p.Capex[$i]
        $netWC = $nextWC - $wc
        if ($period -gt $inputs.PreFadePeriod) {
            $sustainNet = $inputs.Growth / $requiredReturn * $nopat
            $sustainCapex = $da + $sustainNet - $netWC - $rights
            $blend = [decimal] ($period - $inputs.PreFadePeriod) / (10 - $inputs.PreFadePeriod)
            $capex += ([Math]::Max([decimal] 35, $sustainCapex) - $capex) * $blend
        }
        $capex = [Math]::Max([decimal] 25, $capex + $active * $commercialRamp * $inputs.CapexChange)
        if ($holdPreFade -and $period -gt $inputs.PreFadePeriod) {
            $margin = $prefade.Margin
            $ebit = $revenue * $margin
            $nopat = $ebit - [Math]::Max([decimal] 0, $ebit * $statTax)
            $da = $revenue * $prefade.DARatio
            $daPPE = $da - $licenseDA
            $capex = $revenue * $prefade.CapexRatio
            $nextWC = $revenue * $prefade.WCRatio
            $netWC = $nextWC - $wc
        }
        if ($period -eq $inputs.PreFadePeriod) {
            $prefade = @{ Margin = $margin; DARatio = $da / $revenue; CapexRatio = $capex / $revenue; WCRatio = $nextWC / $revenue }
        }
        $refiRate = $p.RefiRate + $inputs.RefiSpreadChange
        $financing = [decimal] 0
        $creditFees = [decimal] 0
        if ($period -le 3) { $creditFees = [decimal] 8 }
        if ($period -lt 6) {
            $interest = ($debt - $inputs.Notes) * $inputs.AresRate + $creditFees
        } elseif ($period -eq 6) {
            $interest = ($debt - $inputs.Notes + $inputs.Notes * ([decimal] 278 / 366)) * $refiRate
            $financing = -[decimal] $p.RefiPaydown
        } else {
            $interest = $debt * $refiRate
        }
        if ($id -eq 'B' -and $period -eq 2 -and -not $noBorrow) { $financing = $inputs.AresDraw }
        $pbt = $ebit - $interest
        $minimumTax = $inputs.ForeignFloor
        if ($id -eq 'D' -and $period -ge 4) { $minimumTax = [decimal] 6 }
        $cashTax = Get-CashTax $pbt $pool $minimumTax $period
        $ni = $pbt - $cashTax
        $oneTime = [decimal] 0
        if ($period -eq 2) { $oneTime = $inputs.LegalPayment }
        $reinvestment = $rights + $oneTime
        $fcfe = $ni + $da - $capex - $netWC - $reinvestment + $financing
        $ppe += $capex - $daPPE - $retirement
        $license += $rights - $licenseDA
        $debt += $financing
        $wc = $nextWC
        $equity += $ni - $fcfe - $retirement - $oneTime
        $assetTotal = $inputs.MinimumCash + $wc + $ppe + $license + $inputs.OtherNetOperatingAssets
        if ([Math]::Abs($assetTotal - $debt - $equity) -gt [decimal] '.000001') { throw "Balance check $id $period" }
        $discount *= $discountStep
        $flowPV += $fcfe * $discount
        [pscustomobject]@{
            ID = $id; P = $period; Doses = $doses; VaccinePrice = $dosePrice; Melanoma = $melanoma; Lung = $lung
            Resp = $resp; Onc = $onc; Other = $otherRevenue; Revenue = $revenue; Growth = $revenue / $previousRevenue - 1
            VaxCost = $vaxCosts; OncCost = $oncCosts; RD = $rd; SGA = $sga; SBC = $sbc
            EBIT = $ebit; Margin = $margin; Interest = $interest; Tax = $cashTax; NI = $ni
            DA = $da; Capex = $capex; DeltaWC = $netWC; OtherInvest = $reinvestment; Borrow = $financing; FCFE = $fcfe
            WC = $wc; PPE = $ppe; License = $license; Cash = $inputs.MinimumCash; OtherNOA = $inputs.OtherNetOperatingAssets
            Invested = $assetTotal; Debt = $debt; Equity = $equity
            FederalNOL = $pool.Federal; FederalCredits = $pool.Credits
        }
        $previousRevenue = $revenue
    })
    $last = $rows[-1]
    $termRevenue = $last.Revenue * (1 + $inputs.Growth)
    $termEBIT = $termRevenue * $last.Margin
    $termInterest = $last.Debt * ($p.RefiRate + $inputs.RefiSpreadChange)
    $termNOPAT = $termEBIT - [Math]::Max([decimal] 0, $termEBIT * $statTax)
    $termPretax = $termEBIT - $termInterest
    $termNI = $termPretax - [Math]::Max([decimal] 0, $termPretax * $statTax)
    $termReinvestment = $inputs.Growth / $rate * $termNOPAT
    # Legacy debt refinances. No terminal incremental line is committed or assumed.
    $termBorrowShare = [decimal] 0
    $termFCFE = $termNI - $termReinvestment + $termBorrowShare * $termReinvestment
    $termValue = $termFCFE / ($rate - $inputs.Growth)
    $termPV = $termValue * $discount
    $unfloored = ($flowPV + $termPV + $caseExcess) / $inputs.Shares
    $termDA = $last.DA * (1 + $inputs.Growth)
    $termDeltaWC = $last.WC * $inputs.Growth
    $termRights = $last.OtherInvest * (1 + $inputs.Growth)
    $termCapex = $termReinvestment + $termDA - $termDeltaWC - $termRights
    if ($holdPreFade) {
        $termCapex = $termRevenue * $prefade.CapexRatio
        $termRights = $termReinvestment + $termDA - $termDeltaWC - $termCapex
    }
    return [pscustomobject]@{
        ID = $id; Name = $p.Name; Probability = $p.Probability; FlowPV = $flowPV; TerminalPV = $termPV
        Excess = $caseExcess; Unfloored = $unfloored; PerShare = [Math]::Max([decimal] 0, $unfloored)
        Rows = $rows; TermRevenue = $termRevenue; TermEBIT = $termEBIT; TermNOPAT = $termNOPAT
        TermNI = $termNI; R = $rate; ReinvestShare = $inputs.Growth / $rate
        TermReinvestment = $termReinvestment; TermCapex = $termCapex; TermFCFE = $termFCFE; TermValue = $termValue
        TermBorrowShare = $termBorrowShare; TermOtherInvest = $termRights; PreFade = $prefade
    }
}

function Get-Weighted($cases) {
    $total = [decimal] 0
    $probs = [decimal] 0
    foreach ($case in $cases) {
        $total += $case.Probability * $case.PerShare
        $probs += $case.Probability
    }
    if ($probs -ne 1) { throw "Probability total $probs" }
    return $total
}

$ids = @('A','B','C','D','E')
$base = @(foreach ($id in $ids) { Get-Outcome $id $requiredReturn $false $false })
$weighted = Get-Weighted $base
$sensitivities = @(foreach ($id in $ids) {
    [pscustomobject]@{
        ID = $id
        Minus100 = (Get-Outcome $id ($requiredReturn - [decimal] '.01') $false $false).PerShare
        Plus100 = (Get-Outcome $id ($requiredReturn + [decimal] '.01') $false $false).PerShare
        NoNewBorrow = (Get-Outcome $id $requiredReturn $true $false).PerShare
        PreFade = (Get-Outcome $id $requiredReturn $false $true).PerShare
    }
})
$rangeResults = @(foreach ($test in $tests) {
    $key = $test.Key
    $original = $inputs[$key]
    $inputs[$key] = [decimal] $test.Low
    $lowWeighted = Get-Weighted @(foreach ($id in $ids) { Get-Outcome $id $requiredReturn $false $false })
    $inputs[$key] = [decimal] $test.High
    $highWeighted = Get-Weighted @(foreach ($id in $ids) { Get-Outcome $id $requiredReturn $false $false })
    $inputs[$key] = $original
    [pscustomobject]@{ Key = $key; Base = $original; Low = $test.Low; High = $test.High
        LowWeighted = $lowWeighted; HighWeighted = $highWeighted; Swing = [Math]::Abs($highWeighted - $lowWeighted) }
})
$priorInvested = [decimal] 8650 + 590 + 27 - (8135 - $inputs.MinimumCash)
$historicROIC = [decimal] -3074 / $priorInvested
$historicTrailingROIC = [decimal] -2054 / (($priorInvested + $reportedCapital) / 2)
$results = [pscustomobject]@{
    Treasury = $inputs.Treasury; ERP = $inputs.ERP; Rate = $requiredReturn; Growth = $inputs.Growth; Shares = $inputs.Shares
    HistoricalInvestedCapital = $reportedCapital; ObservedL = $observedL; OpeningLiquidity = $liquidity; Excess = $excess
    Fiscal26 = $fy26; Stub26 = $tail26; Stub27 = $front27; FirstRevenue = $firstRevenue
    HistoricROIC = $historicROIC; HistoricTrailingROIC = $historicTrailingROIC
    Base = $base; Sensitivities = $sensitivities; Ranges = @($rangeResults | Sort-Object Swing -Descending); Weighted = $weighted
    DistressAssets = $recoveryAssets; DistressPriority = $recoveryPriority; DistressDebt = $recoveryDebt; DistressShortfall = $distressEquity
}
if ($Json) {
    $results | ConvertTo-Json -Depth 8
} else {
    $results | Select-Object Treasury,ERP,Rate,Growth,Shares,HistoricalInvestedCapital,ObservedL,OpeningLiquidity,Excess,Fiscal26,Stub26,Stub27,FirstRevenue,HistoricROIC,HistoricTrailingROIC,Weighted,DistressShortfall | Format-List
    $base | Format-Table ID,Name,Probability,FlowPV,TerminalPV,Excess,Unfloored,PerShare -AutoSize
    foreach ($case in $base) {
        $case.Rows | Format-Table ID,P,Resp,Onc,Revenue,EBIT,Interest,Tax,NI,DA,Capex,DeltaWC,OtherInvest,Borrow,FCFE,Invested,Debt,Equity -AutoSize
    }
    $results.Sensitivities | Format-Table -AutoSize
    $results.Ranges | Format-Table -AutoSize
}
