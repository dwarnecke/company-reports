param([switch]$Save)

$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot

# Source quantities in USD billions, except points, member counts and note prices.
# Treasury December 3 daily curve, Damodaran December 1 adjusted trailing payout.
[decimal]$riskFree = 0.0508
[decimal]$erp = 0.0462
[decimal]$r = $riskFree + $erp
[decimal]$g = 0.035
[decimal]$taxRate = 0.245
# September 2026 10-Q cover, earnings per share note, and consolidated balance sheet.
[decimal]$shareCount = ([decimal]120103250 + [decimal]121828000 - [decimal]120094000) / 1000000000
[decimal]$debtFiled = 0.949 + 11.555
[decimal]$equityFiled = 18.888
[decimal]$financingShare = $debtFiled / ($debtFiled + $equityFiled)
[decimal]$portfolioFiled = 6.935 + 18.174 + 0.606
[decimal]$claimStockFiled = 13.127
[decimal]$workingFiled = [decimal]2.865 + [decimal]11.635 - [decimal]9.390 - [decimal]0.316 - [decimal]0.270 - $claimStockFiled
[decimal]$propertyFiled = 2.070
[decimal]$otherFiled = 0.621 + 10.547 + 3.832 - 2.790
# Form 8-K November 17, exhibit 99.2, acceptance table. 2032/2029/2029/2030/2027/2027/2031.
$accepted = [decimal[]]@(0.248416,0.172052,0.388310,0.210634,0.238532,0.109877,0.198661)
$tenderPrices = [decimal[]]@(852.68,945.78,965.64,982.91,993.93,998.45,989.92)
# September Note 12 carrying value and November pre-tender face by series.
$tenderSeriesCarrying = [decimal[]]@(0.485,0.338,0.526,0.498,0.520,0.429,1.458)
$tenderSeriesFace = [decimal[]]@(0.487850,0.339623,0.528559,0.500000,0.520488,0.429283,1.500000)
[decimal]$dividend = 0.107
[decimal]$priorPeriodNI = -0.652
[decimal]$priorPeriodDA = 0.142
[decimal]$priorPeriodCapex = 0.096
[decimal]$putIncreaseToEquity = ([decimal]1.200 - [decimal]0.261) * (1 - $taxRate)
[decimal]$cash9Revenue = 121.670
[decimal]$premium9 = 115.244
[decimal]$cw9External = 4.880
[decimal]$q4PriorDays = 27 / [decimal]92
[decimal]$calendarWeight = $q4PriorDays / 4
[decimal]$gentiva = 0.750
[decimal]$probE = 0.02
$p5Anchors = @{A=175; B=145; C=200; D=120}
$p10Anchors = @{A=240; B=180; C=295; D=130}

# Read only the literal, forecast-driver assignments. No execution of valuation
# functions, no use of model rows in the computation. Outputs are compared afterward.
$tokenRef = $null
$errorRef = $null
$ast = [Management.Automation.Language.Parser]::ParseFile((Join-Path $here '02-model-dcf.ps1'), [ref]$tokenRef, [ref]$errorRef)
if ($errorRef.Count -ne 0) { throw 'Driver source did not parse.' }
foreach ($assignment in $ast.EndBlock.Statements) {
    if ($assignment -is [Management.Automation.Language.AssignmentStatementAst] -and $assignment.Left.Extent.Text -in @('$q4','$maRate','$plan')) {
        . ([scriptblock]::Create($assignment.Extent.Text))
    }
}
if ($plan.Count -ne 4 -or $maRate.Count -ne 10) { throw 'Forecast drivers missing.' }

function Divide-ByRate([decimal]$amount, [decimal]$rate, [int]$times) {
    for ($k=0; $k -lt $times; $k++) { $amount /= 1 + $rate }
    return $amount
}
function Mean-Time([decimal]$early, [decimal]$late, [decimal]$w) { return $late + ($early - $late) * $w }
function Get-Aggregates($year) {
    $covered = [decimal]$year.Individual + [decimal]$year.GroupMA + [decimal]$year.PDP + [decimal]$year.Medicaid + [decimal]$year.OtherPremium
    $outside = [decimal]$year.PExt + [decimal]$year.RxExt + [decimal]$year.HExt
    $inside = [decimal]$year.PInt + [decimal]$year.RxInt + [decimal]$year.HInt
    return @{
        Premium=$covered; External=$outside; Service=[decimal]$year.Service; Claims=([decimal]$year.MABenefits + [decimal]$year.OtherBenefits);
        Admin=[decimal]$year.InsAdmin; CenterWellProfit=($outside+$inside-[decimal]$year.CWCosts); Corporate=[decimal]$year.Corporate; DA=[decimal]$year.DA;
    }
}

