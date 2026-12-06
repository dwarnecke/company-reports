$ErrorActionPreference = 'Stop'

# Sources for the independently transcribed history:
# BBW FY2025 10-K and FY2026 Q2 and FY2025 Q3 10-Qs, financial statements.
# FY2026 Q2 exhibit, range midpoint; cut-off buybacks/dividends in the Q2
# filing and September/November 8-Ks. Discount inputs are Treasury and Stern.
$fy25 = @{ Revenue=529.832; Gross=295.629; Sga=229.203; Net=52.203; Da=14.952; Capex=25.545; Sbc=2.930; Cfo=65.052; Film=-0.272 }
$h126 = @{ Revenue=240.561; Gross=142.361; Sga=107.536; Net=27.059; Da=8.114; Capex=15.421; Sbc=-0.189; Cfo=26.146; Film=-0.066 }
$h125 = @{ Revenue=252.642; Gross=144.498; Sga=109.955; Net=27.686; Da=7.368; Capex=6.328; Sbc=1.172; Cfo=32.017; Film=0 }
$flowsFy25 = @(-11.317,-5.433,3.340,8.021,-0.586,1.147)
$flows9m25 = @(-12.882,0.817,0.903,4.014,-1.680,0.705)
$flowsH125 = @(-11.240,2.928,2.950,3.657,-1.513,-0.083)
$flowsH126 = @(0.881,5.066,-1.730,-9.813,-1.482,-1.399)
# Stock figures include only noncash operating current assets/liabilities.
$stockAug25 = @(81.758,13.526,10.026,-16.659,-19.110,-14.343,-3.964)
$stockNov25 = @(83.275,15.566,11.568,-17.442,-19.853,-14.163,-4.792)
$stockJan26 = @(82.203,21.459,9.603,-15.318,-26.104,-15.289,-5.264)
$stockAug26 = @(81.130,16.383,11.378,-16.017,-14.731,-13.789,-3.925)
$fundedDebt = [decimal]0
$bookEquity = [decimal]158.997
$cashAug = [decimal]13.601
$restricted = [decimal]0.403
$operatingCash0 = [decimal]12
$other0 = [decimal]7.180+[decimal]5.208-[decimal]1.131
$ppeAug = [decimal]79.058
$rou0 = [decimal]119.760
$lease0 = [decimal]125.511
$rate = [decimal]0.0493 + [decimal]0.0441
$tax = [decimal]0.24
$sbcShare = [decimal]0.0055
$normalizedSbcShares = [decimal]12.319335
$shares = $normalizedSbcShares + ([decimal]12.431533-[decimal]12.420379)
$stockBuybacks = [decimal]4.200
$dividend = [decimal]0.23*$normalizedSbcShares
$separation = [decimal]0.501500+[decimal]0.03172392
$novShare = [decimal]0.30
$calibrationInterest = [decimal]0.289
$h1Pretax = [decimal]35.511
$refund = [decimal]13.200
$fy26 = @([decimal]469.250,[decimal]38.750,[decimal]4.500)
$h1sales = @([decimal]220.010,[decimal]19.034,[decimal]1.517)
$q3sales = @([decimal]108.400,[decimal]8.500,[decimal]1.100)
$q3Ebit = [decimal]8.500
$q3Da = [decimal]4.150
$q3Capex = [decimal]4.500
$pretaxMid = ([decimal]60+[decimal]68)/2
$daGuidance = [decimal]17
$capexGuidance = [decimal]25
$q4GrossRates = @([decimal]0.552,[decimal]0.545,[decimal]0.29)
$q4DirectRates = @([decimal]0.299,[decimal]0.05,[decimal]0.065)
$start = [datetime]'2026-11-30'
$close26 = [datetime]'2027-01-30'
$close27 = [datetime]'2028-01-29'
$daysAfterNov = [decimal]($close26-$start).Days
$daysBeforeNov = [decimal]91-$daysAfterNov
$fy27Days = [decimal]($close27-$close26).Days
$elapsed27 = [decimal]($start.AddYears(1)-$close26).Days/$fy27Days
$probabilities = @{ A=[decimal]0.50; B=[decimal]0.20; C=[decimal]0.25; D=[decimal]0.03; E=[decimal]0.02 }
$annualOperatingIncome = @(65.400,66.280,66.426)
$annualPreTax = @(66.329,67.141,67.227)
$annualTax = @(13.524,15.356,15.024)
$annualEquity = @(119.117,129.662,139.082,155.028)
$annualCash = @(42.198,44.327,27.758,26.755)

