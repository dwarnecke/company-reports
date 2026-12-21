param([switch]$Write, [switch]$TraceRebuild)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-refute-inputs.ps1')

$openingAua = $opening.CorporateAUA + $opening.IndependentAUA + $opening.BrokerageAUA
$day0 = [datetime]'2026-12-31'
$stub = ($day0 - $valuationDate).Days / 92
$first = ($valuationDate.AddYears(1) - $day0).Days / 365
$debtStart = $opening.OpeningDebt + $opening.FinancingObligation
$cashStart = $opening.Cash - $opening.Dividend
$loansStart = $opening.AdvisorLoans + $opening.OpeningDebt - $opening.SepDebtPrincipal
$operatingAssets = $opening.Segregated + $opening.ClientReceivables + $opening.BrokerReceivables +
    $opening.Restricted + $opening.Investments + $opening.OtherReceivables + $opening.OtherAssets
$operatingClaims = $opening.ClientPayables + $opening.BrokerPayables + $opening.CommissionPayables +
    $opening.AccountsPayable + $opening.OtherLiabilities - $opening.FinancingObligation
$otherWorkingStart = $operatingAssets - $operatingClaims
$carryingFinance = $opening.SepDebtCarrying + $opening.FinancingObligation
$leverage = $carryingFinance / ($carryingFinance + $opening.SepEquity)

function Blend-Fiscal([double]$run, [double]$quarter, [int]$index) {
    if ($index -eq 0) { return ($run * $first + $quarter * $stub) }
    $run
}

