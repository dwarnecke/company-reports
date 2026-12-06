$ErrorActionPreference = 'Stop'

# USD millions, shares in millions, and rates in decimals.
$valuationDate = [datetime]'2026-11-30'
$treasury = 0.0493d
$premium = 0.0441d
$shares = 21.493929d
$taxRate = 0.245d
$probabilities = @{ A = 0.50d; B = 0.40d; C = 0.08d; D = 0.02d }

# FY2026 10-K and the Q1 and Q4 investor presentation revenue bridges.
$fy26 = @{ Mortgage = 950d; OtherB2B = 472.193d; Consumer = 230.029d;
    SaaS = 505.689d; OnPrem = 302.429d; Services = 74.533d; Revenue = 2534.873d }
$fy26Q1 = @{ Mortgage = 127d; OtherB2B = 121.613d; Consumer = 55.921d;
    SaaS = 115.662d; OnPrem = 72.559d; Services = 19.204d }
$fy27Q1 = [ordered]@{ Mortgage = 220d; OtherB2B = 118d; Consumer = 59d;
    SaaS = 140d; OnPrem = 74d; Services = 18d }
$opening = @{
    Cash = 217.599d; MinCash = 100d; AR = 602.946d; Prepaid = 43.199d
    PPE = 97.142d; ROU = 26.418d; Goodwill = 791.867d; DTA = 95.663d
    OtherAssets = 100.547d; PlanSecurities = 51.714d
    AP = 34.672d; Payroll = 122.267d; TotalOtherCurrent = 203.181d
    DeferredRevenue = 222.074d; LeaseCurrent = 9.107d; LeaseLong = 18.816d
    OtherLong = 88.119d; FinanceLeaseCurrent = 2.485d; FinanceLeaseLong = 0.492d
    FaceDebt = 5285d; CarryDebt = 5259.104d; ReportedEquity = -3873.211d
    InterestPayable = 52.269d; Settlement = 65d; Separation = 22.794d
    SaleReceivable = 47.927d; TrappedCash = 0d
}
$stubCapex = 6.5d
$stubDA = 3.1d
$stubWCInvestment = 5d
$stubInterestRate = 0.0565d
$taxBenefitPerYear = 1.584d
$researchExpensingCashBenefit = 12d
$preFadeYear = 5

