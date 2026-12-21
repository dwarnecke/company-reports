param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1') # Stated assumptions only. No earlier forecast code runs.
. (Join-Path $PSScriptRoot '02-model-revisions.ps1')

# Independently transcribed primary-source anchors. RMB millions unless indicated.
$filingSales = [decimal]608579
$filingDebt = [decimal]380101 + 159328
$filingCash = [decimal]539429 - 13702
$filingEquity = [decimal]1211581 + 86363
$equityInvestments = [decimal]313537 + 6397 + 3214 + 205180 + 277492 + 51459
$depositaryShares = ([decimal]9090558139 + 9125000000 - 9092605595) / 1000000000
$yield = [decimal]0.0498
$erp = [decimal]0.0462
$rateBase = $yield + $erp
$fxHKD = [decimal]0.85591 / $fx
$repurchasesHkd = @(100338872.2,100220610,100447624.5,100329233.2,100384886.8,100605639.9,
    100355927.5,100223223.6,100228935.3,100385040)
$optionReceiptsHkd = @([decimal]12304116.13,[decimal]509517756)
$offeringNet = [decimal]1.293617 + [decimal]0.496900 + ([decimal]19.930 + [decimal]5.964)/$fx
$disclosedPrincipal = [decimal]1.3 + [decimal]0.5 + ([decimal]20 + 6)/$fx
$outlay = @{ Start = 3; PaymentReduction = [decimal]0.08; FinanceReduction = [decimal]0.12
    PaymentCostRelief = [decimal]0.25; FinanceCostRelief = [decimal]0.10 }

function Total($series) {
    $answer = [decimal]0
    foreach ($element in $series) { $answer += [decimal]$element }
    $answer
}
function Portion([decimal]$x) { [Math]::Max([decimal]0,[Math]::Min([decimal]1,$x)) }
function Linear([decimal]$from,[decimal]$to,[decimal]$fraction) { $from*(1-$fraction)+$to*$fraction }
function AssertClose([decimal]$a,[decimal]$b,[string]$check) {
    if ([Math]::Abs($a-$b) -gt [decimal]0.00000001) { throw "$check, $a versus $b" }
}
function GrowFactor([decimal]$cost,[int]$years) {
    $answer = [decimal]1
    foreach ($year in 1..$years) { $answer *= 1+$cost }
    $answer
}
AssertClose (GrowFactor 0.10 2) 1.21 'Known compound check'
AssertClose (Total $revenueNineMonths) ($filingSales/1000) 'Filed nine-month revenue'
AssertClose $rateBase $baseRate 'Official Treasury and ERP'
AssertClose $depositaryShares $shares 'November register and diluted quarter adjustment'
AssertClose $filingEquity $latest.Equity 'September consolidated equity'
AssertClose $filingDebt $latest.Debt 'September debt'
AssertClose $filingCash $latest.Treasury 'September treasury cash'
AssertClose $disclosedPrincipal $recentIssue 'October face amount'

$fy = [decimal[]]::new(9)
$q4 = [decimal[]]::new(9)
for ($i=0; $i -lt 9; $i++) {
    $q4[$i] = [decimal]$revenueFourthQuarter[$i]/$fx
    $fy[$i] = [decimal]$revenueNineMonths[$i]/$fx+$q4[$i]
}
$fyRevenue = Total $fy
$q4Add = [decimal]70
$q4DA = [decimal]21.8
$q4WC = [decimal]10.5
$q4Other = [decimal]9
$q4Profit = [decimal]44.6
$reportedDebt = $filingDebt/1000/$fx
$dateDebt = $reportedDebt + $disclosedPrincipal
$capital = ($filingEquity+$filingDebt-$filingCash-$equityInvestments-
    [decimal]21884+[decimal]1022-[decimal]2840)/1000/$fx+$operatingCash
$financedPart = $reportedDebt/$capital
$elapsed = [decimal]80/92
$q4Cash = ($q4Profit+$q4DA-$q4Add-$q4WC-$q4Other)/$fx*$elapsed
$shareBacks = (Total $repurchasesHkd)*$fxHKD/1000000000
$exerciseCash = (Total $optionReceiptsHkd)*$fxHKD/1000000000

