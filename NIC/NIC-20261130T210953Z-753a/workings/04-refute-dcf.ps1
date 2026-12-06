# Refute uses published model driver literals and independently reconstructs the forecast.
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
# December's assumptions apply for one month. Fiscal 2027 inputs apply to January to November for period 1.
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

# Primary statement columns below are FY2025, 9M2026, and 9M2025 in USD millions.
$sourceRows = [ordered]@{
    InterestIncome = @(470.950d,559.469d,350.712d)
    InterestExpense = @(164.477d,166.209d,125.133d)
    NoninterestIncome = @(85.567d,93.773d,62.475d)
    NoninterestExpense = @(200.833d,304.857d,147.794d)
    Credit = @(4.250d,9.500d,3.500d)
    Tax = @(36.271d,36.851d,26.398d)
    DAA = @(14.988d,4.501d,10.981d)
    IntangibleAmort = @(5.740d,16.211d,4.447d)
    ServicingAmort = @(4.336d,4.365d,3.095d)
    EquipmentCashUse = @(1.768d,10.987d,1.003d)
    OtherAssetCashChange = @(-5.195d,16.608d,-2.254d)
    OtherLiabCashChange = @(3.038d,3.157d,9.829d)
    SBC = @(7.340d,12.989d,5.278d)
    LoanCashUse = @(206.713d,36.731d,245.485d)
    DepositCashIn = @(327.087d,-77.306d,207.781d)
    MSRCreated = @(3.771d,3.944d,2.226d)
    NetAcquisitionCashIn = @(0d,165.640d,0d)
    NetBranchSaleCashIn = @(0d,26.056d,0d)
    CoreNI = @(151.324d,184.372d,109.765d)
}
$q3ReportedNII = 142.230d
$q3FinancingInterest = 1.312d
$q3FeeIncome = 32.200d
$q3NetIncome = 63.728d
$q3CoreNetIncome = 67.790d
$q3SepBasicShares = 20.845434d
$q3OctBasicShares = 20.789055d
$q3DilutedAverage = 21.542491d
$q3BasicAverage = 20.934161d
$oldNationalAdjustedQuarterIncome = 249.713d
$oldNationalAverageCommonEquity = 8311.725d
$buseyAdjustedNineMonthIncome = 170.328d
$buseyAverageCommonEquity = 2191.883d
$unfundedReserve = 8.4d  # September 10-Q Note 6.
$intangibleTaxRate = .21d  # Joint proxy pro forma Note 3(H).
$decemberDividend = .36d  # October 20 Form 8-K Item 7.01, payable December 15.
$octNovFinInt = 2d / 3d * $finiteAmortization[0]
$octNovMsrAmort = 2d / 3d * $servicingAmortization[0]
$ErrorActionPreference = 'Stop'

function Check-Near([decimal]$First, [decimal]$Second, [string]$Name) {
    if ([math]::Abs($First - $Second) -gt .00000001d) { throw "Audit check failed for $Name. $First vs $Second." }
}
$smallFactor = 1d
$smallFactor *= 1.10d
$smallFactor *= 1.10d
Check-Near (121d / $smallFactor) 100d 'compound discount'
$rate = $treasury + $equityRiskPremium
$sum = 0d
foreach ($probability in $probabilities.Values) { $sum += $probability }
Check-Near $sum 1d 'probabilities'
Check-Near ($q3OctBasicShares + $q3DilutedAverage - $q3BasicAverage) $shares 'share proxy'
$L = $reported.Debt / ($reported.Equity + $reported.Debt)

$ttm = [ordered]@{}
foreach ($item in $sourceRows.GetEnumerator()) {
    $ttm[$item.Key] = $item.Value[0] - $item.Value[2] + $item.Value[1]
}
$ttm.NII = $ttm.InterestIncome - $ttm.InterestExpense
$ttm.Revenue = $ttm.NII + $ttm.NoninterestIncome
$ttm.PPNR = $ttm.Revenue - $ttm.NoninterestExpense
$ttm.Pretax = $ttm.PPNR - $ttm.Credit
$ttm.NetIncome = $ttm.Pretax - $ttm.Tax
$ttm.WC = -$ttm.OtherAssetCashChange - $ttm.OtherLiabCashChange
Check-Near $ttm.NetIncome 176.149d 'reported TTM net income'

