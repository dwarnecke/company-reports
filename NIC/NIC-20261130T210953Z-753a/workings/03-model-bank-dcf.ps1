# Monetary figures in USD millions, rates in decimals, shares in millions.
# Treasury nominal 10-year par yield, 2026-11-30. Damodaran adjusted-payout ERP, 2026-11-01.
$treasury = [decimal]'0.0493'
$equityRiskPremium = [decimal]'0.0441'
$shares = [decimal]'21.397385'
$valuationDate = [datetime]'2026-11-30'
$probabilities = [ordered]@{ A = [decimal]'0.60'; B = [decimal]'0.30'; C = [decimal]'0.08'; D = [decimal]'0.02' }
$excessAssets = [decimal]0
$debtRate = [decimal]'0.0612'

# Nicolet September 2026 Form 10-Q, balance sheet, Note 7 and MD&A Table 13.
$reported = @{
    Loans = [decimal]'10882.449'; Allowance = [decimal]'134.780'
    Cash = [decimal]'510.531'; Restricted = [decimal]10; TillCash = [decimal]'103.443'; Securities = [decimal]'1980.623'
    OtherInvestments = [decimal]'118.067'; HeldForSale = [decimal]'9.080'
    PPE = [decimal]'193.341'; Boli = [decimal]'298.496'
    Goodwill = [decimal]'838.426'; FiniteIntangibles = [decimal]'121.233'; Servicing = [decimal]'28.777'
    AccruedAssets = [decimal]'247.342' - [decimal]'28.777'
    Deposits = [decimal]'12596.635'; Nib = [decimal]'2818.385'
    OpLiabilities = [decimal]'141.183'; Debt = [decimal]'92.750'; Equity = [decimal]'2234.240'
    Assets = [decimal]'15064.808'; Cet1 = [decimal]'1391.815'; Cet1Ratio = [decimal]'0.113'
}

# 2026 Q4 remainder, followed by full fiscal years 2027 through 2036.
# Note 7 amounts are carried through 2031. Thereafter amounts are paced as judgments.
$finiteAmortization = @(5.838d, 23.019d, 20.361d, 17.457d, 14.703d, 11.882d, 9d, 7d, 6d, 4d, 1.973d)
$servicingAmortization = @(1.587d, 5.994d, 5.624d, 5.181d, 4.594d, 2.118d, 1.5d, 1.0d, 0.75d, 0.30d, 0.129d)
# Loan-mark accretion included in loan yield. First amount covers full Q4 2026.
$loanAccretion = @(7.5d, 23d, 12d, 5d, 2d, 0d, 0d, 0d, 0d, 0d, 0d)
$annualDurbin = [decimal]'8.5'
$cashToDeposits = [decimal]'0.04'
$annualPpeDepRate = [decimal]'0.06725'
$initialCashOpex = [decimal]300
$initialSbc = [decimal]'10.640'
$initialWealth = [decimal]'50.228'
$initialMortgage = [decimal]'14.496'
$initialCard = [decimal]'27.260'
$initialDepositFee = [decimal]'15.632'
$initialOtherFee = [decimal]'25.224'
$baseServicingCreation = [decimal]'5.489'
$newServicingAmortRate = [decimal]'0.16'
$sbcGrowth = [decimal]'0.03'
$taxShieldPerYear = [decimal]'0.15'

# Opening estimate bridges October and November. No unverified repurchase, OCI or principal flow.
$bridge = @{ LoanGrowth = 0.0055d; DepositGrowth = 0.006d; RetainedNetIncome = 44d; Capex = 2.3d; PpeDep = 2.2d }
# December's assumptions apply for one month. Fiscal 2027 inputs apply to Jan–Nov for period 1.
$december = @{
    LoanGrow = .035d; DepGrow = .035d; LoanRate = .0603d; SecRate = .0413d; CashRate = .0372d
    DepRate = .0228d; NibShare = .224d; WealthGrow = .04d; CostGrow = 0d
    CapitalRatio = 0d; LoanLoss = .0006d; AllowanceRatio = .0124d; Workouts = 0d
    CapexRate = .0011d; WorkCapitalAdj = 1d; Tax = .213d
}

