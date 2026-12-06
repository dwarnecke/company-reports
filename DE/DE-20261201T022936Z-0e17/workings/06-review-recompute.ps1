$ErrorActionPreference = 'Stop'

# Reuse the published driver inputs without running any prior valuation function.
$modelInputs = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$inputSections = $modelInputs.Split([string[]]@('$ErrorActionPreference = ''Stop''', 'if ([decimal]::Round'), [StringSplitOptions]::None)
if ($inputSections.Count -ne 3) { throw 'The model driver input block could not be identified.' }
. ([scriptblock]::Create($inputSections[1]))

# Review inputs from the applied Refute and Compare findings.
$valuation = [datetime]'2026-11-30'
$publishedEnds = [datetime[]]@(
    '2026-11-01','2027-10-31','2028-10-29','2029-10-28',
    '2030-10-27','2031-11-02','2032-10-31','2033-10-30'
)
$nextLongYear = 2037
$bReturnAfterRefute = [decimal]0.11
$inventoryAfterCompare = [decimal]300
$distributionProbability = [decimal]0.05
$trustBalance = [decimal]718.49551401
$trustReserve = [decimal]8.03031284
$trustDistribution = [decimal]33.97726552
$trustClassBalances = [decimal[]]@(105.51902451,203.52,50,253.52,49.41)
$rounding = [MidpointRounding]::AwayFromZero
$invariant = [Globalization.CultureInfo]::InvariantCulture
$arrow = [string][char]8594
$parent = Split-Path -Parent $PSScriptRoot

function Confirm-Decimal([decimal]$actual, [decimal]$expected, [string]$check, [decimal]$tolerance = 0.000000001) {
    if ([math]::Abs($actual-$expected) -gt $tolerance) {
        throw "$check given $actual and expected $expected."
    }
}

function To-Cents([decimal]$amount) {
    [decimal]::Round($amount,2,$rounding)
}

Confirm-Decimal ([decimal]::Round([decimal]100/([decimal]1.10*[decimal]1.10),4)) ([decimal]82.6446) 'Known discounted value'
Confirm-Decimal $discountRate ([decimal]0.0934) 'Valuation-date Treasury plus November ERP'

# Independently identify the balance-sheet basis and filed income checks.
$equipmentRevenue = $baseSales[0]+$baseSales[1]+$baseSales[2]
Confirm-Decimal $equipmentRevenue ([decimal]41292) 'Filed equipment sales'
Confirm-Decimal ($equipmentRevenue+[decimal]5378+1034) ([decimal]47704) 'Filed consolidated revenue'
Confirm-Decimal ([decimal]6397-1584+40+7) ([decimal]4860) 'Filed common income'
Confirm-Decimal ($reported.TotalAssets-$reported.TotalLiabilities) ($reported.CommonBook+$reported.Noncontrolling) 'Filed book equity'
Confirm-Decimal ([decimal]30328/104) ([decimal]291.615384615384615) 'Inventory judgment reference'
$openingDebt = [decimal]$reported.GeneralShortDebt+$reported.GeneralLongDebt
$equipmentLiquid = [decimal]$reported.EqCash+$reported.EqMarketables
$filedExcess = $equipmentLiquid-$operatingCashEquipment
$excessAssets = $filedExcess-$novemberDividend-$novemberOrchard
$totalEquity = [decimal]$reported.CommonBook+$reported.Noncontrolling
$filedCapital = $openingDebt+$totalEquity-$filedExcess
$leverage = $openingDebt/$filedCapital
Confirm-Decimal $filedCapital 81136 'Filed capital'
Confirm-Decimal $excessAssets 2321.248 'Excess assets after November movements'
$loanOpening = [decimal]$reported.FinanceReceivables+$reported.SecuritizedReceivables
$linkedFunding = [decimal]$reported.SecuredBorrowing/$loanOpening
$fsCash = [decimal]$reported.FsCash+$reported.FsMarketables
$retainedTaxFraction = 1-$taxRate
$initial = [decimal[]]@(
    ($operatingCashEquipment+$fsCash)
    ([decimal]$reported.Trade+$reported.Inventory+$reported.OtherReceivables-$reported.OperatingPayables+$novemberDividend+$operatingLeasePayableProxy)
    ($loanOpening-$reported.SecuredBorrowing)
    $reported.LessorAssets
    ($reported.Plant+$openingSoftwareProxy)
    ([decimal]$reported.Goodwill+$reported.Intangibles+$reported.RetirementAsset+$reported.DeferredTaxAsset+$reported.OtherAssets-$reported.DeferredTaxLiability-$reported.RetirementOtherLiability-$operatingLeasePayableProxy+$novemberOrchard-$openingSoftwareProxy)
)
$adjustedCapital = [decimal]0
foreach ($balance in $initial) { $adjustedCapital += $balance }
Confirm-Decimal $adjustedCapital ($openingDebt+$totalEquity-$excessAssets) 'November operating balance sheet'

