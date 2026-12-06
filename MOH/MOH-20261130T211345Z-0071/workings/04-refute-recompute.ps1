$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions, millions of common shares, or decimal rates. Sources retrieved 2026-11-30.
$valuation = [datetime]'2026-11-30'
$treasury = .0493d
$erp = .0441d
$r = $treasury + $erp
$shares = 52.5d
$taxRate = .255d
$probability = @{ A = .55d; B = .25d; C = .15d; D = .05d }
$caseIds = @('A', 'B', 'C')
$terminalGrowth = @{ A = .03d; B = .025d; C = .025d }
$oldFloridaFull = @{ A = 3850d; B = 3750d; C = 3850d }
$oldFloridaQ4 = 1000d
# FY2025 10-K p. 40, Investor Day slide 33 and Q3 2026 CFO remarks.
$guidedFloridaQ4 = 1500d
$disclosedFloridaRunRate = 6000d
$floridaQ4Medical = .99d
$legacyQ4Medical = .925d
$q4Premium = [decimal[]]@(8850, 1625, 652)
$q4MedicalRates = [decimal[]]@(.937d, .947d, .961d)
$q4Admin = 645d
$q4Sbc = 30d
$q4Service = 23d
$q4Capex = 28d
$q4TangibleDa = 30d
$q4IntangibleDa = 7d
$q4InvestYield = .045d
$yearsDa = [decimal[]]@(28, 24, 22, 20, 17, 15, 13, 11, 10, 9)
$investYield = [decimal[]]@(.044d, .043d, .042d, .041d, .04d, .04d, .04d, .04d, .04d, .04d)
$decMedical = [decimal[]]@(.004d, .008d, .045d)
$serviceCost = .89d
$serviceStart = 92d
$serviceGrowth = .025d
$sbcRatio = .0024d
$premiumTax = .047d
$preFade = 5
$netOther = 267d + 129d - 153d
# Filing balance sheet and capital inputs, with the model's current lease and parent-buffer estimates.
$parent = 608d
$buffer = 300d
$excess = $parent - $buffer
$oldLiquid = 4479d + 4100d + 345d - $excess
$invested = 3771d + 179d + 25d + 4155d - $excess
$financing = 3771d + 179d + 25d
$loanFraction = $financing / $invested
$receivables = 3359d
$prepaid = 576d
$claims = 4988d
$government = 1141d
$accrued = 1183d - 25d
$deferred = 82d
$gaapEquity = 4155d
$ppe = 324d
$goodwillEtc = 2073d
$creditBase = .0535d
$distressHaircut = .35d
$distressCosts = 350d + 350d
$restorationYear = 3
$measuredPremium = 42000d

# FY2025 10-K and two columns of September 2026 10-Q.
$annual = [ordered]@{ Revenue=45426d; Premium=43052d; Claims=39488d; EBIT=781d; Interest=192d; Tax=117d; NI=472d; DA=195d; Capex=101d; SBC=47d; MAndA=245d; CFO=-535d }
$nine26 = [ordered]@{ Revenue=32752d; Premium=30873d; Claims=28429d; EBIT=334d; Interest=161d; Tax=61d; NI=112d; DA=117d; Capex=94d; SBC=85d; MAndA=0d; CFO=629d }
$nine25 = [ordered]@{ Revenue=34051d; Premium=32337d; Claims=29352d; EBIT=943d; Interest=140d; Tax=171d; NI=632d; DA=151d; Capex=102d; SBC=27d; MAndA=245d; CFO=-237d }
$wcAnnual = [decimal[]]@(-145, 52, -132, -591, -221, -51)
$wcNine26 = [decimal[]]@(174, 11, 101, -185, 88, 16)
$wcNine25 = [decimal[]]@(-118, -25, -157, -467, -195, -44)
$segmentNine26 = [decimal[]]@(24175, 4698, 1994)
# Face, contractual coupon and maturity, September 2026 10-Q Note 7.
$notes = @(
    @{ Face = 800d; Coupon = .04375d; Due = [datetime]'2028-06-15' }
    @{ Face = 650d; Coupon = .03875d; Due = [datetime]'2030-11-15' }
    @{ Face = 850d; Coupon = .065d; Due = [datetime]'2031-02-15' }
    @{ Face = 750d; Coupon = .03875d; Due = [datetime]'2032-05-15' }
    @{ Face = 750d; Coupon = .0625d; Due = [datetime]'2033-01-15' }
)

