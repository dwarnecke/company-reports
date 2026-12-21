param(
    [switch]$SummaryOnly,
    [switch]$WriteSchedules
)
$ErrorActionPreference = 'Stop'

# Units: USD billions except shares (millions), rates (decimals) and values/share.
# S = sourced, J = judgment. Dollar inputs retain the disclosed precision.
$valuationDate = [datetime]'2026-12-19'
$treasuryYield = 0.0498d # S: Treasury, Dec 18 daily nominal par yield
$equityPremium = 0.0462d # S: Damodaran, Dec 1, TTM adjusted payout
$discount = $treasuryYield + $equityPremium
$terminalGrowth = 0.0375 # J: below Fed 2% long-run PCE plus 2.2% real GDP
$shares = 78.178413 # D: Q26 cover outstanding + Note 13 diluted equivalents
$excess = 0.0 # J: no unrestricted incremental cash beyond operating cushion
$opening = @{
    SepAssets = 19.870620; SepLiabilities = 14.058302; SepEquity = 5.812318
    SepDebtCarrying = 7.802917; SepDebtPrincipal = 7.8360; OpeningDebt = 8.2534
    FinancingObligation = 0.107301; FinancingCoupon = 0.064
    Cash = 1.059019; Segregated = 1.694088; Restricted = 0.149970
    ClientReceivables = 1.119673; BrokerReceivables = 0.110715; OtherReceivables = 1.323879
    Investments = 0.155287; OtherAssets = 2.424558; ClientPayables = 2.256906
    BrokerPayables = 0.217055; CommissionPayables = 0.403041
    AccountsPayable = 0.782312; OtherLiabilities = 2.596071
    PPE = 1.681641; Goodwill = 2.699747; Intang = 3.472226; AdvisorLoans = 3.979817
    Dividend = 0.0236; ParentCash = 0.044960; NonregulatedCash = 0.028323
    OperatingCashMinimum = 0.200
    CorporateAUA = 1.181; IndependentAUA = 0.3541; BrokerageAUA = 0.9845
}
$history = @(
    @{ Year = 2022; Debt = 2.843560; Equity = 2.167552 },
    @{ Year = 2023; Debt = 3.862665; Equity = 2.078979; Ebit = 1.631579; Adj = 0.0881; Tax = 0.262 },
    @{ Year = 2024; Debt = 5.622123; Equity = 2.930602; Ebit = 1.671073; Adj = 0.1095; Tax = 0.240 },
    @{ Year = 2025; Debt = 7.407433; Equity = 5.344485; Ebit = 1.552913; Adj = 0.7320; Tax = 0.249 },
    @{ Year = 'TTM'; Debt = 7.836; Equity = 5.812318; Ebit = 2.296016; Adj = 0.2722; Tax = 0.2601 }
)
# Q4 2026 whole-quarter as-if outlook, then time prorated for the 2026 stub.
# Cost amounts are anchored to the Q3 income bridge and Q4 guidance.
$q4 = @{
    Advisory = 2.89; Sales = 0.760; Trails = 0.510; ICA = 0.367; DCA = 0.142
    Sponsor = 0.400; IndependentFee = 0.035; Service = 0.179; Transactions = 0.082
    NetInterestOther = 0.060; PayoutRate = 0.884; Clearing = 0.052; Core = 0.565
    Promo = 0.088; SBC = 0.024; Reg = 0.008; Integration = 0.100; LoanAmort = 0.160
    PPEDep = 0.130; IntangAmort = 0.071413; Capex = 0.210; LoanCash = 0.260; Mna = 0.060
}
# Net credit disclosed at December 2025, FY26 usage is undisclosed. J take $4m.
$taxCredit = 0.004
$taxRate1 = 0.250
$taxRateLong = 0.255
# Q3 2026 investor deck, p. 20. Aggregated face amounts and coupons, S.
$icaMaturities = @(
    @{Year=2026; Amount=0.5; Yield=0.0405}, @{Year=2027; Amount=3.2; Yield=0.0425},
    @{Year=2028; Amount=6.8; Yield=0.0410}, @{Year=2029; Amount=3.9; Yield=0.0375},
    @{Year=2030; Amount=4.4; Yield=0.0380}, @{Year=2031; Amount=2.4; Yield=0.0425},
    @{Year=2032; Amount=1.7; Yield=0.0360}, @{Year=2033; Amount=1.0; Yield=0.0355}
)
$legacyAmort = @(0.281914,0.280217,0.273858,0.271381,0.265,0.255,0.240,0.225,0.205,0.185)
# Published DCA fee steps, archived issuer fee schedule. Q3 account count is
# inferred from $131.642m of quarterly DCA revenue at the $18/month tier.
$dcaFees = @(@{Min=0.0; Fee=0.0},@{Min=0.0150; Fee=10.0},@{Min=0.0175; Fee=11.25},
    @{Min=0.0200; Fee=12.50},@{Min=0.0225; Fee=13.50},@{Min=0.0250; Fee=14.50},
    @{Min=0.0275; Fee=15.50},@{Min=0.0300; Fee=16.50},@{Min=0.0325; Fee=17.25},
    @{Min=0.0350; Fee=18.00},@{Min=0.0375; Fee=18.75},@{Min=0.0400; Fee=19.50},
    @{Min=0.0425; Fee=20.25},@{Min=0.0450; Fee=21.00},@{Min=0.0475; Fee=21.75})
