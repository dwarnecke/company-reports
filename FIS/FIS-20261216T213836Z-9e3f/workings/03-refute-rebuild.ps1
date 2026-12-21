param(
    [switch]$Export, [switch]$PreserveFundingCeiling, [switch]$IssuerTaxTail,
    [switch]$CorrectOpeningClaims, [switch]$CorrectFrozenFunding
)

$ErrorActionPreference = 'Stop'
# Driver assumptions only. This program never loads the Model's valuation functions or schedules.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$riskFree = [decimal]'.0484'
$erp = [decimal]'.0462'
$auditRate = $riskFree + $erp
$basic = [decimal]'515.470244'
$options = [decimal]1
$auditShares = $basic + $options
$fy26Forecast = (([decimal]13445 + [decimal]13505) / 2)
$stubRevenue = $fy26Forecast - [decimal]10126
$economicCapexLtm = [decimal]1174 + 1086 - 806
$contractSpendLtm = [decimal]469 + 292 - 304
$auditDebt = [decimal]16865 + 3904
$auditEquity = [decimal]16231
$equityInvestments = [decimal]13 + 196
$earnOut = [decimal]125
$interestClaim = [decimal]0
if ($CorrectOpeningClaims) { $interestClaim = 93 }
$bridge = $equityInvestments - $earnOut - $interestClaim
$auditCapital = $auditDebt + $auditEquity - $bridge
$debtShare = $auditDebt / $auditCapital
$dateAudit = [datetime]'2026-12-16'
$daysPast = ($dateAudit - [datetime]'2026-09-30').Days
$daysQuarter = ([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$sweep = (([decimal]2150 + 2250) / 2 - 1861) * $daysPast / $daysQuarter + 100 - [decimal]'.44' * $basic
$openingAuditDebt = $auditDebt - $sweep
$ninetyDayToAnnual = ([decimal]$daysQuarter - $daysPast) / $daysQuarter
$calendarPart = [decimal]([datetime]'2027-12-16' - [datetime]'2026-12-31').Days / ([datetime]'2027-12-31' - [datetime]'2026-12-31').Days
$periodDates = @(1..10 | ForEach-Object { $dateAudit.AddYears($_) })
$startCash = [decimal]740 + 25
$startWc = [decimal]587 + 2357 + 247 + 1294 - 25 - 2361 - 638 - 939 + $interestClaim
$startTech = [decimal]10349 - 6010
$startContract = [decimal]1306
$startPpa = [decimal]6010
$goodwillAndMisc = [decimal]25002 + 1840 - 196
$opLiabilityAndMinority = [decimal]832 + 1965 - 125 + 3
$minority = [decimal]3
$normalTax = [decimal]'.25'
$goodwillAnnualFederalShield = [decimal]5600 / 15 * [decimal]'.21'
$lastTaxStub = [decimal]15 / 31 / 12
$perpetuityGrowth = [decimal]'.0275'
$scalableExposure = [decimal[]]@(0,.55,.0624)
$costInflation = [decimal[]]@(.021,.029,.026,.025,.023)
$costReduction = [decimal[]]@(.38,1,.87,.75,.60)
$companyGrowth = [decimal]'.024'
$scenarioKey = @('A','B','C','D')
$epsRound = [MidpointRounding]::AwayFromZero

function Get-CumulativeProduct {
    param([decimal[]]$Factors)
    $result = [decimal]1
    foreach ($factor in $Factors) { $result *= $factor }
    $result
}

function Get-AccumulatedFactors {
    param([decimal[]]$Growth, [int]$Through)
    Get-CumulativeProduct @(0..$Through | ForEach-Object { 1 + $Growth[$_] })
}

function Get-AuditScenario {
    param([string]$Key, [decimal]$Hurdle, [switch]$NoNewLoans, [switch]$HoldRatios, [switch]$CapTerminalDraw, [switch]$AddTaxTail, [switch]$AlignFrozenFunding)

    $path = $scenarioRows[$Key]
    $cohortBases = [decimal[]]@((3385 + 1145),(4020 + 1290),(2456 + 850))
    $fourthQuarter = [decimal[]]@(1145,1290,850,($stubRevenue-1145-1290-850))
    $unitVectors = @($path.CoreUnits,$path.PayUnits,$path.CapitalUnits)
    $feeVectors = @($path.CorePrice,$path.PayPrice,$path.CapitalPrice)
    $fittedCost = $costRates
    $fees = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    for ($i = 0; $i -lt 10; $i++) {
        $pricingFade = [decimal]1 - [Math]::Max(0, $i - 6) / [decimal]5
        $fees[$i] = $path.PayPrice[$i] - ([decimal]'.004' * $pricingFade)
    }
    $feeVectors[1] = $fees

    $startingNwc = $startWc + $startCash
    $techAsset = $startTech
    $contractAsset = $startContract
    $boughtAssets = $startPpa
    $debt = $openingAuditDebt
    $equity = $auditCapital - $debt - $minority
    $discount = [decimal]1
    $discountOne = [decimal]1 / (1 + $Hurdle)
    $earlyValue = [decimal]0
    $forecast = [System.Collections.Generic.List[object]]::new()
    for ($i = 0; $i -lt 10; $i++) {
        $gross = [decimal[]]@(0,0,0,$path.Corporate[$i])
        if ($i -eq 0) { $gross[3] = $gross[3] * $calendarPart + $fourthQuarter[3] * $ninetyDayToAnnual }
        $segmentSpend = [decimal[]]@(0,0,0)
        $costByType = [decimal[]]@(0,0,0,0,0)
        $cyclicalActivity = $cycleShape[$i] * [decimal]'.10'
        for ($s = 0; $s -lt 3; $s++) {
            $volIndex = (Get-AccumulatedFactors $unitVectors[$s] $i) * (1 - $cyclicalActivity * $scalableExposure[$s])
            $feeIndex = Get-AccumulatedFactors $feeVectors[$s] $i
            $gross[$s] = $cohortBases[$s] * $volIndex * $feeIndex
            for ($c = 0; $c -lt 5; $c++) {
                $fixed = $fixedCostFractions[$c]
                $costIndex = Get-CumulativeProduct @(0..$i | ForEach-Object {
                    (1 + $costInflation[$c]) * (1 - $path.Productivity[$_] * $costReduction[$c])
                })
                $spend = $cohortBases[$s] * $fittedCost[$s][$c] * ($fixed + $volIndex * (1 - $fixed)) * $costIndex
                if ($c -eq 1) { $spend += $gross[$s] * [decimal]'.012' }
                if ($i -eq 0) { $spend = $spend * $calendarPart + $fourthQuarter[$s] * $fittedCost[$s][$c] * $ninetyDayToAnnual }
                $segmentSpend[$s] += $spend
                $costByType[$c] += $spend
            }
            if ($i -eq 0) { $gross[$s] = $gross[$s] * $calendarPart + $fourthQuarter[$s] * $ninetyDayToAnnual }
        }
        $sales = $gross[0] + $gross[1] + $gross[2] + $gross[3]
        $shared = [decimal]955 * ([decimal]'.72' * (Get-CumulativeProduct @(0..$i | ForEach-Object { 1 + $companyGrowth })) + [decimal]'.28' * $sales / $fy26Forecast)
        $grossEbitda = $sales - $segmentSpend[0] - $segmentSpend[1] - $segmentSpend[2] - $shared
        $capexRate = [decimal]'.105' + $path.CapexExtra[$i]
        $techRate = [decimal]'.068' - [decimal]'.002' * $i / 9
        $contractAmortRate = [decimal]'.032'
        $wcRate = [decimal]'.043'
        if ($HoldRatios -and $i -ge 7) {
            $anchor = $forecast[6]
            $capexRate = $anchor.CapexRate
            $techRate = $anchor.TechRate
            $contractAmortRate = $anchor.ContractAmortRate
            $wcRate = $anchor.WcRate
        }
        $capex = $sales * $capexRate
        $techDa = $sales * $techRate
        $contractDa = $sales * $contractAmortRate
        $da = $techDa + $contractDa
        $contractCapex = $sales * ([decimal]'.035' + $path.ContractExtra[$i])
        $periodOperatingCash = $startCash * $sales / $fy26Forecast
        $ordinaryWc = $sales * $wcRate
        $endWc = $ordinaryWc + $periodOperatingCash
        $investment = ($capex - $da) + ($endWc - $startingNwc) + $contractCapex
        $ebit = $grossEbitda - $path.Transition[$i] - $da
        if ($HoldRatios -and $i -ge 7) { $ebit = $sales * $anchor.Margin }
        $fundingEbitda = if ($AlignFrozenFunding -and $HoldRatios -and $i -ge 7) {
            $ebit + $da + $path.Transition[$i]
        } else { $grossEbitda }
        $bookEbit = $ebit - $ppaRoll[$i]
        $coupon = [decimal]'.04' + ([decimal]'.047' + $path.Spread - [decimal]'.04') * $refinancePressure[$i]
        if ($Key -eq 'D' -and $i -eq 1) { $coupon += [decimal]'.008' }
        $openingInterest = $debt * $coupon
        $shelter = [decimal]$taxShelter[$i]
        if ($Key -eq 'D' -and $i -in 1,2,3) { $shelter *= [decimal]'.70' }
        $cashTax = [Math]::Max([decimal]0, ($ebit - $openingInterest) * $normalTax - $shelter)
        $bookTax = [Math]::Max([decimal]0, ($bookEbit - $openingInterest) * $normalTax)
        $bookIncome = $bookEbit - $openingInterest - $bookTax - $minority
        $netIncome = $ebit - $openingInterest - $cashTax - $minority
        $prefinancing = $netIncome - $investment
        $headroom = $path.FundingCeiling * $fundingEbitda - $debt
        $debtDelta = if ($headroom -lt 0) {
            -[Math]::Min(-$headroom, [Math]::Max([decimal]0, $prefinancing - $path.Dividends[$i]))
        } else { [Math]::Min($headroom, $debtShare * $investment) }
        if ($NoNewLoans) { $debtDelta = [Math]::Min([decimal]0, $debtDelta) }
        $cashFlow = $netIncome - $investment + $debtDelta
        $debtBefore = $debt
        $debt += $debtDelta
        $equity += $netIncome - $ppaRoll[$i] - $cashFlow
        $techAsset += $capex - $techDa
        $contractAsset += $contractCapex - $contractDa
        $boughtAssets -= $ppaRoll[$i]
        $assets = $endWc + $techAsset + $contractAsset + $boughtAssets + $goodwillAndMisc
        $difference = $assets - $debt - $equity - $opLiabilityAndMinority
        if ([Math]::Abs($difference) -gt [decimal]'.00000001') { throw "$Key opening-to-ending roll was out by $difference in period $i" }
        $discount *= $discountOne
        $pv = $cashFlow * $discount
        $earlyValue += $pv
        $forecast.Add([pscustomobject][ordered]@{
            Key=$Key; P=($i+1); Date=$periodDates[$i]; Core=$gross[0]; Payments=$gross[1]; Capital=$gross[2]; Corporate=$gross[3]; Revenue=$sales
            Direct=$costByType[0]; Labor=$costByType[1]; Cloud=$costByType[2]; Shared=$costByType[3]; Other=$costByType[4]; CorporateCost=$shared; Transition=$path.Transition[$i]
            EbitdaFunding=$fundingEbitda; Ebit=$ebit; Margin=$ebit/$sales; Ppa=$ppaRoll[$i]; BookTax=$bookTax; CashTax=$cashTax; BookNet=$bookIncome; NormalNet=$netIncome
            Interest=$openingInterest; Coupon=$coupon; InitialDebt=$debtBefore; Borrow=$debtDelta; FCF=$cashFlow; PVOwner=$pv
            Capex=$capex; Da=$da; WcFlow=($endWc-$startingNwc); OtherInvestment=$contractCapex; NetInvestment=$investment
            CapexRate=$capexRate; TechRate=$techRate; ContractAmortRate=$contractAmortRate; WcRate=$wcRate
            OpCash=$periodOperatingCash; Wc=$ordinaryWc; TechAssets=$techAsset; ContractAssets=$contractAsset; PpaAssets=$boughtAssets; Assets=$assets; Debt=$debt; Equity=$equity; BalanceError=$difference
        })
        $startingNwc = $endWc
    }
    $closing = $forecast[9]
    $marginalReturn = if ($path.Moat) { [decimal]'.12' } else { $Hurdle }
    $oneMore = 1 + $perpetuityGrowth
    $terminalNopat = $closing.Ebit * $oneMore * (1 - $normalTax)
    $fwdInterest = $debt * $closing.Coupon
    $terminalNet = $terminalNopat - ($fwdInterest * (1 - $normalTax)) - $minority
    $futureInvestment = $terminalNopat * ($perpetuityGrowth / $marginalReturn)
    $targetLoan = $futureInvestment * $debtShare
    $stableHeadroom = $path.FundingCeiling * ($closing.Ebit * $oneMore + $closing.Da * $oneMore + $path.Transition[9] * $oneMore) - $debt
    $loan = if ($NoNewLoans) { [decimal]0 } else { $targetLoan }
    $presentFundingAdjustment = [decimal]0
    $financeTransition = [System.Collections.Generic.List[object]]::new()
    if ($CapTerminalDraw -and ($stableHeadroom -lt $loan)) {
        # Rebuild the financing transition until normal borrowing resumes, then reconcile
        # interest with the resulting opening debt for the remaining growing stream.
        $runDebt = $debt
        $baseNopat = $terminalNopat
        $baseInvest = $futureInvestment
        $normalLoan = $loan
        $ebitdaLimit = $stableHeadroom + $debt
        $distribute = [decimal]$path.Dividends[9] * $oneMore
        $residualDf = [decimal]1
        $residualBaseDebt = $debt
        for ($t = 1; $t -le 40; $t++) {
            $residualDf *= $discountOne
            $headroom = $ebitdaLimit - $runDebt
            $baseInterest = $residualBaseDebt * $closing.Coupon
            $actualInterest = $runDebt * $closing.Coupon
            $cashBeforeFinancing = $baseNopat - $actualInterest * (1 - $normalTax) - $minority - $baseInvest
            if ($AddTaxTail -and $t -le 4) { $cashBeforeFinancing += $goodwillAnnualFederalShield }
            if ($AddTaxTail -and $t -eq 5) { $cashBeforeFinancing += $goodwillAnnualFederalShield * $lastTaxStub }
            $permitted = if ($headroom -lt 0) {
                -[Math]::Min(-$headroom, [Math]::Max([decimal]0, $cashBeforeFinancing - $distribute))
            } else { [Math]::Min($normalLoan, $headroom) }
            $gap = ($baseInterest - $actualInterest) * (1 - $normalTax) + $permitted - $normalLoan
            $presentFundingAdjustment += $gap * $residualDf
            $financeTransition.Add([pscustomobject]@{
                P=(10+$t); StartDebt=$runDebt; Limit=$ebitdaLimit; UsualDraw=$normalLoan
                Permitted=$permitted; CashGap=$gap; ActualInterest=$actualInterest
            })
            $runDebt += $permitted
            $residualBaseDebt += $normalLoan
            if ($permitted -eq $normalLoan -and $normalLoan -le $ebitdaLimit * $perpetuityGrowth) {
                $annualInterestSaving = ($residualBaseDebt - $runDebt) * $closing.Coupon * (1 - $normalTax)
                $presentFundingAdjustment += $annualInterestSaving / $Hurdle * $residualDf
                break
            }
            $baseNopat *= $oneMore
            $baseInvest *= $oneMore
            $normalLoan *= $oneMore
            $ebitdaLimit *= $oneMore
            $distribute *= $oneMore
        }
    }
    $perpetuityCashFlow = $terminalNet - $futureInvestment + $loan
    $valueAtTen = $perpetuityCashFlow / ($Hurdle - $perpetuityGrowth)
    $taxTailPvAtTen = [decimal]0
    if ($AddTaxTail) {
        # Deductibility of the stated goodwill alone. Four full years remain after Dec. 16, 2036
        # with December 2036 apportioned from the date through month end.
        $shortDiscount = [decimal]1
        for ($t = 1; $t -le 4; $t++) {
            $shortDiscount *= $discountOne
            $taxTailPvAtTen += $shortDiscount * $goodwillAnnualFederalShield
        }
        $taxTailPvAtTen += $shortDiscount * $discountOne * $goodwillAnnualFederalShield * $lastTaxStub
    }
    $pvResidual = ($valueAtTen + $presentFundingAdjustment + $taxTailPvAtTen) * $discount
    $raw = ($earlyValue + $pvResidual + $bridge) / $auditShares
    [pscustomobject]@{
        Key=$Key; Name=$path.Name; Probability=$path.Probability; Data=$forecast; Raw=$raw; Value=[Math]::Max([decimal]0,$raw)
        P1=$forecast[0].Revenue; P5=$forecast[4].Revenue; P10=$closing.Revenue
        Explicit=$earlyValue; TerminalPv=$pvResidual; TerminalNopat=$terminalNopat; TerminalInvestment=$futureInvestment
        TerminalInterest=$fwdInterest; TerminalNet=$terminalNet; TerminalLoan=$loan; TerminalOwner=$perpetuityCashFlow; TerminalValue=$valueAtTen
        Headroom=$stableHeadroom; FundingAdjustment=$presentFundingAdjustment; FinanceTransition=$financeTransition
        TaxTail=$taxTailPvAtTen; Discount10=$discount
    }
}

function Get-AuditWorkout {
    param([decimal]$Hurdle)
    $claims = 18500 + 650 + 125 + 3
    $enterpriseBid = [decimal]1850 * 8
    $commonResidual = $enterpriseBid + $equityInvestments - $claims
    $oneDiscount = [decimal]1 / (1 + $Hurdle)
    $p3Factor = Get-CumulativeProduct @($oneDiscount,$oneDiscount,$oneDiscount)
    $raw = $commonResidual * $p3Factor / $auditShares
    [pscustomobject]@{Key='E';Name=$distress.Name;Probability=$distress.Probability;Value=[Math]::Max([decimal]0,$raw);Raw=$raw;Explicit=0;TerminalPv=0}
}

function Get-AuditRun {
    param([decimal]$Hurdle, [switch]$NoNewLoans, [switch]$HoldRatios, [switch]$CapTerminalDraw, [switch]$AddTaxTail, [switch]$AlignFrozenFunding)
    foreach ($key in $scenarioKey) {
        Get-AuditScenario $key $Hurdle -NoNewLoans:$NoNewLoans -HoldRatios:$HoldRatios -CapTerminalDraw:$CapTerminalDraw -AddTaxTail:$AddTaxTail -AlignFrozenFunding:$AlignFrozenFunding
    }
    Get-AuditWorkout $Hurdle
}

if ((Get-CumulativeProduct @(1.05,1.05,1)) -ne [decimal]'1.1025') { throw 'Decimal check failed.' }
if (($auditCapital - $interestClaim) -ne 36916 -or $calendarPart -ne ([decimal]350 / 365) -or $stubRevenue -ne 3349) {
    throw 'Opening source audit failed.'
}
$switches = @{ CapTerminalDraw=$PreserveFundingCeiling; AddTaxTail=$IssuerTaxTail; AlignFrozenFunding=$CorrectFrozenFunding }
$center = @(Get-AuditRun $auditRate @switches)
$lower = @(Get-AuditRun ($auditRate - [decimal]'.01') @switches)
$higher = @(Get-AuditRun ($auditRate + [decimal]'.01') @switches)
$credit = @(Get-AuditRun $auditRate -NoNewLoans @switches)
$held = @(Get-AuditRun $auditRate -HoldRatios @switches)
$weightedRaw = [decimal]0
$weightedPrinted = [decimal]0
$probabilities = [decimal]0
for ($i = 0; $i -lt $center.Count; $i++) {
    $item = $center[$i]
    $roundedValue = [Math]::Round($item.Value, 2, $epsRound)
    $weightedPrinted += $roundedValue * $item.Probability
    $weightedRaw += $item.Value * $item.Probability
    $probabilities += $item.Probability
    if ($item.Probability -ge [decimal]'.10' -and $item.Probability % [decimal]'.05' -ne 0) { throw 'Invalid probability step.' }
    '{0} | P {1:P0} | value {2:N6} | raw {3:N6} | explicit PV {4:N3} | terminal PV {5:N3} | rates {6:N2}/{7:N2} | no draw {8:N2} | freeze {9:N2}' -f $item.Key,$item.Probability,$item.Value,$item.Raw,$item.Explicit,$item.TerminalPv,$lower[$i].Value,$higher[$i].Value,$credit[$i].Value,$held[$i].Value
    if ($item.Key -ne 'E') {
        '  revenue {0:N2}/{1:N2}/{2:N2} | terminal NOPAT {3:N2} | investment {4:N2} | interest {5:N2} | loan {6:N2} | owner {7:N2} | P11 funding headroom {8:N2} | P10 finance adjustment {9:N2} | P10 tax tail {10:N2}' -f $item.P1,$item.P5,$item.P10,$item.TerminalNopat,$item.TerminalInvestment,$item.TerminalInterest,$item.TerminalLoan,$item.TerminalOwner,$item.Headroom,$item.FundingAdjustment,$item.TaxTail
        $first = $item.Data[0]
        $last = $item.Data[9]
        '  P1 book/owner net {0:N2}/{1:N2}, P2 book/owner net {2:N2}/{3:N2} | Incremental EBIT per revenue dollar {4:P2} | ending debt {5:N2} | P7 normalized margin {6:P2}' -f $first.BookNet,$first.NormalNet,$item.Data[1].BookNet,$item.Data[1].NormalNet,(($last.Ebit-$first.Ebit)/($last.Revenue-$first.Revenue)),$last.Debt,$item.Data[6].Margin
        foreach ($adjustedYear in $item.FinanceTransition) {
            '  P{0} debt {1:N2} cap {2:N2} normal draw {3:N2} allowed change {4:N2} owner cash difference {5:N2}' -f $adjustedYear.P,$adjustedYear.StartDebt,$adjustedYear.Limit,$adjustedYear.UsualDraw,$adjustedYear.Permitted,$adjustedYear.CashGap
        }
    }
}
if ([Math]::Abs($probabilities-1) -gt [decimal]'.000000001') { throw 'Invalid total probability.' }
'Opening debt / L / shares / cash bridge / risk-free / ERP: {0:N6} / {1:P8} / {2:N6} / {3:N2} / {4:P2} / {5:P2}' -f $openingAuditDebt,$debtShare,$auditShares,$bridge,$riskFree,$erp
'Historical: cash-inclusive LTM capex {0:N0} and contract additions {1:N0}' -f $economicCapexLtm,$contractSpendLtm
'Weighted raw {0:N9} | printed-input weighted {1:N9} | published weighted {2:N2}' -f $weightedRaw,$weightedPrinted,([Math]::Round($weightedPrinted,2,$epsRound))
if ($Export) {
    foreach ($item in $center | Where-Object Key -ne 'E') {
        $target = Join-Path $PSScriptRoot ("03-refute-schedule-{0}.csv" -f $item.Key)
        $item.Data | Export-Csv -LiteralPath $target -Encoding UTF8 -NoTypeInformation
    }
}
