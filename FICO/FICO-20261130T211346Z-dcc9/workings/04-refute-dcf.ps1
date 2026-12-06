$ErrorActionPreference = 'Stop'

# Reported amounts independently transcribed in USD millions, shares in millions.
$asOf = [datetime]'2026-11-30'
$treasury10 = 0.0493d
$impliedPremium = 0.0441d
$basicShares = 21.380929d
$incrementalShares = 0.113d
$odds = [ordered]@{A=0.50d; B=0.40d; C=0.08d; D=0.02d}
$tax = 0.245d
$minimumCash = 100d
$reportedCash = 217.599d
$accountsReceivable = 602.946d
$prepaid = 43.199d
$annualSales = 2534.873d
$annualSoftware = 882.651d
$cashCommitted = 65d + 22.794d + 52.269d
$unpaidRepurchases = 28.162d
$priorUnpaidRepurchases = 18.416d
$treasuryStockYearCharge = 3055.737d
$repurchaseCashPaid = 3045.991d
$taxOnSale = 11.503d
$taxBenefitOnSettlement = 15.600d
$saleCollection = 47.927d
$trade = 34.672d + 122.267d + (203.181d - 9.107d - 2.485d - $cashCommitted)
$deferredRevenue = 222.074d
$termFace = 5285d
$leases = 2.485d + 0.492d
$balanceSheetDebt = 5259.104d
$bookEquity = -3873.211d
$leasesOperating = 9.107d + 18.816d
$fixedAssets = 791.867d + 26.418d + 100.547d + 51.714d
$otherOperatingLiabilities = $leasesOperating + 88.119d - 0.492d
$septemberPPE = 97.142d
$deferredTaxAsset = 95.663d
$categories = @('Mortgage','OtherB2B','Consumer','SaaS','OnPrem','Services')
$reportedFiscal = @(950d,472.193d,230.029d,505.689d,302.429d,74.533d)
$priorQ1 = @(127d,121.613d,55.921d,115.662d,72.559d,19.204d)
$forecastQ1 = @(220d,118d,59d,140d,74d,18d)
$beginningWeights = @(0.15d,0.16d,(1d/6d),(1d/6d),0.155d,(1d/6d))
$cashDABridge = 3.1d
$cashCapexBridge = 6.5d
$cashWCBridge = 5d
$cashRateBridge = 0.0565d
$datedPrincipal = 337.5d
$taxRelease = @(13.584d,1.584d,1.584d)
$holdYear = 5
# Filed annual income and cash flow, FY2024 through FY2026.
$historyFiled = @(
    @{Year=2024; Revenue=1717.526d; EBIT=733.629d; Pretax=642.025d; Tax=129.214d
        CashTax=133.716d; NI=512.811d; DA=13.827d; PPE=8.884d; CapitalizedSoftware=16.667d
        SBC=149.439d; CFOWC=@(-34.144d,-14.034d,3.316d,3.195d,7.216d,13.966d)
        Settlement=0d; Separation=0d; Gain=0d; OtherInvestments=0d; RepurchasesPayable=13.391d
        Cash=150.667d; InterestPayable=21.663d; BookDebt=2209.021d; FinanceLeases=10.407d; Equity=-962.679d},
    @{Year=2025; Revenue=1990.869d; EBIT=924.850d; Pretax=802.595d; Tax=150.649d
        CashTax=162.089d; NI=651.946d; DA=14.952d; PPE=8.922d; CapitalizedSoftware=30.485d
        SBC=156.667d; CFOWC=@(-100.377d,0.610d,9.849d,10.065d,31.566d,29.740d)
        Settlement=0d; Separation=10.922d; Gain=0d; OtherInvestments=0d; RepurchasesPayable=18.416d
        Cash=134.136d; InterestPayable=53.500d; BookDebt=3055.691d; FinanceLeases=7.207d; Equity=-1745.784d},
    @{Year=2026; Revenue=2534.873d; EBIT=1265.694d; Pretax=1100.050d; Tax=265.083d
        CashTax=226.367d; NI=834.967d; DA=16.718d; PPE=2.140d; CapitalizedSoftware=35.550d
        SBC=185.457d; CFOWC=@(-62.346d,-1.496d,2.365d,7.187d,72.896d,32.610d)
        Settlement=65d; Separation=27.293d; Gain=47.927d; OtherInvestments=12.810d; RepurchasesPayable=28.162d
        Cash=217.599d; InterestPayable=52.269d; BookDebt=5259.104d; FinanceLeases=2.977d; Equity=-3873.211d}
)
$historicalSeparationPayable = @{2024=0d; 2025=9.974d; 2026=22.794d}
$basePublication = @{A=665.1447862219049d; B=351.9415643304740d; C=167.4408215303163d; D=0d}
$noDebtPublication = @{A=626.987292d; B=327.450551d; C=152.150683d; D=0d}
$otherPublication = @{
    Lower=@{A=789.755918d; B=401.961738d; C=198.432629d}
    Higher=@{A=573.279361d; B=311.502410d; C=142.521769d}
    Hold=@{A=646.212851d; B=338.394753d; C=142.214237d}
}