$dcaAccounts0 = 131.642 / (3 * 18.0) * 1.03 # millions; 3% post-Q3 blend J
# AUA drivers, percentages of opening AUA. J. Market shock in P2, then recovery.
$market = @(0.050,-0.217,0.190,0.130,0.085,0.065,0.059,0.051,0.044,0.040)
$policy = @(0.0455,0.0270,0.0290,0.0330,0.0350,0.0360,0.0350,0.0340,0.0340,0.0340)
$conversion = @(0.024,0.016,0.024,0.024,0.022,0.019,0.016,0.013,0.011,0.009)
$salesActivity = @(1.00,0.85,1.02,1.03,1.01,1.00,1.00,1.00,1.00,1.00)
$cashSorting = @(1.00,1.20,1.06,1.00,0.99,0.99,0.98,0.98,0.98,0.98)
$ordinaryCapex = @(0.036,0.034,0.033,0.032,0.031,0.0305,0.0300,0.0295,0.0295,0.0295)
$debtRates = @(0.0555,0.0558,0.0565,0.0565,0.0560,0.0555,0.0550,0.0550,0.0550,0.0550)
$debtSchedule = @(0.900,2.270,1.9334,1.250,0.400,0,0,0.500,1.000,0)
$scenarios = @(
    @{
        Id='A1'; Name='Platform Compounding'; Prob=0.50d; Size5=29; Size10=41; R=0.125
        Flow=@(0.040,0.037,0.048,0.049,0.044,0.033,0.028,0.024,0.018,0.013)
        Acquired=@(0.005,0.002,0.005,0.006,0.006,0.005,0.005,0.005,0.004,0.004)
        Promo=0.0150; AdvStart=0.00952; AdvEnd=0.00902; PayoutStart=0.883; PayoutMid=0.874; PayoutEnd=0.892
        BaseIcaShare=0.0155; Reprice=0.; DcaMult=1.; CoreElastic=0.42; CoreProductivity=0.007
        CorpFlow=0.76; MnaPrice=0.0040; PracticeSpend=0.044; LoanPremium=0.; CapexPremium=0.
        Integration=@(0.210,0.105,0.061,0.049,0.041,0.042,0.044,0.045,0.045,0.046)
        Spread=0.; PeakRegUse=0.22; SalesEnd=0.00271; TrailsEnd=0.00184; RetentionDrain=0.
    },
    @{
        Id='A2'; Name='Succession Expansion'; Prob=0.20d; Size5=34; Size10=56; R=0.145
        Flow=@(0.053,0.051,0.061,0.067,0.060,0.053,0.048,0.034,0.014,0.007)
        Acquired=@(0.015,0.010,0.022,0.026,0.023,0.021,0.019,0.015,0.008,0.004)
        Promo=0.0165; AdvStart=0.00955; AdvEnd=0.00918; PayoutStart=0.880; PayoutMid=0.864; PayoutEnd=0.879
        BaseIcaShare=0.0155; Reprice=0.; DcaMult=1.; CoreElastic=0.48; CoreProductivity=0.006
        CorpFlow=0.80; MnaPrice=0.0052; PracticeSpend=0.120; LoanPremium=0.00110; CapexPremium=0.0017
        Integration=@(0.250,0.162,0.156,0.167,0.163,0.149,0.140,0.130,0.115,0.095)
        Spread=0.0015; PeakRegUse=0.25; SalesEnd=0.00278; TrailsEnd=0.00187; RetentionDrain=0.
    },
    @{
        Id='A3'; Name='Portability Break'; Prob=0.15d; Size5=24; Size10=31; R=0
        Flow=@(0.019,0.004,0.009,0.004,-0.004,-0.006,-0.003,-0.001,0.003,0.006)
        Acquired=@(0.003,0.001,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002)
        Promo=0.0150; AdvStart=0.00940; AdvEnd=0.00828; PayoutStart=0.892; PayoutMid=0.896; PayoutEnd=0.911
        BaseIcaShare=0.0150; Reprice=0.; DcaMult=0.97; CoreElastic=0.33; CoreProductivity=0.014
        CorpFlow=0.64; MnaPrice=0.0040; PracticeSpend=0.026; LoanPremium=0.00050; CapexPremium=-0.0008
        Integration=@(0.215,0.122,0.075,0.051,0.041,0.036,0.036,0.036,0.036,0.036)
        Spread=0.004; PeakRegUse=0.26; SalesEnd=0.00259; TrailsEnd=0.00172; RetentionDrain=0.
    },
    @{
        Id='A4'; Name='Sweep Repricing'; Prob=0.10d; Size5=28; Size10=39; R=0.125
        Flow=@(0.040,0.037,0.048,0.049,0.044,0.033,0.028,0.024,0.018,0.013)
        Acquired=@(0.005,0.002,0.005,0.006,0.006,0.005,0.005,0.005,0.004,0.004)
        Promo=0.0150; AdvStart=0.00952; AdvEnd=0.00903; PayoutStart=0.883; PayoutMid=0.874; PayoutEnd=0.892
        BaseIcaShare=0.0155; Reprice=0.012; DcaMult=0.82; CoreElastic=0.42; CoreProductivity=0.007
        CorpFlow=0.76; MnaPrice=0.0040; PracticeSpend=0.044; LoanPremium=0.; CapexPremium=0.0006
        Integration=@(0.210,0.105,0.061,0.049,0.041,0.042,0.044,0.045,0.045,0.046)
        Spread=0.002; PeakRegUse=0.24; SalesEnd=0.00271; TrailsEnd=0.00184; RetentionDrain=0.
    },
    @{
        Id='A5'; Name='Integration Fracture'; Prob=0.04d; Size5=26; Size10=37; R=0
        Flow=@(0.005,0.020,0.032,0.034,0.033,0.029,0.024,0.021,0.016,0.012)
        Acquired=@(0.000,0.000,0.000,0.002,0.004,0.004,0.004,0.004,0.004,0.003)
        Promo=0.0155; AdvStart=0.00946; AdvEnd=0.00898; PayoutStart=0.890; PayoutMid=0.878; PayoutEnd=0.893
        BaseIcaShare=0.0152; Reprice=0.; DcaMult=0.98; CoreElastic=0.38; CoreProductivity=0.009
        CorpFlow=0.72; MnaPrice=0.0040; PracticeSpend=0.030; LoanPremium=-0.0004; CapexPremium=0.0002
        Integration=@(0.435,0.270,0.110,0.058,0.043,0.042,0.042,0.042,0.043,0.044)
        Spread=0.003; PeakRegUse=0.30; SalesEnd=0.00269; TrailsEnd=0.00180; RetentionDrain=0.110
    }
)
$distress = @{ Id='A6'; Name='Forced Restructuring'; Prob=0.01d; Period=3; Transferred=0.40; Price=0.0030
    LoanRecovery=0.23; PpeRecovery=0.25; NetOperatingRecovery=0.15; AdminAndClaims=0.65 }

