param(
    [string]$Assumption = '',
    [ValidateSet('Value','Low','High')][string]$Point = 'Value',
    [switch]$Export
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function D($number) { return [decimal]$number }
function Round2([decimal]$number) { return [decimal]::Round($number,2) }
function Sum-Amounts($amounts) {
    $sum = [decimal]0
    foreach ($amount in $amounts) { $sum += D $amount }
    return $sum
}
if ((D 100) / ((1 + (D .10)) * (1 + (D .10))) -ne ([decimal]10000 / [decimal]121)) {
    throw 'Known discount-factor calculation failed.'
}
$rates = @{}
foreach ($key in $policy.Keys) { $rates[$key] = D $policy[$key].Value }
if ($Assumption) {
    if (!$rates.ContainsKey($Assumption)) { throw "Unknown assumption: $Assumption" }
    $rates[$Assumption] = D $policy[$Assumption][$Point]
}

$r = $treasury + $erp
[decimal]$g = $rates.TerminalGrowth
[decimal]$stubDays = ($fiscalEnd26 - $valuation).Days
[decimal]$quarterDays = ($fiscalEnd26 - $quarterEnd).Days
[decimal]$fiscalDays = ($fiscalEnd27 - $fiscalEnd26).Days
[decimal]$nextDays = ($valuation.AddYears(1) - $fiscalEnd26).Days
[decimal]$forwardStub = $stubDays / $quarterDays
[decimal]$forwardFY27 = $nextDays / $fiscalDays
[decimal]$usedStub = (1 - $forwardStub)
[decimal]$q4Sales = $fy26Sales - $fy26YTD
[decimal]$q4Device = $q4Sales - $q4Pharma - $q4Ortho
$groupQ4 = @{ Pharma=$q4Pharma; Device=$q4Device; Ortho=$q4Ortho }
$groupQ3 = @{}
foreach ($group in $groupQ4.Keys) {
    $groupQ3[$group] = Sum-Amounts ($lines | Where-Object Group -eq $group).Q3
}
$c = $balance
[decimal]$q3Excess = (D $c.Cash) + (D $c.Securities) - (D $c.MinCash)
[decimal]$q3Capital = (D $c.Equity) + (D $c.Debt) - $q3Excess + (D $c.Talc) + (D $c.Opioids)
[decimal]$debtShare = (D $c.Debt) / $q3Capital
[decimal]$preDateCashFlow = ((D $c.Q4PriorCFO) - (D $c.Q4PriorPPE)) * $q4Sales / (D $c.Q4PriorRevenue) * $usedStub
[decimal]$preDateBuybacks = (D $c.Q3Buybacks) * ($valuation - $quarterEnd).Days / 91
[decimal]$dividend = (D $c.Common) * (D $c.Dividend)
[decimal]$extraCash = (D $c.Cash) + (D $c.Securities) + ($preDateCashFlow - $preDateBuybacks) * $rates.OpeningCashBridge - $dividend - $rates.OperatingCash - $repatriationCost
[decimal]$openWC = (D $c.AR) + (D $c.Inventory) + (D $c.Prepaid) - (D $c.AP) - ((D $c.Accrual) - (D $c.CurrentTalc)) - (D $c.Rebate) - (D $c.Comp)
[decimal]$openFixed = $q3Capital - (D $c.MinCash) - $openWC - (D $c.PPE) - (D $c.Intangible) - (D $c.Goodwill)
[decimal]$startCapital = $q3Capital + $rates.OperatingCash - (D $c.MinCash)

function Get-ProductRevenue($case) {
    $forecast = [System.Collections.Generic.List[object]]::new()
    $starting = @{}
    foreach ($line in $lines) {
        $starting[$line.ID] = [pscustomobject]@{
            Quarter = $groupQ4[$line.Group] * (D $line.Q3) / $groupQ3[$line.Group]
            Unit = [decimal]1
            NetPrice = [decimal]1
        }
    }
    for ($k = 0; $k -lt 10; $k++) {
        $sale = [ordered]@{ Period = $k+1; Pharma= [decimal]0; Device= [decimal]0; Ortho=[decimal]0 }
        foreach ($line in $lines) {
            $curve = $starting[$line.ID]
            [decimal]$volumeStep = D $line.Volume[$k]
            [decimal]$priceStep = D $line.Price[$k]
            if ($case.ID -in @('C','F') -and $line.ID -in @('OtherOncology','Neuro','OtherImmuno') -and $k -ge 2) {
                if ($case.ID -eq 'C') { $volumeStep -= D .023 }
                else { $volumeStep -= D .008 }
            }
            if ($case.ID -eq 'F' -and $line.Group -eq 'Device' -and $k -ge 2) { $volumeStep -= D .006 }
            $curve.Unit *= 1 + $volumeStep
            $curve.NetPrice *= 1 + $priceStep
            [decimal]$volumeIndex = $curve.Unit
            [decimal]$priceIndex = $curve.NetPrice
            [decimal]$pressure = D $launchRamp[$k]
            if ($line.ID -eq 'Dara') {
                $volumeIndex *= 1 + ($rates.DarzalexRetention - 1) * (D .45) * (D $legacyLoss[$k])
                if ($case.ID -eq 'I') { $volumeIndex *= 1 - (D .78) * (D $legacyLoss[$k]); $priceIndex *= 1 - (D .18) * (D $legacyLoss[$k]) }
            }
            if ($case.ID -eq 'D' -and $line.Group -eq 'Pharma' -and $line.ID -ne 'Stelara') {
                $volumeIndex *= 1 - (D .083) * $pressure * $rates.PayerPenalty
                $priceIndex *= 1 - (D .105) * $pressure * $rates.PayerPenalty
            }
            if ($line.Group -ne 'Pharma') { $volumeIndex *= D $utilizationShock[$k] }
            if ($case.ID -eq 'E' -and $line.ID -in @('EP','Surgery')) {
                [decimal]$switching = D .41
                if ($line.ID -eq 'Surgery') { $switching = D .16 }
                $volumeIndex *= 1 - $switching * $pressure + ($rates.EPRetention - 1) * $pressure * (D .40)
                $priceIndex *= 1 - (D .083) * $pressure
            }
            [decimal]$baseYear = ((D $line.YTD) + $curve.Quarter) * 364 / 371
            [decimal]$runRate = $baseYear * $volumeIndex * $priceIndex
            [decimal]$revenue = $runRate
            if ($k -eq 0) {
                $revenue = $curve.Quarter * $forwardStub + $runRate * $forwardFY27
                if ($line.ID -eq 'Ortho') {
                    $sale.OrthoInside = $curve.Quarter * $forwardStub + $runRate * ($spinDate - $fiscalEnd26).Days / $fiscalDays
                }
            }
            $sale[$line.ID + 'Sales'] = $revenue
            $sale[$line.ID + 'Volume'] = $volumeIndex
            $sale[$line.ID + 'Price'] = $priceIndex
            $sale[$line.Group] += $revenue
        }
        [decimal]$renew = (D $renewPatients[$k]) * $renewPrice * (1 + (D $renewPriceFade[$k])) * $rates.NewCohortScale
        if ($case.ID -eq 'C') { $renew *= $rates.FewerLaunchesRetention }
        if ($case.ID -eq 'F') { $renew *= 1 - (D .10) * (D $launchRamp[$k]) }
        if ($case.ID -eq 'D') { $renew *= 1 - (D .13) * (D $launchRamp[$k]) * $rates.PayerPenalty }
        if ($case.ID -eq 'B') { $renew += (D $expandPatients[$k]) * $expandNetPrice * $rates.OralAndOncExpansion }
        $sale.RenewalSales = $renew
        $sale.Pharma += $renew
        $forecast.Add([pscustomobject]$sale)
    }
    return $forecast
}

function Get-OperatingRatios([int]$k) {
    $out = @{}
    foreach ($key in $cost.Keys) { $out[$key] = D $cost[$key][$k] }
    [decimal]$late = (D ([math]::Max(0, $k - 3))) / 6
    $out.PharmaCOGS += ($rates.PharmaFactoryCost - (D .303)) * $late
    $out.DeviceSGA += ($rates.DeviceFieldCost - (D .314)) * $late
    $out.IntangibleDA += ($rates.MatureGrossDAndA - (D .057)) * $late
    return $out
}


function Invoke-Outcome($case, [decimal]$discount, [bool]$noBorrow, [bool]$holdRatios) {
    if ($case.ID -eq 'H') {
        [decimal]$unfloor = ((D $case.ParentDistressedEV) + $extraCash - (D $c.Debt) - (D $c.Talc) - (D $c.Opioids) - (D $case.DefaultExtraSenior)) / $shares
        return [pscustomobject]@{ ID='H'; Price=[decimal]0; Unfloored=$unfloor }
    }
    $path = @(Get-ProductRevenue $case)
    $rows = [System.Collections.Generic.List[object]]::new()
    $spins = $case.ID -ne 'G'
    [decimal]$prop = D $c.PPE
    [decimal]$intang = D $c.Intangible
    [decimal]$goodwill = D $c.Goodwill
    [decimal]$working = $openWC
    [decimal]$cashFloor = $rates.OperatingCash
    [decimal]$parentDebt = D $c.Debt
    [decimal]$separateDebt = 0
    [decimal]$separateCapital = 0
    [decimal]$investedCapital = $startCapital
    [decimal]$capitalEquity = $investedCapital - $parentDebt
    [decimal]$pv = 0
    [decimal]$pvOrtho = 0
    [decimal]$discountFactor = 1
    [decimal]$funding = $debtShare
    if ($noBorrow) { $funding = 0 }
    for ($k = 0; $k -lt 10; $k++) {
        $y = $path[$k]
        [decimal]$ph = $y.Pharma
        [decimal]$dev = $y.Device
        [decimal]$ort = $y.Ortho
        [decimal]$separateRevenue = 0
        if ($spins -and $k -eq 0) { $separateRevenue = $ort - $y.OrthoInside }
        if ($spins -and $k -gt 0) { $separateRevenue = $ort }
        [decimal]$total = $ph + $dev + $ort
        [int]$ratioYear = $k
        if ($holdRatios -and $k -gt 4) { $ratioYear = 4 }
        $ratio = Get-OperatingRatios $ratioYear
        [decimal]$operatingRamp = D $launchRamp[$ratioYear]
        [decimal]$ramp = D $launchRamp[$k]
        [decimal]$phCost = $ph * ($ratio.PharmaCOGS - (D $case.MarginPh) * $operatingRamp)
        [decimal]$phSGA = $ph * $ratio.PharmaSGA
        [decimal]$phRD = $ph * $ratio.PharmaRD
        [decimal]$dvCost = $dev * ($ratio.DeviceCOGS - (D $case.MarginDev) * $operatingRamp)
        [decimal]$dvSGA = $dev * $ratio.DeviceSGA
        [decimal]$dvRD = $dev * $ratio.DeviceRD
        [decimal]$orthoMargin = $rates.OrthoOperatingMargin - (D .025) * (1 - $operatingRamp)
        [decimal]$orCogs = $ort * $ratio.OrthoCOGS
        [decimal]$orRD = $ort * $ratio.OrthoRD
        [decimal]$orSGA = $ort * (1 - $ratio.OrthoCOGS - $ratio.OrthoRD - $orthoMargin)
        [decimal]$sg = $phSGA + $dvSGA + $orSGA
        [decimal]$rd = $phRD + $dvRD + $orRD
        [decimal]$cogs = $phCost + $dvCost + $orCogs
        [decimal]$corporate = ($total - $separateRevenue) * $ratio.CoreCorporate
        [decimal]$operating = $total - $cogs - $sg - $rd - $corporate
        [decimal]$parentCost = (D $debtCost[$k]) + ($rates.MatureFundingCost - (D .048)) * (D $k) / 9
        if ($case.ID -eq 'F') { $parentCost += (D .015) * $ramp }
        if ($case.ID -eq 'C') { $parentCost += (D .005) * $ramp }
        [decimal]$interest = $parentDebt * $parentCost + $separateDebt * $orthoDebtCost
        [decimal]$taxRate = $rates.NormalTax + (D .01) * $k / 9
        [decimal]$tax = ($operating - $interest) * $taxRate
        [decimal]$netIncome = $operating - $interest - $tax
        [decimal]$orthoCapex = $ort * $ratio.OrthoCapex * $rates.CapexScale
        [decimal]$capex = ($ph * $ratio.PharmaCapex + $dev * $ratio.DeviceCapex) * $rates.CapexScale + $orthoCapex
        [decimal]$ppeDA = $total * $ratio.PropertyDA
        [decimal]$intangDA = $total * $ratio.IntangibleDA
        [decimal]$da = $ppeDA + $intangDA
        [decimal]$rights = $ph * ($rates.ExternalRightsRate + (D .016) * $ramp) + ($total - $ph) * (D .018)
        if ($case.ID -eq 'B') { $rights += $ph * (D .003) * $ramp }
        if ($case.ID -eq 'F') { $rights *= 1 - (D .19) * $ramp }
        [decimal]$receivables = $ph * (D .205) + ($dev + $ort) * (D .162)
        [decimal]$inventory = $ph * (D .105) + ($dev + $ort) * (D .262)
        [decimal]$prepaids = $total * (D .046)
        [decimal]$ordinaryPayables = $total * (D .212)
        [decimal]$rebates = $ph * ((D .288) - (D .013) * $operatingRamp)
        if ($case.ID -eq 'D') { $rebates += $ph * (D .014) * $operatingRamp }
        [decimal]$newWC = $receivables + $inventory + $prepaids - $ordinaryPayables - $rebates + $total * $rates.WCRatio
        [decimal]$newCashFloor = $total * $ratio.MinCashRatio
        [decimal]$wcInvestment = $newWC - $working + $newCashFloor - $cashFloor
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $rights
        [decimal]$newBorrow = $funding * $netInvestment
        [decimal]$special = D $initialDealExtras[$k]
        [decimal]$specialLegal = (D $baseLegal[$k]) * $rates.BaseLegalScale
        if ($case.ID -eq 'F') { $specialLegal = (D $severeLegal[$k]) * $rates.SevereLegalScale }
        $special += $specialLegal
        if ($spins) { $special += D $spinCharge[$k] }
        [decimal]$recurringOCF = $netIncome - $netInvestment + $newBorrow
        [decimal]$owner = $recurringOCF - $special
        [decimal]$orthoNewBorrow = 0
        [decimal]$orthoOwner = 0
        if ($spins) {
            if ($k -gt 0) {
                $orthoNewBorrow = $newBorrow * $ort / $total
                $orthoOwner = ($ort * $orthoMargin - $separateDebt * $orthoDebtCost) * (1 - $taxRate) - ($netInvestment - $newBorrow) * $ort / $total
            } else {
                $parentDebt -= $spinDebt
                $separateDebt += $spinDebt
                $separateCapital = Sum-Amounts $spinBooks.Values
                $orthoOwner = ($separateRevenue * $orthoMargin - $spinDebt * $orthoDebtCost * $separateRevenue / $ort) * (1 - $taxRate) - ($netInvestment - $newBorrow) * $separateRevenue / $total
            }
        }
        $parentDebt += $newBorrow - $orthoNewBorrow
        $separateDebt += $orthoNewBorrow
        if ($spins -and $k -gt 0) { $separateCapital += $netInvestment * $ort / $total }
        $prop += $capex - $ppeDA
        $intang += $rights - $intangDA
        # Major discrete rights are expensed project purchases in the cash bridge; generic renewal is capitalized economically.
        $working = $newWC
        $cashFloor = $newCashFloor
        $capitalEquity += $netIncome - $recurringOCF
        $investedCapital = $prop + $intang + $goodwill + $openFixed + $working + $cashFloor
        if ([math]::Abs($investedCapital - $parentDebt - $separateDebt - $capitalEquity) -gt (D .000001)) {
            throw "Operating balance sheet doesn't balance in $($case.ID) year $($k+1)."
        }
        $discountFactor *= 1 + $discount
        $pv += $owner / $discountFactor
        $pvOrtho += $orthoOwner / $discountFactor
        $rows.Add([pscustomobject][ordered]@{
            ID=$case.ID; Year=$k+1; Pharma=$ph; Devices=$dev; Ortho=$ort; DePuyStandalone=$separateRevenue;
            ParentRevenue=$total-$separateRevenue; Total=$total; COGS=$cogs; SGA=$sg; RD=$rd; Corporate=$corporate;
            EBIT=$operating; EBITMargin=$operating/$total; ParentEBITMargin=($operating-$separateRevenue*$orthoMargin)/($total-$separateRevenue);
            Interest=$interest; Tax=$tax; TaxRate=$taxRate; NI=$netIncome; DA=$da; Capex=$capex; WCInv=$wcInvestment;
            Other=$rights; NetInvestment=$netInvestment; Borrow=$newBorrow; Legal=$specialLegal;
            OtherSpecial=$special-$specialLegal; Special=$special; OCF=$owner; DePuyOCF=$orthoOwner; PV=$owner/$discountFactor;
            CashFloor=$cashFloor; WorkingCapital=$working; AR=$receivables; Inventory=$inventory;
            OperatingPrepaid=$prepaids; OrdinaryPayables=$ordinaryPayables; Rebate=$rebates;
            PPE=$prop; Rights=$intang; Goodwill=$goodwill; FixedOther=$openFixed; IC=$investedCapital;
            ParentIC=$investedCapital-$separateCapital; DePuyIC=$separateCapital; ParentDebt=$parentDebt; DePuyDebt=$separateDebt; Debt=$parentDebt+$separateDebt; CapitalEquity=$capitalEquity; SBC=$total*(D .014)
        })
    }
    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Total * (1 + $g)
    [decimal]$terminalEBIT = $last.EBIT * (1 + $g)
    [decimal]$terminalRate = $rates.MatureFundingCost
    if ($case.ID -eq 'F') { $terminalRate += D .015 }
    if ($case.ID -eq 'C') { $terminalRate += D .005 }
    [decimal]$terminalInterest = $parentDebt * $terminalRate + $separateDebt * $orthoDebtCost
    [decimal]$terminalTax = ($terminalEBIT - $terminalInterest) * $last.TaxRate
    [decimal]$terminalNI = $terminalEBIT - $terminalInterest - $terminalTax
    [decimal]$nopat = $terminalEBIT * (1 - $last.TaxRate)
    [decimal]$returnOnNewCapital = $discount
    [decimal]$terminalNetInvestment = $g / $returnOnNewCapital * $nopat
    [decimal]$terminalBorrow = $funding * $terminalNetInvestment
    [decimal]$terminalOwner = $terminalNI - $terminalNetInvestment + $terminalBorrow
    [decimal]$terminalValue = $terminalOwner / ($discount - $g)
    [decimal]$terminalPV = $terminalValue / $discountFactor
    if ($spins) {
        [decimal]$ortTerminalEBIT = ($rates.OrthoOperatingMargin) * $last.Ortho * (1 + $g)
        [decimal]$ortTerminalNI = ($ortTerminalEBIT - $separateDebt * $orthoDebtCost) * (1 - $last.TaxRate)
        [decimal]$ortTerminalInvestment = $g / $returnOnNewCapital * $ortTerminalEBIT * (1 - $last.TaxRate)
        $pvOrtho += ($ortTerminalNI - $ortTerminalInvestment * (1 - $funding)) / ($discount - $g) / $discountFactor
    }
    [decimal]$unfloored = ($pv + $terminalPV + $extraCash) / $shares
    [decimal]$price = [math]::Max([decimal]0,$unfloored)
    return [pscustomobject]@{
        ID=$case.ID; Price=$price; Unfloored=$unfloored; Rows=$rows; ProductRows=$path;
        R=$returnOnNewCapital; NOPAT=$nopat; Reinvest=$terminalNetInvestment; ReinvPct=$g/$returnOnNewCapital;
        TermRevenue=$terminalRevenue; TermEBIT=$terminalEBIT; TermInterest=$terminalInterest; TermTax=$terminalTax;
        TermNI=$terminalNI; TermBorrow=$terminalBorrow; TermOCF=$terminalOwner; TermValue=$terminalValue;
        PeriodPV=$pv; TerminalPV=$terminalPV; SpinPV=$pvOrtho
    }
}


$results = @()
[decimal]$weighted = 0
[decimal]$probability = 0
foreach ($case in $cases) {
    $base = Invoke-Outcome $case $r $false $false
    $probability += D $case.P
    $weighted += (D $case.P) * $base.Price
    $results += $base
}
if ($probability -ne 1) { throw 'Probabilities must sum to one.' }
"r=$r ; g=$g ; L=$debtShare ; latest invested capital=$q3Capital ; starting cap=$startCapital ; excess=$extraCash"
"Q4=$q4Sales ; stub=$stubDays/$quarterDays ; FY27=$nextDays/$fiscalDays ; pre-date free cash=$preDateCashFlow ; repurchases=$preDateBuybacks ; dividend adjustment=$dividend"
"Weighted=$(Round2 $weighted)"

if ($Export) {
    $summary = foreach ($case in $cases) {
        $base = $results | Where-Object ID -eq $case.ID
        $minus = Invoke-Outcome $case ($r-(D .01)) $false $false
        $plus = Invoke-Outcome $case ($r+(D .01)) $false $false
        $unlevered = Invoke-Outcome $case $r $true $false
        $prefade = Invoke-Outcome $case $r $false $true
        $p5 = $p10 = $p1 = $p10opex = $p10grow = $parentMargin = $null
        if ($base.Rows) {
            $p1=$base.Rows[0].ParentRevenue
            $p5=$base.Rows[4].ParentRevenue
            $p10=$base.Rows[9].ParentRevenue
            $p10grow = $p10 / $base.Rows[8].ParentRevenue - 1
            $parentMargin = $base.Rows[9].ParentEBITMargin
            $p10opex = $base.Rows[9].EBITMargin
            if ($p5 / (D $case.Anchor5) -lt (D .75) -or $p5 / (D $case.Anchor5) -gt (D 1.25) -or
                $p10 / (D $case.Anchor10) -lt (D .75) -or $p10 / (D $case.Anchor10) -gt (D 1.25)) {
                throw "Research anchor outside tolerance: $($case.ID), $p5, $p10."
            }
        }
        [pscustomobject][ordered]@{
            ID=$case.ID; Name=$case.Name; P=$case.P; Value=(Round2 $base.Price); Unfloored=(Round2 $base.Unfloored);
            Minus=(Round2 $minus.Price); Plus=(Round2 $plus.Price); NoBorrow=(Round2 $unlevered.Price); PreFade=(Round2 $prefade.Price);
            P1=$p1; P5=$p5; P10=$p10; P10Growth=$p10grow; P10Margin=$p10opex; ParentMargin=$parentMargin;
            R=$base.R; NOPAT=$base.NOPAT; ReinvPct=$base.ReinvPct; TermRevenue=$base.TermRevenue;
            TermEBIT=$base.TermEBIT; TermInterest=$base.TermInterest; TermTax=$base.TermTax; TermNI=$base.TermNI;
            TermInv=$base.Reinvest; TermBorrow=$base.TermBorrow; TermOCF=$base.TermOCF;
            TermValue=$base.TermValue; PeriodPV=$base.PeriodPV; TerminalPV=$base.TerminalPV; SpinPV=$base.SpinPV
        }
    }
    $summary | Export-Csv (Join-Path $PSScriptRoot '02-model-outcome-values.csv') -NoTypeInformation -Encoding UTF8
    $results.Rows | Where-Object { $_ } | Export-Csv (Join-Path $PSScriptRoot '02-model-annual-schedules.csv') -NoTypeInformation -Encoding UTF8
    if (Test-Path -LiteralPath (Join-Path $PSScriptRoot '02-model-products.csv')) { Clear-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-products.csv') }
    foreach ($result in $results) {
        if (!$result.ProductRows) { continue }
        $result.ProductRows | Select-Object @{Name='ID';Expression={$result.ID}}, * |
            Export-Csv (Join-Path $PSScriptRoot '02-model-products.csv') -Append -NoTypeInformation -Encoding UTF8
    }
    $summary | Format-Table ID,Value,Unfloored,Minus,Plus,NoBorrow,PreFade,P1,P5,P10
}




