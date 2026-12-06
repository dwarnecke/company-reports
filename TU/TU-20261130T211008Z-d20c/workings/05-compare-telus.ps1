$ErrorActionPreference = 'Stop'

# Québecor November 16 transaction deck, page 2 footnote 3. CAD forecast
# operands are from MarketScreener's annual and quarterly results tables.
$buyerDealShares = 230.6d
$buyerUnconsolidatedCad = 10d
$streetSales = @(20128d,20143d,20132d)
$streetQuarterSales = @(5160d,4990d,4933d,5031d)
$streetIncome = @(-2230d,881d,1069d)
$streetQuarterIncome = 99.86d
$streetEps = @(-1.39d,.53d,.63d)
$streetQuarterEps = .10d
$swsCanadaRate = .0702d
$swsUsRate = .0771d
# Infer approximate terminal g from the rounded year-10 FCF and terminal
# value disclosed in each report. Both source operands are CAD billions.
$swsCanadaGrowth = ($swsCanadaRate*109.3d-4.0d)/(109.3d+4.0d)
$swsUsGrowth = ($swsUsRate*114.7d-4.2d)/(114.7d+4.2d)
$swsBasicShares = 1592d
$swsFairCad = 48.44d
$swsFairUsd = 33.42d
$morningstarFairCad = 14.50d
$barclaysMultiple = 8.4d
$telusCashRent = 736d
$reportedLeaseLiability = 3238d

# Reuse the independently reconstructed operating drivers and cash flows.
. "$PSScriptRoot\04-refute-telus.ps1" | Out-Null
if ((Discount 121d .10d 2) -ne 100d) { throw 'Known-answer test failed.' }
$buyerInvestment = Money $buyerUnconsolidatedCad

function Fmt([decimal]$number) { $number.ToString('0.000000',[cultureinfo]::InvariantCulture) }
function DisplayPrice([decimal]$number) { $number.ToString('0.00',[cultureinfo]::InvariantCulture) }

function W4-TuValue($valuation,[decimal]$discountRate,[decimal]$continuingStockValue,[decimal]$buyerShares,[switch]$NoDraw) {
    $closingCash = $bidCash
    if ($NoDraw) { $closingCash *= $buyerShares / ($buyerShares + $bidShares*$tu) }
    [math]::Max(0d,($valuation.PvTelus+$surplus)/$tu + (Discount ($closingCash+$bidShares*$continuingStockValue) $discountRate 2))
}

function Reprice([int]$which,$valuation,[decimal]$discountRate,[decimal]$terminalValue,[switch]$NoDraw,[switch]$FirmCash,[switch]$PreviousAssets) {
    if ($which -eq 5) { return (Simulate 5 $discountRate 2).Price }
    if ($which -eq 3) {
        $closingEquity = $buyerSurplus + (Discount $terminalValue $discountRate 8)
        if (-not $PreviousAssets) { $closingEquity += $buyerInvestment }
        if ($FirmCash) {
            $closingEquity -= $valuation.Rows[1].Debt
            foreach ($row in $valuation.Rows | Select-Object -Skip 2) {
                $closingEquity += Discount ($row.Ni+$row.Interest*(1-$tax)-$row.NetInvestment) $discountRate ($row.Period-2)
            }
        } else { $closingEquity += $valuation.PvBuyer }
        $stockValue = [math]::Max(0d,$closingEquity) / ($buyerDealShares+$bidShares*$tu)
        return W4-TuValue $valuation $discountRate $stockValue $buyerDealShares -NoDraw:$NoDraw
    }
    $equity = $surplus + (Discount $terminalValue $discountRate 10)
    if ($FirmCash) {
        $equity -= $funding
        foreach ($row in $valuation.Rows) {
            $equity += Discount ($row.Ni+$row.Interest*(1-$tax)-$row.NetInvestment) $discountRate $row.Period
        }
        if ($which -eq 0) { $equity += Discount (Money 1080) $discountRate 1 }
    } else { $equity += $valuation.PvTelus }
    [math]::Max(0d,$equity/$tu)
}