$sepFinanceDebt = $opening.SepDebtCarrying + $opening.FinancingObligation
$sepCapital = $opening.SepEquity + $sepFinanceDebt
$l = $sepFinanceDebt / $sepCapital
$preExistingLoans = $opening.AdvisorLoans + $opening.OpeningDebt - $opening.SepDebtPrincipal
$opCash0 = $opening.Cash - $opening.Dividend
$clientAssets0 = $opening.Segregated + $opening.ClientReceivables + $opening.BrokerReceivables
$clientLiabs0 = $opening.ClientPayables + $opening.BrokerPayables
$otherAssets0 = $opening.Restricted + $opening.Investments + $opening.OtherReceivables + $opening.OtherAssets
$otherLiabs0 = $opening.CommissionPayables + $opening.AccountsPayable + $opening.OtherLiabilities - $opening.FinancingObligation
$openingNonCash = $clientAssets0 + $otherAssets0 - $clientLiabs0 - $otherLiabs0
$debt0 = $opening.OpeningDebt + $opening.FinancingObligation
$opCapital0 = $opCash0 + $openingNonCash + $preExistingLoans +
    $opening.PPE + $opening.Goodwill + $opening.Intang
$equity0 = $opCapital0 - $debt0
$auc0 = $opening.CorporateAUA + $opening.IndependentAUA + $opening.BrokerageAUA
$fyEnd = [datetime]'2026-12-31'
$p1End = $valuationDate.AddYears(1)
$q4Fraction = ($fyEnd - $valuationDate).Days / 92
$fy27Fraction = ($p1End - $fyEnd).Days / 365

