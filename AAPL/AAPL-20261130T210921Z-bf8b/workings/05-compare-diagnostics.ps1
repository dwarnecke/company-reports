$ErrorActionPreference = 'Stop'

# MarketScreener Apple annual and quarterly income statements, retrieved 2026-11-30.
# Each vector is revenue, EBIT, EBT, net income in USD millions.
[decimal[]]$providerFY27 = 528237,163384,163260,136326
[decimal[]]$providerFY28 = 571120,180769,180437,150501
[decimal[]]$providerFY29 = 607418,195340,196690,162995
[decimal[]]$providerQ1FY27 = 156430,51020,50975,42490
[decimal[]]$providerQ1FY28 = 169524,56245,55952,46641
$provider2027quarters = @(
    ,$providerQ1FY27
    ,([decimal[]](124000,37229,37165,31131))
    ,([decimal[]](120214,35541,35697,29788))
    ,([decimal[]](123666,36982,37153,31094))
)
$provider2028quarters = @(
    ,$providerQ1FY28
    ,([decimal[]](136651,43326,41253,34559))
    ,([decimal[]](132134,39928,38958,32830))
    ,([decimal[]](138226,43645,42731,35782))
)

# Conventions from the dated outside reports, for diagnostics only.
[decimal]$phillipWacc = .065
[decimal]$pierceWacc = .082
[decimal]$externalTerminalGrowth = .035
[int]$pierceHorizon = 5
[int]$msJudgmentHorizon = 5
[int]$msIllustrativeWideMoatFade = 15
[decimal]$publishedForwardMultiple = 32
[decimal]$publishedCentralShareCount = 14350
[decimal]$morningstarPublished = 290
[decimal]$phillipPublished = 310
[decimal]$piercePublished = 227.99
[decimal]$selfPublishedValue = 286.24

# Primary evidence from CFO December-quarter outlook, November 2, 2026.
[decimal]$guidedDecemberTax = .17
[decimal]$firstQuarterOperatingExpense = 20600

# Load Refute, including its exact financial inputs and audited valuation functions.
$refutePath = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
$null = . $refutePath
Check ([decimal]121/(Discount .10 2)) 100 'standalone decimal check' 0

[decimal]$taxGuidanceDays = ($fy26.AddDays(91)-$valuation).Days
[decimal]$explicitP1Days = ($valuation.AddYears(1)-$valuation).Days
[decimal]$guidanceStubEbit = ($newCalendar.GuidedGross-$firstQuarterOperatingExpense)*$taxGuidanceDays/91
[decimal]$taxDifference = (D 'taxRate' 0)-$guidedDecemberTax
[decimal]$taxGuideUnleveredDelta = $taxDifference*$guidanceStubEbit
function Add-PrimaryTaxGuidance($Case,[decimal]$DiscountRate) {
    $first = $Case.Rows[0]
    [decimal]$interestDuringStub = $first.Interest*$taxGuidanceDays/$explicitP1Days
    [decimal]$delta = $taxDifference*($guidanceStubEbit-$interestDuringStub)
    $first.Ni += $delta
    $first.Owner += $delta
    [decimal]$discountedDelta = $delta/(1+$DiscountRate)
    $first.Pv += $discountedDelta
    $Case.PvOperations += $discountedDelta
    $Case.Unfloored += $discountedDelta/$shares
    $Case.Value = [Math]::Max([decimal]0,$Case.Unfloored)
    Check $first.Assets $first.LiabilitiesAndEquity "Guidance leaves operating balance intact for $($Case.Id)"
    return $delta
}

$bridgeCases = [ordered]@{}
[decimal]$refuteWeighted = 0
[decimal]$newWeighted = 0
foreach ($bridgeId in 'A','B','C','D','E') {
    $bridgeCase = Audit-Outcome -Id $bridgeId -Rate $r -Revision 3
    [decimal]$oldValue = $bridgeCase.Value
    [decimal]$caseWeight = $probabilities['ABCDE'.IndexOf($bridgeId)]
    $refuteWeighted += $oldValue*$caseWeight
    $p1TaxBenefit = Add-PrimaryTaxGuidance $bridgeCase $r
    $bridgeCases.Add($bridgeId,$bridgeCase)
    $newWeighted += $bridgeCase.Value*$caseWeight
    $caseLow = Audit-Outcome -Id $bridgeId -Rate ($r-.01) -Revision 3
    $caseHigh = Audit-Outcome -Id $bridgeId -Rate ($r+.01) -Revision 3
    $caseFunding = Audit-Outcome -Id $bridgeId -Rate $r -Revision 3 -NoNew
    $caseHold = Audit-Outcome -Id $bridgeId -Rate $r -Revision 3 -HoldRatios
    $null = Add-PrimaryTaxGuidance $caseLow ($r-.01)
    $null = Add-PrimaryTaxGuidance $caseHigh ($r+.01)
    $null = Add-PrimaryTaxGuidance $caseFunding $r
    $null = Add-PrimaryTaxGuidance $caseHold $r
    'Tax guide {0} P1 NI and cash increase={1:F6} USDm; original/amended={2:F8}/{3:F8}; low/high/funding/hold={4:F6}/{5:F6}/{6:F6}/{7:F6}' -f
        $bridgeId,$p1TaxBenefit,$oldValue,$bridgeCase.Value,$caseLow.Value,$caseHigh.Value,$caseFunding.Value,$caseHold.Value
}
Check $refuteWeighted $weighted[3] 'starting Refute value' .00000001
'Weighted Refute/amended/tax guidance effect={0:F8}/{1:F8}/{2:F8}' -f $refuteWeighted,$newWeighted,($newWeighted-$refuteWeighted)

