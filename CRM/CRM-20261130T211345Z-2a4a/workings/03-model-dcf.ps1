Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# All monetary inputs are USD millions. Yield, premium and assumptions are decimals.
# Treasury 11/30/2026 daily par curve, 10 Yr, and Damodaran 11/1/2026 adjusted-payout ERP.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$baseRate = $treasury + $erp
$valuationDate = [datetime]'2026-11-30'
$shares = [decimal]824
$basicShares = [decimal]823
$probability = [ordered]@{ A = [decimal]0.35; B = [decimal]0.55; C = [decimal]0.08; D = [decimal]0.02 }

# Sources: FY26 Form 10-K, July 2026 10-Q, prior October 10-Q and Q2 FY27 exhibit 99.1.
$start = @{
    Cash = 11403; Portfolio = 11324; Equity = 38378; DebtBook = 39288; NotesPar = 39500
    FinanceLeases = 633; CurrentFinanceLeases = 270; OtherCurrentLiabilities = 7018
    AR = 6320; Prepaid = 2286; DeferredRevenue = 18787; ContractCosts = 4944
    PPE = 3042; OperatingROU = 1787; OperatingLeases = 2455; OtherAssets = 3122
    OtherLT = 3694; Intangibles = 6142; Goodwill = 59250; OperatingCash = 2500
    PortfolioRealizable = 0.75; TrappedCash = 0; SeptemberDeals = 5100; ListenLabs = 1500
    HistoryFY26Rev = 41525; HistoryFY25Rev = 37895; HistoryFY26NineMoRev = 30324
    HistoryFY26CFO = 14996; HistoryQ3CFO = 2316; HistoryNineMoCFO = 9532
    HistoryFY26Capex = 594; HistoryQ3Capex = 139; HistoryNineMoCapex = 453
    TTMFinancePrincipal = 612; Dividend = 0.44; CFOGrowth = 0.045
    SeasonalJulyNovWorkingCapitalUse = 1300; JulyNovTangibleDA = 400
    FY27H1Apps = 14102; FY27H1Data = 7299; FY27H1Prof = 1065; FY27H1Sales = 22478
    FY27H1EBIT = 4678; FY27GuideLow = 46100; FY27GuideHigh = 46400
    Q3GuideLow = 11420; Q3GuideHigh = 11500; Q3Margin = 0.205; FY27Margin = 0.201
    FY27Prof = 2120; FY27Q4Prof = 535; ClosedDealFY27Sales = 200; ClosedDealFY28Sales = 480
    Q4SubGMPreIA = 0.84; Q4ProfGM = -0.16; Q4SellingPreIA = 0.32
    Q4RD = 0.145; Q4Restructure = 0.009
    OperatingCashRatio = 0; ContractRatio = 0.107; TaxPool = 120
    AmortYears = 6; IntangibleFraction = 0.25; AmortInCOGS = 0.41
    BrazeNet = 5660; BrazeFY28RunRate = 1120; BrazeMonthsP1 = 4
    CrestaCash = 2700; CrestaAnnualSales = 150; CrestaMonthsP1 = 8
    RuneCash = 250; RuneAnnualSales = 25; ListenAnnualSales = 35
    TerminalTax = 0.23; FirstTax = 0.225
}
$legacyFiscalDA = @(1499, 1189, 764, 497, 270.8, 270.8, 270.8, 270.8, 270.8, 0)
$legacyH2DA = [decimal]839
$taxRunoff = @(45, 35, 25, 15, 0, 0, 0, 0, 0, 0)
# FY26, FY25 book inputs for Salesforce average invested capital.
$historyCRM = @{
    EBIT = 8331; Pretax = 9520; Tax = 2063; Equity26 = 59142; Equity25 = 61173
    Funded26 = 14439; Funded25 = 8433; Lease26 = 535; Lease25 = 678
    Cash26 = 9565; Cash25 = 14032; Invest26 = 7591; Invest25 = 4852
    CashTax26 = 1282; CashTax25 = 2061; CashTax24 = 1027; Pretax25 = 7438; Pretax24 = 4950
}
# Microsoft FY26 Form 10-K statements and Note 13, with FY25 comparatives.
$historyMSFT = @{
    EBIT = 155237; Pretax = 165934; Tax = 32185; Equity26 = 442387; Equity25 = 343479
    Funded26 = 40294; Funded25 = 43151; Lease26 = 66594; Lease25 = 46172
    Cash26 = 76843; Cash25 = 94565; Invest26 = 36348; Invest25 = 15405
}
# Calendar maturity period counted from valuation date, principal and cash coupon.
$tranches = @(
    @(2,3500,0.0450), @(2,1500,0.0370), @(2,1000,0.0150), @(3,4250,0.0465),
    @(5,6000,0.0424), @(5,1500,0.0195), @(5,3750,0.0490), @(7,2750,0.0520),
    @(10,4500,0.0555), @(15,1250,0.0270), @(20,1500,0.0640), @(25,2000,0.0290),
    @(30,3750,0.0655), @(35,1250,0.0305), @(40,1000,0.0670)
)
$leaseRate = [decimal]25 / [decimal]535
# Growth rows are period 2 to 10. Other rate rows are anchors at 1, 2, 3, 4, 5, 10.
# Period 1 margin inputs apply to Feb-Nov FY28; Dec-Jan FY27 is tied to guidance.
$cases = [ordered]@{
    A = @{
        Name = 'Paid Workflow Expansion'; G = 0.03; Premium = 0.04; Refinancing = 0.055 
        AppsFY28 = 0.09; DataFY28 = 0.12; ProfFY28 = -0.01
        AppsGrowth = @(0.10,0.10,0.09,0.085,0.075,0.065,0.055,0.045,0.036)
        DataGrowth = @(0.14,0.13,0.12,0.11,0.09,0.08,0.065,0.05,0.04)
        ProfGrowth = @(-0.01,0,0.01,0.02,0.025,0.025,0.03,0.03,0.03)
        BrazeGrowth = @(0.16,0.15,0.13,0.11,0.09,0.07,0.055,0.045,0.035)
        AppsGM = @(0.857,0.862,0.866,0.869,0.872,0.870)
        DataGM = @(0.815,0.820,0.828,0.835,0.840,0.835)
        ProfGM = @(-0.16,-0.14,-0.12,-0.10,-0.08,-0.06)
        BrazeGM = @(0.67,0.68,0.69,0.70,0.71,0.73)
        SAndM = @(0.312,0.309,0.303,0.299,0.295,0.297)
        RD = @(0.150,0.151,0.150,0.149,0.148,0.146)
        GAndA = @(0.065,0.064,0.061,0.059,0.058,0.058)
        Restruct = @(0.007,0.0065,0.006,0.0055,0.0045,0.0045)
        SBC = @(0.081,0.080,0.077,0.074,0.071,0.067)
        Capex = @(0.024,0.025,0.026,0.027,0.028,0.026)
        PPEda = @(0.024,0.0235,0.0235,0.024,0.024,0.024)
        WC = @(-0.372,-0.365,-0.360,-0.355,-0.350,-0.335)
        Tuck = @(0.007,0.009,0.012,0.015,0.020,0.060)
        Integration = @(100,160,85,0,0,0)
    }
    B = @{
        Name = 'External Agent Layer'; G = 0.025; Premium = 0.02; Refinancing = 0.0575
        AppsFY28 = 0.07; DataFY28 = 0.09; ProfFY28 = -0.02
        AppsGrowth = @(0.067,0.063,0.058,0.050,0.045,0.040,0.037,0.032,0.028)
        DataGrowth = @(0.09,0.085,0.075,0.065,0.056,0.050,0.043,0.036,0.031)
        ProfGrowth = @(-0.02,-0.01,0,0.01,0.015,0.02,0.02,0.025,0.025)
        BrazeGrowth = @(0.12,0.11,0.095,0.08,0.07,0.055,0.045,0.035,0.028)
        AppsGM = @(0.854,0.852,0.852,0.853,0.853,0.840)
        DataGM = @(0.807,0.805,0.805,0.807,0.810,0.795)
        ProfGM = @(-0.17,-0.16,-0.15,-0.14,-0.13,-0.11)
        BrazeGM = @(0.67,0.67,0.68,0.69,0.69,0.70)
        SAndM = @(0.313,0.313,0.311,0.310,0.308,0.317)
        RD = @(0.150,0.152,0.153,0.152,0.150,0.151)
        GAndA = @(0.065,0.065,0.063,0.062,0.061,0.063)
        Restruct = @(0.007,0.007,0.0065,0.006,0.0055,0.0065)
        SBC = @(0.081,0.081,0.080,0.078,0.077,0.074)
        Capex = @(0.023,0.024,0.025,0.025,0.025,0.023)
        PPEda = @(0.023,0.023,0.023,0.023,0.023,0.022)
        WC = @(-0.367,-0.357,-0.350,-0.345,-0.340,-0.320)
        Tuck = @(0.006,0.007,0.009,0.011,0.015,0.051)
        Integration = @(100,180,100,0,0,0)
    }
    C = @{
        Name = 'Enterprise Replatforming'; G = 0.01; Premium = 0; Refinancing = 0.065
        AppsFY28 = 0.055; DataFY28 = 0.07; ProfFY28 = -0.04
        AppsGrowth = @(0.03,0,-0.03,-0.04,-0.03,-0.02,-0.01,0,0.008)
        DataGrowth = @(0.07,0.05,0.02,0,-0.01,-0.01,0,0.01,0.014)
        ProfGrowth = @(-0.05,-0.06,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0)
        BrazeGrowth = @(0.05,0.04,0.025,0.01,0,-0.01,-0.01,0,0.01)
        AppsGM = @(0.850,0.840,0.830,0.820,0.810,0.813)
        DataGM = @(0.805,0.795,0.788,0.782,0.778,0.785)
        ProfGM = @(-0.18,-0.18,-0.20,-0.21,-0.20,-0.18)
        BrazeGM = @(0.66,0.66,0.66,0.66,0.66,0.67)
        SAndM = @(0.316,0.322,0.330,0.340,0.345,0.340)
        RD = @(0.153,0.156,0.159,0.160,0.157,0.153)
        GAndA = @(0.067,0.069,0.072,0.075,0.077,0.074)
        Restruct = @(0.0085,0.011,0.013,0.014,0.013,0.010)
        SBC = @(0.082,0.084,0.085,0.086,0.086,0.080)
        Capex = @(0.022,0.022,0.021,0.020,0.019,0.019)
        PPEda = @(0.023,0.022,0.021,0.020,0.019,0.019)
        WC = @(-0.357,-0.340,-0.320,-0.300,-0.285,-0.260)
        Tuck = @(0.005,0.005,0.004,0.003,0.002,0.014)
        Integration = @(100,200,125,45,0,0)
    }
}
$distress = @{ EBITDA = 4200; ValuationMultiple = 5; PortfolioRealizable = 0.40; SeniorCosts = 2500; Year = 4 }