function Project-Case($case, [int]$fix, [string]$sensitivity, $record) {
    $corp, $self, $broker = $opening.CorporateAUA, $opening.IndependentAUA, $opening.BrokerageAUA
    $cash, $otherWorking, $loans = $cashStart, $otherWorkingStart, $loansStart
    $ppe, $intangibles, $goodwill = $opening.PPE, $opening.Intang, $opening.Goodwill
    $debt = $debtStart
    $equity = $cash + $otherWorking + $loans + $ppe + $intangibles + $goodwill - $debt
    $lastVolume = $openingAua
    $previousSales = 0
    $accounts = $dcaAccounts0
    $annualCore = 4 * $q4.Core
    $acquiredIntangibleFace = 0
    $vintages = @($icaMaturities)

    for ($i = 0; $i -lt $market.Length; $i++) {
        $period = $i + 1
        $fiscal = 2026 + $period
        $openingAssets = $corp + $self + $broker
        $marketReturn = $market[$i]
        if ($fix -lt 3 -and $case.Id -eq 'A2' -and $period -eq 2) { $marketReturn -= 0.019 }
        $netFlow = $openingAssets * $case.Flow[$i]
        $purchaseFlow = $openingAssets * $case.Acquired[$i]
        $reclassification = $broker * $conversion[$i]
        $endCorp = $corp * (1 + $marketReturn) + $netFlow * $case.CorpFlow + $purchaseFlow * 0.60 + $reclassification
        $endSelf = $self * (1 + $marketReturn) + $netFlow * 0.13 + $purchaseFlow * 0.10
        $endBroker = $broker * (1 + $marketReturn) + $netFlow * (0.87-$case.CorpFlow) + $purchaseFlow * 0.30 - $reclassification
        $endAssets = $endCorp + $endSelf + $endBroker
        $endWeight = if ($period -eq 2) { 0.8 } else { 0.5 }
        $averageCorp = 1000 * ($corp + ($endCorp - $corp) * $endWeight)
        $averageSelf = 1000 * ($self + ($endSelf - $self) * $endWeight)
        $averageBroker = 1000 * ($broker + ($endBroker - $broker) * $endWeight)
        $averageAssets = $averageCorp + $averageSelf + $averageBroker
        $fade = $i / 9.0
        $activity = $salesActivity[$i]

        $advice = Blend-Fiscal ($averageCorp * ($case.AdvStart * (1-$fade) + $case.AdvEnd * $fade)) $q4.Advisory $i
        $production = Blend-Fiscal ($averageBroker * (0.00297 * (1-$fade) + $case.SalesEnd * $fade) * $activity) $q4.Sales $i
        $trails = Blend-Fiscal ($averageBroker * (0.00203 * (1-$fade) + $case.TrailsEnd * $fade)) $q4.Trails $i
        $commission = $production + $trails
        $pressure = if ($case.Reprice -gt 0) { (@(0.20,0.65,0.95,1.,1.,1.,1.,1.,1.,1.))[$i] } else { 0 }
        $sweepRatio = $case.BaseIcaShare * $cashSorting[$i] * (1-0.16*$pressure)
        $bankCash = $averageAssets * $sweepRatio
        $replacementRate = $policy[$i] + 0.003
        $fixedCash = 0.0
        $fixedIncome = 0.0
        $surviving = 0.0
        foreach ($cohort in $vintages) {
            if ($cohort.Year -gt $fiscal) {
                $surviving += $cohort.Amount
                $weight = 1.0
            } elseif ($cohort.Year -eq $fiscal) {
                $weight = 0.5
            } else {
                continue
            }
            $fixedCash += $weight * $cohort.Amount
            $fixedIncome += $weight * $cohort.Amount * $cohort.Yield
        }
        if ($fix -ge 1) {
            $newFace = [math]::Max(0.0, 0.64 * $endAssets * 1000 * $sweepRatio - $surviving)
            $newWeight = 0.5
        } else {
            $target = 0.64 * $bankCash
            if ($fixedCash -gt $target) {
                $fixedIncome *= $target / $fixedCash
                $fixedCash = $target
            }
            $newFace = $target - $fixedCash
            $newWeight = 1
        }
        $vintages += @{Year=($fiscal+4); Amount=$newFace; Yield=$replacementRate}
        $floatPlus = if ($fix -ge 2) { 0.00125 } else { 0.00050 }
        $averageFixed = $fixedCash + $newWeight * $newFace
        $bankIncome = $fixedIncome + $newFace * $newWeight * $replacementRate +
            ($bankCash - $averageFixed) * ($policy[$i] + $floatPlus) -
            $bankCash * (0.0040 + $pressure * $case.Reprice)
        if ($averageFixed -gt $bankCash) { throw "Fixed ICA principal exceeds deposits: $($case.Id) P$period." }
        $ica = Blend-Fiscal $bankIncome $q4.ICA $i
        $accountsEnd = $accounts * (1.015 + 0.60 * ($netFlow + $purchaseFlow) / ($corp+$self) +
            0.25 * $reclassification / $openingAssets)
        $charge = ($dcaFees | Where-Object {$_.Min -le $policy[$i]} | Select-Object -Last 1).Fee
        $dca = Blend-Fiscal (0.006 * ($accounts+$accountsEnd) * $charge * (1-0.08*$pressure) *
            (1-(1-$case.DcaMult)*$pressure)) $q4.DCA $i
        $sponsor = Blend-Fiscal ($averageAssets * (0.000628 - 0.000041*$fade)) $q4.Sponsor $i
        $riaFees = Blend-Fiscal ($averageSelf * 0.00040) $q4.IndependentFee $i
        $service = Blend-Fiscal ($averageAssets * 0.000281) $q4.Service $i
        $clearingFees = Blend-Fiscal ($averageAssets * 0.000124 * $activity) $q4.Transactions $i
        $otherRevenue = Blend-Fiscal ($averageAssets * (0.000065 + 0.00050*$policy[$i])) $q4.NetInterestOther $i
        $revenue = $advice + $commission + $ica + $dca + $sponsor + $riaFees + $service + $clearingFees + $otherRevenue

        $payoutRate = if ($i -le 6) {
            ((6-$i)*$case.PayoutStart + $i*$case.PayoutMid)/6
        } else {
            ((9-$i)*$case.PayoutMid + ($i-6)*$case.PayoutEnd)/3
        }
        $payout = ($advice + $commission) * $payoutRate
        if (!$i) { $payout += ($q4.Advisory+$q4.Sales+$q4.Trails) * $stub * ($q4.PayoutRate-$payoutRate) }
        $clearingCost = Blend-Fiscal (0.020 + 0.011*$commission) $q4.Clearing $i
        $annualCore *= 1.027 - $case.CoreProductivity + $case.CoreElastic *
            [math]::Max(-0.02, $averageAssets / (1000*$lastVolume) - 1)
        $core = Blend-Fiscal $annualCore $q4.Core $i
        $promotion = Blend-Fiscal ($revenue * $case.Promo * $activity) $q4.Promo $i
        $stockComp = Blend-Fiscal (0.099 * [math]::Pow($annualCore / 2.260,0.85)) $q4.SBC $i
        $compliance = Blend-Fiscal (0.029 + 0.003*$annualCore) $q4.Reg $i
        $integrate = Blend-Fiscal $case.Integration[$i] $q4.Integration $i
        $remedies = if ($case.Id -eq 'A4') { (@(0.,0.100,0.030,0.020,0.017,0.017,0.017,0.017,0.017,0.018))[$i] } else { 0 }
        $loanAmortization = Blend-Fiscal ($loans * 0.147) $q4.LoanAmort $i
        $capex = Blend-Fiscal ($revenue * ($ordinaryCapex[$i]+$case.CapexPremium)) $q4.Capex $i
        $depreciation = Blend-Fiscal (0.265 * ($ppe + 0.42*$capex)) $q4.PPEDep $i
        $acquire = Blend-Fiscal (1000*$purchaseFlow*$case.MnaPrice + $case.PracticeSpend*(1+0.025*$i)) $q4.Mna $i
        $newIntangible = 0.62*$acquire
        $intangibleAmortization = Blend-Fiscal ($legacyAmort[$i] + ($acquiredIntangibleFace + $newIntangible/2)/14) $q4.IntangAmort $i
        $ebit = $revenue - ($payout + $clearingCost + $core + $promotion + $stockComp + $compliance +
            $integrate + $remedies + $loanAmortization + $depreciation + $intangibleAmortization)

        $regulatoryUse = if ($period -eq 2) { $case.PeakRegUse } elseif ($period -eq 3) { 0.08 } else { 0 }
        $cashEnd = $cashStart * (0.65 + 0.35*$endAssets/$openingAua)
        $otherWorkingEnd = $otherWorkingStart * (0.35 + 0.65*$endAssets/$openingAua) + $regulatoryUse
        $grossRecruited = 0.030 + 0.28*[math]::Max(0.,$case.Flow[$i]-0.015) + 10*$case.LoanPremium
        $loanRunRate = 1000*$openingAssets * ($grossRecruited*(0.0063+$case.LoanPremium) + 0.000135)
        if ($period -eq 2) { $loanRunRate *= 0.79 }
        $loanProduction = Blend-Fiscal $loanRunRate $q4.LoanCash $i
        if (!$i) { $loanProduction += $case.RetentionDrain }

        if ($sensitivity -eq 'Peak' -and $period -gt $record.Period) {
            $scale = $revenue / $record.Revenue
            $ebit = $scale*$record.EBIT
            $capex = $scale*$record.Capex
            $depreciation = $scale*$record.Depreciation
            $intangibleAmortization = $scale*$record.IntangibleAmortization
            $cashEnd = $scale*$record.OpCash
            $otherWorkingEnd = $scale*$record.OtherWorking
        }

        $workingInvestment = $cashEnd + $otherWorkingEnd - $cash - $otherWorking
        $netLoanProduction = $loanProduction - $loanAmortization
        $netInvestment = $capex - $depreciation - $intangibleAmortization +
            $workingInvestment + $netLoanProduction + $acquire
        $newFinance = $leverage*$netInvestment
        if ($sensitivity -eq 'NoBorrow') { $newFinance = [math]::Min(0.,$newFinance) }
        $debtRate = $debtRates[$i] + $case.Spread
        $interest = ($debt-$opening.FinancingObligation)*$debtRate + $opening.FinancingObligation*$opening.FinancingCoupon
        $taxRate = if (!$i) { $taxRate1 } else { $taxRateLong }
        $credit = if (!$i) { $taxCredit } else { 0 }
        $tax = [math]::Max(0.0, ($ebit-$interest)*$taxRate-$credit)
        $earnings = $ebit - $interest - $tax
        $distributed = $earnings - $netInvestment + $newFinance

        $ppe += $capex - $depreciation
        $intangibles += $newIntangible - $intangibleAmortization
        $goodwill += $acquire - $newIntangible
        $loans += $netLoanProduction
        $debt += $newFinance
        $equity += $earnings - $distributed
        $invested = $ppe + $intangibles + $goodwill + $loans + $cashEnd + $otherWorkingEnd
        $balance = $invested - $debt - $equity
        if ([math]::Abs($balance) -gt 0.000000001) { throw "Balance error in $($case.Id) P$period." }
        if ($ppe -lt 0 -or $intangibles -lt 0) { throw 'Negative asset stock.' }
        [pscustomobject]@{
            Scenario=$case.Id; Period=$period; AUA=$endAssets; Market=$marketReturn; Revenue=$revenue;
            Growth=if ($i) { $revenue/$previousSales-1 } else { $null };
            Advice=$advice; Sales=$production; Trails=$trails; ICA=$ica; DCA=$dca; FixedEnd=$surviving+$newFace;
            FixedAverage=$averageFixed; BankCash=$bankCash; Sponsor=$sponsor; RIA=$riaFees; Service=$service;
            ClearingFees=$clearingFees; OtherRevenue=$otherRevenue; Payout=$payout; ClearingCosts=$clearingCost;
            CoreGA=$core; Promo=$promotion; SBC=$stockComp; Regulatory=$compliance; Integration=$integrate;
            Remedies=$remedies; LoanAmortization=$loanAmortization; Depreciation=$depreciation;
            IntangibleAmortization=$intangibleAmortization; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest;
            DebtRate=$debtRate; Tax=$tax; NetIncome=$earnings; Capex=$capex; WorkingInvestment=$workingInvestment;
            LoansOriginated=$loanProduction; Acquisitions=$acquire; NetInvestment=$netInvestment;
            NetBorrowing=$newFinance; FCFE=$distributed; Debt=$debt; Equity=$equity; InvestedCapital=$invested;
            OpCash=$cashEnd; OtherWorking=$otherWorkingEnd; AdvisorLoans=$loans; PPE=$ppe;
            Intangibles=$intangibles; Goodwill=$goodwill; BalanceError=$balance
        }
        $corp, $self, $broker = $endCorp, $endSelf, $endBroker
        $cash, $otherWorking, $accounts = $cashEnd, $otherWorkingEnd, $accountsEnd
        $lastVolume = $averageAssets/1000
        $previousSales = $revenue
        $acquiredIntangibleFace += $newIntangible
    }
}