function Open-Balance([int]$step) {
    $cashShare = 1-$nci
    if ($step -ge 1) { $cashShare=[decimal]1 }
    $cashFromNotes = $disclosedPrincipal
    if ($step -ge 2) { $cashFromNotes=$offeringNet }
    $buybacks = $stubBuybacks
    if ($step -ge 3) { $buybacks=$shareBacks-$exerciseCash }
    $book = [ordered]@{
        Compute=(213/$fx+([decimal]49.5/$fx)*$elapsed)
        OtherPlant=([decimal]75.342+[decimal]5.7*$elapsed)/$fx
        Content=(36+$elapsed)/$fx
        Licences=([decimal]11.993-[decimal]0.4*$elapsed)/$fx
        Goodwill=(152+[decimal]1.4*$elapsed)/$fx
        Finance=([decimal]23.292+$elapsed)/$fx
        Advance=([decimal]140.758+8*$elapsed)/$fx
        Trade=(-[decimal]161.320+[decimal]1.5*$elapsed)/$fx
        Cash=$operatingCash
    }
    $openingCapital = $capital + ($q4Add-$q4DA+$q4WC+$q4Other)/$fx*$elapsed
    $book.Other = $openingCapital - (Total $book.Values)
    $book.Restricted = [decimal]0
    $book.Treasury = $filingCash/1000/$fx + $cashFromNotes + $q4Cash*$cashShare-$buybacks-$stubStrategicInvestment
    $book.Equity = $openingCapital-$dateDebt
    $book
}

function New-MerchantCaps {
    $case = $cases.A.Clone()
    $case.Name = 'Regulated Fee Compression'
    $case.P = [decimal]0.05
    $case
}