function Get-Discount([decimal]$rate, [int]$period) {
    $denominator = [decimal]1
    for ($i = 0; $i -lt $period; $i++) {
        $denominator *= 1 + $rate
    }
    return [decimal]1 / $denominator
}

if ([math]::Abs(121 * (Get-Discount -rate 0.10 -period 2) - 100) -gt [decimal]0.000001) {
    throw 'Known calculation failed.'
}
if ($baseRate -le [decimal]0.01 -or ($probability.A + $probability.B + $probability.C + $probability.D) -ne [decimal]1) {
    throw 'The rate must allow the 100 bp downside sensitivity and probabilities must sum to one.'
}

# Latest filed invested capital is independent of the valuation-date cash or investment marks.
$julyFinancingDebt = [decimal]$start.DebtBook + $start.FinanceLeases
$julyInvestedCapital = $julyFinancingDebt + $start.Equity - ($start.Cash - $start.OperatingCash) - $start.Portfolio
$leverage = $julyFinancingDebt / $julyInvestedCapital

# Pre-valuation movements. The CFO proxy uses historical seasonal cash flows and company guidance.
$stubMonths = [decimal]2
$fy28Months = [decimal]10
$fy26Q4Revenue = [decimal]$start.HistoryFY26Rev - $start.HistoryFY26NineMoRev
$fy28Weight = 1 - ($stubMonths / 3) * ($fy26Q4Revenue / $start.HistoryFY26Rev)
$fy27Revenue = ([decimal]$start.FY27GuideLow + $start.FY27GuideHigh) / 2
$q3Revenue = ([decimal]$start.Q3GuideLow + $start.Q3GuideHigh) / 2
$q4Revenue = $fy27Revenue - $start.FY27H1Sales - $q3Revenue
$priorNovemberRevenue = $fy26Q4Revenue * $stubMonths / 3 + $start.FY27H1Sales + $q3Revenue + $q4Revenue / 3
$q4EBIT = $fy27Revenue * [decimal]$start.FY27Margin - $start.FY27H1EBIT - $q3Revenue * [decimal]$start.Q3Margin
$h1AppsMix = [decimal]$start.FY27H1Apps / ($start.FY27H1Apps + $start.FY27H1Data)
$fy27Apps = $start.FY27H1Apps + ($fy27Revenue - $start.FY27H1Sales - ($start.FY27Prof - $start.FY27H1Prof)) * $h1AppsMix
$fy27Data = $fy27Revenue - $fy27Apps - $start.FY27Prof
$stubProf = [decimal]$start.FY27Q4Prof * $stubMonths / 3
$stubSub = $q4Revenue * $stubMonths / 3 - $stubProf
$stubEBIT = $q4EBIT * $stubMonths / 3
$stubAcquiredDA = $legacyH2DA * $stubMonths / 6 +
    ([decimal]$start.SeptemberDeals + $start.ListenLabs) * [decimal]$start.IntangibleFraction / $start.AmortYears * $stubMonths / 12 +
    ([decimal]$start.RuneCash * [decimal]$start.IntangibleFraction / $start.AmortYears / 12)

