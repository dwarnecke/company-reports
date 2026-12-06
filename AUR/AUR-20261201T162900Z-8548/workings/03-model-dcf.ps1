# USD millions, millions of shares, thousands of operating miles per truck, USD per mile.
# Common/date inputs: Treasury daily par curve (Nov 30) and Damodaran monthly adjusted-payout ERP (Dec 1).
[decimal]$treasury = .0493
[decimal]$erp = .0462
$valuation = [datetime]::new(2026, 12, 1)
[decimal]$shares = 2167.45957575 # Inherited 01-research-capital working denominator.
# September 2026 10-Q assets and liabilities, and October 8-K cash guide.
[decimal]$unrestricted = 1034
[decimal]$minimumCash = 100
[decimal]$restrictedCash = 17
[decimal]$septPpe = 189
[decimal]$acquiredTech = 617
[decimal]$rightOfUse = 81
[decimal]$leaseLiability = 80
[decimal]$otherLongAssets = 42
[decimal]$otherLongLiabilities = 8
[decimal]$septOtherCurrentAssets = 27
[decimal]$septOtherCurrentLiabilities = 100
[decimal]$openingDebt = 0
[decimal]$financingCoupon = 0 # No existing debt or incremental documented funding.
[decimal]$q4OperatingAndInvestingUse = 250
[decimal]$q4AwardWithholding = 23 # Judgment using the reported Q3 cash settlement as a proxy.
[decimal]$q4Capex = 60
[decimal]$decCapex = 24
[decimal]$q4PpeDep = 8
[decimal]$monthsBeforeValuation = 2
[decimal]$q4Months = 3
[decimal]$knownPostQuarterFunding = 0
[decimal]$decRevenue = 1.35
[decimal]$decRd = 70
[decimal]$decSga = 17
[decimal]$decDirectCosts = 4

# Tax. Unfiled 2026 and future additions are partial proxies, not tax returns.
[decimal]$federalRate = .21
[decimal]$netStateRate = .03
[decimal]$filedFederalNol = 2688
[decimal]$openingNolUsable = .80
[decimal]$fy26NineMonthLoss = 727
[decimal]$lossOctNov = 257 * [decimal]2 / [decimal]3
[decimal]$newLossUsable = .85
[decimal]$federalNolLimit = .80
[decimal]$filedFederalCredits = 248
[decimal]$openingCreditUsable = .50
[decimal]$creditUseCeiling = .50
[decimal]$camtTest = 1000
[decimal]$camtRate = .15

# Operating investments. Recurring equipment wear and cash expenditures only.
[decimal]$depOnOpeningPpe = .16
[decimal]$depOnNewSpending = .08
[decimal]$depreciationInGrossCost = .65
[decimal]$assetPct = .12
[decimal]$preFadePeriod = 7
[decimal]$shock = .01
[decimal[]]$sbcPct = @(.21,.20,.19,.18,.17,.16,.15,.14,.13,.12)
[decimal[]]$prepaidRunoff = @(22,18,14,10,7,3,0,0,0,0)
[decimal[]]$coreAccruedScale = @(90,74,60,45,30,15,0,0,0,0)
[decimal[]]$coreAccruedRegional = @(65,48,35,22,12,6,0,0,0,0)
[decimal[]]$legacyTechAmortizationWeights = @(1,1,1,1,1,1,1,1,([decimal]7/[decimal]12),0)

# Historical and benchmark inputs. All from the balance sheets and operating statements cited in the report.
$aurHistory = @(
    [pscustomobject]@{ Year=2023; Assets=2235; Liquid=1348; Liabilities=250; Derivatives=24; Ebit=-835 }
    [pscustomobject]@{ Year=2024; Assets=2138; Liquid=1223; Liabilities=263; Derivatives=48; Ebit=-786 }
    [pscustomobject]@{ Year=2025; Assets=2343; Liquid=1459; Liabilities=203; Derivatives=19; Ebit=-901 }
)
$benchmark = @{ Ebit=[decimal]1361.045; Pretax=[decimal]1361.308; Tax=[decimal]337.605
    Equity25=[decimal]4311.057; Equity24=[decimal]4244.588; Debt25=[decimal]39.995
    Debt24=[decimal]59.987; Cash25=[decimal]120.091; Cash24=[decimal]108.676 }

