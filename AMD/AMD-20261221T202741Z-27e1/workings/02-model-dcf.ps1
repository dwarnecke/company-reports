param([switch]$SkipFiles)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$Rate = [double]($Treasury + $Premium)
$Liquidity = [double]($SepLiquid + $SepToDateOperatingFcf - $SepToDateEmployeeWithholdingNet - $OctoberEquity - $AnthropicClosing - $TaalasClosingCash)
$MinimumCash = $OperatingCashFloor + $RestrictedCashReserve
$UnrestrictedEquity = $MarketableEquity - $RestrictedMarketable
$Excess = [double]($Liquidity - $MinimumCash + $UnrestrictedEquity * $MarketableReleaseFactor - $TaalasExpectedContingentCash)
$LatestInvestedCapital = $BookEquity + $BookDebt + $WarrantBook - ($SepLiquid - $MinimumCash) - $UnrestrictedEquity
$Leverage = [double]($BookDebt / $LatestInvestedCapital)
$OpeningNonCashWorking = $OpeningWorking.AR + $OpeningWorking.Inventory + $OpeningWorking.Prepaid - $OpeningWorking.AP - $OpeningWorking.Accrued
$OpeningNetAssets = $OpeningNonCashWorking + $MinimumCash + $OpeningDepreciablePpe + $OpeningIntangibles + $OpeningGoodwill + $OpeningOtherStrategic + $OpeningLeaseNet + $OpeningOtherOperating
$LastPeriod = 10

function Get-Curve($Points, [int]$Period) {
    if ($Period -le 5) { return $Points[0] + ($Points[1] - $Points[0]) * ($Period-1) / 4 }
    return $Points[1] + ($Points[2] - $Points[1]) * ($Period-5) / 5
}

function Get-Interest([double]$OpeningDebt, [int]$Period) {
    $year = 2026 + $Period
    $coupons = 0d
    foreach ($note in $CouponByMaturity) {
        $coupon = if ($note[0] -lt $year) { $RefinanceCoupon } else { $note[2] }
        $coupons += $note[1] * $coupon
    }
    $retainedPrincipal = [math]::Min($OpeningDebt,$Principal)
    $incrementalDebt = [math]::Max(0,$OpeningDebt-$Principal)
    return $retainedPrincipal * $coupons / $Principal + $incrementalDebt * $RefinanceCoupon
}

function Get-Revenue($Case, [int]$Period) {
    $i = $Period - 1
    $cpuPrice = Get-Curve $Case.CpuPrice $Period
    $aiPrice = Get-Curve $Case.AiPrice $Period
    $clientShare = Get-Curve $Case.ClientShare $Period
    $network = Get-Curve $Case.Network $Period
    $cycle = $Period -eq $Case.Cycle
    $taiwan = $Case.ID -eq 'F' -and $Period -in @(3,4,5,6)
    $consumerShock = if ($cycle) { .75d } elseif ($taiwan) { @(.74d,.69d,.84d,.93d)[$Period-3] } else { 1d }
    $adaptiveShock = if ($cycle) { .65d } elseif ($taiwan) { @(.84d,.77d,.92d,.97d)[$Period-3] } else { 1d }
    if ($cycle) { $cpuPrice *= .97d; $aiPrice *= .97d }
    $cpu = $Case.Cpu[$i] * $cpuPrice
    $ai = $Case.Ai[$i] * $aiPrice
    $net = ($cpu + $ai) * $network
    $client = $PCMarketUnits[$i] * $clientShare * $PCNetPrice[$i] * $consumerShock
    $gaming = ($ConsoleUnits[$i] * $ConsoleNetPrice[$i] * $Case.ConsoleTake + $GraphicsUnits[$i] * $GraphicsNetPrice[$i]) * $consumerShock
    $embedded = ($EmbeddedLegacy * [math]::Pow($EmbeddedRetention,$Period) + $EmbeddedCohorts[$i] * $Case.AdaptiveTake) * $adaptiveShock
    if ($Period -eq 1) {
        $stub = $SpotDaysFY26 / $QuarterLength
        $outgoing = $FY27Q4Fraction * $stub
        $cpu = $cpu * (1-$outgoing) + $Q4FY26.Cpu * $stub
        $ai = $ai * (1-$outgoing) + $Q4FY26.Ai * $stub
        $net = $net * (1-$outgoing) + $Q4FY26.Net * $stub
        $client = $client * (1-$outgoing) + $Q4FY26.Client * $stub
        $gaming = $gaming * (1-$outgoing) + $Q4FY26.Gaming * $stub
        $embedded = $embedded * (1-$outgoing) + $Q4FY26.Embedded * $stub
    }
    return [ordered]@{
        Cpu=$cpu; Ai=$ai; Network=$net; Client=$client; Gaming=$gaming; Embedded=$embedded
        CpuPrice=$cpuPrice; AiPrice=$aiPrice; CpuUnits=$Case.Cpu[$i]; AiUnits=$Case.Ai[$i]
        ClientShare=$clientShare; Cycle=$cycle; Taiwan=$taiwan
    }
}