$bridgeCFO = ([decimal]$start.HistoryQ3CFO + ([decimal]$start.HistoryFY26CFO - $start.HistoryNineMoCFO) / 3) *
    (1 + [decimal]$start.CFOGrowth)
$bridgeCapex = [decimal]$start.HistoryQ3Capex + ([decimal]$start.HistoryFY26Capex - $start.HistoryNineMoCapex) / 3
$bridgePrincipal = [decimal]$start.TTMFinancePrincipal / 3
$bridgeDividend = [decimal]$start.Dividend * $basicShares
$openingLiquidity = [decimal]$start.Cash + $bridgeCFO - $bridgeCapex - $bridgePrincipal - $bridgeDividend -
    $start.SeptemberDeals - $start.ListenLabs
$excessCash = $openingLiquidity - $start.OperatingCash - $start.TrappedCash
$excessInvestments = [decimal]$start.Portfolio * [decimal]$start.PortfolioRealizable
$excessAssets = $excessCash + $excessInvestments
$openingDebt = [decimal]$start.NotesPar + $start.FinanceLeases - $bridgePrincipal
$openingNWC = [decimal]$start.AR + $start.Prepaid - ($start.OtherCurrentLiabilities - $start.CurrentFinanceLeases) -
    $start.DeferredRevenue + $start.SeasonalJulyNovWorkingCapitalUse
