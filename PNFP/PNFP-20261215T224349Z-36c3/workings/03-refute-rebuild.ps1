param([switch]$Export)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-refute-driver-inputs.ps1')

# Historical inputs and observed dates, from the Q3 10-Q and December guidance.
if (100d * 0.65d + 20d * 0.35d -ne 72d -or 1.1d * 1.1d -ne 1.21d) { throw 'Decimal control failed.' }
$septAssets = 130.685d
$septLiabilities = 116.075d
$septCommon = $septAssets - $septLiabilities - 0.781d - 0.003d
$openingOwnerEquity = $septCommon + (0.365d + 0.005d) * 76d / 92d - 0.07556d
$openingLoans = 89.808d + (94d - 0.600d - 89.808d) * 76d / 92d
$openingDeposits = 103.036d + (107d - 103.036d) * 76d / 92d
$capitalBridge = 10.321d - ($septCommon - 3.484d - 0.999d + 0.771d)
$financingShare = 1.757d / ($septAssets - $septLiabilities + 1.757d)
$annualStub = 16d / 365d
$wealthAnnualAmortization = .262d / 14d
$depositIntangible = .848d
$preferredLiquidation = .008d * 25d + .014d * 25d + .000225d * 1000d
$bankNotePrincipal = .600d
$bankNoteCash = .5944d
$bankNoteFixedCoupon = .072d
$bankNoteFloatingSpread = .0253d
$bankNoteAnnualCostAmortization = .0005d
$knownAmortization = @{ 2027=.165d; 2028=.147d; 2029=.130d; 2030=.113d }
for ($calendar = 2031; $calendar -le 2036; $calendar++) {
    $knownAmortization[$calendar] = $wealthAnnualAmortization + $depositIntangible * [math]::Max(0,2036-$calendar) / 55d
}
$knownAmortization[2031] += .001d
$bankWeights = @(52.1d,24d,13.708d)
$weightedCouponEntry = 0d
$creditLossWeight = 0d
for ($book = 0; $book -lt 3; $book++) {
    $weightedCouponEntry += $bankWeights[$book] / 89.808d * $loanYieldOffsets[$book]
    $creditLossWeight += $bankWeights[$book] / 89.808d * @(1.10d,0.75d,1.06d)[$book]
}

function Get-Discount([decimal]$Rate, [int]$Years) {
    $factor = 1d
    for ($i = 1; $i -le $Years; $i++) { $factor *= 1d + $Rate }
    $factor
}