# Asset vector uses positive allowance separately. Other assets keep the same components as the filed balance sheet.
function Sum-Assets($Sheet) {
    $sum = 0d
    foreach ($item in 'Loans','Cash','Securities','OtherInvestments','HeldForSale','PPE','Boli','Goodwill',
        'FiniteIntangibles','AccruedAssets','Legacy','NewMSR') { $sum += $Sheet[$item] }
    $sum - $Sheet.Allowance
}
function Net-Capital($Sheet) {
    (Sum-Assets $Sheet) - $Sheet.Deposits - $Sheet.OpLiabilities
}
function Mid($Old, $New, [string]$Key) { ($Old[$Key] + $New[$Key]) / 2d }

$source = $reported.Clone()
$source.Legacy = $reported.Servicing
$source.NewMSR = 0d
Check-Near (Sum-Assets $source) $reported.Assets 'filed assets'
Check-Near (Net-Capital $source) ($reported.Equity + $reported.Debt) 'filed liabilities and equity'
$nov = $source.Clone()
$nov.Deposits = $reported.Deposits * (1d + $bridge.DepositGrowth)
$nov.Loans = $reported.Loans * (1d + $bridge.LoanGrowth)
$nov.Allowance = $reported.Allowance * ($nov.Loans / $reported.Loans)
foreach ($field in 'Nib','Cash','Restricted','OtherInvestments','HeldForSale','Boli','AccruedAssets','OpLiabilities') {
    $nov[$field] = $source[$field] * ($nov.Deposits / $reported.Deposits)
}
$nov.PPE = $reported.PPE + $bridge.Capex - $bridge.PpeDep
$nov.FiniteIntangibles = $reported.FiniteIntangibles - $octNovFinInt
$nov.Legacy = $reported.Servicing - $octNovMsrAmort
$nov.NewMSR = $baseServicingCreation * 2d / 12d
$nov.Equity = $reported.Equity + $bridge.RetainedNetIncome
$nov.Securities = $nov.Equity + $nov.Debt + $nov.Deposits + $nov.OpLiabilities -
    (Sum-Assets $nov) + $nov.Securities
$nov.WealthRun = $initialWealth
$nov.CashCostRun = $initialCashOpex
$nov.SbcRun = $initialSbc
$novDTL = $nov.FiniteIntangibles * $intangibleTaxRate
$december.CapitalRatio = ($nov.Equity + $nov.Debt - $nov.Goodwill - $nov.FiniteIntangibles) /
    ((Sum-Assets $nov) - $nov.Goodwill - $nov.FiniteIntangibles)

function Get-DatesAndDrivers($Case) {
    [pscustomobject]@{
        Period = 1; Fraction = 1d / 12d; Input = $december; Finite = $finiteAmortization[0] / 3d
        LegacyAmort = $servicingAmortization[0] / 3d; Accretion = $loanAccretion[0] / 3d; CapMonths = 0d; TaxRelief = 0d
    }
    for ($i = 0; $i -lt 10; $i++) {
        $driver = @{ Tax = $taxRates[$i] }
        foreach ($key in $Case.Keys) {
            if ($key -ne 'G' -and $key -ne 'R') { $driver[$key] = $Case[$key][$i] }
        }
        $fraction = 1d
        $taxRelief = if ($i -lt 4) { $taxShieldPerYear } else { 0d }
        if ($i -eq 0) {
            $fraction = 11d / 12d
            $finite = $finiteAmortization[1] * $fraction
            $legacy = $servicingAmortization[1] * $fraction
            $accretion = $loanAccretion[1] * $fraction
            $capMonths = 5d
            $taxRelief *= $fraction
        } else {
            $finite = $finiteAmortization[$i] / 12d + 11d / 12d * $finiteAmortization[$i + 1]
            $legacy = $servicingAmortization[$i] / 12d + 11d / 12d * $servicingAmortization[$i + 1]
            $accretion = $loanAccretion[$i] / 12d + 11d / 12d * $loanAccretion[$i + 1]
            $capMonths = 12d
        }
        [pscustomobject]@{
            Period = $i + 1; Fraction = $fraction; Input = $driver; Finite = $finite
            LegacyAmort = $legacy; Accretion = $accretion; CapMonths = $capMonths; TaxRelief = $taxRelief
        }
    }
}

