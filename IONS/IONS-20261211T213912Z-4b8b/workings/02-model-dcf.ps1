param(
    [hashtable]$Overrides = @{},
    [switch]$Export,
    [switch]$SummaryOnly,
    [switch]$Sweep,
    [switch]$Details
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
foreach ($key in $Overrides.Keys) {
    if (-not $assumptions.Contains($key)) { throw "Unknown input $key" }
    $assumptions[$key] = [decimal]$Overrides[$key]
}

function Get-Min([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function Get-Max([decimal]$a, [decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function Get-Abs([decimal]$a) { if ($a -lt 0d) { return -$a }; return $a }
function Copy-Inputs([System.Collections.IDictionary]$InputValues) {
    $copy = [ordered]@{}
    foreach ($key in $InputValues.Keys) { $copy[$key] = $InputValues[$key] }
    return $copy
}
function Get-Discount([decimal]$Rate, [int]$Periods) {
    $accumulation = 1d
    for ($i = 0; $i -lt $Periods; $i++) { $accumulation *= 1d + $Rate }
    return 1d / $accumulation
}

if ([decimal]::Round(121d * (Get-Discount .10d 2), 12) -ne 100d) { throw 'PV self-check failed.' }
$rate = $treasury + $erp
$debtShare = $bookDebt / ($bookDebt + $bookCommon)
$shareCount = $basicShares + $employeeAndOtherShares
$quarterStart = [datetime]'2026-09-30'
$quarterEnd = [datetime]'2026-12-31'
$elapsedDays = [decimal]($valuationDate - $quarterStart).Days
$quarterDays = [decimal]($quarterEnd - $quarterStart).Days
$remainingStub = ($quarterDays - $elapsedDays) / $quarterDays
$preCutoffHibCash = 30d
$royaltySaleRemaining = $openingRoyaltyCapRemaining - .25d * $q4.Spin * (1d - $remainingStub)
$q4Revenue = 0d
foreach ($line in @('Lipid','Dawn','Zan','Angel','Spin','Wain','Hib','Neuro','OtherRoyalty','Supply','License','Reimburse')) { $q4Revenue += $q4[$line] }
$q4Licensed = Copy-Inputs $q4
$q4Licensed.License -= $q4HibMilestone
$q4Licensed.Sold = .25d * $q4.Spin

function New-Fiscal([string]$Id, [int]$i, [System.Collections.IDictionary]$m) {
    $case = $cases[$Id]
    $lipPrice = [decimal]$lipidUSPrice[$i]
    if ($Id -eq 'C') { $lipPrice = [decimal](@(27,25,23,22,21,21,20.5,20,20,20)[$i]) }
    $usLipPatients = [decimal]$case.Lipid[$i] * $m.LipidVolume
    $exLipPatients = [decimal]$case.Ex[$i] * $m.LipidVolume
    $dawnCount = [decimal]$dawnPatients[$i] * $case.Dawn * $m.HaeVolume
    $ownedLipid = ($usLipPatients * $lipPrice + $exLipPatients * [decimal]$lipidExPrice[$i]) * $m.LipidNet
    $haePriceWeight = Get-Min ([decimal]$i / 5d) 1d
    $haePriceFactor = 1d + ($m.HaeNet - 1d) * $haePriceWeight
    $ownedDawn = $dawnCount * [decimal]$dawnPrice[$i] * $haePriceFactor
    $ownedZan = [decimal]$zanPatients[$i] * [decimal]$zanPrice[$i]
    $ownedAngel = 0d
    $paidAngel = 0d
    $exAngelSales = 0d
    if ($Id -eq 'D') {
        $paidAngel = [decimal]$angelPatients[$i] * $m.AngelmanVolume
        $ownedAngel = $paidAngel * 250d
        $exAngelSales = [decimal]$angelExPatients[$i] * $m.AngelmanVolume * 120d
    }
    $spinSales = [decimal]$spinPartner[$i] * $m.SpanSpinraza
    if ($Id -eq 'E') { $spinSales = [decimal]$spinEarly[$i] * $m.SpanSpinraza }
    $spin = $spinSales * 0.13d
    $spinSaleShare = 0.45d
    if ($i -eq 0) { $spinSaleShare = 0.25d }
    $wain = [decimal]$wainPartner[$i] * 0.17d
    $hib = [decimal]$hibCourses[$i] * 25d * 0.11d
    $neuro = [decimal]($alzPatients[$i]) * 20d * $m.AlzheimerRate
    if ($Id -ne 'G') { $neuro = 0d }
    $exDawnRoy = [decimal]$dawnExPatients[$i] * $m.HaeVolume * 180d * .20d * $haePriceFactor
    $exZanRoy = [decimal]$zanExPatients[$i] * 160d * .22d
    $otherRoy = [decimal]$otherPartner[$i] * .10d * $case.Other * $m.ReplacementRoyalties + $exDawnRoy + $exZanRoy
    $license = ([decimal]$services[$i] + [decimal]$licenses[$i] * $m.MilestoneFlow) * $case.Other
    if ($Id -eq 'G' -and $i -eq 0) { $license += 25d }
    $reimburse = [decimal]$publicPassThrough[$i]
    $cost = ((($usLipPatients + $exLipPatients) * 2.65d + $dawnCount * 24d + [decimal]$zanPatients[$i] * 35d + $paidAngel * 30d + $exAngelSales * .15d) * $m.Manufacturing) + .40d * [decimal]$supply[$i] + $spinSales * .0175d + ($wain + $hib + $neuro + $otherRoy) * .025d
    $owned = $ownedLipid + $ownedDawn + $ownedZan + $ownedAngel
    $lateYearWeight = Get-Min (Get-Max (([decimal]$i - 3d) / 5d) 0d) 1d
    $rd = [decimal]$case.Rd[$i] * (1d + ($m.RAndD - 1d) * $lateYearWeight) + .039d * $owned + $reimburse
    $sga = [decimal]$case.Sga[$i] * (1d + ($m.CommercialFloor - 1d) * $lateYearWeight) + .095d * $owned
    $award = [decimal]$sbc[$i]
    if ($Id -eq 'C' -or $Id -eq 'E') { $award -= $lateYearWeight * 24d }
    return [ordered]@{
        Lipid=$ownedLipid; Dawn=$ownedDawn; Zan=$ownedZan; Angel=($ownedAngel + $exAngelSales)
        Spin=$spin; Wain=$wain; Hib=$hib; Neuro=$neuro; OtherRoyalty=$otherRoy; Supply=[decimal]$supply[$i]
        License=$license; Reimburse=$reimburse; CostOfGoods=$cost; Rd=$rd; Sga=$sga; Sbc=$award
        Sold=($spinSaleShare * (Get-Min $spin 195d))
    }
}

function Get-OpeningInterest([datetime]$Start, [datetime]$End, [decimal]$Incremental, [decimal]$NewRate) {
    $yearDays = [decimal]($End - $Start).Days
    $interest = $Incremental * $NewRate
    foreach ($note in @(
        @{Amount=$openingMortgage; Old=.042d; Date=[datetime]'2027-08-31'},
        @{Amount=$openingNote2028; Old=.0175d; Date=[datetime]'2028-06-15'},
        @{Amount=$openingNote2030; Old=0d; Date=[datetime]'2030-12-01'}
    )) {
        $prevFraction = (Get-Min (Get-Max ([decimal]($note.Date - $Start).Days) 0d) $yearDays) / $yearDays
        $interest += $note.Amount * ($prevFraction * $note.Old + (1d - $prevFraction) * $NewRate)
    }
    return $interest
}

function Invoke-Case([string]$Id, [System.Collections.IDictionary]$m, [decimal]$DiscountRate, [decimal]$BorrowShare, [bool]$HoldRatios) {
    $case = $cases[$Id]
    if ($Id -eq 'F') {
        $recoverable = $distress.Cash + $distress.OwnedAndPartnerRights + $distress.PpeAndNetOther
        $claims = $distress.SeniorDebt + $distress.OtherPriority + $distress.TransactionAndWindDown
        $unfloored = ($recoverable - $claims) * (Get-Discount $DiscountRate 2) / $shareCount
        return [pscustomobject]@{ Id=$Id; Probability=$case.Probability; Unfloored=$unfloored; Value=(Get-Max 0d $unfloored); DistressAssets=$recoverable; DistressClaims=$claims }
    }

    $debtRate = $case.Refi + $m.RefiSpread
    $pastCas = $cashSep + ($m.Assets - $cashSep - $preCutoffHibCash) * $elapsedDays / $quarterDays + $preCutoffHibCash
    $excess = $pastCas - $cashMinimum + $freelyTradableSharesHeld
    $prior = $q4Licensed
    $ar = $openingAr
    $inventory = $openingInventory
    $prepaids = $openingPrepaid
    $operatingLiab = $openingOperatingCurrentLiab
    $deferred = $openingDeferred
    $wc = $ar + $inventory + $prepaids - $operatingLiab - $deferred
    $ppe = $openingPpe
    $capitalized = 0d
    $rou = $leaseAssets
    $lease = $leaseLiabs
    $balanceAssets = $cashMinimum + $ar + $inventory + $prepaids + $ppe + $rou + $fixedOtherAssets
    $openingEquity = $balanceAssets - $operatingLiab - $deferred - $lease - $operatingNote
    $equity = $openingEquity
    $debtAdd = 0d
    $rpRemaining = $royaltySaleRemaining
    $nol = $openingNol * .80d * $m.NOL
    $credits = $openingCredits * .55d * $m.NOL
    $pvPeriods = 0d
    $lastRevenue = 0d
    $preFade = $null
    $rows = @(for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        $end = $valuationDate.AddYears($year)
        $start = $valuationDate.AddYears($i)
        $currentCalendarYear = $end.Year
        $jan = [datetime]::new($currentCalendarYear - 1, 12, 31)
        $calendarEnd = [datetime]::new($currentCalendarYear, 12, 31)
        $newWeight = [decimal]($end - $jan).Days / [decimal]($calendarEnd - $jan).Days
        $oldWeight = $remainingStub
        if ($i -gt 0) {
            $prevCalendarStart = [datetime]::new($currentCalendarYear - 2,12,31)
            $oldWeight = [decimal]($jan - $start).Days / [decimal]($jan - $prevCalendarStart).Days
        }
        $current = New-Fiscal $Id $i $m
        $p = @{}
        foreach ($key in $current.Keys) { $p[$key] = $oldWeight * [decimal]$prior[$key] + $newWeight * [decimal]$current[$key] }
        $prior = $current
        $royalties = $p.Spin + $p.Wain + $p.Hib + $p.Neuro + $p.OtherRoyalty
        $ownedAndAngel = $p.Lipid + $p.Dawn + $p.Zan + $p.Angel
        $revenue = $ownedAndAngel + $royalties + $p.Supply + $p.License + $p.Reimburse
        $growth = 0d
        if ($lastRevenue -gt 0d) { $growth = $revenue / $lastRevenue - 1d }
        $lastRevenue = $revenue
        $ebit = $revenue - $p.CostOfGoods - $p.Rd - $p.Sga - $p.Sbc
        $margin = $ebit / $revenue
        $cashInterest = Get-OpeningInterest $start $end $debtAdd $debtRate
        $soldRoyalty = Get-Min $p.Sold $rpRemaining
        $rpRemaining -= $soldRoyalty

        $capex = (28d + .022d * $revenue) * $m.Capex
        if ($i -lt 3) { $capex += (24d - [decimal]$i * 7d) * $m.Capex }
        $da = 12d + .048d * $ppe + .04d * $capitalized
        $otherInvest = [decimal]$otherReinvestment[$i]
        $ar = .092d * $revenue
        $inventory = $m.Inventory * (Get-Max ($p.CostOfGoods - $p.Spin * .1346d - 11d) 30d)
        if ($Id -eq 'C' -or $Id -eq 'E') { $inventory *= .91d }
        $prepaids = 185d + .13d * $p.Rd
        $operatingLiab = .147d * ($p.Rd + $p.Sga + $p.CostOfGoods) + .072d * $ownedAndAngel + 14d
        $deferred = [decimal]$defContract[$i]
        $nextWc = $ar + $inventory + $prepaids - $operatingLiab - $deferred
        if ($HoldRatios -and $year -gt 7) {
            $ebit = $revenue * $preFade.Margin
            $p.Sga = $revenue - $p.CostOfGoods - $p.Rd - $p.Sbc - $ebit
            $margin = $ebit / $revenue
            $capex = $preFade.CapitalRate * $revenue
            $da = $preFade.DepreciationRate * $revenue
            $prepaids += $preFade.WorkingCapitalRate * $revenue - $nextWc
            $nextWc = $preFade.WorkingCapitalRate * $revenue
        }
        if ($year -eq 7) {
            $preFade = @{ Margin=$margin; CapitalRate=($capex / $revenue); DepreciationRate=($da / $revenue); WorkingCapitalRate=($nextWc / $revenue) }
        }
        $pretax = $ebit - $soldRoyalty - $cashInterest
        $tax = $cashTaxFloor
        if ($pretax -gt 0d) {
            $used = Get-Min $nol (.8d * $pretax)
            $nol -= $used
            $federalBeforeCredit = ($pretax - $used) * $statutoryFederal
            $creditUsed = Get-Min $credits (.75d * $federalBeforeCredit)
            $credits -= $creditUsed
            $tax = Get-Max $cashTaxFloor ($federalBeforeCredit - $creditUsed + $stateForeignRate * $pretax)
        } else { $nol += -.65d * $pretax * $m.NOL }
        $ni = $pretax - $tax
        $workingInvestment = $nextWc - $wc
        $wc = $nextWc
        $transition = 0d
        if ($year -gt 7) {
            $steadyInvestmentAtScale = ($m.Growth / $DiscountRate) * (1d - $normalizedRate) * (Get-Max $ebit 0d)
            $gap = Get-Max ($steadyInvestmentAtScale - ($capex - $da + $workingInvestment + $otherInvest)) 0d
            $transition = $gap * $m.TransitionReinvestment * ([decimal]($year - 7) / 3d)
            $otherInvest += $transition
        }
        $netInvest = $capex - $da + $workingInvestment + $otherInvest
        $newDebt = $BorrowShare * $netInvest
        $debtAdd += $newDebt
        $cf = $ni - $netInvest + $newDebt
        $pv = $cf * (Get-Discount $DiscountRate $year)
        $pvPeriods += $pv
        $ppe += $capex - .87d * $da
        $capitalized += $otherInvest - .13d * $da
        $rou += $leaseRenewal - $leaseRenewal
        $lease += $leaseRenewal - $leaseRenewal
        $debt = $operatingNote + $debtAdd
        $equity += $ni - $cf
        $totalAssets = $cashMinimum + $ar + $inventory + $prepaids + $ppe + $capitalized + $rou + $fixedOtherAssets
        $lhs = $operatingLiab + $deferred + $lease + $debt + $equity
        $check = $totalAssets - $lhs
        if ((Get-Abs $check) -gt .000001d) { throw "Balance sheet mismatch $Id P${year}: $check" }
        [pscustomobject][ordered]@{
            ID=$Id; Period=$year; End=$end.ToString('yyyy-MM-dd'); Lipid=$p.Lipid; Dawn=$p.Dawn; Zan=$p.Zan; Angel=$p.Angel
            Spin=$p.Spin; Wain=$p.Wain; Hib=$p.Hib; Tau=$p.Neuro; OtherRoyalty=$p.OtherRoyalty; Supply=$p.Supply; License=$p.License; Reimb=$p.Reimburse
            Revenue=$revenue; Growth=$growth; Cogs=$p.CostOfGoods; RD=$p.Rd; SGA=$p.Sga; SBC=$p.Sbc; EBIT=$ebit; Margin=$margin
            SaleRoyalty=$soldRoyalty; Interest=$cashInterest; Pretax=$pretax; Tax=$tax; NI=$ni; NOL=$nol; Credits=$credits
            DA=$da; Capex=$capex; WCInvestment=$workingInvestment; OtherInvest=$otherInvest; TransitionInvestment=$transition; NetInvest=$netInvest; NewDebt=$newDebt; OCF=$cf; PV=$pv
            Cash=$cashMinimum; Receivables=$ar; Inventory=$inventory; Prepaids=$prepaids; PPE=$ppe; BoughtAssets=$capitalized; OtherAssets=$fixedOtherAssets; LeaseAsset=$rou
            Assets=$totalAssets; OpLiabs=$operatingLiab; Deferred=$deferred; LeaseLiabs=$lease; Debt=$debt; CommonBook=$equity; FundingTotal=$lhs; Check=$check
        }
    })

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * (1d + $m.Growth)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalNopat = $terminalEbit * (1d - $normalizedRate)
    $terminalTax = (Get-Max ($terminalEbit - $last.Debt * $debtRate) 0d) * $normalizedRate
    $terminalNi = $terminalEbit - $last.Debt * $debtRate - $terminalTax
    $returnOnNewCapital = $DiscountRate
    $requiredInvestment = $m.Growth / $returnOnNewCapital * $terminalNopat
    $newTerminalDebt = $BorrowShare * $requiredInvestment
    $terminalCash = $terminalNi - $requiredInvestment + $newTerminalDebt
    $terminalValue = $terminalCash / ($DiscountRate - $m.Growth)
    $terminalPv = $terminalValue * (Get-Discount $DiscountRate 10)

    # Legacy contracts alone continue in this finite overlay. The growing terminal mix reflects replacement medicines.
    $terminalSoldPv = 0d
    $legacySpin = $last.Spin
    for ($i = 11; $i -le 20; $i++) {
        $legacySpin *= .78d
        $pay = Get-Min ($legacySpin * .45d) $rpRemaining
        $rpRemaining -= $pay
        $terminalSoldPv += $pay * (1d - $normalizedRate) * (Get-Discount $DiscountRate $i)
    }
    # Apply the incremental tax benefit from residual usable NOL/credits after year 10 as finite cash flows.
    $terminalTaxShield = 0d
    $futurePretax = $terminalEbit - $last.Debt * $debtRate
    for ($i = 11; $i -le 21; $i++) {
        if ($futurePretax -le 0d -or ($nol -le 0d -and $credits -le 0d)) { break }
        $credits *= .88d
        $used = Get-Min $nol (.8d * $futurePretax)
        $nol -= $used
        $creditUsed = Get-Min $credits (.75d * ($futurePretax - $used) * $statutoryFederal)
        $credits -= $creditUsed
        $terminalTaxShield += ($used * $statutoryFederal + $creditUsed) * (Get-Discount $DiscountRate $i)
        $futurePretax *= 1d + $m.Growth
    }
    $equityValue = $pvPeriods + $terminalPv - $terminalSoldPv + $terminalTaxShield + $excess
    $unfloored = $equityValue / $shareCount
    [pscustomobject][ordered]@{
        Id=$Id; Probability=$case.Probability; Value=(Get-Max $unfloored 0d); Unfloored=$unfloored; EquityValue=$equityValue; EquityOpen=$openingEquity
        Value5=$rows[4].Revenue; Value10=$last.Revenue; Gap5=($rows[4].Revenue / $case.Target5 - 1d); Gap10=($last.Revenue / $case.Target10 - 1d)
        Margin=$last.Margin; Growth10=$last.Growth; InterestRate=$debtRate; PV10=$pvPeriods; ExcessAssets=$excess
        TermRevenue=$terminalRevenue; TermEbit=$terminalEbit; NOPAT=$terminalNopat; TermTax=$terminalTax; TermNI=$terminalNi; TermInvest=$requiredInvestment
        TermBorrow=$newTerminalDebt; TermOCF=$terminalCash; TerminalValue=$terminalValue; PVTerm=$terminalPv; RoyaltyTailPV=$terminalSoldPv; TaxTailPV=$terminalTaxShield
        R=$returnOnNewCapital; ReinvestRate=($m.Growth / $returnOnNewCapital); Rows=$rows
    }
}

function Get-Portfolio([System.Collections.IDictionary]$m, [decimal]$dr, [decimal]$ls, [bool]$freeze) {
    $v = 0d
    $totalP = 0d
    $results = @(foreach ($id in $cases.Keys) { Invoke-Case $id $m $dr $ls $freeze })
    foreach ($result in $results) { $v += $result.Value * $result.Probability; $totalP += $result.Probability }
    if ($totalP -ne 1d) { throw 'Probabilities do not sum to one.' }
    [pscustomobject]@{ Weighted=$v; Results=$results }
}

$base = Get-Portfolio $assumptions $rate $debtShare $false
if ($Details) { $base; return }
'Rate {0:P4} | Treasury {1:P4} | ERP {2:P4} | g {3:P4} | Shares {4:N6}m | Gross book funded debt {5:N3}m | Common book {6:N3}m | L {7:P10} | excess {8:N3}m | weighted/share {9:N4}' -f $rate,$treasury,$erp,$assumptions.Growth,$shareCount,$bookDebt,$bookCommon,$debtShare,$base.Results[0].ExcessAssets,$base.Weighted
'Q4 FY2026 revenue {0:N3} | FY2026 revenue {1:N3} | Q4 cost incl SBC {2:N3} | Q4 EBIT {3:N3} | elapsed {4} days/{5}' -f $q4Revenue,(756.762d+$q4Revenue),($q4.CostOfGoods+$q4.Rd+$q4.Sga+$q4.Sbc),($q4Revenue-$q4.CostOfGoods-$q4.Rd-$q4.Sga-$q4.Sbc),$elapsedDays,$quarterDays
foreach ($x in $base.Results) {
    if ($x.Id -eq 'F') {
        'F: assets {0:N2}, claims {1:N2}, unfloored/share {2:N4}, value {3:N4}' -f $x.DistressAssets,$x.DistressClaims,$x.Unfloored,$x.Value
    } else {
        '{0}: floor {1:N4}; raw {2:N4}; P5 {3:N1} ({4:P1}); P10 {5:N1} ({6:P1}); P10 margin {7:P1}, growth {8:P1}; period PV {9:N1}; TV PV {10:N1}; royalty tail {11:N1}; tax tail {12:N1}' -f $x.Id,$x.Value,$x.Unfloored,$x.Value5,$x.Gap5,$x.Value10,$x.Gap10,$x.Margin,$x.Growth10,$x.PV10,$x.PVTerm,$x.RoyaltyTailPV,$x.TaxTailPV
    }
}

if (-not $SummaryOnly) {
    $lower = Get-Portfolio $assumptions ($rate - .01d) $debtShare $false
    $higher = Get-Portfolio $assumptions ($rate + .01d) $debtShare $false
    $noDebt = Get-Portfolio $assumptions $rate 0d $false
    $noFade = Get-Portfolio $assumptions $rate $debtShare $true
    $sens = @(for ($i=0; $i -lt $base.Results.Count; $i++) {
        [pscustomobject]@{ ID=$base.Results[$i].Id; Lower=$lower.Results[$i].Value; Higher=$higher.Results[$i].Value; NoDebt=$noDebt.Results[$i].Value; PreFade=$noFade.Results[$i].Value }
    })
    $sens += [pscustomobject]@{ ID='Weighted'; Lower=$lower.Weighted; Higher=$higher.Weighted; NoDebt=$noDebt.Weighted; PreFade=$noFade.Weighted }
    foreach ($x in $sens) { '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} |' -f $x.ID,$x.Lower,$x.Higher,$x.NoDebt,$x.PreFade }
}

if ($Sweep) {
    . (Join-Path $PSScriptRoot '02-model-ranges.ps1')
    $ranked = @(foreach ($key in $ranges.Keys) {
        $low = Copy-Inputs $assumptions
        $high = Copy-Inputs $assumptions
        $low[$key] = [decimal]$ranges[$key][0]; $high[$key] = [decimal]$ranges[$key][1]
        $lo = (Get-Portfolio $low $rate $debtShare $false).Weighted
        $hi = (Get-Portfolio $high $rate $debtShare $false).Weighted
        [pscustomobject]@{ Input=$key; Low=$low[$key]; High=$high[$key]; WeightedLow=$lo; WeightedHigh=$hi; Span=(Get-Abs ($hi-$lo)) }
    })
    $ranked = $ranked | Sort-Object Span -Descending
    foreach ($x in $ranked) { '| {0} | {1} | {2} | {3:N4} | {4:N4} | {5:N4} |' -f $x.Input,$x.Low,$x.High,$x.WeightedLow,$x.WeightedHigh,$x.Span }
    if ($Export) { $ranked | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-evidence-sweep.csv') }
}

if ($Export) {
    $allRows = foreach ($x in $base.Results) { if ($x.Id -ne 'F') { $x.Rows } }
    $allRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.csv')
    $base.Results | Select-Object * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-values.csv')
    if ($sens) { $sens | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-sensitivities.csv') }
}
