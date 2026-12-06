[CmdletBinding()]
param([ValidateSet('Summary','Verification','Schedules','ConsensusInputs')][string]$Report='Summary')
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Read input declarations only. No forecasts, code paths or cached values from the model are loaded.
$modelText = Get-Content (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$start = $modelText.IndexOf('# USD millions')
$stop = $modelText.IndexOf('function Blend')
if ($start -lt 0 -or $stop -le $start) { throw 'Could not locate the model input declarations.' }
. ([scriptblock]::Create($modelText.Substring($start,$stop-$start)))

# Original filings supply these check inputs and the adviser-compensation correction.
$quarterRevenue = [decimal]5344.030
$fy25Revenue = [decimal]16989.479
$revenue9m26 = [decimal]15469.087
$revenue9m25 = [decimal]12057.009
$basicCover = [decimal]77.868413
$quarterDilutive = [decimal]78.968 - [decimal]78.658
$cashOnClosingSheet = [decimal]1059.019
$brokerCash = [decimal]985.736
$releasableBrokerCash = [decimal]489.476

$ttmAdviserSbc = [decimal]3.3
$q3AdviserSbc = [decimal]1.0
$ttmRevenue = $fy25Revenue + $revenue9m26 - $revenue9m25
$stockExcess = $cashOnClosingSheet - $brokerCash + $releasableBrokerCash - 300
$forecastExcess = $stockExcess - [decimal]23.4
$faceDebt = [decimal]7836 + 411 + 750 - [decimal]743.6
$liabOriginal = [decimal]2256.906 + [decimal]217.055 + [decimal]403.041 + [decimal]782.312 + [decimal]2596.071
$operatingCapital = $opening.BookDebt + $opening.ReportedEquity - $stockExcess
$financingFraction = $opening.BookDebt / $operatingCapital
$netWorkingOpening = $operatingCapital - ($opening.Loans+$opening.Property+$opening.Goodwill+$opening.Intangibles)
$r = [decimal]0.0508 + [decimal]0.0462
$nShares = $basicCover + $quarterDilutive
$annualFraction = [decimal]338/365
$calendarStub = [decimal]27/92
$ttmReportedEbit = [decimal]2296.016
$ttmReportedCapital = [decimal]12724.24
$averageCashBalance9m = [decimal]54200
$resetRoi = ($ttmReportedEbit - $base.ResetSpreadLoss * $averageCashBalance9m) * (1-$base.Tax) / $ttmReportedCapital

function RateBetween ([decimal]$a,[decimal]$b,[decimal]$m) {
    return $a*(1-$m)+$b*$m
}
function Discount ([decimal]$cost,[int]$p) {
    $denominator = [decimal]1
    for ($i=0;$i -lt $p;$i++) { $denominator *= 1+$cost }
    return 1/$denominator
}
function SumDecimal ($items) {
    $result = [decimal]0
    foreach ($item in $items) { $result += [decimal]$item }
    return $result
}
function RequireNear ([decimal]$a,[decimal]$b,[string]$label,[decimal]$tol=[decimal]0.0000001) {
    if ([Math]::Abs($a-$b) -gt $tol) { throw "$label failed: $a / $b" }
}
RequireNear (Discount 0.25 2) 0.64 'Known discount'
RequireNear ((30-10-5)*0.7) 10.5 'Known investment versus funding'
RequireNear $r $discountRate 'Rate'
RequireNear $nShares $shares 'Share count'
RequireNear $forecastExcess $base.ExcessAssets 'Excess assets'
RequireNear $faceDebt $opening.Debt 'November debt'
RequireNear $stockExcess $opening.SeptemberExcess 'September excess'
RequireNear $liabOriginal $opening.OpLiabilities 'Operating liabilities'
RequireNear ($opening.ReportedAssets-$liabOriginal-$stockExcess) $operatingCapital 'Opening balance'
RequireNear (SumDecimal @($scenarios.Values | ForEach-Object { $_.P })) 1 'Probabilities' 0.000000001

$revisionSteps = [ordered]@{
    Original=0
    CapexTiming=1
    EmployeeSbc=2
    SweepReturn=3
}

function BuildCase ([string]$caseId,[int]$step,[decimal]$cost,[string]$test='Base') {
    $case = $scenarios[$caseId]
    if ($caseId -eq 'E') {
        $pool = (SumDecimal @($recovery.NetWorkingAssets,$recovery.AdviserLoanCollections,$recovery.PlatformTransfer,$recovery.Other))
        $residual = $pool-$recovery.PriorityAndWindDown-$faceDebt
        return [pscustomobject]@{ ID=$caseId; Name=$case.Name; Probability=$case.P; Value=[decimal]0
            Raw=$residual * (Discount $cost $recovery.Year) / $nShares; Estate=$pool; Residual=$residual }
    }
    $fund = $financingFraction
    if ($test -eq 'NoDebt') { $fund = [decimal]0 }
    $seq = @()
    $begin = @{ Asset=$opening.Aua; Advisers=$opening.Advisors; Loan=$opening.Loans; PPE=$opening.Property
        Goodwill=$opening.Goodwill; Intangible=$opening.Intangibles; NetWorking=$netWorkingOpening
        Debt=$faceDebt; Equity=$operatingCapital-$faceDebt; Credits=$opening.TaxCredits
        Revenue=$revenue9m26+(SumDecimal @($q4.Advisory,$q4.Sales,$q4.Trails,$q4.Sponsor,$q4.Sweep,$q4.Service,$q4.Transactions,$q4.MarginInterest,$q4.Other)) }
    $wageIndex = [decimal]1
    for ($p=1;$p -le 10;$p++) {
        $j = $p-1
        $m = [decimal]$j/9
        $organic = [decimal]$case.Organic[$j]
        $deal = [decimal]$case.Deals[$j]
        $mark = [decimal]$stableMarket[$j]
        if ($p -eq 3) { $mark = [decimal]-0.14-$organic }
        $asset = $begin.Asset + $begin.Asset*$organic + $begin.Asset*$mark + $deal
        $basis = $begin.Asset+[decimal]0.375*($asset-$begin.Asset)
        $instant = ($asset+$begin.Asset)/2
        $corporate = $basis*[decimal]$case.Corporate[$j]
        $independent = $basis*[decimal]$case.Independent[$j]
        $brokerage = $basis-$corporate-$independent
        $advisers = $begin.Advisers*(1+[decimal]0.005+[decimal]0.46*$organic)+$deal/85
        $avgAdvisers = ($begin.Advisers+$advisers)/2
        $yield = [decimal]$effectiveSweepYield[$j]
        if ($p -gt 1) { $yield += $base.CashYieldShift }
        $resetting = $case.Reset -and $p -ge 3
        if ($resetting) { $yield -= $base.ResetSpreadLoss * [decimal](@(0.6,0.8,1)[[Math]::Min($p-3,2)]) }
        $tradeFactor=[decimal]1
        if ($p -eq 3) { $tradeFactor=[decimal]0.9 }
        $inc = @{
            Advisory=$corporate*(RateBetween .00964 $case.MatureFee $m)
            Sales=$brokerage*(RateBetween .00308 .00293 $m)*$tradeFactor
            Trails=$brokerage*(RateBetween .00199 .00187 $m)
            Sponsor=$basis*(RateBetween .00063 .00061 $m)
            Sweep=$instant*[decimal]$normalCashAllocation[$j]*$yield
            Service=$independent*[decimal]0.00118+$avgAdvisers*[decimal]0.0130
            Transactions=$brokerage*[decimal]0.00031
            MarginInterest=$instant*[decimal]0.000088
            Other=$avgAdvisers*[decimal]0.0024
        }
        $beforeSynergy = SumDecimal $inc.Values
        $synergy = $base.TransitionContribution
        if ($p -eq 1) { $synergy *= [decimal]0.72 }
        if ($p -ge 3) { $synergy *= $beforeSynergy/24000 }
        if ($resetting) { $synergy *= [decimal]0.60 }
        $inc.Sponsor += $synergy*[decimal]0.48
        $ratio = RateBetween .106 $case.MatureCore $m
        $wageIndex *= [decimal]1.024
        $core = [decimal]0.35*(950+$avgAdvisers*[decimal]0.030+$instant*[decimal]0.000145)*$wageIndex +
            [decimal]0.65*$beforeSynergy*$ratio
        if ($p -eq 3) { $core = [decimal]0.4*$core+[decimal]0.6*$begin.Revenue*$ratio }
        $expense = @{
            Payout=($inc.Advisory+$inc.Sales+$inc.Trails)*(RateBetween .882 $case.MaturePayout $m)
            Clearing=$brokerage*[decimal]0.000203
            Core=$core-$synergy*[decimal]0.52
            Promotion=$avgAdvisers*(RateBetween .0108 .0118 $m)
            SBC=$beforeSynergy*[decimal]0.0043
            Compliance=$beforeSynergy*[decimal]0.0015
            Forgiveness=$begin.Loan*[decimal]0.16
            Integration=$deal*[decimal]0.00045
        }
        if ($resetting) { $expense.Compliance += $beforeSynergy*[decimal]0.0007 }
        if ($case.Reset -and $p -eq 3) { $expense.Compliance += 145 }
        if ($p -eq 1) { $expense.Integration += 65 }
        if ($p -eq 2) { $expense.Integration += 30 }
        if ($step -ge 2) { $expense.SBC -= $beforeSynergy*$ttmAdviserSbc/$ttmRevenue }
        $annualRevenueNet = (SumDecimal $inc.Values) - $forecastExcess*[decimal]0.039
        $acqTail=[decimal]0.0068
        if ($case.Moat) { $acqTail=[decimal]0.009 }
        $acquisition = $deal*$base.DealPriceBps/10000 + $beforeSynergy*(RateBetween .0045 $acqTail $m)
        if ($p -eq 1) {
            foreach ($label in @($inc.Keys)) { $inc[$label] = $annualFraction*$inc[$label]+$calendarStub*$q4[$label] }
            foreach ($label in @($expense.Keys)) {
                $q4Amount=$q4[$label]
                if ($label -eq 'Payout') { $q4Amount=($q4.Advisory+$q4.Sales+$q4.Trails)*$q4.Payout }
                if ($step -ge 2 -and $label -eq 'SBC') { $q4Amount -= $q3AdviserSbc }
                $expense[$label]=$expense[$label]*$annualFraction+$q4Amount*$calendarStub
            }
        }
        $inc.MarginInterest -= $forecastExcess*[decimal]0.039
        $sales = SumDecimal $inc.Values
        $annualCapexBase = $sales
        if ($p -eq 1 -and $step -ge 1) { $annualCapexBase = $annualRevenueNet }
        $capex = $annualCapexBase*(RateBetween .036 $case.MatureCapex $m)
        $physicalDA = $begin.PPE*[decimal]0.29+$capex*[decimal]0.066
        $boughtDA = $begin.Intangible*[decimal]0.079+$acquisition*[decimal]0.023
        if ($p -eq 1) {
            $capex=$capex*$annualFraction+$q4.CashCapex*$calendarStub
            $physicalDA=$physicalDA*$annualFraction+$q4.TechnologyDA*$calendarStub
            $boughtDA=$boughtDA*$annualFraction+$q4.IntangibleDA*$calendarStub
        }
        $wcRatio = RateBetween .078 $case.MatureNwc $m
        $operatingProfit=$sales-(SumDecimal $expense.Values)-$physicalDA-$boughtDA
        if ($p -eq 5) {
            $anchor=@{ EBIT=$operatingProfit/$sales; Capex=$capex/$sales; Physical=$physicalDA/$sales
                Acquired=$boughtDA/$sales; WC=$wcRatio }
        }
        if ($test -eq 'Freeze' -and $p -gt 5) {
            $operatingProfit=$sales*$anchor.EBIT
            $capex=$sales*$anchor.Capex
            $physicalDA=$sales*$anchor.Physical
            $boughtDA=$sales*$anchor.Acquired
            $wcRatio=$anchor.WC
        }
        $debtRate=RateBetween .0566 $case.MatureDebt $m
        $interest=$begin.Debt*$debtRate
        $taxable=$operatingProfit-$interest
        $bookTax=$taxable*$base.Tax
        $credit=$begin.Credits
        if ($taxable -gt 0) { $credit -= [Math]::Min($credit,[decimal]2) }
        $profit=$taxable-$bookTax
        $working=$sales*$wcRatio+$credit
        $loans=[Math]::Max($begin.Loan*[decimal]0.973,$asset*(RateBetween .00149 .00143 $m))
        $workingChange=$working-$begin.NetWorking
        $otherInvestment=$loans-$begin.Loan+$acquisition
        $depreciation=$physicalDA+$boughtDA
        $netUse=$capex+$workingChange+$otherInvestment-$depreciation
        $newDebt=$fund*$netUse
        $distribution=$profit+$depreciation-$capex-$workingChange-$otherInvestment+$newDebt
        $liabilities=$liabOriginal*$asset/$opening.Aua
        $next=@{ Asset=$asset; Advisers=$advisers; Loan=$loans; PPE=$begin.PPE+$capex-$physicalDA
            Goodwill=$begin.Goodwill+$acquisition*[decimal]0.43; Intangible=$begin.Intangible+$acquisition*[decimal]0.57-$boughtDA
            NetWorking=$working; Debt=$begin.Debt+$newDebt; Equity=$begin.Equity+$profit-$distribution
            Credits=$credit; Revenue=$sales }
        $opAssets=$next.NetWorking+$liabilities+$next.Loan+$next.PPE+$next.Goodwill+$next.Intangible
        $claims=$liabilities+$next.Debt+$next.Equity
        RequireNear $opAssets $claims "$caseId P$p balance"
        $seq += [pscustomobject]@{ Year=$p; Revenue=$sales; Assets=$asset; EBIT=$operatingProfit; Margin=$operatingProfit/$sales
            Growth=$sales/$begin.Revenue-1; NI=$profit; Interest=$interest; DebtRate=$debtRate; Tax=$bookTax
            CashTax=$bookTax-($begin.Credits-$credit); DA=$depreciation; Capex=$capex
            WCInvestment=$workingChange; OtherInvestment=$otherInvestment; NetInvestment=$netUse
            NewDebt=$newDebt; CF=$distribution; PV=$distribution*(Discount $cost $p)
            WorkingAssets=$working+$liabilities; Loans=$next.Loan; PPE=$next.PPE; Goodwill=$next.Goodwill
            Intangible=$next.Intangible; Liabilities=$liabilities; Debt=$next.Debt; Equity=$next.Equity
            Total=$opAssets; BalanceError=$opAssets-$claims; StockPay=$expense.SBC; Sweep=$inc.Sweep; Core=$expense.Core
            Advisory=$inc.Advisory; Commission=$inc.Sales+$inc.Trails; Other=$sales-$inc.Advisory-$inc.Sales-$inc.Trails-$inc.Sweep
            Payout=$expense.Payout }
        $begin=$next
    }
    $last=$seq[9]
    $returnOnNewMoney=$cost
    if ($case.Moat -and !($step -ge 3 -and $caseId -eq 'D')) { $returnOnNewMoney=$base.MoatReturn }
    $terminalProfit=$last.EBIT*(1+$base.Growth)
    $nopat=$terminalProfit*(1-$base.Tax)
    $terminalNI=$nopat-$last.Debt*$last.DebtRate*(1-$base.Tax)
    $requiredInvestment=$base.Growth*$nopat/$returnOnNewMoney
    $terminalCash=$terminalNI-$requiredInvestment*(1-$fund)
    $gordon=$terminalCash/($cost-$base.Growth)
    $terminalPV=$gordon*(Discount $cost 10)
    $explicit=SumDecimal $seq.PV
    $raw=($explicit+$terminalPV+$forecastExcess)/$nShares
    return [pscustomobject]@{ ID=$caseId; Name=$case.Name; Probability=$case.P; Rows=$seq; Value=[Math]::Max([decimal]0,$raw)
        Raw=$raw; R=$returnOnNewMoney; InvestShare=$base.Growth/$returnOnNewMoney; NOPAT=$nopat; TerminalNI=$terminalNI
        TerminalInvestment=$requiredInvestment; TerminalBorrow=$requiredInvestment*$fund; TerminalCF=$terminalCash
        TerminalValue=$gordon; TerminalPV=$terminalPV; ExplicitPV=$explicit; Research5=$case.Research5; Research10=$case.Research10 }
}

$allStages = [ordered]@{}
foreach ($stage in $revisionSteps.Keys) {
    $allStages[$stage] = @(foreach ($id in $scenarios.Keys) { BuildCase $id $revisionSteps[$stage] $r })
}
$finished=$allStages.SweepReturn
switch ($Report) {
    'Summary' {
        foreach ($stage in $allStages.Keys) {
            $run=$allStages[$stage]
            $trueWeighted=SumDecimal @($run|ForEach-Object {$_.Probability*$_.Value})
            $tableWeighted=SumDecimal @($run|ForEach-Object {$_.Probability*[Math]::Round($_.Value,2)})
            Write-Output ('{0} | table {1:F2} | exact {2:F8}' -f $stage,$tableWeighted,$trueWeighted)
            $run | Select-Object ID,Name,Probability,Value,Raw | ConvertTo-Csv -NoTypeInformation
        }
        foreach ($id in $scenarios.Keys) {
            $minus=BuildCase $id 3 ($r-[decimal]0.01)
            $plus=BuildCase $id 3 ($r+[decimal]0.01)
            $without=BuildCase $id 3 $r 'NoDebt'
            $freeze=BuildCase $id 3 $r 'Freeze'
            '{0}: {1:F2}/{2:F2}/{3:F2}/{4:F2}' -f $id,$minus.Value,$plus.Value,$without.Value,$freeze.Value
        }
        'D normalized historical return after sweep repricing: {0:P2}' -f $resetRoi
    }
    'Verification' {
        $modelDataPath=Join-Path $PSScriptRoot '02-model-data.json'
        $prior=Get-Content $modelDataPath -Raw | ConvertFrom-Json
        foreach ($run in $allStages.Original) {
            $printed=$prior | Where-Object ID -eq $run.ID
            RequireNear $run.Raw ([decimal]$printed.Raw) "$($run.ID) prior raw"
            if ($run.ID -eq 'E') { continue }
            for ($i=0;$i -lt 10;$i++) {
                $a=$run.Rows[$i];$b=$printed.Rows[$i]
                RequireNear $a.Revenue ([decimal]$b.Revenue) "$($run.ID) revenue"
                RequireNear $a.EBIT ([decimal]$b.Ebit) "$($run.ID) EBIT"
                RequireNear $a.NI ([decimal]$b.NI) "$($run.ID) NI"
                RequireNear $a.CF ([decimal]$b.Owner) "$($run.ID) owner cash flow"
                RequireNear $a.Total ([decimal]$b.BsAssets) "$($run.ID) assets"
                RequireNear $a.Total ([decimal]$b.BsClaims) "$($run.ID) claims"
            }
            RequireNear $run.TerminalInvestment ([decimal]$printed.TerminalInvestment) "$($run.ID) terminal investment"
            RequireNear $run.TerminalValue ([decimal]$printed.TerminalValue) "$($run.ID) terminal value"
        }
        foreach ($run in $finished) {
            if ($run.ID -eq 'E') { continue }
            RequireNear $run.TerminalInvestment ($run.NOPAT*$base.Growth/$run.R) "$($run.ID) reinvestment formula"
            $priorRun=$allStages.Original|Where-Object ID -eq $run.ID
            '{0}, revenue size gaps {1:P2}/{2:P2}, terminal investment {3:F3}, P1 old/new capex {4:F3}/{5:F3}, P1 old/new SBC {6:F3}/{7:F3}' -f $run.ID,($run.Rows[4].Revenue/($run.Research5*1000)-1),($run.Rows[9].Revenue/($run.Research10*1000)-1),$run.TerminalInvestment,$priorRun.Rows[0].Capex,$run.Rows[0].Capex,$priorRun.Rows[0].StockPay,$run.Rows[0].StockPay
        }
        'Verified original annual revenue, EBIT, income, cash flow and balanced totals in 50 periods, plus all terminal values.'
    }
    'Schedules' { $finished | ConvertTo-Json -Depth 8 }
    'ConsensusInputs' {
        foreach ($p in 1,2) {
            $baseRun=$finished[0].Rows[$p-1]
            $revenue=SumDecimal @($finished|Where-Object ID -ne 'E'|ForEach-Object {$_.Probability*$_.Rows[$p-1].Revenue})
            $earnings=SumDecimal @($finished|Where-Object ID -ne 'E'|ForEach-Object {$_.Probability*$_.Rows[$p-1].NI})
            $resolutionOperatingRevenue=$baseRun.Revenue*$scenarios.E.P
            $resolutionOperatingIncome=$baseRun.NI*$scenarios.E.P
            [pscustomobject]@{ Period=$p; CommonRevenue=$baseRun.Revenue; CommonNI=$baseRun.NI; CommonEPS=$baseRun.NI/$nShares
                WeightedRevenue=$revenue+$resolutionOperatingRevenue; WeightedNI=$earnings+$resolutionOperatingIncome
                WeightedEPS=($earnings+$resolutionOperatingIncome)/$nShares
                ERevenue=$baseRun.Revenue; ENI=$baseRun.NI } | ConvertTo-Csv -NoTypeInformation
        }
    }
}