$cases = [ordered]@{
    A = @{
        G = .028d; R = .115d
        LoanGrow = @(.043d,.046d,.047d,.043d,.040d,.038d,.035d,.032d,.030d,.028d)
        DepGrow = @(.042d,.044d,.045d,.042d,.040d,.038d,.035d,.032d,.030d,.028d)
        LoanRate = @(.0606d,.0607d,.0607d,.0604d,.0600d,.0596d,.0593d,.0590d,.0587d,.0585d)
        SecRate = @(.0415d,.0415d,.0411d,.0405d,.0397d,.0390d,.0385d,.0380d,.0375d,.0370d)
        CashRate = @(.0365d,.0355d,.0350d,.0345d,.0340d,.0335d,.0330d,.0325d,.0320d,.0315d)
        DepRate = @(.0227d,.0224d,.0222d,.0222d,.0221d,.0221d,.0220d,.0220d,.0220d,.0220d)
        NibShare = @(.225d,.226d,.227d,.228d,.228d,.228d,.228d,.228d,.228d,.228d)
        WealthGrow = @(.055d,.060d,.057d,.050d,.047d,.043d,.040d,.036d,.032d,.028d)
        CostGrow = @(-.012d,.020d,.028d,.032d,.032d,.032d,.031d,.030d,.029d,.028d)
        CapitalRatio = @(.0998d,.099d,.0985d,.098d,.098d,.098d,.098d,.098d,.098d,.098d)
        LoanLoss = @(.0008d,.0010d,.0012d,.0013d,.0014d,.0015d,.0015d,.0015d,.0015d,.0015d)
        AllowanceRatio = @(.0124d,.0122d,.0120d,.0118d,.0116d,.0114d,.0112d,.011d,.011d,.011d)
        Workouts = @(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        CapexRate = @(.00110d,.00111d,.00112d,.00112d,.00111d,.00110d,.00110d,.00109d,.00108d,.00108d)
        WorkCapitalAdj = @(1d,1d,1d,1d,1d,1d,1d,1d,1d,1d)
    }
    B = @{
        G = .023d; R = 0d
        LoanGrow = @(.015d,.008d,.012d,.018d,.022d,.024d,.025d,.025d,.024d,.023d)
        DepGrow = @(-.005d,-.002d,.010d,.018d,.020d,.022d,.0235d,.0245d,.024d,.023d)
        LoanRate = @(.0603d,.0600d,.0595d,.0590d,.0588d,.0586d,.0584d,.0583d,.0582d,.0582d)
        SecRate = @(.0415d,.0415d,.0411d,.0405d,.0397d,.0390d,.0385d,.0380d,.0375d,.0370d)
        CashRate = @(.0365d,.0355d,.0350d,.0345d,.0340d,.0335d,.0330d,.0325d,.0320d,.0315d)
        DepRate = @(.0250d,.0272d,.0285d,.0283d,.0278d,.0275d,.0272d,.0270d,.0268d,.0265d)
        NibShare = @(.218d,.203d,.192d,.187d,.183d,.181d,.180d,.180d,.180d,.180d)
        WealthGrow = @(.017d,.012d,.014d,.017d,.020d,.021d,.022d,.023d,.023d,.023d)
        CostGrow = @(0d,.010d,.020d,.025d,.025d,.025d,.025d,.024d,.024d,.023d)
        CapitalRatio = @(.1015d,.102d,.102d,.101d,.101d,.101d,.101d,.101d,.101d,.101d)
        LoanLoss = @(.0011d,.0014d,.0018d,.0020d,.0020d,.0020d,.0020d,.0020d,.0020d,.0020d)
        AllowanceRatio = @(.0125d,.0127d,.0128d,.0128d,.0128d,.0127d,.0126d,.0125d,.0125d,.0125d)
        Workouts = @(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        CapexRate = @(.00110d,.00104d,.00103d,.00100d,.001d,.001d,.00101d,.00102d,.00102d,.00102d)
        WorkCapitalAdj = @(1d,1d,.99d,.99d,.99d,.99d,.99d,.99d,.99d,.99d)
    }
    C = @{
        G = .025d; R = .105d
        LoanGrow = @(-.020d,-.030d,-.015d,.005d,.015d,.025d,.030d,.030d,.027d,.025d)
        DepGrow = @(.005d,.001d,.010d,.018d,.021d,.0245d,.0265d,.027d,.0265d,.025d)
        LoanRate = @(.0588d,.0578d,.0572d,.0575d,.0578d,.0579d,.0580d,.0580d,.0580d,.0580d)
        SecRate = @(.0415d,.0415d,.0411d,.0405d,.0397d,.0390d,.0385d,.0380d,.0375d,.0370d)
        CashRate = @(.0365d,.0355d,.0350d,.0345d,.0340d,.0335d,.0330d,.0325d,.0320d,.0315d)
        DepRate = @(.0240d,.0250d,.0255d,.0250d,.0247d,.0244d,.0242d,.0240d,.0239d,.0238d)
        NibShare = @(.218d,.209d,.203d,.200d,.200d,.201d,.202d,.203d,.204d,.204d)
        WealthGrow = @(-.025d,-.020d,0d,.012d,.020d,.024d,.027d,.027d,.026d,.025d)
        CostGrow = @(.02d,.010d,.010d,.0175d,.020d,.023d,.025d,.026d,.026d,.025d)
        CapitalRatio = @(.105d,.110d,.112d,.111d,.107d,.105d,.1025d,.101d,.100d,.100d)
        LoanLoss = @(.0075d,.0110d,.0080d,.0050d,.0030d,.0024d,.0022d,.0020d,.0018d,.0017d)
        AllowanceRatio = @(.016d,.017d,.016d,.0145d,.0135d,.0126d,.0123d,.0122d,.0121d,.012d)
        Workouts = @(12d,10d,6d,3d,1d,0d,0d,0d,0d,0d)
        CapexRate = @(.00094d,.00089d,.00089d,.00094d,.00098d,.00102d,.00105d,.00105d,.00105d,.00105d)
        WorkCapitalAdj = @(1.02d,1.03d,1.025d,1.01d,1d,1d,1d,1d,1d,1d)
    }
}
$taxRates = @(.213d,.214d,.215d,.215d,.215d,.215d,.215d,.215d,.215d,.215d)
$liquidation = @{ Cash = 1d; Securities = .97d; NetLoans = .85d; HeldForSale = .85d; Boli = .95d; Other = .75d; Costs = 50d }
$freezePeriod = 3
# Historical book-capital proxy from the 2023 and 2025 annual filings.
$historic = @(
    @{ Year = 'FY2023'; NI = 61.516d; Tax = 25.116d; Pretax = 86.632d; Interest = 15.522d; NetRevenue = 277.488d; StartIC = 1514.871d; EndIC = 1205.937d },
    @{ Year = 'FY2024'; NI = 124.059d; Tax = 31.070d; Pretax = 155.129d; Interest = 8.726d; NetRevenue = 350.332d; StartIC = 1205.937d; EndIC = 1334.285d },
    @{ Year = 'FY2025'; NI = 150.686d; Tax = 36.271d; Pretax = 186.957d; Interest = 7.606d; NetRevenue = 392.040d; StartIC = 1334.285d; EndIC = 1392.522d }
)
$ErrorActionPreference = 'Stop'

# Known test before turning modeled leverage and discount inputs into calculations.
$testGrowth = 1d * 1.10d * 1.10d
if (121d / $testGrowth -ne 100d -or (100d + 38d - 30d) -ne 108d) { throw 'Decimal arithmetic check failed.' }
$discountRate = $treasury + $equityRiskPremium
$leverage = $reported.Debt / ($reported.Equity + $reported.Debt)
$rwaScale = ($reported.Cet1 / $reported.Cet1Ratio) / $reported.Loans
$cet1Adjustment = $reported.Cet1 - ($reported.Equity - $reported.Goodwill - $reported.FiniteIntangibles)

function Get-TotalAssets($Balances) {
    $Balances.Loans - $Balances.Allowance + $Balances.Cash + $Balances.Securities + $Balances.OtherInvestments +
        $Balances.HeldForSale + $Balances.PPE + $Balances.Boli + $Balances.Goodwill + $Balances.FiniteIntangibles +
        $Balances.Servicing + $Balances.AccruedAssets
}
function Get-OperatingCapital($Balances) {
    (Get-TotalAssets $Balances) - $Balances.Deposits - $Balances.OpLiabilities
}
function Get-Average([decimal]$First, [decimal]$Last) { ($First + $Last) / 2d }
function Assert-Near([decimal]$Actual, [decimal]$Expected, [string]$Check) {
    if ([math]::Abs($Actual - $Expected) -gt .00000001d) { throw "$Check mismatch: $Actual vs $Expected" }
}

Assert-Near (Get-TotalAssets $reported) $reported.Assets 'Filed assets'
Assert-Near (Get-OperatingCapital $reported) ($reported.Equity + $reported.Debt) 'Filed liabilities and equity'
$opening = $reported.Clone()
$opening.Loans *= 1d + $bridge.LoanGrowth
$opening.Allowance *= 1d + $bridge.LoanGrowth
foreach ($field in 'Deposits','Nib','Cash','Restricted','OtherInvestments','HeldForSale','Boli','AccruedAssets','OpLiabilities') {
    $opening[$field] *= 1d + $bridge.DepositGrowth
}
$opening.PPE += $bridge.Capex - $bridge.PpeDep
$opening.FiniteIntangibles -= $finiteAmortization[0] * 2d / 3d
$opening.LegacyServicing = $reported.Servicing - ($servicingAmortization[0] * 2d / 3d)
$opening.NewServicing = $baseServicingCreation / 6d
$opening.Servicing = $opening.LegacyServicing + $opening.NewServicing
$opening.Equity += $bridge.RetainedNetIncome
$opening.Securities += $opening.Equity + $opening.Debt - (Get-OperatingCapital $opening)
$opening.Assets = Get-TotalAssets $opening
$opening.WealthRun = $initialWealth
$opening.CashOpexRun = $initialCashOpex
$opening.SbcRun = $initialSbc
$december.CapitalRatio = ($opening.Equity + $opening.Debt - $opening.Goodwill - $opening.FiniteIntangibles) /
    ($opening.Assets - $opening.Goodwill - $opening.FiniteIntangibles)

function Invoke-OperatingStep($Start, $Assumptions, [decimal]$Months, [decimal]$FiniteAmort, [decimal]$LegacyServicingAmort,
    [decimal]$Accretion, [decimal]$CoveredMonths, [decimal]$TaxShield, [decimal]$InterestBase) {
    $yearFraction = $Months / 12d
    $end = $Start.Clone()
    $end.Loans *= 1d + $Assumptions.LoanGrow * $yearFraction
    $end.Deposits *= 1d + $Assumptions.DepGrow * $yearFraction
    $end.Nib = $end.Deposits * $Assumptions.NibShare
    $end.Allowance = $end.Loans * $Assumptions.AllowanceRatio
    $depositScale = $end.Deposits / $reported.Deposits
    $loanScale = $end.Loans / $reported.Loans
    $end.Restricted = $reported.Restricted * $depositScale
    $end.Cash = $end.Restricted + $end.Deposits * $cashToDeposits
    foreach ($field in 'OtherInvestments','Boli','OpLiabilities') { $end[$field] = $reported[$field] * $depositScale }
    $end.HeldForSale = $reported.HeldForSale * $loanScale
    $end.AccruedAssets = $reported.AccruedAssets * $depositScale * $Assumptions.WorkCapitalAdj

    $avgLoans = Get-Average $Start.Loans $end.Loans
    $avgDeposits = Get-Average $Start.Deposits $end.Deposits
    $capex = $Assumptions.CapexRate * $avgDeposits * $yearFraction
    $ppeDep = $Start.PPE * $annualPpeDepRate * $yearFraction
    $end.PPE += $capex - $ppeDep
    $end.FiniteIntangibles -= $FiniteAmort

    $servicingCreated = $baseServicingCreation * ($avgLoans / $reported.Loans) * $yearFraction
    $legacyAmort = [math]::Min($LegacyServicingAmort, [decimal]$Start.LegacyServicing)
    $newAmort = ($Start.NewServicing + $servicingCreated / 2d) * $newServicingAmortRate * $yearFraction
    $newAmort = [math]::Min($newAmort, $Start.NewServicing + $servicingCreated)
    $servicingAmort = $legacyAmort + $newAmort
    $end.LegacyServicing -= $legacyAmort
    $end.NewServicing += $servicingCreated - $newAmort
    $end.Servicing = $end.LegacyServicing + $end.NewServicing

    # Treasury and securities absorb operating funds left after lending and the tangible capital target.
    $tangibleAssets = ($end.Deposits + $end.OpLiabilities) / (1d - $Assumptions.CapitalRatio)
    $end.Assets = $tangibleAssets + $end.Goodwill + $end.FiniteIntangibles
    $end.Securities += $end.Assets - (Get-TotalAssets $end)
    if ($end.Securities -lt 0d -or $end.FiniteIntangibles -lt -.000001d) { throw 'A forecast asset balance is negative.' }

    $avgNib = Get-Average $Start.Nib $end.Nib
    $loanInterest = $avgLoans * $Assumptions.LoanRate * $yearFraction + $Accretion
    $securityInterest = (Get-Average $Start.Securities $end.Securities) * $Assumptions.SecRate * $yearFraction
    $startEarningCash = $Start.Cash - $Start.Restricted - $reported.TillCash * $Start.Deposits / $reported.Deposits
    $endEarningCash = $end.Cash - $end.Restricted - $reported.TillCash * $depositScale
    $earningCash = Get-Average $startEarningCash $endEarningCash
    $cashInterest = $earningCash * $Assumptions.CashRate * $yearFraction
    $depositInterest = ($avgDeposits - $avgNib) * $Assumptions.DepRate * $yearFraction
    $nii = $loanInterest + $securityInterest + $cashInterest - $depositInterest

    $end.WealthRun *= 1d + $Assumptions.WealthGrow * $yearFraction
    $wealth = (Get-Average $Start.WealthRun $end.WealthRun) * $yearFraction
    $mortgage = $initialMortgage * $avgLoans / $reported.Loans * $yearFraction
    $depositFee = $initialDepositFee * $avgNib / $reported.Nib * $yearFraction
    $card = ($initialCard * $yearFraction - $annualDurbin * $CoveredMonths / 12d) * $avgDeposits / $reported.Deposits
    $otherFee = $initialOtherFee * $avgDeposits / $reported.Deposits * $yearFraction
    $fee = $wealth + $mortgage + $depositFee + $card + $otherFee
    $revenue = $nii + $fee

    $end.CashOpexRun *= 1d + $Assumptions.CostGrow * $yearFraction
    $end.SbcRun *= 1d + $sbcGrowth * $yearFraction
    $sbc = (Get-Average $Start.SbcRun $end.SbcRun) * $yearFraction
    $opex = (Get-Average $Start.CashOpexRun $end.CashOpexRun) * $yearFraction + $sbc + $ppeDep +
        $FiniteAmort + $Assumptions.Workouts * $yearFraction
    $chargeOff = $avgLoans * $Assumptions.LoanLoss * $yearFraction
    $credit = $chargeOff + $end.Allowance - $Start.Allowance
    $operatingIncome = $revenue - $opex - $credit
    $interest = $InterestBase * $debtRate * $yearFraction
    $tax = ($operatingIncome - $interest) * $Assumptions.Tax - $TaxShield
    $netIncome = $operatingIncome - $interest - $tax

    $dAndA = $ppeDep + $FiniteAmort + $servicingAmort
    $workingCapital = ($end.AccruedAssets - $end.OpLiabilities) - ($Start.AccruedAssets - $Start.OpLiabilities)
    $otherInvestment = $servicingCreated - ($end.Deposits - $Start.Deposits) - ($end.Allowance - $Start.Allowance)
    foreach ($field in 'Loans','Securities','Cash','OtherInvestments','HeldForSale','Boli') {
        $otherInvestment += $end[$field] - $Start[$field]
    }
    $netInvestment = $capex - $dAndA + $workingCapital + $otherInvestment
    Assert-Near $netInvestment ((Get-OperatingCapital $end) - (Get-OperatingCapital $Start)) 'Operating capital roll'
    $borrowing = $leverage * $netInvestment
    $ownerCash = $netIncome - $netInvestment + $borrowing
    $end.Debt += $borrowing
    $end.Equity += $netIncome - $ownerCash
    Assert-Near (Get-TotalAssets $end) ($end.Deposits + $end.OpLiabilities + $end.Debt + $end.Equity) 'Balance sheet'

    @{
        End = $end; LoanInterest = $loanInterest; SecurityInterest = $securityInterest; CashInterest = $cashInterest
        DepositInterest = $depositInterest; NII = $nii; Wealth = $wealth; Mortgage = $mortgage
        DepositFee = $depositFee; Card = $card; OtherFee = $otherFee; Fee = $fee; Revenue = $revenue
        OpEx = $opex; SBC = $sbc; Accretion = $Accretion; Provision = $credit; OperatingIncome = $operatingIncome
        Interest = $interest; Tax = $tax; TaxShield = $TaxShield; TaxRate = $Assumptions.Tax; NetIncome = $netIncome
        DA = $dAndA; Capex = $capex; WC = $workingCapital; Other = $otherInvestment
        NetInvestment = $netInvestment; Borrowing = $borrowing; CashFlow = $ownerCash
    }
}

function Get-Forecast($Case) {
    $dec = Invoke-OperatingStep $opening $december 1d ($finiteAmortization[0] / 3d) ($servicingAmortization[0] / 3d) ($loanAccretion[0] / 3d) 0d 0d $opening.Debt
    $start = $dec.End
    $flows = @()
    for ($period = 1; $period -le 10; $period++) {
        $inputIndex = $period - 1
        $assumptions = @{}
        foreach ($key in $Case.Keys) {
            if ($key -in 'G','R') { continue }
            $assumptions[$key] = $Case[$key][$inputIndex]
        }
        $assumptions.Tax = $taxRates[$inputIndex]
        $shield = if ($period -le 4) { $taxShieldPerYear } else { 0d }
        if ($period -eq 1) {
            $janNov = Invoke-OperatingStep $start $assumptions 11d ($finiteAmortization[1] * 11d / 12d) ($servicingAmortization[1] * 11d / 12d) ($loanAccretion[1] * 11d / 12d) 5d ($shield * 11d / 12d) $opening.Debt
            $flow = $janNov.Clone()
            foreach ($key in $dec.Keys) {
                if ($key -in 'End','TaxRate') { continue }
                $flow[$key] += $dec[$key]
            }
            $flow.TaxRate = ($december.Tax + 11d * $assumptions.Tax) / 12d
        } else {
            $finite = ($finiteAmortization[$inputIndex] + 11d * $finiteAmortization[$period]) / 12d
            $servicing = ($servicingAmortization[$inputIndex] + 11d * $servicingAmortization[$period]) / 12d
            $accretion = ($loanAccretion[$inputIndex] + 11d * $loanAccretion[$period]) / 12d
            $flow = Invoke-OperatingStep $start $assumptions 12d $finite $servicing $accretion 12d $shield $start.Debt
        }
        $flow.Period = $period
        $flows += $flow
        $start = $flow.End
    }
    @{ Flows = $flows; December = $dec; JanNov = $janNov }
}

function Get-Valuation($Forecast, $Case, [decimal]$Rate, [bool]$NoBorrow, [bool]$Freeze) {
    $rNew = if ($Case.R -eq 0d) { $Rate } else { $Case.R }
    if ($Rate -le $Case.G -or $rNew -lt $Rate) { throw 'Terminal rate assumptions are inconsistent.' }
    $pvExplicit = 0d
    $debt = $opening.Debt
    $factor = 1d
    $anchor = $Forecast.Flows[$freezePeriod - 1]
    $cashSchedule = @()
    foreach ($flow in $Forecast.Flows) {
        $factor *= 1d + $Rate
        $operatingIncome = $flow.OperatingIncome
        $netInvestment = $flow.NetInvestment
        if ($Freeze -and $flow.Period -gt $freezePeriod) {
            $scale = $flow.Revenue / $anchor.Revenue
            $operatingIncome = $anchor.OperatingIncome * $scale
            $netInvestment = ($anchor.Capex - $anchor.DA + $anchor.WC) * $scale + $flow.Other
        }
        $interest = $debt * $debtRate
        $income = ($operatingIncome - $interest) * (1d - $flow.TaxRate) + $flow.TaxShield
        $netBorrowing = if ($NoBorrow) { 0d } else { $netInvestment * $leverage }
        $cash = $income - $netInvestment + $netBorrowing
        $cashSchedule += $cash
        $pvExplicit += $cash / $factor
        $debt += $netBorrowing
    }
    $last = $Forecast.Flows[9]
    $p11Nopat = $operatingIncome * (1d + $Case.G) * (1d - $last.TaxRate)
    $p11Ni = $p11Nopat - $debt * $debtRate * (1d - $last.TaxRate)
    $p11Investment = ($Case.G / $rNew) * $p11Nopat
    $p11Borrow = if ($NoBorrow) { 0d } else { $p11Investment * $leverage }
    $p11Cash = $p11Ni - $p11Investment + $p11Borrow
    $terminal = $p11Cash / ($Rate - $Case.G)
    $pvTerminal = $terminal / $factor
    $value = $pvExplicit + $pvTerminal + $excessAssets
    @{
        Explicit = $pvExplicit; PVTerminal = $pvTerminal; Terminal = $terminal; Equity = $value
        Raw = $value / $shares; ShareValue = [math]::Max(0d, $value / $shares)
        R = $rNew; ReinvestmentRate = $Case.G / $rNew
        P11Nopat = $p11Nopat; P11NetIncome = $p11Ni; P11Investment = $p11Investment
        P11Borrow = $p11Borrow; P11Cash = $p11Cash; CashSchedule = $cashSchedule
    }
}

function Write-Row([object[]]$Values, [string]$Pattern = '0.00') {
    ($Values | ForEach-Object {
        if ($_ -is [decimal]) { $_.ToString($Pattern, [cultureinfo]::InvariantCulture) } else { $_ }
    }) -join ' | '
}

Write-Row @('r', $discountRate, 'L', $leverage, 'opening capital', (Get-OperatingCapital $opening), 'excess assets', $excessAssets) '0.0000000000'
Write-Row @('Sep and Nov cash', $reported.Cash, $opening.Cash, 'AFS', $reported.Securities, $opening.Securities,
    'total assets', $reported.Assets, $opening.Assets, 'equity', $reported.Equity, $opening.Equity) '0.000'
Write-Row @('Opening Nov detail', $opening.Loans, $opening.Allowance, $opening.Deposits, $opening.OpLiabilities,
    $opening.Debt, $opening.PPE, $opening.FiniteIntangibles, $opening.Servicing, $opening.AccruedAssets) '0.000'

foreach ($year in $historic) {
    $avgCapital = Get-Average $year.StartIC $year.EndIC
    $nopat = $year.NI + $year.Interest * (1d - $year.Tax / $year.Pretax)
    $margin = ($year.Pretax + $year.Interest) / ($year.NetRevenue + $year.Interest)
    Write-Row @('Historical ROIC and operating margin', $year.Year, $nopat, $avgCapital, (100d * $nopat / $avgCapital), (100d * $margin))
}

Assert-Near (($probabilities.Values | ForEach-Object -Begin { $sum = 0d } -Process { $sum += $_ } -End { $sum })) 1d 'Probability total'
$weighted = 0d
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $forecast = Get-Forecast $case
    $value = Get-Valuation $forecast $case $discountRate $false $false
    $downRate = Get-Valuation $forecast $case ($discountRate - .01d) $false $false
    $upRate = Get-Valuation $forecast $case ($discountRate + .01d) $false $false
    $unlevered = Get-Valuation $forecast $case $discountRate $true $false
    $frozen = Get-Valuation $forecast $case $discountRate $false $true
    $weighted += $value.ShareValue * $probabilities[$id]

    "$id P&L and cash | P, net interest, fees, revenue, opex, SBC, provision, operating income, margin%, interest, tax, NI, DA, capex, WC, other, borrow, OCF"
    foreach ($f in $forecast.Flows) {
        Assert-Near $f.CashFlow $value.CashSchedule[$f.Period - 1] 'DF valuation cash flow'
        Write-Row @($f.Period, $f.NII, $f.Fee, $f.Revenue, $f.OpEx, $f.SBC, $f.Provision, $f.OperatingIncome,
            (100d * $f.OperatingIncome / $f.Revenue), $f.Interest, $f.Tax, $f.NetIncome, $f.DA, $f.Capex, $f.WC, $f.Other, $f.Borrowing, $f.CashFlow)
    }
    "$id balance sheets | P, gross loans, allowance, cash, securities, other tangible, goodwill+finite, assets, deposits, op liab, debt, common equity, est. CET1%"
    foreach ($f in $forecast.Flows) {
        $b = $f.End
        $other = $b.OtherInvestments + $b.HeldForSale + $b.PPE + $b.Boli + $b.Servicing + $b.AccruedAssets
        $cet1 = ($b.Equity - $b.Goodwill - $b.FiniteIntangibles + $cet1Adjustment) / ($b.Loans * $rwaScale)
        Write-Row @($f.Period, $b.Loans, $b.Allowance, $b.Cash, $b.Securities, $other, ($b.Goodwill + $b.FiniteIntangibles),
            $b.Assets, $b.Deposits, $b.OpLiabilities, $b.Debt, $b.Equity, (100d * $cet1))
    }
    "$id supplemental | P, loan interest, security+cash interest, deposit interest, wealth, mortgage, service fees, card fees, other fees, accretion"
    foreach ($f in $forecast.Flows) {
        Write-Row @($f.Period, $f.LoanInterest, ($f.SecurityInterest + $f.CashInterest), $f.DepositInterest,
            $f.Wealth, $f.Mortgage, $f.DepositFee, $f.Card, $f.OtherFee, $f.Accretion)
    }
    foreach ($part in 'December','JanNov') {
        $f = $forecast[$part]
        Write-Row @($id, $part, 'NII', $f.NII, 'fees', $f.Fee, 'revenue', $f.Revenue, 'operating', $f.OperatingIncome,
            'NI', $f.NetIncome, 'investment', $f.NetInvestment, 'OCF', $f.CashFlow)
    }
    $p9 = $forecast.Flows[8]
    $p10 = $forecast.Flows[9]
    Write-Row @($id, 'P10 revenue growth%', (100d * ($p10.Revenue / $p9.Revenue - 1d)),
        'P10 capex/rev%', (100d * $p10.Capex / $p10.Revenue), 'P10 provision/rev%', (100d * $p10.Provision / $p10.Revenue))
    $f = $forecast.Flows[$freezePeriod - 1]
    Write-Row @($id, 'P3 freeze ratios%', (100d * $f.OperatingIncome / $f.Revenue), (100d * $f.Capex / $f.Revenue),
        (100d * $f.DA / $f.Revenue), (100d * $f.WC / $f.Revenue))
    Write-Row @($id, 'terminal', 'g%', (100d * $case.G), 'R%', (100d * $value.R), 'reinvestment%', (100d * $value.ReinvestmentRate),
        'NOPAT', $value.P11Nopat, 'NI', $value.P11NetIncome, 'net invest', $value.P11Investment, 'borrow', $value.P11Borrow, 'OCF', $value.P11Cash,
        'TV', $value.Terminal, 'PV explicit', $value.Explicit, 'PV terminal', $value.PVTerminal, 'equity', $value.Equity, 'raw/share', $value.Raw, 'floor/share', $value.ShareValue)
    Write-Row @($id, 'sensitivities', $downRate.ShareValue, $upRate.ShareValue, $unlevered.ShareValue, $frozen.ShareValue) '0.00'
}

$recoverable = $opening.Cash * $liquidation.Cash + $opening.Securities * $liquidation.Securities +
    ($opening.Loans - $opening.Allowance) * $liquidation.NetLoans + $opening.HeldForSale * $liquidation.HeldForSale +
    $opening.Boli * $liquidation.Boli + ($opening.PPE + $opening.AccruedAssets + $opening.OtherInvestments) * $liquidation.Other
$claims = $opening.Deposits + $opening.OpLiabilities + $opening.Debt + $liquidation.Costs
$rawRecovery = $recoverable - $claims
$breakEvenLoanRecovery = $liquidation.NetLoans - $rawRecovery / ($opening.Loans - $opening.Allowance)
$distressedValue = [math]::Max(0d, $rawRecovery) / (1d + $discountRate) / $shares
$weighted += $distressedValue * $probabilities.D
Write-Row @('D', 'realizations', $recoverable, 'claims and costs', $claims, 'raw recovery', $rawRecovery, 'PV raw/share',
    ($rawRecovery / (1d + $discountRate) / $shares), 'floor/share', $distressedValue, 'break-even net loan recovery%', (100d * $breakEvenLoanRecovery))
Write-Row @('Weighted value per share', $weighted) '0.0000'