function New-YearDrivers($profile,[int]$period,[decimal[]]$individualAdjustment) {
    $i = $period - 1
    $progress = $i / [decimal]9
    $mature = [Math]::Max([decimal]0, [Math]::Min([decimal]1,($i-2)/[decimal]4))
    $reset = [Math]::Min([decimal]1, $i/[decimal]4)
    $scale = [decimal]$maRate[$i] / [decimal]17950
    $people = [decimal]$profile.M[$i] + $individualAdjustment[$i]
    $retirees = Mean-Time $profile.GroupEnd $profile.Group $progress
    $pay = [decimal]$maRate[$i] * (1 - (1-[decimal]$profile.Price)*$reset) / 1000
    $groupPay = $pay * [decimal]0.878
    $star = [decimal]$profile.Star[$i] / 1000
    $maSales = $people*($pay+$star) + $retirees*($groupPay+[decimal]0.70*$star)
    $rxCover = (Mean-Time $profile.PDPEnd 3.8 $progress) * [decimal]2.78 * $scale
    $stateCover = (Mean-Time $profile.MedicaidEnd 1.7 $progress) * [decimal]8.05 * $scale
    $restCover = [decimal]2.43*$scale
    $premium = $maSales + $rxCover + $stateCover + $restCover
    $military = [decimal]1.06*$scale
    $medCost = [decimal]$profile.MB[$i]
    $claimsExpense = $people*$pay*$medCost + $retirees*$groupPay*($medCost-[decimal]0.006) + $rxCover*[decimal]0.947 + $stateCover*[decimal]0.919 + $restCover*[decimal]0.78
    $adminExpense = $premium * ((Mean-Time $profile.AdminEnd $profile.Admin $progress)+$mature*[decimal]0.001) + [decimal]1.14*$scale + [decimal]0.95*$military

    $outsideUse = [decimal]$profile.Exp[$i] * $scale
    $insideUse = ($people+$retirees)*$scale/[decimal]6.77
    $outsideRevenue = ([decimal]0.315*12.6 + [decimal]17.5*[decimal]0.110 + [decimal]0.175*8)*$outsideUse
    $clinic = [decimal]3.969*$outsideUse + [decimal]4.940*$insideUse
    $pharmacy = [decimal]1.925*$outsideUse + [decimal]13.184*$insideUse*([decimal]0.96+[decimal]0.06*$progress)
    $homeServices = [decimal]1.400*$outsideUse + [decimal]2.187*$insideUse
    $platformProfit = $clinic*(Mean-Time $profile.ClinicEnd $profile.Clinic $progress) + $pharmacy*[decimal]0.081 + $homeServices*[decimal]0.076 - ($clinic+$pharmacy+$homeServices)*$mature*[decimal]0.005
    return @{Premium=$premium; External=$outsideRevenue; Claims=$claimsExpense; Service=$military; Admin=$adminExpense;
        CenterWellProfit=$platformProfit; Corporate=[decimal]0.91*$scale;
        DA=($premium+$outsideRevenue+$military)*([decimal]0.0048+[decimal]0.0002*$progress)}
}

