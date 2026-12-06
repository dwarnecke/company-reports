param([decimal]$RateOverride = 0d, [switch]$ApplyFairValue, [switch]$Export)
$ErrorActionPreference = 'Stop'
# Import the specified assumptions, never the prior model's calculated schedules.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$calculationCheck = 100d / ((1d + .10d) * (1d + .10d))
if ([decimal]::Round($calculationCheck, 6) -ne 82.644628d) { throw 'Decimal check' }

# Reported amounts independently keyed from the 2025 10-K, 2026 Q3 10-Q and Q3 letter.
$balance = @{
    Cash=1239.607d; Short=134.294d; Long=110.120d; AR=142.056d; DeferredCosts=106.188d
    Prepaids=29.582d; AP=13.740d; Accrued=70.536d; Advances=513.567d
    PPE=53.020d; Intangibles=26.216d; Goodwill=40.341d; LeaseAsset=73.359d; LeaseDebt=84.216d
    RestrictedCash=2.735d; OtherAssets=4.422d
    TaxAssets=203.605d; TaxAR=.618d; TaxAP=2.265d; DTL=.242d; GAAPEquity=1481.597d; Debt=0d
}
$fy2025 = @{ Sales=1037.589d; EBIT=135.570d; NI=414.065d }
$nine25 = @{ Sales=754.721d; EBIT=92.116d; NI=372.111d }
$nine26 = @{ Sales=899.428d; EBIT=102.668d; NI=103.783d }
$lastQuarter = @{ Sales=309.007d; EBIT=24.196d; NI=27.165d; Interest=12.426d }
$q4Guidance = @{ Sales=322d; AdjustedEBITDA=84d; Bookings=382d; FYCompPct=.14d }
$quarterElapsed = [decimal]($valuationDate - [datetime]'2026-09-30').Days /
    [decimal]([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$remainingQuarter = 1d - $quarterElapsed
$nextFYportion = 1d - $remainingQuarter * $q4Guidance.Sales / ($q4Guidance.Sales + $nine26.Sales)
$quarterSBC = ($q4Guidance.Sales + $nine26.Sales) * $q4Guidance.FYCompPct - 120.334d
$quarterEBIT = $q4Guidance.AdjustedEBITDA - $quarterSBC - $q4.DA - $q4.Adjustment
$quarterOperatingWC = $q4.AR + $q4.DCR + $q4.Prepaid - $q4.AP - $q4.Accrued - $q4.Deferred
$liquidity = $balance.Cash + $balance.Short + $balance.Long
$q4Cash = $quarterEBIT + $quarterSBC - $q4.CashTax + $q4.DA - $quarterOperatingWC - $q4.Capex + $lastQuarter.Interest
$excess = $liquidity + $quarterElapsed * $q4Cash - (82d - 76.455d) - $minimumCash
# September 2026 Form 10-Q, Note 3. Fair value of cash and investments includes the Level 3 SAFE.
$reportedFairValue = 1482.597d
$fairValueAdjustment = $reportedFairValue - $liquidity
if ($ApplyFairValue) { $excess += $fairValueAdjustment }
$fullyDiluted = 40.779003d + 6.399257d + 2.638d + .413d + .600d
if ($fullyDiluted -ne $shares) { throw 'Share denominator mismatch.' }
$historicCapital = $balance.GAAPEquity + $balance.Debt - ($liquidity - $minimumCash) -
    ($balance.TaxAssets + $balance.TaxAR - $balance.TaxAP - $balance.DTL)
$leverage = $balance.Debt / $historicCapital
$historicalTTM = foreach ($field in @('Sales','EBIT','NI')) {
    [pscustomobject]@{ Line=$field; TTM=$fy2025[$field]+$nine26[$field]-$nine25[$field] }
}
$rate = .0508d + .0462d
if ($RateOverride -gt 0d) { $rate = $RateOverride }
$g = $growth
$p = @{}
$probabilityTotal = 0d
foreach ($key in $probabilities.Keys) {
    $p[$key] = [decimal]$probabilities[$key]
    $probabilityTotal += $p[$key]
    if ($p[$key] -ge .10d -and ($p[$key] % .05d) -ne 0d) { throw "Probability increment $key." }
    if (($p[$key] % .01d) -ne 0d) { throw "Probability precision $key." }
}
if ([Math]::Abs($probabilityTotal - 1d) -gt .000000001d) { throw 'Probability sum.' }

$revenueFields = 'MAU Attach Yield Impressions CPM Buyers Orders OrderPrice Tests TestFee Residual' -split ' '
$costFields = 'Fee Hosting AI Support Ads TestCost RD Sales Admin SBC DA Physical Software Deals Advances Receivables' -split ' '
$nwcFields = @('Cash','AR','DCR','Prepaid','AP','Accrued','Deferred')
$operatingAssets = @('Cash','AR','DCR','Prepaid','Fixed','AcquisitionAssets','Tax','Restricted','LeaseAsset','OtherAssets')
$operatingObligations = @('AP','Accrued','Deferred','LeaseLiability','Debt')

function Get-Vector([string]$Table, [string[]]$Fields, [int]$Year) {
    $points = @{}
    foreach ($line in $Table.Trim() -split '\r?\n') {
        $values = @($line.Trim() -split '\s+' | ForEach-Object {
            [decimal]::Parse($_,[Globalization.CultureInfo]::InvariantCulture)
        })
        $points[[int]$values[0]] = $values
    }
    $earlier = [int]($points.Keys | Where-Object { $_ -le $Year } | Sort-Object -Descending | Select-Object -First 1)
    $later = [int]($points.Keys | Where-Object { $_ -ge $Year } | Sort-Object | Select-Object -First 1)
    $part = 0d
    if ($later -ne $earlier) { $part = [decimal]($Year - $earlier) / [decimal]($later - $earlier) }
    $result = @{}
    for ($i=0; $i -lt $Fields.Count; $i++) {
        $column = $i + 1
        $result[$Fields[$i]] = $points[$earlier][$column] * (1d - $part) + $points[$later][$column] * $part
    }
    $result
}
function Get-Stream($Cohort) {
    $free = $Cohort.MAU * (1d - $Cohort.Attach)
    @{
        Sub=$Cohort.MAU * $Cohort.Attach * $Cohort.Yield
        Ad=$free * $Cohort.Impressions / 1000d * $Cohort.CPM
        Test=$Cohort.Tests * $Cohort.TestFee
        IAP=$Cohort.MAU * $Cohort.Buyers * $Cohort.Orders * $Cohort.OrderPrice
        Other=$Cohort.Residual
    }
}
function Get-Sum($Object, [string[]]$Names) {
    $result = 0d
    foreach ($name in $Names) { $result += $Object[$name] }
    $result
}
function Get-NWC($s) {
    (Get-Sum $s @('Cash','AR','DCR','Prepaid')) - (Get-Sum $s @('AP','Accrued','Deferred'))
}
function Get-StartingSheet {
    @{
        Cash=$minimumCash; AR=$balance.AR + $q4.AR * $quarterElapsed
        DCR=$balance.DeferredCosts + $q4.DCR * $quarterElapsed
        Prepaid=$balance.Prepaids + $q4.Prepaid * $quarterElapsed
        AP=$balance.AP + $q4.AP * $quarterElapsed; Accrued=$balance.Accrued + $q4.Accrued * $quarterElapsed
        Deferred=$balance.Advances + $q4.Deferred * $quarterElapsed
        Fixed=$balance.PPE + $balance.Intangibles + ($q4.Capex - $q4.DA) * $quarterElapsed
        AcquisitionAssets=$balance.Goodwill; Tax=$usableTax; Restricted=$balance.RestrictedCash
        LeaseAsset=$balance.LeaseAsset; LeaseLiability=$balance.LeaseDebt; OtherAssets=$balance.OtherAssets
        Debt=$balance.Debt
    }
}

function Rebuild([string]$ID, [decimal]$Discount, [bool]$NoBorrow = $false, [bool]$Frozen = $false) {
    if ($ID -eq 'D') {
        $gross = $recover.Cash + $recover.AR + $recover.PPESale + $recover.IPSale
        $priority = $recover.Refunds + $recover.OtherTrade + $recover.LeaseExit + $recover.WindDown
        $discountFactor = 1d
        for ($i=0; $i -lt $recover.FailureYear; $i++) { $discountFactor /= 1d + $Discount }
        $unfloored = ($gross - $priority) * $discountFactor / $fullyDiluted
        return [pscustomobject]@{ ID=$ID; Value=[Math]::Max(0d,$unfloored); Unfloored=$unfloored; PV=($gross-$priority)*$discountFactor }
    }
    $coreID = $ID
    $years = 10
    $freezeYear = 5
    if ($ID -in @('A','B')) { $coreID = 'A'; $years = 20; $freezeYear = 10 }
    if ($ID -eq 'E') { $freezeYear = 6 }
    $incomeStreams = @('Sub','Ad','Test','IAP','Other')
    $current = Get-StartingSheet
    $opening = $current.Clone()
    $netAssets = (Get-Sum $current $operatingAssets) - (Get-Sum $current $operatingObligations)
    $ownersCapital = $netAssets
    $df = 1d
    $futureCashPV = 0d
    $lenderShare = $leverage
    if ($NoBorrow) { $lenderShare = 0d }
    $rows = [Collections.Generic.List[object]]::new()
    for ($year=1; $year -le $years; $year++) {
        $baseUse = Get-Vector $languageInput[$coreID] $revenueFields $year
        $cost = Get-Vector $costInput[$coreID] $costFields $year
        $streams = Get-Stream $baseUse
        $totalUsers = $baseUse.MAU
        $adjacentSales = 0d
        if ($ID -eq 'B') {
            $expansion = Get-Vector $adjacentInput $revenueFields $year
            $fromExpansion = Get-Stream $expansion
            foreach ($stream in $incomeStreams) { $streams[$stream] += $fromExpansion[$stream] }
            $adjacentSales = Get-Sum $fromExpansion $incomeStreams
            $totalUsers += $expansion.MAU
        }
        $fullRevenue = Get-Sum $streams $incomeStreams
        $networkCosts = ($streams.Sub + $streams.IAP) * $cost.Fee +
            $totalUsers * ($cost.Hosting + $cost.AI + $cost.Support) +
            $streams.Ad * $cost.Ads + $baseUse.Tests * $cost.TestCost
        $ebit = $fullRevenue * (1d - $cost.RD - $cost.Sales - $cost.Admin - $cost.SBC - $cost.DA) -
            $networkCosts - $adjacentSales * $levers.AdjacentRD
        $depreciation = $fullRevenue * $cost.DA
        $plantAndSoftware = $fullRevenue * ($cost.Physical + $cost.Software)
        $deals = $fullRevenue * $cost.Deals
        if ($year -eq 1) {
            foreach ($stream in $incomeStreams) {
                $streams[$stream] = $remainingQuarter * $q4[$stream] + $nextFYportion * $streams[$stream]
            }
            $ebit = $remainingQuarter * $quarterEBIT + $nextFYportion * $ebit
            $depreciation = $remainingQuarter * $q4.DA + $nextFYportion * $depreciation
            $plantAndSoftware = $remainingQuarter * $q4.Capex + $nextFYportion * $plantAndSoftware
            $deals = $remainingQuarter * $q4.OtherReinvestment + $nextFYportion * $deals
        }
        $sales = Get-Sum $streams $incomeStreams
        $customerAdvances = $cost.Advances * $streams.Sub + .15d * $streams.Test
        $next = @{
            Cash=$cashPct * $sales; AR=$cost.Receivables * $sales
            DCR=$customerAdvances * (.15d + .05d * $cost.Fee / .176d)
            Prepaid=.024d * $sales; AP=.043d * $networkCosts; Accrued=.058d * $sales
            Deferred=$customerAdvances; LeaseAsset=$opening.LeaseAsset; LeaseLiability=$opening.LeaseLiability
            Restricted=$opening.Restricted; OtherAssets=$opening.OtherAssets
        }
        if ($Frozen -and $year -eq $freezeYear) {
            $hold = @{ EBIT=$ebit/$sales; DA=$depreciation/$sales; Capex=$plantAndSoftware/$sales }
            foreach ($field in $nwcFields) { $hold[$field] = $next[$field] / $sales }
        }
        if ($Frozen -and $year -gt $freezeYear) {
            $ebit = $hold.EBIT * $sales
            $depreciation = $hold.DA * $sales
            $plantAndSoftware = $hold.Capex * $sales
            foreach ($field in $nwcFields) { $next[$field] = $hold[$field] * $sales }
        }
        $investmentWC = (Get-NWC $next) - (Get-NWC $current)
        $next.Fixed = $current.Fixed + $plantAndSoftware - $depreciation
        $next.AcquisitionAssets = $current.AcquisitionAssets + $deals
        $financing = $lenderShare * ($next.Fixed - $current.Fixed + $deals + $investmentWC)
        $next.Debt = $current.Debt + $financing
        $preTax = $ebit - $current.Debt * $treasury
        $normalTax = [Math]::Max(0d,$taxRate*$preTax)
        $taxSaving = [Math]::Min($current.Tax,[Math]::Min($taxUseCeiling,[Math]::Max(0d,$normalTax-$cashTaxFloor*$preTax)))
        $cashTax = $normalTax - $taxSaving
        $next.Tax = $current.Tax - $taxSaving
        $netIncome = $preTax - $normalTax
        $ownerFlow = $preTax - $cashTax + $depreciation - $plantAndSoftware - $investmentWC - $deals + $financing
        $ownersCapital += $netIncome - $ownerFlow
        $assets = Get-Sum $next $operatingAssets
        $liabilities = Get-Sum $next $operatingObligations
        $difference = $assets - $liabilities - $ownersCapital
        if ([Math]::Abs($difference) -gt .0000001d) { throw "Operating balance difference $ID / $year : $difference" }
        $df /= 1d + $Discount
        $periodPV = $ownerFlow * $df
        $futureCashPV += $periodPV
        $rows.Add([pscustomobject]@{
            ID=$ID; Year=$year; FY2027Basis=$fullRevenue; Revenue=$sales; Sub=$streams.Sub; Ad=$streams.Ad
            Test=$streams.Test; IAP=$streams.IAP; Other=$streams.Other; EBIT=$ebit; SubInterest=$current.Debt*$treasury
            BookTax=$normalTax; CashTax=$cashTax; NetIncome=$netIncome; DA=$depreciation; Capex=$plantAndSoftware
            dWC=$investmentWC; OtherInvest=$deals; Borrowed=$financing; OwnerCF=$ownerFlow; PV=$periodPV
            Assets=$assets; Liabilities=$liabilities; Equity=$ownersCapital; BalanceError=$difference
        })
        $current = $next
    }
    $terminalEBIT = $ebit * (1d + $g)
    $nopat = $terminalEBIT * (1d - $taxRate)
    $terminalReinvestment = $nopat * $g / $Discount
    $terminalCash = $nopat - $current.Debt * $treasury * (1d - $taxRate) -
        $terminalReinvestment * (1d - $lenderShare)
    $terminalPV = $terminalCash * $df / ($Discount - $g)
    $unfloored = ($excess + $futureCashPV + $terminalPV) / $fullyDiluted
    [pscustomobject]@{
        ID=$ID; Value=[Math]::Max(0d,$unfloored); Unfloored=$unfloored; PV=$futureCashPV; TerminalPV=$terminalPV
        NOPAT=$nopat; TerminalReinvestment=$terminalReinvestment; Rows=$rows
    }
}

$calculated = @{}
$comparisons = @(Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv'))
$summary = foreach ($id in $p.Keys | Sort-Object) {
    $case = Rebuild $id $rate
    $calculated[$id] = $case
    $minus = (Rebuild $id ($rate - .01d)).Value
    $plus = (Rebuild $id ($rate + .01d)).Value
    $noBorrow = (Rebuild $id $rate $true).Value
    $frozen = (Rebuild $id $rate $false $true).Value
    $stored = $comparisons | Where-Object ID -eq $id
    $maxDifference = 0d
    $growth = 0d
    if ($id -ne 'D') {
        $schedule = @(Import-Csv (Join-Path $PSScriptRoot "02-model-$id-schedule.csv"))
        $sharedFields = 'Revenue Sub Ad Test IAP Other EBIT BookTax CashTax NetIncome DA Capex dWC OtherInvest Borrowed OwnerCF PV Assets Liabilities Equity' -split ' '
        for ($i=0; $i -lt $case.Rows.Count; $i++) {
            foreach ($field in $sharedFields) {
                $difference = [Math]::Abs([decimal]$case.Rows[$i].$field - [decimal]$schedule[$i].$field)
                $maxDifference = [Math]::Max($difference, $maxDifference)
            }
        }
        $growth = $case.Rows[$case.Rows.Count-1].Revenue / $case.Rows[$case.Rows.Count-2].Revenue - 1d
    }
    [pscustomobject]@{
        ID=$id; Probability=$p[$id]; Published=[decimal]$stored.Share; Recomputed=$case.Value
        Unfloored=$case.Unfloored; PV=$case.PV; TerminalPV=$case.TerminalPV; NOPAT=$case.NOPAT
        TerminalReinvestment=$case.TerminalReinvestment; Minus100=$minus; Plus100=$plus
        NoBorrow=$noBorrow; PreFade=$frozen; MaxRowDifference=$maxDifference; EndingGrowth=$growth
    }
}
$weighted = 0d
$printedWeighted = 0d
$weightedP1 = @{ Revenue=0d; NI=0d }
$weightedP2 = @{ Revenue=0d; NI=0d }
foreach ($row in $summary) {
    $weighted += $row.Probability * $row.Recomputed
    $printedWeighted += $row.Probability * [decimal]::Round($row.Recomputed,2)
    # D is recomputed as pre-failure operating activity for the diagnostic, using the C path.
    $schedule = $calculated[$row.ID].Rows
    if ($row.ID -eq 'D') { $schedule = $calculated.C.Rows }
    $weightedP1.Revenue += $row.Probability * $schedule[0].Revenue
    $weightedP1.NI += $row.Probability * $schedule[0].NetIncome
    $weightedP2.Revenue += $row.Probability * $schedule[1].Revenue
    $weightedP2.NI += $row.Probability * $schedule[1].NetIncome
}
$historicalTTM | Format-Table -AutoSize
"r=$rate; g=$g; shares=$fullyDiluted; operating capital=$historicCapital; L=$leverage; excess=$excess."
"Pre-date quarter share=$quarterElapsed; FY2027 stub share=$nextFYportion; estimated Q4 cash=$q4Cash; Q4 EBIT=$quarterEBIT."
"Weighted=$weighted; rounded outcomes weighted=$printedWeighted; probability sum=$probabilityTotal."
$summary | Select-Object ID,Published,Recomputed,Unfloored,MaxRowDifference,EndingGrowth | Format-Table -AutoSize
$summary | Select-Object ID,Minus100,Plus100,NoBorrow,PreFade,TerminalReinvestment | Format-Table -AutoSize
foreach ($id in @('A','B','C','E')) {
    $calculated[$id].Rows | Where-Object Year -in @(1,2,5,10,20) | Select-Object ID,Year,Revenue,NetIncome,EBIT | Format-Table -AutoSize
}
"Diagnostic weighted P1 $($weightedP1.Revenue), $($weightedP1.NI); weighted P2 $($weightedP2.Revenue), $($weightedP2.NI)."
if ($Export) {
    $summary | Export-Csv (Join-Path $PSScriptRoot '03-refute-workings.csv') -NoTypeInformation
    foreach ($id in @('A','B','C','E')) {
        $calculated[$id].Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-$id-recompute.csv") -NoTypeInformation
    }
}