function Price-Path($case, $periods, $rate, [bool]$skipFinance) {
    $end = $periods[-1]
    $marginalReturn = if ($case.R -gt 0) { $case.R } else { $rate }
    $ebit = $end.EBIT * (1+$terminalGrowth)
    $nopat = $ebit * (1-$taxRateLong)
    $interest = ($end.Debt-$opening.FinancingObligation)*$end.DebtRate +
        $opening.FinancingObligation*$opening.FinancingCoupon
    $earnings = ($ebit-$interest) * (1-$taxRateLong)
    $invest = $terminalGrowth/$marginalReturn * $nopat
    $financed = if ($skipFinance) { 0 } else { $invest*$leverage }
    $cashFlow = $earnings - $invest + $financed
    $valueAtHorizon = $cashFlow/($rate-$terminalGrowth)
    $pvExplicit = 0
    foreach ($line in $periods) { $pvExplicit += $line.FCFE/[math]::Pow(1+$rate,$line.Period) }
    $pvTerminal = $valueAtHorizon/[math]::Pow(1+$rate,$periods.Count)
    [pscustomobject]@{
        EPSValue=1000*($pvExplicit+$pvTerminal+$excess)/$shares; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal;
        Revenue=$end.Revenue*(1+$terminalGrowth); EBIT=$ebit; NOPAT=$nopat; Interest=$interest;
        NetIncome=$earnings; Investment=$invest; Borrowed=$financed; FCFE=$cashFlow;
        R=$marginalReturn; TerminalReinvest=$terminalGrowth/$marginalReturn
    }
}