$ends = [System.Collections.Generic.List[datetime]]::new()
foreach ($end in $publishedEnds) { $ends.Add($end) }
foreach ($year in 2034..2037) {
    $weeks = 52
    if ($year -eq $nextLongYear) { $weeks = 53 }
    $ends.Add($ends[$ends.Count-1].AddDays($weeks*7))
}
$dayOffsets = foreach ($i in 0..10) { $valuation.AddYears($i).Subtract($ends[$i]).Days }
if (($dayOffsets -join '/') -ne '29/30/32/33/34/28/30/31/32/33/35') { throw 'Fiscal dates imply a different November bridge.' }

function Get-Driver($scenario, [string]$metric, [int]$position) {
    $entry = [decimal]$base[$metric][$position]
    if ($scenario.Adjust.ContainsKey($metric)) { $entry += [decimal]$scenario.Adjust[$metric][$position] }
    $entry/100
}

function Get-FiscalDrivers($scenario) {
    $coreSales = $baseSales.Clone()
    $segmentCodes = @('P','S','C')
    foreach ($t in 0..9) {
        $segmentSales = [decimal[]]@(0,0,0)
        $segmentGross = [decimal]0
        $equip = [decimal]0
        foreach ($s in 0..2) {
            $segment = $segmentCodes[$s]
            $unitFactor = 1+(Get-Driver $scenario ($segment+'u') $t)
            $priceFactor = 1+(Get-Driver $scenario ($segment+'p') $t)
            $coreSales[$s] *= $unitFactor*$priceFactor
            $feeRate = [decimal]0
            $serviceGrossRate = [decimal]0
            if ($s -eq 0) { $feeRate = Get-Driver $scenario 'PFee' $t; $serviceGrossRate = $ppaFeeGross }
            if ($s -eq 2) { $feeRate = Get-Driver $scenario 'CFee' $t; $serviceGrossRate = $cfFeeGross }
            $segmentSales[$s] = $coreSales[$s]*(1+$feeRate)
            $segmentGross += $coreSales[$s]*((Get-Driver $scenario ($segment+'g') $t)+$feeRate*$serviceGrossRate)
            $equip += $segmentSales[$s]
        }
        $capex = $equip*(Get-Driver $scenario 'Cap' $t)
        if ($t -eq 0) { $capex += $capexFirst }
        $last = @{
            Sales=$segmentSales; Gross=$segmentGross
            RecurringCost=$equip*((Get-Driver $scenario 'Rd' $t)+(Get-Driver $scenario 'Sga' $t))
            Capex=$capex; EquipmentDepreciation=$equip*(Get-Driver $scenario 'Dna' $t)
        }
        $last
    }
    $factor = 1+$scenario.G
    @{
        Sales=@(foreach ($sales in $last.Sales) { $sales*$factor })
        Gross=$last.Gross*$factor; RecurringCost=$last.RecurringCost*$factor
        Capex=$last.Capex*$factor; EquipmentDepreciation=$last.EquipmentDepreciation*$factor
    }
}

