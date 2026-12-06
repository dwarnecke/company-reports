
param([switch]$Export)
$ErrorActionPreference = 'Stop'

# USD billions. Filed inputs are from QXO September 2026 10-Q, Notes 2, 5, 7, 10, 11 and cover.
$debt = [decimal]9.100 + [decimal]0.192
$minimum = [decimal]0.300
$work = [decimal]2.817 + [decimal]2.542 + [decimal]0.629 + [decimal]0.210 - [decimal]1.743 -
    ([decimal]1.252 - [decimal]0.124 - [decimal]0.006)
$plant = [decimal]1.240
$intangibles = [decimal]14.536 + [decimal]10.767 - [decimal]2.422
$other = [decimal]1.119 - [decimal]1.107 + [decimal]0.082 - [decimal]0.026 - [decimal]0.153
$latestCapital = $minimum + $work + $plant + $intangibles + $other
$leverage = $debt / $latestCapital
$ablDeferredFees = [decimal]0.013
$bridge = [decimal]0.528 + [decimal]0.325 + [decimal]0.160 - [decimal]0.113 - [decimal]0.066 -
    [decimal]0.042 - [decimal]0.016
$excess = $bridge - $minimum - [decimal]0.120
$beginWC = $work - [decimal]0.160
$beginPlant = $plant + [decimal]0.042 - [decimal]0.060
$shares = [decimal]1.039958653 + [decimal]0.042 + [decimal]0.032 + [decimal]0.033
$riskFree = [decimal]0.0508
$baseRate = $riskFree + [decimal]0.0462
$g = [decimal]0.0325
$taxRate = [decimal]0.25
$pa = [decimal]1 * [decimal]0.09
$pc = [decimal]3 * [decimal]0.0475
$pb = [decimal]0.575 * [decimal]0.055
$seriesBDates = @('2027-02-15','2027-05-15','2027-08-15','2027-11-15','2028-02-15','2028-05-15')
$valuation = [datetime]'2026-12-04'
$quarterDays = ([datetime]'2027-01-01' - [datetime]'2026-10-01').Days
$daysLeft = ([datetime]'2026-12-31' - $valuation).Days
$stub = [decimal]$daysLeft / $quarterDays
$cycle = [decimal[]]@(0,0,0.48,1,0,0,0,0,0,0)
. (Join-Path $PSScriptRoot '03-refute-driver-inputs.ps1')
if ([Math]::Round([decimal]100 / ([decimal]1.1 * [decimal]1.1),4) -ne [decimal]82.6446) {
    throw 'Two-year control failed'
}

# Invert the common claim using active strike regions instead of the original bisection.
function Convert-Common([decimal]$Available,[decimal]$PriorA,[decimal]$PriorC) {
    $claims = @(
        @{ Units=[decimal]0.219; Strike=$PriorA/[decimal]0.219 }
        @{ Units=[decimal]0.129; Strike=$PriorC/[decimal]0.129 }
        @{ Units=[decimal]0.1095; Strike=[decimal]4.566 }
        @{ Units=[decimal]0.05475; Strike=[decimal]6.849 }
        @{ Units=[decimal]0.05475; Strike=[decimal]13.698 }
    ) | Sort-Object { $_.Strike }
    $denominator = $shares
    $numerator = $Available
    foreach ($claim in $claims) {
        if ($numerator/$denominator -le $claim.Strike) { break }
        $denominator += $claim.Units
        $numerator += $claim.Strike*$claim.Units
    }
    return $numerator/$denominator
}

function Get-Tax([decimal]$EBIT,[decimal]$DA,[decimal]$Interest,[hashtable]$Pool) {
    $deductible = [Math]::Min(($Interest+$Pool.Interest),[Math]::Max([decimal]0,($EBIT+$DA)*[decimal]0.30))
    $Pool.Interest += $Interest-$deductible
    $taxable = $EBIT-$deductible
    if ($taxable -lt 0) { $Pool.Loss -= $taxable; return [decimal]0 }
    $useLoss = [Math]::Min($Pool.Loss,$taxable*[decimal]0.80)
    $Pool.Loss -= $useLoss
    $tax = ($taxable-$useLoss)*$taxRate
    $useCredit = [Math]::Min($Pool.Credit,$tax)
    $Pool.Credit -= $useCredit
    return $tax-$useCredit
}