function Get-StressEquity([double]$rate) {
    $customerFranchise = 1000*$openingAua*$distress.Transferred*$distress.Price
    $estate = $customerFranchise + $loansStart*$distress.LoanRecovery + $opening.PPE*$distress.PpeRecovery +
        $distress.NetOperatingRecovery - $distress.AdminAndClaims
    $rawValue = 1000*($estate-$debtStart)/$shares/[math]::Pow(1+$rate,$distress.Period)
    [pscustomobject]@{Raw=$rawValue; Common=[math]::Max(0,$rawValue); Estate=$estate; Debt=$debtStart}
}

# Retain exact scenario IDs, probabilities and inputs. The old presentation is consulted only after independently rebuilding.
$stageValues = @()
$outcomes = @()
$annual = @()
$terminal = @()
foreach ($case in $scenarios) {
    $stages = foreach ($fix in 0..3) {
        $lines = @(Project-Case $case $fix 'Base' $null)
        $price = Price-Path $case $lines $discount $false
        [pscustomobject]@{Scenario=$case.Id; Fix=$fix; Value=$price.EPSValue; PVExplicit=$price.PVExplicit; PVTerminal=$price.PVTerminal}
        if ($fix -eq 3) { $baseLines = $lines; $basePrice = $price }
        if ($fix -eq 0 -and $TraceRebuild -and $case.Id -eq 'A1') {
            $lines | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-trace.csv') -NoTypeInformation -Encoding UTF8
        }
    }
    $stageValues += $stages
    $annual += $baseLines
    $terminal += $basePrice | Select-Object @{n='Scenario';e={$case.Id}},*
    $peak = $baseLines | Sort-Object -Property @{Expression='Margin';Descending=$true},'Period' | Select-Object -First 1
    $noBorrow = @(Project-Case $case 3 'NoBorrow' $null)
    $peakPath = @(Project-Case $case 3 'Peak' $peak)
    $outcomes += [pscustomobject]@{
        Id=$case.Id; Name=$case.Name; Probability=$case.Prob;
        Old=[math]::Round([decimal]$stages[0].Value,2); Value=[math]::Round([decimal]$basePrice.EPSValue,2);
        Minus100=(Price-Path $case $baseLines ($discount-0.01d) $false).EPSValue;
        Plus100=(Price-Path $case $baseLines ($discount+0.01d) $false).EPSValue;
        NoBorrow=(Price-Path $case $noBorrow $discount $true).EPSValue;
        Peak=(Price-Path $case $peakPath $discount $false).EPSValue; PeakPeriod=$peak.Period;
        P5=$baseLines[4].Revenue; P5Gap=$baseLines[4].Revenue/$case.Size5-1;
        P10=$baseLines[9].Revenue; P10Gap=$baseLines[9].Revenue/$case.Size10-1;
        P10Margin=$baseLines[9].Margin; P10Growth=$baseLines[9].Growth
    }
}
$stress = Get-StressEquity $discount
$outcomes += [pscustomobject]@{
    Id=$distress.Id; Name=$distress.Name; Probability=$distress.Prob; Old=$stress.Common; Value=$stress.Common;
    Minus100=(Get-StressEquity ($discount-0.01d)).Common; Plus100=(Get-StressEquity ($discount+0.01d)).Common;
    NoBorrow=$stress.Common; Peak=$stress.Common
}