function Measure-Path([string]$Id, [decimal]$Rate, [int]$Step, [switch]$Unlevered, [switch]$FixedRatios) {
    if ($Id -eq 'D') {
        $priorityStock = 0.781d
        if ($Step -ge 4) { $priorityStock = $preferredLiquidation }
        $liquidationAssets = $septAssets - 3.484d - 0.999d
        $creditorClaims = $septLiabilities
        if ($Step -ge 5) {
            $liquidationAssets += $bankNoteCash
            $creditorClaims += $bankNotePrincipal
        }
        $residual = $liquidationAssets * 0.915d - $creditorClaims - $priorityStock - 0.003d - 0.850d
        $unfloored = $residual / (Get-Discount $Rate 3) / $shares
        return [pscustomobject]@{ Id=$Id; Value=[math]::Max(0d,$unfloored); Unfloored=$unfloored; Residual=$residual }
    }
    $stress = $Id -eq 'B'
    $lenderFailure = $Id -eq 'C'
    $loanGrowth = $aLoanGrowth
    $depositGrowth = $aDepositGrowth
    $creditLoss = $aLoss
    $wealthFlows = $wealthFlowA
    $staffGrowth = $staffA
    $fundingShare = $financingShare
    if ($Unlevered) { $fundingShare = 0d }
    if ($stress) {
        $loanGrowth = $bLoanGrowth
        $depositGrowth = $bDepositGrowth
        $creditLoss = $bLoss
        $wealthFlows = $wealthFlowB
        $staffGrowth = $staffB
    }
    $bookState = @{
        Loans=$openingLoans; Deposit=$openingDeposits; Securities=20.570d; Cash=7.221d;
        Mortgage=.686d; Property=.895d + .003d * 76d / 92d; Life=2.218d; Reserve=.986d;
        Bhg=.265d; OtherAssets=5.525d; OtherLiab=2.468d; Amortizable=.999d - .045d * 76d / 92d;
        Equity=$openingOwnerEquity; Parent=1.757d; Aum=35d; Staff=8.649d; SalaryScale=.189d;
        Rwa=10.321d / .1002d + .935d * ($openingLoans - 89.808d)
    }
    if ($Step -ge 5) { $bookState.Cash += $bankNoteCash }
    $bookState.Assets = $bookState.Loans - $bookState.Reserve + $bookState.Securities + $bookState.Cash + $bookState.Mortgage +
        $bookState.Property + $bookState.Life + $bookState.Bhg + $bookState.OtherAssets + $bookState.Amortizable + 3.484d
    $bookState.Wholesale = $bookState.Assets - $bookState.Deposit - $bookState.OtherLiab - $bookState.Equity - $bookState.Parent - .784d
    $openingAssets = $bookState.Assets
    $openingWholesale = $bookState.Wholesale
    $priorCapitalTarget = $bookState.Equity
    $priorRevenue = 5.055d
    $pv = 0d
    $schedule = @()

    for ($i = 0; $i -lt 10; $i++) {
        $p = $i + 1
        $stub = 0d
        if ($p -eq 1) { $stub = $annualStub }
        $old = $bookState
        $end = @{}
        $end.Loans = $old.Loans * (1d + $loanGrowth[$i] + $stub * (.16d - $loanGrowth[$i]))
        $end.Deposit = $old.Deposit * (1d + $depositGrowth[$i] + $stub * (.15d - $depositGrowth[$i]))
        $meanLoans = ($end.Loans + $old.Loans) / 2d
        $meanDeposits = ($end.Deposit + $old.Deposit) / 2d
        $end.Aum = $old.Aum * (1d + $wealthFlows[$i] + $wealthMarket[$i])
        $end.Securities = .2d * $end.Deposit
        $depositCash = .069d * $end.Deposit
        $end.Mortgage = .0074d * $end.Loans
        $end.Property = $old.Property
        $end.Life = 1.03d * $old.Life
        $end.Reserve = $end.Loans * $reserveTargets[$i]
        $scheduledAmort = $intangibleAmort[$i] + (.180d - $intangibleAmort[$i]) * $stub
        if ($Step -ge 2 -and $p -ge 2) {
            $calendar = 2026 + $p
            $scheduledAmort = $knownAmortization[$calendar] * (1d - $annualStub) + $knownAmortization[$calendar-1] * $annualStub
        }
        $legacyAmort = [math]::Min([decimal]$old.Amortizable, $scheduledAmort)
        $end.Amortizable = $old.Amortizable - $legacyAmort
        $affiliateWriteoff = 0d
        $affiliateIncome = $bhgEarnings[$i]
        $affiliateRetention = .14d
        if ($lenderFailure -and $p -gt 1) {
            $affiliateIncome = .008d
            $affiliateRetention = .70d
            if ($p -eq 2) { $affiliateWriteoff = .210d }
        }
        $actualAffiliate = $affiliateIncome + (.148d - $affiliateIncome) * $stub
        $end.Bhg = $old.Bhg + $actualAffiliate * $affiliateRetention - $affiliateWriteoff
        $end.OtherAssets = 5.525d * ($end.Deposit / 103.036d)
        $end.OtherLiab = 2.468d * ($end.Deposit / 103.036d)
        $incrementalWc = ($end.OtherAssets - $old.OtherAssets) + ($end.Mortgage - $old.Mortgage) - ($end.OtherLiab - $old.OtherLiab)
        $end.Rwa = $old.Rwa + .935d * ($end.Loans - $old.Loans) + .22d * ($end.Securities - $old.Securities)
        $targetRatio = $capitalTargets[$i] + .001d * [int]$stress
        $currentCapitalTarget = $targetRatio * $end.Rwa - $capitalBridge + 3.484d + $end.Amortizable - .771d * (1d - $capitalAoci[$i])
        $invested = ($currentCapitalTarget - $priorCapitalTarget) / (1d - $financingShare)
        $priorCapitalTarget = $currentCapitalTarget
        $newDebt = $fundingShare * $invested
        $end.Parent = $old.Parent + $newDebt
        $end.Equity = $old.Equity + $invested - $newDebt
        $volumeIndex = .73d * $meanLoans / 92d + .27d * $meanDeposits / 105d
        $investmentProxy = 5.3d * $volumeIndex
        $capitalSpending = .017d * $investmentProxy * (1d - $stub) + .081d * $stub
        $depreciation = .016d * $investmentProxy * (1d - $stub) + .078d * $stub
        $totalDa = $depreciation + $legacyAmort
        $assetBeforeFixedAndCash = $end.Loans - $end.Reserve + $end.Mortgage + $end.Securities + $end.Life +
            $end.OtherAssets + $end.Bhg + $end.Amortizable + 3.484d
        $nonWholesaleLiabilityAndEquity = $end.Deposit + $end.OtherLiab + $end.Parent + $end.Equity + .784d
        $minimumWholesale = .035d * $end.Deposit
        $unflooredWholesale = $assetBeforeFixedAndCash + $depositCash + $old.Property + $capitalSpending - $depreciation - $nonWholesaleLiabilityAndEquity
        $end.Cash = $depositCash + [math]::Max(0d, $minimumWholesale - $unflooredWholesale)
        $end.Wholesale = [math]::Max($minimumWholesale, $unflooredWholesale)

        $costOfDeposits = $meanDeposits * ($weightedDepositRates[$i] - .0005d + .0013d * [int]$stress)
        $cashInterestRate = $cashYield[$i]
        $wholesaleRate = $fedAndFtp[$i] + $wholesaleSpreads[$i]
        $legacyLoanMark = $markAccretion[$i] * (1d - $stub) + .115d * $stub
        $creditInterest = $meanLoans * ($loanYields[$i] + $weightedCouponEntry)
        $baseNii = $creditInterest - $costOfDeposits + ($old.Securities + $end.Securities) * $securitiesYield[$i] / 2d +
            ($old.Cash + $end.Cash) * $cashInterestRate / 2d + ($old.Mortgage + $end.Mortgage) * $loanYields[$i] / 2d -
            ($old.Wholesale + $end.Wholesale) * $wholesaleRate / 2d + $cycleNii[$i]
        $bankNotesIncrementalInterest = 0d
        if ($Step -ge 5) {
            $bankNotesIncrementalInterest = $bankNotePrincipal * $bankNoteFixedCoupon + $bankNoteAnnualCostAmortization - $bankNoteCash * $wholesaleRate
            $baseNii -= $bankNotesIncrementalInterest
        }
        $annualModelMark = $legacyLoanMark
        $affiliateInAnnualFees = $actualAffiliate
        if ($Step -ge 1) {
            $annualModelMark = $markAccretion[$i]
            $affiliateInAnnualFees = $affiliateIncome
        }
        $annualNii = $baseNii + $annualModelMark
        $bankNiiAnnual = .980d * $creditInterest + $annualModelMark - .875d * $costOfDeposits +
            $fedAndFtp[$i] * (.875d * $meanDeposits - .980d * $meanLoans) + $cycleNii[$i]
        $wealthNiiAnnual = .03d * $meanDeposits * ($fedAndFtp[$i] - .028d)
        $adjustNii = (4.072d - $annualNii) * $stub
        $nii = $annualNii + $adjustNii
        $bankFees = .336d * $meanDeposits / 103d * (.97d - .046d * [int]$stress) +
            (.068d * $marketActivity[$i] + .032d * $mortgageVolumes[$i]) * $meanLoans / 89.808d + .124d * $volumeIndex
        $wealthFee = .0071d * ($old.Aum + $end.Aum) / 2d + .087d * $volumeIndex * $marketActivity[$i]
        $corpFee = $treasuryNonBhg[$i] + $affiliateInAnnualFees
        $bankRevenue = $bankNiiAnnual + .84d * $adjustNii + $bankFees * (1d - $stub) + .572d * $stub
        $wealthRevenue = $wealthNiiAnnual + .01d * $adjustNii + $wealthFee * (1d - $stub) + .35d * $stub
        $corpRevenue = $nii - ($bankNiiAnnual + $wealthNiiAnnual + .85d * $adjustNii) + $corpFee * (1d - $stub) + .302d * $stub
        $revenue = $bankRevenue + $wealthRevenue + $corpRevenue

        if ($FixedRatios -and $p -gt 5) {
            $benchmark = $schedule[4]
            $netSpendRatio = ($benchmark.Capex - $benchmark.Da + $benchmark.WorkingCapital) / $benchmark.Revenue
            $originalSpend = $capitalSpending - $totalDa + $incrementalWc
            $fullFundingRevenue = $revenue + $wholesaleRate / 2d * $end.Wholesale - $cashInterestRate / 2d * ($end.Cash - $depositCash)
            $fromWholesale = ($fullFundingRevenue - $wholesaleRate / 2d * ($unflooredWholesale - $originalSpend)) / (1d + $wholesaleRate / 2d * $netSpendRatio)
            if ($unflooredWholesale - $originalSpend + $netSpendRatio * $fromWholesale -lt $minimumWholesale) {
                $fromWholesale = ($fullFundingRevenue - $wholesaleRate / 2d * $minimumWholesale +
                    $cashInterestRate / 2d * ($minimumWholesale - $unflooredWholesale + $originalSpend)) / (1d + $cashInterestRate / 2d * $netSpendRatio)
            }
            $adjustedWholesale = $unflooredWholesale - $originalSpend + $netSpendRatio * $fromWholesale
            $end.Cash = $depositCash + [math]::Max(0d, $minimumWholesale - $adjustedWholesale)
            $end.Wholesale = [math]::Max($minimumWholesale, $adjustedWholesale)
            $capitalSpending = $fromWholesale * $benchmark.Capex / $benchmark.Revenue
            $totalDa = $fromWholesale * $benchmark.Da / $benchmark.Revenue
            $depreciation = $totalDa - $legacyAmort
            $newWc = $fromWholesale * $benchmark.WorkingCapital / $benchmark.Revenue
            $end.OtherAssets += $newWc - $incrementalWc
            $assetBeforeFixedAndCash += $newWc - $incrementalWc
            $incrementalWc = $newWc
            $corpRevenue += $fromWholesale - $revenue
            $nii += $fromWholesale - $revenue
            $revenue = $fromWholesale
        }

        $end.Property += $capitalSpending - $depreciation
        $end.Assets = $assetBeforeFixedAndCash + $end.Property + $end.Cash
        $end.Staff = $old.Staff * (1d + $staffGrowth[$i])
        $end.SalaryScale = $old.SalaryScale * 1.029d
        $compensation = ($old.Staff + $end.Staff) / 2d * $end.SalaryScale * (1d - $stub) + 1.624d * $stub
        $staffShareCost = .09d * $compensation
        $cashCost = .925d * (.5d + .5d * $volumeIndex) * (1d + .024d * $p)
        $netSavings = [math]::Min(.145d, .047d * $p)
        $transitionCost = 0d
        if ($p -eq 1) { $transitionCost = .085d }
        if ($stress) {
            $netSavings *= .53d
            if ($p -le 3) { $transitionCost += .065d }
        }
        $expense = $compensation + ($cashCost - $netSavings + $totalDa + $transitionCost) * (1d - $stub) + 1.396d * $stub
        $provision = $meanLoans * $creditLoss[$i] * $creditLossWeight + ($end.Reserve - $old.Reserve) + .008d * $volumeIndex
        if ($stress -and $p -eq 2) { $provision += .027d }
        if ($lenderFailure -and $p -eq 2) { $provision += .045d }
        $operating = $revenue - $expense - $provision - $affiliateWriteoff
        if ($FixedRatios -and $p -gt 5) {
            $operating = $revenue * $schedule[4].Margin
            $expense = $revenue - $provision - $affiliateWriteoff - $operating
        }
        $taxRate = .223d
        if ($p -eq 1) { $taxRate = .205d * (1d - $stub) + .225d * $stub }
        if ($p -eq 2) { $taxRate = .214d }
        $parentInterest = $old.Parent * .059d
        $earnings = ($operating - $parentInterest) * (1d - $taxRate) - .061d
        $cashTaxRelease = $cashTaxTiming[$i]
        $reinvestmentOther = $invested - ($capitalSpending - $totalDa + $incrementalWc) + $cashTaxRelease
        $cashToOwner = $earnings + $totalDa - $capitalSpending - $incrementalWc - $reinvestmentOther + $cashTaxRelease + $newDebt
        $equityDifference = $end.Equity - $old.Equity
        $bookCheck = $end.Assets - $nonWholesaleLiabilityAndEquity - $end.Wholesale
        if ([math]::Abs($bookCheck) -gt 1e-12d -or [math]::Abs($earnings - $cashToOwner - $equityDifference) -gt 1e-12d) {
            throw "Balance did not reconcile for $Id in year $p."
        }
        $flowPv = $cashToOwner / (Get-Discount $Rate $p)
        $pv += $flowPv
        $schedule += [pscustomobject]@{
            ID=$Id; Period=$p; Revenue=$revenue; Growth=$revenue / $priorRevenue - 1d; Nii=$nii; Margin=$operating / $revenue;
            Banking=$bankRevenue; Wealth=$wealthRevenue; Corporate=$corpRevenue; NoninterestExpense=$expense; Provision=$provision;
            Bhg=$actualAffiliate; BhgLoss=$affiliateWriteoff; Sbc=$staffShareCost; Mark=$legacyLoanMark; Amortization=$legacyAmort;
            Interest=$parentInterest; Tax=($operating - $parentInterest) * $taxRate; CommonIncome=$earnings; Da=$totalDa;
            Capex=$capitalSpending; WorkingCapital=$incrementalWc; OtherInvestment=$reinvestmentOther; NetInvestment=$invested;
            NetBorrow=$newDebt; OwnerCash=$cashToOwner; PvCash=$flowPv; Assets=$end.Assets; Loans=$end.Loans; Deposits=$end.Deposit;
            Cash=$end.Cash; Wholesale=$end.Wholesale; Debt=$end.Parent; CommonEquity=$end.Equity; Rwa=$end.Rwa;
            Cet1=($end.Equity - 3.484d - $end.Amortizable + .771d*(1d-$capitalAoci[$i]) + $capitalBridge)/$end.Rwa;
            BalanceCheck=$bookCheck; TaxRate=$taxRate; Intangible=$end.Amortizable;
            BankNoteNetInterest=$bankNotesIncrementalInterest
        }
        $priorRevenue = $revenue
        $bookState = $end
    }
    $last = $schedule[-1]
    $persistentOperating = $last.Revenue * $last.Margin
    $persistentRevenue = $last.Revenue
    if ($Step -ge 3) {
        $persistentOperating += $last.Amortization - $last.Mark
        $persistentRevenue -= $last.Mark
    }
    $g = .038d
    $terminalOperating = $persistentOperating * (1d + $g)
    $terminalRevenue = $persistentRevenue * (1d + $g)
    $couponStubPv = 0d
    if ($Step -ge 5) {
        # Use the reset cost on normalized cash flow. Discount the 31 days
        # remaining at the old rate once, separately from the growing cash flow.
        $terminalRefinancingBenefit = $bankNotePrincipal * ($bankNoteFixedCoupon - $fedAndFtp[-1] - $bankNoteFloatingSpread)
        $terminalOperating += $terminalRefinancingBenefit
        $terminalRevenue += $terminalRefinancingBenefit
        $couponStubPv = $terminalRefinancingBenefit * 31d / 365d * (1d - $last.TaxRate) / (Get-Discount $Rate 11)
    }
    $nopat = $terminalOperating * (1d - $last.TaxRate)
    $normalCommonIncome = $nopat - $bookState.Parent * .059d * (1d - $last.TaxRate) - .061d
    $investment = $nopat * $g / $Rate
    $borrowed = $fundingShare * $investment
    $cash = $normalCommonIncome - $investment + $borrowed
    $continuing = $cash / ($Rate - $g)
    $continuingPv = $continuing / (Get-Discount $Rate 10) - $couponStubPv
    $value = ($pv + $continuingPv) / $shares
    [pscustomobject]@{
        Id=$Id; Value=[math]::Max(0d,$value); Unfloored=$value; Pv=$pv; TerminalPv=$continuingPv; Rows=$schedule;
        OpeningAssets=$openingAssets; OpeningFunding=$openingWholesale; OpeningCommon=$openingOwnerEquity;
        NormalizedMargin=$terminalOperating/$terminalRevenue; Nopat=$nopat; TerminalIncome=$normalCommonIncome;
        TerminalRevenue=$terminalRevenue; CouponStubPv=$couponStubPv;
        TerminalInvestment=$investment; TerminalBorrow=$borrowed; TerminalCash=$cash; TerminalValue=$continuing;
        ReinvestmentShare=$g/$Rate; R=$Rate
    }
}