$original = for ($k=0; $k -lt $ids.Count; $k++) { Simulate $k $rate 2 }
$sharesOnly = @($original | ForEach-Object { $_.Price })
$sharesOnly[3] = Reprice 3 $original[3] $rate $original[3].Terminal -PreviousAssets
$buyerOther -= $buyerInvestment
$correctedOperations = $original.Clone()
$correctedOperations[3] = Simulate 3 $rate 2
$updated = for ($k=0; $k -lt $ids.Count; $k++) {
    if ($k -eq 5) { $correctedOperations[$k].Price }
    else { Reprice $k $correctedOperations[$k] $rate $correctedOperations[$k].Terminal }
}
function Weighted($values) {
    $sum = 0d
    for ($s=0; $s -lt $ids.Count; $s++) { $sum += $odds[$s]*$values[$s] }
    $sum
}
$baseValue = Weighted $updated
$priorValue = Weighted @($original | ForEach-Object { $_.Price })
$sharesOnlyValue = Weighted $sharesOnly
"Base = $(Fmt $priorValue) corrected = $(Fmt $baseValue) C1 effect = $(Fmt ($sharesOnlyValue-$priorValue)) C2 effect = $(Fmt ($baseValue-$sharesOnlyValue))"
"W4 after C1 = $(Fmt $sharesOnly[3]); buyer non-operating asset USD m $(Fmt $buyerInvestment)"
"Buyer standalone diluted shares = $buyerDealShares combined = $($buyerDealShares+$bidShares*$tu)"
"Implied SWS terminal rates Toronto $(Fmt (100*$swsCanadaGrowth))%, NYSE $(Fmt (100*$swsUsGrowth))%"
for ($k=0; $k -lt $ids.Count; $k++) { "$($ids[$k]) $(Fmt $original[$k].Price) -> $(Fmt $updated[$k])" }

$rates = @(($rate-.01d),($rate+.01d),$rate,$rate)
for ($mode=0; $mode -lt $rates.Length; $mode++) {
    $rd = $rates[$mode]
    $valuation = Simulate 3 $rd 2 -NoDraw:($mode -eq 2) -Freeze:($mode -eq 3)
    "W4 sensitivity $mode = $(Fmt (Reprice 3 $valuation $rd $valuation.Terminal -NoDraw:($mode -eq 2)))"
}

# Quarter dates, not calendar years, control the annual consensus calculation.
$firstNine27 = $streetQuarterSales[1]+$streetQuarterSales[2]+$streetQuarterSales[3]
$impliedQ427 = $streetSales[1]-$firstNine27
$streetRevenuePeriod = @((Money ($streetQuarterSales[0]/3+$firstNine27+2*$impliedQ427/3)),(Money ($impliedQ427/3+11*$streetSales[2]/12)))
$streetIncomePeriod = @((Money ($streetQuarterIncome/3+11*$streetIncome[1]/12)),(Money ($streetIncome[1]/12+11*$streetIncome[2]/12)))
$streetTimeOnlyEps = @((Money ($streetQuarterEps/3+11*$streetEps[1]/12)),(Money ($streetEps[1]/12+11*$streetEps[2]/12)))
"Implied Q4 2027 net sales CAD m $impliedQ427"
"Consensus inferred annual EPS divisors, diagnostic only: $(Fmt ($streetIncome[1]/$streetEps[1])) / $(Fmt ($streetIncome[2]/$streetEps[2]))"
for ($p=0; $p -lt 2; $p++) {
    $consensusSales = $streetRevenuePeriod[$p]
    $consensusIncome = $streetIncomePeriod[$p]
    $w1 = $original[0].Rows[$p]
    $goingConcernWeight = 0d
    $sales = 0d
    $income = 0d
    for ($k=0; $k -lt 5; $k++) {
        $goingConcernWeight += $odds[$k]
        $sales += $odds[$k]*$original[$k].Rows[$p].Sales
        $income += $odds[$k]*$original[$k].Rows[$p].Ni
    }
    $sales /= $goingConcernWeight
    $income /= $goingConcernWeight
    $netGap = $consensusIncome-$w1.Ni
    $rawScale = ($consensusSales-$w1.Sales)*$w1.Ni/$w1.Sales
    "P$($p+1) consensus $(Fmt $consensusSales) $(Fmt $consensusIncome) earnings per 1615m shares $(Fmt ($consensusIncome/$tu)) published EPS time-only $(Fmt $streetTimeOnlyEps[$p])"
    "P$($p+1) W1 $(Fmt $w1.Sales) $(Fmt $w1.Ni) $(Fmt ($w1.Ni/$tu)); conditional weighted $(Fmt $sales) $(Fmt $income) $(Fmt ($income/$tu))"
    "P$($p+1) net gap $(Fmt $netGap) raw scale $(Fmt $rawScale) residual $(Fmt ($netGap-$rawScale))"
}