# Jan-Nov for the first row, then full Dec-Nov years. Costs/mile exclude modeled D&A and launch costs.
# R&D, SG&A and capex in row one exclude the December 2026 stub above.
# All rows are model judgments derived from operational ramps, independent of the weigh anchors below.
$protected = @'
T,Tmi,Tr,D,Dmi,Dr,Tcost,Dcost,Service,Rd,Sga,Capex
290,140,1.90,125,150,.76,1.80,.90,28,785,188,146
420,180,1.90,1700,166,.80,1.72,.55,55,1080,255,210
500,190,1.87,4500,181,.80,1.63,.46,50,1180,300,260
500,197,1.85,9200,197,.795,1.57,.41,48,1210,335,310
500,200,1.83,16600,207,.78,1.54,.36,43,1240,385,345
490,205,1.81,25000,217,.76,1.52,.335,42,1260,405,365
470,205,1.80,33750,225,.74,1.51,.315,42,1250,425,390
450,207,1.79,42000,230,.72,1.51,.31,42,1470,535,425
430,207,1.79,48700,232,.705,1.51,.31,42,1700,650,460
410,207,1.79,51200,232,.70,1.51,.31,42,1810,705,500
'@ | ConvertFrom-Csv
$competitive = @'
T,Tmi,Tr,D,Dmi,Dr,Tcost,Dcost,Service,Rd,Sga,Capex
255,135,1.85,80,145,.66,1.88,.90,28,740,175,134
370,160,1.85,950,157,.66,1.78,.57,44,950,210,180
460,175,1.82,2500,172,.63,1.70,.50,36,950,215,188
480,183,1.80,5200,187,.61,1.63,.43,32,885,215,190
480,190,1.78,8500,198,.585,1.59,.37,29,745,215,185
455,192,1.77,12500,206,.56,1.56,.325,29,560,190,183
430,192,1.76,16750,213,.54,1.55,.30,29,455,165,180
400,193,1.75,20250,218,.52,1.55,.30,30,480,200,175
370,194,1.75,22100,220,.50,1.55,.30,31,490,220,172
345,195,1.75,23150,220,.49,1.55,.30,32,495,235,170
'@ | ConvertFrom-Csv
$regional = @'
T,Tmi,Tr,D,Dmi,Dr,Tcost,Dcost,Service,Rd,Sga,Capex
210,125,1.85,15,125,.65,1.84,.90,24,590,150,86
310,151,1.88,90,144,.65,1.77,.68,27,310,100,90
380,160,1.89,220,151,.64,1.69,.56,17,130,56,62
430,170,1.90,400,160,.63,1.57,.49,12,58,36,55
470,177,1.91,630,167,.62,1.48,.42,9,30,27,52
490,182,1.92,880,173,.61,1.44,.39,8,25,22,50
495,184,1.93,1150,179,.60,1.31,.30,7,23,20,51
500,185,1.94,1390,181,.59,1.34,.32,7,24,22,51
500,186,1.95,1500,182,.58,1.36,.33,7,24,23,52
500,187,1.97,1550,183,.58,1.37,.34,7,25,24,53
'@ | ConvertFrom-Csv
$scenarios = @(
    [pscustomobject]@{Id='A'; Name='Protected Platform'; P=[decimal]0.20; G=[decimal]0.035; R=[decimal]0.18; Wc=[decimal]0.05; Core=$coreAccruedScale; Rows=$protected; Weigh5=5600; Weigh10=14000}
    [pscustomobject]@{Id='B'; Name='Competitive Supply'; P=[decimal]0.40; G=[decimal]0.03; R=$null; Wc=[decimal]0.06; Core=$coreAccruedScale; Rows=$competitive; Weigh5=2200; Weigh10=5000}
    [pscustomobject]@{Id='C'; Name='Regional Service'; P=[decimal]0.25; G=[decimal]0.025; R=$null; Wc=[decimal]0.04; Core=$coreAccruedRegional; Rows=$regional; Weigh5=350; Weigh10=750}
)