function Recompute-Outcome([string]$id,[decimal]$costOfEquity,[bool]$dateCorrection,[bool]$precisionCorrection,[decimal]$inventoryOverlay,[string]$variant = 'Base') {
    $scenario = $cases[$id]
    $fiscal = @(Get-FiscalDrivers $scenario)
    $prior = $initial.Clone()
    $priorCapital = $adjustedCapital
    $debt = $openingDebt
    $equity = $totalEquity-$excessAssets
    $pv = [decimal]0
    $discountFactor = [decimal]1
    $annualDiscount = [decimal]1/(1+$costOfEquity)
    $balanceTolerance = [decimal]0
    foreach ($t in 0..9) {
        $fy = $fiscal[$t]
        $next = $fiscal[$t+1]
        $head = $stubDaysAdd
        if ($t -eq 0) { $head = $stubDaysRemove }
        $tail = $stubDaysAdd
        $currentFundingFraction = 1-$financeStub
        $followingFundingFraction = $financeStub
        if ($dateCorrection) {
            $head = [decimal]$dayOffsets[$t]/91
            $tail = [decimal]$dayOffsets[$t+1]/91
            $currentFundingFraction = 1-[decimal]$dayOffsets[$t]/($ends[$t+1]-$ends[$t]).Days
            $followingFundingFraction = [decimal]$dayOffsets[$t+1]/($ends[$t+2]-$ends[$t+1]).Days
        }
        $equipment = [decimal]0
        $gross = $fy.Gross
        foreach ($s in 0..2) {
            $salesStub = ($tail*$next.Sales[$s]-$head*$fy.Sales[$s])*$q1Sales[$s]/$baseSales[$s]
            $equipment += $fy.Sales[$s]+$salesStub
            $gross += $salesStub*(1-$q1CostOfSales[$s]/$q1Sales[$s])
        }
        $opex = $fy.RecurringCost+($tail*$next.RecurringCost-$head*$fy.RecurringCost)*$industrialQuarterShare
        $equipmentDepreciation = $fy.EquipmentDepreciation+($tail*$next.EquipmentDepreciation-$head*$fy.EquipmentDepreciation)*$industrialQuarterShare
        $capex = $fy.Capex+($tail*$next.Capex-$head*$fy.Capex)*$capexQuarterShare
        $rhsLoan = $rhsLease = $scenario.G
        if ($t -lt 9) {
            $rhsLoan = Get-Driver $scenario 'Loan' ($t+1)
            $rhsLease = Get-Driver $scenario 'Lease' ($t+1)
        }
        $netLoan = $prior[2]*(1+$currentFundingFraction*(Get-Driver $scenario 'Loan' $t)+$followingFundingFraction*$rhsLoan)
        $leased = $prior[3]*(1+$currentFundingFraction*(Get-Driver $scenario 'Lease' $t)+$followingFundingFraction*$rhsLease)
        $averageLoansAndLeases = (($prior[2]+$netLoan)/(1-$linkedFunding)+$prior[3]+$leased)/2
        $leaseDepreciation = $prior[3]*$leaseDnaRatio
        $fundingCost = $prior[2]*$linkedFunding/(1-$linkedFunding)*$securedRate
        $termPartner = [decimal]$base.Partner[$t]
        if ($scenario.Adjust.ContainsKey('Partner')) { $termPartner += [decimal]$scenario.Adjust.Partner[$t] }
        $revenue = $equipment*(1+$otherSalesRatio)+$averageLoansAndLeases*$financeYield+$termPartner
        $wcRatio = Get-Driver $scenario 'Wc' $t
        $workingCapital = $equipment*$wcRatio
        if ($t -eq 0) { $workingCapital += $inventoryOverlay }
        $operatingCash = $operatingCashEquipment*$equipment/$equipmentRevenue+$fsCash*($netLoan/(1-$linkedFunding)+$leased)/($loanOpening+$initial[3])
        $ebit = $gross-$opex-$equipment*$sbcRatio+$equipment*($otherSalesRatio-$corporateCostRatio)+$termPartner*$partnerFeeGross
        $ebit += $averageLoansAndLeases*($financeYield-$financeCashExpense-(Get-Driver $scenario 'Loss' $t))-$leaseDepreciation-$fundingCost
        if ($t -eq $preFade-1) {
            $frozen = @{
                Op=$ebit/$revenue; Capex=$capex/$revenue; Depreciation=$equipmentDepreciation/$revenue
                LeaseDepreciation=$leaseDepreciation/$revenue; WorkingCapital=$workingCapital/$equipment
            }
        }
        if ($variant -eq 'Freeze' -and $t -ge $preFade) {
            $ebit = $frozen.Op*$revenue
            $capex = $frozen.Capex*$revenue
            $equipmentDepreciation = $frozen.Depreciation*$revenue
            $leaseDepreciation = $frozen.LeaseDepreciation*$revenue
            $workingCapital = $frozen.WorkingCapital*$equipment
        }
        $nextBalances = [decimal[]]@(
            $operatingCash
            $workingCapital
            $netLoan
            $leased
            ($prior[4]+$capex-$equipmentDepreciation)
            ($prior[5]+[decimal]$pensionCash[$t])
        )
        $capital = [decimal]0
        foreach ($asset in $nextBalances) { $capital += $asset }
        $investment = $capital-$priorCapital
        $income = ($ebit-$debt*[decimal]$debtRates[$t]/100)*$retainedTaxFraction+$taxLossBenefit-$economicNci
        $debtMovement = $leverage*$investment
        if ($variant -eq 'NoNewBorrowing') { $debtMovement = [math]::Min([decimal]0,$debtMovement) }
        $ownerCash = $income-$investment+$debtMovement
        $leasePurchasesNet = $leased-$prior[3]+$leaseDepreciation
        $otherInvestment = $netLoan-$prior[2]+$leasePurchasesNet+[decimal]$pensionCash[$t]
        $checkOwnerCash = $income+$equipmentDepreciation+$leaseDepreciation-$capex-($operatingCash+$workingCapital-$prior[0]-$prior[1])-$otherInvestment+$debtMovement
        Confirm-Decimal $checkOwnerCash $ownerCash "$id owner-cash bridge P$($t+1)"
        $debt += $debtMovement
        $equity += $income-$ownerCash
        Confirm-Decimal ($debt+$equity) $capital "$id operating balance sheet P$($t+1)"
        $balanceTolerance = [math]::Max($balanceTolerance,[math]::Abs($debt+$equity-$capital))
        $discountFactor *= $annualDiscount
        $pv += $ownerCash*$discountFactor
        $prior = $nextBalances
        $priorCapital = $capital
    }
    $returnOnCapital = $costOfEquity
    if ($null -ne $scenario.R) { $returnOnCapital = [decimal]$scenario.R }
    if ($precisionCorrection -and $id -eq 'B') { $returnOnCapital = $bReturnAfterRefute }
    $futureOperatingProfit = $ebit*(1+$scenario.G)*$retainedTaxFraction
    $terminalNetInvestment = $futureOperatingProfit*$scenario.G/$returnOnCapital
    Confirm-Decimal ($terminalNetInvestment*$returnOnCapital) ($futureOperatingProfit*$scenario.G) "$id terminal reinvestment"
    $terminalBorrowing = $terminalNetInvestment*$leverage
    if ($variant -eq 'NoNewBorrowing') { $terminalBorrowing = [decimal]0 }
    $terminalNet = $futureOperatingProfit-$debt*[decimal]$debtRates[-1]/100*$retainedTaxFraction-$economicNci
    $terminal = ($terminalNet-$terminalNetInvestment+$terminalBorrowing)/($costOfEquity-$scenario.G)
    [pscustomobject]@{
        FairValue=[math]::Max([decimal]0,($pv+$terminal*$discountFactor+$excessAssets)/$shares)
        CashPv=$pv; TerminalPv=$terminal*$discountFactor
        Discount=$discountFactor; MaxError=$balanceTolerance
    }
}

