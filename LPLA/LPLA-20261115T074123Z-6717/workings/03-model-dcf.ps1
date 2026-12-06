# LPL Financial Holdings Inc. (LPLA) model-stage scenario DCF.
# Units are USD millions except per-share amounts, percentages, bps, dates and shares.
# Inputs are stated before calculations so later stages can change and rerun them.

$ErrorActionPreference = 'Stop'

# Known-value decimal arithmetic test required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

function D([string]$value) { return [decimal]$value }
function P([decimal]$value) { return $value / [decimal]100 }
function A([string]$csv) {
    return @($csv.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}
function Round2([decimal]$value) { return [math]::Round($value, 2) }
function Round4([decimal]$value) { return [math]::Round($value, 4) }

# COMMON INPUTS
$valuationDate = [datetime]'2026-11-15'
$treasury10Y = D '0.0515'      # 5.15%, 2026-11-13, U.S. Treasury daily par curve
$impliedErp = D '0.0441'       # 4.41%, 2026-11-01, Damodaran trailing-12m adjusted payout
$r = $treasury10Y + $impliedErp
$g = D '0.03'
$shares = D '78.178413'        # millions; 77.868413m cover + 0.310m dilutive equivalents
$excessAssets = D '162.759'    # corporate cash 562.759 less 400.000 operating minimum
$grossDebtSep30 = D '7836.000'
$bookEquitySep30 = D '5812.318'
$investedCapitalSep30 = $grossDebtSep30 + $bookEquitySep30 - $excessAssets
$L = $grossDebtSep30 / $investedCapitalSep30
$clientAssetsSep30 = D '2564600' # 2026-09-30 client assets
$advisorLoansSep30 = D '3979.817'

# The filing balance sheet predates valuation by 46 days. The bridge excludes these
# already elapsed cash flows from DCF and rolls debt/IC/advisor loans to valuation.
$stubDays = D '46'
$daysInYear = D '365'
$q3GrossProfitRunRate = D '6647.600'
$stubNetInvestmentRatio = D '0.13' # capex-D&A+WC+loan net+other, Q4 run-rate judgment
$stubAdvisorLoanNetRatio = D '0.06'
$stubNnaAnnual = D '0.045'          # Q3 annualized organic NNA rate
$stubMarketAnnual = D '0.03'        # neutral stub-period judgment, not a market quote
$stubNetInvestment = $q3GrossProfitRunRate * $stubNetInvestmentRatio * $stubDays / $daysInYear
$stubDebt = $L * $stubNetInvestment
$openingInvestedCapital = $investedCapitalSep30 + $stubNetInvestment
$openingDebt = $grossDebtSep30 + $stubDebt
$openingAdvisorLoans = $advisorLoansSep30 + ($q3GrossProfitRunRate * $stubAdvisorLoanNetRatio * $stubDays / $daysInYear)
$clientAssetsOpen = $clientAssetsSep30 * ([decimal]1 + (($stubNnaAnnual+$stubMarketAnnual)*$stubDays/$daysInYear))

# P1 comparison anchors from Q3 2026 and management's Q4 outlook.
$runRateRevenue = D '21376.000'
$runRateAdjustedPretaxMarginOnGP = D '38.6'
$runRateCapex = D '918.800'
$runRateDandA = D '760.524'
$runRateTaxRate = D '26.5'
$q4GuidedTotalDandAAnnualized = D '812.000' # 130 PP&E D&A + c.73 intangible amortization, x4
$commonwealthRunRateEbitdaTarget = D '415.000' # by Q4 2027

# Each array is period 1 through 10. Percentages are entered as percentage points.
# Market return is a scenario condition, not a market forecast or market quote.
$scenarios = @(
    [ordered]@{
        ID='O1'; Name='Scaled flywheel'; Probability=D '0.24'
        Nna=A '7,8,9,9,8,7,6,5,3,1.5'
        Market=A '5,5,5,4.5,4,3.5,3,2.5,2,2'
        GpYieldBps=A '27,27.4,27.5,27.4,27.2,26.9,26.6,26.4,26.2,26'
        GpMargin=A '31.2,31.4,31.6,31.8,32,32,32,32,32,32'
        EbitOnGp=A '40,41,41.5,41,40,39.5,39,38.5,38,37.5'
        DandAOnGp=A '12,11,10,9,8,8,8,8,8,8'
        CapexOnGp=A '13,12,11,10,8,8,8.2,8.3,8.4,8.5'
        WcOnGp=A '3,3,3,3,3,2.5,2,1.8,1.4,1'
        LoanCashOnGp=A '14,13,12,11,10,9,8.5,8,7.5,7'
        LoanAmortOnGp=A '10,9.5,9,8,7,6.5,6,5.8,5.6,5.5'
        OtherReinvestOnGp=A '3,3,2.5,2.5,2,2,1.8,1.5,1.2,1'
        Tax=A '26.5,26.3,26.2,26,25.8,25.7,25.6,25.5,25.5,25.5'
        InterestRate=A '5.3,5.3,5.2,5.2,5.1,5.1,5.1,5.1,5.1,5.1'
    },
    [ordered]@{
        ID='O2'; Name='Competitive balance'; Probability=D '0.45'
        Nna=A '5,5.5,5.5,5,4.5,4,3.5,3,2,1'
        Market=A '5,5,5,4.5,4,3.5,3,2.5,2,2'
        GpYieldBps=A '26.2,26.4,26.5,26.4,26.2,26,25.8,25.6,25.4,25.2'
        GpMargin=A '31,31.1,31.2,31.3,31.4,31.5,31.5,31.5,31.5,31.5'
        EbitOnGp=A '38.5,39,39,38.5,38,37.8,37.5,37,36.5,36'
        DandAOnGp=A '12,11,10,9.5,9,9,8.8,8.5,8.3,8'
        CapexOnGp=A '13,12,11,10,9,9,9,9,8.8,8.5'
        WcOnGp=A '3,3,3,3,3,2.5,2,1.8,1.4,1'
        LoanCashOnGp=A '15,15,14,13.5,13,12,11,10,9,8'
        LoanAmortOnGp=A '9.5,9,8.5,8,8,7.8,7.5,7.2,6.8,6.5'
        OtherReinvestOnGp=A '3,3,3,3,3,2.8,2.5,2,1.5,1'
        Tax=A '26.5,26.3,26.2,26,25.8,25.7,25.6,25.5,25.5,25.5'
        InterestRate=A '5.4,5.4,5.3,5.3,5.2,5.2,5.2,5.2,5.2,5.2'
    },
    [ordered]@{
        ID='O3'; Name='Recruiting treadmill'; Probability=D '0.22'
        Nna=A '5,5,5,5,5,4.5,4,3.5,2,1'
        Market=A '5,5,5,4.5,4,3.5,3,2.5,2,2'
        GpYieldBps=A '25.7,25.5,25.3,25.1,24.9,24.8,24.7,24.6,24.5,24.4'
        GpMargin=A '30.5,30.4,30.3,30.2,30.1,30,30,30,30,30'
        EbitOnGp=A '36.5,36,35.5,35,34.5,34,34,33.5,33,32.5'
        DandAOnGp=A '12,11,10.5,10,10,9.8,9.5,9,8.5,8'
        CapexOnGp=A '13,12,11,10,9,9,9,9,8.8,8.5'
        WcOnGp=A '3,3,3,3,3,2.5,2,1.8,1.4,1'
        LoanCashOnGp=A '19,20,20,19,19,18,17,15,13.5,12'
        LoanAmortOnGp=A '9,9.5,10,10,9,9,9,9,9.2,9.5'
        OtherReinvestOnGp=A '3,3,3,3,3,3,2.5,2,1.5,1'
        Tax=A '26.5,26.3,26.2,26,25.8,25.7,25.6,25.5,25.5,25.5'
        InterestRate=A '5.7,5.8,5.8,5.9,5.9,5.9,5.9,5.9,5.9,5.9'
    },
    [ordered]@{
        ID='O4'; Name='Service fracture'; Probability=D '0.07'
        Nna=A '-5,-4,-2,0,1,2,2,2,1.5,1'
        Market=A '3,3,3,3,3,2.5,2.5,2,2,2'
        GpYieldBps=A '23.5,22.5,22.5,23,23.5,24,24.2,24.3,24.4,24.5'
        GpMargin=A '29.5,28,28,28.5,29,29.5,29.7,29.8,29.9,30'
        EbitOnGp=A '28,18,15,18,22,25,27,29,30,31'
        DandAOnGp=A '13.5,12,11,10,9,8.5,8,8,8,8'
        CapexOnGp=A '10,8,7,7,7,7.5,8,8.3,8.4,8.5'
        WcOnGp=A '0,-1,-1,0,1,1,1,1,1,1'
        LoanCashOnGp=A '6,4,3,4,6,7,7,7,7,7'
        LoanAmortOnGp=A '10,9,8,7,7,6.5,6,5.8,5.6,5.5'
        OtherReinvestOnGp=A '20,18,14,12,10,8,6,4,2,1'
        Tax=A '26.5,26.3,26.2,26,25.8,25.7,25.6,25.5,25.5,25.5'
        InterestRate=A '6.3,6.8,7,6.8,6.5,6.3,6.1,6,5.9,5.9'
    }
)

function Get-DiscountFactor([int]$period, [decimal]$rate) {
    $factor = [decimal]1
    1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    return [decimal]1 / $factor
}

function Get-ArrayValue($scenario, [string]$field, [int]$index, [bool]$preFade) {
    if ($preFade -and $index -ge 5) { return [decimal]$scenario[$field][4] }
    return [decimal]$scenario[$field][$index]
}

function Invoke-OperatingScenario($scenario, [bool]$zeroBorrow, [bool]$preFade, [decimal]$discountRate) {
    $rows = @()
    $assets = $clientAssetsOpen
    $debt = $openingDebt
    $ic = $openingInvestedCapital
    $advisorLoans = $openingAdvisorLoans
    $pv = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $nna = Get-ArrayValue $scenario 'Nna' $i $preFade
        $market = Get-ArrayValue $scenario 'Market' $i $preFade
        $gpYieldBps = Get-ArrayValue $scenario 'GpYieldBps' $i $preFade
        $gpMargin = Get-ArrayValue $scenario 'GpMargin' $i $preFade
        $ebitMargin = Get-ArrayValue $scenario 'EbitOnGp' $i $preFade
        $dandaRatio = Get-ArrayValue $scenario 'DandAOnGp' $i $preFade
        $capexRatio = Get-ArrayValue $scenario 'CapexOnGp' $i $preFade
        $wcRatio = Get-ArrayValue $scenario 'WcOnGp' $i $preFade
        $loanCashRatio = Get-ArrayValue $scenario 'LoanCashOnGp' $i $preFade
        $loanAmortRatio = Get-ArrayValue $scenario 'LoanAmortOnGp' $i $preFade
        $otherRatio = Get-ArrayValue $scenario 'OtherReinvestOnGp' $i $preFade
        $taxRate = Get-ArrayValue $scenario 'Tax' $i $preFade
        $interestRate = Get-ArrayValue $scenario 'InterestRate' $i $preFade

        $assetGrowth = P ($nna + $market)
        $endAssets = $assets * ([decimal]1 + $assetGrowth)
        $averageAssets = ($assets + $endAssets) / [decimal]2
        $grossProfit = $averageAssets * $gpYieldBps / [decimal]10000
        $revenue = $grossProfit / (P $gpMargin)
        $ebit = $grossProfit * (P $ebitMargin)
        $interest = $debt * (P $interestRate)
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * (P $taxRate) } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $danda = $grossProfit * (P $dandaRatio)
        $capex = $grossProfit * (P $capexRatio)
        $wc = $grossProfit * (P $wcRatio)
        $loanCash = $grossProfit * (P $loanCashRatio)
        $loanAmort = $grossProfit * (P $loanAmortRatio)
        $other = $grossProfit * (P $otherRatio)
        $netInvestment = $capex - $danda + $wc + $loanCash - $loanAmort + $other
        $netBorrowing = if ($zeroBorrow) { [decimal]0 } else { $L * $netInvestment }
        $ownerCash = $netIncome + $danda - $capex - $wc - $loanCash + $loanAmort - $other + $netBorrowing
        $endDebt = $debt + $netBorrowing
        $endIc = $ic + $netInvestment
        $endAdvisorLoans = $advisorLoans + $loanCash - $loanAmort
        $df = Get-DiscountFactor ($i + 1) $discountRate
        $pvCash = $ownerCash * $df
        $pv += $pvCash

        $rows += [pscustomobject][ordered]@{
            Period=($i+1); EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Nna=$nna; Market=$market; EndAssets=$endAssets; Revenue=$revenue
            GrossProfit=$grossProfit; GpMargin=$gpMargin; Ebit=$ebit; EbitMargin=$ebitMargin
            OpeningDebt=$debt; InterestRate=$interestRate; Interest=$interest; Pretax=$pretax
            TaxRate=$taxRate; Tax=$tax; NetIncome=$netIncome; DandA=$danda; Capex=$capex
            WorkingCapital=$wc; LoanCash=$loanCash; LoanAmort=$loanAmort; OtherReinvest=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OwnerCashMargin=([decimal]100*$ownerCash/$grossProfit); EndDebt=$endDebt
            InvestedCapital=$endIc; AdvisorLoans=$endAdvisorLoans; DiscountFactor=$df; PvOwnerCash=$pvCash
        }
        $assets=$endAssets; $debt=$endDebt; $ic=$endIc; $advisorLoans=$endAdvisorLoans
    }

    # Terminal year uses 3% revenue/GP growth and period-10 operating ratios.
    # Other reinvestment is the residual identified platform/succession investment
    # needed to grow invested capital at g, making the terminal balance sheet cohere.
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    $terminalGp = $terminalRevenue * (P $last.GpMargin)
    $terminalEbit = $terminalGp * (P $last.EbitMargin)
    $terminalInterest = $last.EndDebt * (P $last.InterestRate)
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * (P $last.TaxRate) } else { [decimal]0 }
    $terminalNi = $terminalPretax - $terminalTax
    $terminalDanda = $terminalGp * ($last.DandA/$last.GrossProfit)
    $terminalCapex = $terminalGp * ($last.Capex/$last.GrossProfit)
    $terminalWc = $terminalGp * ($last.WorkingCapital/$last.GrossProfit)
    $terminalLoanCash = $terminalGp * ($last.LoanCash/$last.GrossProfit)
    $terminalLoanAmort = $terminalGp * ($last.LoanAmort/$last.GrossProfit)
    $terminalNetInvestmentTarget = $last.InvestedCapital * $g
    $terminalOther = $terminalNetInvestmentTarget - ($terminalCapex-$terminalDanda+$terminalWc+$terminalLoanCash-$terminalLoanAmort)
    $terminalNetInvestment = $terminalCapex-$terminalDanda+$terminalWc+$terminalLoanCash-$terminalLoanAmort+$terminalOther
    $terminalNetBorrowing = if ($zeroBorrow) { [decimal]0 } else { $L*$terminalNetInvestment }
    $terminalOwnerCash = $terminalNi+$terminalDanda-$terminalCapex-$terminalWc-$terminalLoanCash+$terminalLoanAmort-$terminalOther+$terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($discountRate-$g)
    $terminalDf = Get-DiscountFactor 10 $discountRate
    $pvTerminal = $terminalValue*$terminalDf
    $enterpriseEquityCashValue = $pv+$pvTerminal
    $equityValue = $enterpriseEquityCashValue+$excessAssets
    $perShare = $equityValue/$shares
    $terminalNopat = $terminalEbit*([decimal]1-(P $last.TaxRate))
    # Total reinvestment / NOPAT makes g/reinvestment directly comparable to
    # the invested-capital return; financing is handled separately in owner cash.
    $reinvestmentRate = if ($terminalNopat -ne 0) { $terminalNetInvestment/$terminalNopat } else { [decimal]0 }
    $impliedRonic = if ($reinvestmentRate -gt 0) { $g/$reinvestmentRate } else { [decimal]0 }
    $balanceSheetReturn = $terminalNopat/$last.InvestedCapital

    return [pscustomobject]@{
        Rows=$rows; PvExplicit=$pv; TerminalRevenue=$terminalRevenue; TerminalGrossProfit=$terminalGp
        TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax
        TerminalNetIncome=$terminalNi; TerminalDandA=$terminalDanda; TerminalCapex=$terminalCapex
        TerminalWorkingCapital=$terminalWc; TerminalLoanCash=$terminalLoanCash
        TerminalLoanAmort=$terminalLoanAmort; TerminalOtherReinvest=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        EquityValue=$equityValue; PerShare=$perShare; ReinvestmentRate=$reinvestmentRate
        ImpliedRonic=$impliedRonic; BalanceSheetReturn=$balanceSheetReturn
    }
}