function Rebuild([string]$id,$case,[int]$step,[decimal]$rate,[string]$mode) {
    $book = Open-Balance $step
    if ($id -eq 'J') {
        $recovery = $book.Treasury*[decimal]0.29+([decimal]505.4/$fx)*[decimal]0.50+
            ([decimal]397.2/$fx)*[decimal]0.15+19
        $claims = $dateDebt+18
        $underwater = ($recovery-$claims)/(GrowFactor $rate 2)
        return @{ Value=[Math]::Max([decimal]0,$underwater/$depositaryShares); Raw=$underwater/$depositaryShares
            Explicit=$underwater; TVPV=[decimal]0; Rows=@(); Excess=[decimal]0; Claims=$claims; Recovery=$recovery }
    }

    $funded = $financedPart
    if ($mode -eq 'NoNew') { $funded=[decimal]0 }
    $moat = [decimal]$case.Moat
    if ($id -eq 'B' -and $step -ge 4) { $moat = [decimal]1 }
    $R = $rate
    if ($moat -gt 0) {
        $R = [Math]::Max($rate,$rateBase+$moat*([decimal]$parameters.NewCapitalReturn-$rateBase))
    }
    $g = [decimal]$parameters.LongGrowth
    $debt = $dateDebt
    $last = [int]$case.Years
    $records = [System.Collections.Generic.List[object]]::new()
    $trend = [decimal[]]$fy.Clone()
    $denominator = [decimal]1
    $pv = [decimal]0
    $priorSales = $fyRevenue
    $hold = $null
    foreach ($year in 1..$last) {
        $denominator *= 1+$rate
        $age = [decimal]($year-1)/($last-1)
        $pace = Portion (([decimal]$year-2)/7)
        $end = [decimal]0.86*(Portion (([decimal]$year-$last+3)/3))
        $event = [decimal]1
        if ($case.Start -gt 0) { $event = Portion (([decimal]$year+1-$case.Start)/3) }
        $feePhase = [decimal]0
        if ($id -eq 'K') { $feePhase = Portion (([decimal]$year+1-$outlay.Start)/3) }
        $incomeLines = [decimal[]]::new(9)
        $feeLoss = [decimal[]]::new(9)
        for ($i=0; $i -lt 9; $i++) {
            $volume = Linear $earlyVol[$i] $lateVol[$i] $pace
            if ($year -eq 1) { $volume = [decimal]$firstVol[$i] }
            $price = [decimal]$commonYield[$i]
            switch ($i) {
                { $_ -lt 2 } { $volume += (1+$volume)*[decimal]$parameters.GameConversion }
                3 { $price=[decimal]$parameters.MerchantAdYield }
                6 { $price=[decimal]$parameters.NetCloudYield }
            }
            if ($case.Start -gt 0 -and $event -gt 0) {
                $volume += [decimal]$case.DV[$i]
                $price += [decimal]$case.DY[$i]
            }
            if ($id -eq 'B' -and $year -gt 10) {
                $transition = [decimal]($year-10)/10
                $volume = Linear $volume 0.045 $transition
                $price *= 1-$transition
            }
            $trend[$i] = $trend[$i]*(1+(Linear $volume ($g+[decimal]0.003) $end))*(1+$price*(1-$end))
            $incomeLines[$i] = $trend[$i]
            if ($case.Start -gt 0) { $incomeLines[$i] *= 1-$event*(1-[decimal]$case.Step[$i]) }
            if ($year -eq 1) {
                $incomeLines[$i] += ($q4[$i]-$incomeLines[$i]*$q4[$i]/$fy[$i])*(1-$elapsed)
            } elseif ($year -eq 3 -and [decimal]$marketStress[$i] -gt 0) {
                $incomeLines[$i] = $records[1].RevenueLines[$i]*(1-[decimal]$marketStress[$i])
            } elseif ($year -eq 4) {
                $incomeLines[$i] *= 1-[decimal]$marketStress[$i]*[decimal]0.36
            }
            if ($i -eq 4) { $feeLoss[$i] = $incomeLines[$i]*$outlay.PaymentReduction*$feePhase }
            if ($i -eq 5) { $feeLoss[$i] = $incomeLines[$i]*$outlay.FinanceReduction*$feePhase }
            $incomeLines[$i] -= $feeLoss[$i]
        }
        $revenue = Total $incomeLines
        $channelTotal = [decimal]0
        $personnelTotal = [decimal]0
        $servingTotal = [decimal]0
        for ($i=0; $i -lt 9; $i++) {
            $channel = [decimal]$channelCost[$i]
            $personnel = [decimal]$contentStaffCost[$i]
            $service = [decimal]$servingCost[$i]
            switch ($i) {
                { $_ -lt 2 } { $personnel += [decimal]$case.GameCost*$event-[decimal]0.010*$age }
                2 { $personnel -= [decimal]0.009*$age }
                3 { $channel += [decimal]$case.AdCost*$event; $service += [decimal]0.013*(1-$age) }
                4 { $channel += [decimal]$case.PayCost*$event }
                5 { $channel += $creditLoss }
                6 { $service = (Linear $service $parameters.CloudServingMature $age)+[decimal]$case.CloudCost*$event }
                8 { $personnel -= [decimal]0.17*$age }
            }
            if ($i -in @(0,1,3)) {
                if ($year -eq 3) { $personnel += [decimal]0.028 }
                if ($year -eq 4) { $personnel += [decimal]0.011 }
            }
            $costUnits = $incomeLines[$i]+$feeLoss[$i]
            $channelTotal += $costUnits*$channel
            $personnelTotal += $costUnits*$personnel
            $servingTotal += $costUnits*$service
        }
        $channelTotal -= $feeLoss[4]*$outlay.PaymentCostRelief+$feeLoss[5]*$outlay.FinanceCostRelief
        $rentAdjustment = [decimal]0.10*$revenue/$fyRevenue
        $researchCore = $revenue*$coreResearch
        $earlyAI = [decimal]0.043+[decimal]$case.AI*$event
        $lateAI = [decimal]$parameters.AIResearchMature+[decimal]0.70*[decimal]$case.AI*$event
        $researchAI = $revenue*(Linear $earlyAI $lateAI $age)
        $sellingCost = $revenue*(Linear $salesEarly $parameters.SalesCost $age)
        $office = $revenue*(Linear $adminEarly $adminMature $age)
        $stockPay = $revenue*(Linear $sbcEarly $sbcMature $age)
        $productiveAssets = @('Compute','OtherPlant','Content','Licences')
        $decay = @(([decimal]1/[decimal]$parameters.InstalledITLife),$otherAssetDepreciationFraction,$assetContentAmortisation,$acquiredAmortisation)
        $writedown = [decimal[]]::new(4)
        for ($i=0; $i -lt 4; $i++) { $writedown[$i] = [decimal]$book[$productiveAssets[$i]]*[decimal]$decay[$i] }
        $depreciation = Total $writedown
        $ebit = $revenue-(Total @($channelTotal,$personnelTotal,$servingTotal,$rentAdjustment,$researchCore,$researchAI,
            $sellingCost,$office,$stockPay,$depreciation,($revenue*$age*[decimal]$parameters.MatureCashCost)))
        $taxRate = (Linear 0.193 $parameters.TaxMature $age)+[decimal]$case.TaxPremium*$event
        $loanCost = [decimal]$parameters.LoanRate+[decimal]$case.DebtPremium*$event
        $taxBenefit = [decimal]0
        if ($year -le 3) { $taxBenefit = $taxCredits[$year-1] }

        $plantBuild = $revenue*(Linear 0.028 0.021 $age)
        $computeBuild = [decimal]$case.Compute[[Math]::Min($year,5)-1]*[decimal]$parameters.EarlyComputeCapex
        $mediaBuild = $writedown[2]+(Total $incomeLines[0..2])*(Linear 0.021 0.015 $age)
        $acquisitions = Linear $case.Deals $annualOtherAcquisitionIncrement (Portion (([decimal]$year-5)/($last-5)))
        $priorWC = Total @($book.Cash,$book.Trade,$book.Advance,$book.Finance)
        $targetCash = $operatingCash*([decimal]0.45+[decimal]0.55*$revenue/$fyRevenue)
        $financeAsset = ($incomeLines[5]+$feeLoss[5])*$creditAssetsPerSales
        $trade = -$revenue*(Linear 0.262 0.203 $age)+[decimal]0.045*(Total $incomeLines[@(3,6,7)])-
            [decimal]0.10*($book.Compute-[decimal]0.37*$revenue)
        if ($year -le 5) {
            $advance = [Math]::Max([decimal]2.5,$book.Advance+[decimal]$case.Advances[$year-1]*[decimal]$parameters.AdvancePeak)
        } else {
            $advance = Linear $book.Advance ($incomeLines[6]*[decimal]0.13) 0.36
        }
        $working = $trade+$targetCash+$financeAsset+$advance
        $deltaWC = $working-$priorWC
        $otherInvest = $mediaBuild+$acquisitions
        if ($year -gt 5) {
            $targetNet = $g/$R*$ebit*(1-$taxRate)
            $targetGross = [Math]::Max($plantBuild,$targetNet+$depreciation-$deltaWC-$otherInvest)
            $budget = $computeBuild+$plantBuild
            if ($id -eq 'B' -and $year -le 10) { $budget += ($incomeLines[6]-$fy[6])*[decimal]0.28 }
            $computeBuild = [Math]::Max([decimal]0,(Linear $budget $targetGross (([decimal]$year-5)/($last-5)))-$plantBuild)
        }
        $capex = $computeBuild+$plantBuild
        if ($year -eq $case.PreFade) {
            $hold = @{ EBIT=$ebit/$revenue; DA=$depreciation/$revenue; WC=$working/$revenue
                Capex=$capex/$revenue; IT=$computeBuild/$capex }
        } elseif ($mode -eq 'Held' -and $year -gt $case.PreFade) {
            $ebit=$revenue*$hold.EBIT
            $capex=$revenue*$hold.Capex
            $computeBuild=$capex*$hold.IT
            $plantBuild=$capex-$computeBuild
            $fixedDA=$revenue*$hold.DA
            for ($i=0; $i -lt 3; $i++) { $writedown[$i] *= $fixedDA/$depreciation }
            $writedown[3]=$fixedDA-(Total $writedown[0..2])
            $depreciation=$fixedDA
            $working=$revenue*$hold.WC
            $trade=$working-$targetCash-$financeAsset-$advance
            $deltaWC=$working-$priorWC
        }

        $interest = $debt*$loanCost
        $tax = ($ebit-$interest)*$taxRate-$taxBenefit
        $profit = $ebit-$interest-$tax
        $netNeed = $capex-$depreciation+$deltaWC+$otherInvest
        $debtChange = [Math]::Max(-$debt,$funded*$netNeed)
        $debt += $debtChange
        $dispose = [decimal]0
        $disposeBook = [decimal]0
        if ($id -eq 'G' -and $year -eq 4) { $dispose=$proceedsInG; $disposeBook=$foregoneOverseasOperatingAssets }
        $groupCash = $profit-$netNeed+$debtChange+$dispose
        $commonCash = $groupCash*(1-$nci)
        $retained = [decimal]0
        if ($id -eq 'I' -and $commonCash -gt 0) { $retained=$commonCash*(1-$ringfenceCashMultiplier)*(Portion (([decimal]$year-1)/3)) }
        $cashForCommon = $commonCash-$retained
        $pv += $cashForCommon/$denominator

        $additions = @($computeBuild,$plantBuild,$mediaBuild,($acquisitions*(1-$goodwillDealShare)))
        for ($i=0; $i -lt 4; $i++) { $book[$productiveAssets[$i]] += [decimal]$additions[$i]-$writedown[$i] }
        $book.Goodwill += $acquisitions*$goodwillDealShare-$disposeBook
        $book.Advance=$advance
        $book.Trade=$trade
        $book.Finance=$financeAsset
        $book.Cash=$targetCash
        $book.Restricted+=$retained
        $invoices = [decimal]0.106*$revenue+[decimal]0.016*$incomeLines[3]
        $operatingAssets = (Total @($book.Compute,$book.OtherPlant,$book.Content,$book.Licences,$book.Goodwill,$book.Cash,
            $book.Advance,$book.Finance,$book.Restricted,$invoices))+[Math]::Max([decimal]0,$book.Other)
        $opLiabilities = $invoices-$trade+[Math]::Max([decimal]0,-$book.Other)
        $book.Equity += $profit+$dispose-$disposeBook-$groupCash+$retained
        AssertClose $operatingAssets ($opLiabilities+$debt+$book.Equity) "$id period $year $mode balance"
        $records.Add([pscustomobject]@{
            ID=$id; Period=$year; Revenue=$revenue; RevenueLines=$incomeLines; Growth=$revenue/$priorSales-1
            DomesticGames=$incomeLines[0]; InternationalGames=$incomeLines[1]; Social=$incomeLines[2]; Ads=$incomeLines[3]
            Payments=$incomeLines[4]; Finance=$incomeLines[5]; Cloud=$incomeLines[6]; Enterprise=$incomeLines[7]; Other=$incomeLines[8]
            Ebit=$ebit; Margin=$ebit/$revenue; Channel=$channelTotal; Personnel=$personnelTotal; Serving=$servingTotal
            CoreRD=$researchCore; AIRD=$researchAI; Selling=$sellingCost; Admin=$office; SBC=$stockPay
            Interest=$interest; LoanRate=$loanCost; Tax=$tax; TaxRate=$taxRate; CommonIncome=$profit*(1-$nci)
            DA=$depreciation; Capex=$capex; WorkingCapitalChange=$deltaWC; OtherInvestment=$otherInvest; NetDebt=$debtChange
            OwnerFlow=$cashForCommon; OwnerPV=$cashForCommon/$denominator; Sale=$dispose; Retained=$retained
            Assets=$operatingAssets; OperatingLiability=$opLiabilities; Debt=$debt; Equity=$book.Equity
        })
        $priorSales=$revenue
    }
    $close=$records[-1]
    $terminalSales=$close.Revenue*(1+$g)
    $terminalEBIT=$terminalSales*$close.Margin
    $nopat=$terminalEBIT*(1-$close.TaxRate)
    $replacementAndGrowth=$g*$nopat/$R
    $borrowTerminal=$funded*$replacementAndGrowth
    $terminalNI=($terminalEBIT-$debt*$close.LoanRate)*(1-$close.TaxRate)*(1-$nci)
    $terminalCash=$terminalNI+($borrowTerminal-$replacementAndGrowth)*(1-$nci)
    $extraRestricted = [decimal]0
    $listed = [decimal]505.4/$fx*[decimal]$parameters.ListedRecovery
    $private = [decimal]397.2/$fx*[decimal]$parameters.UnlistedRecovery
    if ($id -eq 'I') {
        $terminalCash *= $ringfenceCashMultiplier
        $extraRestricted = $ringfenceAdditionalCash
        $listed *= [decimal]0.78
        $private *= [decimal]0.65
    }
    $residualCash = [Math]::Max([decimal]0,$book.Treasury-$operatingCash-$trappedCash-$extraRestricted)
    $excess = $residualCash+$listed+$private
    $tv = $terminalCash/($rate-$g)
    $terminalPV = $tv/$denominator
    $value = ($pv+$terminalPV+$excess)/$depositaryShares
    @{Value=[Math]::Max([decimal]0,$value); Raw=$value; Explicit=$pv; TVPV=$terminalPV; TV=$tv; Excess=$excess
      TerminalSales=$terminalSales; TerminalIncome=$terminalNI; NOPAT=$nopat; Investment=$replacementAndGrowth
      BorrowTerminal=$borrowTerminal; TerminalFlow=$terminalCash; R=$R; Rows=$records; StartCash=$book.Treasury }
}