function Get-OperatingLedger($Case, [bool]$Commitments, [bool]$TaxRunoff) {
    $prior = $nov.Clone()
    $buckets = @{}
    foreach ($part in (Get-DatesAndDrivers $Case)) {
        $u = $part.Input
        $f = $part.Fraction
        $next = $prior.Clone()
        $next.Loans = $prior.Loans * (1d + $f * $u.LoanGrow)
        $next.Deposits = $prior.Deposits * (1d + $f * $u.DepGrow)
        $next.Allowance = $next.Loans * $u.AllowanceRatio
        $next.Nib = $next.Deposits * $u.NibShare
        $dScale = $next.Deposits / $reported.Deposits
        foreach ($name in 'OtherInvestments','Boli','Restricted','OpLiabilities') { $next[$name] = $reported[$name] * $dScale }
        $next.AccruedAssets = $reported.AccruedAssets * $dScale * $u.WorkCapitalAdj
        $next.HeldForSale = $reported.HeldForSale * ($next.Loans / $reported.Loans)
        $next.Cash = $next.Deposits * $cashToDeposits + $next.Restricted
        $next.WealthRun = $prior.WealthRun * (1d + $f * $u.WealthGrow)
        $next.CashCostRun = $prior.CashCostRun * (1d + $f * $u.CostGrow)
        $next.SbcRun = $prior.SbcRun * (1d + $f * $sbcGrowth)

        $avgLoans = Mid $prior $next 'Loans'
        $avgDeps = Mid $prior $next 'Deposits'
        $avgNib = Mid $prior $next 'Nib'
        $capex = $f * $u.CapexRate * $avgDeps
        $pDep = $f * $annualPpeDepRate * $prior.PPE
        $next.PPE = $prior.PPE + $capex - $pDep
        $next.FiniteIntangibles = $prior.FiniteIntangibles - $part.Finite
        $servCreate = $f * $baseServicingCreation * ($avgLoans / $reported.Loans)
        $oldAmort = [math]::Min([decimal]$prior.Legacy, [decimal]$part.LegacyAmort)
        $newAmort = [math]::Min(($prior.NewMSR + $servCreate),
            ($f * $newServicingAmortRate * ($prior.NewMSR + $servCreate / 2d)))
        $next.Legacy = $prior.Legacy - $oldAmort
        $next.NewMSR = $prior.NewMSR + $servCreate - $newAmort
        $fullDA = $pDep + $part.Finite + $oldAmort + $newAmort

        # Use model's core operating asset schedule. The audit's DTL bridge is a separate tax-related accrual.
        $assetPlan = ($next.Deposits + $next.OpLiabilities) / (1d - $u.CapitalRatio) + $next.Goodwill + $next.FiniteIntangibles
        $next.Securities = $assetPlan - (Sum-Assets $next) + $next.Securities
        $deferredAdjustment = 0d
        if ($TaxRunoff) {
            $deferredAdjustment = $novDTL * ($next.Deposits / $nov.Deposits) * $u.WorkCapitalAdj -
                $next.FiniteIntangibles * $intangibleTaxRate
            $next.AccruedAssets += $deferredAdjustment
        }

        $loanIncome = $avgLoans * $f * $u.LoanRate + $part.Accretion
        $cashIncome = $f * $u.CashRate * ((Mid $prior $next 'Cash') - (Mid $prior $next 'Restricted') - $avgDeps *
            $reported.TillCash / $reported.Deposits)
        $afsIncome = $f * $u.SecRate * (Mid $prior $next 'Securities')
        $interestOnDeposits = $f * $u.DepRate * ($avgDeps - $avgNib)
        $feeMortgage = $f * $initialMortgage * $avgLoans / $reported.Loans
        $feeWealth = $f * (Mid $prior $next 'WealthRun')
        $feeDeposit = $f * $initialDepositFee * $avgNib / $reported.Nib
        $feeCards = ($f * $initialCard - $part.CapMonths / 12d * $annualDurbin) * $avgDeps / $reported.Deposits
        $feeOther = $f * $initialOtherFee * $avgDeps / $reported.Deposits
        $feeIncome = $feeWealth + $feeMortgage + $feeDeposit + $feeCards + $feeOther
        $nii = $loanIncome + $cashIncome + $afsIncome - $interestOnDeposits
        $sbc = $f * (Mid $prior $next 'SbcRun')
        $opex = $f * ((Mid $prior $next 'CashCostRun') + $u.Workouts) + $sbc + $pDep + $part.Finite
        $unfundedChange = if ($Commitments) { $unfundedReserve * ($next.Deposits - $prior.Deposits) / $reported.Deposits } else { 0d }
        $credit = $f * $avgLoans * $u.LoanLoss + ($next.Allowance - $prior.Allowance) + $unfundedChange

        $wc = ($next.AccruedAssets - $prior.AccruedAssets) - ($next.OpLiabilities - $prior.OpLiabilities)
        $coreCapitalChange = (Net-Capital $next) - (Net-Capital $prior)
        $cashInv = $servCreate + $prior.Deposits - $next.Deposits + $prior.Allowance - $next.Allowance
        foreach ($name in 'Loans','Cash','Securities','OtherInvestments','HeldForSale','Boli') {
            $cashInv += $next[$name] - $prior[$name]
        }
        Check-Near $coreCapitalChange ($capex - $fullDA + $wc + $cashInv) 'independent working capital and asset flow'
        Check-Near (Sum-Assets $next) ($assetPlan + $deferredAdjustment) 'asset total'
        if ((Sum-Assets $next) -le 0d -or $next.Securities -lt 0d) { throw 'Invalid operating assets.' }

        if (!$buckets.ContainsKey($part.Period)) {
            $buckets[$part.Period] = @{
                Revenue = 0d; NII = 0d; Fees = 0d; OpEx = 0d; Provision = 0d; SBC = 0d; DA = 0d; Capex = 0d
                WC = 0d; Other = 0d; Investment = 0d; TaxRelief = 0d; Unfunded = 0d
            }
        }
        $year = $buckets[$part.Period]
        $year.Revenue += $nii + $feeIncome
        $year.NII += $nii
        $year.Fees += $feeIncome
        $year.OpEx += $opex
        $year.SBC += $sbc
        $year.Provision += $credit
        $year.DA += $fullDA
        $year.Capex += $capex
        $year.WC += $wc
        $year.Other += $cashInv
        $year.Investment += $coreCapitalChange
        $year.TaxRelief += $part.TaxRelief
        $year.Unfunded += $unfundedChange
        $year.Rate = $u.Tax
        $year.End = $next
        if ($part.Period -eq 1 -and $part.Fraction -lt .1d) {
            $year.DecRevenue = $nii + $feeIncome
            $year.DecNI = ($nii + $feeIncome - $opex - $credit - $nov.Debt * $debtRate * $f) * (1d - $u.Tax)
        }
        $prior = $next
    }
    foreach ($i in 1..10) { $buckets[$i] }
}