# Distress waterfall judgments; pre-filing use excludes closing claims shown separately.
[decimal]$distressProbability = .15
[decimal]$preDistressCashUse = 780
[decimal]$distressPpeBook = 220
[decimal]$distressPpeRecovery = .30
[decimal]$distressRestrictedRecovery = .50
[decimal]$distressIpAndContracts = 20
[decimal]$distressLeaseClaim = 45
[decimal]$distressPurchaseClaim = 20
[decimal]$distressWinddown = 75
[int]$distressYears = 2

$ErrorActionPreference = 'Stop'
if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne [decimal]100) { throw 'Known-value DCF check failed.' }
$r = $treasury + $erp
$taxRate = $federalRate + $netStateRate
$stubFraction = $monthsBeforeValuation / $q4Months
$preValUse = ($q4OperatingAndInvestingUse + $q4AwardWithholding) * $stubFraction
$freeLiquidity = $unrestricted - $preValUse + $knownPostQuarterFunding
$excess = $freeLiquidity - $minimumCash
$ppeAtValuation = $septPpe + $q4Capex - $decCapex - $q4PpeDep*$stubFraction
$fixedAssets = $minimumCash + $restrictedCash + $rightOfUse + $otherLongAssets
$fixedLiabilities = $leaseLiability + $otherLongLiabilities
$septIc = $fixedAssets + $septPpe + $acquiredTech + $septOtherCurrentAssets - $fixedLiabilities - $septOtherCurrentLiabilities
$l = $openingDebt / $septIc
$openingNwc = $septOtherCurrentAssets - $septOtherCurrentLiabilities
$openingOperatingEquity = $fixedAssets + $ppeAtValuation + $acquiredTech + $openingNwc - $fixedLiabilities - $openingDebt
$openingNol = $filedFederalNol*$openingNolUsable + ($fy26NineMonthLoss + $lossOctNov)*$newLossUsable
$openingCredits = $filedFederalCredits*$openingCreditUsable