function Measure-Outcome([string]$ID,[int]$Revision,[decimal]$Rate,[bool]$NoNewDebt,[bool]$Hold) {
    $case = $cases[$ID]
    $factor = [decimal]1
    if ($ID -eq 'D') {
        foreach ($i in 1..5) { $factor *= 1+$Rate }
        $netSale = [decimal]1.25 * [decimal]6.5 + [decimal]0.30 - [decimal]0.45
        $raw = ($netSale - $debt - [decimal]4)/($factor*$shares)
        return [pscustomobject]@{ID=$ID;Name=$case.Name;Probability=$case.Prob;Raw=$raw;Value=[decimal]0
            Sale=$netSale;Recovery=[decimal]0}
    }
    $excludedFee = if ($Revision -ge 5) { $ablDeferredFees } else { [decimal]0 }
    $operatingOther = $other-$excludedFee
    $pctDebt = if ($NoNewDebt) { [decimal]0 } else { $debt/($latestCapital-$excludedFee) }
    $tax = @{ Loss=[decimal]0.14; Interest=[decimal]0.05; Credit=[decimal]0.0003 }
    $fixed = $beginPlant
    $bought = $intangibles
    $balanceDebt = $debt
    $oldWC = $beginWC
    $oldCash = $minimum
    $preferredCapital = [decimal]4.575
    $equity = $beginPlant+$intangibles+$beginWC+$minimum+$operatingOther-$balanceDebt-$preferredCapital
    $path = @{}
    $previousRevenue = [decimal]0
    $ownerPV = [decimal]0
    $couponPVA = [decimal]0
    $couponPVC = [decimal]0
    $rows = foreach ($period in 1..10) {
        $k = $period-1
        $shock = $cycle[$k]
        $addSales = [decimal]$case.Acq[$k]
        $deal = $addSales * $(if ($ID -eq 'B') { [decimal]1.001 } else { [decimal]1.30 })
        $spread = [decimal]0.0165*$case.MarginWeight*$synergyRamp[$k]-$case.Erosion*$erosionRamp[$k]
        $recoup = [decimal]0.014*$synergyRamp[$k]*$(if ($ID -eq 'C') { [decimal]0.15 } else { [decimal]1 })
        $measure = foreach ($segment in $groupOrder) {
            $x = $lines[$segment]
            $series = switch ($segment) {
                Roof { $case.RoofV }
                Insulation { $case.InsV }
                Lumber { $case.LumV }
                Software { @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01) }
            }
            $price = [decimal]$case.Price[$k]
            if ($segment -eq 'Lumber') {
                if ($period -eq 3) { $price -= [decimal]0.05 }
                if ($period -eq 5) { $price += [decimal]0.05 }
            }
            if ($period -eq 1) {
                $path[$segment] = @{ Trend=$x.FY27+$stub*($x.Q4-$x.FY27*$x.Q4Share); Cohorts=[decimal]0 }
            } else {
                $path[$segment].Trend *= (1+[decimal]$series[$k])*(1+$price)
                $path[$segment].Cohorts *= [decimal]1.015*(1+[decimal]$case.Price[$k])
            }
            $state = $path[$segment]
            if ($period -eq 2) { $state.Peak = $state.Trend }
            $disruption = [decimal]1
            if ($segment -ne 'Software') {
                if ($shock) {
                    $depth = [decimal]0.09 + [decimal]0.24*$x.NewBuild
                    $disruption = 1-$shock+$shock*$state.Peak*(1-$depth)/$state.Trend
                }
                if ($period -eq 5) { $disruption = [decimal]0.95 }
            }
            $exit = [decimal]$case.Loss[$k]*$x.Lost
            $addition = $addSales*$x.Mix
            $owned = ($state.Trend-$exit)*$disruption
            $normal = $state.Trend-$exit+$state.Cohorts+$addition/2
            $sales = $normal*$disruption
            $state.Cohorts += $addition
            $materials = $sales*($x.Mat-[decimal]0.62*$spread)
            $variable = $materials+$sales*($x.Crew+$x.Freight-[decimal]0.10*$spread)
            $local = ($sales*[decimal]0.64+$normal*[decimal]0.36)*($x.Branch+$x.Support-[decimal]0.28*$spread)
            $dep = $sales*($x.Dep+[decimal]0.001*[Math]::Min([decimal]1,([decimal]$k/6)))
            $capexAddition = switch ($ID) {
                A { [decimal]0.004 }
                B { [decimal]0.0015 }
                C { [decimal]0 }
            }
            if ($period -ge 9) { $capexAddition *= [decimal]0.45 }
            [pscustomobject]@{ Segment=$segment; Sales=$sales; Organic=$owned; Cost=$variable+$local; DA=$dep
                Capex=$sales*($x.Capex+$capexAddition); AR=$sales*(($x.AR+4*$shock)/[decimal]365-$recoup*[decimal]0.32)
                Inventory=$materials*[Math]::Max([decimal]0,(($x.Inv+9*$shock)/[decimal]365-$recoup*[decimal]0.70))
                Rebates=$sales*$x.Reb; Prepaid=$sales*$x.Pre; AP=$materials*$x.AP/[decimal]365; Accrued=$sales*$x.Acc }
        }
        $totals = @{}
        foreach ($key in @('Sales','Organic','Cost','DA','Capex','AR','Inventory','Rebates','Prepaid','AP','Accrued')) {
            $totals[$key] = [decimal]0
            foreach ($line in $measure) { $totals[$key] += $line.$key }
        }
        $sales = $totals.Sales
        $corporate = $sales*([decimal]0.018-[decimal]0.10*$spread)
        $integration = $sales*$setupCost[$k]+$deal*[decimal]0.025
        $sbc = $sales*[decimal]0.008+$(if ($period -eq 1) { [decimal]0.040 } else { [decimal]0 })
        $ebit = $sales-$totals.Cost-$corporate-$integration-$sbc-$totals.DA
        if ($Hold -and $period -gt 8) {
            $multiple = $sales/$anchored.Revenue
            $ebit = $multiple*$anchored.EBIT
            foreach ($bucket in @('Capex','DA','AR','Inventory','Rebates','Prepaid','AP','Accrued')) {
                $totals[$bucket] = $multiple*$anchored.$bucket
            }
        }
        $da = $totals.DA
        $capex = $totals.Capex
        $wc = $totals.AR+$totals.Inventory+$totals.Rebates+$totals.Prepaid-$totals.AP-$totals.Accrued
        $coupon = [decimal]0.0637+($riskFree+[decimal]0.0125+$case.ExtraRefi-[decimal]0.0637)*$refiRamp[$k]
        $interest = $coupon*$balanceDebt
        $cashTax = Get-Tax $ebit $da $interest $tax
        $payB = switch ($period) {1 {$pb} 2 {$pb*[decimal]0.45} default {[decimal]0}}
        if ($Revision -ge 2) {
            $payB = [decimal]0
            foreach ($date in $seriesBDates) {
                if ([datetime]$date -gt $valuation.AddYears($period-1) -and [datetime]$date -le $valuation.AddYears($period)) {
                    $payB += $pb/4
                }
            }
        }
        $prefPay = $pa+$pc+$payB
        $ni = $ebit-$interest-$cashTax-$prefPay
        $cash = $minimum*[Math]::Max([decimal]1,$sales/[decimal]18)
        $dealWC = [decimal]0.15*$addSales
        $dealPlant = [decimal]0.04*$addSales
        $deltaWC = $wc-$oldWC-$dealWC
        $otherInvest = $deal+$cash-$oldCash
        $invest = $capex-$da+$deltaWC+$otherInvest
        $raise = $pctDebt*$invest
        $owner = $ni+$da-$capex-$deltaWC-$otherInvest+$raise
        $balanceDebt += $raise
        $fixed += $capex-$da+$dealPlant
        $bought += $deal-$dealWC-$dealPlant
        $equity += $ni-$owner
        if ($period -eq 2) { $preferredCapital -= [decimal]0.575; $equity += [decimal]0.575 }
        $capital = $cash+$wc+$fixed+$bought+$operatingOther
        $errorMagnitude = [Math]::Abs($capital-$balanceDebt-$preferredCapital-$equity)
        if ($errorMagnitude -gt [decimal]0.000000001) { throw "$ID period $period balance error $errorMagnitude" }
        $factor *= 1+$Rate
        $ownerPV += $owner/$factor
        $couponPVA += $pa/$factor
        $couponPVC += $pc/$factor
        $growth = if ($previousRevenue) { $sales/$previousRevenue-1 }
        $row = [pscustomobject]@{Period=$period; YearEnding=$valuation.AddYears($period).ToString('yyyy-MM-dd')
            Revenue=$sales; Growth=$growth; Roof=$measure[0].Sales; Insulation=$measure[1].Sales
            Lumber=$measure[2].Sales; Software=$measure[3].Sales; Organic=$totals.Organic; YearCloseDeal=$deal
            COGSAndBranches=$totals.Cost; Corporate=$corporate; Integration=$integration; SBC=$sbc
            EBITDA=$ebit+$da; EBIT=$ebit; Margin=$ebit/$sales; NetIncome=$ni; Preferences=$prefPay
            Interest=$interest; Rate=$coupon; Tax=$cashTax; NOL=$tax.Loss; InterestCarry=$tax.Interest; Credit=$tax.Credit
            DA=$da; Capex=$capex; AR=$totals.AR; Inventory=$totals.Inventory; Rebates=$totals.Rebates
            Prepaid=$totals.Prepaid; AP=$totals.AP; Accrued=$totals.Accrued; WC=$wc; WCInvest=$deltaWC
            OtherInvest=$otherInvest; TotalInvest=$invest; NewDebt=$raise; OwnerCF=$owner; Discount=$factor
            PV=$owner/$factor; Cash=$cash; Plant=$fixed; AcqCapital=$bought; Other=$operatingOther; Capital=$capital
            Debt=$balanceDebt; PreferredCapital=$preferredCapital; ResidualEquity=$equity; BalanceError=$errorMagnitude}
        if ($period -eq 8) { $anchored = $row }
        $oldWC = $wc; $oldCash = $cash; $previousRevenue = $sales
        $row
    }
    $last = $rows[-1]
    $return = if ($ID -eq 'C') { $Rate } else { [decimal]0.115 }
    $year11EBIT = $last.EBIT*(1+$g)
    $year11DA = $last.DA*(1+$g)
    $year11NOPAT = $year11EBIT*(1-$taxRate)
    $year11Invest = $g/$return*$year11NOPAT
    $year11Borrow = $pctDebt*$year11Invest
    $year11Interest = $last.Debt*$last.Rate
    $baseTerminalTax = ($year11EBIT-[Math]::Min($year11Interest,($year11EBIT+$year11DA)*[decimal]0.30))*$taxRate
    $year11Tax = $baseTerminalTax
    $year11NI = $year11EBIT-$year11Interest-$year11Tax-$pa-$pc
    $year11Owner = $year11NI-$year11Invest+$year11Borrow
    $gordon = $year11Owner/($Rate-$g)
    $tailFixed = [decimal]0
    $tailDebt = [decimal]0
    $tailCarry = [decimal]0
    $couponDivisor = $Rate-$g
    if ($Revision -ge 1) {
        $couponDivisor = $Rate
        $tailFixed = ($pa+$pc)*(1/($Rate-$g)-1/$Rate)
    }
    if ($Revision -ge 3) {
        # Verify the Gordon operating anchor with a rolled debt balance and the same opening-debt tax rule.
        $tailFactor = [decimal]1
        $earningsScale = [decimal]1
        $tailBalance = $last.Debt
        $pool = $tax.Clone()
        foreach ($i in 1..420) {
            $tailFactor *= 1+$Rate
            $runInterest = $tailBalance*$last.Rate
            $runEbit = $year11EBIT*$earningsScale
            $runDA = $year11DA*$earningsScale
            $taxWithoutCarry = ($runEbit-[Math]::Min($runInterest,($runEbit+$runDA)*[decimal]0.30))*$taxRate
            $gordonTax = $baseTerminalTax*$earningsScale
            $tailDebt += (($year11Interest*$earningsScale-$runInterest)+($gordonTax-$taxWithoutCarry))/$tailFactor
            if ($Revision -ge 4) {
                $actualTax = Get-Tax $runEbit $runDA $runInterest $pool
                $tailCarry += ($taxWithoutCarry-$actualTax)/$tailFactor
                if ($i -eq 1) { $year11Tax = $actualTax }
            }
            $tailBalance += $year11Borrow*$earningsScale
            $earningsScale *= 1+$g
        }
    }
    $terminal = $gordon+$tailFixed+$tailDebt+$tailCarry
    $couponPVA += $pa/$couponDivisor/$factor
    $couponPVC += $pc/$couponDivisor/$factor
    $available = $ownerPV+$terminal/$factor+$excess
    $raw = Convert-Common $available $couponPVA $couponPVC
    [pscustomobject]@{ID=$ID;Name=$case.Name;Probability=$case.Prob;Raw=$raw;Value=[Math]::Max([decimal]0,$raw)
        OwnerPV=$ownerPV;TerminalPV=$terminal/$factor;ClaimCost=$available-$raw*$shares;Rows=$rows
        R=$return;Year11Revenue=$last.Revenue*(1+$g);Year11EBIT=$year11EBIT;Year11NOPAT=$year11NOPAT
        Year11Interest=$year11Interest;Year11Tax=$year11Tax;Year11NI=$year11NI+$baseTerminalTax-$year11Tax
        Year11Invest=$year11Invest;Year11Borrow=$year11Borrow;Year11Debt=$last.Debt+$year11Borrow
        Year11FCFE=$year11Owner+$baseTerminalTax-$year11Tax;Gordon=$gordon;FixedCorrection=$tailFixed
        DebtCorrection=$tailDebt;CarryCorrection=$tailCarry;Terminal=$terminal;DebtAtScale=$year11Borrow/$g}
}