function Measure-Outcome($id,[decimal]$rate,[bool]$borrowEnabled,[bool]$freezeRatios,[string[]]$findings) {
    $profile = $plan[$id]
    $f = if ($borrowEnabled) { $financingShare } else { [decimal]0 }
    $rc = if ($id -eq 'C' -and 'F3' -notin $findings) { [decimal]0.115 } else { $rate }
    $shift = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    if ('F2' -in $findings -and $id -ne 'B') { $shift = $adjustments[$id] }
    $q = Get-Aggregates $q4
    $couponClean = [decimal]0
    $tenderFace = [decimal]0
    $estimatedCarrying = [decimal]0
    for ($j=0;$j -lt $accepted.Count;$j++) {
        $tenderFace += $accepted[$j]
        $couponClean += $accepted[$j]*$tenderPrices[$j]/1000
        $estimatedCarrying += $accepted[$j]*$tenderSeriesCarrying[$j]/$tenderSeriesFace[$j]
    }
    # Reproduce the rounded clean cash input before testing the book approximation.
    $tenderCash = [decimal]1.500
    $principalRemoved = if ('F1' -in $findings) { $estimatedCarrying } else { $tenderFace }
    $beginningDebt = $debtFiled - $principalRemoved
    $portfolio = $portfolioFiled + $priorPeriodNI + $priorPeriodDA - $priorPeriodCapex - $dividend - $tenderCash
    $working = $workingFiled + $dividend
    $claimsPayable = $claimStockFiled
    $netPlant = $propertyFiled + $priorPeriodCapex - $priorPeriodDA
    $otherAssets = $otherFiled + $putIncreaseToEquity
    $openingEq = $equityFiled + $principalRemoved - $tenderCash + $putIncreaseToEquity + $priorPeriodNI
    $equity = $openingEq
    if ([Math]::Abs($portfolio+$working+$netPlant+$otherAssets-$beginningDebt-$equity) -gt [decimal]0.000000000001) { throw 'Opening discrepancy.' }
    $lastPremium = $premium9 + $q.Premium
    $lastExternal = $cw9External + $q.External
    $losses = [decimal]0
    $rows = [Collections.Generic.List[object]]::new()
    $ownerPV = [decimal]0
    $prior = $null
    for ($p=1;$p -le 10;$p++) {
        $fresh = New-YearDrivers $profile $p $shift
        $year = @{}
        foreach ($field in $fresh.Keys) {
            if ($p -eq 1) { $year[$field] = (1-$calendarWeight)*$fresh[$field]+$q4PriorDays*$q[$field] }
            else { $year[$field] = Mean-Time $prior[$field] $fresh[$field] $calendarWeight }
        }
        $yieldEarned = [decimal]0.04*$portfolio
        if ($p -eq 1) {
            $year.Claims -= [decimal]1.38*$q4PriorDays
            $yieldEarned = (1-$calendarWeight)*$yieldEarned + $q4PriorDays*[decimal]$q4.InvestYield
        }
        $prior = $fresh
        $revenue = $year.Premium + $year.External + $year.Service + $yieldEarned
        $ebit = $revenue + $year.CenterWellProfit - $year.External - $year.Claims - $year.Admin - $year.Corporate - $year.DA
        $transition = ($p-1)/[decimal]9
        $capex = $revenue*(Mean-Time $profile.CapexEnd $profile.Capex $transition)
        $depreciation = $year.DA
        $claimsEnd = $year.Claims*[decimal]0.09
        $workingEnd = $year.Premium*[decimal]0.028-$claimsEnd
        if ($freezeRatios -and $p -gt 5) {
            $five = $rows[4]
            $multiple = $revenue/$five.Revenue
            $ebit = $multiple*$five.EBIT
            $capex = $multiple*$five.Capex
            $depreciation = $multiple*$five.DA
            $workingEnd = $multiple*$five.Working
        }
        $deltaWorking = $workingEnd-$working
        $movementPremium = $year.Premium-$lastPremium
        $reserveBuffer = $movementPremium*([decimal]0.085+[decimal]$profile.RegAdd)
        if ($movementPremium -lt 0) { $reserveBuffer /= 2 }
        $deltaPortfolio = $reserveBuffer + [decimal]0.85*($claimsEnd-$claimsPayable)
        $deltaOther = [decimal]$profile.JV*(1-[decimal]0.35*$transition)+[decimal]0.15*[Math]::Max([decimal]0, $year.External-$lastExternal)
        if ($p -eq 1) { $deltaOther -= $gentiva }
        $investment = $capex-$depreciation+$deltaWorking+$deltaPortfolio+$deltaOther
        $issuance = $investment*$f
        $interest = $beginningDebt*[decimal]$profile.DebtRate
        $beforeTax = $ebit-$interest
        $outsideCost = [decimal]0.058*(1-[decimal]0.55*$transition) + [decimal]0.01*[Math]::Max([decimal]0,$year.CenterWellProfit)
        $taxApplied = [decimal]0
        if ($beforeTax -lt 0) { $losses += (-$beforeTax)*[decimal]0.60 }
        if ($beforeTax -gt 0) {
            $used = [Math]::Min($losses,$beforeTax*[decimal]0.80)
            $losses -= $used
            $credit = if ($p -le 3) { [decimal]$profile.NOL } else { [decimal]0 }
            $taxApplied = [Math]::Max([decimal]0, ($beforeTax-$used)*$taxRate-$credit)
        }
        $profit = $beforeTax-$taxApplied-$outsideCost
        $owner = $profit+$depreciation-$capex-$deltaWorking-$deltaOther-$deltaPortfolio+$issuance
        $present = Divide-ByRate $owner $rate $p
        $ownerPV += $present

        $netPlant += $capex-$depreciation
        $portfolio += $deltaPortfolio
        $otherAssets += $deltaOther
        $equity += $profit-$owner
        $beginningDebt += $issuance
        $sumCap = $netPlant+$portfolio+$otherAssets+$workingEnd
        $residual = $sumCap-$beginningDebt-$equity
        if ([Math]::Abs($residual) -gt [decimal]0.000000000001) { throw "$id $p unbalanced." }
        $rows.Add([pscustomobject]@{ID=$id; P=$p; Revenue=$revenue; Premium=$year.Premium; External=$year.External; Claims=$year.Claims; Admin=$year.Admin; EBIT=$ebit;
                NetIncome=$profit; Interest=$interest; Tax=$taxApplied; OtherCharge=$outsideCost; DA=$depreciation; Capex=$capex; ChangesWC=$deltaWorking;
                OtherInvestment=$deltaPortfolio+$deltaOther; NetInvestment=$investment; Issue=$issuance; Owner=$owner; PV=$present; Working=$workingEnd;
                Book=$sumCap; Debt=$beginningDebt; Equity=$equity; Portfolio=$portfolio; NetPropertyAndAmortization=$netPlant; OtherAssets=$otherAssets; Residual=$residual})
        $lastPremium = $year.Premium
        $lastExternal = $year.External
        $working = $workingEnd
        $claimsPayable = $claimsEnd
    }
    $tr = $rows[9].Revenue*(1+$g)
    $tEBIT = $rows[9].EBIT*(1+$g)
    $nopat = $tEBIT*(1-$taxRate)
    $newCap = $nopat*$g/$rc
    $terminalPretax = $tEBIT-$beginningDebt*[decimal]$profile.DebtRate
    $terminalNet = $terminalPretax-[Math]::Max([decimal]0,$terminalPretax*$taxRate)-$rows[9].OtherCharge*(1+$g)
    $terminalOwner = $terminalNet-$newCap*(1-$f)
    $pvTerminal = Divide-ByRate ($terminalOwner/($rate-$g)) $rate 10
    $raw = ($pvTerminal+$ownerPV)/$shareCount
    return [pscustomobject]@{ID=$id; Name=$profile.Name; P=[decimal]$profile.P; Value=[Math]::Max([decimal]0,$raw); Raw=$raw; Rows=$rows;
        EquityAtStart=$openingEq; TenderFace=$tenderFace; CashConsideration=$couponClean; RetiredBook=$estimatedCarrying;
        R=$rc; TerminalRevenue=$tr; TerminalEBIT=$tEBIT; NOPAT=$nopat; TerminalInvestment=$newCap; TerminalNI=$terminalNet; TerminalOwner=$terminalOwner;
        PVTerminal=$pvTerminal; PVOwner=$ownerPV}
}