$original = @{}
$stubFixed = @{}
$amortFixed = @{}
$terminalFixed = @{}
$priorityFixed = @{}
$final = @{}
$oldTables = @{}
$sensitivityRows = @()
$modelValues = @{ A=113.3430d; B=70.0948d; C=102.4010d; D=0d }
$wildestDifference = 0d
$stages = foreach ($id in $probabilities.Keys) {
    $original[$id] = Measure-Path $id $discountRate 0
    $stubFixed[$id] = Measure-Path $id $discountRate 1
    $amortFixed[$id] = Measure-Path $id $discountRate 2
    $terminalFixed[$id] = Measure-Path $id $discountRate 3
    $priorityFixed[$id] = Measure-Path $id $discountRate 4
    $final[$id] = Measure-Path $id $discountRate 5
    if ([math]::Abs($modelValues[$id] - $original[$id].Value) -ge .0001d) { throw "Independent reconstruction differs from published model for $id." }
    if ($id -ne 'D') {
        $fields = @('Revenue','Nii','Margin','Banking','Wealth','Corporate','NoninterestExpense','Provision','Sbc','Interest','Tax',
            'CommonIncome','Da','Capex','WorkingCapital','OtherInvestment','NetInvestment','NetBorrow','OwnerCash','PvCash',
            'Assets','Loans','Deposits','Cash','Wholesale','Debt','CommonEquity','Rwa','Cet1','Intangible')
        $oldTables[$id] = @(Import-Csv (Join-Path $PSScriptRoot "02-model-$id-schedules.csv"))
        for ($i=0; $i -lt 10; $i++) {
            foreach ($field in $fields) {
                $distance = [math]::Abs($original[$id].Rows[$i].$field - [decimal]$oldTables[$id][$i].$field)
                $wildestDifference = [math]::Max($wildestDifference, $distance)
                if ($distance -gt 1e-12d) { throw "Original comparison failed in $id period $($i+1) $field." }
            }
        }
        if ($Export) { $final[$id].Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedules.csv") -NoTypeInformation }
    }
    $sensitivityRows += [pscustomobject]@{
        ID=$id; RateMinus=(Measure-Path $id ($discountRate-.01d) 5).Value; RatePlus=(Measure-Path $id ($discountRate+.01d) 5).Value;
        NoNewDebt=(Measure-Path $id $discountRate 5 -Unlevered).Value; Frozen=(Measure-Path $id $discountRate 5 -FixedRatios).Value
    }
    [pscustomobject]@{ ID=$id; P=$probabilities[$id]; Reported=$modelValues[$id]; Independent=$original[$id].Value;
        StubFixed=$stubFixed[$id].Value; AmortFixed=$amortFixed[$id].Value; TerminalFixed=$terminalFixed[$id].Value;
        PriorityFixed=$priorityFixed[$id].Value; BeforeBankNoteUnfloored=$priorityFixed[$id].Unfloored;
        Final=$final[$id].Value; UnflooredBefore=$original[$id].Unfloored; Unfloored=$final[$id].Unfloored }
}
$stages | Format-Table ID,P,Reported,@{L='Independent';E={'{0:F7}' -f $_.Independent}},@{L='StubFixed';E={'{0:F7}' -f $_.StubFixed}},
    @{L='AmortFixed';E={'{0:F7}' -f $_.AmortFixed}},@{L='TerminalFixed';E={'{0:F7}' -f $_.TerminalFixed}},@{L='Unfloored';E={'{0:F7}' -f $_.Unfloored}}
$sensitivityRows | Format-Table ID,@{L='RateMinus';E={'{0:F2}' -f $_.RateMinus}},@{L='RatePlus';E={'{0:F2}' -f $_.RatePlus}},@{L='NoNewDebt';E={'{0:F2}' -f $_.NoNewDebt}},@{L='Frozen';E={'{0:F2}' -f $_.Frozen}}
"Historical bridge: $openingOwnerEquity common equity; $($original.A.OpeningAssets) assets; $($original.A.OpeningFunding) operating wholesale; $financingShare financing share."
"Maximum difference between independent baseline and published schedule on 900 tested cells: $wildestDifference."
$baseTotal=0d; $stubTotal=0d; $amortTotal=0d; $priorityTotal=0d; $endTotal=0d; $printedTotal=0d; $totalProbability=0d
foreach ($result in $stages) {
    $baseTotal += $result.P * $result.Independent
    $stubTotal += $result.P * $result.StubFixed
    $amortTotal += $result.P * $result.AmortFixed
    $priorityTotal += $result.P * $result.PriorityFixed
    $endTotal += $result.P * $result.Final
    $printedTotal += $result.P * [math]::Round($result.Final,2)
    $totalProbability += $result.P
}
if ($totalProbability -ne 1d -or [math]::Abs($endTotal-$printedTotal) -gt .005d) { throw 'Printed table differs by more than component rounding permits.' }
"Weighted: base $baseTotal; stub $stubTotal; amortization $amortTotal; terminal and priority $priorityTotal; final $endTotal; from printed cents $printedTotal."
"Resolution pre-floor residual: original $($original.D.Residual); preferred priority fix $($priorityFixed.D.Residual); both fixes $($final.D.Residual)."
"Final going-concern opening assets $($final.A.OpeningAssets); common equity $($final.A.OpeningCommon); operating wholesale $($final.A.OpeningFunding)."
if ($Export) {
    $stages | Export-Csv (Join-Path $PSScriptRoot '03-refute-change-stages.csv') -NoTypeInformation
    $sensitivityRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
    $terms = foreach ($id in @('A','B','C')) {
        $case = $final[$id]
        [pscustomobject]@{ Id=$id; Period10Margin=$case.Rows[-1].Margin; NormalizedMargin=$case.NormalizedMargin;
            P10Intangible=$case.Rows[-1].Intangible; P10Mark=$case.Rows[-1].Mark; P10Amort=$case.Rows[-1].Amortization;
            R=$case.R; ReinvestmentShare=$case.ReinvestmentShare; TerminalRevenue=$case.TerminalRevenue; Nopat=$case.Nopat; TerminalIncome=$case.TerminalIncome;
            TerminalInvestment=$case.TerminalInvestment; TerminalBorrow=$case.TerminalBorrow; TerminalCash=$case.TerminalCash;
            TerminalValue=$case.TerminalValue; TerminalPv=$case.TerminalPv; CouponStubPv=$case.CouponStubPv; CashPv=$case.Pv }
    }
    $terms | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
}
