# Caterpillar (CAT) refute-stage independent recomputation
# Units: USD millions except per-share amounts, rates, ratios and dates.

$ErrorActionPreference = 'Stop'

function Convert-ToDecimal([string]$value) { return [decimal]$value }
Set-Alias -Name RD -Value Convert-ToDecimal -Scope Script -Option AllScope -Force
function RF([decimal]$value, [int]$digits = 6) {
    return (('{0:N' + $digits + '}') -f $value)
}

# Required decimal-arithmetic self-test.
$selfTest = (RD '100') / (RD '4')
if ($selfTest -ne (RD '25')) { throw 'Decimal arithmetic self-test failed.' }
"Decimal self-test: 100 / 4 = $selfTest"

# Load only the model's disclosed driver arrays and constants.  None of its
# schedule-building or valuation functions is called below.  Their printed
# output is suppressed; the refute functions independently rebuild every row.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# Independently re-derived common constants.
$refTreasury = RD '0.0486'
$refErp = RD '0.0441'
$refRate = $refTreasury + $refErp
$refShares = RD '459.394174'
$refExcess = RD '2269'
$refOpeningEquity = RD '21482'
$refOpeningDebt = RD '10650'
$refOpeningIC = $refOpeningEquity + $refOpeningDebt - $refExcess
$refL = $refOpeningDebt / $refOpeningIC
$refFpFunded = (RD '34551') / ((RD '35971') + (RD '2993'))

if ($refRate -ne (RD '0.0927')) { throw 'Rate re-derivation failed.' }

# TTM baseline: FY2025 + 9M2026 - 9M2025.
$ttmInputs = [ordered]@{
    Revenue = @((RD '67589'), (RD '58640'), (RD '48456'))
    NetIncomeCommon = @((RD '8884'), (RD '9429'), (RD '6482'))
    DA = @((RD '2262'), (RD '1826'), (RD '1664'))
    OrdinaryCapex = @((RD '2821'), (RD '2012'), (RD '1923'))
    LeasedCapex = @((RD '1465'), (RD '1214'), (RD '1021'))
    WorkingCapitalInvestment = @((RD '348'), (RD '1678'), (RD '806'))
    FinanceReceivableInvestment = @((RD '1743'), (RD '918'), (RD '1048'))
    Acquisitions = @((RD '47'), (RD '893'), (RD '26'))
    # Debt proceeds less repayments plus net short-term borrowing:
    # FY2025 11,105 - 8,081 + 1,106; 9M2026 10,490 - 7,495 - 748;
    # 9M2025 8,454 - 6,205 + 106.
    NetBorrowing = @((RD '4130'), (RD '2247'), (RD '2355'))
}
$ttm = [ordered]@{}
foreach ($key in $ttmInputs.Keys) {
    $v = $ttmInputs[$key]
    $ttm[$key] = [decimal]$v[0] + [decimal]$v[1] - [decimal]$v[2]
}
$ttmCapex = $ttm.OrdinaryCapex + $ttm.LeasedCapex
$ttmOwnerBeforeBorrowing = $ttm.NetIncomeCommon + $ttm.DA - $ttmCapex - $ttm.WorkingCapitalInvestment - $ttm.FinanceReceivableInvestment - $ttm.Acquisitions
$ttmOwnerAfterBorrowing = $ttmOwnerBeforeBorrowing + $ttm.NetBorrowing

"`nTTM baseline"
"Line | FY2025 | 9M2026 | 9M2025 | TTM"
foreach ($key in $ttmInputs.Keys) {
    $v = $ttmInputs[$key]
    "$key | $($v[0]) | $($v[1]) | $($v[2]) | $($ttm[$key])"
}
"TotalCapex | $($ttmInputs.OrdinaryCapex[0]+$ttmInputs.LeasedCapex[0]) | $($ttmInputs.OrdinaryCapex[1]+$ttmInputs.LeasedCapex[1]) | $($ttmInputs.OrdinaryCapex[2]+$ttmInputs.LeasedCapex[2]) | $ttmCapex"
"Owner cash before borrowing = $ttmOwnerBeforeBorrowing"
"Owner cash after borrowing = $ttmOwnerAfterBorrowing"

function Refute-Ratio([object]$array, [int]$index, [bool]$holdP5) {
    if ($holdP5 -and $index -ge 5) { return [decimal]$array[4] }
    return [decimal]$array[$index]
}