# F2 adjustments are finalized from management's own remarks before any estimate lookup.
$adjustments = @{
    A=[decimal[]]@(0.60,0.43,0.27,0.10,0,0,0,0,0,0)
    C=[decimal[]]@(0.55,0.42,0.27,0.10,0,0,0,0,0,0)
    D=[decimal[]]@(0.60,0.43,0.27,0.10,0,0,0,0,0,0)
}

function Measure-Set([string[]]$corrections,[decimal]$rate,[bool]$borrow,[bool]$freeze) {
    $set = @(foreach ($id in $plan.Keys) { Measure-Outcome $id $rate $borrow $freeze $corrections })
    $rawE = (Divide-ByRate ($set[0].EquityAtStart-[decimal]0.063-[decimal]10.547-[decimal]2.8-[decimal]5.5-[decimal]2.0) $rate 3)/$shareCount
    $set += [pscustomobject]@{ID='E'; Name='Capital Restructuring'; P=$probE; Value=[Math]::Max([decimal]0,$rawE); Raw=$rawE}
    return $set
}
function Get-PrintedTotal($set) {
    [decimal]$value = 0
    [decimal]$weights = 0
    foreach ($row in $set) { $value += [Math]::Round($row.Value,2)*$row.P; $weights += $row.P }
    if ([Math]::Abs($weights-1) -gt [decimal]0.000000001) { throw 'Bad probabilities.' }
    return [Math]::Round($value,2)
}
if ((Divide-ByRate 1 0.25 2) -ne [decimal]0.64) { throw 'Decimal test failed.' }