$openingPPE = [decimal]$start.PPE + $bridgeCapex - $start.JulyNovTangibleDA
$openingLegacyIA = [decimal]$start.Intangibles - $legacyH2DA * 4 / 6
$sepIA = [decimal]$start.SeptemberDeals * [decimal]$start.IntangibleFraction
$openingSepIA = $sepIA * (1 - ([decimal]3 / (12 * $start.AmortYears)))
$listenIA = [decimal]$start.ListenLabs * [decimal]$start.IntangibleFraction
$openingListenIA = $listenIA * (1 - ([decimal]1 / (12 * $start.AmortYears)))
$openingGoodwill = [decimal]$start.Goodwill + $start.SeptemberDeals + $start.ListenLabs - $sepIA - $listenIA
$openingOtherNet = [decimal]$start.OtherAssets - ($start.OtherLT - ($start.FinanceLeases - $start.CurrentFinanceLeases)) +
    $start.OperatingROU - $start.OperatingLeases
$openingOpCapital = $start.OperatingCash + $openingNWC + $start.ContractCosts + $openingPPE +
    $openingLegacyIA + $openingSepIA + $openingListenIA + $openingGoodwill + $openingOtherNet
$openingOpEquity = $openingOpCapital - $openingDebt
$start.OperatingCashRatio = [decimal]$start.OperatingCash / $fy27Revenue

function Get-ReturnOnCapital($company, [decimal]$cashFloor) {
    $ic26 = [decimal]$company.Equity26 + $company.Funded26 + $company.Lease26 -
        ($company.Cash26 - $cashFloor) - $company.Invest26
    $ic25 = [decimal]$company.Equity25 + $company.Funded25 + $company.Lease25 -
        ($company.Cash25 - $cashFloor) - $company.Invest25
    $taxRate = [decimal]$company.Tax / $company.Pretax
    [pscustomobject]@{
        IC25 = $ic25; IC26 = $ic26; TaxRate = $taxRate
        NOPAT = $company.EBIT * (1 - $taxRate)
        ROIC = $company.EBIT * (1 - $taxRate) / (($ic25 + $ic26) / 2)
    }
}

function Get-Anchor($series, [int]$period) {
    if ($period -le 5) { return [decimal]$series[$period - 1] }
    return [decimal]$series[4] + ([decimal]$series[5] - [decimal]$series[4]) * ([decimal]($period - 5) / 5)
}

function Get-OpeningInterest([int]$period, [decimal]$debt, [decimal]$refinancingRate) {
    $principal = [decimal]0
    $coupon = [decimal]0
    foreach ($tranche in $tranches) {
        if ($tranche[0] -ge $period) {
            $principal += [decimal]$tranche[1]
            $coupon += [decimal]$tranche[1] * [decimal]$tranche[2]
        }
    }
    if ($period -eq 1) {
        $principal += $openingDebt - $start.NotesPar
        $coupon += ($openingDebt - $start.NotesPar) * $leaseRate
    }
    # Negative incremental borrowing first reduces debt already refinanced, then notes pro rata.
    $oldDebt = [math]::Min($debt, $principal)
    return $oldDebt * ($coupon / $principal) + ($debt - $oldDebt) * $refinancingRate
}

