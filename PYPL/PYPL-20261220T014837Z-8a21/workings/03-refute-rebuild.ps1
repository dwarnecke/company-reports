param([switch]$Corrected)

$ErrorActionPreference = 'Stop'

# Take the disclosed Model input declarations only. No Model functions or schedules are run/read.
$modelInputText = (Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw) -split '(?m)^\$r =', 2
. ([scriptblock]::Create($modelInputText[0]))

# Confirmed changes can be applied in order for the change log and explicitly switched off.
$correctionSteps = @(
    @{Finding='F1'; Change='FloatAssets'}
    @{Finding='F2'; Change='CheckoutReturn'}
    @{Finding='F3'; Change='AddMedia'}
)

$media = @{
    Probability = 0.05d
    GrossSpend = @(0.06,0.20,0.55,1.25,2.50,3.65,4.70,5.75,6.65,7.50)
    Enablement = @(0.15,0.22,0.24,0.24,0.22,0.18,0.13,0.09,0.07,0.05)
    NetRevenueShare = 0.40; InitialDelivery = 0.50; FinalDelivery = 0.40
    VariableOpex = 0.21; SBC = 0.03; Capex = 0.045; DA = 0.033; Working = 0.045
    InitialCapex = 0.020; P5Size = 47.5; P10Size = 62.3
}

$rates = [ordered]@{ Base = [double]($treasury + $erp); Lower = [double]($treasury + $erp - 0.01d); Higher = [double]($treasury + $erp + 0.01d) }
$annual2026 = $fy26YTD.Revenue + $q4.Revenue
$remainingQuarter = ([datetime]'2026-12-31' - $valuationDate).Days / 92.0
$fy27Portion = 1 - $remainingQuarter * $q4.Revenue / $annual2026
$elapsedQuarter = 1 - $remainingQuarter
$diluted = ($basicShares + $dilutionShares) / 1000
$currentDebt = $sep.Debt + $sep.CurrentFinanceLease + $sep.LongFinanceLease
$operatingFloor = $fundsMinimum + $fundsTrapped
$historicalOperatingCapital = $sep.Equity + $currentDebt - ($sep.CorporateLiquidity + $sep.Strategic - $operatingFloor)
$fundingFraction = $currentDebt / $historicalOperatingCapital
$dateDebt = $currentDebt - $octoberMaturity
$dateLiquidity = $sep.CorporateLiquidity - $octoberMaturity + $elapsedQuarter * ($q4.CFO - $q4.Capex) - $recentPurchaseCash * ($sepOutstandingShares - $basicShares) / $recentSharesBought
$externalAssets = $dateLiquidity - $operatingFloor - $basicShares * $declaredDividend / 1000 + $sep.Strategic * $strategicRecovery
$startLoansToSell = $sep.HFS - $elapsedQuarter * $q4.HFSRelease
$startCustomerFunding = $sep.CustomerLiabilities - $sep.CustomerAssets
$coreCurrentLiabs = $sep.AP + $sep.Accruals - $sep.CurrentFinanceLease
$otherLongLiabs = $sep.OtherLiabs - $sep.LongFinanceLease
$coreWorking = $sep.AR + $sep.Prepaids - $coreCurrentLiabs
$otherOperatingCap = $sep.OtherAssets - $otherLongLiabs
$openingEquipment = $sep.PPE + $sep.Intangible + $elapsedQuarter * ($q4.Capex - $q4.DA)
$openingNetCredit = $startLoansToSell + $sep.HFI - $startCustomerFunding
$baseConsumerSales = $base.P2P*$base.InstantAttach*$base.InstantFee + $base.Merchant*$base.MerchantYield + $base.Debit*$base.DebitYield + $base.GrossLoanAverage*$base.LoanYield + $base.FloatBalance*$base.FloatYield + $base.OtherConsumer
$baseProcessingSales = $base.PSP * ($base.CoreYield + $base.AttachYield)
$segments2026 = @(($annual2026 - $baseProcessingSales - $baseConsumerSales), $baseProcessingSales, $baseConsumerSales)
$endpoints = @(0,0.08,0.38,0.68,0.82,0.90,0.94,0.97,0.985,1)