# Known decimal two-year discount test, plus independently checked probability sum.
$known = 121d
foreach ($year in 1..2) { $known /= 1.10d }
if ($known -ne 100d) { throw 'Known decimal discount test failed.' }
$sumOdds = 0d
foreach ($probability in $odds.Values) { $sumOdds += $probability }
if ($sumOdds -ne 1d) { throw "Probabilities sum to $sumOdds" }

# Read only the original stated forecast judgments. This invokes no model calculation
# or helper. Source amounts, dated balances, rates and all formulas are rebuilt here.
$assumptionNames = @('firstYear','loanVolume','growth','saasGrowth','stressedSaaSGrowth',
    'onPremGrowth','servicesGrowth','softwareGross','stressedSoftwareGross','softwareRD',
    'softwareSales','capexRate','stressedCapexRate','daRate','policy','distress')
$modelTokens = $null
$modelErrors = $null
$inputPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$modelTree = [System.Management.Automation.Language.Parser]::ParseFile(
    $inputPath, [ref]$modelTokens, [ref]$modelErrors)
if ($modelErrors.Count) { throw 'Errors reading original input declarations.' }
foreach ($inputStatement in $modelTree.EndBlock.Statements) {
    if ($inputStatement -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $inputStatement.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
        $inputStatement.Left.VariablePath.UserPath -in $assumptionNames) {
        . ([scriptblock]::Create($inputStatement.Extent.Text))
    }
}

function Sum-Decimal {
    param([decimal[]]$Items)
    $sum = 0d
    foreach ($item in $Items) { $sum += $item }
    return $sum
}

function Assert-Close {
    param([decimal]$Left,[decimal]$Right,[string]$Label,[decimal]$Tolerance=0.000001d)
    if ([Math]::Abs($Left-$Right) -gt $Tolerance) { throw "$Label differs: $Left versus $Right" }
}

$r = $treasury10 + $impliedPremium
$shares = $basicShares + $incrementalShares
$faceDebt = $termFace + $leases
$cashlessIC = $bookEquity + $balanceSheetDebt + $leases + $cashCommitted -
    ($reportedCash - $minimumCash) - $saleCollection
$L = $faceDebt / $cashlessIC
$q1Score = Sum-Decimal $forecastQ1[0..2]
$q1Software = Sum-Decimal $forecastQ1[3..5]
$stubRevenue = ($q1Score + $q1Software) * 2d/3d
$stubEBIT = ($q1Score * (1d-0.044d-0.030d-0.040d) +
    $q1Software * (1d-0.320d-0.155d-0.240d) -
    ($q1Score + $q1Software) * 0.075d) * 2d/3d - 35d