function Get-CaseValue($case, [decimal]$discountRate, [switch]$NoBorrow, [switch]$HoldRatios) {
    $periods = [System.Collections.Generic.List[object]]::new()
    $amortizationCohorts = [System.Collections.Generic.List[object]]::new()
    $amortizationCohorts.Add([pscustomobject]@{
        Basis = $sepIA; Remaining = $openingSepIA; StartPeriod = 0; FirstFraction = [decimal]1
    })
    $amortizationCohorts.Add([pscustomobject]@{
        Basis = $listenIA; Remaining = $openingListenIA; StartPeriod = 0; FirstFraction = [decimal]1
    })
    $debt = $openingDebt
    $equity = $openingOpEquity
    $capital = $openingOpCapital
    $cash = [decimal]$start.OperatingCash
    $nwc = $openingNWC
    $contractAssets = [decimal]$start.ContractCosts
    $ppe = $openingPPE
    $legacy = $openingLegacyIA
    $intangibles = $openingLegacyIA + $openingSepIA + $openingListenIA
    $goodwill = $openingGoodwill
    $otherNet = $openingOtherNet
    $taxAsset = [decimal]$start.TaxPool
    $pvFlows = [decimal]0
    $previousRevenue = $priorNovemberRevenue
    $brazeRunRate = [decimal]$start.BrazeFY28RunRate
    $crestaSalesP1 = [decimal]$start.CrestaAnnualSales * $start.CrestaMonthsP1 / 12

    for ($t = 1; $t -le 10; $t++) {
        if ($t -eq 1) {
            $appsTenMo = (($fy27Apps - $start.ClosedDealFY27Sales) * (1 + [decimal]$case.AppsFY28) +
                $start.ClosedDealFY28Sales + $start.ListenAnnualSales + $start.RuneAnnualSales) * $fy28Weight +
                $crestaSalesP1
            $dataTenMo = $fy27Data * (1 + [decimal]$case.DataFY28) * $fy28Weight
            $profTenMo = [decimal]$start.FY27Prof * (1 + [decimal]$case.ProfFY28) * $fy28Weight
            $apps = $appsTenMo + $stubSub * $h1AppsMix
            $data = $dataTenMo + $stubSub * (1 - $h1AppsMix)
            $prof = $profTenMo + $stubProf
            $braze = $brazeRunRate * [decimal]$start.BrazeMonthsP1 / 12
            $signedCosts = [decimal]$start.BrazeNet + $start.CrestaCash + $start.RuneCash
        } else {
            if ($t -eq 2) { $apps += $start.CrestaAnnualSales - $crestaSalesP1 }
            $apps *= 1 + [decimal]$case.AppsGrowth[$t - 2]
            $data *= 1 + [decimal]$case.DataGrowth[$t - 2]
            $prof *= 1 + [decimal]$case.ProfGrowth[$t - 2]
            $brazeRunRate *= 1 + [decimal]$case.BrazeGrowth[$t - 2]
            $braze = $brazeRunRate
            $signedCosts = [decimal]0
        }
        $revenue = $apps + $data + $prof + $braze
        $tuck = $revenue * (Get-Anchor $case.Tuck $t)
        $purchase = $tuck + $signedCosts
        $newIA = $purchase * [decimal]$start.IntangibleFraction
        $goodwill += $purchase - $newIA
        $amortizationCohorts.Add([pscustomobject]@{
            Basis = $tuck * [decimal]$start.IntangibleFraction
            Remaining = $tuck * [decimal]$start.IntangibleFraction
            StartPeriod = $t
            FirstFraction = [decimal]0.5
        })
        if ($t -eq 1) {
            $dealCohorts = @(@($start.BrazeNet, $start.BrazeMonthsP1),
                @($start.CrestaCash, $start.CrestaMonthsP1), @($start.RuneCash, 11))
            foreach ($deal in $dealCohorts) {
                $basis = [decimal]$deal[0] * [decimal]$start.IntangibleFraction
                $amortizationCohorts.Add([pscustomobject]@{
                    Basis = $basis; Remaining = $basis; StartPeriod = $t; FirstFraction = [decimal]$deal[1] / 12
                })
            }
            $oldExpense = $legacyH2DA * $stubMonths / 6 + [decimal]$legacyFiscalDA[0] * $fy28Months / 12
        } else {
            $oldExpense = [decimal]$legacyFiscalDA[$t - 2] * $stubMonths / 12 +
                [decimal]$legacyFiscalDA[$t - 1] * $fy28Months / 12
        }
        $oldExpense = [math]::Min($oldExpense, $legacy)
        $legacy -= $oldExpense
        $acquiredDA = $oldExpense
        foreach ($cohort in $amortizationCohorts) {
            $activeFraction = [decimal]1
            if ($cohort.StartPeriod -eq $t) { $activeFraction = $cohort.FirstFraction }
            $amort = [math]::Min($cohort.Remaining, ($cohort.Basis / $start.AmortYears) * $activeFraction)
            $cohort.Remaining -= $amort
            $acquiredDA += $amort
        }
        $intangibles += $newIA - $acquiredDA

        $appsGM = Get-Anchor $case.AppsGM $t
        $dataGM = Get-Anchor $case.DataGM $t
        $profGM = Get-Anchor $case.ProfGM $t
        $brazeGM = Get-Anchor $case.BrazeGM $t
        $selling = $revenue * (Get-Anchor $case.SAndM $t)
        $rd = $revenue * (Get-Anchor $case.RD $t)
        $ga = $revenue * (Get-Anchor $case.GAndA $t)
        $restruct = $revenue * (Get-Anchor $case.Restruct $t)
        $integration = Get-Anchor $case.Integration $t
        $grossBeforeIA = $apps * $appsGM + $data * $dataGM + $prof * $profGM + $braze * $brazeGM
        if ($t -eq 1) {
            $stubRev = $stubSub + $stubProf
            $stubGross = $stubSub * [decimal]$start.Q4SubGMPreIA + $stubProf * [decimal]$start.Q4ProfGM
            $stubSelling = $stubRev * [decimal]$start.Q4SellingPreIA
            $stubRD = $stubRev * [decimal]$start.Q4RD
            $stubRestruct = $stubRev * [decimal]$start.Q4Restructure
            $stubGA = $stubGross - $stubAcquiredDA - $stubSelling - $stubRD - $stubRestruct - $stubEBIT
            $operatingLeg = $revenue - $stubRev
            $grossBeforeIA = $stubGross + $appsTenMo * $appsGM + $dataTenMo * $dataGM +
                $profTenMo * $profGM + $braze * $brazeGM
            $selling = $stubSelling + $operatingLeg * (Get-Anchor $case.SAndM $t)
            $rd = $stubRD + $operatingLeg * (Get-Anchor $case.RD $t)
            $ga = $stubGA + $operatingLeg * (Get-Anchor $case.GAndA $t)
            $restruct = $stubRestruct + $operatingLeg * (Get-Anchor $case.Restruct $t)
        }
        $gross = $grossBeforeIA - $acquiredDA * [decimal]$start.AmortInCOGS
        $selling += $acquiredDA * (1 - [decimal]$start.AmortInCOGS)
        $ebit = $gross - $selling - $rd - $ga - $restruct - $integration
        $capex = $revenue * (Get-Anchor $case.Capex $t)
        $tangibleDA = $revenue * (Get-Anchor $case.PPEda $t)
        $nwcRatio = Get-Anchor $case.WC $t
        if ($HoldRatios -and $t -gt 5) {
            $anchor = $periods[4]
            $ga += $ebit - $revenue * $anchor.Margin
            $ebit = $revenue * $anchor.Margin
            $capex = $revenue * ($anchor.Capex / $anchor.Revenue)
            $tangibleDA = $revenue * ($anchor.DA / $anchor.Revenue) - $acquiredDA
            $nwcRatio = $anchor.NWC / $anchor.Revenue
        }
        $da = $tangibleDA + $acquiredDA
        $ppe += $capex - $tangibleDA
        $interest = Get-OpeningInterest $t $debt ([decimal]$case.Refinancing)
        $taxRate = [decimal]$start.TerminalTax
        if ($t -le 2) { $taxRate = [decimal]$start.FirstTax }
        $preTax = $ebit - $interest
        $tax = [math]::Max([decimal]0, $preTax * $taxRate)
        $credit = [math]::Min([decimal]$taxRunoff[$t - 1], [math]::Min($taxAsset, $tax))
        $taxAsset -= $credit
        $ni = $preTax - $tax
        $nopat = $ebit * (1 - $taxRate)

        $nextCash = $revenue * [decimal]$start.OperatingCashRatio
        $nextNWC = $revenue * $nwcRatio
        $nextContract = $revenue * [decimal]$start.ContractRatio
        $wcInvestment = $nextNWC - $nwc + $nextCash - $cash
        $otherInvestment = $purchase + ($nextContract - $contractAssets) - $credit
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $borrow = $leverage * $netInvestment
        if ($NoBorrow) { $borrow = [decimal]0 }
        $ocf = $ni - $netInvestment + $borrow
        $pv = $ocf * (Get-Discount $discountRate $t)
        $pvFlows += $pv

        $opCapitalOpen = $capital
        $interestDebt = $debt
        $cash = $nextCash
        $nwc = $nextNWC
        $contractAssets = $nextContract
        $otherNet -= $credit
        $debt += $borrow
        $equity += $ni - $ocf
        $capital = $cash + $nwc + $contractAssets + $ppe + $intangibles + $goodwill + $otherNet
        if ([math]::Abs($capital - $debt - $equity) -gt [decimal]0.000001 -or
            [math]::Abs($capital - $opCapitalOpen - $netInvestment) -gt [decimal]0.000001 -or
            $ppe -lt 0 -or $intangibles -lt 0 -or $debt -lt 0) {
            throw "Balance or asset floor failed for $($case.Name), year $t."
        }
        $periods.Add([pscustomobject]@{
            T = $t; End = $valuationDate.AddYears($t).ToString('yyyy-MM-dd')
            Apps = $apps; Data = $data; Prof = $prof; Braze = $braze; Revenue = $revenue
            Growth = $revenue / $previousRevenue - 1; Gross = $gross
            Selling = $selling; RD = $rd; GA = $ga; ReOrg = $restruct + $integration
            SBC = $revenue * (Get-Anchor $case.SBC $t)
            EBIT = $ebit; Margin = $ebit / $revenue; Int = $interest; OpeningDebt = $interestDebt
            Tax = $tax; CashTax = $tax - $credit; NI = $ni; NOPAT = $nopat
            TangDA = $tangibleDA; AcqDA = $acquiredDA; DA = $da; Capex = $capex
            dWC = $wcInvestment; OtherInv = $otherInvestment; Acquisition = $purchase
            NetInv = $netInvestment; Borrow = $borrow; OwnerCF = $ocf; PV = $pv
            OpCash = $cash; NWC = $nwc; Commission = $contractAssets; PPE = $ppe
            IA = $intangibles; Goodwill = $goodwill; OtherNet = $otherNet
            IC = $capital; Debt = $debt; OpEquity = $equity
            TaxAsset = $taxAsset; BalanceError = $capital - $debt - $equity
        })
        $previousRevenue = $revenue
    }
    $last = $periods[9]
    $g = [decimal]$case.G
    if ($discountRate -le $g) { throw "Discount rate must exceed terminal growth for $($case.Name)." }
    $returnOnNew = $baseRate + [decimal]$case.Premium
    if ($case.Premium -eq 0) { $returnOnNew = $discountRate }
    $terminalEBIT = $last.EBIT * (1 + $g)
    $terminalInterest = Get-OpeningInterest 11 $debt ([decimal]$case.Refinancing)
    $terminalNOPAT = $terminalEBIT * (1 - [decimal]$start.TerminalTax)
    $terminalNI = ($terminalEBIT - $terminalInterest) * (1 - [decimal]$start.TerminalTax)
    $terminalInvestment = $g / $returnOnNew * $terminalNOPAT
    $terminalCapex = $last.Capex * (1 + $g)
    $terminalDA = $last.DA * (1 + $g)
    $terminalWC = ($last.NWC + $last.OpCash) * $g
    $terminalOtherInvestment = $terminalInvestment - $terminalCapex + $terminalDA - $terminalWC
    $terminalBorrow = $leverage * $terminalInvestment
    if ($NoBorrow) { $terminalBorrow = [decimal]0 }
    $terminalCash = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCash / ($discountRate - $g)
    $pvTerminal = $terminalValue * (Get-Discount $discountRate 10)
    $unfloored = ($pvFlows + $pvTerminal + $excessAssets) / $shares
    [pscustomobject]@{
        Years = $periods; PVFlows = $pvFlows; PVTerminal = $pvTerminal; Excess = $excessAssets
        Value = [math]::Max([decimal]0, $unfloored); Raw = $unfloored; G = $g; R = $returnOnNew
        ReinvestmentRate = $g / $returnOnNew; TV = $terminalValue
        EBIT11 = $terminalEBIT; NOPAT11 = $terminalNOPAT; Interest11 = $terminalInterest
        NI11 = $terminalNI; Investment11 = $terminalInvestment; Borrow11 = $terminalBorrow
        OCF11 = $terminalCash; Revenue11 = $last.Revenue * (1 + $g)
        Capex11 = $terminalCapex; DA11 = $terminalDA; WC11 = $terminalWC; Other11 = $terminalOtherInvestment
    }
}