function Interpolate($From,$To,$Position) {
    (1-$Position)*$From + $Position*$To
}

function Compound($From, $Changes, $Index) {
    $total = $From
    for ($n=0; $n -le $Index; $n++) { $total *= 1+$Changes[$n]/100 }
    $total
}

function Build-Outcome {
    param($Driver,[double]$Rate,[string[]]$Applied,[switch]$NoNetDebt,$Frozen)

    $oldDebt = $dateDebt
    $oldHfs = $startLoansToSell
    $oldHfi = $sep.HFI
    $oldSettlement = $sep.CustomerLiabilities
    $oldCustomerAssets = $sep.CustomerAssets
    $oldWorking = $operatingFloor + $coreWorking
    $oldCredit = $openingNetCredit
    $oldOtherCapital = $otherOperatingCap
    $oldOperatingCash = $operatingFloor
    $oldEquipment = $openingEquipment
    $oldRevenue = $annual2026
    $oldEquity = $oldEquipment + $sep.Goodwill + $oldWorking + $oldCredit + $oldOtherCapital - $oldDebt
    $otherRevenue = $base.OtherConsumer
    $periods = @()

    for ($i=0; $i -lt 10; $i++) {
        $n = $i+1
        $fade = $i/9.0
        $remedy = if ($Driver.Id -eq 'F') { $endpoints[$i] } else { $fade }
        $downturn = $cycle.Demand[$i]
        $checkoutVolume = (Compound $base.Checkout $Driver.Checkout $i) * (1-1.18*$downturn)
        $processingVolume = (Compound $base.PSP $Driver.PSP $i) * (1-0.83*$downturn)
        $p2pVolume = (Compound $base.P2P $Driver.P2P $i) * (1-0.42*$downturn)
        $consumerMerchantVolume = (Compound $base.Merchant $Driver.Merchant $i) * (1-1.14*$downturn)
        $debitVolume = (Compound $base.Debit $Driver.Debit $i) * (1-0.88*$downturn)
        $loanSales = (Compound $base.LoanSales $Driver.Credit $i) * (1-0.75*$downturn)
        $hfs = $loanSales * (Interpolate $operations.SaleHold1 $operations.TerminalSaleHold $fade) * (1+1.6*$downturn)
        $hfi = (Compound $operations.HFIStartTrend $Driver.Credit $i) * (1-0.40*$downturn)
        $settlement = $sep.CustomerLiabilities * (0.65*$p2pVolume/$base.P2P + 0.35*$checkoutVolume/$base.Checkout)
        $custFunds = $settlement * (Interpolate $operations.FundingShare1 $Driver.FundingShare $fade)
        $custAssets = $settlement - $custFunds
        $mainYield = Interpolate 0.01322 $Driver.Price[2] $fade
        $addOnYield = Interpolate 0.00067 $Driver.Price[3] $fade
        $loanRateEnd = if ($Driver.Id -eq 'C') { 0.18 } else { 0.16 }
        $meanReceivables = ($oldHfi+$oldHfs+$hfi+$hfs)/2
        $otherRevenue *= 1+(Interpolate $Driver.OtherGrowth ($terminalGrowth+0.010) $fade)
        $checkoutSales = $checkoutVolume * (Interpolate 0.0328 $Driver.Price[0] $remedy)
        $processingSales = $processingVolume * ($mainYield+$addOnYield)
        $floatBasis = ($oldSettlement+$settlement)/2
        if ('FloatAssets' -in $Applied) {
            $openingEligibleRatio = if ($i -eq 0) { $sep.CustomerAssets/$sep.CustomerLiabilities } else { 1-$operations.FundingShare1 }
            $baselineEligible = ($oldSettlement*$openingEligibleRatio + $settlement*(1-$operations.FundingShare1))/2
            $floatBasis *= (($oldCustomerAssets+$custAssets)/2)/$baselineEligible
        }
        $retailSales = $p2pVolume*(Interpolate 0.121 $Driver.Price[5] $remedy)*$base.InstantFee + $consumerMerchantVolume*(Interpolate $base.MerchantYield 0.0285 $fade) + $debitVolume*(Interpolate $base.DebitYield 0.0088 $fade) + $meanReceivables*(Interpolate $base.LoanYield $loanRateEnd $fade) + $floatBasis*(Interpolate 0.0275 $Driver.Price[6] $fade) + $otherRevenue*(1-$downturn)
        $grossSales = $checkoutSales + $processingSales + $retailSales
        $riskAdd = $grossSales * ($cycle.IncrementalLoss[$i] + $expense.MatureCycleCost*[math]::Max(0,($n-5)/5.0))

        $checkoutNet = $checkoutSales - $checkoutVolume*((Interpolate 0.01725 $Driver.Price[1] $remedy)+(Interpolate $expense.CheckoutLoss1 0.00117 $fade)) - 0.42*$riskAdd
        $pspNet = $processingSales - $processingVolume*($mainYield*(1-(Interpolate 0.335 $Driver.Price[4] $fade))+0.40*$addOnYield+$expense.PSPLoss) - 0.18*$riskAdd
        $terminalFloatCost = if ($Driver.Id -eq 'C') { 0.024 } else { 0.018 }
        $actualCreditCost = $custFunds*(Interpolate 0.0155 $terminalFloatCost $fade) + ($oldHfi+$hfi)/2*(Interpolate 0.051 $Driver.LoanLoss $fade) + $loanSales*(Interpolate 0.008 $Driver.LoanSaleLoss $fade)
        $retailNet = $retailSales - $consumerMerchantVolume*(0.014+0.00180) - $debitVolume*(0.00145+0.00060) - $p2pVolume*(0.00053+0.00071) - $actualCreditCost - 0.40*$riskAdd

        $salesScale = $grossSales/($annual2026*(1-0.83*$downturn))
        $infl = [math]::Pow(1+$expense.Inflation,$n)
        $foot = Interpolate 1.0 $Driver.Ops[1] $fade
        $costCenters = @(
            @($expense.CashSupport,$expense.CashSupportFixed,$expense.SupportVolumeElasticity),
            @($expense.CashSales,$expense.CashSalesFixed,1.0),
            @($expense.CashTech,$expense.CashTechFixed,0.88),
            @($expense.CashGA,$expense.CashGAFixed,0.74)
        )
        $cashExpense = foreach ($cost in $costCenters) {
            $cost[0]*$foot*($cost[1]*$infl+(1-$cost[1])*[math]::Pow($salesScale,$cost[2]))
        }
        $cashExpense = ($cashExpense | Measure-Object -Sum).Sum - $expense.GrossSavings[$i]*(1-$Driver.Ops[0]) + ($expense.IncrementalTechRate+$expense.IncrementalSalesRate)*[math]::Max(0,$annual2026*($salesScale-1)) + 0.035*$infl
        if ($Driver.Id -eq 'F') { $cashExpense += 0.19*$remedy*$infl + 0.30*[math]::Max(0,1-[math]::Abs($n-4)/2) }
        $sbc = $grossSales * (Interpolate $expense.SBC1 $Driver.Ops[4] $fade)
        $depr = $grossSales * (Interpolate $expense.DA1 $Driver.Ops[3] $fade)
        $capex = $grossSales * (Interpolate $expense.Capex1 $Driver.Ops[2] $fade)
        if ($n -eq 1) {
            $contribTotal = $checkoutNet+$pspNet+$retailNet
            $stubContribution = ($q4.TransactionMargin-0.08)*$remainingQuarter
            $checkoutNet = $checkoutNet*$fy27Portion + $stubContribution*$checkoutNet/$contribTotal
            $pspNet = $pspNet*$fy27Portion + $stubContribution*$pspNet/$contribTotal
            $retailNet = $retailNet*$fy27Portion + $stubContribution*$retailNet/$contribTotal
            $checkoutSales = $fy27Portion*$checkoutSales + $q4.Revenue*$remainingQuarter*$segments2026[0]/$annual2026
            $processingSales = $fy27Portion*$processingSales + $q4.Revenue*$remainingQuarter*$segments2026[1]/$annual2026
            $retailSales = $fy27Portion*$retailSales + $q4.Revenue*$remainingQuarter*$segments2026[2]/$annual2026
            $cashExpense = $cashExpense*$fy27Portion + ($q4.TransactionMargin-0.08-$q4.EBIT-0.255-$q4.DA)*$remainingQuarter
            $sbc = $sbc*$fy27Portion + 0.255*$remainingQuarter
            $depr = $depr*$fy27Portion + $q4.DA*$remainingQuarter
            $capex = $capex*$fy27Portion + $q4.Capex*$remainingQuarter
        }
        $ads = $adContribution = $adWorking = 0.0
        if ($Driver.Id -eq 'H') {
            $overlap = if ($n -eq 1) { $fy27Portion } else { 1.0 }
            $ads = $media.GrossSpend[$i]*$overlap*(1-$downturn)*$media.NetRevenueShare
            $adContribution = $ads*(1-(Interpolate $media.InitialDelivery $media.FinalDelivery $fade))
            $cashExpense += $media.VariableOpex*$ads + $overlap*$media.Enablement[$i]
            $sbc += $media.SBC*$ads
            $depr += $media.DA*$ads
            $capex += $media.Capex*$ads + $(if ($n -le 3) { $media.InitialCapex*$overlap } else { 0 })
            $adWorking = $media.Working*$ads
        }
        $legacyRevenue = $checkoutSales+$processingSales+$retailSales
        $revenue = $legacyRevenue+$ads
        $ebit = $checkoutNet+$pspNet+$retailNet+$adContribution-$cashExpense-$sbc-$depr
        $revenueMultiple = $legacyRevenue/$annual2026
        $cash = $fundsTrapped + $fundsMinimum*[math]::Pow($revenueMultiple,$operations.CashElasticity)
        $newWorking = $cash + $coreWorking*$revenueMultiple + $adWorking
        if ($Frozen -and $n -ge $Frozen.Period) {
            $peakScale = $revenue/$Frozen.Revenue
            $ebit = $Frozen.EBIT*$peakScale; $capex = $Frozen.Capex*$peakScale; $depr = $Frozen.DA*$peakScale
            $cash = $Frozen.Cash*$peakScale; $newWorking = $Frozen.Work*$peakScale
        }
        $newOtherCapital = $otherOperatingCap*[math]::Pow($revenueMultiple,0.55)
        $newCredit = $hfs + $hfi - $custFunds
        $equipment = $oldEquipment+$capex-$depr
        $workingInvestment = $newWorking-$oldWorking
        $otherInvestment = $newOtherCapital+$newCredit-$oldOtherCapital-$oldCredit
        $investment = $capex-$depr+$workingInvestment+$otherInvestment
        $borrowing = if ($NoNetDebt) { 0 } else { $fundingFraction*$investment }
        $closingDebt = $oldDebt+$borrowing
        $debtYield = Interpolate 0.0415 ($treasuryRefinanceAnchor+$Driver.Ops[6]) ([math]::Min(1,$i/8.0))
        $grossInterest = $oldDebt*$debtYield
        $opIncome = (($oldOperatingCash+$cash)/2-$fundsTrapped)*$operations.CorporateOpCashYield
        $taxRate = Interpolate $expense.DomesticTax1 $Driver.Ops[5] ([math]::Min(1,$i/5.0))
        $tax = ($ebit + $opIncome - $grossInterest)*$taxRate
        $ni = $ebit + $opIncome - $grossInterest - $tax
        $owner = $ni-$investment+$borrowing
        $closingEquity = $oldEquity + $ni - $owner
        $oa = $equipment + $sep.Goodwill + $hfs + $hfi + $custAssets + ($sep.AR+$sep.Prepaids)*$revenueMultiple + $cash + $sep.OtherAssets*[math]::Pow($revenueMultiple,0.55) + $adWorking
        $ol = $settlement + $coreCurrentLiabs*$revenueMultiple + $otherLongLiabs*[math]::Pow($revenueMultiple,0.55)
        if ($Frozen -and $n -ge $Frozen.Period) {
            $ol += $cash + $coreWorking*$revenueMultiple + $adWorking - $newWorking
        }
        if ([math]::Abs($oa-$ol-$closingDebt-$closingEquity) -gt 0.0000001) { throw "Unbalanced $($Driver.Id), P$n." }
        if ([math]::Abs($owner-$ni+$investment-$borrowing) -gt 0.0000001) { throw 'Owner cash flow error.' }
        $periods += [pscustomobject][ordered]@{
            ID=$Driver.Id; Period=$n; Date=$valuationDate.AddYears($n).ToString('yyyy-MM-dd'); Checkout=$checkoutSales; PSP=$processingSales; Consumer=$retailSales; Ads=$ads; Revenue=$revenue; Growth=$revenue/$oldRevenue-1;
            CheckoutContribution=$checkoutNet; PSPContribution=$pspNet; ConsumerContribution=$retailNet; AdsContribution=$adContribution; CashOpex=$cashExpense; SBC=$sbc; DA=$depr; EBIT=$ebit; Margin=$ebit/$revenue;
            GrossInterest=$grossInterest; OperatingInterest=$opIncome; DebtRate=$debtYield; Tax=$tax; TaxRate=$taxRate; NetIncome=$ni; Capex=$capex; Cash=$cash; Work=$newWorking; CreditAssetNet=$newCredit;
            WC=$workingInvestment; OtherInvestment=$otherInvestment; NetInvestment=$investment; Borrow=$borrowing; OwnerCF=$owner; PV=$owner/[math]::Pow(1+$Rate,$n); Assets=$oa; OperatingLiabilities=$ol; Debt=$closingDebt; Equity=$closingEquity
        }
        $oldDebt=$closingDebt; $oldEquity=$closingEquity; $oldHfs=$hfs; $oldHfi=$hfi; $oldSettlement=$settlement; $oldCustomerAssets=$custAssets
        $oldWorking=$newWorking; $oldOtherCapital=$newOtherCapital; $oldCredit=$newCredit; $oldOperatingCash=$cash; $oldEquipment=$equipment; $oldRevenue=$revenue
    }
    $closing = $periods[-1]
    $return = if ($Driver.R -eq 0) { $Rate } else { $Driver.R }
    if ($Driver.Id -eq 'B' -and 'CheckoutReturn' -in $Applied) { $return = $Rate }
    if ($Driver.Id -eq 'C' -and 'VenmoReturn' -in $Applied) { $return = $Rate }
    $terminalEBIT = (1+$terminalGrowth)*$closing.EBIT
    $terminalTaxKeep = 1-$closing.TaxRate
    $terminalNI = ($terminalEBIT + $closing.OperatingInterest*(1+$terminalGrowth) - $closing.Debt*$closing.DebtRate) * $terminalTaxKeep
    $terminalNOPAT = $terminalEBIT*$terminalTaxKeep
    $terminalInvestment = $terminalNOPAT*$terminalGrowth/$return
    $terminalBorrow = if ($NoNetDebt) { 0 } else { $fundingFraction*$terminalInvestment }
    $terminalOwner = $terminalNI - $terminalInvestment + $terminalBorrow
    $horizonValue = $terminalOwner/($Rate-$terminalGrowth)
    $terminalPV = $horizonValue / [math]::Pow(1+$Rate,10)
    $periodPV = ($periods | Measure-Object PV -Sum).Sum
    [pscustomobject]@{
        Rows=$periods; Value=($terminalPV+$periodPV+$externalAssets)/$diluted; PV=$periodPV; PVTerminal=$terminalPV; R=$return
        TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalOCF=$terminalOwner; TerminalValue=$horizonValue
    }
}