function Get-Blend($early, $late, $index) {
    $early + ($late - $early) * ($index / 9)
}
function Get-Line($stubAmount, $annualAmount, $index) {
    if ($index -eq 0) {
        $stubAmount * $q4Fraction + $annualAmount * $fy27Fraction
    } else { $annualAmount }
}
function Get-OperatingPath($case, $mode, $peak) {
    $rows = @()
    $corp = $opening.CorporateAUA
    $ind = $opening.IndependentAUA
    $broker = $opening.BrokerageAUA
    $cash = $opCash0
    $nonCash = $openingNonCash
    $loan = $preExistingLoans
    $ppe = $opening.PPE
    $intang = $opening.Intang
    $goodwill = $opening.Goodwill
    $debt = $debt0
    $equity = $equity0
    $coreAnnual = $q4.Core * 4
    $prevUnits = $auc0
    $prevRevenue = 0
    $newIntangGross = 0.0
    $newFixed = @()
    $dcaAccounts = $dcaAccounts0

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $year = 2027 + $i
        $startAua = $corp + $ind + $broker
        $organic = $startAua * $case.Flow[$i]
        $acquired = $startAua * $case.Acquired[$i]
        $convert = $broker * $conversion[$i]
        $marketMark = $market[$i]
        if ($case.Id -eq 'A2' -and $period -eq 2) { $marketMark -= 0.019 }
        $nextCorp = $corp * (1 + $marketMark) + $organic * $case.CorpFlow + $acquired * 0.60 + $convert
        $nextInd = $ind * (1 + $marketMark) + $organic * 0.13 + $acquired * 0.10
        $nextBroker = $broker * (1 + $marketMark) + $organic * (0.87 - $case.CorpFlow) + $acquired * 0.30 - $convert
        $endAua = $nextCorp + $nextInd + $nextBroker
        $endWeight = if ($i -eq 1) { 0.80 } else { 0.50 }
        $avgCorp = (1-$endWeight) * $corp + $endWeight * $nextCorp
        $avgInd = (1-$endWeight) * $ind + $endWeight * $nextInd
        $avgBroker = (1-$endWeight) * $broker + $endWeight * $nextBroker
        $avgAua = $avgCorp + $avgInd + $avgBroker

        $advisory = Get-Line $q4.Advisory ($avgCorp * 1000 * (Get-Blend $case.AdvStart $case.AdvEnd $i)) $i
        $sales = Get-Line $q4.Sales ($avgBroker * 1000 * (Get-Blend 0.00297 $case.SalesEnd $i) * $salesActivity[$i]) $i
        $trails = Get-Line $q4.Trails ($avgBroker * 1000 * (Get-Blend 0.00203 $case.TrailsEnd $i)) $i
        $commissions = $sales + $trails
        $competition = if ($case.Reprice -gt 0) { @(0.20,0.65,0.95,1.,1.,1.,1.,1.,1.,1.)[$i] } else { 0.0 }
        $icaBalance = $avgAua * 1000 * $case.BaseIcaShare * $cashSorting[$i] * (1 - 0.16 * $competition)
        $dcaGrowth = 0.015 + 0.60 * ($organic + $acquired) / ($corp + $ind) + 0.25 * $convert / $startAua
        $dcaAccountEnd = $dcaAccounts * (1 + $dcaGrowth)
        $fixedTarget = 0.64 * $icaBalance
        $fixedAmount = 0.0
        $couponDollars = 0.0
        foreach ($vintage in @($icaMaturities) + @($newFixed)) {
            $fraction = if ($vintage.Year -gt $year) { 1.0 } elseif ($vintage.Year -eq $year) { 0.50 } else { 0.0 }
            $fixedAmount += $vintage.Amount * $fraction
            $couponDollars += $vintage.Amount * $vintage.Yield * $fraction
        }
        if ($fixedAmount -gt $fixedTarget) {
            $couponDollars *= $fixedTarget / $fixedAmount
            $fixedAmount = $fixedTarget
        }
        $newCoupon = $policy[$i] + 0.0030
        $renewed = $fixedTarget - $fixedAmount
        $newFixed += @{ Year = $year + 4; Amount = $renewed; Yield = $newCoupon }
        $grossIca = $couponDollars + $renewed * $newCoupon + ($icaBalance - $fixedTarget) * ($policy[$i] + 0.0005)
        $icaRate = $grossIca / $icaBalance - 0.0040 - $case.Reprice * $competition
        $ica = Get-Line $q4.ICA ($icaBalance * $icaRate) $i
        $dcaFee = ($dcaFees | Where-Object {$_.Min -le $policy[$i]} | Select-Object -Last 1).Fee
        $avgDcaAccounts = ($dcaAccounts + $dcaAccountEnd) / 2 * (1 - 0.08 * $competition)
        $dca = Get-Line $q4.DCA ($avgDcaAccounts * $dcaFee * 12 / 1000 * (1 - (1-$case.DcaMult) * $competition)) $i
        $sweep = $ica + $dca
        $sponsorRate = Get-Blend 0.000628 0.000587 $i
        $sponsor = Get-Line $q4.Sponsor ($avgAua * 1000 * $sponsorRate) $i
        $independentFee = Get-Line $q4.IndependentFee ($avgInd * 1000 * 0.00040) $i
        $service = Get-Line $q4.Service ($avgAua * 1000 * 0.000281) $i
        $trades = Get-Line $q4.Transactions ($avgAua * 1000 * 0.000124 * $salesActivity[$i]) $i
        $netInterestOther = Get-Line $q4.NetInterestOther ($avgAua * 1000 * (0.000065 + 0.00050 * $policy[$i])) $i
        $remaining = $independentFee + $service + $trades + $netInterestOther
        $revenue = $advisory + $commissions + $sweep + $sponsor + $remaining

        $payoutRate = if ($i -le 6) {
            $case.PayoutStart + ($case.PayoutMid - $case.PayoutStart) * $i / 6
        } else {
            $case.PayoutMid + ($case.PayoutEnd - $case.PayoutMid) * ($i - 6) / 3
        }
        $payout = ($advisory + $commissions) * $payoutRate
        if ($i -eq 0) {
            $payout += ($q4.Advisory + $q4.Sales + $q4.Trails) * $q4Fraction * ($q4.PayoutRate - $payoutRate)
        }
        $clear = Get-Line $q4.Clearing (0.020 + 0.0110 * $commissions) $i
        $volumeGrowth = [math]::Max(-0.02, $avgAua / $prevUnits - 1)
        $coreAnnual *= (1 + 0.027 - $case.CoreProductivity + $case.CoreElastic * $volumeGrowth)
        $core = Get-Line $q4.Core $coreAnnual $i
        $promo = Get-Line $q4.Promo ($revenue * $case.Promo * $salesActivity[$i]) $i
        $sbc = Get-Line $q4.SBC (0.099 * [math]::Pow($coreAnnual / 2.260,0.85)) $i
        $regularCompliance = Get-Line $q4.Reg (0.029 + $coreAnnual * 0.003) $i
        $integration = Get-Line $q4.Integration $case.Integration[$i] $i
        $remedy = if ($case.Id -eq 'A4') { @(0.,0.100,0.030,0.020,0.017,0.017,0.017,0.017,0.017,0.018)[$i] } else { 0.0 }
        $loanAmort = Get-Line $q4.LoanAmort ($loan * 0.147) $i

        $capex = Get-Line $q4.Capex ($revenue * ($ordinaryCapex[$i] + $case.CapexPremium)) $i
        $depreciation = Get-Line $q4.PPEDep (0.265 * ($ppe + 0.42 * $capex)) $i
        $acquisition = Get-Line $q4.Mna ($acquired * 1000 * $case.MnaPrice + $case.PracticeSpend * (1+0.025*$i)) $i
        $newIntang = $acquisition * 0.62
        $acquiredAmort = Get-Line $q4.IntangAmort ($legacyAmort[$i] + ($newIntangGross + $newIntang/2) / 14) $i
        $da = $depreciation + $acquiredAmort
        $opex = $payout + $clear + $core + $promo + $sbc + $regularCompliance + $integration + $remedy + $loanAmort + $da
        $ebit = $revenue - $opex

        $stressNwc = if ($i -eq 1) { $case.PeakRegUse } elseif ($i -eq 2) { 0.08 } else { 0.0 }
        $cashEnd = $opCash0 * (0.65 + 0.35 * $endAua/$auc0)
        # Hold a common platform base and scale the collateral/receivable portion.
        $nonCashEnd = $openingNonCash * (0.35 + 0.65 * $endAua/$auc0) + $stressNwc
        $wc = $cashEnd + $nonCashEnd - $cash - $nonCash
        $recruitedRate = 0.030 + [math]::Max(0.0,$case.Flow[$i]-0.015)*0.28 + $case.LoanPremium*10
        $recruited = $startAua * 1000 * $recruitedRate
        $loanRun = ($recruited * (0.0063 + $case.LoanPremium) + $startAua * 1000 * 0.000135)
        if ($i -eq 1) { $loanRun *= 0.79 }
        $loanCash = Get-Line $q4.LoanCash $loanRun $i
        if ($i -eq 0) { $loanCash += $case.RetentionDrain }
        $loanEnd = $loan + $loanCash - $loanAmort

        if ($mode -eq 'Peak' -and $period -gt $peak.Period) {
            $ebit = $revenue * $peak.Margin
            $capex = $revenue * $peak.Capex / $peak.Revenue
            $depreciation = $revenue * $peak.Depreciation / $peak.Revenue
            $acquiredAmort = $revenue * $peak.IntangAmort / $peak.Revenue
            $da = $depreciation + $acquiredAmort
            $cashEnd = $revenue * $peak.OpCash / $peak.Revenue
            $nonCashEnd = $revenue * $peak.NetWorking / $peak.Revenue
            $wc = $cashEnd + $nonCashEnd - $cash - $nonCash
        }
        $ppeEnd = $ppe + $capex - $depreciation
        $intangEnd = $intang + $newIntang - $acquiredAmort
        if ($intangEnd -lt 0 -or $ppeEnd -lt 0) { throw "Capital balance depleted in $($case.Id) period $period." }
        $goodwillEnd = $goodwill + $acquisition - $newIntang
        $otherReinvest = $loanCash - $loanAmort + $acquisition
        $netInvest = $capex - $da + $wc + $otherReinvest
        $newBorrow = $l * $netInvest
        if ($mode -eq 'NoBorrow') { $newBorrow = [math]::Min(0.0,$newBorrow) }
        $rate = $debtRates[$i] + $case.Spread
        $interest = ($debt - $opening.FinancingObligation) * $rate +
            $opening.FinancingObligation * $opening.FinancingCoupon
        $taxRate = if ($i -eq 0) { $taxRate1 } else { $taxRateLong }
        $pretax = $ebit - $interest
        $tax = [math]::Max(0.0,$pretax*$taxRate - $(if ($i -eq 0) { $taxCredit } else { 0 }))
        $netIncome = $pretax - $tax
        $ownerCash = $netIncome - $netInvest + $newBorrow
        $debtEnd = $debt + $newBorrow
        $equityEnd = $equity + $netIncome - $ownerCash
        $capital = $cashEnd + $nonCashEnd + $loanEnd + $ppeEnd + $intangEnd + $goodwillEnd
        $error = $capital - $debtEnd - $equityEnd
        if ([math]::Abs($error) -gt 1e-9) { throw "Unbalanced $($case.Id) period $period by $error." }
        $rows += [pscustomobject]@{
            Id=$case.Id; Period=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Revenue=$revenue; Growth=if ($i -eq 0) { $null } else {$revenue/$prevRevenue-1}
            AUA=$endAua; CorpAUA=$nextCorp; IndAUA=$nextInd; BrokerAUA=$nextBroker
            Organic=$organic; Acquired=$acquired; Conversion=$convert; ICA=$ica; DCA=$dca; ICABalance=$icaBalance; ICAYield=$icaRate
            DCAAccounts=$avgDcaAccounts; DCAFee=$dcaFee
            Advice=$advisory; Commission=$commissions; Sales=$sales; Trails=$trails; Sweep=$sweep; Sponsor=$sponsor
            Remaining=$remaining; IndependentFees=$independentFee; Service=$service; Trades=$trades; NetInterestOther=$netInterestOther
            Payout=$payout; Clearing=$clear; Core=$core; Promo=$promo; SBC=$sbc; RegularCompliance=$regularCompliance
            Integration=$integration; Remedy=$remedy; LoanAmort=$loanAmort; Depreciation=$depreciation; IntangAmort=$acquiredAmort
            DandA=$da; Ebit=$ebit; Margin=$ebit/$revenue; BorrowingRate=$rate; Interest=$interest
            Nopat=$ebit*(1-$taxRate); Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            Capex=$capex; WC=$wc; LoanCash=$loanCash; Acquisition=$acquisition; OtherReinvest=$otherReinvest
            NetInvestment=$netInvest; Refi=$debtSchedule[$i]; NetBorrow=$newBorrow; OwnerCash=$ownerCash
            OpCash=$cashEnd; NetWorking=$nonCashEnd; AdvisorLoans=$loanEnd; PPE=$ppeEnd
            Intang=$intangEnd; Goodwill=$goodwillEnd; InvestedCapital=$capital
            OpenDebt=$debt; Debt=$debtEnd; Equity=$equityEnd; BalanceError=$error
        }
        $corp = $nextCorp
        $ind = $nextInd
        $broker = $nextBroker
        $cash = $cashEnd
        $nonCash = $nonCashEnd
        $loan = $loanEnd
        $ppe = $ppeEnd
        $intang = $intangEnd
        $goodwill = $goodwillEnd
        $debt = $debtEnd
        $equity = $equityEnd
        $dcaAccounts = $dcaAccountEnd
        $prevUnits = $avgAua
        $prevRevenue = $revenue
        $newIntangGross += $newIntang
    }
    return $rows
}