# The calendar driver curves come from the assumptions section of the model report,
# independent of its schedules, result cells, and PowerShell implementation.
$inputsFile = Join-Path $PSScriptRoot '..\03-model.md'
$published = Get-Content -LiteralPath $inputsFile -Encoding UTF8
$driverNames = @(
    'Medicaid yield change', 'Medicaid volume change', 'Medicaid scope',
    'Medicare yield change', 'Medicare volume change',
    'Marketplace yield change', 'Marketplace volume change',
    'Medicaid MCR', 'Medicare MCR', 'Marketplace MCR',
    'G&A as a share of premium', 'Operating liquidity / premium', 'Claims payable / premium',
    'Capex / premium', 'Tangible D&A / premium', 'Opening financing cost'
)
function Expand-Curve([string]$raw, [bool]$zeroFill) {
    $raw = $raw.Replace([char]0x2212, '-')
    # A comma within a four-digit amount is not a separator.
    $raw = $raw -replace '(?<=\d),(?=\d{3}(?:,|$))', ''
    $values = [System.Collections.Generic.List[decimal]]::new()
    foreach ($token in $raw.Split(',')) {
        $values.Add([decimal]::Parse(($token.Trim() -replace '^then ', ''), [cultureinfo]::InvariantCulture))
    }
    while ($values.Count -lt 10) {
        if ($zeroFill) { $values.Add(0d) } else { $values.Add($values[$values.Count - 1]) }
    }
    return ,$values.ToArray()
}
function Sum-Amounts($values) {
    [decimal]$total = 0d
    foreach ($entry in $values) { $total += [decimal]$entry }
    return $total
}
function Round-Display([decimal]$value) { return $value.ToString('0.0000', [cultureinfo]::InvariantCulture) }
function Cash-After-Tax([decimal]$pretax) { return $pretax - [math]::Max(0d, $taxRate * $pretax) }

$curves = @{ A = @{}; B = @{}; C = @{} }
foreach ($driver in $driverNames) {
    $line = @($published | Where-Object { $_.StartsWith("| $driver |", [StringComparison]::Ordinal) })
    if ($line.Count -ne 1) { throw "Expected one driver row for $driver." }
    $cells = $line[0].Split('|')
    for ($j = 0; $j -lt 3; $j++) {
        $curves[$caseIds[$j]][$driver] = Expand-Curve $cells[$j + 2] ($driver -eq 'Medicaid scope')
    }
}
$controlFactor = 1d
foreach ($year in 1..2) { $controlFactor *= 1.1d }
if ([math]::Abs(121d / $controlFactor - 100d) -gt .00000001d -or (Sum-Amounts $probability.Values) -ne 1d) {
    throw 'Known discount calculation or probability sum failed.'
}
$actual = [ordered]@{}
foreach ($key in $annual.Keys) { $actual[$key] = $annual[$key] + $nine26[$key] - $nine25[$key] }
$cashWc = (Sum-Amounts $wcAnnual) + (Sum-Amounts $wcNine26) - (Sum-Amounts $wcNine25)
foreach ($key in $actual.Keys) { "TTM $key = $($actual[$key])" }
"TTM WC investment = $(-$cashWc); TTM medical cost ratio = $(Round-Display (100d * $actual.Claims / $actual.Premium))%"
$rAndL = "Discount = $r; Debt = $financing; Capital = $invested; L = $loanFraction; excess = $excess; shares = $shares"
$rAndL
$actualOpeningCoupon = 0d
foreach ($note in $notes) { $actualOpeningCoupon += $note.Face * $note.Coupon }
$residualInterest = $financing * $creditBase - $actualOpeningCoupon

function Annual-Interest([datetime]$begin, [datetime]$end, [decimal]$opening, [decimal]$newRate) {
    [decimal]$interest = $residualInterest + ($opening - $financing) * $newRate
    [decimal]$days = ($end - $begin).Days
    foreach ($note in $notes) {
        [decimal]$daysOld = [math]::Max(0d, [math]::Min($days, [decimal]($note.Due - $begin).Days))
        $interest += $note.Face * ($note.Coupon * $daysOld + $newRate * ($days - $daysOld)) / $days
    }
    return $interest
}