function Refute-BuildCase([string]$id, [bool]$holdP5 = $false) {
    $s = $scenarios[$id]
    $ci = RD '31932'; $ri = RD '18460'; $pe = RD '35136'; $fp = RD '4708'
    $industrialElim = (RD '6912') / (RD '85528')
    $fpElim = (RD '596') / (RD '4708')
    $priorRevenue = ($ci + $ri + $pe) * ((RD '1') - $industrialElim) + $fp * ((RD '1') - $fpElim)
    $financeReceivables = RD '35971'
    $leaseAssets = RD '2993'
    $nwc = RD '4031'
    $industrialPpe = RD '11728'
    $netFinanceBook = ((RD '35971') + (RD '2993')) - (RD '34551')
    $otherOperating = $refOpeningIC - $nwc - $industrialPpe - $netFinanceBook
    $debt = $refOpeningDebt
    $rows = @()

    for ($t = 1; $t -le 11; $t++) {
        $j = $t - 1
        if ($t -le 10) {
            $cg=[decimal]$s.CiGrowth[$j]; $rg=[decimal]$s.RiGrowth[$j]; $pg=[decimal]$s.PeGrowth[$j]; $fg=[decimal]$s.FpGrowth[$j]
            $ratioIndex = $j
        } else {
            $cg=[decimal]$s.TerminalGrowth; $rg=$cg; $pg=$cg; $fg=$cg
            $ratioIndex = 9
        }

        $ci *= ((RD '1') + $cg); $ri *= ((RD '1') + $rg); $pe *= ((RD '1') + $pg); $fp *= ((RD '1') + $fg)
        $mpe = ($ci + $ri + $pe) * ((RD '1') - $industrialElim)
        $fpExternal = $fp * ((RD '1') - $fpElim)
        $revenue = $mpe + $fpExternal

        $ciMargin = Refute-Ratio $s.CiMargin $ratioIndex $holdP5
        $riMargin = Refute-Ratio $s.RiMargin $ratioIndex $holdP5
        $peMargin = Refute-Ratio $s.PeMargin $ratioIndex $holdP5
        $fpMargin = Refute-Ratio $s.FpMargin $ratioIndex $holdP5
        $corporateRate = Refute-Ratio $s.CorpCost $ratioIndex $holdP5
        $segmentProfit = $ci*$ciMargin + $ri*$riMargin + $pe*$peMargin + $fp*$fpMargin
        $operatingProfit = $segmentProfit - $revenue*$corporateRate
        $openingDebtThisPeriod = $debt
        $interest = $openingDebtThisPeriod * (Refute-Ratio $s.InterestRate $ratioIndex $holdP5)
        $pretax = $operatingProfit - $interest
        if ($pretax -gt 0) { $tax = $pretax * (RD '0.23') } else { $tax = RD '0' }
        $netIncome = $pretax - $tax

        $da = $revenue * (Refute-Ratio $s.DaPct $ratioIndex $holdP5)
        $financeDa = $da * (RD '0.25')
        $industrialDa = $da - $financeDa
        $industrialCapex = $mpe * (Refute-Ratio $s.IndCapex $ratioIndex $holdP5)
        $leaseCapex = $fp * (Refute-Ratio $s.LeaseCapex $ratioIndex $holdP5)
        $capex = $industrialCapex + $leaseCapex

        $receivableGrowth = $financeReceivables * $fg
        $leaseGrowth = $leaseCapex - $financeDa
        $fundingGrowth = $refFpFunded * ($receivableGrowth + $leaseGrowth)
        $otherReinvestment = $receivableGrowth - $fundingGrowth
        $workingCapital = ($revenue - $priorRevenue) * (Refute-Ratio $s.WcRate $ratioIndex $holdP5)
        $netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        if ($id -eq 'O5') { $netBorrowing = RD '0' } else { $netBorrowing = $refL * $netInvestment }
        $ownerCash = $netIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing

        $nwc += $workingCapital
        $industrialPpe += $industrialCapex - $industrialDa
        $netFinanceBook += ((RD '1') - $refFpFunded) * ($receivableGrowth + $leaseGrowth)
        $investedCapital = $nwc + $industrialPpe + $netFinanceBook + $otherOperating
        $debt += $netBorrowing
        $financeReceivables += $receivableGrowth
        $leaseAssets += $leaseGrowth

        $cumulativeInvestment = $netInvestment
        if ($rows.Count -gt 0) { $cumulativeInvestment += [decimal](($rows.NetInvestment | Measure-Object -Sum).Sum) }
        $rollCheck = $investedCapital - ($refOpeningIC + $cumulativeInvestment)

        $rows += [pscustomobject]@{
            Period=$t; Revenue=$revenue; CI=$ci; RI=$ri; PE=$pe; FP=$fp
            OperatingProfit=$operatingProfit; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WorkingCapital=$workingCapital; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            InvestedCapital=$investedCapital; Debt=$debt; RollCheck=$rollCheck; PEMargin=$peMargin
        }
        $priorRevenue = $revenue
    }
    return ,$rows
}