# FY2027 January–September rates against the same FY2026 months.
$firstYear = @{
    A = @{ Volume = -0.06d; Pulls = -0.02d; Yield = -0.02d; OtherB2B = 0.05d;
        Consumer = 0.045d; SaaS = 0.21d; OnPrem = -0.11d; Services = -0.18d }
    B = @{ Volume = -0.06d; Pulls = -0.13d; Yield = -0.09d; OtherB2B = 0.04d;
        Consumer = 0.035d; SaaS = 0.21d; OnPrem = -0.11d; Services = -0.18d }
    C = @{ Volume = -0.06d; Pulls = -0.20d; Yield = -0.12d; OtherB2B = -0.10d;
        Consumer = -0.055d; SaaS = 0.17d; OnPrem = -0.14d; Services = -0.19d }
}
# FY2028–FY2037 rates. Mortgage revenue multiplies volume, paid pulls and yield.
$loanVolume = @(0.020d,0.045d,0.045d,0.040d,0.035d,0.030d,0.028d,0.026d,0.025d,0.025d)
$growth = @{
    A = @{
        Pulls = @(-0.020d,-0.010d,0.010d,0.010d,0.005d,0d,0d,0d,0d,0d)
        Yield = @(-0.010d,0.010d,0.025d,0.020d,0.015d,0.010d,0.008d,0.005d,0.004d,0.003d)
        OtherB2B = @(0.06d,0.06d,0.055d,0.05d,0.045d,0.04d,0.037d,0.034d,0.03d,0.028d)
        Consumer = @(0.05d,0.05d,0.045d,0.04d,0.037d,0.035d,0.033d,0.03d,0.028d,0.026d)
    }
    B = @{
        Pulls = @(-0.10d,-0.10d,-0.06d,-0.04d,-0.025d,-0.01d,-0.005d,0d,0d,0d)
        Yield = @(-0.07d,-0.065d,-0.04d,-0.025d,-0.01d,0d,0d,0d,0d,0d)
        OtherB2B = @(0.05d,0.05d,0.048d,0.043d,0.04d,0.037d,0.034d,0.031d,0.028d,0.026d)
        Consumer = @(0.038d,0.038d,0.036d,0.034d,0.032d,0.03d,0.028d,0.026d,0.024d,0.023d)
    }
    C = @{
        Pulls = @(-0.105d,-0.06d,-0.035d,-0.02d,-0.01d,0d,0d,0d,0d,0d)
        Yield = @(-0.10d,-0.055d,-0.035d,-0.01d,-0.005d,0d,0d,0d,0d,0d)
        OtherB2B = @(-0.13d,-0.10d,-0.05d,0d,0.02d,0.03d,0.031d,0.03d,0.028d,0.025d)
        Consumer = @(-0.08d,-0.05d,-0.02d,0d,0.015d,0.02d,0.023d,0.023d,0.022d,0.021d)
    }
}
$saasGrowth = @(0.16d,0.13d,0.11d,0.09d,0.08d,0.07d,0.06d,0.05d,0.045d,0.04d)
$stressedSaaSGrowth = @(0.10d,0.08d,0.07d,0.06d,0.05d,0.045d,0.04d,0.035d,0.032d,0.03d)
$onPremGrowth = @(-0.12d,-0.10d,-0.08d,-0.06d,-0.04d,-0.02d,0d,0d,0.01d,0.01d)
$servicesGrowth = @(-0.07d,-0.04d,-0.01d,0d,0.01d,0.02d,0.02d,0.02d,0.02d,0.02d)
$revenueKeys = @('Mortgage','OtherB2B','Consumer','SaaS','OnPrem','Services')
$fiscalStartWeight = @{ Mortgage = 0.15d; OtherB2B = 0.16d; Consumer = 1d/6d;
    SaaS = 1d/6d; OnPrem = 0.155d; Services = 1d/6d }

