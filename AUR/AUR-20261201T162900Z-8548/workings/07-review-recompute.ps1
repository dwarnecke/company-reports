# USD and shares are in millions until divided. Driver mileage inputs are thousands per truck.
# Independent recomputation using the recorded company data and stage 03 driver inputs.
param([switch]$OutcomesOnly)

$date = [datetime]::new(2026,12,1)
[decimal]$treasury = 0.0493
[decimal]$riskPremium = 0.0462
[decimal]$legacyShares = 2167.45957575
[decimal]$classA = 1730.329427
[decimal]$classB = 290.118430
[decimal]$issuedContingent = 5
[decimal]$restrictedUnits = 109
[decimal]$options = 77
[decimal]$septemberLiquidity = 141 + 893
[decimal]$operatingCash = 100
[decimal]$q4CashSpend = 250
[decimal]$q4WithholdingProxy = 23
[decimal]$q4Capex = 60
[decimal]$q4Depreciation = 8
[decimal]$septemberPpe = 189
[decimal]$technology = 617
[decimal]$openingCurrentAssets = 27
[decimal]$openingCurrentLiabilities = 100
[decimal]$otherOperatingAssets = 17 + 81 + 42
[decimal]$otherOperatingLiabilities = 80 + 8
[decimal]$fundedDebt = 0
[decimal[]]$stub = @(1.35,4,70,17,24) # December revenue, service cost, R&D, SG&A, capex.
[decimal]$federal = 0.21
[decimal]$state = 0.03
[decimal]$camt = 0.15
[decimal]$lossLimit = 0.80
[decimal]$newRegularLossShare = 0.85
[decimal]$filedRegularLoss = 2688
[decimal]$filedFederalCredits = 248
[decimal]$minimumTaxThreshold = 1000
[decimal]$q3BookNetLoss = 234
[decimal]$q3OperatingLoss = 257
[decimal[]]$annualBookLosses = @(796,748,816)
[decimal[]]$baseline25 = @(3,17,-901,-816,30,31,-9,67,188,-581,79,29,56)
[decimal[]]$baseline26Ytd = @(6,21,-767,-727,18,92,-2,2,160,-554,67,-4,44)
[decimal[]]$baseline25Ytd = @(2,11,-663,-610,17,23,-6,46,140,-435,66,12,41)
[decimal[]]$drawdownPrepayments = @(22,18,14,10,7,3,0,0,0,0)
[decimal[]]$drawdownNationalAccruals = @(90,74,60,45,30,15,0,0,0,0)
[decimal[]]$drawdownRegionalAccruals = @(65,48,35,22,12,6,0,0,0,0)
[decimal[]]$reinforceRamp = @(0,.15,.30,.45,.60,.72,.83,.91,.96,1)
[decimal[]]$milesRevision = @(220,210)
[decimal[]]$rdRevision = @(25,35)
[decimal]$distressSpend = 780
[decimal]$distressPpe = 220
[decimal]$distressPpeRecovery = 0.30
[decimal]$distressDeposit = 17
[decimal]$distressDepositRecovery = 0.50
[decimal]$distressIp = 20
[decimal[]]$distressClaims = @(108,45,20,75)
[int]$distressResolution = 2
$outcomes = @(
    @{Id='A';Name='Protected Platform';Probability=[decimal]0.20;Dataset='protected';Growth=[decimal]0.035;Nwc=[decimal]0.05;OriginalReturn=[decimal]0.18}
    @{Id='B';Name='Competitive Supply';Probability=[decimal]0.40;Dataset='competitive';Growth=[decimal]0.03;Nwc=[decimal]0.06}
    @{Id='C';Name='Regional Service';Probability=[decimal]0.25;Dataset='regional';Growth=[decimal]0.025;Nwc=[decimal]0.04}
    @{Id='D';Name='Distressed Exit';Probability=[decimal]0.15}
)