function Refute-Value([object[]]$rows, [decimal]$growth, [bool]$distress = $false) {
    $factor = RD '1'; $explicit = RD '0'
    if ($distress) {
        for ($i=0; $i -lt 3; $i++) {
            $factor *= ((RD '1') + $refRate)
            $flow = [decimal]$rows[$i].OwnerCash
            if ($flow -gt 0) { $flow = RD '0' }
            $explicit += $flow/$factor
        }
        $unfloored = $explicit + $refExcess
        if ($unfloored -gt 0) { $equity=$unfloored } else { $equity=RD '0' }
        return [pscustomobject]@{Explicit=$explicit; TerminalPV=(RD '0'); Equity=$equity; PerShare=$equity/$refShares; Unfloored=$unfloored}
    }
    for ($i=0; $i -lt 10; $i++) {
        $factor *= ((RD '1') + $refRate)
        $explicit += [decimal]$rows[$i].OwnerCash/$factor
    }
    $terminalValue = [decimal]$rows[10].OwnerCash / ($refRate-$growth)
    $terminalPv = $terminalValue/$factor
    $equity = $explicit + $terminalPv + $refExcess
    return [pscustomobject]@{Explicit=$explicit; TerminalPV=$terminalPv; Equity=$equity; PerShare=$equity/$refShares; Unfloored=$equity; Factor=$factor}
}

function Refute-TerminalCap([object[]]$rows, [decimal]$growth) {
    $base = Refute-Value $rows $growth $false
    $nopat10 = [decimal]$rows[9].OperatingProfit * ((RD '1')-(RD '0.23'))
    $nopat11 = [decimal]$rows[10].OperatingProfit * ((RD '1')-(RD '0.23'))
    $deltaNopat = $nopat11-$nopat10
    $requiredInvestment = $deltaNopat/$refRate
    $requiredBorrowing = $refL*$requiredInvestment
    $adjustedTerminalCash = [decimal]$rows[10].NetIncome - $requiredInvestment + $requiredBorrowing
    $adjustedTerminalPv = ($adjustedTerminalCash/($refRate-$growth))/$base.Factor
    $adjustedEquity = $base.Explicit+$adjustedTerminalPv+$refExcess
    return [pscustomobject]@{
        NOPAT10=$nopat10; NOPAT11=$nopat11; DeltaNOPAT=$deltaNopat
        OriginalInvestment=[decimal]$rows[10].NetInvestment; RequiredInvestment=$requiredInvestment
        OriginalTerminalCash=[decimal]$rows[10].OwnerCash; AdjustedTerminalCash=$adjustedTerminalCash
        OriginalPerShare=$base.PerShare; AdjustedPerShare=$adjustedEquity/$refShares
        EffectPerShare=($adjustedEquity/$refShares)-$base.PerShare
        AdjustedIncrementalReturn=$deltaNopat/$requiredInvestment
    }
}