# Read only the literal driver-input block from the prior script. No calls to
# its functions or schedules. Replicate the stated drivers in this ledger.
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$source = Get-Content -LiteralPath $modelPath -Raw
$match = [regex]::Match($source,'(?s)\$cases\s*=\s*\[ordered\](@\{.+?\r?\n\})(?=\r?\n\r?\n# Trade working)')
if (!$match.Success) { throw 'Published literal assumption block was not found.' }
$literal = $match.Groups[1].Value.Replace('[decimal]','').Replace('$null','0')
$tokens = $null
$errors = $null
$literalAst = [System.Management.Automation.Language.Parser]::ParseInput($literal,[ref]$tokens,[ref]$errors)
if ($errors.Count -gt 0 -or $literalAst.EndBlock.Statements.Count -ne 1) { throw 'Cannot read literal inputs.' }
$cases = $literalAst.EndBlock.Statements[0].PipelineElements[0].Expression.SafeGetValue()

function Sum-Decimal($Numbers) {
    $sum = [decimal]0
    foreach ($number in $Numbers) { $sum += [decimal]$number }
    return $sum
}
function Factor([decimal]$Discount, [int]$Years) {
    $multiplier = [decimal]1
    for ($j=1; $j -le $Years; $j++) { $multiplier *= 1+$Discount }
    return $multiplier
}
function Percent($Value) { return [decimal]$Value/100 }
function Dot($Values,$Rates) {
    $part = [decimal]0
    for ($j=0; $j -lt $Values.Count; $j++) { $part += [decimal]$Values[$j]*[decimal]$Rates[$j] }
    return $part
}
function Scale-Percent($Num,$Growth) { return [decimal]$Num*(1+(Percent $Growth)) }

if (([decimal]121/(Factor 0.10 2)) -ne 100) { throw 'Known check failed.' }
if ((Sum-Decimal $probabilities.Values) -ne 1) { throw 'Outcome weights do not sum to one.' }
if ($rate -ne [decimal]0.0934 -or $shares -ne [decimal]12.330489) { throw 'Constant reconciliation failed.' }

$ttm = @{}
foreach ($line in $fy25.Keys) { $ttm[$line] = [decimal]$fy25[$line]+[decimal]$h126[$line]-[decimal]$h125[$line] }
$ttm.Ebit = $ttm.Gross-$ttm.Sga
$ttm.Working = -(Sum-Decimal $flowsFy25)-(Sum-Decimal $flowsH126)+(Sum-Decimal $flowsH125)
$ttm.EbitFullExRefund = $ttm.Ebit-$refund
$ttm.EbitExPriorRefund = $ttm.Ebit-[decimal]7
$ttm.CfoAfterCapexExRefund = $ttm.Cfo-$ttm.Capex-$refund

$fy26Total = Sum-Decimal $fy26
$q4sales = @(for ($s=0; $s -lt 3; $s++) { $fy26[$s]-$h1sales[$s]-$q3sales[$s] })
$q4total = Sum-Decimal $q4sales
$q4Ebit = $pretaxMid-$h1Pretax-$calibrationInterest+$separation-$q3Ebit
$q4Da = $daGuidance-[decimal]$h126.Da-$q3Da
$q4Capex = $capexGuidance-[decimal]$h126.Capex-$q3Capex
$q4Gross = Dot $q4sales $q4GrossRates
$q4Direct = Dot $q4sales $q4DirectRates
$q4Overhead = $q4Gross-$q4Direct-$q4Ebit
$openingCashWc = (Sum-Decimal $flowsH125)-(Sum-Decimal $flows9m25) +
    $novShare*((Sum-Decimal $flows9m25)-(Sum-Decimal $flowsFy25))