# Period 1–10 rate arrays. Costs are before SBC, which is charged separately.
$softwareGross = @(0.32d,0.327d,0.327d,0.323d,0.315d,0.307d,0.300d,0.295d,0.292d,0.290d)
$stressedSoftwareGross = @(0.335d,0.350d,0.350d,0.345d,0.340d,0.330d,0.325d,0.320d,0.318d,0.315d)
$softwareRD = @(0.155d,0.156d,0.157d,0.157d,0.155d,0.153d,0.150d,0.148d,0.146d,0.145d)
$softwareSales = @(0.240d,0.240d,0.239d,0.235d,0.230d,0.227d,0.224d,0.221d,0.218d,0.215d)
$capexRate = @(0.047d,0.048d,0.047d,0.046d,0.0445d,0.0435d,0.043d,0.042d,0.0415d,0.041d)
$stressedCapexRate = @(0.048d,0.050d,0.050d,0.048d,0.046d,0.044d,0.043d,0.042d,0.041d,0.040d)
$daRate = @(0.022d,0.024d,0.026d,0.028d,0.030d,0.032d,0.034d,0.035d,0.036d,0.037d)
$policy = @{
    A = @{
        LongGrowth = 0.027d; NewReturn = 0.18d; IncrementalDebt = 0.45d
        ScoreGross = @(0.043d,0.044d,0.044d,0.044d,0.045d,0.045d,0.045d,0.045d,0.046d,0.046d)
        ScoreRD = 0.028d; ScoreSales = 0.038d
        Overhead = @(208d,212d,218d,224d,230d,236d,242d,248d,255d,262d)
        SBC = @(0.074d,0.073d,0.072d,0.071d,0.070d,0.069d,0.068d,0.068d,0.068d,0.068d)
        AR = @(0.242d,0.245d,0.245d,0.244d,0.243d,0.242d,0.241d,0.240d,0.240d,0.240d)
        Interest = @(0.0565d,0.0575d,0.0635d,0.0635d,0.0660d,0.0660d,0.0660d,0.0700d,0.0735d,0.0735d)
        Covenant = @(3.60d,3.20d,3.15d); SecondPaydown = 225d
    }
    B = @{
        LongGrowth = 0.022d; NewReturn = 0d; IncrementalDebt = 0.30d
        ScoreGross = @(0.048d,0.055d,0.060d,0.065d,0.067d,0.068d,0.070d,0.070d,0.070d,0.070d)
        ScoreRD = 0.033d; ScoreSales = 0.048d
        Overhead = @(208d,210d,211d,213d,217d,222d,227d,232d,237d,243d)
        SBC = @(0.078d,0.079d,0.078d,0.076d,0.075d,0.074d,0.073d,0.072d,0.071d,0.071d)
        AR = @(0.249d,0.253d,0.256d,0.257d,0.256d,0.254d,0.252d,0.251d,0.250d,0.250d)
        Interest = @(0.0565d,0.0605d,0.0675d,0.0675d,0.0700d,0.0700d,0.0700d,0.0750d,0.0790d,0.0790d)
        Covenant = @(3.55d,3.10d,3.00d); SecondPaydown = 450d
    }
    C = @{
        LongGrowth = 0.020d; NewReturn = 0d; IncrementalDebt = 0.15d
        ScoreGross = @(0.063d,0.080d,0.090d,0.095d,0.095d,0.093d,0.090d,0.088d,0.087d,0.087d)
        ScoreRD = 0.045d; ScoreSales = 0.060d
        Overhead = @(214d,218d,218d,213d,206d,202d,203d,206d,210d,214d)
        SBC = @(0.083d,0.087d,0.088d,0.086d,0.083d,0.080d,0.077d,0.075d,0.074d,0.073d)
        AR = @(0.258d,0.265d,0.270d,0.270d,0.268d,0.265d,0.262d,0.260d,0.259d,0.258d)
        Interest = @(0.0565d,0.065d,0.074d,0.074d,0.079d,0.079d,0.079d,0.084d,0.0875d,0.0875d)
        Covenant = @(3.80d,3.25d,3.00d); SecondPaydown = 800d
    }
}

# Period 2 distress underwriting and the known historical capital inputs.
$distress = @{ Period = 2; Scores = 900d; ScoreMargin = 0.53d; Software = 850d;
    SoftwareMargin = 0.23d; SharedExpense = 220d; Friction = 180d; CreditorCure = 100d }
$history = @(
    @{ Year = 2024; Revenue = 1717.526d; Equity = -962.679d; Debt = 2209.021d; FinanceLease = 10.407d;
        InterestPayable = 21.663d; SpecialPayables = 0d; Sale = 0d; Cash = 150.667d;
        EBIT = 733.629d; Pretax = 642.025d; BookTax = 129.214d; CashTax = 133.716d },
    @{ Year = 2025; Revenue = 1990.869d; Equity = -1745.784d; Debt = 3055.691d; FinanceLease = 7.207d;
        InterestPayable = 53.500d; SpecialPayables = 9.974d; Sale = 0d; Cash = 134.136d;
        EBIT = 935.772d; Pretax = 802.595d; BookTax = 150.649d; CashTax = 162.089d },
    @{ Year = 2026; Revenue = 2534.873d; Equity = -3873.211d; Debt = 5259.104d; FinanceLease = 2.977d;
        InterestPayable = 52.269d; SpecialPayables = 87.794d; Sale = 47.927d; Cash = 217.599d;
        EBIT = 1357.987d; Pretax = 1100.050d; BookTax = 265.083d; CashTax = 226.367d }
)