function Price-Path($Ledger, $Case, [decimal]$CostOfEquity, [bool]$NoNewDebt, [bool]$Freeze) {
    $debt = $nov.Debt
    $equity = $nov.Equity
    $capital = $equity + $debt
    $multiplier = 1d
    $pvFlows = 0d
    $history = @()
    $snap = $Ledger[$freezePeriod - 1]
    $fixedMargin = ($snap.Revenue - $snap.OpEx - $snap.Provision) / $snap.Revenue
    $fixedNetPhysical = ($snap.Capex - $snap.DA + $snap.WC) / $snap.Revenue
    for ($i = 0; $i -lt $Ledger.Count; $i++) {
        $year = $Ledger[$i]
        $op = $year.Revenue - $year.OpEx - $year.Provision
        $investment = $year.Investment
        if ($Freeze -and $i -ge $freezePeriod) {
            $op = $year.Revenue * $fixedMargin
            $investment = $year.Revenue * $fixedNetPhysical + $year.Other
        }
        $int = $debt * $debtRate
        $tax = ($op - $int) * $year.Rate - $year.TaxRelief
        $ni = $op - $int - $tax
        $netDebt = if ($NoNewDebt) { 0d } else { $L * $investment }
        $owner = $ni - $investment + $netDebt
        $multiplier *= (1d + $CostOfEquity)
        $pvFlows += $owner / $multiplier
        $debt += $netDebt
        $equity += $ni - $owner
        $capital += $investment
        Check-Near ($equity + $debt) $capital 'common equity roll'
        if (!$Freeze) {
            Check-Near (Sum-Assets $year.End) ($year.End.Deposits + $year.End.OpLiabilities + $debt + $equity) 'balance sheet'
        }
        $history += [pscustomobject]@{
            Period = $i + 1; NII = $year.NII; Fees = $year.Fees; Revenue = $year.Revenue; OpEx = $year.OpEx
            SBC = $year.SBC; Provision = $year.Provision; OpIncome = $op; Margin = $op / $year.Revenue
            Int = $int; Tax = $tax; NI = $ni; DA = $year.DA; Capex = $year.Capex; WC = $year.WC; Other = $year.Other
            Investment = $investment; NetDebt = $netDebt; Owner = $owner; Equity = $equity; Debt = $debt; End = $year.End
            Unfunded = $year.Unfunded
        }
    }
    $R = if ($Case.R -eq 0d) { $CostOfEquity } else { $Case.R }
    $nopat = $op * (1d - $year.Rate) * (1d + $Case.G)
    $terminalInvestment = $Case.G * $nopat / $R
    $terminalBorrow = if ($NoNewDebt) { 0d } else { $terminalInvestment * $L }
    $terminalIncome = $nopat - $debt * $debtRate * (1d - $year.Rate)
    $terminalCash = $terminalIncome - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCash / ($CostOfEquity - $Case.G)
    $pvTerminal = $terminalValue / $multiplier
    $raw = ($pvFlows + $pvTerminal + $excessAssets) / $shares
    [pscustomobject]@{
        Value = [math]::Max(0d, $raw); Raw = $raw; History = $history; P11Nopat = $nopat; P11Investment = $terminalInvestment
        P11NI = $terminalIncome; P11Borrow = $terminalBorrow; P11CF = $terminalCash; Terminal = $terminalValue
        PVFlows = $pvFlows; PVTerminal = $pvTerminal; R = $R
    }
}