$dec1 = $valuation.AddYears(1)
$dec2 = $valuation.AddYears(2)
$fy29 = Fiscal-End 2029
[decimal]$q27Days = 91 + (($fy27-$fy26).Days-364)
[decimal]$q28Days = 91 + (($fy28-$fy27).Days-364)
[decimal]$q29Days = 91 + (($fy29-$fy28).Days-364)
[decimal]$exclude27 = [decimal]($valuation-$fy26).Days / $q27Days
[decimal]$include28 = [decimal]($dec1-$fy27).Days / $q28Days
[decimal]$include29 = [decimal]($dec2-$fy28).Days / $q29Days
[decimal]$normalize28Q1 = 91/$q28Days

[decimal[]]$providerQ1FY29proxy = 0,0,0,0
[decimal[]]$consensusP1 = 0,0,0,0
[decimal[]]$consensusP2 = 0,0,0,0
[decimal[]]$quarterP1 = 0,0,0,0
[decimal[]]$quarterP2 = 0,0,0,0
for ($m = 0; $m -lt 4; $m++) {
    $regularQuarter = $providerQ1FY28[$m]*$normalize28Q1
    $regularYear = $providerFY28[$m]-($providerQ1FY28[$m]-$regularQuarter)
    $providerQ1FY29proxy[$m] = $providerFY29[$m]*$regularQuarter/$regularYear
    $overlapOne = -$exclude27*$providerQ1FY27[$m]+$include28*$providerQ1FY28[$m]
    $overlapTwo = -$include28*$providerQ1FY28[$m]+$include29*$providerQ1FY29proxy[$m]
    $consensusP1[$m] = $providerFY27[$m]+$overlapOne
    $consensusP2[$m] = $providerFY28[$m]+$overlapTwo
    $sum27 = Sum @($provider2027quarters | ForEach-Object { $_[$m] })
    $sum28 = Sum @($provider2028quarters | ForEach-Object { $_[$m] })
    $quarterP1[$m] = $sum27+$overlapOne
    $quarterP2[$m] = $sum28+$overlapTwo
}

function Bn([decimal]$Amount) { return ('{0:F3}' -f ($Amount/1000)) }
function Pct([decimal]$Ratio) { return ('{0:F3}' -f ($Ratio*100)) }