function Get-Forecast($Case, [double]$Discount, [double]$BorrowShare, [switch]$HoldPeak, $Peak) {
    $priorWc = $OpeningNonCashWorking + $MinimumCash
    $ppe = $OpeningDepreciablePpe
    $intangible = $OpeningIntangibles
    $strategic = $OpeningOtherStrategic
    $creditBalance = $OpeningTaxAssets
    $bookDebt = $Principal
    $equity = $OpeningNetAssets - $bookDebt
    $priorRevenue = $Q4PriorNineMonths + ($Q4FY26.Values | Measure-Object -Sum).Sum
    $owners = $BaseShares
    $pv = 0d
    $records = [Collections.Generic.List[object]]::new()

    for ($period = 1; $period -le $LastPeriod; $period++) {
        $i = $period-1
        $mix = Get-Revenue $Case $period
        $dc = $mix.Cpu + $mix.Ai + $mix.Network
        $cg = $mix.Client + $mix.Gaming
        $rev = $dc + $cg + $mix.Embedded
        $discountPrice = if ($mix.Cycle) { .042d } elseif ($mix.Taiwan) { @(.085d,.110d,.045d,.020d)[$period-3] } else { 0d }
        $cpuGross = (Get-Curve $Case.CpuGross $period) - $discountPrice
        $aiGross = (Get-Curve $Case.AiGross $period) - $discountPrice
        $netGross = .54d - $discountPrice
        $clientGross = .445d - $discountPrice
        $gamingGross = .305d - $discountPrice
        $embedGross = .643d - $discountPrice
        $dcCosts = $mix.Cpu*(1-$cpuGross) + $mix.Ai*(1-$aiGross) + $mix.Network*(1-$netGross)
        $cgCosts = $mix.Client*(1-$clientGross) + $mix.Gaming*(1-$gamingGross)
        $embeddedCosts = $mix.Embedded*(1-$embedGross)
        $cogs = $dcCosts + $cgCosts + $embeddedCosts
        $rd = $rev * (Get-Curve $Case.ResearchRatio $period)
        $sales = $rev * (Get-Curve $Case.SalesRatio $period)
        $sbc = $rev * (Get-Curve $Case.SbcRatio $period)
        $capacityLoss = [double]$Case.CapacityLoss[$i]
        $leaseNet = $OpeningLeaseNet
        $capex = $rev * (Get-Curve $Case.CapexRatio $period)
        if ($mix.Taiwan -and $period -le 4) { $capex += 1.10d }
        $organicDa = $ppe * .245d + $capex * .095d
        $amort = [math]::Min([double]$intangible,[double]$IntangibleRunoff[$i])
        $da = $organicDa + $amort
        $ebit = $rev - $cogs - $rd - $sales - $sbc - $capacityLoss - $amort
        $weight = $dc*1.18d + $cg*.74d + $mix.Embedded*.95d
        $allocatedDcExpense = ($rd+$sales)*$dc*1.18d/$weight
        $allocatedCgExpense = ($rd+$sales)*$cg*.74d/$weight
        $allocatedEmbeddedExpense = $rd+$sales-$allocatedDcExpense-$allocatedCgExpense
        $profile = $Case.WorkingProfile
        $cycleAr = if ($mix.Cycle -or $mix.Taiwan) { 7 } else { 0 }
        $cycleInventory = if ($mix.Cycle -or $mix.Taiwan) { 15 } else { 0 }
        $ar = $rev * ($profile[0]+$cycleAr)/365d
        $inventory = $cogs * ($profile[1]+$cycleInventory)/365d
        $payables = $cogs * $profile[2]/365d
        $prepay = $rev * $profile[3]
        $accrued = $rev * $profile[4]
        $operatingCash = [math]::Max([double]$MinimumCash,$rev*.035d)
        $wc = $operatingCash + $ar + $inventory + $prepay - $payables - $accrued

        if ($HoldPeak -and $period -ge $Peak.Period) {
            $ebit = $rev * $Peak.Margin
            $capex = $rev * $Peak.Capex / $Peak.Revenue
            $da = $rev * $Peak.DA / $Peak.Revenue
            $amort = [math]::Min($da,[math]::Min([double]$intangible,$rev*$Peak.AcquiredAmort/$Peak.Revenue))
            $organicDa = $da-$amort
            $ar = $rev*$Peak.AR/$Peak.Revenue
            $inventory = $rev*$Peak.Inventory/$Peak.Revenue
            $payables = $rev*$Peak.AP/$Peak.Revenue
            $prepay = $rev*$Peak.Prepaid/$Peak.Revenue
            $accrued = $rev*$Peak.Accrued/$Peak.Revenue
            $operatingCash = $rev*$Peak.OperatingCash/$Peak.Revenue
            $wc = $operatingCash+$ar+$inventory+$prepay-$payables-$accrued
        }
        $changeWc = $wc - $priorWc
        $otherInvestment = [double]$Case.NewStrategic[$i]
        $netInvestment = $capex - $da + $changeWc + $otherInvestment
        $interest = Get-Interest $bookDebt $period
        $taxable = [math]::Max(0d,$ebit-$interest+.80d*$amort)
        $taxBeforeCredits = $taxable * $TaxRate[$i]
        $taxUsed = [math]::Min([double]$creditBalance,[math]::Min([double]$CreditUse[$i],$taxBeforeCredits))
        $tax = $taxBeforeCredits - $taxUsed
        $creditBalance -= $taxUsed
        $income = $ebit - $interest - $tax
        $borrow = [math]::Max(-$bookDebt,$BorrowShare*$netInvestment)
        $ocf = $income - $netInvestment + $borrow
        $owners += $Case.Warrant*$WarrantTiming[$i]
        if ($period -eq 2) { $owners += $ClosingTaalasFutureShares }
        $ownership = $BaseShares/$owners
        $cashToCurrent = $ocf*$ownership
        $present = $cashToCurrent/[math]::Pow(1+$Discount,$period)
        $pv += $present
        $equity += $income-$ocf
        $bookDebt += $borrow
        $ppe += $capex-$organicDa
        $intangible -= $amort
        $strategic += $otherInvestment
        $capital = $wc+$ppe+$intangible+$OpeningGoodwill+$strategic+$leaseNet+$OpeningOtherOperating
        $balanceError = $capital-$bookDebt-$equity
        if ([math]::Abs($balanceError) -gt 0.0000001) { throw "Operating balance sheet failed for $($Case.ID) period $period with residual $balanceError" }
        $records.Add([pscustomobject][ordered]@{
            ID=$Case.ID; Period=$period; Revenue=$rev; Growth=$rev/$priorRevenue-1; DC=$dc; CPU=$mix.Cpu; AI=$mix.Ai; Network=$mix.Network
            Client=$mix.Client; Gaming=$mix.Gaming; ClientGaming=$cg; Embedded=$mix.Embedded
            CpuUnits=$mix.CpuUnits; CpuPrice=$mix.CpuPrice; AiUnits=$mix.AiUnits; AiPrice=$mix.AiPrice; ClientShare=$mix.ClientShare
            DcCOGS=$dcCosts; CgCOGS=$cgCosts; EmbeddedCOGS=$embeddedCosts; COGS=$cogs; Research=$rd; Sales=$sales; SBC=$sbc
            DcSegmentEbit=$dc-$dcCosts-$allocatedDcExpense-$capacityLoss; CgSegmentEbit=$cg-$cgCosts-$allocatedCgExpense
            EmbeddedSegmentEbit=$mix.Embedded-$embeddedCosts-$allocatedEmbeddedExpense
            CapacityLoss=$capacityLoss; AcquiredAmort=$amort; OtherAmort=$organicDa; EBIT=$ebit; Margin=$ebit/$rev
            Interest=$interest; Tax=$tax; CreditUsed=$taxUsed; Income=$income; DA=$da; Capex=$capex
            DeltaWC=$changeWc; NetWorking=$wc; AR=$ar; Inventory=$inventory; Prepaid=$prepay; AP=$payables; Accrued=$accrued; OperatingCash=$operatingCash
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; Borrow=$borrow; OwnerCF=$ocf; ShareClaim=$ownership; Present=$present
            PPE=$ppe; Intangibles=$intangible; Goodwill=$OpeningGoodwill; Strategic=$strategic; LeaseNet=$leaseNet; OtherNetOperating=$OpeningOtherOperating
            Capital=$capital; Debt=$bookDebt; OperatingEquity=$equity; BalanceError=$balanceError
        })
        $priorWc = $wc
        $priorRevenue = $rev
    }

    $last = $records[$records.Count-1]
    $terminalRev = $last.Revenue*(1+$LongGrowth)
    $terminalEbit = $terminalRev*$last.Margin
    $terminalTaxRate = $TaxRate[-1]
    $terminalNopat = $terminalEbit*(1-$terminalTaxRate)
    $terminalInterest = Get-Interest $last.Debt ($LastPeriod+1)
    $terminalIncome = ($terminalEbit-$terminalInterest)*(1-$terminalTaxRate)
    $newReturn = $Discount # No modeled end-of-horizon moat carries the consolidated return.
    $terminalNetInvestment = ($LongGrowth/$newReturn)*$terminalNopat
    $terminalBorrow = $BorrowShare*$terminalNetInvestment
    $terminalOcf = $terminalIncome-$terminalNetInvestment+$terminalBorrow
    $terminalValue = $terminalOcf/($Discount-$LongGrowth)
    $terminalPresent = $terminalValue*$last.ShareClaim/[math]::Pow(1+$Discount,$LastPeriod)
    $terminalOrdinaryInvestment = ($last.Capex-$last.DA)*(1+$LongGrowth)+$last.NetWorking*$LongGrowth

    return [pscustomobject]@{
        Records=$records; PvPeriods=$pv; PvTerminal=$terminalPresent; TerminalRev=$terminalRev; TerminalEbit=$terminalEbit
        TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalIncome=$terminalIncome; TerminalNet=$terminalNetInvestment
        TerminalBorrow=$terminalBorrow; TerminalOcf=$terminalOcf; TerminalValue=$terminalValue; TerminalOrdinaryInvestment=$terminalOrdinaryInvestment
        R=$newReturn; ReinvestShare=$LongGrowth/$newReturn; Equity=$pv+$terminalPresent+$Excess; Value=($pv+$terminalPresent+$Excess)/$BaseShares
    }
}