$pastAugStock = Sum-Decimal $stockAug25
$pastNovStock = Sum-Decimal $stockNov25
$pastJanStock = Sum-Decimal $stockJan26
$openingStockWc = $pastNovStock-$pastAugStock+$novShare*($pastJanStock-$pastNovStock)
$openingDa = $q3Da+$q4Da*$daysBeforeNov/91
$openingCapex = $q3Capex+$q4Capex*$daysBeforeNov/91
$openingEbit = $q3Ebit+$novShare*$q4Ebit
$openingPpe = $ppeAug+$openingCapex-$openingDa
$uncorrectedCash = $cashAug+$openingEbit*(1-$tax)+$openingDa-$openingCapex-$openingCashWc-$stockBuybacks-2*$dividend-$separation
# R1 adjusts estimated pre-cutoff actual cash only, never owner cash flow.
$openingSbcAddback = ((Sum-Decimal $q3sales)+$novShare*$q4total)*$sbcShare
$openingInterestCash = $calibrationInterest*(91+$daysBeforeNov)/182*(1-$tax)
$correctedCash = $uncorrectedCash+$openingSbcAddback+$openingInterestCash
$augOperatingCapital = $bookEquity+$fundedDebt-($cashAug-$operatingCash0)-$restricted
$lev = $fundedDebt/$augOperatingCapital

function Components($Segment) {
    return @(($Segment[0]*[decimal]0.90),($Segment[0]*[decimal]0.10),($Segment[1]*[decimal]0.75),
        ($Segment[1]*[decimal]0.25),$Segment[2])
}
function Advance-Revenue($Prev,$Case,[int]$Index) {
    $storeQty = Scale-Percent (Scale-Percent $Prev[0] $Case.Stores[$Index]) $Case.Traffic[$Index]
    $onlineQty = Scale-Percent $Prev[1] $Case.Online[$Index]
    $newPartner = Scale-Percent $Prev[2] $Case.PartnerSites[$Index]
    $newFranchise = Scale-Percent $Prev[4] $Case.FranchiseSites[$Index]
    return @(
        (Scale-Percent $storeQty $Case.Ticket[$Index]),
        (Scale-Percent $onlineQty $Case.Ticket[$Index]),
        (Scale-Percent $newPartner $Case.PartnerPer[$Index]),
        (Scale-Percent $Prev[3] $Case.Packaged[$Index]),
        (Scale-Percent $newFranchise $Case.FranchisePer)
    )
}
function Earnings($Streams,$Case,[int]$Index) {
    $dtc = $Streams[0]+$Streams[1]
    $money = @($dtc,$Streams[2],$Streams[3],$Streams[4])
    $grossRates = @((Percent $Case.RetailGp[$Index]),(Percent $Case.PartnerGp),(Percent $Case.PackGp),(Percent $Case.FranchiseGp))
    $directRates = @((Percent $Case.RetailDirect[$Index]),(Percent $Case.PartnerDirect),(Percent $Case.PackDirect),(Percent $Case.FranchiseDirect))
    $sales = Sum-Decimal $money
    $gross = Dot $money $grossRates
    $direct = Dot $money $directRates
    $overhead = $sales*(Percent $Case.OH[$Index])
    return @{ Revenue=$sales; Gross=$gross; Direct=$direct; OH=$overhead; Ebit=$gross-$direct-$overhead }
}