# Known decimal cash flow: 121 at year 2 discounted at 10% equals 100.
$knownFactor = 1d
for ($i = 0; $i -lt 2; $i++) { $knownFactor *= 1.10d }
if ((121d / $knownFactor) -ne 100d) { throw 'Discount check failed.' }

$discountRate = $treasury + $premium
$cashRatio = $opening.MinCash / $fy26.Revenue
$financeDebt = $opening.FaceDebt + $opening.FinanceLeaseCurrent + $opening.FinanceLeaseLong
$coreCurrent = $opening.TotalOtherCurrent - $opening.LeaseCurrent - $opening.FinanceLeaseCurrent -
    $opening.InterestPayable - $opening.Settlement - $opening.Separation
$otherLong = $opening.OtherLong - $opening.FinanceLeaseLong
$leaseLiability = $opening.LeaseCurrent + $opening.LeaseLong
$otherAssets = $opening.OtherAssets + $opening.PlanSecurities + $opening.Goodwill + $opening.ROU
$septemberWC = $opening.MinCash + $opening.AR + $opening.Prepaid -
    $opening.AP - $opening.Payroll - $coreCurrent - $opening.DeferredRevenue
$septemberCapital = $septemberWC + $opening.PPE + $otherAssets + $opening.DTA - $leaseLiability - $otherLong
$bookCapital = $opening.ReportedEquity + $opening.CarryDebt +
    $opening.FinanceLeaseCurrent + $opening.FinanceLeaseLong + $opening.InterestPayable + $opening.Settlement +
    $opening.Separation - ($opening.Cash - $opening.MinCash) - $opening.SaleReceivable
if ($septemberCapital -ne $bookCapital) { throw "September opening capital differs: $septemberCapital vs $bookCapital" }
$reportedL = $financeDebt / $septemberCapital

$stubScores = ($fy27Q1.Mortgage + $fy27Q1.OtherB2B + $fy27Q1.Consumer) * 2d/3d
$stubSoftware = ($fy27Q1.SaaS + $fy27Q1.OnPrem + $fy27Q1.Services) * 2d/3d
$stubRevenue = $stubScores + $stubSoftware
$stubGross = 0.044d * $stubScores + 0.32d * $stubSoftware
$stubRD = 0.030d * $stubScores + 0.155d * $stubSoftware
$stubSelling = 0.04d * $stubScores + 0.24d * $stubSoftware
$stubSBC = 0.075d * $stubRevenue
$stubEBIT = $stubRevenue - $stubGross - $stubRD - $stubSelling - 35d - $stubSBC
$stubInterest = $financeDebt * $stubInterestRate / 6d
$stubTax = ($stubEBIT - $stubInterest) * $taxRate
$stubNI = $stubEBIT - $stubInterest - $stubTax
$stubOwnerCash = $stubNI + $stubDA - $stubCapex - $stubWCInvestment
$cashExcess = $opening.Cash - $opening.MinCash - $opening.TrappedCash + $stubOwnerCash
$netExcess = $cashExcess + $opening.SaleReceivable - $opening.Settlement - $opening.Separation - $opening.InterestPayable

function Get-FiscalSales {
    param([string]$ID)
    $start = $firstYear[$ID]
    $fiscal = @()
    $fiscalYear = [ordered]@{}
    $fiscalYear.Mortgage = $fy27Q1.Mortgage + ($fy26.Mortgage - $fy26Q1.Mortgage) *
        (1d + $start.Volume) * (1d + $start.Pulls) * (1d + $start.Yield)
    foreach ($name in $revenueKeys[1..5]) {
        $fiscalYear[$name] = $fy27Q1[$name] + ($fy26[$name] - $fy26Q1[$name]) * (1d + $start[$name])
    }
    $fiscal += $fiscalYear
    $path = $growth[$ID]
    $saas = if ($ID -eq 'C') { $stressedSaaSGrowth } else { $saasGrowth }
    for ($j = 0; $j -lt 10; $j++) {
        $prior = $fiscal[$j]
        $fiscal += [ordered]@{
            Mortgage = $prior.Mortgage * (1d + $loanVolume[$j]) * (1d + $path.Pulls[$j]) * (1d + $path.Yield[$j])
            OtherB2B = $prior.OtherB2B * (1d + $path.OtherB2B[$j])
            Consumer = $prior.Consumer * (1d + $path.Consumer[$j])
            SaaS = $prior.SaaS * (1d + $saas[$j])
            OnPrem = $prior.OnPrem * (1d + $onPremGrowth[$j])
            Services = $prior.Services * (1d + $servicesGrowth[$j])
        }
    }
    return $fiscal
}