function Get-Value($rows, $case, $r, $mode) {
    $end = $rows[-1]
    $newReturn = if ($case.R -gt 0) { $case.R } else { $r }
    $terminalEbit = $end.Ebit * (1 + $terminalGrowth)
    $terminalNopat = $terminalEbit * (1 - $taxRateLong)
    $terminalInterest = ($end.Debt - $opening.FinancingObligation) * $end.BorrowingRate +
        $opening.FinancingObligation * $opening.FinancingCoupon
    $terminalNi = ($terminalEbit - $terminalInterest) * (1 - $taxRateLong)
    $terminalInvest = $terminalGrowth / $newReturn * $terminalNopat
    $terminalBorrow = if ($mode -eq 'NoBorrow') { 0.0 } else { $l * $terminalInvest }
    $terminalCash = $terminalNi - $terminalInvest + $terminalBorrow
    $terminalValue = $terminalCash / ($r - $terminalGrowth)
    $pvYears = 0.0
    foreach ($row in $rows) {
        $pvYears += $row.OwnerCash / [math]::Pow(1+$r,$row.Period)
    }
    $pvTerminal = $terminalValue / [math]::Pow(1+$r,$end.Period)
    [pscustomobject]@{
        PerShare=($pvYears+$pvTerminal+$excess)*1000/$shares
        PVYears=$pvYears; PVTerminal=$pvTerminal; R=$newReturn; ReinvestRate=$terminalGrowth/$newReturn
        TerminalRevenue=$end.Revenue*(1+$terminalGrowth); TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest
        TerminalTax=($terminalEbit-$terminalInterest)*$taxRateLong
        TerminalNI=$terminalNi; TerminalInvestment=$terminalInvest; TerminalBorrow=$terminalBorrow
        TerminalCash=$terminalCash; TerminalValue=$terminalValue
    }
}