# Independent partition-test implementation.  The ordered assignment is O5,
# then O3, then O4, then O1, with O2 residual.
function Refute-Partition([string]$id, [object[]]$rows) {
    $s=$scenarios[$id]
    $priorPePeak=RD '35136'; $priorCiRiPeak=(RD '31932')+(RD '18460')
    $firstDefault=0; $firstO3=0; $firstO4=0; $o1P5=0; $o1P10=0
    $priorPeDecline=RD '0'; $priorPeMargin=RD '0'
    for ($t=1; $t -le 10; $t++) {
        $i=$t-1; $row=$rows[$i]
        $peDecline=([decimal]$row.PE/$priorPePeak)-(RD '1')
        $peSalesPersistent=($t -gt 1 -and $peDecline -le (RD '-0.15') -and $priorPeDecline -le (RD '-0.15'))
        $peMarginPersistent=($t -gt 1 -and [decimal]$row.PEMargin -lt (RD '0.15') -and $priorPeMargin -lt (RD '0.15'))
        $conditions=0
        if ([decimal]$s.Cancellation[$i] -ge (RD '0.25')) { $conditions++ }
        if ($peSalesPersistent -or $peMarginPersistent) { $conditions++ }
        if ([decimal]$s.CapacityCancelled[$i] -ge (RD '0.25') -or [decimal]$s.Impairment[$i] -ge (RD '1000')) { $conditions++ }
        if ($t -ge 5 -and [decimal]$s.PowerGenMultiple[$i] -lt (RD '2') -and [decimal]$s.TargetWithdrawn[$i] -eq (RD '1')) { $conditions++ }
        if ($firstO3 -eq 0 -and $t -ge 3 -and $conditions -ge 2) { $firstO3=$t }

        $ciRi=[decimal]$row.CI+[decimal]$row.RI
        $ciRiDecline=$ciRi/$priorCiRiPeak-(RD '1')
        $persistent=$false
        if ($t -lt 10) { $persistent=(([decimal]$rows[$i+1].CI+[decimal]$rows[$i+1].RI)/$priorCiRiPeak-(RD '1')) -le (RD '-0.15') }
        $corroboration=([decimal]$s.DealerInventoryReduction[$i] -ge (RD '2000')) -or ([decimal]$s.PastDues[$i] -ge (RD '0.04')) -or ([decimal]$s.Writeoffs[$i] -ge (RD '0.0075')) -or ([decimal]$s.DemandRestructuring[$i] -ge (RD '500'))
        if ($firstO4 -eq 0 -and $ciRiDecline -le (RD '-0.20') -and $persistent -and $corroboration) { $firstO4=$t }
        $o1=([decimal]$s.PowerGenMultiple[$i] -ge (RD '3')) -and ([decimal]$s.Services[$i] -ge (RD '30000')) -and ([decimal]$row.PEMargin -ge (RD '0.20')) -and ([decimal]$s.CapacityOperating[$i] -ge (RD '0.90')) -and ([decimal]$s.Impairment[$i] -lt (RD '1000'))
        if ($t -eq 5 -and $o1) { $o1P5=1 }
        if ($t -eq 10 -and $o1) { $o1P10=1 }
        if ($firstDefault -eq 0 -and [decimal]$s.DefaultFlag[$i] -eq (RD '1')) { $firstDefault=$t }
        $priorPeDecline=$peDecline; $priorPeMargin=[decimal]$row.PEMargin
        if ($row.PE -gt $priorPePeak) { $priorPePeak=[decimal]$row.PE }
        if ($ciRi -gt $priorCiRiPeak) { $priorCiRiPeak=$ciRi }
    }
    return [pscustomobject]@{ID=$id; Default=$firstDefault; O3=$firstO3; O4=$firstO4; O1P5=$o1P5; O1P10=$o1P10}
}

$independent=[ordered]@{}
$corrected=[ordered]@{}
$weightedModel=RD '0'; $weightedIndependent=RD '0'; $weightedCorrected=RD '0'

