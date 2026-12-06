[CmdletBinding()]
param([switch]$Export)
$ErrorActionPreference = 'Stop'
# Read only previously recorded operating inputs, never the valuation program or schedules.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$asOf = [datetime]'2026-12-04'
$discount = .0508d + .0462d
$growthRate = .02d
$common = (97000813d + 1976199d + 5179d) / 1000000d
if ($common -ne $Shares) { throw 'Share count does not match the filings.' }
$sepLiquid = 192.027d + 2080.521d + 4.021d
$bookIC = (1648.068d + 586.934d) - ($sepLiquid - 100d) - 31.9d
$face = 600d
$coupon = $face * .017308d
$stubShare = [decimal](($asOf - [datetime]'2026-09-30').Days) / 92d
$quarterShare = 1d - $stubShare
$remaining27 = [decimal](($asOf.AddYears(1) - [datetime]'2026-12-31').Days)/365d
$maturity = [datetime]'2031-03-01'
$cashMinimum = 100d
$paidRemainder = 12.5d + 18.2d
$actualOperatingLeaseLiability = 18.680d + 174.213d
$sepOperatingLeaseGap = 122.611d - $actualOperatingLeaseLiability
$carryRdloss = 2017.4d
$leaseAssetFactors = [decimal[]](.93,.86,.78,.71,.64,.57,.51,.45,.41,.38)
$leaseDebtFactors = [decimal[]](.93,.85,.77,.70,.64,.58,.52,.48,.47,.47)
$domestic = .65d
$taxUS = .245d
$taxCH = .118d
$normalTax = $domestic*$taxUS+(1d-$domestic)*$taxCH

function Get-Discount([decimal]$Annual, [int]$Years) {
    $denom = 1d
    for ($n=1; $n -le $Years; $n++) { $denom *= 1d + $Annual }
    1d / $denom
}
if ([math]::Abs(121d*(Get-Discount .1d 2)-100d) -gt .000000001d) {
    throw 'Discount unit check failed.'
}
if ($sepLiquid -ne 2276.569d -or $bookIC -ne 26.533d) { throw 'Opening sources do not tie.' }
$stubHemeRevenue = [decimal]$Stub.Q4Courses*$Stub.Q4Price*.4d
$stubHemeCost = [decimal]$Stub.Q4Courses*$Stub.Q4SharedVariable+$Stub.Q4SharedFixed+$Stub.Q4SharedResearch
$stubOpIncome = $stubHemeRevenue - $stubHemeCost - $Stub.Q4CoreResearch - $Stub.Q4Admin - $Stub.Q4Sbc - $Stub.Q4Da
$q4Movement = $stubOpIncome + $Stub.Q4Sbc + $Stub.Q4Da - $Stub.Q4Capex - $Stub.Q4TradeInvestment - $Stub.Q4LeaseInvestment - $Stub.Q4Tax - $coupon*92d/365d + $Stub.Q4TreasuryIncome
$valuationLiquid = $sepLiquid+$q4Movement*$stubShare-.900d
$extraAssets = $valuationLiquid-$cashMinimum+15.95d
$openingTradeAsset = 12.531d+32.777d-31.9d+$stubShare*$Stub.Q4TradeInvestment
$openingTradeLiability = 140.962d-18.680d+6.235d-$paidRemainder-.900d
$openingPlant = 104.295d+($Stub.Q4Capex-$Stub.Q4Da)*$stubShare
$openingGap = $sepOperatingLeaseGap+$stubShare*$Stub.Q4LeaseInvestment
$openingOperatingEquity = $cashMinimum+7.629d+$openingTradeAsset+$openingPlant+$openingGap-$openingTradeLiability-$paidRemainder-$face

function New-TaxLedger([int]$Stage) {
    $ledger = @{
        Loss = [ordered]@{}
        FederalOrphan = 27d; FederalResearch = 31.1d
        StateCredit = 25.1d; StateLoss = 9.4d
    }
    $lastVintage = if ($Stage -ge 1) { 2025 } else { 2026 }
    $count = $lastVintage - 2019
    for ($year=2020; $year -le $lastVintage; $year++) {
        # String keys ensure ordered dictionary lookups use keys, not ordinal positions.
        $ledger.Loss[[string]$year] = $carryRdloss/[decimal]$count
    }
    $ledger
}