function Invoke-Case {
    param([string]$ID, [decimal]$Rate, [switch]$NoNewDebt, [switch]$HoldRatios)
    $p = $policy[$ID]
    $fiscal = @(Get-FiscalSales $ID)
    $swGross = $softwareGross
    $capRate = $capexRate
    if ($ID -eq 'C') { $swGross = $stressedSoftwareGross; $capRate = $stressedCapexRate }
    $debt = $financeDebt
    $wc = $septemberWC + $stubWCInvestment
    $ppe = $opening.PPE + $stubCapex - $stubDA
    $dta = $opening.DTA
    $equity = $wc + $ppe + $otherAssets + $dta - $leaseLiability - $otherLong - $debt
    $factor = 1d
    $presentCash = 0d
    $rows = @()
    $priorRevenue = $fy26.Revenue
    $previousDebt = $debt

    for ($j = 0; $j -lt 10; $j++) {
        $year = $j + 1
        $sales = [ordered]@{}
        foreach ($name in $revenueKeys) {
            $octNov = $fiscal[$j][$name] * $fiscalStartWeight[$name]
            if ($j -eq 0) { $octNov = $fy27Q1[$name] * 2d/3d }
            $sales[$name] = $fiscal[$j][$name] - $octNov +
                $fiscal[($j + 1)][$name] * $fiscalStartWeight[$name]
        }
        $score = $sales.Mortgage + $sales.OtherB2B + $sales.Consumer
        $software = $sales.SaaS + $sales.OnPrem + $sales.Services
        $revenue = $score + $software
        $scoreCost = $score * $p.ScoreGross[$j]
        $softwareCost = $software * $swGross[$j]
        $rd = $score * $p.ScoreRD + $software * $softwareRD[$j]
        $selling = $score * $p.ScoreSales + $software * $softwareSales[$j]
        $sbc = $revenue * $p.SBC[$j]
        $overhead = $p.Overhead[$j]
        $ebit = $revenue - $scoreCost - $softwareCost - $rd - $selling - $overhead - $sbc
        $capex = $software * $capRate[$j]
        $da = $software * $daRate[$j]

        $cash = $revenue * $cashRatio
        $ar = $revenue * $p.AR[$j]
        $prepaid = $revenue * ($opening.Prepaid / $fy26.Revenue)
        $trade = $revenue * (($opening.AP + $opening.Payroll + $coreCurrent) / $fy26.Revenue)
        $deferred = $software * ($opening.DeferredRevenue / ($fy26.SaaS + $fy26.OnPrem + $fy26.Services))
        if ($HoldRatios -and $year -gt $preFadeYear) {
            $anchor = $rows[$preFadeYear - 1]
            $scale = $revenue / $anchor.Revenue
            $ebit = $anchor.EBIT * $scale
            $capex = $anchor.Capex * $scale
            $da = $anchor.DA * $scale
            $cash = $anchor.Cash * $scale
            $ar = $anchor.AR * $scale
            $prepaid = $anchor.Prepaid * $scale
            $trade = $anchor.Trade * $scale
            $deferred = $anchor.Deferred * $scale
        }
        $endWC = $cash + $ar + $prepaid - $trade - $deferred
        $deltaWC = $endWC - $wc
        $taxBenefit = 0d
        if ($year -le 3) { $taxBenefit = $taxBenefitPerYear }
        if ($year -eq 1) { $taxBenefit += $researchExpensingCashBenefit }
        $netInvestment = $capex - $da + $deltaWC - $taxBenefit
        $interest = $debt * $p.Interest[$j]
        $tax = ($ebit - $interest) * $taxRate
        $ni = $ebit - $interest - $tax

        $capacityIndex = [Math]::Min($j,2)
        $adjustedEBITDA = $ebit + $da + $sbc
        $lenderCap = $cash + $p.Covenant[$capacityIndex] * $adjustedEBITDA
        $scheduledNetPaydown = 0d
        if ($year -eq 1) { $scheduledNetPaydown = 337.5d + $opening.FinanceLeaseCurrent }
        if ($year -eq 2) { $scheduledNetPaydown = $p.SecondPaydown + $opening.FinanceLeaseLong }
        $requestedNewDebt = [Math]::Max(0d,$netInvestment) * [Math]::Min($reportedL,$p.IncrementalDebt)
        if ($NoNewDebt -or $scheduledNetPaydown -gt 0d) { $requestedNewDebt = 0d }
        $endDebt = [Math]::Max(0d,[Math]::Min($debt - $scheduledNetPaydown + $requestedNewDebt,$lenderCap))
        $netBorrowing = $endDebt - $debt
        $ownerCash = $ni - $netInvestment + $netBorrowing
        $factor *= (1d + $Rate)
        $pv = $ownerCash / $factor
        $presentCash += $pv

        $ppe += $capex - $da
        $dta -= $taxBenefit
        $assets = $cash + $ar + $prepaid + $ppe + $otherAssets + $dta
        $opLiabs = $trade + $deferred + $leaseLiability + $otherLong
        $equity += $ni - $ownerCash
        $balanceError = $assets - $opLiabs - $endDebt - $equity
        if ([Math]::Abs($balanceError) -gt 0.00000001d) { throw "$ID period $year balance check: $balanceError" }
        if ($ppe -lt 0d -or $lenderCap -lt $endDebt) { throw "$ID period $year asset or debt check failed." }
        $rows += [pscustomobject]@{
            Period = $year; End = $valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Mortgage = $sales.Mortgage; OtherB2B = $sales.OtherB2B; Consumer = $sales.Consumer
            SaaS = $sales.SaaS; OnPrem = $sales.OnPrem; Services = $sales.Services
            Scores = $score; Software = $software; Revenue = $revenue; Growth = $revenue/$priorRevenue-1d
            ScoreCost = $scoreCost; SoftwareCost = $softwareCost; RD = $rd; Selling = $selling
            ScoreContribution = $score - $scoreCost - $score * ($p.ScoreRD + $p.ScoreSales)
            SoftwareContribution = $software - $softwareCost - $software * ($softwareRD[$j] + $softwareSales[$j])
            Corporate = $overhead; SBC = $sbc; EBIT = $ebit; Margin = $ebit/$revenue
            StartDebt = $previousDebt; Interest = $interest; Tax = $tax; CashTax = $tax-$taxBenefit; NI = $ni
            DA = $da; Capex = $capex; DeltaWC = $deltaWC; OtherInvestment = -$taxBenefit
            NetInvestment = $netInvestment; Borrowing = $netBorrowing; OwnerCash = $ownerCash
            Factor = $factor; PV = $pv; Cash = $cash; AR = $ar; Prepaid = $prepaid
            Trade = $trade; Deferred = $deferred; WC = $endWC; PPE = $ppe; OtherAssets = $otherAssets
            DTA = $dta; OpAssets = $assets; OtherOpLiabs = $leaseLiability+$otherLong
            OpLiabs = $opLiabs; Debt = $endDebt; LenderCap = $lenderCap; Equity = $equity; Error = $balanceError
        }
        $wc = $endWC
        $debt = $endDebt
        $previousDebt = $endDebt
        $priorRevenue = $revenue
    }

    $last = $rows[-1]
    $g = $p.LongGrowth
    $rNew = $p.NewReturn
    if ($rNew -eq 0d) { $rNew = $Rate }
    $terminalRevenue = $last.Revenue * (1d + $g)
    $terminalEBIT = $last.EBIT * (1d + $g)
    $terminalNOPAT = $terminalEBIT * (1d - $taxRate)
    $terminalInterest = $last.Debt * $p.Interest[-1]
    $terminalNI = ($terminalEBIT - $terminalInterest) * (1d - $taxRate)
    $terminalInvestment = ($g/$rNew) * $terminalNOPAT
    $terminalCoreInvestment = ($last.Capex - $last.DA) * (1d + $g) + $last.WC*$g
    $terminalBorrow = [Math]::Min($reportedL * $terminalInvestment,$last.Debt * $g)
    if ($NoNewDebt) { $terminalBorrow = 0d }
    $terminalCash = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCash / ($Rate - $g)
    $terminalPV = $terminalValue / $factor
    $unfloored = ($presentCash + $terminalPV + $netExcess) / $shares
    return [pscustomobject]@{
        ID=$ID; Rows=$rows; FY27=$fiscal[0]; FY28=$fiscal[1]; Last=$last; g=$g; R=$rNew
        Revenue11=$terminalRevenue; EBIT11=$terminalEBIT; NOPAT11=$terminalNOPAT
        Interest11=$terminalInterest; NI11=$terminalNI; Reinvest11=$terminalInvestment
        Other11=$terminalInvestment-$terminalCoreInvestment; Borrow11=$terminalBorrow
        EffectiveL11=$terminalBorrow/$terminalInvestment; CF11=$terminalCash
        ScoreContribution10=$last.ScoreContribution; SoftwareContribution10=$last.SoftwareContribution
        TV=$terminalValue; PVTV=$terminalPV; PVExplicit=$presentCash
        Unfloored=$unfloored; PerShare=[Math]::Max(0d,$unfloored)
    }
}