$before = Measure-Set @() $r $true $false
$one = Measure-Set @('F1') $r $true $false
$two = Measure-Set @('F1','F2') $r $true $false
$allCorrections = @('F1','F2','F3')
$after = Measure-Set $allCorrections $r $true $false
$less = Measure-Set $allCorrections ($r-[decimal]0.01) $true $false
$more = Measure-Set $allCorrections ($r+[decimal]0.01) $true $false
$noNewDebt = Measure-Set $allCorrections $r $false $false
$frozen = Measure-Set $allCorrections $r $true $true

# Outside the valuation path, read published model outputs to verify independent computation.
$published = Import-Csv -LiteralPath (Join-Path $here '02-model-values-final.csv')
$printed = @(396.20,83.66,679.20,63.77,0)
$audit = @(for ($j=0;$j -lt 5;$j++) {
    if ([Math]::Abs([decimal]$published[$j].Value-$before[$j].Value) -gt [decimal]0.00001) { throw "Independent rebuild discrepancy for $($before[$j].ID)." }
    if ([Math]::Round($before[$j].Value,2) -ne [decimal]$printed[$j]) { throw 'Published rounding discrepancy.' }
    [pscustomobject]@{ID=$before[$j].ID; Name=$before[$j].Name; Probability=$before[$j].P; Model=$printed[$j]; Recomputed=[Math]::Round($before[$j].Value,2);
        AfterF1=[Math]::Round($one[$j].Value,2); AfterF2=[Math]::Round($two[$j].Value,2); Final=[Math]::Round($after[$j].Value,2);
        Minus100=[Math]::Round($less[$j].Value,2); Plus100=[Math]::Round($more[$j].Value,2); NoBorrow=[Math]::Round($noNewDebt[$j].Value,2); PreFade=[Math]::Round($frozen[$j].Value,2)}
})
$history = Import-Csv -LiteralPath (Join-Path $here '02-model-schedules-final.csv')
foreach ($case in $before) {
    foreach ($yr in $case.Rows) {
        $comparison = $history | Where-Object { $_.ID -eq $yr.ID -and [int]$_.Period -eq $yr.P }
        foreach ($pair in @(@('Revenue','Revenue'),@('NetIncome','NI'),@('Owner','OCF'),@('Book','IC'),@('PV','PV'))) {
            if ([Math]::Abs([decimal]$comparison.($pair[1])-$yr.($pair[0])) -gt [decimal]0.000001) { throw "Annual rebuild discrepancy for $($yr.ID) $($yr.P) $pair." }
        }
    }
}
$totals = [pscustomobject]@{Original=(Get-PrintedTotal $before); F1=(Get-PrintedTotal $one); F2=(Get-PrintedTotal $two); F3=(Get-PrintedTotal $after)}
$terminal = $after | Select-Object ID,R,TerminalRevenue,TerminalEBIT,NOPAT,TerminalInvestment,TerminalNI,TerminalOwner,PVTerminal,PVOwner,Raw
$audit | Format-Table -AutoSize
$totals | Format-List
'Tender face {0:N6}; clean cash {1:N6}; pro-rata book {2:N6}; L {3:P5}.' -f $before[0].TenderFace, $before[0].CashConsideration, $before[0].RetiredBook, $financingShare
$terminal | Format-Table -AutoSize
if ($Save) {
    $audit | Export-Csv -LiteralPath (Join-Path $here '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
    $totals | Export-Csv -LiteralPath (Join-Path $here '03-refute-bridge.csv') -NoTypeInformation -Encoding UTF8
    $terminal | Export-Csv -LiteralPath (Join-Path $here '03-refute-terminal.csv') -NoTypeInformation -Encoding UTF8
    $after | Where-Object { $_.ID -ne 'E' } | ForEach-Object { $_.Rows } | Export-Csv -LiteralPath (Join-Path $here '03-refute-schedules.csv') -NoTypeInformation -Encoding UTF8
}