function Resolve-Failure([double]$Rate) {
    $expectedAssets = $dateLiquidity*$failure.CorporateLiquidityRecovery + $sep.Strategic*$failure.StrategicRecovery + ($sep.CustomerAssets-$sep.CustomerSettlementAR)*$failure.CustomerSecuritiesRecovery + $sep.CustomerSettlementAR*$failure.SettlementReceivableRecovery + $startLoansToSell*$failure.HFSRecovery + $sep.HFI*$failure.HFIRecovery + $failure.OtherAssets + $failure.FranchiseProceeds
    $claims = $sep.CustomerLiabilities+$dateDebt+$coreCurrentLiabs+$otherLongLiabs+$failure.SeniorCost
    $unfloored = ($expectedAssets-$claims) / $diluted / [math]::Pow(1+$Rate,$failure.Period)
    [pscustomobject]@{ Assets=$expectedAssets; Claims=$claims; Unfloored=$unfloored; Value=[math]::Max(0,$unfloored) }
}

function Get-Results([string[]]$Applied, [switch]$Full) {
    $drivers = @($cases)
    if ('AddMedia' -in $Applied) {
        $drivers = @($cases | ForEach-Object { $_.Clone() })
        $baseCase = $drivers | Where-Object Id -eq 'A'
        $baseCase.P -= $media.Probability
        $mediaCase = $baseCase.Clone()
        $mediaCase.Id = 'H'
        $mediaCase.Name = 'Commerce Media Scale'
        $mediaCase.P = $media.Probability
        $mediaCase.R = 0
        $drivers += $mediaCase
    }
    foreach ($case in $drivers) {
        $forward = Build-Outcome $case $rates.Base $Applied
        $firstPeak = $forward.Rows | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
        $row = [ordered]@{ ID=$case.Id; Name=$case.Name; Probability=$case.P; Value=$forward.Value; P1Revenue=$forward.Rows[0].Revenue; P1NI=$forward.Rows[0].NetIncome; P2Revenue=$forward.Rows[1].Revenue; P2NI=$forward.Rows[1].NetIncome; P5=$forward.Rows[4].Revenue; P10=$forward.Rows[9].Revenue; R=$forward.R; ExplicitPV=$forward.PV; TerminalPV=$forward.PVTerminal; TerminalNOPAT=$forward.TerminalNOPAT; TerminalNI=$forward.TerminalNI; TerminalInvestment=$forward.TerminalInvestment; TerminalBorrow=$forward.TerminalBorrow; TerminalOCF=$forward.TerminalOCF; TerminalValue=$forward.TerminalValue }
        if ($Full) {
            $row.Lower = (Build-Outcome $case $rates.Lower $Applied).Value
            $row.Higher = (Build-Outcome $case $rates.Higher $Applied).Value
            $row.NoBorrow = (Build-Outcome $case $rates.Base $Applied -NoNetDebt).Value
            $row.Peak = (Build-Outcome $case $rates.Base $Applied -Frozen $firstPeak).Value
            $row.PeakPeriod = $firstPeak.Period
            $row.Rows = $forward.Rows
        }
        [pscustomobject]$row
    }
    $distress = Resolve-Failure $rates.Base
    [pscustomobject][ordered]@{ ID='G'; Name=$failure.Name; Probability=$failure.P; Value=$distress.Value; P1Revenue=$null; P1NI=$null; P2Revenue=$null; P2NI=$null; Lower=$distress.Value; Higher=$distress.Value; NoBorrow=$distress.Value; Peak=$distress.Value }
}