function Write-Rows {
    param([object[]]$Rows, [string[]]$Columns)
    Write-Output ($Columns -join '|')
    foreach ($row in $Rows) {
        $cells = foreach ($column in $Columns) {
            $value = $row.$column
            if ($value -is [decimal]) { $value.ToString('0.000') } else { $value }
        }
        Write-Output ($cells -join '|')
    }
}

[pscustomobject]@{
    Date=$valuationDate.ToString('yyyy-MM-dd'); Rate=$discountRate; Shares=$shares; ReportedL=$reportedL
    OpeningDebt=$financeDebt; SeptemberCapital=$septemberCapital; SeptemberWC=$septemberWC
    StubSales=$stubRevenue; StubEBIT=$stubEBIT; StubInterest=$stubInterest; StubTax=$stubTax; StubNI=$stubNI
    StubOwnerCash=$stubOwnerCash; ExcessCash=$cashExcess; NetExcess=$netExcess
    ValuationWC=$septemberWC+$stubWCInvestment; ValuationPPE=$opening.PPE+$stubCapex-$stubDA
} | Format-List

$previousCapital = 0d
foreach ($h in $history) {
    $capital = $h.Equity + $h.Debt + $h.FinanceLease + $h.InterestPayable + $h.SpecialPayables -
        ($h.Cash - $h.Revenue*$cashRatio) - $h.Sale
    $roic = $null
    if ($previousCapital -ne 0d) { $roic = $h.EBIT*(1d-$taxRate)/(($capital+$previousCapital)/2d) }
    [pscustomobject]@{ FY=$h.Year; Capital=$capital; ROIC=$roic; EffectiveTax=$h.BookTax/$h.Pretax
        CashTax=$h.CashTax/$h.Pretax } | Format-List
    $previousCapital = $capital
}