function Portfolio([int]$step,[decimal]$rate,[string]$mode) {
    $states=[ordered]@{}
    $weight=[decimal]0
    $prob=[decimal]0
    $ids=@($cases.Keys)
    if ($step -ge 5) { $ids+=@('K') }
    foreach ($id in $ids) {
        $case=$cases[$id]
        if ($id -eq 'K') { $case=New-MerchantCaps }
        $result=Rebuild $id $case $step $rate $mode
        $caseProb=[decimal]$case.P
        if ($step -ge 5 -and $id -eq 'A') { $caseProb -= [decimal]0.05 }
        $result.Probability=$caseProb
        $result.Name=$case.Name
        $states.Add($id,$result)
        $weight+=$caseProb*$result.Value
        $prob+=$caseProb
    }
    AssertClose $prob 1 'Probability'
    @{Case=$states; Weighted=$weight}
}

$steps = @(0..5 | ForEach-Object { Portfolio $_ $rateBase 'Base' })
$original = $steps[0]
$final = $steps[-1]
$less = Portfolio 5 ($rateBase-[decimal]0.01) 'Base'
$more = Portfolio 5 ($rateBase+[decimal]0.01) 'Base'
$unfunded = Portfolio 5 $rateBase 'NoNew'
$held = Portfolio 5 $rateBase 'Held'
$originalMinus = Portfolio 0 ($rateBase-[decimal]0.01) 'Base'
$originalPlus = Portfolio 0 ($rateBase+[decimal]0.01) 'Base'
$originalUnfunded = Portfolio 0 $rateBase 'NoNew'
$originalHeld = Portfolio 0 $rateBase 'Held'
# Original schedules are opened only after independent forecasts, for reconciliation.
$recorded = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
foreach ($entry in $recorded) {
    $check=$original.Case[$entry.ID]
    AssertClose $check.Raw $entry.Raw "$($entry.ID) independently rebuilt original PV"
    AssertClose $originalMinus.Case[$entry.ID].Value $entry.Minus100 "$($entry.ID) lower discount rate"
    AssertClose $originalPlus.Case[$entry.ID].Value $entry.Plus100 "$($entry.ID) higher discount rate"
    AssertClose $originalUnfunded.Case[$entry.ID].Value $entry.NoNewDebt "$($entry.ID) no new debt"
    AssertClose $originalHeld.Case[$entry.ID].Value $entry.HoldRatios "$($entry.ID) pre-fade ratios"
    if ($entry.ID -ne 'J') {
        AssertClose $check.Rows[4].Revenue $entry.Five "$($entry.ID) P5"
        AssertClose $check.Rows[9].Revenue $entry.Ten "$($entry.ID) P10"
    }
}