function Price-Resolution([decimal]$CostOfEquity, [bool]$DeclaredPayment) {
    $gross = $nov.Cash * $liquidation.Cash + $nov.Securities * $liquidation.Securities +
        ($nov.Loans - $nov.Allowance) * $liquidation.NetLoans + $nov.HeldForSale * $liquidation.HeldForSale +
        $nov.Boli * $liquidation.Boli + ($nov.PPE + $nov.AccruedAssets + $nov.OtherInvestments) * $liquidation.Other
    $div = if ($DeclaredPayment) { $decemberDividend * $q3OctBasicShares } else { 0d }
    $claims = $nov.Deposits + $nov.OpLiabilities + $nov.Debt + $liquidation.Costs
    $residual = $gross - $div - $claims
    $value = ($div + [math]::Max(0d, $residual)) / (1d + $CostOfEquity) / $shares
    [pscustomobject]@{
        Gross = $gross; Claims = $claims; Dividend = $div; Residual = $residual; Value = $value
        RawResidual = $residual / (1d + $CostOfEquity) / $shares
    }
}

function Row([object[]]$Values, [string]$Mask = '0.00') {
    ($Values | ForEach-Object {
        if ($_ -is [decimal]) { $_.ToString($Mask, [cultureinfo]::InvariantCulture) } else { $_ }
    }) -join ' | '
}

$versions = [ordered]@{
    Baseline = @($false,$false,$false)
    R1 = @($true,$false,$false)
    R2 = @($true,$true,$false)
    R3 = @($true,$true,$true)
}
$results = [ordered]@{}
'TTM USD millions'
foreach ($item in $ttm.GetEnumerator()) { Row @($item.Key,$item.Value) '0.000' }
Row @('Rate', $rate, 'L', $L, 'shares million', $shares, 'probability', $sum) '0.0000000000'
Row @('Oct-Nov capital bridge', (Sum-Assets $nov), $nov.Cash, $nov.Securities, $nov.Equity, $novDTL) '0.000'
Row @('Q3 source NII / financing int / fees / NI / core NI', $q3ReportedNII, $q3FinancingInterest, $q3FeeIncome, $q3NetIncome, $q3CoreNetIncome)
Row @('Peer adjusted book common ROE percent, ONB 3Q and BUSE 9M',
    (100d * $oldNationalAdjustedQuarterIncome / $oldNationalAverageCommonEquity * 365d / 92d),
    (100d * $buseyAdjustedNineMonthIncome / $buseyAverageCommonEquity * 365d / 273d))