$lastFormatted = "{0:P6}" -f $l
"Discount {0:P2}; L {1}; period 1 equals Q4 * {2:P6} + FY27 * {3:P6}; opening op cash {4:F6}; other net operating WC {5:F6}; loan {6:F6}; capital {7:F6}; debt {8:F6}; model equity {9:F6}" -f $discount,$lastFormatted,$q4Fraction,$fy27Fraction,$opCash0,$openingNonCash,$preExistingLoans,$opCapital0,$debt0,$equity0
$histAvg = 0.0
for ($h=1; $h -lt $history.Count; $h++) {
    $p = $history[$h]
    $b = $history[$h-1]
    $avgCapital = ($p.Debt + $p.Equity + $b.Debt + $b.Equity)/2
    if ($p.Year -eq 'TTM') { $avgCapital = $sepCapital }
    $reportedRoic = $p.Ebit * (1-$p.Tax) / $avgCapital
    $adjRoic = ($p.Ebit+$p.Adj)*(1-$p.Tax)/$avgCapital
    if ($p.Year -ne 'TTM') { $histAvg += $adjRoic / 3 }
    '{0} historical invested capital {1:F3}, ROIC {2:P2}, normalized {3:P2}' -f $p.Year,$avgCapital,$reportedRoic,$adjRoic
}
"FY23-25 average adjusted ROIC {0:P2}" -f $histAvg
$all = @()
$result = @()
$terminalOutput = @()
foreach ($scenario in $scenarios) {
    $path = Get-OperatingPath $scenario 'Base' $null
    $peak = $path | Sort-Object -Property @{Expression='Margin';Descending=$true},'Period' | Select-Object -First 1
    $baseVal = Get-Value $path $scenario $discount 'Base'
    $downVal = Get-Value $path $scenario ($discount-0.01d) 'Base'
    $upVal = Get-Value $path $scenario ($discount+0.01d) 'Base'
    $noBorrowPath = Get-OperatingPath $scenario 'NoBorrow' $null
    $noVal = Get-Value $noBorrowPath $scenario $discount 'NoBorrow'
    $peakPath = Get-OperatingPath $scenario 'Peak' $peak
    $peakVal = Get-Value $peakPath $scenario $discount 'Peak'
    $competitive = $scenario.Clone()
    $competitive.R = 0
    $competitiveVal = Get-Value $path $competitive $discount 'Base'
    $all += $path
    $terminalOutput += $baseVal | Select-Object @{n='Id';e={$scenario.Id}},*
    $result += [pscustomobject]@{
        Id=$scenario.Id; Name=$scenario.Name; Probability=$scenario.Prob; Value=$baseVal.PerShare
        Minus100=$downVal.PerShare; Plus100=$upVal.PerShare; NoBorrow=$noVal.PerShare
        PeakMargin=$peakVal.PerShare; PeakPeriod=$peak.Period; PeakEbitMargin=$peak.Margin
        CompetitiveR=$competitiveVal.PerShare
        P5=$path[4].Revenue; P5Gap=$path[4].Revenue/$scenario.Size5-1
        P10=$path[9].Revenue; P10Gap=$path[9].Revenue/$scenario.Size10-1
        P10Margin=$path[9].Margin; P10Growth=$path[9].Growth
    }
}
$transferred = $auc0 * 1000 * $distress.Transferred
$franchise = $transferred * $distress.Price
$loansRecovered = $preExistingLoans * $distress.LoanRecovery
$ppeRecovered = $opening.PPE * $distress.PpeRecovery
$netEstate = $franchise + $loansRecovered + $ppeRecovered + $distress.NetOperatingRecovery - $distress.AdminAndClaims
$deficit = $netEstate - $debt0
$rawDefault = ($deficit * 1000 / $shares) / [math]::Pow(1+$discount,$distress.Period)
$zero = [math]::Max(0.0,$rawDefault)
$rawDown = ($deficit * 1000 / $shares) / [math]::Pow(1+$discount-0.01d,$distress.Period)
$rawUp = ($deficit * 1000 / $shares) / [math]::Pow(1+$discount+0.01d,$distress.Period)
"A6 AUA transferred {0:F3}, rights {1:F3}, loans {2:F3}, PPE {3:F3}, net estate {4:F3}, deficit {5:F3}, raw/share {6:F3}, minus 100 raw {7:F3}, plus 100 raw {8:F3}" -f $transferred,$franchise,$loansRecovered,$ppeRecovered,$netEstate,$deficit,$rawDefault,$rawDown,$rawUp
$result += [pscustomobject]@{
    Id=$distress.Id; Name=$distress.Name; Probability=$distress.Prob; Value=$zero
    Minus100=[math]::Max(0.0,$rawDown); Plus100=[math]::Max(0.0,$rawUp); NoBorrow=$zero; PeakMargin=$zero
}
if (($result | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum -ne 1.0) { throw 'Probabilities must sum to one.' }
foreach ($variant in @('Value','Minus100','Plus100','NoBorrow','PeakMargin')) {
    $weighted = ($result | ForEach-Object { $_.$variant * $_.Probability } | Measure-Object -Sum).Sum
    'Weighted {0}: {1:F4}' -f $variant,$weighted
}
$result | ConvertTo-Csv -NoTypeInformation
$terminalOutput | ConvertTo-Csv -NoTypeInformation
if (-not $SummaryOnly) {
    $all | ConvertTo-Csv -NoTypeInformation
}
if ($WriteSchedules) {
    $all | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation -Encoding UTF8
    $result | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation -Encoding UTF8
    $terminalOutput | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation -Encoding UTF8
}