$reference = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
foreach ($row in $outcomes) {
    $original = $reference | Where-Object Id -eq $row.Id
    if ([math]::Abs($row.Old-[math]::Round([decimal]$original.Value,2)) -gt 0.0001) { throw "Independent rebuild failed for $($row.Id). Rebuilt $($row.Old), reported $($original.Value)." }
    if ([math]::Abs($row.P5Gap) -gt 0.25 -or [math]::Abs($row.P10Gap) -gt 0.25) { throw "Size needs review for $($row.Id)." }
}
$check = 0d; $oldCheck = 0d; $newCheck = 0d
foreach ($row in $outcomes) {
    $check += $row.Probability
    $oldCheck += $row.Probability*$row.Old
    $newCheck += $row.Probability*$row.Value
}
if ($check -ne 1d) { throw 'Invalid probability sum.' }
$changes = foreach ($fix in 1..3) {
    $effect = 0d
    foreach ($case in $scenarios) {
        $prior = $stageValues | Where-Object { $_.Scenario -eq $case.Id -and $_.Fix -eq ($fix-1) }
        $next = $stageValues | Where-Object { $_.Scenario -eq $case.Id -and $_.Fix -eq $fix }
        if ($prior.Value -ne $next.Value) {
            $before = [math]::Round([decimal]$prior.Value,2)
            $after = [math]::Round([decimal]$next.Value,2)
            $effect += ($after-$before)*$case.Prob
            [pscustomobject]@{Finding="F$fix"; Id=$case.Id; Probability=$case.Prob; Before=$before; After=$after}
        }
    }
    Write-Host ("F{0} exact effect from printed values: {1:F5}" -f $fix,$effect)
}
[pscustomobject]@{Old=$oldCheck; New=$newCheck; Probability=$check; Leverage=$leverage; RawDistress=$stress.Raw;
    Estate=$stress.Estate; FinancingDebt=$stress.Debt; TerminalShare=(
        ($terminal | ForEach-Object {
            $id = $_.Scenario
            $_.PVTerminal * ($scenarios | Where-Object Id -eq $id).Prob
        } | Measure-Object -Sum).Sum * 1000 / ($shares * $newCheck))} | Format-List | Out-String
$outcomes | ConvertTo-Csv -NoTypeInformation
$terminal | ConvertTo-Csv -NoTypeInformation
$changes | ConvertTo-Csv -NoTypeInformation

if ($Write) {
    $annual | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation -Encoding UTF8
    $terminal | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation -Encoding UTF8
    $outcomes | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
    $changes | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-changes.csv') -NoTypeInformation -Encoding UTF8
}