"FY2027 Q1 weight removed=$exclude27 FY2028 Q1 included in P1/removed from P2=$include28 FY2029 Q1 added to P2=$include29"
'FY2029 Q1 proxy (USD bn) sales/EBIT/EBT/NI = ' + (($providerQ1FY29proxy | ForEach-Object { Bn $_ }) -join '/')
for ($j=0;$j -lt 2;$j++) {
    $number = $j+1
    $forecast = $consensusP1
    $alternative = $quarterP1
    if ($j -eq 1) { $forecast=$consensusP2; $alternative=$quarterP2 }
    $aRow = $bridgeCases.A.Rows[$j]
    [decimal]$revContribution=0;[decimal]$niContribution=0
    foreach ($bridgeId in 'A','B','C','D','E') {
        $row = $bridgeCases[$bridgeId].Rows[$j]
        $weight = $probabilities['ABCDE'.IndexOf($bridgeId)]
        $revContribution += $row.Sales*$weight
        $niContribution += $row.Ni*$weight
    }
    [decimal]$continuingMass = 1-$probabilities[5]
    'P{0} consensus revenue/NI/fixed EPS={1}/{2}/{3:F4}; alternate quarterly aggregate revenue/NI={4}/{5}' -f
        $number,(Bn $forecast[0]),(Bn $forecast[3]),($forecast[3]/$shares),(Bn $alternative[0]),(Bn $alternative[3])
    'P{0} conditional A-E revenue/NI/EPS={1}/{2}/{3:F4}; original probability mass contribution={4}/{5}/{6:F4}; A revenue/NI/EPS={7}/{8}/{9:F4}' -f
        $number,(Bn ($revContribution/$continuingMass)),(Bn ($niContribution/$continuingMass)),($niContribution/$continuingMass/$shares),
        (Bn $revContribution),(Bn $niContribution),($niContribution/$shares),(Bn $aRow.Sales),(Bn $aRow.Ni),($aRow.Ni/$shares)

    [decimal]$modelTax = 1-$aRow.Ni/($aRow.Ebit-$aRow.Interest)
    [decimal]$outsideTax = 1-$forecast[3]/$forecast[2]
    [decimal]$outsideNonOp = $forecast[2]-$forecast[1]
    [decimal]$nonOpEffect = ($outsideNonOp+$aRow.Interest)*(1-$modelTax)
    [decimal]$taxEffect = ($modelTax-$outsideTax)*$forecast[2]
    [decimal]$basis = $nonOpEffect+$taxEffect
    [decimal]$gap = $forecast[3]-$aRow.Ni
    [decimal]$scale = ($forecast[0]-$aRow.Sales)*($aRow.Ni/$aRow.Sales)
    [decimal]$margin = $gap-$basis-$scale
    Check ($basis+$scale+$margin) $gap "P$number three-part gap"
    Check ($scale+$margin) (($forecast[1]-$aRow.Ebit)*(1-$modelTax)) "P$number same-tax operating comparison"
    'P{0} gap/basis/scale/margin={1}/{2}/{3}/{4}; basis nonop/tax={5}/{6}; external EBIT/PBT={7}/{8}; external/model nonop={9}/{10}; implied/model tax={11}/{12}' -f
        $number,(Bn $gap),(Bn $basis),(Bn $scale),(Bn $margin),(Bn $nonOpEffect),(Bn $taxEffect),
        (Bn $forecast[1]),(Bn $forecast[2]),(Bn $outsideNonOp),(Bn (-$aRow.Interest)),(Pct $outsideTax),(Pct $modelTax)
}

# Linearly place the November annual run-rate data on the adjacent September dates.
foreach ($yearToCompare in 2030,2031) {
    $step = $yearToCompare-2026
    $latestNov = $valuation.AddYears($step)
    [decimal]$beforeShare = [decimal]($latestNov-(Fiscal-End $yearToCompare)).Days /
        [decimal]($latestNov-$valuation.AddYears($step-1)).Days
    foreach ($idToCompare in 'A','B') {
        $earlier = $bridgeCases[$idToCompare].Rows[$step-2]
        $later = $bridgeCases[$idToCompare].Rows[$step-1]
        $salesApprox = $earlier.Sales*$beforeShare+$later.Sales*(1-$beforeShare)
        $ebitApprox = $earlier.Ebit*$beforeShare+$later.Ebit*(1-$beforeShare)
        'FY{0} {1} approximate September revenue/operating margin={2}/{3}%' -f $yearToCompare,$idToCompare,(Bn $salesApprox),(Pct ($ebitApprox/$salesApprox))
    }
}
'Morningstar 8% through FY2030 implies FY2030 revenue (USD bn) = ' + (Bn (478834*(Discount .08 4)))