function Cents($Value) {
    [math]::Round([decimal]$Value,2,[MidpointRounding]::AwayFromZero)
}

function Weighted($Table) {
    $sum = [decimal]0
    foreach ($case in $Table) { $sum += [decimal]$case.Probability*(Cents $case.Value) }
    $sum
}

$original = @(Get-Results @() -Full)
$prior = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-results.csv')
foreach ($case in $original) {
    $previouslyReported = $prior | Where-Object ID -eq $case.ID
    if ([math]::Abs($case.Value-[double]$previouslyReported.PerShare) -gt 0.0000001) { throw "Independent reconstruction differs on $($case.ID)" }
}
$original | Select-Object ID,Name,Probability,Value,P1Revenue,P1NI,P2Revenue,P2NI,P5,P10 | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed.csv')
$original | Format-Table ID,Value,P1Revenue,P1NI,P2Revenue,P2NI,P5,P10,ExplicitPV,TerminalPV | Out-String -Width 240
Resolve-Failure $rates.Base | Format-List

if ($Corrected) {
    $applied = @($correctionSteps | ForEach-Object Change)
    $final = @(Get-Results $applied -Full | Sort-Object ID)
    $final | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-values.csv')
    $changed = foreach ($case in $final) {
        $before = $original | Where-Object ID -eq $case.ID
        if (-not $before -or [math]::Abs($case.Value-$before.Value) -gt 0.0000001 -or $case.Probability -ne $before.Probability) { $case }
    }
    $changed | Where-Object { $_.ID -ne 'A' } | ForEach-Object Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-changed-annual.csv')
    $appliedSoFar = @()
    $previous = $original
    $changes = @()
    $effects = foreach ($step in $correctionSteps) {
        $appliedSoFar += $step.Change
        $updated = @(Get-Results $appliedSoFar)
        foreach ($case in $updated) {
            $before = $previous | Where-Object ID -eq $case.ID
            if (-not $before -or (Cents $case.Value) -ne (Cents $before.Value) -or [decimal]$case.Probability -ne [decimal]$before.Probability) {
                $changes += [pscustomobject]@{Finding=$step.Finding; ID=$case.ID; PriorProbability=$before.Probability; NewProbability=$case.Probability; PriorValue=$(if ($before) { Cents $before.Value }); NewValue=(Cents $case.Value)}
            }
        }
        $effect = (Cents (Weighted $updated))-(Cents (Weighted $previous))
        [pscustomobject]@{Finding=$step.Finding; DisplayEffect=$effect; UnroundedEffect=(Weighted $updated)-(Weighted $previous); WeightedAfter=[decimal](Weighted $updated)}
        $previous = $updated
    }
    $probability = [decimal]0
    foreach ($case in $final) { $probability += [decimal]$case.Probability }
    if ($probability -ne 1d -or (Weighted $final) -ne (Weighted $previous)) { throw 'Final weights do not reconcile.' }
    if ((Cents (Weighted $original))+($effects | Measure-Object DisplayEffect -Sum).Sum -ne (Cents (Weighted $final))) { throw 'Rounded change log does not reconcile.' }
    $changes | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.csv')
    $effects | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-effects.csv')
    $invariant = [Globalization.CultureInfo]::InvariantCulture
    $jsonRows = foreach ($case in $final) {
        $jsonName = ConvertTo-Json -InputObject $case.Name -Compress
        '  {"name": '+$jsonName+', "probability": '+([decimal]$case.Probability).ToString('0.00',$invariant)+', "fair_value": '+(Cents $case.Value).ToString('0.00',$invariant)+'}'
    }
    $json = "[`n" + ($jsonRows -join ",`n") + "`n]"
    $json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')
    $readback = $json | ConvertFrom-Json
    $readbackSum = [decimal]0
    for ($i=0; $i -lt $final.Count; $i++) {
        $fromJson = $readback[$i]
        $row = $final[$i]
        if ($fromJson.name -ne $row.Name -or [decimal]$fromJson.probability -ne [decimal]$row.Probability -or [decimal]$fromJson.fair_value -ne (Cents $row.Value)) { throw 'JSON differs from the outcome table.' }
        $readbackSum += [decimal]$fromJson.probability*[decimal]$fromJson.fair_value
    }
    if ($readbackSum -ne (Weighted $final)) { throw 'JSON valuation does not reconcile.' }
    $final | Format-Table ID,Probability,Value,Lower,Higher,NoBorrow,Peak,P5,P10,R | Out-String -Width 240
    $changes | Format-Table | Out-String -Width 240
    $effects | Format-Table | Out-String -Width 240
    "Weighted fair value from displayed outcomes: $(Cents (Weighted $final)); exact cents-based total $(Weighted $final)"
}