function Measure-Case(
    [string]$case, [decimal]$rate, [bool]$newDebt, [bool]$hold,
    [bool]$fixFlorida, [bool]$fixInterest, [bool]$fixRunoff
) {
    $d = $curves[$case]
    $q4Medicaid = $q4Premium[0] * $q4MedicalRates[0]
    $floridaStub = $oldFloridaQ4
    $floridaFull = $oldFloridaFull[$case]
    if ($fixFlorida) {
        $floridaStub = $guidedFloridaQ4
        $floridaFull = $disclosedFloridaRunRate
        $q4Medicaid = ($q4Premium[0] - $floridaStub) * $legacyQ4Medical + $floridaStub * $floridaQ4Medical
    }
    $thisFlorida = $floridaFull
    $qTotal = Sum-Amounts $q4Premium
    $q4Care = $q4Medicaid + $q4Premium[1] * $q4MedicalRates[1] + $q4Premium[2] * $q4MedicalRates[2]
    $q4Operating = $qTotal - $q4Care - $q4Admin - $q4TangibleDa - $q4IntangibleDa +
        $q4Service * (1d - $serviceCost) + $oldLiquid * $q4InvestYield / 4d
    $q4Income = Cash-After-Tax ($q4Operating - $financing * $creditBase / 4d)
    $liquid = $oldLiquid + ($q4Income + $q4TangibleDa + $q4IntangibleDa - $q4Capex) * 2d / 3d
    $fixed = $ppe + ($q4Capex - $q4TangibleDa) * 2d / 3d
    $intangibles = $goodwillEtc - $q4IntangibleDa * 2d / 3d
    $wc = $liquid + $receivables + $prepaid - $claims - $government - $accrued - $deferred
    $debt = $financing
    $balanceEquity = $fixed + $intangibles + $wc + $netOther - $debt
    $incomeEquity = $gaapEquity - $excess + $q4Income * 2d / 3d
    $maxDiff = [math]::Abs($balanceEquity - $incomeEquity)
    $borrow = 0d
    if ($newDebt) { $borrow = $loanFraction }
    $curr = [decimal[]]@(0, 0, 0)
    for ($s = 0; $s -lt 3; $s++) { $curr[$s] = $segmentNine26[$s] + $q4Premium[$s] }
    $curr[0] -= $floridaStub
    $curr[1] -= 1000d
    $lastDec = @{
        Medicaid = $q4Premium[0] / 3d; Medicare = $q4Premium[1] / 3d; Market = $q4Premium[2] / 3d
        Care = $q4Care / 3d; Admin = $q4Admin / 3d; Sbc = $q4Sbc / 3d; Service = $q4Service / 3d
        Tangible = $q4TangibleDa / 3d; Intangible = $q4IntangibleDa / 3d; Capex = $q4Capex / 3d
    }
    $discountWeight = 1d
    $periodPv = 0d
    $service = $serviceStart
    $results = [System.Collections.Generic.List[object]]::new()
    $names = @('Medicaid', 'Medicare', 'Marketplace')
    $minimumCash = [decimal]::MaxValue
    $creditMinimum = [decimal]::MaxValue
    $calendarOne = $null
    for ($i = 0; $i -lt 10; $i++) {
        $oldLegacy = $curr[0]
        for ($s = 0; $s -lt 3; $s++) {
            $name = $names[$s]
            $curr[$s] *= (1d + $d["$name yield change"][$i] / 100d) *
                (1d + $d["$name volume change"][$i] / 100d)
        }
        $curr[0] += $d['Medicaid scope'][$i]
        if ($i -eq 0) { $curr[0] += $thisFlorida }
        $fullPrem = Sum-Amounts $curr
        $newDec = @{
            Medicaid = $curr[0] / 12d; Medicare = $curr[1] / 12d; Market = $curr[2] / 12d
            Admin = $fullPrem * $d['G&A as a share of premium'][$i] / 1200d
            Sbc = $fullPrem * $sbcRatio / 12d
            Service = $service / 12d; Tangible = $fullPrem * $d['Tangible D&A / premium'][$i] / 1200d
            Intangible = $yearsDa[$i] / 12d; Capex = $fullPrem * $d['Capex / premium'][$i] / 1200d
        }
        [decimal]$yearCare = 0d
        [decimal]$season = 0d
        for ($s = 0; $s -lt 3; $s++) {
            $yearCare += $curr[$s] * $d["$($names[$s]) MCR"][$i] / 100d
            $season += $curr[$s] * $decMedical[$s]
        }
        if ($fixFlorida -and $i -eq 0) {
            $legacyGrowth = $curr[0] - $floridaFull - $d['Medicaid scope'][0]
            $premWithoutCorrection = $legacyGrowth + ($floridaStub - $oldFloridaQ4) *
                (1d + $d['Medicaid yield change'][0] / 100d) * (1d + $d['Medicaid volume change'][0] / 100d) +
                $oldFloridaFull[$case] + $d['Medicaid scope'][0]
            # Approximate breakeven on incremental FY27 Florida premium at existing allocated G&A.
            $netNewPremium = $curr[0] - $premWithoutCorrection
            $breakEvenCare = 1d - $d['G&A as a share of premium'][0] / 100d
            $yearCare += $netNewPremium * ($breakEvenCare - $d['Medicaid MCR'][0] / 100d)
        }
        $newDec.Care = ($yearCare + $season) / 12d
        if ($i -eq 0) {
            $fullOper = $fullPrem - $yearCare - 12d * ($newDec.Admin + $newDec.Tangible + $newDec.Intangible) +
                $service * (1d - $serviceCost) + $liquid * $investYield[0]
            $fullIncome = Cash-After-Tax ($fullOper - $debt * $creditBase)
            $calendarOne = [pscustomobject]@{ Premium = $fullPrem; NetIncome = $fullIncome; OldLegacy = $oldLegacy }
        }
        $md = $curr[0] + $lastDec.Medicaid - $newDec.Medicaid
        $mc = $curr[1] + $lastDec.Medicare - $newDec.Medicare
        $market = $curr[2] + $lastDec.Market - $newDec.Market
        $premium = $md + $mc + $market
        $medical = $yearCare + $lastDec.Care - $newDec.Care
        $admin = $lastDec.Admin + 11d * $newDec.Admin
        $sbc = $lastDec.Sbc + 11d * $newDec.Sbc
        $serviceRevenue = $lastDec.Service + 11d * $newDec.Service
        $tangible = $lastDec.Tangible + 11d * $newDec.Tangible
        $intangible = $lastDec.Intangible + 11d * $newDec.Intangible
        $capex = $lastDec.Capex + 11d * $newDec.Capex
        $liqTarget = $premium * $d['Operating liquidity / premium'][$i] / 100d
        $claimsTarget = $premium * $d['Claims payable / premium'][$i] / 100d
        if ($fixRunoff -and $case -eq 'C' -and $i -eq 1) {
            # The lost cohort is still in closeout at the period-2 year-end.
            # Keep the would-be net operating working-capital release in liquid investments.
            $naturalWc = $liqTarget - $claimsTarget + ($receivables + $prepaid - $government - $accrued - $deferred) *
                $premium / $measuredPremium
            $liqTarget += [math]::Max(0d, $wc - $naturalWc)
        }
        $floatIncome = $liquid * $investYield[$i]
        $revenue = $premium * (1d + $premiumTax) + $floatIncome + $serviceRevenue
        if ($hold -and $i -ge $preFade) {
            $fadeAnchor = $results[$preFade - 1]
            $scale = $premium / $fadeAnchor.Premium
            $medical = $fadeAnchor.Medical * $scale
            $tangible = $fadeAnchor.Tangible * $scale
            $intangible = $fadeAnchor.Intangible * $scale
            $capex = $fadeAnchor.Capex * $scale
            $liqTarget = $fadeAnchor.Liquid * $scale
            $claimsTarget = $fadeAnchor.Claims * $scale
            $admin = $premium + $floatIncome + $serviceRevenue * (1d - $serviceCost) -
                $medical - $tangible - $intangible - $revenue * $fadeAnchor.Margin
        }
        $da = $tangible + $intangible
        $ebit = $premium + $floatIncome + $serviceRevenue * (1d - $serviceCost) - $medical - $admin - $da
        $begin = $valuation.AddYears($i)
        $end = $valuation.AddYears($i + 1)
        $interest = $debt * $d['Opening financing cost'][$i] / 100d
        if ($fixInterest) { $interest = Annual-Interest $begin $end $debt ($d['Opening financing cost'][9] / 100d) }
        $ni = Cash-After-Tax ($ebit - $interest)
        $newWc = $liqTarget - $claimsTarget + ($receivables + $prepaid - $government - $accrued - $deferred) *
            $premium / $measuredPremium
        $wcInvestment = $newWc - $wc
        $netInvestment = $capex + $wcInvestment - $da
        $debtChange = $borrow * $netInvestment
        $equityCash = $ni + $da - $capex - $wcInvestment + $debtChange
        $debt += $debtChange
        $fixed += $capex - $tangible
        $intangibles -= $intangible
        $incomeEquity += $ni - $equityCash
        $balanceEquity = $newWc + $netOther + $fixed + $intangibles - $debt
        $maxDiff = [math]::Max($maxDiff, [math]::Abs($balanceEquity - $incomeEquity))
        $coverage = ($ebit + $da + $sbc) / $interest
        $creditMinimum = [math]::Min($creditMinimum, $coverage)
        $minimumCash = [math]::Min($minimumCash, $equityCash)
        $discountWeight *= (1d / (1d + $rate))
        $yearPv = $equityCash * $discountWeight
        $periodPv += $yearPv
        $results.Add([pscustomobject]@{
            Period = $i + 1; Date = $end; Medicaid=$md; Medicare=$mc; Marketplace=$market; Premium=$premium
            Revenue=$revenue; Medical=$medical; Admin=$admin; Tangible=$tangible; Intangible=$intangible; DA=$da
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; NetIncome=$ni; Capex=$capex; Claims=$claimsTarget
            Wc=$newWc; WcInvestment=$wcInvestment; NetInv=$netInvestment; Owner=$equityCash; PV=$yearPv
            Liquid=$liqTarget; Debt=$debt; Borrowed=$debtChange; Equity=$balanceEquity; Coverage=$coverage
        })
        $wc = $newWc
        $liquid = $liqTarget
        $service *= (1d + $serviceGrowth)
        $lastDec = $newDec
    }
    if ($maxDiff -gt .00000001d) { throw "Failed equity reconciliation for outcome $case." }
    $last = $results[9]
    $g = $terminalGrowth[$case]
    $terminalEbit = (1d + $g) * $last.EBIT
    $terminalNopat = $terminalEbit * (1d - $taxRate)
    $terminalInterest = $debt * $d['Opening financing cost'][9] / 100d
    if ($fixInterest) {
        $terminalInterest = Annual-Interest $valuation.AddYears(10) $valuation.AddYears(11) $debt ($d['Opening financing cost'][9] / 100d)
    }
    $terminalIncome = Cash-After-Tax ($terminalEbit - $terminalInterest)
    $terminalNetInv = $terminalNopat * $g / $rate
    $terminalCash = $terminalIncome - (1d - $borrow) * $terminalNetInv
    $terminalValue = $terminalCash / ($rate - $g)
    $terminalPv = $terminalValue * $discountWeight
    $raw = ($periodPv + $terminalPv + $excess) / $shares
    return [pscustomobject]@{
        Case=$case; Raw=$raw; Value=[math]::Max(0d,$raw); Prior=$periodPv; TerminalPV=$terminalPv; NOPAT=$terminalNopat
        TermInv=$terminalNetInv; TermCash=$terminalCash; TV=$terminalValue; TermInterest=$terminalInterest
        BS=$maxDiff; MinCoverage=$creditMinimum; MinOwner=$minimumCash; Rows=$results
        Calendar=$calendarOne; Q4Ebit=$q4Operating; Q4NI=$q4Income; Weight10=$discountWeight
    }
}
$assetResidual = 15652d - 11497d - 2073d - 267d - (3359d + 576d + 324d + 129d) * $distressHaircut - $distressCosts
$distressFactor = 1d
foreach ($year in 1..$restorationYear) { $distressFactor *= (1d + $r) }
$distressPV = $assetResidual / $distressFactor
"Outcome D waterfall $assetResidual; unfloored $(Round-Display ($distressPV / $shares)); floored 0"
"Opening face note coupons $actualOpeningCoupon; annual residual interest $residualInterest"