function Enterprise-Bridge {
    param([decimal]$Rate,[int]$Years,[decimal]$OverrideGrowth = -1,
        [switch]$ReturnAtCost,[int]$WideFadeYears = 0)
    [decimal]$sumPrice = 0
    foreach ($key in 'A','B','C','D','E') {
        $case = $bridgeCases[$key]
        [decimal]$cashPv = 0
        [decimal]$denom = 1
        for ($n=0;$n -lt $Years;$n++) {
            $operatingRow = $case.Rows[$n]
            $denom *= 1+$Rate
            [decimal]$unlevered = $operatingRow.Ebit*(1-(D 'taxRate' $n))-$operatingRow.Invest
            [decimal]$taxedInterest = $operatingRow.Interest*(1-(D 'taxRate' $n))
            if ($n -eq 0) {
                $unlevered += $taxGuideUnleveredDelta
                $taxedInterest += $operatingRow.Interest*$taxGuidanceDays/$explicitP1Days*$taxDifference
            }
            Check $unlevered ($operatingRow.Owner + $taxedInterest-$operatingRow.Borrow) "FCFF bridge $key $n"
            $cashPv += $unlevered/$denom
        }
        [decimal]$growth = $case.G
        if ($OverrideGrowth -ge 0) { $growth=$OverrideGrowth }
        if ($Rate -le $growth) { throw "Discount rate must exceed growth in $key." }
        [decimal]$nopat = $case.Rows[$Years-1].Ebit*(1-(D 'taxRate' 9))
        [decimal]$initialR = $case.Roc
        [decimal]$terminalR = $initialR
        if ($ReturnAtCost) { $terminalR=$Rate }
        $fadeLength = $WideFadeYears
        if ($key -eq 'E' -and $fadeLength -gt 0) { $fadeLength=1 }
        for ($s=1;$s -le $fadeLength;$s++) {
            $nopat *= 1+$growth
            $denom *= 1+$Rate
            [decimal]$returnNew = $initialR+($terminalR-$initialR)*$s/$fadeLength
            [decimal]$cash = $nopat*(1-$growth/$returnNew)
            $cashPv += $cash/$denom
        }
        $nopat *= 1+$growth
        [decimal]$terminalEnterprise = $nopat*(1-$growth/$terminalR)/($Rate-$growth)
        [decimal]$equityPrice = ($cashPv+$terminalEnterprise/$denom+$excess-$openingDebt)/$shares
        $sumPrice += [Math]::Max([decimal]0,$equityPrice)*$probabilities['ABCDE'.IndexOf($key)]
    }
    # Distress still uses the existing creditor waterfall and zero common recovery.
    return $sumPrice
}

[decimal]$allFcff = Enterprise-Bridge -Rate $r -Years 10
[decimal]$msTerminal = Enterprise-Bridge -Rate $r -Years 10 -ReturnAtCost
[decimal]$msFade = Enterprise-Bridge -Rate $r -Years 10 -ReturnAtCost -WideFadeYears $msIllustrativeWideMoatFade
[decimal]$msFive = Enterprise-Bridge -Rate $r -Years $msJudgmentHorizon -ReturnAtCost -WideFadeYears $msIllustrativeWideMoatFade
[decimal]$phillipRateOnly = Enterprise-Bridge -Rate $phillipWacc -Years 10
[decimal]$phillipGrowthStep = Enterprise-Bridge -Rate $phillipWacc -Years 10 -OverrideGrowth $externalTerminalGrowth
[decimal]$pierceRateOnly = Enterprise-Bridge -Rate $pierceWacc -Years 10
[decimal]$pierceLengthStep = Enterprise-Bridge -Rate $pierceWacc -Years $pierceHorizon
[decimal]$pierceGrowthStep = Enterprise-Bridge -Rate $pierceWacc -Years $pierceHorizon -OverrideGrowth $externalTerminalGrowth

[decimal]$weightedForwardNi = 0
foreach ($key in 'A','B','C','D','E') {
    $weightedForwardNi += $bridgeCases[$key].Rows[0].Ni*$probabilities['ABCDE'.IndexOf($key)]
}
[decimal]$multipleAtRunShares = $weightedForwardNi/$shares*$publishedForwardMultiple
[decimal]$multipleAtOutsideShares = $weightedForwardNi/$publishedCentralShareCount*$publishedForwardMultiple

function Bridge-Line([string]$Label,[decimal]$Before,[decimal]$After) {
    '{0} level={1:F5} step={2:F5}' -f $Label,$After,($After-$Before)
}
Bridge-Line 'All enterprise cash-flow switch' $newWeighted $allFcff
Bridge-Line 'Morningstar endpoint return' $allFcff $msTerminal
Bridge-Line 'Morningstar illustrative finite fade' $msTerminal $msFade
Bridge-Line 'Morningstar five-year explicit proxy' $msFade $msFive
Bridge-Line 'Phillip WACC' $allFcff $phillipRateOnly
Bridge-Line 'Phillip perpetual growth' $phillipRateOnly $phillipGrowthStep
Bridge-Line 'Pierce WACC' $allFcff $pierceRateOnly
Bridge-Line 'Pierce explicit horizon' $pierceRateOnly $pierceLengthStep
Bridge-Line 'Pierce perpetual growth' $pierceLengthStep $pierceGrowthStep
Bridge-Line 'Self-published forward multiple' $newWeighted $multipleAtRunShares
Bridge-Line 'Self-published central diluted shares' $multipleAtRunShares $multipleAtOutsideShares

'Morningstar/Phillip/Pierce/self-published unreconciled differences = {0:F5}/{1:F5}/{2:F5}/{3:F5}' -f
    ($morningstarPublished-$msFive),($phillipPublished-$phillipGrowthStep),($piercePublished-$pierceGrowthStep),
    ($selfPublishedValue-$multipleAtOutsideShares)