function Run-Path($Case,[decimal]$Discount,[decimal]$CashBridge,[decimal]$StockMovement,[bool]$Held,[bool]$NoDebt) {
    $q4Components = Components $q4sales
    $fy26Streams = Components $fy26
    $full27 = Advance-Revenue $fy26Streams $Case 0
    $stub27 = @(for ($s=0; $s -lt 5; $s++) { $full27[$s]*(1-(1-$novShare)*$q4Components[$s]/$fy26Streams[$s]) })
    $revenueStreams = @(for ($s=0; $s -lt 5; $s++) { $stub27[$s]+(1-$novShare)*$q4Components[$s] })
    $previous = @{
        Cash=$operatingCash0; Nwc=(Sum-Decimal $stockAug26)+$StockMovement; PPE=$openingPpe
        Other=$other0; Debt=$fundedDebt; Revenue=$fy26Total
    }
    $previous.Equity = $previous.Cash+$previous.Nwc+$previous.PPE+$previous.Other+$rou0-$lease0-$previous.Debt
    $newDebtShare = $lev
    if ($NoDebt) { $newDebtShare = [decimal]0 }
    $pvOwners = [decimal]0
    $maxBalanceDiff = [decimal]0
    $rows = @(for ($p=1; $p -le 10; $p++) {
        $idx = $p-1
        $sales = Sum-Decimal $revenueStreams
        $income = Earnings $revenueStreams $Case $idx
        $capex = $sales*(Percent $Case.Capex[$idx])
        $da = $sales*(Percent $Case.DA[$idx])
        if ($p -eq 1) {
            $income = Earnings $stub27 $Case $idx
            $income.Gross += (1-$novShare)*$q4Gross
            $income.Direct += (1-$novShare)*$q4Direct
            $income.OH += (1-$novShare)*$q4Overhead
            $income.Ebit = $income.Gross-$income.Direct-$income.OH
            $fy27Sales = Sum-Decimal $full27
            $capex = $q4Capex*$daysAfterNov/91+$fy27Sales*(Percent $Case.Capex[0])*$elapsed27
            $da = $q4Da*$daysAfterNov/91+$fy27Sales*(Percent $Case.DA[0])*$elapsed27
        }
        $retail = $revenueStreams[0]+$revenueStreams[1]
        $commercial = $revenueStreams[2]+$revenueStreams[3]
        $ar = $retail*[decimal]0.014+$revenueStreams[2]*[decimal]0.19+
            $revenueStreams[3]*(Percent $Case.ArPack)+$revenueStreams[4]*[decimal]0.16
        $currentNwc = $sales*((Percent $Case.Stock[$idx])+[decimal]0.019-[decimal]0.037-[decimal]0.038-[decimal]0.035)+$ar
        if ($p -eq 5) { $fixed = @(($income.Ebit/$sales),($capex/$sales),($da/$sales),($currentNwc/$sales)) }
        if ($p -gt 5 -and $Held) {
            $income.Ebit = $fixed[0]*$sales
            $income.OH = $income.Gross-$income.Direct-$income.Ebit
            $capex = $fixed[1]*$sales
            $da = $fixed[2]*$sales
            $currentNwc = $fixed[3]*$sales
        }
        $operatingCash = $operatingCash0*$sales/$fy26Total
        $workingInvestment = $operatingCash+$currentNwc-$previous.Cash-$previous.Nwc
        $otherSpend = $sales*(Percent $Case.Other)
        $changeCapital = $workingInvestment+$capex-$da+$otherSpend
        $borrow = [Math]::Max(-$previous.Debt,$newDebtShare*$changeCapital)
        $newDebt = $previous.Debt+$borrow
        $interest = $previous.Debt*[decimal]0.065
        $cashTax = [Math]::Max([decimal]0,($income.Ebit-$interest)*$tax)
        $net = $income.Ebit-$interest-$cashTax
        $ownerCash = $net+$da-$capex-$workingInvestment-$otherSpend+$borrow
        $ppe = $previous.PPE+$capex-$da
        $other = $previous.Other+$otherSpend
        $rou = $rou0*$revenueStreams[0]/$fy26Streams[0]
        $lease = $rou+$lease0-$rou0
        $fromAssets = $operatingCash+$currentNwc+$ppe+$other+$rou-$lease-$newDebt
        $fromOwners = $previous.Equity+$net-$ownerCash
        $balanceDiff = [Math]::Abs($fromAssets-$fromOwners)
        $maxBalanceDiff = [Math]::Max($maxBalanceDiff,$balanceDiff)
        if ($balanceDiff -gt [decimal]0.00000000000001) { throw "Balance discrepancy in P$p." }
        if ([Math]::Abs(($retail+$commercial+$revenueStreams[4])-$sales) -gt [decimal]0.00000000000001) { throw "Revenue discrepancy in P$p." }
        $pvOwners += $ownerCash/(Factor $Discount $p)
        [pscustomobject]@{
            Period=$p; Revenue=$sales; DTC=$retail; Commercial=$commercial; Franchise=$revenueStreams[4]; Growth=$sales/$previous.Revenue-1
            Gross=$income.Gross; Direct=$income.Direct; OH=$income.OH; Ebit=$income.Ebit; Tax=$cashTax; NI=$net
            DA=$da; Capex=$capex; Nwc=$currentNwc; Working=$workingInvestment; OtherSpend=$otherSpend; Owner=$ownerCash
            Cash=$operatingCash; PPE=$ppe; Other=$other; ROU=$rou; Lease=$lease; Debt=$newDebt; Equity=$fromOwners
            Partner=$revenueStreams[2]; Packaged=$revenueStreams[3]; Store=$revenueStreams[0]
        }
        $previous = @{ Cash=$operatingCash; Nwc=$currentNwc; PPE=$ppe; Other=$other; Debt=$newDebt; Equity=$fromOwners; Revenue=$sales }
        if ($p -lt 10) { $revenueStreams = Advance-Revenue $revenueStreams $Case $p }
    })
    $terminalR = $Discount
    if ($Case.MoatReturn -gt 0) { $terminalR = [decimal]$Case.MoatReturn }
    $growth = [decimal]$Case.G
    $p10 = $rows[-1]
    $p11Ebit = $p10.Ebit*(1+$growth)
    $p11Nopat = $p11Ebit*(1-$tax)
    $p11Net = ($p11Ebit-$p10.Debt*[decimal]0.065)*(1-$tax)
    $terminalInvest = $growth*$p11Nopat/$terminalR
    if ([Math]::Abs($terminalInvest-($growth/$terminalR)*$p11Nopat) -gt [decimal]0.00000000000001) {
        throw 'Terminal reinvestment failed to reconcile.'
    }
    $impliedCapexRate = $p10.DA/$p10.Revenue+
        ($terminalInvest-$growth*($p10.Cash+$p10.Nwc)-$p10.OtherSpend*(1+$growth))/($p10.Revenue*(1+$growth))
    $p11Owner = $p11Net-$terminalInvest*(1-$newDebtShare)
    $terminalValue = $p11Owner/($Discount-$growth)
    $pvT = $terminalValue/(Factor $Discount 10)
    $equityPerShare = ($pvOwners+$pvT+$CashBridge-$operatingCash0)/$shares
    return @{
        Rows=$rows; R=$terminalR; TerminalInvest=$terminalInvest; TerminalNopat=$p11Nopat; TerminalValue=$terminalValue
        PVTerminal=$pvT; PVYears=$pvOwners; Raw=$equityPerShare; Value=[Math]::Max([decimal]0,$equityPerShare)
        LargestBalanceError=$maxBalanceDiff; ImpliedCapexRate=$impliedCapexRate
    }
}