foreach ($entry in $versions.GetEnumerator()) {
    $flags = $entry.Value
    $stage = $entry.Key
    $valuation = [ordered]@{}
    $weighted = 0d
    foreach ($case in $cases.GetEnumerator()) {
        $led = @(Get-OperatingLedger $case.Value $flags[0] $flags[1])
        $v = Price-Path $led $case.Value $rate $false $false
        $valuation[$case.Key] = $v.Value
        $weighted += $probabilities[$case.Key] * $v.Value
        if ($stage -in 'Baseline','R3') {
            $sens = @(
                (Price-Path $led $case.Value ($rate - .01d) $false $false).Value
                (Price-Path $led $case.Value ($rate + .01d) $false $false).Value
                (Price-Path $led $case.Value $rate $true $false).Value
                (Price-Path $led $case.Value $rate $false $true).Value
            )
            Row @($stage,$case.Key,'sens', $sens[0],$sens[1],$sens[2],$sens[3])
            Row @($stage,$case.Key,'term',$v.P11Nopat,$v.P11NI,$v.P11Investment,$v.P11Borrow,$v.P11CF,$v.Terminal,$v.PVFlows,$v.PVTerminal)
            Row @($stage,$case.Key,'stub Dec rev/NI',$led[0].DecRevenue,$led[0].DecNI)
            foreach ($h in $v.History) {
                $end = $h.End
                $other = $end.OtherInvestments + $end.HeldForSale + $end.PPE + $end.Boli + $end.Legacy + $end.NewMSR + $end.AccruedAssets
                Row @($stage,$case.Key,'P&L',$h.Period,$h.NII,$h.Fees,$h.Revenue,$h.OpEx,$h.SBC,$h.Provision,$h.OpIncome,
                    (100d * $h.Margin),$h.Int,$h.Tax,$h.NI,$h.DA,$h.Capex,$h.WC,$h.Other,$h.NetDebt,$h.Owner)
                Row @($stage,$case.Key,'BS',$h.Period,$end.Loans,$end.Allowance,$end.Cash,$end.Securities,$other,
                    ($end.Goodwill + $end.FiniteIntangibles),(Sum-Assets $end),$end.Deposits,$end.OpLiabilities,$h.Debt,$h.Equity)
            }
            if ($stage -eq 'R3') {
                $p1 = $v.History[0]
                $p3 = $v.History[2]
                $p9 = $v.History[8]
                $p10 = $v.History[9]
                $p10Prior = $p9.End.Deposits
                $avgDep = ($p10.End.Deposits + $p10Prior) / 2d
                $baseBRate = $cases.B.DepRate[9] * (1d - $cases.B.NibShare[9])
                $ownRate = $case.Value.DepRate[9] * (1d - $case.Value.NibShare[9])
                Row @($stage,$case.Key,'changes P1>P10 revenue/op; P9>P10 incremental margin; P10 NI margin; funding benefit at B price; reserve P10',
                    ($p10.Revenue-$p1.Revenue),($p10.OpIncome-$p1.OpIncome),
                    (100d*($p10.OpIncome-$p9.OpIncome)/($p10.Revenue-$p9.Revenue)),(100d*$p10.NI/$p10.Revenue),
                    ($avgDep*($baseBRate-$ownRate)*(1d-$taxRates[9])),$p10.Unfunded)
                Row @($stage,$case.Key,'P3 freeze ratios, P10 investment',
                    (100d*$p3.Margin),(100d*$p3.Capex/$p3.Revenue),(100d*$p3.DA/$p3.Revenue),
                    (100d*$p3.WC/$p3.Revenue),$p10.Investment)
            }
        }
    }
    $d = Price-Resolution $rate $flags[2]
    $valuation.D = $d.Value
    $weighted += $probabilities.D * $d.Value
    $valuation.Weighted = $weighted
    $results[$stage] = $valuation
    Row @($stage,'results',$valuation.A,$valuation.B,$valuation.C,$valuation.D,$valuation.Weighted) '0.000000'
    if ($stage -eq 'R3') {
        Row @('D resolution',$d.Gross,$d.Claims,$d.Dividend,$d.Residual,$d.RawResidual)
        Row @('D sens',(Price-Resolution ($rate - .01d) $true).Value,(Price-Resolution ($rate + .01d) $true).Value,$d.Value)
    }
}

$last = $results.Baseline
foreach ($id in 'R1','R2','R3') {
    $next = $results[$id]
    Row @($id,'weighted effect',($next.Weighted - $last.Weighted)) '0.000000'
    $last = $next
}