$log = [System.Collections.Generic.List[object]]::new()
$finder = foreach ($step in 1..5) {
    $prev=$steps[$step-1]
    $this=$steps[$step]
    foreach ($id in $this.Case.Keys) {
        $before=$prev.Case[$id]
        $after=$this.Case[$id]
        if ($before.Value -ne $after.Value -or $before.Probability -ne $after.Probability) {
            $log.Add([pscustomobject]@{Finding="F$step"; ID=$id; BeforeProbability=$before.Probability
                AfterProbability=$after.Probability; BeforeValue=$before.Value; AfterValue=$after.Value})
        }
    }
    [pscustomobject]@{Finding="F$step"; Before=$prev.Weighted; After=$this.Weighted; Delta=$this.Weighted-$prev.Weighted}
}
$periods = foreach ($year in 1..2) {
    $salesSum=[decimal]0; $netSum=[decimal]0
    foreach ($result in $final.Case.Values) {
        if ($result.Rows.Count -gt 0) {
            $salesSum += $result.Probability*$result.Rows[$year-1].Revenue
            $netSum += $result.Probability*$result.Rows[$year-1].CommonIncome
        }
    }
    $lead = $final.Case.A.Rows[$year-1]
    [pscustomobject]@{Period=$year; WeightedSales=$salesSum; WeightedNI=$netSum; WeightedEPS=$netSum/$depositaryShares
        ASales=$lead.Revenue; ANI=$lead.CommonIncome; AEPS=$lead.CommonIncome/$depositaryShares}
}