# The original figures are transcribed solely for independent reproduction checks.
$publishedValue = @{A=48.15;B=49.78;C=11.91;D=14.84;E=0}
$publishedSens = @{
    A=@(56.12,42.10,48.15,49.85); B=@(58.95,42.98,49.78,47.15)
    C=@(13.09,10.95,11.91,8.39); D=@(17.61,12.69,14.84,5.48)
}
function Rounded([decimal]$Number) { return [decimal]::Round($Number,2) }
function Display($Values) {
    ($Values | ForEach-Object { if ($_ -is [decimal]) { '{0:F5}' -f $_ } else { $_ } }) -join ' | '
}
$reportPath = Join-Path (Split-Path $PSScriptRoot) '03-model.md'
$publishedLines = Get-Content -LiteralPath $reportPath -Encoding UTF8
$publishedRows = @{A=@();B=@();C=@();D=@()}
$activeSection = ''
foreach ($line in $publishedLines) {
    if ($line -match '^### ([A-D]) ') { $activeSection = $Matches[1] }
    if ($line -match '^### E ') { $activeSection = '' }
    if ($activeSection -and $line -match '^\|\s*\d+\s*\|') { $publishedRows[$activeSection] += $line }
}

function Scalar-FromCell([string]$Text) {
    [decimal]::Parse($Text.Trim().Replace([string][char]0x2212,'-'),[cultureinfo]::InvariantCulture)
}
function Assert-PublishedTable($Index,$Rows) {
    $lines = $publishedRows[$Index]
    if ($lines.Count -ne 20) { throw "Expected 20 rows for $Index, got $($lines.Count)." }
    for ($i=0; $i -lt 10; $i++) {
        $row = $Rows[$i]
        $publishedIncome = @(($lines[$i].Trim().Trim('|') -split '[|/]') | ForEach-Object { Scalar-FromCell $_ })
        $actualIncome = @($row.Period,$row.DTC,$row.Commercial,$row.Franchise,$row.Revenue,($row.Growth*100),
            $row.Gross,$row.Direct,$row.OH,$row.Ebit,($row.Ebit/$row.Revenue*100),$row.Tax,$row.NI,
            $row.DA,$row.Capex,$row.Working,$row.OtherSpend,$row.Owner)
        $publishedBalance = @(($lines[$i+10].Trim().Trim('|') -split '[|/]') | ForEach-Object { Scalar-FromCell $_ })
        $actualBalance = @($row.Period,$row.Cash,$row.Nwc,$row.PPE,$row.Other,$row.ROU,$row.Lease,$row.Equity)
        foreach ($test in @(@{Actual=$actualIncome;Expected=$publishedIncome},@{Actual=$actualBalance;Expected=$publishedBalance})) {
            if ($test.Actual.Count -ne $test.Expected.Count) { throw 'Published table shape changed.' }
            for ($col=0; $col -lt $test.Actual.Count; $col++) {
                if ((Rounded $test.Actual[$col]) -ne $test.Expected[$col]) {
                    throw "Published mismatch for $Index period $($row.Period) field $col, recomputed $($test.Actual[$col]), published $($test.Expected[$col])."
                }
            }
        }
    }
}