function Use-TaxLedger($Ledger, [decimal]$Profit, [int]$Year, [decimal]$Floor, [int]$Stage, [bool]$Accumulate) {
    $chIncome = $Profit*(1d-$domestic)
    if ($chIncome -lt 0d -and $Accumulate) { $Ledger.Loss[[string]$Year] = -$chIncome }
    $swissProfits = [math]::Max(0d,$chIncome)
    foreach ($vintage in @($Ledger.Loss.Keys)) {
        $life = if ($Stage -ge 1 -and $Year -ge 2028) { 10 } else { 7 }
        if ($Year -gt ([int]$vintage + $life) -or [decimal]$Ledger.Loss[$vintage] -le 0d) { continue }
        $used = [math]::Min([decimal]$Ledger.Loss[$vintage],$swissProfits)
        $Ledger.Loss[$vintage] -= $used
        $swissProfits -= $used
    }
    $usProfits = [math]::Max(0d,$Profit*$domestic)
    $creditBudget = $usProfits*$taxUS*.25d
    $federalCredit = 0d
    if ($Year -lt 2040) {
        $use = [math]::Min($Ledger.FederalOrphan,$creditBudget)
        $federalCredit += $use
        $Ledger.FederalOrphan -= $use
        $creditBudget -= $use
    }
    $lastResearchUse = if ($Stage -ge 2) { 2040 } else { 2039 }
    if ($Year -le $lastResearchUse) {
        $use = [math]::Min($Ledger.FederalResearch,$creditBudget)
        $federalCredit += $use
        $Ledger.FederalResearch -= $use
    }
    $stateShield = 0d
    if ($Stage -ge 3) {
        $stateRate = $taxUS-.21d
        if ($Year -lt 2045) {
            $stateNolUsed = [math]::Min($Ledger.StateLoss,$usProfits*.25d)
            $Ledger.StateLoss -= $stateNolUsed
            $stateShield += $stateNolUsed*$stateRate
        }
        if ($Year -lt 2035) {
            $stateUsed = [math]::Min($Ledger.StateCredit,($usProfits*$stateRate-$stateShield)*.25d)
            $Ledger.StateCredit -= $stateUsed
            $stateShield += $stateUsed
        }
    }
    return [math]::Max($Floor,$usProfits*$taxUS-$stateShield-$federalCredit+$swissProfits*$taxCH)
}