$ErrorActionPreference = 'Stop'
function Add-Decimals([decimal[]]$Items) {
    [decimal]$result = 0
    foreach ($item in $Items) { $result += $item }
    $result
}
function Assert-Near([decimal]$Observed,[decimal]$Expected,[string]$Metric) {
    if ([math]::Abs($Observed-$Expected) -gt [decimal]0.00000001) {
        throw "$Metric differs. Observed=$Observed expected=$Expected."
    }
}
[decimal]$checkFactor = 1
foreach ($year in 1..2) { $checkFactor *= [decimal]1.10 }
Assert-Near ([decimal]121/$checkFactor) 100 'Known two-year PV'
$rate = $treasury+$riskPremium
$shareCount = $classA+$classB-$issuedContingent+$restrictedUnits+$options
$preValuationShare = [decimal]2/3
$cash = $septemberLiquidity-($q4CashSpend+$q4WithholdingProxy)*$preValuationShare
$excess = $cash-$operatingCash
$startPpe = $septemberPpe+$q4Capex-$stub[4]-$q4Depreciation*$preValuationShare
$startNwc = $openingCurrentAssets-$openingCurrentLiabilities
$fixedAssets = $operatingCash+$otherOperatingAssets
$openingIc = $fixedAssets+$septemberPpe+$technology+$startNwc-$otherOperatingLiabilities
$debtShare = $fundedDebt/$openingIc
Assert-Near $debtShare 0 'Zero financing share'
$startRegularLoss = $filedRegularLoss*$lossLimit+$newRegularLossShare*(-$baseline26Ytd[3]+$preValuationShare*$q3OperatingLoss)
$startFinancialLoss = (Add-Decimals $annualBookLosses)-$baseline26Ytd[3]+$preValuationShare*$q3BookNetLoss
$startCredits = $filedFederalCredits/2

$baselineColumns = @('Sales','CostOfRevenue','Ebit','NetIncome','Da','Capex','OperatingAssetCash','OperatingLiabilityCash','Sbc','Cfo','Withholding','Derivative','OtherIncome')
$baseline = [ordered]@{}
for ($i=0; $i -lt $baselineColumns.Count; $i++) {
    $baseline[$baselineColumns[$i]] = $baseline25[$i]+$baseline26Ytd[$i]-$baseline25Ytd[$i]
}
$baseline.GrossProfit = $baseline.Sales-$baseline.CostOfRevenue
$baseline.OwnerCashProxy = $baseline.NetIncome-$baseline.Derivative-$baseline.OtherIncome+$baseline.Da-$baseline.Capex+$baseline.OperatingAssetCash+$baseline.OperatingLiabilityCash