$stubNI = ($stubEBIT - $faceDebt * $cashRateBridge / 6d) * (1d-$tax)
$stubCash = $stubNI + $cashDABridge - $cashCapexBridge - $cashWCBridge
Assert-Close ($treasuryStockYearCharge-$repurchaseCashPaid) `
    ($unpaidRepurchases-$priorUnpaidRepurchases) 'Repurchase payable movement'
$excess = $reportedCash - $minimumCash + $saleCollection - $cashCommitted + $stubCash
$initialWC = $minimumCash + $accountsReceivable + $prepaid - $trade - $deferredRevenue + $cashWCBridge
$initialPPE = $septemberPPE + $cashCapexBridge - $cashDABridge
Assert-Close (($initialWC - $cashWCBridge) + $septemberPPE + $fixedAssets +
    $deferredTaxAsset - $otherOperatingLiabilities) $cashlessIC 'September invested capital'
Assert-Close (Sum-Decimal $reportedFiscal) $annualSales 'FY26 sum of segments'
Assert-Close (Sum-Decimal $reportedFiscal[3..5]) $annualSoftware 'FY26 software sum'

function Measure-Opening {
    param([switch]$CorrectRepurchases,[switch]$CorrectTaxes)
    $openingTrade = $trade
    $openingExcess = $excess
    $openingTaxAsset = $deferredTaxAsset
    $capital = $cashlessIC
    if ($CorrectRepurchases) {
        $openingTrade -= $unpaidRepurchases
        $openingExcess -= $unpaidRepurchases
        $capital += $unpaidRepurchases
    }
    if ($CorrectTaxes) {
        $taxAssetRemoved = $taxBenefitOnSettlement - $taxOnSale
        $openingTaxAsset -= $taxAssetRemoved
        $openingExcess += $taxAssetRemoved
        $capital -= $taxAssetRemoved
    }
    $openingWC = $initialWC + ($trade-$openingTrade)
    Assert-Close ($openingWC-$cashWCBridge+$septemberPPE+$openingTaxAsset+
        $fixedAssets-$otherOperatingLiabilities) $capital 'Reclassified September capital'
    [pscustomobject]@{Trade=$openingTrade; Excess=$openingExcess; DTA=$openingTaxAsset;
        Capital=$capital; L=$faceDebt/$capital; WC=$openingWC}
}

function Measure-Outcome {
    param([string]$Id,[decimal]$Rate,[pscustomobject]$Opening,[switch]$NoNew,[switch]$Hold)
    $parameters = $policy[$Id]
    $initial = $firstYear[$Id]
    $categoryGrowth = $growth[$Id]
    $saas = $saasGrowth
    $serviceCost = $softwareGross
    $capitalRate = $capexRate
    if ($Id -eq 'C') {
        $saas = $stressedSaaSGrowth
        $serviceCost = $stressedSoftwareGross
        $capitalRate = $stressedCapexRate
    }
    $firstMultiplier = @(
        ((1d+$initial.Volume)*(1d+$initial.Pulls)*(1d+$initial.Yield)),
        (1d+$initial.OtherB2B),(1d+$initial.Consumer),
        (1d+$initial.SaaS),(1d+$initial.OnPrem),(1d+$initial.Services))
    $calendar = @()
    $calendar += ,@(for ($k=0; $k -lt 6; $k++) {
        $forecastQ1[$k] + ($reportedFiscal[$k]-$priorQ1[$k]) * $firstMultiplier[$k]
    })
    foreach ($j in 0..9) {
        $multipliers = @(
            ((1d+$loanVolume[$j])*(1d+$categoryGrowth.Pulls[$j])*(1d+$categoryGrowth.Yield[$j])),
            (1d+$categoryGrowth.OtherB2B[$j]),(1d+$categoryGrowth.Consumer[$j]),
            (1d+$saas[$j]),(1d+$onPremGrowth[$j]),(1d+$servicesGrowth[$j]))
        $calendar += ,@(for ($k=0; $k -lt 6; $k++) {
            $calendar[$j][$k] * $multipliers[$k]
        })
    }

    $schedule = @()
    $wc = $Opening.WC
    $ppe = $initialPPE
    $dta = $Opening.DTA
    $debt = $faceDebt
    $equity = $wc + $ppe + $dta + $fixedAssets - $otherOperatingLiabilities - $debt
    $factor = 1d
    $pvSum = 0d
    $maxResidual = 0d
    $previousRevenue = $annualSales
    $previousEBIT = 1357.987d
    foreach ($j in 0..9) {
        $year = $j + 1
        $sales = @(for ($k=0; $k -lt 6; $k++) {
            $oldStub = $calendar[$j][$k] * $beginningWeights[$k]
            if ($j -eq 0) { $oldStub = $forecastQ1[$k] * 2d/3d }
            $calendar[$j][$k] + $calendar[($j+1)][$k] * $beginningWeights[$k] - $oldStub
        })
        $score = Sum-Decimal $sales[0..2]
        $software = Sum-Decimal $sales[3..5]
        $revenue = $score + $software
        $sbc = $revenue * $parameters.SBC[$j]
        $scoreDirect = $score * $parameters.ScoreGross[$j]
        $swDirect = $software * $serviceCost[$j]
        $development = $score * $parameters.ScoreRD + $software * $softwareRD[$j]
        $selling = $score * $parameters.ScoreSales + $software * $softwareSales[$j]
        $corporate = $parameters.Overhead[$j]
        $scoreContribution = $score - $scoreDirect - $score*($parameters.ScoreRD+$parameters.ScoreSales)
        $softwareContribution = $software - $swDirect - $software*($softwareRD[$j]+$softwareSales[$j])
        $metrics = [ordered]@{
            EBIT = $scoreContribution + $softwareContribution - $corporate - $sbc
            Capex = $software * $capitalRate[$j]
            DA = $software * $daRate[$j]
            Cash = $minimumCash * $revenue / $annualSales
            AR = $revenue * $parameters.AR[$j]
            Prepaid = $prepaid * $revenue / $annualSales
            Trade = $Opening.Trade * $revenue / $annualSales
            Deferred = $software * $deferredRevenue / $annualSoftware
        }
        Assert-Close $metrics.EBIT ($revenue-$scoreDirect-$swDirect-$development-$selling-$corporate-$sbc) "$Id $year income schedule"
        if ($Hold -and $year -gt $holdYear) {
            $anchor = $schedule[$holdYear-1]
            foreach ($key in @($metrics.Keys)) {
                $metrics[$key] = $anchor.$key * ($revenue/$anchor.Revenue)
                Assert-Close ($metrics[$key]/$revenue) ($anchor.$key/$anchor.Revenue) "$Id $year frozen $key"
            }
        }
        $endWC = $metrics.Cash + $metrics.AR + $metrics.Prepaid - $metrics.Trade - $metrics.Deferred
        $release = 0d
        if ($j -lt $taxRelease.Count) { $release = $taxRelease[$j] }
        $investment = $metrics.Capex - $metrics.DA + ($endWC-$wc) - $release
        $interest = $debt * $parameters.Interest[$j]
        $netIncome = ($metrics.EBIT-$interest) * (1d-$tax)
        $requiredPayment = 0d
        if ($year -eq 1) { $requiredPayment = $datedPrincipal + 2.485d }
        if ($year -eq 2) { $requiredPayment = $parameters.SecondPaydown + 0.492d }
        $availability = $metrics.Cash +
            $parameters.Covenant[[Math]::Min($j,2)] * ($metrics.EBIT+$metrics.DA+$sbc)
        $advance = 0d
        if (-not $NoNew -and $requiredPayment -eq 0d -and $investment -gt 0d) {
            $advance = $investment * [Math]::Min($Opening.L,$parameters.IncrementalDebt)
        }
        $nextDebt = [Math]::Max(0d,[Math]::Min($availability,$debt-$requiredPayment+$advance))
        $borrowing = $nextDebt - $debt
        $ownerCash = $netIncome + $metrics.DA - $metrics.Capex - ($endWC-$wc) + $release + $borrowing
        Assert-Close $ownerCash ($netIncome-$investment+$borrowing) "$Id $year owner cash flow"
        $factor *= 1d+$Rate
        $pvSum += $ownerCash/$factor
        $equity += $netIncome-$ownerCash
        $dta -= $release
        $ppe += $metrics.Capex-$metrics.DA
        $assets = $metrics.Cash+$metrics.AR+$metrics.Prepaid+$ppe+$dta+$fixedAssets
        $opLiabilities = $metrics.Trade+$metrics.Deferred+$otherOperatingLiabilities
        $residual = $assets-$opLiabilities-$nextDebt-$equity
        $maxResidual = [Math]::Max($maxResidual,[Math]::Abs($residual))
        Assert-Close $residual 0d "$Id $year balance sheet"
        if ($ppe -lt 0d -or $nextDebt -gt $availability) { throw "$Id $year financing or PPE" }
        $incrementalMargin = ($metrics.EBIT-$previousEBIT)/($revenue-$previousRevenue)
        $schedule += [pscustomobject]@{
            P=$year; Ending=$asOf.AddYears($year).ToString('yyyy-MM-dd')
            Mortgage=$sales[0]; OtherB2B=$sales[1]; Consumer=$sales[2]; SaaS=$sales[3]
            OnPrem=$sales[4]; Services=$sales[5]; Scores=$score; Software=$software; Revenue=$revenue
            Growth=$revenue/$previousRevenue-1d; EBIT=$metrics.EBIT; Margin=$metrics.EBIT/$revenue
            IncrementalMargin=$incrementalMargin; ScoreDirect=$scoreDirect; SoftwareDirect=$swDirect
            ScoreContribution=$scoreContribution; SoftwareContribution=$softwareContribution
            RD=$development; Selling=$selling; Corporate=$corporate; SBC=$sbc
            Interest=$interest; NI=$netIncome; BookTax=($metrics.EBIT-$interest)*$tax; TaxRelease=$release
            Capex=$metrics.Capex; DA=$metrics.DA; DeltaWC=$endWC-$wc; NetInvestment=$investment
            Debt=$nextDebt; Borrowing=$borrowing; Availability=$availability; FCFE=$ownerCash; PV=$ownerCash/$factor
            Cash=$metrics.Cash; AR=$metrics.AR; Prepaid=$metrics.Prepaid; Trade=$metrics.Trade
            Deferred=$metrics.Deferred; WC=$endWC; PPE=$ppe; DTA=$dta; Assets=$assets
            OperatingLiabilities=$opLiabilities; Equity=$equity; Residual=$residual
        }
        $debt = $nextDebt
        $wc = $endWC
        $previousRevenue = $revenue
        $previousEBIT = $metrics.EBIT
    }

    $last = $schedule[-1]
    $nextStub = 0d
    foreach ($k in 0..5) { $nextStub += $calendar[1][$k]*$beginningWeights[$k] }
    Assert-Close ($schedule[0].Revenue) ((Sum-Decimal $calendar[0])-$stubRevenue+$nextStub) "$Id period 1 bridge"
    $g = $parameters.LongGrowth
    $return = $parameters.NewReturn
    if ($return -eq 0d) { $return = $Rate }
    $nopat = $last.EBIT * (1d+$g) * (1d-$tax)
    $terminalInvestment = $nopat * $g/$return
    $terminalInterestNet = $last.Debt * $parameters.Interest[-1] * (1d-$tax)
    $terminalBorrow = [Math]::Min($Opening.L*$terminalInvestment,$last.Debt*$g)
    if ($NoNew) { $terminalBorrow = 0d }
    $terminalOwnerCash = $nopat-$terminalInterestNet-$terminalInvestment+$terminalBorrow
    $terminalOriginal = $terminalOwnerCash/($Rate-$g)
    $terminal = $terminalOriginal
    if ($NoNew) {
        # EBIT and reinvestment grow. A constant principal at its fixed coupon gives
        # a level after-tax financing payment that is discounted as a perpetuity.
        $terminal = ($nopat-$terminalInvestment)/($Rate-$g)-$terminalInterestNet/$Rate
    }
    $original = ($pvSum+$terminalOriginal/$factor+$Opening.Excess)/$shares
    $unfloored = ($pvSum+$terminal/$factor+$Opening.Excess)/$shares
    [pscustomobject]@{
        Id=$Id; Schedule=$schedule; Fiscal27=(Sum-Decimal $calendar[0]); Fiscal28=(Sum-Decimal $calendar[1])
        OctNov27=$nextStub
        g=$g; Return=$return; NOPAT11=$nopat; Investment11=$terminalInvestment; Borrow11=$terminalBorrow
        Interest11AfterTax=$terminalInterestNet; FCFE11=$terminalOwnerCash; Factor=$factor
        PhysicalInvestment11=(($last.Capex-$last.DA)*(1d+$g)+$last.WC*$g)
        PVExplicit=$pvSum; Terminal=$terminal; PVTerminal=$terminal/$factor; Residual=$maxResidual
        Original=$original; Unfloored=$unfloored; Value=[Math]::Max(0d,$unfloored)
    }
}

function Measure-Recovery {
    param([decimal]$Rate)
    $cashEarnings = ($distress.Scores*$distress.ScoreMargin+
        $distress.Software*$distress.SoftwareMargin-$distress.SharedExpense)*(1d-$tax)
    $assets = $cashEarnings/$Rate+$minimumCash
    $claims = $faceDebt-$datedPrincipal+$cashCommitted+$distress.CreditorCure+$distress.Friction
    $discount = 1d
    foreach ($y in 1..$distress.Period) { $discount *= (1d+$Rate) }
    $raw = ($assets-$claims)/$discount/$shares
    [pscustomobject]@{Assets=$assets; Claims=$claims; NOPAT=$cashEarnings; Raw=$raw; Value=[Math]::Max(0d,$raw)}
}

$weighted = 0d
$weightedBefore = 0d
$weightedAfterRepurchases = 0d
$legacyOpening = Measure-Opening
$repurchaseOpening = Measure-Opening -CorrectRepurchases
$correctedOpening = Measure-Opening -CorrectRepurchases -CorrectTaxes
Write-Output ([pscustomobject]@{Rate=$r; Shares=$shares; Debt=$faceDebt; IC=$cashlessIC; L=$L;
    StubRevenue=$stubRevenue; StubEBIT=$stubEBIT; StubCash=$stubCash; OpeningWC=$initialWC;
    OpeningPPE=$initialPPE; Excess=$excess; Probabilities=$sumOdds} | Format-List | Out-String -Width 200)
Write-Output ($correctedOpening | Format-List | Out-String -Width 200)
$previousCapital = 0d
foreach ($filed in $historyFiled) {
    Assert-Close ($filed.Pretax-$filed.Tax) $filed.NI "FY$($filed.Year) net income"
    $normalizedEBIT = $filed.EBIT+$filed.Settlement+$filed.Separation
    $capital = $filed.Equity+$filed.BookDebt+$filed.FinanceLeases+$filed.InterestPayable+
        $historicalSeparationPayable[$filed.Year]+$filed.Settlement+$filed.RepurchasesPayable-
        ($filed.Cash-$filed.Revenue*$minimumCash/$annualSales)-$filed.Gain
    if ($filed.Year -eq 2026) { $capital -= $taxBenefitOnSettlement-$taxOnSale }
    $historicalReturn = $null
    if ($previousCapital -ne 0d) { $historicalReturn = $normalizedEBIT*(1d-$tax)/(($capital+$previousCapital)/2d) }
    $previousCapital = $capital
    $normalizedPretax = $filed.Pretax+$filed.Settlement+$filed.Separation-$filed.Gain
    Write-Output ([pscustomobject]@{History=$filed.Year; Revenue=$filed.Revenue; EBIT=$filed.EBIT;
        NetIncome=$filed.NI; DandA=$filed.DA; PPEPurchases=$filed.PPE; InternalSoftware=$filed.CapitalizedSoftware;
        TotalCapex=$filed.PPE+$filed.CapitalizedSoftware; OtherInvestments=$filed.OtherInvestments;
        SBC=$filed.SBC; WCInvestment=-(Sum-Decimal $filed.CFOWC);
        CoreWCInvestment=-(Sum-Decimal ($filed.CFOWC[0..3]+$filed.CFOWC[5])); NormalizedEBIT=$normalizedEBIT;
        NormalizedPretax=$normalizedPretax; EffectiveTax=$filed.Tax/$filed.Pretax;
        CashTaxRate=$filed.CashTax/$filed.Pretax; OperatingCapital=$capital;
        NormalizedROIC=$historicalReturn} | Format-List | Out-String -Width 200)
}
foreach ($scenario in @('A','B','C')) {
    $before = Measure-Outcome $scenario $r $legacyOpening
    $afterRepurchase = Measure-Outcome $scenario $r $repurchaseOpening
    $base = Measure-Outcome $scenario $r $correctedOpening
    $lower = Measure-Outcome $scenario ($r-0.01d) $correctedOpening
    $higher = Measure-Outcome $scenario ($r+0.01d) $correctedOpening
    $noNew = Measure-Outcome $scenario $r $correctedOpening -NoNew
    $hold = Measure-Outcome $scenario $r $correctedOpening -Hold
    $originalLower = Measure-Outcome $scenario ($r-0.01d) $legacyOpening
    $originalHigher = Measure-Outcome $scenario ($r+0.01d) $legacyOpening
    $originalNoNew = Measure-Outcome $scenario $r $legacyOpening -NoNew
    $originalHold = Measure-Outcome $scenario $r $legacyOpening -Hold
    Assert-Close $before.Value $basePublication[$scenario] "$scenario model base"
    Assert-Close $originalLower.Value $otherPublication.Lower[$scenario] "$scenario lower rate"
    Assert-Close $originalHigher.Value $otherPublication.Higher[$scenario] "$scenario higher rate"
    Assert-Close $originalHold.Value $otherPublication.Hold[$scenario] "$scenario no fade"
    Assert-Close $originalNoNew.Original $noDebtPublication[$scenario] "$scenario original no new borrowing"
    $weighted += $odds[$scenario]*$base.Value
    $weightedBefore += $odds[$scenario]*$before.Value
    $weightedAfterRepurchases += $odds[$scenario]*$afterRepurchase.Value
    Write-Output ([pscustomobject]@{
        Id=$scenario; Fiscal27=$base.Fiscal27; Fiscal28=$base.Fiscal28; OctNov27=$base.OctNov27; Value=$base.Value
        ModelValue=$before.Value; AfterRepurchase=$afterRepurchase.Value
        LowRate=$lower.Value; HighRate=$higher.Value; OriginalNoBorrow=$originalNoNew.Original;
        ReclassifiedNoBorrow=$noNew.Original; FixedNoBorrow=$noNew.Value
        Hold=$hold.Value; NOPAT11=$base.NOPAT11; g=$base.g; R=$base.Return; NetInvestment11=$base.Investment11
        PhysicalInvestment11=$base.PhysicalInvestment11; Borrow11=$base.Borrow11; FCFE11=$base.FCFE11
        Interest11NoBorrowAfterTax=$noNew.Interest11AfterTax
        ExplicitPV=$base.PVExplicit; TerminalPV=$base.PVTerminal; Factor=$base.Factor
        BalanceResidualMax=(($base.Residual,$lower.Residual,$higher.Residual,$noNew.Residual,$hold.Residual |
            Measure-Object -Maximum).Maximum)
    } | Format-List | Out-String -Width 220)
    Write-Output ($base.Schedule | ConvertTo-Csv -NoTypeInformation)
}
foreach ($rate in @($r,($r-0.01d),($r+0.01d))) {
    $recovery = Measure-Recovery $rate
    Write-Output ($recovery | Select-Object @{Name='Rate';Expression={$rate}},* | Format-List | Out-String -Width 200)
}
$weighted += (Measure-Recovery $r).Value*$odds.D
Write-Output "Weighted published base value reproduced: $weightedBefore"
Write-Output "Weighted repurchase correction: $($weightedAfterRepurchases-$weightedBefore)"
Write-Output "Weighted tax correction: $($weighted-$weightedAfterRepurchases)"
Write-Output "Weighted base value: $weighted"