function Get-StressRecovery {
    $d = $distressRecovery
    $assignments = @(
        @((($equipmentLiquid+$fsCash)-$novemberDividend-$novemberOrchard),$d.Liquid),
        @(($reported.Trade+$reported.OtherReceivables),$d.TradeAndOther),
        @($reported.FinanceReceivables,$d.Loans),
        @($reported.SecuritizedReceivables,$d.PledgedLoans),
        @($reported.LessorAssets,$d.Leased),
        @($reported.Inventory,$d.Inventory),
        @($reported.Plant,$d.Plant),
        @(($reported.Goodwill+$reported.Intangibles+$novemberOrchard),$d.Intangibles),
        @($reported.OtherAssets,$d.Other),
        @(($reported.RetirementAsset+$reported.DeferredTaxAsset),$d.PensionAndTax)
    )
    $assets = [decimal]0
    foreach ($bucket in $assignments) { $assets += [decimal]$bucket[0]*[decimal]$bucket[1] }
    $claims = [decimal]$reported.TotalLiabilities-$novemberDividend+$distressAdministration+$reported.Noncontrolling
    $preCorrection = $assets-$claims
    $notesAtCutoff = $trustDistribution
    foreach ($note in $trustClassBalances) { $notesAtCutoff += $note }
    $claimRelief = [math]::Max([decimal]0,($notesAtCutoff-$trustReserve-$trustBalance*[decimal]$d.PledgedLoans))
    $reserveAdjustment = $trustReserve*(1-[decimal]$d.Other)
    $corrected = $preCorrection+$claimRelief+$reserveAdjustment
    [pscustomobject]@{
        PreCorrection=$preCorrection/$shares; Corrected=$corrected/$shares
        InitialValue=[math]::Max([decimal]0,$preCorrection/$shares)
        RevisedValue=[math]::Max([decimal]0,$corrected/$shares)
        ClaimRelief=$claimRelief; ReserveAdjustment=$reserveAdjustment
    }
}