function Write-Rows($items, [string[]]$properties) {
    $items | ForEach-Object {
        $item = $_
        ($properties | ForEach-Object {
            $value = $item.$_
            if ($value -is [decimal]) { $value.ToString('0.000', [CultureInfo]::InvariantCulture) }
            else { $value }
        }) -join '|'
    }
}

'Known calculation passed: 121 discounted twice at 10% = 100.'
[pscustomobject]@{
    Date = $valuationDate; Yield = $treasury; ERP = $erp; Rate = $baseRate; Shares = $shares
    JulyDebtBook = $julyFinancingDebt; JulyInvestedCapital = $julyInvestedCapital; L = $leverage
    FY27Revenue = $fy27Revenue; FY27Apps = $fy27Apps; FY27Data = $fy27Data
    Q3Revenue = $q3Revenue; Q4Revenue = $q4Revenue; Q4EBIT = $q4EBIT; PriorNovRevenue = $priorNovemberRevenue
    StubRevenue = $stubSub + $stubProf; StubEBIT = $stubEBIT; FY28TenMonthFactor = $fy28Weight
    BridgeCFO = $bridgeCFO; BridgeCapex = $bridgeCapex; BridgePrincipal = $bridgePrincipal
    BridgeDividend = $bridgeDividend; OpeningLiquidity = $openingLiquidity
    ExcessCash = $excessCash; ExcessStrategic = $excessInvestments; ExcessTotal = $excessAssets
    OpeningOpCash = $start.OperatingCash; OpeningNWC = $openingNWC; OpeningCommission = $start.ContractCosts
    OpeningPPE = $openingPPE; OpeningIA = $openingLegacyIA + $openingSepIA + $openingListenIA; OpeningGoodwill = $openingGoodwill
    OpeningOtherNet = $openingOtherNet; OpeningIC = $openingOpCapital
    OpeningDebt = $openingDebt; OpeningOpEquity = $openingOpEquity
} | Format-List | Out-String
'CRM historical ROIC'
Get-ReturnOnCapital $historyCRM ([decimal]$start.OperatingCash) | Format-List | Out-String
'MSFT historical benchmark ROIC, with all cash deducted'
Get-ReturnOnCapital $historyMSFT 0 | Format-List | Out-String