$previousWeighted = 0d
foreach ($step in 0..3) {
    $weighted = 0d
    $fixedFlorida = $step -ge 1
    $fixedInterest = $step -ge 2
    $fixedRunoff = $step -ge 3
    foreach ($case in $caseIds) {
        $v = Measure-Case $case $r $true $false $fixedFlorida $fixedInterest $fixedRunoff
        $weighted += $v.Value * $probability[$case]
        $sens = @(
            (Measure-Case $case ($r - .01d) $true $false $fixedFlorida $fixedInterest $fixedRunoff).Value
            (Measure-Case $case ($r + .01d) $true $false $fixedFlorida $fixedInterest $fixedRunoff).Value
            (Measure-Case $case $r $false $false $fixedFlorida $fixedInterest $fixedRunoff).Value
            (Measure-Case $case $r $true $true $fixedFlorida $fixedInterest $fixedRunoff).Value
        )
        "Pass $step case $case value=$(Round-Display $v.Value); sensitivities=" + (($sens | ForEach-Object { Round-Display $_ }) -join ', ')
        $facts = @($v.Calendar.Premium, $v.Calendar.NetIncome, $v.Q4Ebit, $v.Q4NI, $v.Prior,
            $v.NOPAT, $v.TermInv, $v.TermCash, $v.TV, $v.TerminalPV, $v.TermInterest, $v.MinCoverage, $v.MinOwner)
        'CY27 premium/NI, Q4 EBIT/NI, explicit PV, terminal NOPAT/investment/OCF/TV/PV/interest, minimum coverage and cash = ' +
            (($facts | ForEach-Object { Round-Display $_ }) -join ' | ')
        $penultimate = $v.Rows[8]
        $last = $v.Rows[9]
        $anchor = $v.Rows[$preFade - 1]
        $p1 = $v.Rows[0]
        $p3 = $v.Rows[2]
        $metrics = @(
            ($p1.Margin * 100d)
            ($anchor.Margin * 100d)
            ($last.Margin * 100d)
            (($last.Premium / $penultimate.Premium - 1d) * 100d)
            (($p3.EBIT - $p1.EBIT) / ($p3.Revenue - $p1.Revenue) * 100d)
            (($last.EBIT - $anchor.EBIT) / ($last.Revenue - $anchor.Revenue) * 100d)
            ($last.Wc * $terminalGrowth[$case] + ($last.Capex - $last.DA) * (1d + $terminalGrowth[$case]))
        )
        'P1/P5/P10 margin pct, P10 premium growth pct, P1-P3/P5-P10 incremental EBIT pct, reinvestment implied by scaling P10 = ' +
            (($metrics | ForEach-Object { Round-Display $_ }) -join ' | ')
        "Balance error=$($v.BS); discount weight 10=$($v.Weight10)"
        if ($step -eq 0 -or $step -eq 3) {
            "Period | premium | revenue | medical | admin | D&A | EBIT | interest | NI | capex | WC investment | net investment | borrowing | OCF | PV | liquid | debt | equity | coverage"
            foreach ($row in $v.Rows) {
                $cells = @($row.Premium,$row.Revenue,$row.Medical,$row.Admin,$row.DA,$row.EBIT,$row.Interest,$row.NetIncome,
                    $row.Capex,$row.WcInvestment,$row.NetInv,$row.Borrowed,$row.Owner,$row.PV,$row.Liquid,$row.Debt,$row.Equity,$row.Coverage)
                "$($row.Period) | " + (($cells | ForEach-Object { Round-Display $_ }) -join ' | ')
            }
        }
    }
    "Pass $step weighted $(Round-Display $weighted), change $(Round-Display ($weighted - $previousWeighted))"
    $previousWeighted = $weighted
}