function BridgedTerminal([int]$which,$valuation,[decimal]$r,[decimal]$growth,[decimal]$newCapitalReturn,[switch]$HoldLastCash,[switch]$FirmCash) {
    $last = $valuation.Rows[9]
    if ($HoldLastCash) { return $last.Cash*(1+$growth)/($r-$growth) }
    $baseGrowth = $trend[$which]
    $nextNci = $last.Nci*(1+$growth)
    $netInvestment = $valuation.Nopat*(1+$growth)/(1+$baseGrowth)*$growth/$newCapitalReturn
    $nopat = $valuation.Nopat*(1+$growth)/(1+$baseGrowth)
    if ($FirmCash) { return ($nopat-$nextNci-$netInvestment)/($r-$growth) }
    # Recover fixed opening-debt interest net of tax from the reconstructed
    # year-11 owner income and preserve it when changing only terminal growth.
    $income = $valuation.TerminalCash+(1-$share)*$valuation.Reinvestment
    $interestAfterTax = $valuation.Nopat-$last.Nci*(1+$baseGrowth)-$income
    ($nopat-$nextNci-$interestAfterTax-(1-$share)*$netInvestment)/($r-$growth)
}

function SwsSteps([decimal]$swsRate,[decimal]$swsPerpetuity) {
    $cashFlows = for ($k=0; $k -lt 5; $k++) { Simulate $k $swsRate 2 }
    $recovery = (Simulate 5 $swsRate 2).Price
    $rateOnly = for ($k=0; $k -lt 5; $k++) { Reprice $k $cashFlows[$k] $swsRate $cashFlows[$k].Terminal }
    $growthOnly = for ($k=0; $k -lt 5; $k++) {
        $terminal = BridgedTerminal $k $cashFlows[$k] $swsRate $swsPerpetuity $ret
        Reprice $k $cashFlows[$k] $swsRate $terminal
    }
    $providerCash = for ($k=0; $k -lt 5; $k++) {
        $terminal = BridgedTerminal $k $cashFlows[$k] $swsRate $swsPerpetuity $ret -HoldLastCash
        Reprice $k $cashFlows[$k] $swsRate $terminal
    }
    $one = Weighted (@($rateOnly)+@($recovery))
    $two = Weighted (@($growthOnly)+@($recovery))
    $three = Weighted (@($providerCash)+@($recovery))
    $separateAssets = ($odds[0]+$odds[1]+$odds[2]+$odds[3]+$odds[4])*$surplus/$tu
    $separateAssets += $odds[3]*(Discount ($bidShares*($buyerSurplus+$buyerInvestment)/($buyerDealShares+$bidShares*$tu)) $swsRate 2)
    $four = $three-$separateAssets
    $five = $four*$tu/$swsBasicShares
    @($baseValue,$one,$two,$three,$four,$five)
}

function PrintSteps([string]$name,$steps) {
    for ($step=1; $step -lt $steps.Length; $step++) {
        "$name step $step effect $(Fmt ($steps[$step]-$steps[$step-1])) -> $(Fmt $steps[$step])"
    }
}

$noMoat = for ($k=0; $k -lt 5; $k++) {
    $terminal = BridgedTerminal $k $correctedOperations[$k] $rate $trend[$k] $rate
    Reprice $k $correctedOperations[$k] $rate $terminal
}
$firm = for ($k=0; $k -lt 5; $k++) {
    $terminal = BridgedTerminal $k $correctedOperations[$k] $rate $trend[$k] $rate -FirmCash
    Reprice $k $correctedOperations[$k] $rate $terminal -FirmCash
}
$morningstarSteps = @($baseValue,(Weighted (@($noMoat)+@($updated[5]))),(Weighted (@($firm)+@($updated[5]))))
PrintSteps 'Morningstar' $morningstarSteps
PrintSteps 'SWS Toronto' (SwsSteps $swsCanadaRate $swsCanadaGrowth)
PrintSteps 'SWS NYSE' (SwsSteps $swsUsRate $swsUsGrowth)

$multiplePath = for ($k=0; $k -lt $ids.Count; $k++) {
    if ($k -ge 3 -and $k -ne 4) { $updated[$k]; continue }
    $annual = $original[$k].Rows[0]
    $annualComparable = ($annual.Ebit+$annual.Da-($estimateEbit+$estimateDa)/3)*12/11+(Money $telusCashRent)
    $equity = $barclaysMultiple*$annualComparable-$funding-(Money $reportedLeaseLiability)-$minorities+$surplus
    [math]::Max(0d,$equity/$tu)
}
PrintSteps 'Barclays reported' @($baseValue,(Weighted $multiplePath))
"Outside values Morningstar=$(Fmt (Money $morningstarFairCad)) SWS Toronto=$(Fmt (Money $swsFairCad)) SWS NYSE=$(Fmt $swsFairUsd)"
