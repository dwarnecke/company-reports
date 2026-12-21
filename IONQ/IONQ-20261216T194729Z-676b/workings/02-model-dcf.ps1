param([switch]$Initial, [switch]$SkipRanges, [switch]$NoFiles)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$in = $inputData
$discountRate = [decimal]$in.Treasury + [decimal]$in.ERP

function Get-Sum([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}
function Get-Min([decimal]$A,[decimal]$B) { if ($A -lt $B) { $A } else { $B } }
function Get-Max([decimal]$A,[decimal]$B) { if ($A -gt $B) { $A } else { $B } }
function Get-Vector($Anchors,[int]$Year) {
    $prev = 1
    foreach ($nextKey in $Anchors.Keys) {
        $next = [int]$nextKey
        if ($Year -eq $next) { return ,([decimal[]]$Anchors[$nextKey]) }
        if ($Year -lt $next) {
            $weight = [decimal]($Year - $prev) / [decimal]($next - $prev)
            $values = for ($i = 0; $i -lt $Anchors[[string]$prev].Count; $i++) {
                [decimal]$Anchors[[string]$prev][$i] + $weight * ([decimal]$Anchors[$nextKey][$i] - [decimal]$Anchors[[string]$prev][$i])
            }
            return ,([decimal[]]$values)
        }
        $prev = $next
    }
    return ,([decimal[]]$Anchors[[string]$prev])
}
function Get-Setting($Settings,[string]$Key,[decimal]$Default) {
    if ($Settings.ContainsKey($Key)) { return [decimal]$Settings[$Key] }
    return $Default
}
function Get-Exp([decimal]$X) {
    $term = [decimal]1
    $sum = [decimal]1
    for ($i = 1; $i -le 16; $i++) { $term = $term * $X / [decimal]$i; $sum += $term }
    return $sum
}
function Get-Call([decimal]$Spot,[decimal]$Strike,[decimal]$Years,[decimal]$Vol) {
    if ($Spot -le 0) { return [decimal]0 }
    $steps = 24
    $dt = $Years / [decimal]$steps
    $root = [decimal]1
    for ($i = 0; $i -lt 12; $i++) { $root = ($root + $dt / $root) / [decimal]2 }
    $up = Get-Exp ($Vol * $root)
    $down = [decimal]1 / $up
    $riskFreeFactor = Get-Exp ([decimal]$in.Treasury * $dt)
    $p = ($riskFreeFactor - $down) / ($up - $down)
    $underlying = $Spot
    for ($i = 0; $i -lt $steps; $i++) { $underlying *= $down }
    $nodes = [decimal[]]::new($steps + 1)
    for ($i = 0; $i -le $steps; $i++) {
        $nodes[$i] = Get-Max ($underlying - $Strike) 0
        $underlying *= $up * $up
    }
    for ($i = $steps - 1; $i -ge 0; $i--) {
        for ($j = 0; $j -le $i; $j++) {
            $nodes[$j] = ($p * $nodes[$j + 1] + (1 - $p) * $nodes[$j]) / $riskFreeFactor
        }
    }
    return $nodes[0]
}
function Get-AwardsClaim([decimal]$Gross,[decimal]$Earnout,[decimal]$Vol) {
    if ($Gross -le 0) { return [decimal]0 }
    $basic = [decimal]$in.Shares
    $warrants = [decimal]0
    foreach ($issue in $in.Warrants) {
        $count = [decimal]$issue[0]
        $warrants += $count * $basic / ($basic + $count) * (Get-Call ($Gross / $basic) $issue[1] $issue[2] $Vol)
    }
    return $warrants + ($Gross - $warrants) * $Earnout / ($basic + $Earnout)
}
function Get-CashTax([decimal]$Pretax,[decimal]$Nol,[decimal]$Credit,[bool]$NewLoss) {
    if ($Pretax -le 0) {
        if ($NewLoss) { $Nol -= $Pretax * [decimal]$in.NewTaxLossFraction }
        return @{ Tax=[decimal]0; Nol=$Nol; Credit=$Credit }
    }
    $used = Get-Min $Nol ($Pretax * [decimal]$in.NOLAnnualCap)
    $federalTax = ($Pretax - $used) * [decimal]$in.Federal
    $creditUsed = Get-Min $Credit ($federalTax * [decimal]$in.CreditAnnualLimit)
    $cash = $federalTax - $creditUsed + $Pretax * [decimal]$in.StateAndForeign
    return @{ Tax=$cash; Nol=($Nol - $used); Credit=($Credit - $creditUsed) }
}
function Get-LatestBalance {
    $debt = [decimal]$in.DebtFace + [decimal]$in.FinanceLease + [decimal]$in.Pension
    $operatingAssets = [decimal]$in.BalanceAssets - [decimal]$in.Liquid - [decimal]$in.StrategicPublic - [decimal]$in.StrategicPrivate - [decimal]$in.InterestReceivable - [decimal]$in.RestrictedCash + [decimal]$in.MinimumCash
    $opLiabilities = [decimal]$in.BalanceLiabilities - [decimal]$in.FiledDebt - [decimal]$in.FinanceLease - [decimal]$in.Pension - [decimal]$in.WarrantBook - [decimal]$in.AcquisitionPayable
    return @{ Debt=$debt; Assets=$operatingAssets; Liabilities=$opLiabilities; Invested=($operatingAssets-$opLiabilities); L=($debt/($operatingAssets-$opLiabilities)) }
}
function Get-Forecast([string]$ID,$Case,$Settings,[decimal]$Rate,[switch]$NoBorrow,[switch]$HoldRatios) {
    $bs = Get-LatestBalance
    $financingShare = $bs.L
    if ($NoBorrow) { $financingShare = [decimal]0 }
    $g = Get-Setting $Settings TerminalGrowth $in.Growth
    if ($Rate -le $g) { throw 'Discount rate must exceed terminal growth.' }
    $preSpend = Get-Setting $Settings CashBridge $in.StubSpend
    $usableCash = [decimal]$in.Liquid + [decimal]$in.OctoberProceeds - $preSpend
    $investmentValue = [decimal]$in.StrategicPublic * [decimal]$in.PublicRecovery + [decimal]$in.StrategicPrivate * [decimal]$in.PrivateRecovery
    $excess = $usableCash - [decimal]$in.MinimumCash + $investmentValue + [decimal]$in.InterestReceivable - [decimal]$in.AcquisitionPayable
    $otherAssets = $bs.Assets - [decimal]$in.CurrentOperatingAssets - [decimal]$in.PPE - [decimal]$in.Intangibles - [decimal]$in.Goodwill - [decimal]$in.MinimumCash
    $otherLiabilities = $bs.Liabilities - [decimal]$in.OperatingLiabilities
    $postCapex = [decimal]18
    $postDepreciation = [decimal]75
    $postAmortization = [decimal]30
    $ppe = [decimal]$in.PPE + $postCapex - $postDepreciation
    $intangibles = [decimal]$in.Intangibles + 180 - $postAmortization
    $goodwill = [decimal]$in.Goodwill + 960
    $opWorkingAssets = [decimal]$in.CurrentOperatingAssets + 55
    $opWorkingLiabilities = [decimal]$in.OperatingLiabilities + 20
    $debt = $bs.Debt
    $capital = $ppe + $intangibles + $goodwill + $opWorkingAssets + $otherAssets + [decimal]$in.MinimumCash
    $liabilities = $opWorkingLiabilities + $otherLiabilities
    $book = $capital - $liabilities - $debt - [decimal]$in.NoncontrollingClaim
    $opNwc = $opWorkingAssets - $opWorkingLiabilities
    $availableTax = Get-Setting $Settings AvailableTax 1
    $nol = [decimal]$in.OpeningNOL * $availableTax
    $credit = [decimal]$in.Credit * $availableTax
    $pv = [decimal]0
    $df = [decimal]1
    $prevRevenue = [decimal]0
    $prevWafer = [decimal]0
    $priorGrowth = Get-Setting $Settings ConversionTiming 0
    $quarters = [decimal]$in.StubDays / [decimal]$in.Q4Days
    $nextFiscal = [decimal](365 - $in.StubDays) / [decimal]365
    $openAssets = $capital
    $openLiabilities = $liabilities
    $openBook = $book
    $rows = @(
      for ($year = 1; $year -le $Case.Years; $year++) {
        $sales = Get-Vector $Case.Sales $year
        $cost = Get-Vector $Case.Costs $year
        $ramp = Get-Min (Get-Max (([decimal]$year - 1) / 4) 0) 1
        $costRamp = Get-Min (Get-Max (([decimal]$year - 1) / 7) 0) 1
        $early = Get-Max (1 - [math]::Abs([decimal]$year - 3) / 3) 0
        $timing = 1 + $priorGrowth * $early
        $systems = $sales[0] * $sales[1] * (1 + ((Get-Setting $Settings InstalledSystems 1)-1)*$ramp) * $timing
        $paidHours = $sales[2] * (1 + ((Get-Setting $Settings PaidHours 1) - 1) * $ramp)
        $cloud = $paidHours * $sales[3] * (1 + ((Get-Setting $Settings MaturePricing 1)-1)*$ramp) * $timing
        $research = $sales[4] * $sales[5]
        $wafer = $sales[6] * $sales[7] * $sales[8] * (1 + ((Get-Setting $Settings FoundryProduction 1) - 1) * $ramp)
        $cycle = [decimal]0
        if ($stressYears -contains $year) {
            $wafer = (Get-Min $prevWafer $wafer) * (1 - [decimal]$in.CycleFall)
            $cycle = [decimal]$in.CycleFall
        } elseif ($stressYears -contains ($year-1)) {
            $wafer *= (1 - [decimal]$in.CycleSmoothing)
            $cycle = [decimal]$in.CycleSmoothing
        }
        $ats = $sales[9] * $sales[10]
        $packaging = $sales[11] * $sales[12]
        $sec = $sales[13] * $sales[14] * (1 + ((Get-Setting $Settings Security 1)-1)*$ramp)
        $space = $sales[15] * $sales[16]
        $directModifier = (Get-Setting $Settings QuantumDirect 0) * $costRamp
        $computeCost = $systems * ($cost[0] + $directModifier) + $cloud * ($cost[1] + $directModifier) + $research * $cost[2]
        $foundryCost = $wafer * $cost[3] + $ats * $cost[4] + $packaging * $cost[5] + $cost[7] * (1 + $cycle)
        $otherCost = ($sec + $space) * $cost[6]
        $expenseFactor = 1 + ((Get-Setting $Settings OperatingDiscipline 1)-1)*(Get-Min ([decimal]$year/4) 1)
        $rd = $cost[8] * $expenseFactor
        $overhead = $cost[9] * $expenseFactor
        $sbc = $cost[10] * (1 + ($expenseFactor-1) * [decimal]0.65)
        $initialRatio = 1 + ((Get-Setting $Settings Reinvestment 1)-1)*(Get-Min ([decimal]$year/5) 1)
        $rev = $systems + $cloud + $research + $wafer + $ats + $packaging + $sec + $space
        $capex = $rev * $cost[11] * $initialRatio
        $coreDA = $rev * $cost[12]
        $ppa = [decimal]0
        if ($year -le $ppaAmortization.Count -and ($Case.Years -eq 20 -or $year -le 8)) { $ppa = [decimal]$ppaAmortization[$year - 1] }
        $other = $rev * $cost[13] * $initialRatio
        $assetRatio = $cost[14]
        $liabRatio = $cost[15]
        if ($year -eq 1) {
            $q = [decimal[]]$in.Q4Mix
            $systems = $systems * $nextFiscal + $q[0] * $quarters
            $cloud = $cloud * $nextFiscal + $q[1] * $quarters
            $research = $research * $nextFiscal + $q[2] * $quarters
            $wafer = $wafer * $nextFiscal + $q[3] * $quarters
            $ats = $ats * $nextFiscal + $q[4] * $quarters
            $packaging = $packaging * $nextFiscal + $q[5] * $quarters
            $sec = $sec * $nextFiscal + $q[6] * $quarters
            $space = $space * $nextFiscal + $q[7] * $quarters
            $c = [decimal[]]$in.Q4Costs
            $computeCost = $computeCost * $nextFiscal + $c[0] * $quarters
            $foundryCost = $foundryCost * $nextFiscal + $c[1] * $quarters
            $otherCost = $otherCost * $nextFiscal + ($q[6]+$q[7]) * $cost[6] * $quarters
            $rd = $rd * $nextFiscal + $c[2] * $quarters
            $overhead = $overhead * $nextFiscal + $c[3] * $quarters
            $sbc = $sbc * $nextFiscal + $c[4] * $quarters
            $coreDA = $coreDA * $nextFiscal + $c[5] * $quarters
            $ppa = $ppa * $nextFiscal + $c[6] * $quarters
            $capex = $capex * $nextFiscal + $c[7] * $quarters
            $other = $other * $nextFiscal + $c[8] * $quarters
            $rev = $systems + $cloud + $research + $wafer + $ats + $packaging + $sec + $space
        }
        if ($year -eq $Case.Fade) {
            $frozen = @(($computeCost/$rev),($foundryCost/$rev),($otherCost/$rev),($rd/$rev),($overhead/$rev),($sbc/$rev),($capex/$rev),(($coreDA+$ppa)/$rev),$assetRatio,$liabRatio)
        }
        if ($HoldRatios -and $year -gt $Case.Fade) {
            $computeCost = $frozen[0]*$rev; $foundryCost = $frozen[1]*$rev; $otherCost = $frozen[2]*$rev
            $rd = $frozen[3]*$rev; $overhead = $frozen[4]*$rev; $sbc = $frozen[5]*$rev
            $capex = $frozen[6]*$rev; $coreDA = $frozen[7]*$rev - $ppa
            $assetRatio = $frozen[8]; $liabRatio = $frozen[9]
        }
        $da = $coreDA + $ppa
        $ebit = $rev - $computeCost - $foundryCost - $otherCost - $rd - $overhead - $sbc - $da
        $interest = $debt * [decimal]$in.RateDebt
        $pretax = $ebit - $interest
        $tax = Get-CashTax $pretax $nol $credit $true
        $nol = $tax.Nol; $credit = $tax.Credit
        $minorityIncome = [decimal]3.0 + ($wafer + $ats + $packaging - 540) * [decimal]0.003
        $income = $pretax - $tax.Tax - $minorityIncome
        $opWorkingAssets = $rev * $assetRatio
        $opWorkingLiabilities = $rev * $liabRatio
        $endingNwc = $opWorkingAssets - $opWorkingLiabilities
        $workingInvestment = $endingNwc - $opNwc
        $opNwc = $endingNwc
        $netInvestment = $capex - $da + $workingInvestment + $other
        $netBorrow = $netInvestment * $financingShare
        $debt += $netBorrow
        if ($debt -lt 0) { throw "Negative debt: $ID/$year" }
        $cash = $income - $netInvestment + $netBorrow
        $ppe += $capex - $coreDA
        $intangibles -= $ppa
        $otherAssets += $other
        $book += $income - $cash
        $capital = $ppe + $intangibles + $goodwill + $opWorkingAssets + $otherAssets + [decimal]$in.MinimumCash
        $liabilities = $opWorkingLiabilities + $otherLiabilities
        if ([math]::Abs($capital - $liabilities - $debt - $book - [decimal]$in.NoncontrollingClaim) -gt [decimal]0.00001) { throw "Unbalanced: $ID/$year" }
        if ($ppe -lt 0 -or $intangibles -lt 0) { throw "Negative capital asset: $ID/$year" }
        $df *= 1 + $Rate
        $pvCf = $cash / $df
        $pv += $pvCf
        $growth = [decimal]0
        if ($prevRevenue -gt 0) { $growth = $rev / $prevRevenue - 1 }
        $prevRevenue = $rev; $prevWafer = $wafer
        [pscustomobject]@{
            ID=$ID; P=$year; Revenue=$rev; Growth=$growth;
            Compute=($systems+$cloud+$research); Foundry=($wafer+$ats+$packaging); OtherSales=($sec+$space);
            Systems=$systems; PaidHoursK=$paidHours; Cloud=$cloud; Research=$research; Wafer=$wafer; ATS=$ats; Pack=$packaging; Security=$sec; Space=$space;
            ComputeCost=$computeCost; FoundryCost=$foundryCost; OtherCost=$otherCost; RD=$rd; SGA=$overhead; SBC=$sbc;
            EBIT=$ebit; Margin=($ebit/$rev); Interest=$interest; Taxes=$tax.Tax; Minority=$minorityIncome; NI=$income; NOL=$nol;
            DA=$da; CoreDA=$coreDA; PPA=$ppa; Capex=$capex; WCInvestment=$workingInvestment; OtherInvestment=$other;
            NetInvestment=$netInvestment; NetBorrow=$netBorrow; OCF=$cash; PV=$pvCf;
            OperatingCash=[decimal]$in.MinimumCash; WCAssets=$opWorkingAssets; WCLiabilities=$opWorkingLiabilities; NWC=$opNwc; PPE=$ppe; Intangibles=$intangibles;
            Goodwill=$goodwill; OtherAssets=$otherAssets; OtherLiabilities=$otherLiabilities; Assets=$capital; Liabilities=$liabilities; Debt=$debt; Equity=$book
        }
      }
    )
    $last = $rows[-1]
    $regularTax = [decimal]$in.Federal + [decimal]$in.StateAndForeign
    $terminalRevenue = $last.Revenue * (1+$g)
    $terminalEbit = $last.Margin * $terminalRevenue
    $nopat = $terminalEbit * (1-$regularTax)
    $terminalInterest = $debt * [decimal]$in.RateDebt
    $terminalNI = ($terminalEbit - $terminalInterest) * (1-$regularTax) - $last.Minority*(1+$g)
    $R = $Rate
    $terminalNetInvestment = ($g/$R) * $nopat
    $terminalBorrow = $financingShare * $terminalNetInvestment
    $terminalCash = $terminalNI - $terminalNetInvestment + $terminalBorrow
    $terminal = $terminalCash / ($Rate - $g)
    $finiteTaxPV = [decimal]0
    $time = $df
    for ($tail = 1; $tail -le 35 -and ($nol -gt [decimal]0.001 -or $credit -gt [decimal]0.001); $tail++) {
        $time *= 1 + $Rate
        $pretaxTail = $terminalEbit - $terminalInterest
        if ($pretaxTail -le 0) { break }
        $tailTax = Get-CashTax $pretaxTail $nol $credit $false
        $finiteTaxPV += ($pretaxTail * $regularTax - $tailTax.Tax) / $time
        $nol = $tailTax.Nol; $credit = $tailTax.Credit
        $terminalEbit *= 1 + $g
        $terminalInterest *= 1 + $g
    }
    $enterpriseToAllCommonClaims = $pv + $terminal / $df + $finiteTaxPV + $excess
    $awardIndex = 'ABCD'.IndexOf($ID)
    $claim = Get-AwardsClaim $enterpriseToAllCommonClaims $in.EarnoutShares[$awardIndex] (Get-Setting $Settings WarrantVol $in.WarrantVolatility)
    $unfloored = ($enterpriseToAllCommonClaims - $claim) / [decimal]$in.Shares
    return [pscustomobject]@{
        ID=$ID; Name=$Case.Name; P=$Case.P; Rows=$rows; Value=(Get-Max $unfloored 0); Unfloored=$unfloored;
        Excess=$excess; PVExplicit=$pv; PVTerminal=($terminal/$df); TerminalYear=$Case.Years+1;
        TerminalRevenue=$terminalRevenue; NOPAT=$nopat; TerminalNI=$terminalNI; TerminalInvestment=$terminalNetInvestment;
        TerminalBorrow=$terminalBorrow; TerminalOCF=$terminalCash; R=$R; ReinvestFraction=$g/$R; FiniteTaxPV=$finiteTaxPV; WarrantEarnoutClaim=$claim;
        OpenDebt=$bs.Debt; L=$bs.L; OpenAssets=$openAssets; OpenLiabilities=$openLiabilities; OpenEquity=$openBook;
        P5=$rows[4].Revenue; P10=$rows[9].Revenue
    }
}
function Get-Distress($Settings,[decimal]$Rate) {
    $grossRecovery = (Get-Sum $in.DistressAssets) - (Get-Sum $in.DistressClaims)
    $grossRecovery = Get-Setting $Settings Recovery $grossRecovery
    $df = [decimal]1
    for ($i=0; $i -lt $in.DistressYear; $i++) { $df *= 1+$Rate }
    $raw = $grossRecovery / $df / [decimal]$in.Shares
    return [pscustomobject]@{
        ID='E'; Name='Forced Restructuring'; P=$distressProbability; Value=(Get-Max $raw 0); Unfloored=$raw;
        Recovery=$grossRecovery
    }
}
function Invoke-Model($Settings,[decimal]$Rate,[switch]$NoBorrow,[switch]$HoldRatios) {
    foreach ($id in $cases.Keys) {
        Get-Forecast $id $cases[$id] $Settings $Rate -NoBorrow:$NoBorrow -HoldRatios:$HoldRatios
    }
    Get-Distress $Settings $Rate
}
function Get-Weighted($Results) {
    $sum = [decimal]0
    foreach ($result in $Results) { $sum += [decimal]$result.P * $result.Value }
    return $sum
}
if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne 100) { throw 'Known discount check failed.' }
if ((Get-Sum (@($cases.Values.P) + $distressProbability)) -ne 1) { throw 'Probabilities must total one.' }
if ((Get-Sum $in.Q4Mix) -ne ([decimal]$in.FY26Revenue - [decimal]$in.InterimRevenue)) { throw 'Quarter 4 stub fails guidance bridge.' }
if ([decimal]$in.BalanceAssets -ne ([decimal]$in.BalanceLiabilities + [decimal]$in.BookEquity)) { throw 'Filed opening balance fails.' }
$settings = @{}
if (!$Initial) { $settings = $in.Overrides.Clone() }
$base = @(Invoke-Model $settings $discountRate)
$minus = @(Invoke-Model $settings ($discountRate-[decimal]0.01))
$plus = @(Invoke-Model $settings ($discountRate+[decimal]0.01))
$without = @(Invoke-Model $settings $discountRate -NoBorrow)
$freeze = @(Invoke-Model $settings $discountRate -HoldRatios)
$ranked = @()
if (!$SkipRanges) {
    $ranked = @(foreach ($key in $in.Ranges.Keys) {
        $probe = $settings.Clone()
        $probe[$key] = [decimal]$in.Ranges[$key][0]
        $left = Get-Weighted @(Invoke-Model $probe $discountRate)
        $probe[$key] = [decimal]$in.Ranges[$key][1]
        $right = Get-Weighted @(Invoke-Model $probe $discountRate)
        [pscustomobject]@{Assumption=$key; Low=$in.Ranges[$key][0]; High=$in.Ranges[$key][1]; WeightedLow=$left; WeightedHigh=$right; Spread=[math]::Abs($right-$left)}
    })
    $ranked = @($ranked | Sort-Object Spread -Descending)
}
$opening = Get-LatestBalance
'Rate {0}; L {1:N9}; opening financing {2:N3}; invested capital {3:N3}' -f $discountRate,$opening.L,$opening.Debt,$opening.Invested
$oldIC = foreach ($i in 0..1) {
    [decimal]$in.PreviousTotalAssets[$i] - [decimal]$in.PreviousCashInvestments[$i] - [decimal]$in.PreviousStrategic[$i] -
    ([decimal]$in.PreviousLiabilities[$i] - [decimal]$in.PreviousWarrants[$i] - [decimal]$in.PreviousDebtLike[$i])
}
$oldAverage = ($oldIC[0] + $oldIC[1]) / [decimal]2
'FY25 historical operating ROIC {0:P2} on average capital {1:N3}; closing IC {2:N3}; FY25 ending-capital ROIC {3:P2}' -f ([decimal]$in.PriorEbit[1]/$oldAverage),$oldAverage,$oldIC[1],([decimal]$in.PriorEbit[1]/$oldIC[1])
'Operating assets {0:N3}, liabilities {1:N3}; excess {2:N3}; weighted {3:N4}' -f $opening.Assets,$opening.Liabilities,$base[0].Excess,(Get-Weighted $base)
for ($i=0; $i -lt $base.Count; $i++) {
    $x = $base[$i]
    '{0} {1} raw {2:N4} floor {3:N4}; sensitivities {4:N4} {5:N4} {6:N4} {7:N4}; P5 {8:N0} P10 {9:N0}; PV explicit {10:N2} TV {11:N2} tail tax {12:N2} warrants/earnout {13:N2}' -f $x.ID,$x.P,$x.Unfloored,$x.Value,$minus[$i].Value,$plus[$i].Value,$without[$i].Value,$freeze[$i].Value,$x.P5,$x.P10,$x.PVExplicit,$x.PVTerminal,$x.FiniteTaxPV,$x.WarrantEarnoutClaim
    if ($x.ID -ne 'E') {
        $last = $x.Rows[-1]
        'Terminal {0} growth {1:P2} margin {2:P2} capex {3:P2} DA {4:P2}: revenue {5:N2} NOPAT {6:N2} NI {7:N2} Inv {8:N2} Borrow {9:N2} OCF {10:N2}' -f $x.TerminalYear,$last.Growth,$last.Margin,($last.Capex/$last.Revenue),($last.DA/$last.Revenue),$x.TerminalRevenue,$x.NOPAT,$x.TerminalNI,$x.TerminalInvestment,$x.TerminalBorrow,$x.TerminalOCF
    }
}
$ranked | Format-Table Assumption,Low,High,@{L='WeightedLow';E={$_.WeightedLow.ToString('N4')}},@{L='WeightedHigh';E={$_.WeightedHigh.ToString('N4')}},@{L='Spread';E={$_.Spread.ToString('N4')}} -AutoSize
if (!$NoFiles) {
    $phase = 'final'
    if ($Initial) { $phase = 'initial' }
    $sensitivityRows = for ($i=0; $i -lt $base.Count; $i++) {
        [pscustomobject]@{
            ID=$base[$i].ID; Minus100bp=$minus[$i].Value; Plus100bp=$plus[$i].Value;
            NoBorrowing=$without[$i].Value; PreFade=$freeze[$i].Value
        }
    }
    $sensitivityRows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-$phase-sensitivities.csv")
    $base | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-$phase-values.csv")
    $base | Where-Object { $null -ne $_.Rows } | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-$phase-schedules.csv")
    if ($ranked.Count -gt 0) { $ranked | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-$phase-evidence-ranges.csv") }
}