function Get-ScenarioForecast($scenario, [decimal]$discount, [decimal]$debtShare, [bool]$holdRatios) {
    $volume = foreach ($j in 0..9) {
        $inputRow = $scenario.Rows[$j]
        $tMiles = [decimal]$inputRow.T * [decimal]$inputRow.Tmi / 1000
        $dMiles = [decimal]$inputRow.D * [decimal]$inputRow.Dmi / 1000
        $tRevenue = $tMiles * [decimal]$inputRow.Tr
        if ($j -eq 0) { $tRevenue += $decRevenue }
        [pscustomobject]@{TMiles=$tMiles; DMiles=$dMiles; TRevenue=$tRevenue
            DRevenue=$dMiles * [decimal]$inputRow.Dr}
    }
    [decimal]$totalAmortizationWeights = 0
    foreach ($j in 0..9) {
        $totalAmortizationWeights += ($volume[$j].TRevenue + $volume[$j].DRevenue) * $legacyTechAmortizationWeights[$j]
    }
    $ppe = $ppeAtValuation
    $tech = $acquiredTech
    $nwc = $openingNwc
    $debt = $openingDebt
    $equity = $openingOperatingEquity
    $nol = $openingNol
    $credits = $openingCredits
    [decimal]$priorRevenue = 0
    [decimal]$pv = 0
    [decimal]$cumulativeFlow = 0
    [decimal]$peakFunding = 0
    [decimal]$denominator = 1
    $previousEbit = [decimal[]]@(0,0,0)
    $forecast = foreach ($j in 0..9) {
        $year = $j+1
        $row = $scenario.Rows[$j]
        $sales = $volume[$j]
        $revenue = $sales.TRevenue + $sales.DRevenue
        $rd = [decimal]$row.Rd
        $sga = [decimal]$row.Sga
        $capex = [decimal]$row.Capex
        $direct = $sales.TMiles*[decimal]$row.Tcost + $sales.DMiles*[decimal]$row.Dcost + [decimal]$row.Service
        if ($j -eq 0) { $rd += $decRd; $sga += $decSga; $capex += $decCapex; $direct += $decDirectCosts }
        $sbc = ($rd+$sga)*$sbcPct[$j]
        $reportedAssets = $prepaidRunoff[$j] + $assetPct*$revenue
        $reportedLiabs = $scenario.Core[$j] + ($assetPct-$scenario.Wc)*$revenue
        $ordinaryDep = $ppe*$depOnOpeningPpe + $capex*$depOnNewSpending
        $gross = $revenue - $direct - $ordinaryDep*$depreciationInGrossCost
        $ebit = $gross - $rd - $sga - $ordinaryDep*(1-$depreciationInGrossCost)
        if ($year -eq $preFadePeriod) {
            $holdMargin = $ebit/$revenue
            $holdCapex = $capex/$revenue
            $holdDep = $ordinaryDep/$revenue
            $holdNwc = ($reportedAssets-$reportedLiabs)/$revenue
        }
        if ($holdRatios -and $year -gt $preFadePeriod) {
            $ebit = $holdMargin*$revenue
            $capex = $holdCapex*$revenue
            $ordinaryDep = $holdDep*$revenue
            $reportedLiabs = $reportedAssets-$holdNwc*$revenue
        }
        $amort = $acquiredTech * $revenue * $legacyTechAmortizationWeights[$j] / $totalAmortizationWeights
        if ($year -eq 9) { $amort = $tech }
        $interest = $debt*$financingCoupon
        $pretax = $ebit - $interest
        [decimal]$tax = 0
        [decimal]$nolUsed = 0
        [decimal]$creditUsed = 0
        if ($pretax -lt 0) { $nol -= $pretax*$newLossUsable }
        else {
            $nolUsed = [math]::Min($nol, $federalNolLimit*$pretax)
            $nol -= $nolUsed
            $regular = ($pretax-$nolUsed)*$federalRate
            [decimal]$minimumFederal = 0
            if (($previousEbit[0]+$previousEbit[1]+$previousEbit[2])/[decimal]3 -gt $camtTest) {
                $minimumFederal = $camtRate*$pretax
            }
            $creditUsed = [math]::Min($credits, [math]::Min($regular*$creditUseCeiling, [math]::Max([decimal]0, $regular-$minimumFederal)))
            $credits -= $creditUsed
            $tax = [math]::Max($minimumFederal, $regular-$creditUsed) + $pretax*$netStateRate
        }
        $previousEbit = [decimal[]]@($previousEbit[1],$previousEbit[2],($ebit-$amort))
        $normNi = $pretax - $tax
        $bookNi = $normNi - $amort
        $deltaNwc = $reportedAssets-$reportedLiabs-$nwc
        $nwc += $deltaNwc
        $otherReinvestment = [decimal]0
        $netInvest = $capex-$ordinaryDep+$deltaNwc+$otherReinvestment
        $borrowing = $debtShare*$netInvest
        $flow = $normNi-$netInvest+$borrowing
        $cumulativeFlow += $flow
        $peakFunding = [math]::Max($peakFunding, -$cumulativeFlow)
        $ppe += $capex-$ordinaryDep
        $tech -= $amort
        $debt += $borrowing
        $equity += $bookNi-$flow
        $assets = $fixedAssets + $reportedAssets + $ppe + $tech
        $liabs = $fixedLiabilities+$reportedLiabs+$debt
        if ([math]::Abs($assets-$liabs-$equity) -gt [decimal]0.000001) {
            throw "Balance failed for $($scenario.Id) period $year (assets $assets, liabilities $liabs, equity $equity)"
        }
        $denominator *= 1+$discount
        $pv += $flow/$denominator
        $growth = if ($j -gt 0) { $revenue/$priorRevenue-1 } else { $null }
        $priorRevenue = $revenue
        [pscustomobject][ordered]@{ Period=$year; End=$valuation.AddYears($year).ToString('yyyy-MM-dd'); TMiles=$sales.TMiles
            DMiles=$sales.DMiles; TRevenue=$sales.TRevenue; DRevenue=$sales.DRevenue; Revenue=$revenue; Growth=$growth
            DirectCashCost=$direct; Gross=$gross; Rd=$rd; Sga=$sga; SbcMemo=$sbc; Ebit=$ebit; Margin=$ebit/$revenue
            AcquiredAmortization=$amort; BookEbit=$ebit-$amort; Interest=$interest; Taxes=$tax; BookNi=$bookNi; NormNi=$normNi
            Dep=$ordinaryDep; Capex=$capex; DeltaNwc=$deltaNwc; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvest
            Borrowing=$borrowing; Flow=$flow; PresentFlow=$flow/$denominator; CurrentOpAssets=$reportedAssets
            CurrentOpLiabs=$reportedLiabs; Nwc=$nwc; Ppe=$ppe; Tech=$tech; TotalOperatingAssets=$assets; TotalLiabs=$liabs
            Debt=$debt; CommonOperatingEquity=$equity; FederalNolUsed=$nolUsed; FederalNolRemaining=$nol; FederalCreditUsed=$creditUsed
            FederalCreditRemaining=$credits }
    }
    $last = $forecast[-1]
    $g = $scenario.G
    $newR = if ($null -eq $scenario.R) { $discount } else { $scenario.R }
    if ($g -ge $discount) { throw 'Terminal growth must be below the discount rate.' }
    $p11Revenue = $last.Revenue*(1+$g)
    $p11Ebit = $last.Margin*$p11Revenue
    $nopat = $p11Ebit*(1-$taxRate)
    $p11Ni = ($p11Ebit-$last.Debt*$financingCoupon)*(1-$taxRate)
    $terminalInvestment = ($g/$newR)*$nopat
    $p11Dep = $last.Dep*(1+$g)
    $p11DeltaNwc = $last.Nwc*$g
    $p11ImpliedCapex = $p11Dep+$terminalInvestment-$p11DeltaNwc
    $terminalFlow = $p11Ni-$terminalInvestment+$debtShare*$terminalInvestment
    $terminal = $terminalFlow/($discount-$g)
    $pvTerminal = $terminal/$denominator
    $unfloored = $pv+$pvTerminal+$excess
    [pscustomobject]@{Forecast=$forecast; Summary=[pscustomobject][ordered]@{
        Id=$scenario.Id; Name=$scenario.Name; Probability=$scenario.P; R=$newR; G=$g
        ReinvestmentShare=$g/$newR; Period11Revenue=$p11Revenue; Period11Ebit=$p11Ebit; Period11Nopat=$nopat; Period11Ni=$p11Ni
        Period11Dep=$p11Dep; Period11DeltaNwc=$p11DeltaNwc; Period11ImpliedCapex=$p11ImpliedCapex
        Period11Investment=$terminalInvestment; Period11OwnerFlow=$terminalFlow; Terminal=$terminal
        PvExplicit=$pv; PvTerminal=$pvTerminal; EquityUnfloored=$unfloored
        PeakFunding=$peakFunding; PeakFundingBeyondExcess=[math]::Max([decimal]0,$peakFunding-$excess)
        P5ServedMiles=$forecast[4].TMiles+$forecast[4].DMiles; P10ServedMiles=$last.TMiles+$last.DMiles
        PerShareUnfloored=$unfloored/$shares; PerShare=[math]::Max([decimal]0,$unfloored)/$shares
        Weigh5Gap=$forecast[4].Revenue/[decimal]$scenario.Weigh5-1; Weigh10Gap=$last.Revenue/[decimal]$scenario.Weigh10-1 }}
}