"`nIndependent DCF recomputation"
"Outcome | Model | Recomputed | Difference | Max BS roll error | P5-ratio value | Corrected terminal value | Effect"
foreach ($id in $scenarios.Keys) {
    $rows=Refute-BuildCase $id
    $distress=($id -eq 'O5')
    $v=Refute-Value $rows ([decimal]$scenarios[$id].TerminalGrowth) $distress
    $heldRows=Refute-BuildCase $id $true
    $held=Refute-Value $heldRows ([decimal]$scenarios[$id].TerminalGrowth) $distress
    $modelValue=[decimal]$results[$id].PV.PerShare
    $maxRoll=RD '0'
    foreach ($row in $rows) { if ([math]::Abs([double]$row.RollCheck) -gt [double]$maxRoll) { $maxRoll=[decimal][math]::Abs([double]$row.RollCheck) } }
    if (!$distress) {
        $cap=Refute-TerminalCap $rows ([decimal]$scenarios[$id].TerminalGrowth)
        $correctedValue=[decimal]$cap.AdjustedPerShare
        $effect=[decimal]$cap.EffectPerShare
        $corrected[$id]=$cap
    } else {
        # Correct distress mechanism: opening excess assets and positive P1 cash
        # are retained and fund P2/P3 shortfalls; zero is distributed and the
        # stipulated common recovery at default remains zero.
        $cashPool=$refExcess
        0..2 | ForEach-Object { $cashPool += [decimal]$rows[$_].OwnerCash }
        $correctedValue=RD '0'; $effect=$correctedValue-$modelValue
        $corrected[$id]=[pscustomobject]@{CashPoolAfterP3=$cashPool; AdjustedPerShare=$correctedValue; EffectPerShare=$effect; ModelUnfloored=[decimal]$v.Unfloored}
    }
    $independent[$id]=[pscustomobject]@{Rows=$rows; Value=$v; Held=$held; Partition=(Refute-Partition $id $rows); Corrected=$correctedValue}
    $prob=[decimal]$scenarios[$id].Probability
    $weightedModel += $prob*$modelValue
    $weightedIndependent += $prob*[decimal]$v.PerShare
    $weightedCorrected += $prob*$correctedValue
    $recomputeDifference=[decimal]$v.PerShare-$modelValue
    "$id | $(RF $modelValue 6) | $(RF ([decimal]$v.PerShare) 6) | $(RF $recomputeDifference 9) | $(RF $maxRoll 9) | $(RF ([decimal]$held.PerShare) 6) | $(RF $correctedValue 6) | $(RF $effect 6)"
}
"Weighted | $(RF $weightedModel 6) | $(RF $weightedIndependent 6) | $(RF ($weightedIndependent-$weightedModel) 9) | n/a | n/a | $(RF $weightedCorrected 6) | $(RF ($weightedCorrected-$weightedModel) 6)"

"`nTerminal-return correction"
"Outcome | NOPAT10 | NOPAT11 | Delta NOPAT | Model investment | Required investment at r | Model terminal cash | Corrected terminal cash | Corrected RONIC | Per-share effect"
foreach ($id in @('O1','O2','O3','O4')) {
    $x=$corrected[$id]
    "$id | $(RF $x.NOPAT10 3) | $(RF $x.NOPAT11 3) | $(RF $x.DeltaNOPAT 3) | $(RF $x.OriginalInvestment 3) | $(RF $x.RequiredInvestment 3) | $(RF $x.OriginalTerminalCash 3) | $(RF $x.AdjustedTerminalCash 3) | $(RF $x.AdjustedIncrementalReturn 6) | $(RF $x.EffectPerShare 6)"
}

"`nDistress cash consistency"
$o5rows=$independent.O5.Rows
"P1 owner cash = $(RF ([decimal]$o5rows[0].OwnerCash) 3)"
"P2 owner cash = $(RF ([decimal]$o5rows[1].OwnerCash) 3)"
"P3 owner cash = $(RF ([decimal]$o5rows[2].OwnerCash) 3)"
"Opening excess plus P1-P3 owner cash = $(RF ([decimal]$corrected.O5.CashPoolAfterP3) 3)"
$modelO5UnflooredPerShare=[decimal]$corrected.O5.ModelUnfloored/$refShares
"Model unfloored common value = $(RF ([decimal]$corrected.O5.ModelUnfloored) 3), or $(RF $modelO5UnflooredPerShare 6) per share"
"Correct common value with no pre-default distribution and zero recovery = 0"