function Read-Section([string]$stageFile, [string]$heading) {
    $lines = Get-Content -LiteralPath (Join-Path $parent $stageFile) -Encoding UTF8
    $inSection = $false
    foreach ($line in $lines) {
        if ($line -eq $heading) { $inSection=$true; continue }
        if ($inSection -and $line -match '^## ') { break }
        if ($inSection) { $line }
    }
}

function Read-OutcomeTable([string]$stageFile) {
    $rows = [ordered]@{}
    foreach ($line in (Read-Section $stageFile '## Outcome table')) {
        if ($line -match '^\| ([A-F]) \| ([^|]+) \| (\d+\.\d+) \| \$(\d+\.\d{2}) \|$') {
            if ($rows.Contains($Matches[1])) { throw "Duplicate outcome $($Matches[1]) in $stageFile." }
            $rows[$Matches[1]] = [pscustomobject]@{Name=$Matches[2].Trim(); Probability=[decimal]$Matches[3]; Value=[decimal]$Matches[4]}
        }
    }
    if ($rows.Count -ne 6) { throw "Expected six outcomes in $stageFile." }
    $rows
}

function Read-Weighted([string]$stageFile) {
    foreach ($line in (Read-Section $stageFile '## Outcome table')) {
        if ($line -match 'Probability-weighted value.*?\$(\d+\.\d{2})') { return [decimal]$Matches[1] }
    }
    throw "Weighted value missing in $stageFile."
}

function Read-ChangeLog([string]$stageFile) {
    $rows = @{}
    $decimalPattern = '(\d+\.\d+)'
    $pattern = '^\| ([RC]\d+) \| ([A-F]) \| '+$decimalPattern+' '+$arrow+' '+$decimalPattern+' \| \$'+$decimalPattern+' '+$arrow+' \$'+$decimalPattern
    foreach ($line in (Read-Section $stageFile '## Change log')) {
        if ($line -match $pattern) {
            $key = $Matches[1]+$Matches[2]
            if ($rows.ContainsKey($key)) { throw "Duplicate change-log row $key." }
            $rows[$key] = [decimal[]]@($Matches[3],$Matches[4],$Matches[5],$Matches[6])
        }
    }
    $rows
}

function Confirm-LogRow($log,[string]$key,[decimal]$priorProbability,[decimal]$newProbability,[decimal]$priorValue,[decimal]$newValue) {
    if (-not $log.ContainsKey($key)) { throw "Missing change-log row $key." }
    Confirm-Decimal $log[$key][0] $priorProbability "$key before probability"
    Confirm-Decimal $log[$key][1] $newProbability "$key after probability"
    Confirm-Decimal $log[$key][2] (To-Cents $priorValue) "$key before value"
    Confirm-Decimal $log[$key][3] (To-Cents $newValue) "$key after value"
}