$caseResults = foreach ($scenario in $scenarios) {
    $base = Get-ScenarioForecast $scenario $r $l $false
    $lower = (Get-ScenarioForecast $scenario ($r-$shock) $l $false).Summary
    $higher = (Get-ScenarioForecast $scenario ($r+$shock) $l $false).Summary
    $unlevered = (Get-ScenarioForecast $scenario $r 0 $false).Summary
    $held = (Get-ScenarioForecast $scenario $r $l $true).Summary
    $base | Add-Member -NotePropertyName Sensitivities -NotePropertyValue ([pscustomobject][ordered]@{
        LowerRate=$lower.PerShare; LowerRateUnfloored=$lower.PerShareUnfloored
        HigherRate=$higher.PerShare; HigherRateUnfloored=$higher.PerShareUnfloored
        NoBorrowing=$unlevered.PerShare; NoBorrowingUnfloored=$unlevered.PerShareUnfloored
        HoldRatios=$held.PerShare; HoldRatiosUnfloored=$held.PerShareUnfloored
    })
    $base
}
$distressCash = [math]::Max([decimal]0, $freeLiquidity-$preDistressCashUse)
$distressAssets = $distressCash+$distressPpeBook*$distressPpeRecovery+$restrictedCash*$distressRestrictedRecovery+$distressIpAndContracts
$distressClaims = $septOtherCurrentLiabilities+$otherLongLiabilities+$distressLeaseClaim+$distressPurchaseClaim+$distressWinddown
$distressResidual = $distressAssets-$distressClaims
[decimal]$distressDiscount = 1
for ($j=0; $j -lt $distressYears; $j++) { $distressDiscount *= (1+$r) }
$distressValue = [math]::Max([decimal]0,$distressResidual)/$distressDiscount/$shares
$priorIc = $null
$historicalRoic = foreach ($annual in $aurHistory) {
    $capital = [decimal]$annual.Assets-[decimal]$annual.Liquid+$minimumCash-([decimal]$annual.Liabilities-[decimal]$annual.Derivatives)
    if ($null -ne $priorIc) { [pscustomobject]@{ Year=$annual.Year; EndIC=$capital; Roic=[decimal]$annual.Ebit/(($capital+$priorIc)/2) } }
    $priorIc = $capital
}
$benchmarkIc = ($benchmark.Equity25+$benchmark.Debt25-$benchmark.Cash25+$benchmark.Equity24+$benchmark.Debt24-$benchmark.Cash24)/2
$benchmarkRoic = $benchmark.Ebit*(1-$benchmark.Tax/$benchmark.Pretax)/$benchmarkIc
$weighted = $distressProbability*$distressValue
$totalProbability = $distressProbability
foreach ($result in $caseResults) {
    $weighted += $result.Summary.Probability*$result.Summary.PerShare
    $totalProbability += $result.Summary.Probability
}
if ($totalProbability -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
[pscustomobject][ordered]@{
    Constants=[pscustomobject]@{ R=$r; Treasury=$treasury; Erp=$erp; Shares=$shares; Excess=$excess; L=$l; TaxRate=$taxRate; SeptIC=$septIc
        PreValUse=$preValUse; CashAtValuation=$freeLiquidity; PpeAtValuation=$ppeAtValuation; OpeningEquity=$openingOperatingEquity
        OpeningFederalNol=$openingNol; OpeningFederalCredit=$openingCredits }
    PastRoic=$historicalRoic; OldDominionRoic=$benchmarkRoic; Cases=$caseResults
    Distress=[pscustomobject]@{ Id='D'; Probability=$distressProbability; CashAtStop=$distressCash; Assets=$distressAssets
        Claims=$distressClaims; ResidualUnfloored=$distressResidual; PerShareUnfloored=$distressResidual/$distressDiscount/$shares; PerShare=$distressValue }
    ProbabilityWeightedPerShare=$weighted
} | ConvertTo-Json -Depth 8