$summary = [System.Collections.Generic.List[object]]::new()
$weighted = [decimal]0
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $value = Get-CaseValue $case $baseRate
    $low = Get-CaseValue $case ($baseRate - [decimal]0.01)
    $high = Get-CaseValue $case ($baseRate + [decimal]0.01)
    $zeroBorrow = Get-CaseValue $case $baseRate -NoBorrow
    $hold = Get-CaseValue $case $baseRate -HoldRatios
    $weighted += $value.Value * $probability[$id]
    "OUTCOME $id, $($case.Name)"
    'T|Apps|Data|Prof|Braze|Revenue|Growth|Gross|Selling|RD|GA|ReOrg|SBC|EBIT|Margin|Int|Tax|CashTax|NI'
    Write-Rows $value.Years @('T','Apps','Data','Prof','Braze','Revenue','Growth','Gross','Selling','RD','GA','ReOrg','SBC','EBIT','Margin','Int','Tax','CashTax','NI')
    'T|DA|Capex|dWC|OtherInv|Acquisition|NetInv|Borrow|OwnerCF|PV'
    Write-Rows $value.Years @('T','DA','Capex','dWC','OtherInv','Acquisition','NetInv','Borrow','OwnerCF','PV')
    'T|OpCash|NWC|Commission|PPE|IA|Goodwill|OtherNet|IC|Debt|OpEquity|BalanceError'
    Write-Rows $value.Years @('T','OpCash','NWC','Commission','PPE','IA','Goodwill','OtherNet','IC','Debt','OpEquity','BalanceError')
    'R|G|ReinvestmentRate|Revenue11|EBIT11|NOPAT11|Interest11|NI11|Capex11|DA11|WC11|Other11|Investment11|Borrow11|OCF11|TV|PVFlows|PVTerminal|Excess|Raw|Value'
    Write-Rows @($value) @('R','G','ReinvestmentRate','Revenue11','EBIT11','NOPAT11','Interest11','NI11','Capex11','DA11','WC11','Other11','Investment11','Borrow11','OCF11','TV','PVFlows','PVTerminal','Excess','Raw','Value')
    $summary.Add([pscustomobject]@{
        ID = $id; Probability = $probability[$id]; Base = $value.Value; RateMinus100 = $low.Value
        RatePlus100 = $high.Value; NoBorrow = $zeroBorrow.Value; HoldRatios = $hold.Value
    })
}
$distressEV = [decimal]$distress.EBITDA * $distress.ValuationMultiple
$distressCash = [math]::Max([decimal]0, $excessCash)
$distressInvestments = [decimal]$start.Portfolio * [decimal]$distress.PortfolioRealizable
$distressResidual = $distressEV + $distressCash + $distressInvestments - $openingDebt - $distress.SeniorCosts
$rawD = $distressResidual * (Get-Discount $baseRate $distress.Year) / $shares
$valueD = [math]::Max([decimal]0, $rawD)
[pscustomobject]@{
    ID = 'D'; GrossEV = $distressEV; Cash = $distressCash; Investments = $distressInvestments
    Debt = $openingDebt; Costs = $distress.SeniorCosts; WaterfallResidual = $distressResidual
    Year = $distress.Year; Raw = $rawD; Value = $valueD
} | Format-List | Out-String
$summary.Add([pscustomobject]@{
    ID = 'D'; Probability = $probability.D; Base = $valueD; RateMinus100 = [decimal]0
    RatePlus100 = [decimal]0; NoBorrow = [decimal]0; HoldRatios = [decimal]0
})
$weighted += $valueD * $probability.D
'ID|Probability|Base|RateMinus100|RatePlus100|NoBorrow|HoldRatios'
Write-Rows $summary @('ID','Probability','Base','RateMinus100','RatePlus100','NoBorrow','HoldRatios')
"Probability-weighted value = $($weighted.ToString('0.000', [CultureInfo]::InvariantCulture))"