"`nPeriod-1 tests"
$guidanceRevenue=(RD '67589')*((RD '1')+(RD '0.17'))
$runRevenue=(RD '20682')*(RD '4')
$runMargin=((RD '4214')+(RD '41')-(RD '128'))/(RD '20682')
$runCapex=((RD '3226')-(RD '2162'))*(RD '4')
$runDa=((RD '1826')-(RD '1211'))*(RD '4')
"Outcome | Revenue | vs translated guidance | vs run-rate | Op margin | vs run-rate margin | Capex | vs run-rate | D&A | vs run-rate"
foreach ($id in $scenarios.Keys) {
    $x=$independent[$id].Rows[0]
    $p1Margin=[decimal]$x.OperatingProfit/[decimal]$x.Revenue
    $revenueVsGuidance=[decimal]$x.Revenue/$guidanceRevenue-(RD '1')
    $revenueVsRun=[decimal]$x.Revenue/$runRevenue-(RD '1')
    $marginVsRun=$p1Margin-$runMargin
    $capexVsRun=[decimal]$x.Capex/$runCapex-(RD '1')
    $daVsRun=[decimal]$x.DA/$runDa-(RD '1')
    "$id | $(RF ([decimal]$x.Revenue) 3) | $(RF $revenueVsGuidance 6) | $(RF $revenueVsRun 6) | $(RF $p1Margin 6) | $(RF $marginVsRun 6) | $(RF ([decimal]$x.Capex) 3) | $(RF $capexVsRun 6) | $(RF ([decimal]$x.DA) 3) | $(RF $daVsRun 6)"
}

"`nPartition checks"
"Outcome | First default | First O3 | First O4 | O1 P5 | O1 P10"
foreach ($id in $scenarios.Keys) {
    $x=$independent[$id].Partition
    "$id | $($x.Default) | $($x.O3) | $($x.O4) | $($x.O1P5) | $($x.O1P10)"
}

"`nOwner-cash margin checks"
"Outcome | P1-P4 minimum | P1-P4 maximum | P5-P10 minimum | P5-P10 maximum"
foreach ($id in @('O1','O2','O3','O4')) {
    $early=@(); $late=@()
    0..3 | ForEach-Object { $early += [decimal]$independent[$id].Rows[$_].OwnerCash/[decimal]$independent[$id].Rows[$_].Revenue }
    4..9 | ForEach-Object { $late += [decimal]$independent[$id].Rows[$_].OwnerCash/[decimal]$independent[$id].Rows[$_].Revenue }
    $earlyMin=[decimal](($early | Measure-Object -Minimum).Minimum); $earlyMax=[decimal](($early | Measure-Object -Maximum).Maximum)
    $lateMin=[decimal](($late | Measure-Object -Minimum).Minimum); $lateMax=[decimal](($late | Measure-Object -Maximum).Maximum)
    "$id | $(RF $earlyMin 6) | $(RF $earlyMax 6) | $(RF $lateMin 6) | $(RF $lateMax 6)"
}

# The filing says segment profit excludes SBC.  The model's corporate-cost
# line nevertheless begins at the actual Q3 reconciliation gap, so the false
# description does not reproduce as an omitted-expense valuation error.
$q3SegmentProfitSum=(RD '2143')+(RD '1831')+(RD '622')-(RD '2')+(RD '264')
$q3CorporateReconciliation=$q3SegmentProfitSum-(RD '4214')
"`nSBC/reconciliation check"
"Q3 segment profit sum = $q3SegmentProfitSum"
"Less consolidated operating profit 4,214 = $q3CorporateReconciliation"
"Reconciliation / Q3 revenue = $(RF ($q3CorporateReconciliation/(RD '20682')) 9)"
"Model opening corporate-cost rate = 0.031000000"

$fpDebtSep=(RD '4855')+(RD '8144')+(RD '21552')
$fpDebtDec=(RD '5514')+(RD '7085')+(RD '20018')
$fpPortfolioSep=(RD '35971')+(RD '2993')
$fpPortfolioDec=(RD '32815')+(RD '2927')
$marginalFpDebtShare=($fpDebtSep-$fpDebtDec)/($fpPortfolioSep-$fpPortfolioDec)
"`nFP marginal-funding check"
"Debt change = $fpDebtSep - $fpDebtDec = $($fpDebtSep-$fpDebtDec)"
"Portfolio change = $fpPortfolioSep - $fpPortfolioDec = $($fpPortfolioSep-$fpPortfolioDec)"
"Nine-month debt funding / portfolio growth = $(RF $marginalFpDebtShare 9)"
"Stock debt / portfolio ratio used by model = $(RF $refFpFunded 9)"

$probSum=RD '0'
foreach ($id in $scenarios.Keys) { $probSum += [decimal]$scenarios[$id].Probability }
"`nConstants recheck"
"r = $refTreasury + $refErp = $refRate"
"L = $refOpeningDebt / $refOpeningIC = $(RF $refL 12)"
"FP funded share = $(RF $refFpFunded 12)"
"Probability sum = $(RF $probSum 12)"