function Get-Rebuild([string]$ID, [decimal]$Rate, [int]$Stage, [bool]$Freeze, [bool]$NoNew) {
    $variant = $Profiles[$ID]
    $caseWeight = [decimal]$variant.P
    if ($Stage -ge 4 -and $ID -eq 'D') { $caseWeight -= .05d }
    if ($Stage -ge 4 -and $ID -eq 'E') { $caseWeight += .05d }
    if ($ID -eq 'F') {
        $residual = $valuationLiquid-1875d+34d+65d+15.95d-57d-92d-73d-$face
        $raw = $residual*(Get-Discount $Rate 5)/$common
        return [pscustomobject]@{ ID=$ID; P=$caseWeight; Raw=$raw; Equity=[math]::Max(0d,$raw); TaxTail=0d; Rows=@() }
    }
    $bloodCase = $Blood[$variant.Blood]
    $newCase = $Launches[$variant.Launch]
    $newShare = [decimal]$newCase.Share
    if ($variant.Launch -eq 'Successor') { $newShare = .40d }
    $ledger = New-TaxLedger $Stage
    $owc = $openingTradeAsset-$openingTradeLiability+$openingGap
    $plant = $openingPlant
    $debt = $face
    $capital = $openingOperatingEquity
    $knownClaims = $paidRemainder
    $vertexDue = 221.8d
    $detail = [Collections.Generic.List[object]]::new()
    $valueOperations = 0d
    for ($year=1; $year -le 10; $year++) {
        $ix = $year-1
        $yearDate = $asOf.AddYears($year)
        if ($year -eq 1) {
            $number = $Stub.Q4Courses*$quarterShare + $Stub.NextFYCourses*$remaining27
            $grossBlood = $Stub.Q4Courses*$Stub.Q4Price*$quarterShare+$Stub.NextFYCourses*$Stub.NextFYPrice*$remaining27
            $naturalPerCourse = $grossBlood/$number
            $bloodCost = $stubHemeCost*$quarterShare + ($Stub.NextFYCourses*$Stub.NextFYSharedVariable+$Stub.NextFYSharedFixed+$Stub.NextFYSharedResearch)*$remaining27
            $bloodRD = $Stub.Q4SharedResearch*$quarterShare+$Stub.NextFYSharedResearch*$remaining27
            $research = $Stub.Q4CoreResearch*$quarterShare+$Stub.NextFYCoreResearch*$remaining27
            $ga = $Stub.Q4Admin*$quarterShare+$Stub.NextFYAdmin*$remaining27
            $sbc = $Stub.Q4Sbc*$quarterShare+$Stub.NextFYSbc*$remaining27
            $da = $Stub.Q4Da*$quarterShare+$Stub.NextFYDa*$remaining27
            $capex = $Stub.Q4Capex*$quarterShare+$Stub.NextFYCapex*$remaining27
        } else {
            $number = [decimal]$bloodCase.Courses[$ix]
            $naturalPerCourse = [decimal]$bloodCase.Price[$ix]
            $grossBlood = $number*$naturalPerCourse
            $bloodRD = [decimal]$bloodCase.Research[$ix]
            $bloodCost = $number*[decimal]$bloodCase.Unit[$ix]+[decimal]$bloodCase.Fixed[$ix]+$bloodRD
            $research = [decimal]$variant.Core[$ix]
            $ga = [decimal]$variant.Admin[$ix]
            $sbc = [decimal]$variant.SBC[$ix]
            $da = [decimal]$variant.DA[$ix]
            $capex = [decimal]$variant.Capex[$ix]
        }
        $bloodRevenue = $grossBlood*.4d
        $newNumber = [decimal]$newCase.Courses[$ix]
        $newPrice = [decimal]$newCase.Price[$ix]
        $futureRevenue = $newNumber*$newPrice*$newShare
        $newRAndD = [decimal]$newCase.Trial[$ix]*$newShare
        $futureCost = $newShare*($newNumber*[decimal]$newCase.Unit[$ix]+[decimal]$newCase.Fixed[$ix])+$newRAndD
        $revenue = $bloodRevenue+$futureRevenue
        $bloodProfit = $bloodRevenue-$bloodCost
        $operatingIncome = $revenue-($bloodCost+$futureCost+$research+$ga+$sbc+$da)
        $directCashRate = if ($newShare -eq 1d) { .140d } else { .055d }
        $tradeAsset = 8d + .035d*$bloodRevenue + $directCashRate*$futureRevenue
        $tradeLiability = 10d + .145d*($research+$ga+$bloodRD+$newRAndD)+.03d*$futureRevenue
        $netLease = $openingGap*$leaseAssetFactors[$ix]
        $leaseLiability = $actualOperatingLeaseLiability*$leaseDebtFactors[$ix]
        if ($Freeze -and $year -gt 8) {
            $p8=$detail[7]
            $operatingIncome=$revenue*$p8.EBIT/$p8.Revenue
            $da=$p8.DA*$revenue/$p8.Revenue
            $capex=$p8.Capex*$revenue/$p8.Revenue
            $tradeLiability=$tradeAsset-$p8.TradeWC*$revenue/$p8.Revenue
        }
        $nextOwc = $tradeAsset-$tradeLiability+$netLease
        $deltaWc = $nextOwc-$owc
        $owc = $nextOwc
        $oldClaimsPayment = switch ($year) { 1 {12.5d}; 2 {18.2d}; default {0d} }
        $knownClaims -= $oldClaimsPayment
        $recoupment = [math]::Min($vertexDue,[math]::Min(55d,[math]::Max(0d,.5d*$bloodProfit)))
        $vertexDue -= $recoupment
        $caseCash = 0d
        if ($ID -eq 'G') { $caseCash = ([decimal[]](0,0,25,0,35,15,0,0,0,0))[$ix] }
        if ($ID -eq 'H') { $caseCash = ([decimal[]](0,0,75,35,0,0,0,0,0,0))[$ix] }
        $otherInvestment = $oldClaimsPayment+$recoupment+$caseCash
        $funding = if ($NoNew) { 0d } else { [decimal]$variant.FundingShare }
        $netCapital = $capex - $da + $deltaWc + $otherInvestment
        $debtChange = $funding*$netCapital-[decimal]$variant.Paydown[$ix]
        $interest = $debt*.017308d
        if ($year -eq 5) {
            $daysToMaturity = ($maturity-$yearDate.AddYears(-1)).Days
            $yearLength = ($yearDate-$yearDate.AddYears(-1)).Days
            $interest = $debt*($daysToMaturity*.017308d+($yearLength-$daysToMaturity)*[decimal]$variant.Refi)/$yearLength
        } elseif ($year -gt 5) { $interest = $debt*[decimal]$variant.Refi }
        $pretax = $operatingIncome-$interest
        $floor = 2.5d
        if ($ID -eq 'E' -and $year -ge 7) { $floor = .35d }
        if ($ID -eq 'H' -and $year -ge 4) { $floor = 1.25d }
        $tax = Use-TaxLedger $ledger $pretax $yearDate.Year $floor $Stage $true
        $normalizedIncome = $pretax-$tax
        $allIncome = $normalizedIncome-$caseCash-$recoupment
        $owner = $normalizedIncome+$da-$capex-$deltaWc-$otherInvestment+$debtChange
        $debt += $debtChange
        $plant += $capex-$da
        $liabs = $tradeLiability+$leaseLiability+$knownClaims
        $assets = $cashMinimum+7.629d+$tradeAsset+$plant+$leaseLiability+$netLease
        $nextCapital = $capital+$allIncome-$owner
        $independentCapital = $assets-$liabs-$debt
        if ([math]::Abs($independentCapital-$nextCapital) -gt .000000001d) {
            throw "Balance sheet break, $ID P$year stage $Stage"
        }
        $capital = $independentCapital
        $valueOperations += $owner*(Get-Discount $Rate $year)
        $detail.Add([pscustomobject]@{
            ID=$ID; Period=$year; Revenue=$revenue; BloodRevenue=$bloodRevenue; NewRevenue=$futureRevenue
            Courses=$number; Price=$naturalPerCourse; EBIT=$operatingIncome; BloodContribution=$bloodProfit
            Interest=$interest; Tax=$tax; NormNI=$normalizedIncome; AllNI=$allIncome; DA=$da; Capex=$capex
            TradeWC=$tradeAsset-$tradeLiability; DeltaWC=$deltaWc; Other=$otherInvestment
            DebtChange=$debtChange; Owner=$owner; Assets=$assets; Liabs=$liabs; Debt=$debt; OpEquity=$capital
        })
    }
    $terminal = $detail[9]
    $terminalEBIT = $terminal.EBIT*(1d+$growthRate)
    $terminalPretax = $terminalEBIT-$debt*[decimal]$variant.Refi
    $nopat = $terminalEBIT-[math]::Max(0d,$terminalEBIT*$normalTax)
    $terminalInvestment = $nopat*$growthRate/$Rate
    $terminalIncome = $terminalPretax-[math]::Max(0d,$terminalPretax*$normalTax)
    $terminalCF = $terminalIncome-(1d-$funding)*$terminalInvestment
    $baseTerminalValue = $terminalCF/($Rate-$growthRate)*(Get-Discount $Rate 10)
    $partnerTailPV = 0d
    $futureBloodContribution = $terminal.BloodContribution
    for ($k=11; $k -le 70 -and $vertexDue -gt 0d -and $futureBloodContribution -gt 0d; $k++) {
        $futureBloodContribution *= 1d+$growthRate
        $paid = [math]::Min($vertexDue,[math]::Min(55d,.5d*$futureBloodContribution))
        $vertexDue -= $paid
        $partnerTailPV += $paid*(Get-Discount $Rate $k)
    }
    $taxTail = 0d
    if ($Stage -ge 2) {
        $forwardEBIT = $terminal.EBIT
        $tailInterest = $debt*[decimal]$variant.Refi
        for ($k=11; $k -le 20; $k++) {
            $futureYear = $asOf.AddYears($k).Year
            $forwardEBIT *= 1d+$growthRate
            $income = $forwardEBIT-$tailInterest
            if ($income -le 0d) { continue }
            $temporaryTax = Use-TaxLedger $ledger $income $futureYear 0d $Stage $false
            $taxTail += [math]::Max(0d,$income*$normalTax-$temporaryTax)*(Get-Discount $Rate $k)
        }
    }
    $perShare = ($extraAssets+$valueOperations+$baseTerminalValue-$partnerTailPV+$taxTail)/$common
    [pscustomobject]@{
        ID=$ID; P=$caseWeight; Equity=[math]::Max(0d,$perShare); Raw=$perShare
        PvOperations=$valueOperations; PvTerminal=$baseTerminalValue; PvVertex=$partnerTailPV; TaxTail=$taxTail
        TermNOPAT=$nopat; TermInvestment=$terminalInvestment; TermOwner=$terminalCF
        P5Revenue=$detail[4].Revenue; P10Revenue=$terminal.Revenue
        P5Ebit=$detail[4].EBIT; P10Ebit=$terminal.EBIT
        P10Margin=$terminal.EBIT/$terminal.Revenue; Rows=$detail.ToArray()
    }
}
$weights = 0d
foreach ($case in $Profiles.Values) { $weights += [decimal]$case.P }
if ([math]::Abs($weights-1d) -gt .000000001d) { throw 'Probability total fails.' }
$runs = @{}
$allResults = foreach ($stage in 0..4) {
    $stageWeighted = 0d
    $stageProbability = 0d
    foreach ($ID in $Profiles.Keys) {
        $result = Get-Rebuild $ID $discount $stage $false $false
        $runs["$stage$ID"] = $result
        $stageWeighted += $result.P*$result.Equity
        $stageProbability += $result.P
        [pscustomobject]@{Stage=$stage; ID=$ID; P=$result.P; Unfloored=$result.Raw; Value=$result.Equity; TerminalTaxPV=$result.TaxTail; ExplicitPV=$result.PvOperations; TerminalPV=$result.PvTerminal; VertexPV=$result.PvVertex; NOPAT=$result.TermNOPAT; TI=$result.TermInvestment; TerminalCF=$result.TermOwner; Rev5=$result.P5Revenue; Rev10=$result.P10Revenue; EBIT5=$result.P5Ebit; EBIT10=$result.P10Ebit; EBIT10margin=$result.P10Margin}
    }
    if ([math]::Abs($stageProbability-1d) -gt .000000001d) { throw 'Stage probability total fails.' }
    [pscustomobject]@{Stage=$stage; ID='Weighted'; Value=$stageWeighted}
}
$matrix = foreach ($ID in $Profiles.Keys) {
    [pscustomobject]@{
        ID=$ID
        BeforeHeld=(Get-Rebuild $ID $discount 0 $true $false).Equity
        Minus=(Get-Rebuild $ID ($discount-.01d) 4 $false $false).Equity
        Plus=(Get-Rebuild $ID ($discount+.01d) 4 $false $false).Equity
        NoNew=(Get-Rebuild $ID $discount 4 $false $true).Equity
        Held=(Get-Rebuild $ID $discount 4 $true $false).Equity
    }
}
$allResults | Select-Object Stage,ID,@{n='Value';e={'{0:F6}' -f $_.Value}},@{n='AfterY10TaxPV';e={'{0:F4}' -f $_.TerminalTaxPV}} | Format-Table -AutoSize | Out-String -Width 130
$matrix | Format-Table -AutoSize | Out-String -Width 250
if ($Export) {
    $allResults | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
    $matrix | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
    foreach ($stage in @(0,4)) {
        @(foreach ($ID in $Profiles.Keys) { $runs["$stage$ID"].Rows }) |
          Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-$stage-schedules.csv")
    }
    $rounding = 0d
    $rows = @(foreach ($ID in $Profiles.Keys) {
        $result=$runs["4$ID"]
        $printed=[math]::Round($result.Equity,2,[MidpointRounding]::AwayFromZero)
        $rounding += $result.P*$printed
        '  {{"name": "{0}", "probability": {1:F2}, "fair_value": {2:F2} }}' -f $Profiles[$ID].Name,$result.P,$printed
    })
    $candidate="[`n"+($rows -join ",`n")+"`n]"
    $parsed=@(ConvertFrom-Json $candidate)
    $parsed=@($parsed | ForEach-Object { $_ })
    if ($parsed.Count -ne $Profiles.Count) { throw 'JSON count.' }
    $position=0
    foreach ($ID in $Profiles.Keys) {
        $item=$parsed[$position]
        if ($item.PSObject.Properties.Name.Count -ne 3 -or $item.name -ne $Profiles[$ID].Name -or [decimal]$item.probability -ne $runs["4$ID"].P -or [decimal]$item.fair_value -ne [math]::Round($runs["4$ID"].Equity,2,[MidpointRounding]::AwayFromZero)) {
            throw "JSON roundtrip mismatch on $ID."
        }
        $position++
    }
    $exact = [decimal]($allResults | Where-Object { $_.Stage -eq 4 -and $_.ID -eq 'Weighted' }).Value
    if ([math]::Round($rounding,2) -ne [math]::Round($exact,2)) { throw 'Printed and full precision weighted values disagree at the cent.' }
    $candidate | Set-Content -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-check.json')
    'Weighted from printed rows: {0:F6}; unrounded: {1:F6}' -f $rounding,$exact
}