$all = foreach ($stage in 0..5) {
    foreach ($id in $cases.Keys) {
        $outcome = Measure-Outcome $id $stage $baseRate $false $false
        $outcome | Add-Member -NotePropertyName Revision -NotePropertyValue $stage -PassThru
    }
}
$lastSet = @($all | Where-Object Revision -eq 5)
$sensitivityRows = foreach ($id in $cases.Keys) {
    [pscustomobject]@{ID=$id;Minus=(Measure-Outcome $id 5 ($baseRate-[decimal]0.01) $false $false).Value
        Plus=(Measure-Outcome $id 5 ($baseRate+[decimal]0.01) $false $false).Value
        NoBorrow=(Measure-Outcome $id 5 $baseRate $true $false).Value
        Hold=(Measure-Outcome $id 5 $baseRate $false $true).Value}
}
$sums = foreach ($stage in 0..5) {
    $probability = [decimal]0; $weighted = [decimal]0; $printed = [decimal]0
    foreach ($result in $all | Where-Object Revision -eq $stage) {
        $probability += $result.Probability
        $weighted += $result.Value*$result.Probability
        $printed += [Math]::Round($result.Value,2,[MidpointRounding]::AwayFromZero)*$result.Probability
    }
    if ([Math]::Abs($probability-1) -gt [decimal]0.000000001) { throw 'Probability sum' }
    [pscustomobject]@{Revision=$stage;Weighted=$weighted;WeightedPrinted=$printed;ProbabilitySum=$probability}
}
$control = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
foreach ($prior in $control) {
    $check = $all | Where-Object { $_.Revision -eq 0 -and $_.ID -eq $prior.ID }
    if ([Math]::Abs($check.Raw-[decimal]$prior.Raw) -gt [decimal]0.000000001) {
        throw "Independent base difference $($prior.ID) $($check.Raw) versus $($prior.Raw)"
    }
}
"R=$baseRate; shares=$shares; L=$($debt/($latestCapital-$ablDeferredFees)); cap=$($latestCapital-$ablDeferredFees); excess=$excess; 2026 stub=$daysLeft/$quarterDays"
$all | Format-Table Revision,ID,Probability,Raw,Value,OwnerPV,TerminalPV,ClaimCost -AutoSize
$sums | Format-Table -AutoSize
$sensitivityRows | Format-Table -AutoSize

if ($Export) {
    $all | Select-Object * -ExcludeProperty Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-valuation.csv') -NoTypeInformation
    foreach ($outcome in $lastSet | Where-Object ID -ne 'D') {
        $outcome.Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$($outcome.ID).csv") -NoTypeInformation
    }
    $sensitivityRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
    $sums | Export-Csv (Join-Path $PSScriptRoot '03-refute-weighted.csv') -NoTypeInformation
}