'TTM revenue / EBIT / Net / DA / Capex / SBC / WC / film / CFO / EBIT less prior and full tariff refunds / CFO less capex and full tariff principal'
Display @($ttm.Revenue,$ttm.Ebit,$ttm.Net,$ttm.Da,$ttm.Capex,$ttm.Sbc,$ttm.Working,$ttm.Film,$ttm.Cfo,
    $ttm.EbitExPriorRefund,$ttm.EbitFullExRefund,$ttm.CfoAfterCapexExRefund)
'Q4 sales, EBIT; original cash; SBC physical-cash adjustment; after-tax interest; corrected cash; cash and book timing movements'
Display @($q4total,$q4Ebit,$uncorrectedCash,$openingSbcAddback,$openingInterestCash,$correctedCash,$openingCashWc,$openingStockWc)
'Historical Aug/Nov/Jan NWC; opening original and corrected book NWC; funded debt share'
Display @($pastAugStock,$pastNovStock,$pastJanStock,((Sum-Decimal $stockAug26)+$openingCashWc),
    ((Sum-Decimal $stockAug26)+$openingStockWc),$lev)
'Historical FY / average operating capital / NOPAT / reported book ROIC %'
for ($i=0; $i -lt 3; $i++) {
    $capitalStart = [decimal]$annualEquity[$i]-[decimal]$annualCash[$i]+$operatingCash0
    $capitalEnd = [decimal]$annualEquity[$i+1]-[decimal]$annualCash[$i+1]+$operatingCash0
    $avgCapital = ($capitalStart+$capitalEnd)/2
    $nopat = [decimal]$annualOperatingIncome[$i]*(1-[decimal]$annualTax[$i]/[decimal]$annualPreTax[$i])
    Display @((2023+$i),$avgCapital,$nopat,($nopat/$avgCapital*100))
}