$driverFile = Get-Content (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
foreach ($case in $outcomes[0..2]) {
    $pattern = '(?ms)^\$' + $case.Dataset + " = @'\r?\n(?<data>.*?)\r?\n'@"
    $rawCsv = [regex]::Match($driverFile,$pattern).Groups['data'].Value
    $case.Rows = @($rawCsv | ConvertFrom-Csv)
    if ($case.Rows.Count -ne 10) { throw "Driver rows missing for $($case.Id)." }
}

function Recompute-Case($Case,[decimal]$Rate,[decimal]$Denominator,[bool]$PriorMoat=$false,[bool]$PriorTax=$false,[bool]$Hold=$false) {
    if ($Case.Id -eq 'D') {
        $assets = [math]::Max([decimal]0,$cash-$distressSpend)+$distressPpe*$distressPpeRecovery+$distressDeposit*$distressDepositRecovery+$distressIp
        $available = $assets-(Add-Decimals $distressClaims)
        [decimal]$factor = 1
        for ($j=0; $j -lt $distressResolution; $j++) { $factor *= 1+$Rate }
        $perShare = $available/($factor*$Denominator)
        return [pscustomobject]@{Id='D'; Unfloored=$perShare; Value=[math]::Max([decimal]0,$perShare); Distribution=$available; Recovery=$assets}
    }

    $rolloff = if ($Case.Id -eq 'C') { $drawdownRegionalAccruals } else { $drawdownNationalAccruals }
    $schedule = @(for ($i=0; $i -lt 10; $i++) {
        $raw=$Case.Rows[$i]
        [decimal]$haulMiles = [decimal]$raw.T*[decimal]$raw.Tmi/1000
        [decimal]$licenseMiles = [decimal]$raw.D*[decimal]$raw.Dmi/1000
        [decimal]$rd = $raw.Rd
        if ($Case.Id -eq 'B') { $licenseMiles *= 1+($milesRevision[1]/$milesRevision[0]-1)*$reinforceRamp[$i] }
        if ($Case.Id -eq 'C') { $rd += ($rdRevision[1]-$rdRevision[0])*$reinforceRamp[$i] }
        [decimal]$sales = $haulMiles*[decimal]$raw.Tr+$licenseMiles*[decimal]$raw.Dr
        [decimal]$operating = $haulMiles*[decimal]$raw.Tcost+$licenseMiles*[decimal]$raw.Dcost+[decimal]$raw.Service+$rd+[decimal]$raw.Sga
        [decimal]$capex = $raw.Capex
        if ($i -eq 0) {
            $sales += $stub[0]
            $operating += $stub[1]+$stub[2]+$stub[3]
            $capex += $stub[4]
        }
        $weight = if ($i -lt 8) { [decimal]1 } elseif ($i -eq 8) { [decimal]7/12 } else { [decimal]0 }
        [pscustomobject]@{Sales=$sales; CashStyleCosts=$operating; Capex=$capex; TechWeight=$sales*$weight}
    })
    $techWeights = Add-Decimals $schedule.TechWeight
    $ppe=$startPpe
    $nwc=$startNwc
    $legacy=$technology
    $finLoss=$startFinancialLoss
    $regLoss=$startRegularLoss
    $credits=$startCredits
    $equity=$fixedAssets+$ppe+$legacy+$nwc-$otherOperatingLiabilities
    [decimal]$factor=1
    $afsi=@()
    $results = @(for ($i=0; $i -lt 10; $i++) {
        $line=$schedule[$i]
        $dep = ($ppe*2+$line.Capex)*[decimal]0.08
        $ebit = $line.Sales-$line.CashStyleCosts-$dep
        $currentAssets = $line.Sales*[decimal]0.12+$drawdownPrepayments[$i]
        $currentLiab = $line.Sales*([decimal]0.12-$Case.Nwc)+$rolloff[$i]
        $endNwc = $currentAssets-$currentLiab
        $capex = $line.Capex
        if ($i -eq 6) { [decimal[]]$freezeRatios = @($ebit,$capex,$dep,$endNwc) | ForEach-Object { $_/$line.Sales } }
        if ($Hold -and $i -gt 6) {
            $ebit = $freezeRatios[0]*$line.Sales
            $capex = $freezeRatios[1]*$line.Sales
            $dep = $freezeRatios[2]*$line.Sales
            $endNwc = $freezeRatios[3]*$line.Sales
            $currentLiab = $currentAssets-$endNwc
        }
        $amort = if ($i -eq 8) { $legacy } else { $technology*$line.TechWeight/$techWeights }
        $bookIncome = $ebit-$amort
        $finUsed = [math]::Min($finLoss,$lossLimit*[math]::Max([decimal]0,$bookIncome))
        $finLoss -= $finUsed+[math]::Min([decimal]0,$bookIncome)
        $regUsed = [math]::Min($regLoss,$lossLimit*[math]::Max([decimal]0,$ebit))
        $regLoss -= $regUsed+$newRegularLossShare*[math]::Min([decimal]0,$ebit)
        [decimal]$federalFloor = 0
        if ($i -ge 3 -and $ebit -gt 0 -and (Add-Decimals $afsi[($i-3)..($i-1)]) -gt 3*$minimumTaxThreshold) {
            $minimumBase = if ($PriorTax) { $ebit } else { [math]::Max([decimal]0,$bookIncome-$finUsed) }
            $federalFloor = $camt*$minimumBase
        }
        $afsi += $bookIncome
        $regularTax = $federal*[math]::Max([decimal]0,$ebit-$regUsed)
        $credit = [math]::Min($credits,[math]::Min($regularTax/2,[math]::Max([decimal]0,$regularTax-$federalFloor)))
        $credits -= $credit
        $tax = $state*[math]::Max([decimal]0,$ebit)+[math]::Max($federalFloor,$regularTax-$credit)
        $netIncome = $ebit-$tax
        $investment = $capex-$dep+$endNwc-$nwc
        $flow = $netIncome-$investment
        $ppe += $capex-$dep
        $legacy -= $amort
        $nwc = $endNwc
        $equity += $netIncome-$amort-$flow
        Assert-Near ($fixedAssets+$currentAssets+$ppe+$legacy) ($otherOperatingLiabilities+$currentLiab+$equity) "$($Case.Id) P$($i+1) balance sheet"
        $factor *= 1+$Rate
        [pscustomobject]@{Date=$date.AddYears($i+1).ToString('yyyy-MM-dd');Sales=$line.Sales;Ebit=$ebit;Tax=$tax;Flow=$flow;Pv=$flow/$factor}
    })
    $growth = $Case.Growth
    $terminalReturn = if ($PriorMoat -and $Case.Id -eq 'A') { $Case.OriginalReturn } else { $Rate }
    $nextNopat = $results[-1].Ebit*(1+$growth)*(1-$federal-$state)
    $investment11 = $growth*$nextNopat/$terminalReturn
    $atTen = ($nextNopat-$investment11)/($Rate-$growth)
    $explicit = Add-Decimals $results.Pv
    $terminal = $atTen/$factor
    $perShare = ($explicit+$terminal+$excess)/$Denominator
    [pscustomobject]@{
        Id=$Case.Id; Unfloored=$perShare; Value=[math]::Max([decimal]0,$perShare)
        P11Nopat=$nextNopat; P11Investment=$investment11; Terminal=$atTen; ExplicitPv=$explicit; TerminalPv=$terminal; Results=$results
    }
}

function Get-Portfolio([decimal]$Denominator,[bool]$PriorMoat,[bool]$PriorTax) {
    $recomputed = @(foreach ($case in $outcomes) { Recompute-Case $case $rate $Denominator $PriorMoat $PriorTax })
    $weighted = Add-Decimals @(for ($i=0; $i -lt $outcomes.Count; $i++) { $outcomes[$i].Probability*$recomputed[$i].Value })
    [pscustomobject]@{Weighted=$weighted;Cases=$recomputed}
}

$before = Get-Portfolio $legacyShares $true $true
$afterR1 = Get-Portfolio $legacyShares $false $true
$afterR2 = Get-Portfolio $legacyShares $false $false
$final = Get-Portfolio $shareCount $false $false

# Use the prior engine only as a comparator after the independent calculation.
$reference = & (Join-Path $PSScriptRoot '05-refute-audit.ps1') -Full | ConvertFrom-Json
$mapping = @{Sales='Sales'; CostOfRevenue='CostOfSales'; Ebit='EBIT'; NetIncome='NetIncome'; Da='Depreciation'; Capex='Capex'; Sbc='SBC'; Cfo='CFO'; Withholding='Withholding'; GrossProfit='Gross'; OwnerCashProxy='OwnerCashflowProxy'}
foreach ($key in $mapping.Keys) { Assert-Near $baseline[$key] $reference.Trailing.($mapping[$key]) "Trailing $key" }
Assert-Near $shareCount $reference.CorrectedShares 'Award-adjusted denominator'
Assert-Near $excess $reference.Excess 'Excess assets'
Assert-Near $before.Weighted $reference.AsModeled.Weighted 'Before R1'
Assert-Near $afterR1.Weighted $reference.AfterMoat.Weighted 'After R1'
Assert-Near $afterR2.Weighted $reference.AfterTax.Weighted 'After R2'
Assert-Near $final.Weighted $reference.Corrected.Weighted 'After R3'
foreach ($i in 0..3) {
    $ours=$final.Cases[$i]
    $theirs=$reference.Corrected.Cases[$i]
    Assert-Near $ours.Unfloored $theirs.Unfloored "$($ours.Id) per share"
    $case = $outcomes[$i]
    $sensitivity = $reference.Sensitivity[$i]
    Assert-Near (Recompute-Case $case ($rate-[decimal]0.01) $shareCount).Unfloored $sensitivity.Lower "$($ours.Id) rate down"
    Assert-Near (Recompute-Case $case ($rate+[decimal]0.01) $shareCount).Unfloored $sensitivity.Higher "$($ours.Id) rate up"
    Assert-Near $ours.Unfloored $sensitivity.NoBorrow "$($ours.Id) no borrowing at L=0"
    if ($i -eq 3) {
        Assert-Near $ours.Distribution $theirs.Residual 'Distress waterfall'
        continue
    }
    Assert-Near (Recompute-Case $case $rate $shareCount -Hold $true).Unfloored $sensitivity.Freeze "$($ours.Id) pre-fade ratios"
    Assert-Near $ours.P11Investment $theirs.P11Investment "$($ours.Id) terminal investment"
    Assert-Near $ours.Terminal $theirs.TerminalValue "$($ours.Id) terminal value"
    foreach ($j in 0..9) {
        $x=$ours.Results[$j]
        $y=$theirs.Periods[$j]
        if ($x.Date -ne $y.End) { throw 'Period end mismatch.' }
        Assert-Near $x.Sales $y.Revenue "$($ours.Id) P$($j+1) sales"
        Assert-Near $x.Tax $y.Tax "$($ours.Id) P$($j+1) taxes"
        Assert-Near $x.Flow $y.Flow "$($ours.Id) P$($j+1) owner cash flow"
        Assert-Near $x.Pv $y.PresentFlow "$($ours.Id) P$($j+1) present value"
    }
}

$inherited = Get-Content (Join-Path (Split-Path $PSScriptRoot) '06-compare.md') -Raw -Encoding UTF8
[decimal]$probabilityTotal = 0
[decimal]$printedWeighted = 0
$publicationRows = @(for ($i=0; $i -lt $outcomes.Count; $i++) {
    $case=$outcomes[$i]
    $v=$final.Cases[$i]
    $p=$case.Probability
    $step = if ($p -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($p -lt 0 -or $p -gt 1 -or $p % $step -ne 0) { throw 'Probability increment failed.' }
    $probabilityTotal += $p
    $match = [regex]::Match($inherited,('(?m)^\| '+$case.Id+' \| '+[regex]::Escape($case.Name)+' \| (?<p>\d+\.\d+) \| \$(?<value>\d+\.\d+) \|'))
    if (-not $match.Success -or [decimal]$match.Groups['p'].Value -ne $p) { throw "Published outcome mismatch for $($case.Id)." }
    Assert-Near ([math]::Round($v.Value,3)) ([decimal]$match.Groups['value'].Value) "$($case.Id) published value"
    $printed = [math]::Round($v.Value,2,[MidpointRounding]::AwayFromZero)
    $printedWeighted += $p*$printed
    [pscustomobject][ordered]@{name=$case.Name;probability=$p;fair_value=$printed}
})
if ([math]::Abs($probabilityTotal-1) -gt [decimal]0.000000001) { throw 'Probability sum failed.' }
Assert-Near ([math]::Round($printedWeighted,2)) ([math]::Round($final.Weighted,2)) 'Weighted value from the printed table'
$invariant = [Globalization.CultureInfo]::InvariantCulture
$jsonRows = foreach ($row in $publicationRows) {
    $jsonName = ConvertTo-Json -InputObject $row.name -Compress
    $jsonProbability = $row.probability.ToString('F2',$invariant)
    $jsonValue = $row.fair_value.ToString('F2',$invariant)
    '  {"name": '+$jsonName+', "probability": '+$jsonProbability+', "fair_value": '+$jsonValue+'}'
}
$resultJson = "[`n"+($jsonRows -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $resultJson
if ($parsed.Count -ne $publicationRows.Count -or $resultJson.TrimStart()[0] -ne '[') { throw 'JSON outer form failed.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'JSON fields failed.' }
    foreach ($field in 'name','probability','fair_value') {
        if ($parsed[$i].$field -cne $publicationRows[$i].$field) { throw "JSON field $field mismatch." }
    }
}

if ($OutcomesOnly) {
    $resultJson
    return
}

[pscustomobject]@{
    Rate=$rate; Shares=$shareCount; ExcessCash=$excess; Ttm=$baseline
    Values=@($final.Cases | Select-Object -Property * -ExcludeProperty Results)
    Before=@($before.Cases.Unfloored); AfterR1=@($afterR1.Cases.Unfloored); AfterR2=@($afterR2.Cases.Unfloored)
    Effects=@(($afterR1.Weighted-$before.Weighted),($afterR2.Weighted-$afterR1.Weighted),($final.Weighted-$afterR2.Weighted))
    ProbabilityTotal=$probabilityTotal; RawWeighted=$final.Weighted; WeightedFromPrinted=$printedWeighted; WeightedCent=[math]::Round($printedWeighted,2)
    PublicationRows=$publicationRows
} | ConvertTo-Json -Depth 6