$weighted = 0d
foreach ($id in @('A','B','C')) {
    $case = Invoke-Case -ID $id -Rate $discountRate
    $minus = Invoke-Case -ID $id -Rate ($discountRate-0.01d)
    $plus = Invoke-Case -ID $id -Rate ($discountRate+0.01d)
    $zeroDebt = Invoke-Case -ID $id -Rate $discountRate -NoNewDebt
    $held = Invoke-Case -ID $id -Rate $discountRate -HoldRatios
    $weighted += $probabilities[$id] * $case.PerShare
    Write-Output "Outcome $id"
    Write-Rows $case.Rows @('Period','Mortgage','OtherB2B','Consumer','SaaS','OnPrem','Services','Scores','Software','Revenue','Growth')
    Write-Rows $case.Rows @('Period','ScoreCost','SoftwareCost','RD','Selling','Corporate','SBC','EBIT','Margin','Interest','Tax','CashTax','NI')
    Write-Rows $case.Rows @('Period','DA','Capex','DeltaWC','OtherInvestment','NetInvestment','Borrowing','OwnerCash','PV')
    Write-Rows $case.Rows @('Period','Cash','AR','Prepaid','Trade','Deferred','WC','PPE','DTA','OpAssets','OpLiabs','Debt','Equity','LenderCap','Error')
    $bridge = @()
    foreach ($key in $revenueKeys) {
        $bridge += [pscustomobject]@{ Component=$key; FY27=$case.FY27[$key]; OctNov26=$fy27Q1[$key]*2d/3d
            Dec26Sep27=$case.FY27[$key]-$fy27Q1[$key]*2d/3d; OctNov27=$case.FY28[$key]*$fiscalStartWeight[$key] }
    }
    Write-Rows $bridge @('Component','FY27','OctNov26','Dec26Sep27','OctNov27')
    $case | Select-Object ID,g,R,ScoreContribution10,SoftwareContribution10,Revenue11,EBIT11,NOPAT11,Interest11,NI11,Reinvest11,Other11,Borrow11,EffectiveL11,CF11,TV,PVTV,PVExplicit,Unfloored,PerShare | Format-List
    [pscustomobject]@{ RateMinus=$minus.PerShare; RatePlus=$plus.PerShare; WithoutNewDebt=$zeroDebt.PerShare;
        HeldRatios=$held.PerShare } | Format-List
}