$weightedOriginal = [decimal]0
$weightedCash = [decimal]0
$weightedBoth = [decimal]0
foreach ($id in @('A','B','C','D')) {
    $case = $cases[$id]
    $old = Run-Path $case $rate $uncorrectedCash $openingCashWc $false $false
    Assert-PublishedTable $id $old.Rows
    $afterCash = Run-Path $case $rate $correctedCash $openingCashWc $false $false
    $new = Run-Path $case $rate $correctedCash $openingStockWc $false $false
    if ((Rounded $old.Value) -ne [decimal]$publishedValue[$id]) { throw "Published value did not reproduce for $id." }

    $modes = @(
        @{ Discount=$rate-[decimal]0.01; Frozen=$false; NoDebt=$false }
        @{ Discount=$rate+[decimal]0.01; Frozen=$false; NoDebt=$false }
        @{ Discount=$rate; Frozen=$false; NoDebt=$true }
        @{ Discount=$rate; Frozen=$true; NoDebt=$false }
    )
    $sens = @(for ($s=0; $s -lt $modes.Count; $s++) {
        $mode = $modes[$s]
        $prevSens = Run-Path $case $mode.Discount $uncorrectedCash $openingCashWc $mode.Frozen $mode.NoDebt
        if ((Rounded $prevSens.Value) -ne [decimal]$publishedSens[$id][$s]) { throw "Sensitivity did not reproduce for $id mode $s." }
        (Run-Path $case $mode.Discount $correctedCash $openingStockWc $mode.Frozen $mode.NoDebt).Value
    })
    $weight = $probabilities[$id]
    $weightedOriginal += $weight*$old.Value
    $weightedCash += $weight*$afterCash.Value
    $weightedBoth += $weight*$new.Value
    $p1 = $new.Rows[0]
    $p9 = $new.Rows[8]
    $p10 = $new.Rows[9]
    $marginalEbit = ($p10.Ebit-$p9.Ebit)/($p10.Revenue-$p9.Revenue)
    $contribution1 = $p1.DTC*((Percent $case.RetailGp[0])-(Percent $case.RetailDirect[0]))
    $contribution10 = $p10.DTC*((Percent $case.RetailGp[9])-(Percent $case.RetailDirect[9]))

    'ID | original | R1 only | cumulative | corrected sensitivities minus/plus/no debt/pre-fade'
    Display (@($id,$old.Value,$afterCash.Value,$new.Value)+$sens)
    'ID | P1 revenue | EBIT | owner cash old/new | PV years | TV | PV TV | terminal NOPAT | net invest | P10 growth % | P9-P10 incremental EBIT per USD'
    Display @($id,$p1.Revenue,$p1.Ebit,$old.Rows[0].Owner,$p1.Owner,$new.PVYears,$new.TerminalValue,$new.PVTerminal,
        $new.TerminalNopat,$new.TerminalInvest,($p10.Growth*100),$marginalEbit)
    'ID | balance sheet maximum error | DTC contribution proxy P1/P10 | P10 capex % / implied P11 capex %'
    Display @($id,$new.LargestBalanceError,$contribution1,$contribution10,($p10.Capex/$p10.Revenue*100),($new.ImpliedCapexRate*100))
    'P | sales | net income | owner cash | noncash WC | PP&E | ROU | lease | equity'
    foreach ($row in $new.Rows) {
        Display @($row.Period,$row.Revenue,$row.NI,$row.Owner,$row.Nwc,$row.PPE,$row.ROU,$row.Lease,$row.Equity)
    }
}

$estate = [decimal]3+[decimal]55*[decimal]0.45+[decimal]12*[decimal]0.65+[decimal]55*[decimal]0.22+[decimal]12
$draw = [decimal]36*[decimal]0.60+[decimal]2*[decimal]0.90-[decimal]0.5-[decimal]4-[decimal]1.9
$claim = $draw+[decimal]11+[decimal]18+[decimal]22
$estateResidual = $estate-$claim
$eRaw = $estateResidual/(Factor $rate 3)/$shares
$eNoDebt = (($estateResidual+$draw)/(Factor $rate 3)-$draw/(Factor $rate 2))/$shares
$eValue = [Math]::Max([decimal]0,$eRaw)
if ($eValue -ne 0) { throw 'Unexpected distress recovery.' }
'E estate | claims | residual | unfloored | minus | plus | no debt | floor'
Display @($estate,$claim,$estateResidual,$eRaw,($estateResidual/(Factor ($rate-[decimal]0.01) 3)/$shares),
    ($estateResidual/(Factor ($rate+[decimal]0.01) 3)/$shares),$eNoDebt,$eValue)
'Weighted original | R1 only | corrected | R1 signed effect | R2 signed effect'
Display @($weightedOriginal,$weightedCash,$weightedBoth,($weightedCash-$weightedOriginal),($weightedBoth-$weightedCash))