$modeledRows = Read-OutcomeTable '03-model.md'
$refutedRows = Read-OutcomeTable '04-refute.md'
$comparisonRows = Read-OutcomeTable '05-compare.md'
$refutationLog = Read-ChangeLog '04-refute.md'
$comparisonLog = Read-ChangeLog '05-compare.md'
if ($refutationLog.Count -ne 7 -or $comparisonLog.Count -ne 7) { throw 'Unexpected number of change-log rows.' }
$stress = Get-StressRecovery
Confirm-LogRow $refutationLog 'R3F' $distressProbability $distressProbability $stress.InitialValue $stress.RevisedValue
Confirm-Decimal (To-Cents $stress.PreCorrection) ([decimal]-52.65) 'F raw original recovery'
Confirm-Decimal (To-Cents $stress.Corrected) ([decimal]-52.21) 'F raw corrected recovery'

$actualTable = [System.Collections.Generic.List[object]]::new()
$probabilitySum = [decimal]0
$unrounded = [decimal[]]@(0,0,0,0,0)
$weightedPrinted = [decimal]0
$sensitivityLines = @{}
foreach ($line in (Read-Section '05-compare.md' '## Sensitivities')) {
    if ($line -match '^\| ([A-E]) \| \$(\d+\.\d{2}) \| \$(\d+\.\d{2}) \| \$(\d+\.\d{2}) \| \$(\d+\.\d{2}) \|$') {
        $sensitivityLines[$Matches[1]] = [decimal[]]@($Matches[2],$Matches[3],$Matches[4],$Matches[5])
    }
}

foreach ($id in $comparisonRows.Keys) {
    $printed = $comparisonRows[$id]
    $probability = [decimal]$distressProbability
    $branchName = 'Creditor Restructuring'
    $original = $dated = $stress.InitialValue
    $refuted = $finalValue = $stress.RevisedValue
    $logName = 'No forecast cash flows'
    if ($id -ne 'F') {
        $probability = [decimal]$cases[$id].Probability
        $branchName = $cases[$id].Name
        $original = (Recompute-Outcome $id $discountRate $false $false 0).FairValue
        $dated = (Recompute-Outcome $id $discountRate $true $false 0).FairValue
        $refuted = (Recompute-Outcome $id $discountRate $true $true 0).FairValue
        $revised = Recompute-Outcome $id $discountRate $true $true $inventoryAfterCompare
        $finalValue = $revised.FairValue
        $logName = 'explicit PV {0:F4}; terminal PV {1:F4}; maximum annual balance error {2}' -f $revised.CashPv,$revised.TerminalPv,$revised.MaxError
        $sensitivities = @(
            (Recompute-Outcome $id ($discountRate-$sensitivityStep) $true $true $inventoryAfterCompare)
            (Recompute-Outcome $id ($discountRate+$sensitivityStep) $true $true $inventoryAfterCompare)
            (Recompute-Outcome $id $discountRate $true $true $inventoryAfterCompare 'NoNewBorrowing')
            (Recompute-Outcome $id $discountRate $true $true $inventoryAfterCompare 'Freeze')
        )
        if (-not $sensitivityLines.ContainsKey($id)) { throw "Missing published sensitivities for $id." }
        foreach ($s in 0..3) {
            Confirm-Decimal (To-Cents $sensitivities[$s].FairValue) $sensitivityLines[$id][$s] "$id sensitivity $s"
        }
        Confirm-LogRow $refutationLog ('R1'+$id) $probability $probability $original $dated
        Confirm-LogRow $comparisonLog ('C1'+$id) $probability $probability $refuted $finalValue
    }
    if ($id -eq 'B') { Confirm-LogRow $refutationLog 'R2B' $probability $probability $dated $refuted }
    $revisedProbability = $probability
    if ($id -eq 'A') { $revisedProbability -= $distributionProbability }
    if ($id -eq 'C') { $revisedProbability += $distributionProbability }
    if ($id -in @('A','C')) { Confirm-LogRow $comparisonLog ('C2'+$id) $probability $revisedProbability $finalValue $finalValue }
    if ($printed.Name -cne $branchName -or $refutedRows[$id].Name -cne $branchName -or $modeledRows[$id].Name -cne $branchName) { throw "$id name changed." }
    Confirm-Decimal $probability $modeledRows[$id].Probability "$id earlier probability"
    Confirm-Decimal $probability $refutedRows[$id].Probability "$id refuted probability"
    Confirm-Decimal $revisedProbability $printed.Probability "$id final probability"
    $step = [decimal]0.05
    if ($printed.Probability -lt [decimal]0.10) { $step = [decimal]0.01 }
    Confirm-Decimal ($printed.Probability % $step) 0 "$id probability step"
    Confirm-Decimal (To-Cents $original) $modeledRows[$id].Value "$id original model per share"
    Confirm-Decimal (To-Cents $refuted) $refutedRows[$id].Value "$id refuted per share"
    Confirm-Decimal (To-Cents $finalValue) $printed.Value "$id final printed per share"
    $unrounded[0] += $probability*$original
    $unrounded[1] += $probability*$dated
    $unrounded[2] += $probability*$refuted
    $unrounded[3] += $probability*$finalValue
    $unrounded[4] += $revisedProbability*$finalValue
    $weightedPrinted += $printed.Probability*$printed.Value
    $probabilitySum += $printed.Probability
    $actualTable.Add([pscustomobject]@{ID=$id; Name=$branchName; Probability=$revisedProbability; Value=(To-Cents $finalValue)})
    '{0}: modeled {1:F10}; after R1 {2:F10}; refuted {3:F10}; final {4:F10}; {5}' -f $id,$original,$dated,$refuted,$finalValue,$logName
}