$distressEBIT = $distress.Scores*$distress.ScoreMargin + $distress.Software*$distress.SoftwareMargin -
    $distress.SharedExpense
$distressNOPAT = $distressEBIT*(1d-$taxRate)
$distressBusinessValue = $distressNOPAT/$discountRate
$distressClaims = $financeDebt - 337.5d + $opening.Settlement + $opening.Separation +
    $opening.InterestPayable + $distress.CreditorCure + $distress.Friction
$distressValue = $distressBusinessValue + $opening.MinCash - $distressClaims
$distressFactor = 1d
for ($j = 0; $j -lt $distress.Period; $j++) { $distressFactor *= (1d+$discountRate) }
$distressRaw = $distressValue/$distressFactor/$shares
$distressShare = [Math]::Max(0d,$distressRaw)
$distressMinus = [Math]::Max(0d,($distressNOPAT/($discountRate-0.01d)+$opening.MinCash-$distressClaims))
$distressPlus = [Math]::Max(0d,($distressNOPAT/($discountRate+0.01d)+$opening.MinCash-$distressClaims))
if ($distressMinus -ne 0d -or $distressPlus -ne 0d) { throw 'Distress sensitivities need distinct discounting.' }
$weighted += $probabilities.D*$distressShare
[pscustomobject]@{ ID='D'; EBIT=$distressEBIT; NOPAT=$distressNOPAT; RecoveryAssets=$distressBusinessValue+$opening.MinCash
    Claims=$distressClaims; CommonResidual=$distressValue; Unfloored=$distressRaw; PerShare=$distressShare
    RateMinus=$distressMinus; RatePlus=$distressPlus; WeightedValue=$weighted } | Format-List