function Get-Recovery([double]$Discount) {
    $assets = $Recovery.Cash+$Recovery.AR*$Recovery.ArSale+$Recovery.Inventory*$Recovery.InventorySale+$Recovery.Property*$Recovery.PpeSale+$Recovery.IPAndGoingConcernSale+$Recovery.RestrictedInvestmentRecovery
    $claims = $Recovery.PriorityAndCosts+$Recovery.Notes+$Recovery.NewDrawnCredit+$Recovery.SupplierAndEmployeeClaims+$Recovery.NetLeaseCapacityGuaranteeClaims+$Recovery.OtherClaims
    $raw = $assets-$claims
    [pscustomobject]@{ Assets=$assets; Claims=$claims; BeforeFloor=$raw; Equity=[math]::Max(0,$raw); RawPerShare=$raw/[math]::Pow(1+$Discount,$Recovery.Period)/$BaseShares; Value=[math]::Max(0,$raw)/[math]::Pow(1+$Discount,$Recovery.Period)/$BaseShares }
}

$testProbability = ($ScenarioInputs | ForEach-Object {[decimal]$_.P} | Measure-Object -Sum).Sum + $Recovery.P
if ([math]::Abs($testProbability-1) -gt .00000001d) { throw 'Outcome weights must sum to 1.' }
if ($Rate-.01d -le $LongGrowth) { throw 'Discount sensitivity is below terminal growth.' }
$valuationRows = [Collections.Generic.List[object]]::new()
$sensitivityRows = [Collections.Generic.List[object]]::new()
$terminalRows = [Collections.Generic.List[object]]::new()
$allAnnual = [Collections.Generic.List[object]]::new()
$segmentAnnual = [Collections.Generic.List[object]]::new()
$markdown = [Collections.Generic.List[string]]::new()
foreach ($case in $ScenarioInputs) {
    $base = Get-Forecast $case $Rate $Leverage
    $peak = $base.Records | Sort-Object -Property @{ Expression='Margin';Descending=$true },'Period' | Select-Object -First 1
    $minus = Get-Forecast $case ($Rate-.01d) $Leverage
    $plus = Get-Forecast $case ($Rate+.01d) $Leverage
    $noBorrow = Get-Forecast $case $Rate 0d
    $hold = Get-Forecast $case $Rate $Leverage -HoldPeak -Peak $peak
    $p5 = $base.Records[4]
    $p10 = $base.Records[9]
    if ([math]::Abs($p5.Revenue/$case.Research[0]-1) -gt .25d -or [math]::Abs($p10.Revenue/$case.Research[1]-1) -gt .25d) { throw "Size tolerance failed for $($case.ID) with P5 $($p5.Revenue), P10 $($p10.Revenue)." }
    if ([math]::Abs($p10.Growth-$LongGrowth) -gt .026d) { throw "Growth has not converged in $($case.ID): $($p10.Growth)." }
    $valuationRows.Add([pscustomobject]@{ ID=$case.ID; Name=$case.Name; Probability=$case.P; Value=$base.Value; Revenue5=$p5.Revenue; Revenue10=$p10.Revenue; Growth10=$p10.Growth; Margin10=$p10.Margin; Peak=$peak.Period; PeakMargin=$peak.Margin })
    $sensitivityRows.Add([pscustomobject]@{ ID=$case.ID; Minus100=$minus.Value; Plus100=$plus.Value; NoBorrow=$noBorrow.Value; Peak=$hold.Value })
    $terminalRows.Add([pscustomobject]@{ ID=$case.ID; Revenue=$base.TerminalRev; EBIT=$base.TerminalEbit; NOPAT=$base.TerminalNopat; Interest=$base.TerminalInterest; Income=$base.TerminalIncome; NetInvestment=$base.TerminalNet; Borrow=$base.TerminalBorrow; OCF=$base.TerminalOcf; TerminalValue=$base.TerminalValue; ExplicitPV=$base.PvPeriods; TerminalPV=$base.PvTerminal; OrdinaryInvestment=$base.TerminalOrdinaryInvestment; ReinvestShare=$base.ReinvestShare; R=$base.R; Stake=$p10.ShareClaim; Equity=$base.Equity })
    foreach ($row in $base.Records) {
        $allAnnual.Add($row)
        $operatingRevenue = @($row.DC,$row.ClientGaming,$row.Embedded)
        $segmentCogs = @($row.DcCOGS,$row.CgCOGS,$row.EmbeddedCOGS)
        $segmentEbit = @($row.DcSegmentEbit,$row.CgSegmentEbit,$row.EmbeddedSegmentEbit)
        $labels = @('Data Center','Client and Gaming','Embedded')
        # AMD discloses no segment balance sheets. Allocate model capital by the supported physical driver.
        $receivableWeights = @(($row.DC*1.10d),($row.ClientGaming*.84d),($row.Embedded*.95d))
        $inventoryWeights = @(($row.DcCOGS*1.08d),($row.CgCOGS*.88d),($row.EmbeddedCOGS*1.20d))
        $capexWeights = @(($row.DC*1.35d),($row.ClientGaming*.65d),($row.Embedded*.95d))
        $arTotal = ($receivableWeights | Measure-Object -Sum).Sum
        $inventoryTotal = ($inventoryWeights | Measure-Object -Sum).Sum
        $capexTotal = ($capexWeights | Measure-Object -Sum).Sum
        $sumNetWorking = 0d
        for ($index=0;$index -lt $labels.Count;$index++) {
            $ar = $row.AR*$receivableWeights[$index]/$arTotal
            $inventory = $row.Inventory*$inventoryWeights[$index]/$inventoryTotal
            $payables = $row.AP*$segmentCogs[$index]/$row.COGS
            $prepay = $row.Prepaid*$capexWeights[$index]/$capexTotal
            $accrued = $row.Accrued*$operatingRevenue[$index]/$row.Revenue
            $cash = $row.OperatingCash*$operatingRevenue[$index]/$row.Revenue
            $netWorking = $cash+$ar+$inventory+$prepay-$payables-$accrued
            $sumNetWorking += $netWorking
            $segmentAnnual.Add([pscustomobject][ordered]@{
                ID=$case.ID; Period=$row.Period; Segment=$labels[$index]; Revenue=$operatingRevenue[$index]; COGS=$segmentCogs[$index]
                EBIT=$segmentEbit[$index]; AR=$ar; Inventory=$inventory; Prepaid=$prepay; AP=$payables; Accrued=$accrued; OperatingCash=$cash
                NetWorking=$netWorking; Capex=$row.Capex*$capexWeights[$index]/$capexTotal
                DA=$row.OtherAmort*$capexWeights[$index]/$capexTotal; NetPPE=$row.PPE*$capexWeights[$index]/$capexTotal
            })
        }
        if ([math]::Abs($sumNetWorking-$row.NetWorking) -gt .0000001d) { throw 'Segment working capital does not consolidate.' }
        if ([math]::Abs(($segmentEbit | Measure-Object -Sum).Sum-$row.SBC-$row.AcquiredAmort-$row.EBIT) -gt .0000001d) { throw 'Segment EBIT does not consolidate.' }
    }
    $markdown.Add("### $($case.ID) $($case.Name)")
    $markdown.Add('')
    $markdown.Add('| P | CPU | AI | Net | Client | Game | Emb | Rev | COGS | R&D | SG&A | SBC | Supp./A | EBIT | % |')
    $markdown.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($a in $base.Records) { $markdown.Add(('| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1}/{13:N1} | {14:N1} | {15:P1} |' -f $a.Period,$a.CPU,$a.AI,$a.Network,$a.Client,$a.Gaming,$a.Embedded,$a.Revenue,$a.COGS,$a.Research,$a.Sales,$a.SBC,$a.CapacityLoss,$a.AcquiredAmort,$a.EBIT,$a.Margin)) }
    $markdown.Add('')
    $markdown.Add('| P | Int. | Tax | NI | Capex | D&A | dWC | Oth. inv. | Net inv. | Borrow | Owner CF | WC | PPE | Intang. | IC | Debt | Op. eq. |')
    $markdown.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($a in $base.Records) { $markdown.Add(('| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} |' -f $a.Period,$a.Interest,$a.Tax,$a.Income,$a.Capex,$a.DA,$a.DeltaWC,$a.OtherInvestment,$a.NetInvestment,$a.Borrow,$a.OwnerCF,$a.NetWorking,$a.PPE,$a.Intangibles,$a.Capital,$a.Debt,$a.OperatingEquity)) }
    $markdown.Add('')
}
$default = Get-Recovery $Rate
$valuationRows.Add([pscustomobject]@{ ID='G'; Name='Creditor Restructuring'; Probability=$Recovery.P; Value=$default.Value })
$sensitivityRows.Add([pscustomobject]@{ ID='G'; Minus100=(Get-Recovery ($Rate-.01d)).Value; Plus100=(Get-Recovery ($Rate+.01d)).Value; NoBorrow=$default.Value; Peak=$default.Value })
$weighted = ($valuationRows | ForEach-Object {$_.Value*$_.Probability} | Measure-Object -Sum).Sum

if (-not $SkipFiles) {
    $allAnnual | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-annual.csv')
    $segmentAnnual | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-segments.csv')
    $terminalRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-terminal.csv')
    $sensitivityRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
    $valuationRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-outcomes.csv')
    $markdown | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.md')
}
'Rate {0:P4}; excess assets {1:N4}; opening liquidity {2:N4}; L {3:P4}; latest IC {4:N4}; opening WC {5:N4}; opening IC {6:N4}' -f $Rate,$Excess,$Liquidity,$Leverage,$LatestInvestedCapital,($OpeningNonCashWorking+$MinimumCash),$OpeningNetAssets
$valuationRows | Format-Table | Out-String -Width 200
$terminalRows | Format-Table | Out-String -Width 300
$sensitivityRows | Format-Table | Out-String -Width 150
$default | Format-List | Out-String
'Weighted value {0:N4}' -f $weighted