function Invoke-FundingBreak([decimal]$discountRate) {
    # Event path: financing closes after period 2. Thereafter the reorganized entity
    # yields no common receipts. Common recovery is zero as a stated judgment.
    $rows=@(); $assets=$clientAssetsOpen; $debt=$openingDebt; $ic=$openingInvestedCapital; $pv=[decimal]0
    $nna=A '-12,-20,0,0,0,0,0,0,0,0'; $market=A '-10,-10,0,0,0,0,0,0,0,0'
    $yield=A '20,16,0,0,0,0,0,0,0,0'; $gpMargin=A '28,25,0,0,0,0,0,0,0,0'
    $ebitMargin=A '5,-10,0,0,0,0,0,0,0,0'; $interestRate=A '8,12,0,0,0,0,0,0,0,0'
    $dandaRatio=A '17.6,14,0,0,0,0,0,0,0,0'; $capexRatio=A '8,4,0,0,0,0,0,0,0,0'
    $wcRatio=A '-3,-5,0,0,0,0,0,0,0,0'; $loanCashRatio=A '2,0,0,0,0,0,0,0,0,0'
    $loanAmortRatio=A '8,10,0,0,0,0,0,0,0,0'; $otherRatio=A '20,25,0,0,0,0,0,0,0,0'
    for($i=0;$i -lt 10;$i++) {
        if($i -lt 2) {
            $endAssets=$assets*([decimal]1+(P ($nna[$i]+$market[$i]))); $avg=($assets+$endAssets)/2
            $gp=$avg*$yield[$i]/10000; $revenue=$gp/(P $gpMargin[$i]); $ebit=$gp*(P $ebitMargin[$i])
            $interest=$debt*(P $interestRate[$i]); $pretax=$ebit-$interest; $tax=[decimal]0; $ni=$pretax
            $danda=$gp*(P $dandaRatio[$i]); $capex=$gp*(P $capexRatio[$i]); $wc=$gp*(P $wcRatio[$i])
            $loanCash=$gp*(P $loanCashRatio[$i]); $loanAmort=$gp*(P $loanAmortRatio[$i]); $other=$gp*(P $otherRatio[$i])
            $netInvestment=$capex-$danda+$wc+$loanCash-$loanAmort+$other; $netBorrowing=[decimal]0
            $ownerCash=$ni+$danda-$capex-$wc-$loanCash+$loanAmort-$other
            $ic=$ic+$netInvestment; $assets=$endAssets
        } else {
            $endAssets=[decimal]0; $revenue=[decimal]0; $gp=[decimal]0; $ebit=[decimal]0; $interest=[decimal]0
            $pretax=[decimal]0; $tax=[decimal]0; $ni=[decimal]0; $danda=[decimal]0; $capex=[decimal]0
            $wc=[decimal]0; $loanCash=[decimal]0; $loanAmort=[decimal]0; $other=[decimal]0
            $netInvestment=[decimal]0; $netBorrowing=[decimal]0; $ownerCash=[decimal]0
        }
        $df=Get-DiscountFactor ($i+1) $discountRate; $pvCash=$ownerCash*$df; $pv+=$pvCash
        $rows += [pscustomobject][ordered]@{Period=($i+1);EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd');Nna=$nna[$i];Market=$market[$i];EndAssets=$endAssets;Revenue=$revenue;GrossProfit=$gp;Ebit=$ebit;Interest=$interest;Pretax=$pretax;Tax=$tax;NetIncome=$ni;DandA=$danda;Capex=$capex;WorkingCapital=$wc;LoanCash=$loanCash;LoanAmort=$loanAmort;OtherReinvest=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;EndDebt=$debt;InvestedCapital=$ic;DiscountFactor=$df;PvOwnerCash=$pvCash}
    }
    # The research-stage excess asset is added once, as in every outcome. It is
    # insufficient to offset the required owner funding; common recovery is zero.
    $recovery=[decimal]0; $unfloored=$pv+$recovery+$excessAssets; $unflooredPerShare=$unfloored/$shares
    return [pscustomobject]@{Rows=$rows;PvExplicit=$pv;Recovery=$recovery;UnflooredEquityValue=$unfloored;UnflooredPerShare=$unflooredPerShare;EquityValue=[decimal]0;PerShare=[decimal]0}
}

# RUN MODELS AND VALIDATE PROBABILITIES
$results=@(); $probabilitySum=[decimal]0
foreach($scenario in $scenarios) {
    $base=Invoke-OperatingScenario $scenario $false $false $r
    $zero=Invoke-OperatingScenario $scenario $true $false $r
    $preFade=Invoke-OperatingScenario $scenario $false $true $r
    $lowRate=Invoke-OperatingScenario $scenario $false $false ($r-(D '0.01'))
    $highRate=Invoke-OperatingScenario $scenario $false $false ($r+(D '0.01'))
    $results += [pscustomobject]@{Scenario=$scenario;Base=$base;ZeroBorrow=$zero;PreFade=$preFade;LowRate=$lowRate;HighRate=$highRate}
    $probabilitySum += $scenario.Probability
}
$fundingScenario=[ordered]@{ID='O5';Name='Funding break';Probability=D '0.02'}
$funding=Invoke-FundingBreak $r; $fundingLow=Invoke-FundingBreak ($r-(D '0.01')); $fundingHigh=Invoke-FundingBreak ($r+(D '0.01'))
$probabilitySum += $fundingScenario.Probability
if ([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001) { throw "Probability sum is $probabilitySum" }

$weighted=[decimal]0; $weightedZero=[decimal]0; $weightedPreFade=[decimal]0; $weightedLowRate=[decimal]0; $weightedHighRate=[decimal]0
foreach($result in $results) {
    $weighted += $result.Scenario.Probability*$result.Base.PerShare
    $weightedZero += $result.Scenario.Probability*$result.ZeroBorrow.PerShare
    $weightedPreFade += $result.Scenario.Probability*$result.PreFade.PerShare
    $weightedLowRate += $result.Scenario.Probability*$result.LowRate.PerShare
    $weightedHighRate += $result.Scenario.Probability*$result.HighRate.PerShare
}
$weighted += $fundingScenario.Probability*$funding.PerShare
$weightedZero += $fundingScenario.Probability*$funding.PerShare
$weightedPreFade += $fundingScenario.Probability*$funding.PerShare
$weightedLowRate += $fundingScenario.Probability*$fundingLow.PerShare
$weightedHighRate += $fundingScenario.Probability*$fundingHigh.PerShare

# OUTPUT
"Known decimal test: 2 + 3 = $known"
"Rate: $treasury10Y + $impliedErp = $r"
"IC at 2026-09-30: $grossDebtSep30 + $bookEquitySep30 - $excessAssets = $investedCapitalSep30"
"L: $grossDebtSep30 / $investedCapitalSep30 = $L"
"Stub net investment: $stubNetInvestment; stub debt: $stubDebt; opening IC: $openingInvestedCapital; opening debt: $openingDebt; opening advisor loans: $openingAdvisorLoans; opening client assets: $clientAssetsOpen"
"Probability sum: $probabilitySum"
""
foreach($result in $results) {
    $s=$result.Scenario; $b=$result.Base
    "===== $($s.ID) $($s.Name) ====="
    "Value/share base=$([math]::Round([double]$b.PerShare,2)); zero borrowing=$([math]::Round([double]$result.ZeroBorrow.PerShare,2)); pre-fade=$([math]::Round([double]$result.PreFade.PerShare,2)); r-100bp=$([math]::Round([double]$result.LowRate.PerShare,2)); r+100bp=$([math]::Round([double]$result.HighRate.PerShare,2))"
    "INCOME SCHEDULE"
    $b.Rows | Select-Object Period,EndDate,@{n='NNA%';e={Round2 $_.Nna}},@{n='Mkt%';e={Round2 $_.Market}},@{n='Assets';e={Round2 $_.EndAssets}},@{n='Revenue';e={Round2 $_.Revenue}},@{n='GP';e={Round2 $_.GrossProfit}},@{n='EBIT';e={Round2 $_.Ebit}},@{n='Interest';e={Round2 $_.Interest}},@{n='Tax';e={Round2 $_.Tax}},@{n='NI';e={Round2 $_.NetIncome}} | Format-Table -AutoSize | Out-String -Width 240
    "OWNER CASH / BALANCE SHEET"
    $b.Rows | Select-Object Period,@{n='D&A';e={Round2 $_.DandA}},@{n='Capex';e={Round2 $_.Capex}},@{n='WC';e={Round2 $_.WorkingCapital}},@{n='LoanCash';e={Round2 $_.LoanCash}},@{n='LoanAmort';e={Round2 $_.LoanAmort}},@{n='Other';e={Round2 $_.OtherReinvest}},@{n='NetInv';e={Round2 $_.NetInvestment}},@{n='NetBorrow';e={Round2 $_.NetBorrowing}},@{n='OwnerCash';e={Round2 $_.OwnerCash}},@{n='OC%GP';e={Round2 $_.OwnerCashMargin}},@{n='Debt';e={Round2 $_.EndDebt}},@{n='IC';e={Round2 $_.InvestedCapital}},@{n='DF';e={Round4 $_.DiscountFactor}},@{n='PV';e={Round2 $_.PvOwnerCash}} | Format-Table -AutoSize | Out-String -Width 260
    "Terminal: revenue=$([math]::Round([double]$b.TerminalRevenue,2)); GP=$([math]::Round([double]$b.TerminalGrossProfit,2)); EBIT=$([math]::Round([double]$b.TerminalEbit,2)); NI=$([math]::Round([double]$b.TerminalNetIncome,2)); D&A=$([math]::Round([double]$b.TerminalDandA,2)); capex=$([math]::Round([double]$b.TerminalCapex,2)); WC=$([math]::Round([double]$b.TerminalWorkingCapital,2)); loan cash=$([math]::Round([double]$b.TerminalLoanCash,2)); loan amort=$([math]::Round([double]$b.TerminalLoanAmort,2)); other=$([math]::Round([double]$b.TerminalOtherReinvest,2)); net investment=$([math]::Round([double]$b.TerminalNetInvestment,2)); borrowing=$([math]::Round([double]$b.TerminalNetBorrowing,2)); owner cash=$([math]::Round([double]$b.TerminalOwnerCash,2)); TV=$([math]::Round([double]$b.TerminalValue,2)); PV explicit=$([math]::Round([double]$b.PvExplicit,2)); PV TV=$([math]::Round([double]$b.PvTerminal,2))"
    "Terminal reinvestment rate=$([math]::Round([double](100*$b.ReinvestmentRate),2))%; implied RONIC=$([math]::Round([double](100*$b.ImpliedRonic),2))%; balance-sheet return=$([math]::Round([double](100*$b.BalanceSheetReturn),2))%"
    ""
}
"===== O5 Funding break ====="
"Value/share=$($funding.PerShare); unfloored value/share=$([math]::Round([double]$funding.UnflooredPerShare,2)); common recovery=$($funding.Recovery)"
$funding.Rows | Select-Object Period,EndDate,@{n='Revenue';e={Round2 $_.Revenue}},@{n='GP';e={Round2 $_.GrossProfit}},@{n='EBIT';e={Round2 $_.Ebit}},@{n='Interest';e={Round2 $_.Interest}},@{n='NI';e={Round2 $_.NetIncome}},@{n='D&A';e={Round2 $_.DandA}},@{n='Capex';e={Round2 $_.Capex}},@{n='WC';e={Round2 $_.WorkingCapital}},@{n='LoanCash';e={Round2 $_.LoanCash}},@{n='LoanAmort';e={Round2 $_.LoanAmort}},@{n='Other';e={Round2 $_.OtherReinvest}},@{n='OwnerCash';e={Round2 $_.OwnerCash}},@{n='DF';e={Round4 $_.DiscountFactor}},@{n='PV';e={Round2 $_.PvOwnerCash}} | Format-Table -AutoSize | Out-String -Width 260
"Weighted scenario value/share=$([math]::Round([double]$weighted,2))"
"Weighted zero-borrow value/share=$([math]::Round([double]$weightedZero,2)); pre-fade=$([math]::Round([double]$weightedPreFade,2)); r-100bp=$([math]::Round([double]$weightedLowRate,2)); r+100bp=$([math]::Round([double]$weightedHighRate,2))"