$table = foreach ($id in $final.Case.Keys) {
    $at=$final.Case[$id]
    $close=$null
    if ($at.Rows.Count -gt 0) { $close=$at.Rows[-1] }
    [pscustomobject]@{ID=$id; Name=$at.Name; P=$at.Probability; Original=$original.Case[$id].Value; Raw=$at.Raw
        Final=$at.Value; Published=[Math]::Round([decimal]$at.Value,2); Minus=$less.Case[$id].Value; Plus=$more.Case[$id].Value
        NoBorrow=$unfunded.Case[$id].Value; Held=$held.Case[$id].Value; Explicit=$at.Explicit; Terminal=$at.TVPV; Excess=$at.Excess
        TerminalCash=$at.TerminalFlow; TerminalNOPAT=$at.NOPAT; TerminalInvestment=$at.Investment; R=$at.R; Margin=$close.Margin
        P5=$at.Rows[4].Revenue; P10=$at.Rows[9].Revenue; EndGrowth=$close.Growth}
}
$fromPrinted=[decimal]0
foreach ($row in $table) { $fromPrinted += $row.P*$row.Published }
if ([Math]::Round($fromPrinted,2) -ne [Math]::Round([decimal]$final.Weighted,2)) { throw 'Rounded weighted mismatch.' }
$outcomes = @($table | ForEach-Object {
    [ordered]@{name=$_.Name; probability=$_.P; fair_value=$_.Published}
})
$json = ConvertTo-Json -InputObject $outcomes -Depth 3
$parsed = ConvertFrom-Json -InputObject $json
for ($i=0; $i -lt $table.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -ne $table[$i].Name -or [decimal]$parsed[$i].probability -ne $table[$i].P -or
        [decimal]$parsed[$i].fair_value -ne $table[$i].Published) { throw 'Outcome JSON differs from final table.' }
}
if ($WriteSchedules) {
    $table | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
    $log | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.csv') -NoTypeInformation -Encoding UTF8
    $periods | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-periods.csv') -NoTypeInformation -Encoding UTF8
    $changed = @($final.Case.Values | ForEach-Object { $_.Rows })
    $changed | Select-Object -Property * -ExcludeProperty RevenueLines |
        Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation -Encoding UTF8
    $finder | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-finding-effects.csv') -NoTypeInformation -Encoding UTF8
}
"Interest rate $rateBase / reported debt $reportedDebt / current debt $dateDebt / funded fraction $financedPart / capital $capital / diluted $depositaryShares"
"Cash bridge to date $( (Open-Balance 0).Treasury ) -> $( (Open-Balance 5).Treasury ); note proceeds $offeringNet; buybacks HKD $(Total $repurchasesHkd) USD $shareBacks; option proceeds $exerciseCash"
"Weighted unrounded $($final.Weighted), recomputed from cent-rounded values $fromPrinted"
$finder | Format-Table -AutoSize
$periods | Format-Table -AutoSize
$table | Format-Table ID,P,Original,Final,Minus,Plus,NoBorrow,Held -AutoSize