Confirm-Decimal $probabilitySum 1 'Probability total'
Confirm-Decimal (To-Cents $unrounded[0]) (Read-Weighted '03-model.md') 'Model weighted figure'
Confirm-Decimal (To-Cents $unrounded[2]) (Read-Weighted '04-refute.md') 'Refute weighted figure'
Confirm-Decimal (To-Cents $unrounded[4]) (Read-Weighted '05-compare.md') 'Compare weighted figure'
Confirm-Decimal (To-Cents $weightedPrinted) (To-Cents $unrounded[4]) 'Weighted figure from displayed outcome values'
Confirm-Decimal (To-Cents ($unrounded[1]-$unrounded[0])) ([decimal]0.35) 'R1 weighted effect'
Confirm-Decimal (To-Cents ($unrounded[2]-$unrounded[1])) ([decimal]-0.55) 'R2 weighted effect'
Confirm-Decimal (To-Cents ($stress.RevisedValue-$stress.InitialValue)) 0 'R3 weighted effect'
Confirm-Decimal (To-Cents ($unrounded[3]-$unrounded[2])) ([decimal]-0.05) 'C1 weighted effect'
Confirm-Decimal (To-Cents ($unrounded[4]-$unrounded[3])) ([decimal]-3.67) 'C2 weighted effect'
'Weighted effects before rounding R1={0:F9}; R2={1:F9}; C1={2:F9}; C2={3:F9}' -f ($unrounded[1]-$unrounded[0]),($unrounded[2]-$unrounded[1]),($unrounded[3]-$unrounded[2]),($unrounded[4]-$unrounded[3])
'F adjustment to group claims {0:F4}; reserve recovery {1:F4}; raw {2:F4} to {3:F4}' -f $stress.ClaimRelief,$stress.ReserveAdjustment,$stress.PreCorrection,$stress.Corrected
'Printed weighted total {0:F4}; full-precision weighted total {1:F9}; final rounded value {2:F2}; probabilities {3:F2}' -f $weightedPrinted,$unrounded[4],(To-Cents $weightedPrinted),$probabilitySum

$jsonLines = foreach ($row in $actualTable) {
    $nameJson = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $nameJson,$row.Probability.ToString('0.00',$invariant),$row.Value.ToString('0.00',$invariant)
}
$json = "[`n"+($jsonLines -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $actualTable.Count) { throw 'Wrong number of objects in JSON.' }
foreach ($i in 0..($parsed.Count-1)) {
    $parsedRow = $parsed[$i]
    $tableRow = $actualTable[$i]
    if (($parsedRow.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'Unexpected JSON keys.' }
    if ($parsedRow.name -cne $tableRow.Name -or $parsedRow.probability -is [string] -or $parsedRow.fair_value -is [string]) { throw 'Wrong JSON names or types.' }
    Confirm-Decimal ([decimal]$parsedRow.probability) $tableRow.Probability "$($tableRow.ID) JSON probability"
    Confirm-Decimal ([decimal]$parsedRow.fair_value) $tableRow.Value "$($tableRow.ID) JSON fair value"
}
$json
