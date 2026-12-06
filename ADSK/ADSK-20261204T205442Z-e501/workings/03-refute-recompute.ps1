param([switch]$WriteResults)
$ErrorActionPreference = 'Stop'
# Carry over only operating input grids. The model's functions, forecast exports and values play no role here.
$source = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile($source,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Input script has parser errors' }
$gridNames = @('Volume','Yield','Cost','Fin','OldIntangAmort','EarlyCycle','CycleExposure','ReplacementRamp')
$gridStatements = $ast.EndBlock.Statements | Where-Object {
    $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and $_.Left.VariablePath.UserPath -in $gridNames
}
if (@($gridStatements).Count -ne $gridNames.Count) { throw 'Operating grids missing' }
. ([scriptblock]::Create(($gridStatements.Extent.Text -join [Environment]::NewLine)))
# Filed sources and explicitly identified research/model judgments, in USD millions.
$shares = [decimal]209
$r = [decimal]0.0508 + [decimal]0.0462
$g = [decimal]0.025
$matureTax = [decimal]0.22
$valuation = [datetime]'2026-12-04'
$openingDebt = [decimal](1000 + 500 + 500 + 500 + 1000 + 500 + 500)
$cashAndSecurities = [decimal](1677 + 36 + 188)
$minimumOperatingCash = [decimal]450
$totalAssets = [decimal]14539
$bookEquity = [decimal]3819
$bookDebt = [decimal](993+499+2977)
$nonOperatingPrivateBook = [decimal]392
$matchedTrust = [decimal]137
$netTaxes = [decimal](852-87-196-63)
$initialAssets = $totalAssets - ($cashAndSecurities-$minimumOperatingCash) - $nonOperatingPrivateBook - $matchedTrust - [decimal](87+196+63)
$initialLiabilities = $totalAssets - $bookEquity - $bookDebt - $matchedTrust - [decimal](87+196+63)
$investedCapital = $initialAssets - $initialLiabilities
$fundingShare = $openingDebt / $investedCapital
$excess = $cashAndSecurities - $minimumOperatingCash - [decimal]50 + [decimal]286 - [decimal]0.21*(286-180) + [decimal]0.50*($nonOperatingPrivateBook-180)
$openingCouponInterest = [decimal]1000*[decimal]0.043 + [decimal]500*([decimal]0.035+[decimal]0.0505+[decimal]0.0285+[decimal]0.0565+[decimal]0.053) + [decimal]1000*[decimal]0.024
$weights = [ordered]@{ A=[decimal]0.59; B=[decimal]0.25; C=[decimal]0.15; D=[decimal]0.01 }
$names = @{ A='Core Renewal'; B='Lifecycle Adoption'; C='Workflow Displacement'; D='Credit Restructuring' }
$priorPrinted = @{ A=[decimal]183.28; B=[decimal]270.79; C=[decimal]86.63; D=[decimal]0 }
$modelSize = @{ A=@(11500,15500); B=@(14000,22000); C=@(8800,9500) }
$segments = @('DesignAEC','AutoCAD','Construction','Manufacturing','MaintainX','MediaOther')
$quarterAllocation = @(900,540,218,431.5,27,111)
# Filing has 3,104 AEC, 1,533 AutoCAD, 1,163 manufacturing and 340 Other.
$nineMonthAllocation = @((3104-589),1533,589,1163,33,(340-33))
$nineMonthExpansion = @(1.105,1.08,1.19,1.11,0,1.05)
$nextQuarterExpansion = @(1.10,1.07,1.18,1.105,0,1.04)
$finiteTaxCredit = @(65,55,40,25,10,0,0,0,0,0)
$days = [decimal](([datetime]'2027-01-31' - [datetime]'2026-10-31').Days)
$stubLeft = [decimal](([datetime]'2027-01-31' - $valuation).Days) / $days
$quarterTotal = [decimal]0
foreach ($allocation in $quarterAllocation) { $quarterTotal += [decimal]$allocation }
if ($quarterTotal -ne (2220+2235)/[decimal]2) { throw 'Q4 guide split fails' }
$seed = @{}
foreach ($j in 0..5) {
    $n = [decimal]$nineMonthAllocation[$j]*[decimal]$nineMonthExpansion[$j]
    $q = [decimal]$quarterAllocation[$j]*[decimal]$nextQuarterExpansion[$j]
    if ($j -eq 4) { $n = [decimal]125; $q = [decimal]46 }
    $seed[$segments[$j]] = $n + $q + $stubLeft*([decimal]$quarterAllocation[$j]-$q)
}
function Round2([decimal]$n) { [decimal]::Round($n,2,[MidpointRounding]::AwayFromZero) }
function Assert-Near([decimal]$a,[decimal]$b,[string]$name) {
    if ([Math]::Abs($a-$b) -gt [decimal]0.0000001) { throw "$name : $a / $b" }
}
$test = [decimal]100
foreach ($step in 1..2) { $test /= [decimal]1.10 }
if ((Round2 $test) -ne [decimal]82.64) { throw 'Discount test failed' }
Assert-Near $investedCapital 6445 'Latest operating capital'
Assert-Near $openingCouponInterest 178.75 'Annual coupon'
Assert-Near $excess 1770.74 'Excess bridge'
function Get-OperatingYears([string]$case,[decimal]$discount,[string]$mode) {
    $return = [decimal]0.15
    if ($case -eq 'C') { $return = $discount }
    $balances = @{ Plant=[decimal]127; Acquired=[decimal]957; Platform=[decimal]0; Hosted=[decimal]185; Tax=$netTaxes; Debt=$openingDebt; Equity=$investedCapital-$openingDebt }
    $nonDepOperating = $investedCapital-([decimal]7445+$balances.Plant+$balances.Acquired+$balances.Hosted)
    $revenues = @{}
    $years = [System.Collections.Generic.List[object]]::new()
    $denom = [decimal]1
    foreach ($year in 1..10) {
        $i = $year-1
        $annual = [decimal]0
        foreach ($j in 0..5) {
            $unitType = $segments[$j]
            if ($year -eq 1) {
                $revenues[$unitType]=$seed[$unitType]
            } else {
                $volumeMultiplier = 1 + [decimal]$Volume[$case][$unitType][$i-1]/100
                $priceMultiplier = 1 + [decimal]$Yield[$case][$unitType][$i-1]/100
                $revenues[$unitType] *= $volumeMultiplier*$priceMultiplier
            }
            $annual += $revenues[$unitType]*(1+[decimal]$EarlyCycle[$i]*[decimal]$CycleExposure[$j])
        }
        $periodCost = [decimal]0
        foreach ($costName in @('Delivery','Sales','RD','GA','SBC')) { $periodCost += [decimal]$Cost[$case][$costName][$i] }
        $cashSpend = @{
            Plant=$annual*[decimal]$Fin[$case].Physical[$i]/100
            Acquired=$annual*[decimal]$Fin[$case].Buy[$i]/100
            Hosted=$annual*[decimal]$Fin[$case].Host[$i]/100
        }
        $deprec = @{
            Plant=$balances.Plant*[decimal]0.23 + $cashSpend.Plant*[decimal]0.25
            Acquired=[decimal]$OldIntangAmort[$i] + $cashSpend.Acquired*[decimal]0.17
            Hosted=$balances.Hosted*[decimal]0.25 + $cashSpend.Hosted*[decimal]0.20
            Platform=$balances.Platform*[decimal]0.12
        }
        $frozen = $mode -eq 'Freeze' -and $year -ge 8
        if ($frozen) {
            $anchor=$years[6]
            $comparableScale=$annual/$anchor.Revenue
            $cashSpend.Plant=$anchor.Capex*$comparableScale
            $deprec.Plant=$anchor.DepPlant*$comparableScale
            $deprec.Acquired=$anchor.DepAcquired*$comparableScale
            $deprec.Hosted=$anchor.DepHosted*$comparableScale
            $deprec.Platform=[decimal]0
        }
        $da = $deprec.Platform
        foreach ($asset in @('Plant','Acquired','Hosted')) {
            if ($deprec[$asset] -gt $balances[$asset]+$cashSpend[$asset]) { $deprec[$asset]=$balances[$asset]+$cashSpend[$asset] }
            $da += $deprec[$asset]
        }
        $ebit = $annual*(1-$periodCost/100)-$da
        if ($frozen) { $ebit=$anchor.EBIT*$comparableScale }
        $bookRate = [decimal]0.205 + [decimal]0.015*[Math]::Min([decimal]1,[decimal]$i/4)
        $debtRate = [decimal]$Fin[$case].DebtRate[$i]/100
        if ($year -eq 1) { $debtRate=$openingCouponInterest/$openingDebt }
        $openingInterest = $balances.Debt*$debtRate
        $taxable = $ebit-$openingInterest
        $net = $taxable*(1-$bookRate)
        $balances.Tax -= [decimal]$finiteTaxCredit[$i]
        $workingAssetNonTaxRate = $minimumOperatingCash/9200 + [decimal](0.125+0.074+0.0175)
        $contractRate = [decimal]0.089 + ([decimal]$Fin[$case].Contract/100-[decimal]0.089)*([decimal]$i/9)
        $workingLiabilityRate = [decimal](0.153+0.0265) + [decimal]$Fin[$case].Deferred[$i]/100
        $currentOperatingAssets = $annual*($workingAssetNonTaxRate+$contractRate)+$balances.Tax
        $liabilities = $annual*$workingLiabilityRate
        $movement = $currentOperatingAssets-$liabilities-$nonDepOperating
        if ($frozen) {
            $movement=$anchor.WorkingInvestment*$comparableScale
            $liabilities=$currentOperatingAssets-$movement-$nonDepOperating
        }
        $nonDepOperating += $movement
        $grossOrganic = $cashSpend.Plant+$cashSpend.Acquired+$cashSpend.Hosted
        $organicNet = $grossOrganic+$movement-$da
        $replacement = [decimal]$ReplacementRamp[$i]*[Math]::Max([decimal]0,$g/$return*$ebit*(1-$matureTax)-$organicNet)
        $netCapitalAdded = $organicNet+$replacement
        $borrow = $netCapitalAdded*$fundingShare
        if ($mode -eq 'NoBorrow' -and $borrow -gt 0) { $borrow=[decimal]0 }
        $ownerFlow = $net+$da-$grossOrganic-$movement-$replacement+$borrow
        $denom *= (1+$discount)
        $discounted = $ownerFlow/$denom
        foreach ($asset in @('Plant','Acquired','Hosted')) { $balances[$asset] += $cashSpend[$asset]-$deprec[$asset] }
        $balances.Platform += $replacement-$deprec.Platform
        $balances.Debt += $borrow
        $balances.Equity += $net-$ownerFlow
        $assets = $currentOperatingAssets+$balances.Plant+$balances.Acquired+$balances.Hosted+$balances.Platform+7445
        Assert-Near $assets ($liabilities+$balances.Debt+$balances.Equity) "$case / $mode / P$year balance sheet"
        $years.Add([pscustomobject]@{
            Period=$year; Revenue=$annual; EBIT=$ebit; DA=$da; NI=$net; Interest=$openingInterest; DepPlant=$deprec.Plant; DepAcquired=$deprec.Acquired; DepHosted=$deprec.Hosted
            Capex=$cashSpend.Plant; WorkingInvestment=$movement; NetInvestment=$netCapitalAdded; Borrow=$borrow; Owner=$ownerFlow; PV=$discounted; DiscDivisor=$denom
            Assets=$assets; Liab=$liabilities; Debt=$balances.Debt; Equity=$balances.Equity; DebtRate=$debtRate
        })
    }
    $years.ToArray()
}
function Get-ValueAudit([string]$case,[decimal]$discount,[string]$mode) {
    $years = @(Get-OperatingYears $case $discount $mode)
    $last = $years[9]
    $return = [decimal]0.15
    if ($case -eq 'C') { $return=$discount }
    $lend = $fundingShare
    if ($mode -eq 'NoBorrow') { $lend=[decimal]0 }
    $year11Ebit=$last.EBIT*(1+$g)
    $year11Nopat=$year11Ebit*(1-$matureTax)
    $year11Invest=$g*$year11Nopat/$return
    $year11Borrow=$lend*$year11Invest
    if ($mode -ne 'Freeze') { Assert-Near ($last.NetInvestment*(1+$g)) $year11Invest "$case terminal investment" }
    $afterTaxDebtRate = $last.DebtRate*(1-$matureTax)
    $year11Profit = $year11Nopat-$last.Debt*$afterTaxDebtRate
    $year11CashBeforeInterest = $year11Nopat-$year11Invest+$year11Borrow
    $formulaWithInterestGrowth = ($year11Profit-$year11Invest+$year11Borrow)/($discount-$g)
    # Separately discount opening debt's flat interest and future advances' growing interest.
    $interestPV = $afterTaxDebtRate*($last.Debt/$discount+$year11Borrow/($discount*($discount-$g)))
    $consistentValue = $year11CashBeforeInterest/($discount-$g)-$interestPV
    # Direct long summation is independent of the algebra above.
    $runningDebt=$last.Debt
    $growthFactor=[decimal]1
    $discountDivisor=[decimal]1
    $numerical=[decimal]0
    foreach ($j in 1..560) {
        $discountDivisor *= (1+$discount)
        $numerical+=($year11CashBeforeInterest*$growthFactor-$runningDebt*$afterTaxDebtRate)/$discountDivisor
        $runningDebt+=$year11Borrow*$growthFactor
        $growthFactor*=(1+$g)
    }
    Assert-Near $numerical $consistentValue "$case $mode forward check"
    $explicitPV = [decimal]0
    foreach ($yr in $years) { $explicitPV += $yr.PV }
    $oldRaw=($excess+$explicitPV+$formulaWithInterestGrowth/$last.DiscDivisor)/$shares
    $fixRaw=($excess+$explicitPV+$consistentValue/$last.DiscDivisor)/$shares
    [pscustomobject]@{
        P1=$years[0]; P2=$years[1]; P5=$years[4]; P10=$last; Years=$years
        Old=(Round2 ([Math]::Max([decimal]0,$oldRaw))); Fixed=(Round2 ([Math]::Max([decimal]0,$fixRaw))); RawBefore=$oldRaw; RawAfter=$fixRaw
        NOPAT=$year11Nopat; Invest=$year11Invest; Borrow=$year11Borrow; NI=$year11Profit; Year11Owner=$year11Profit-$year11Invest+$year11Borrow
        OldTV=$formulaWithInterestGrowth; TV=$consistentValue; TVPV=$consistentValue/$last.DiscDivisor; ExplicitPV=$explicitPV; TVInterestPV=$interestPV
        OldTVInterest=$last.Debt*$afterTaxDebtRate/($discount-$g); Return=$return; Factor=1/$last.DiscDivisor
    }
}
$probability=[decimal]0
$beforePrinted=[decimal]0
$afterPrinted=[decimal]0
$detailRows=[System.Collections.Generic.List[object]]::new()
$forecasts=[System.Collections.Generic.List[object]]::new()
$term=[System.Collections.Generic.List[object]]::new()
foreach ($case in @('A','B','C','D')) {
    $probability+=$weights[$case]
    $beforePrinted+=$weights[$case]*$priorPrinted[$case]
    if ($case -eq 'D') {
        $rawD=[decimal](600+350+3050-4500-450)/$shares
        $detailRows.Add([pscustomobject]@{ID=$case;Name=$names[$case];Probability=$weights[$case];Previous=0;Recomputed=0;Final=0;RawAfter=(Round2 $rawD);Minus100=0;Plus100=0;NoBorrow=0;Freeze=0})
        continue
    }
    $base=Get-ValueAudit $case $r 'Base'
    if ($base.Old -ne $priorPrinted[$case]) { throw "Published price does not reconcile $case : $($base.Old)" }
    $lo=Get-ValueAudit $case ($r-[decimal]0.01) 'Base'
    $hi=Get-ValueAudit $case ($r+[decimal]0.01) 'Base'
    $nb=Get-ValueAudit $case $r 'NoBorrow'
    $fr=Get-ValueAudit $case $r 'Freeze'
    $afterPrinted+=$weights[$case]*$base.Fixed
    $detailRows.Add([pscustomobject]@{ID=$case;Name=$names[$case];Probability=$weights[$case];Previous=$priorPrinted[$case];Recomputed=$base.Old;Final=$base.Fixed;RawAfter=(Round2 $base.RawAfter);Minus100=$lo.Fixed;Plus100=$hi.Fixed;NoBorrow=$nb.Fixed;Freeze=$fr.Fixed})
    $term.Add([pscustomobject]@{ID=$case;P10Debt=(Round2 $base.P10.Debt);P11NOPAT=(Round2 $base.NOPAT);P11Invest=(Round2 $base.Invest);P11Borrow=(Round2 $base.Borrow);P11Net=(Round2 $base.NI);P11Owner=(Round2 $base.Year11Owner);InheritedTerminal=(Round2 $base.OldTV);RestatedTerminal=(Round2 $base.TV);PVTerminal=(Round2 $base.TVPV);PVExplicit=(Round2 $base.ExplicitPV);Year10Factor=$base.Factor})
    $forecasts.Add([pscustomobject]@{ID=$case; P1Rev=$base.P1.Revenue; P1Net=$base.P1.NI; P2Rev=$base.P2.Revenue; P2Net=$base.P2.NI; P5Rev=$base.P5.Revenue; P5Gap=(Round2 (100*($base.P5.Revenue/$modelSize[$case][0]-1))); P10Rev=$base.P10.Revenue; P10Gap=(Round2 (100*($base.P10.Revenue/$modelSize[$case][1]-1))); P10Borrow=$base.P10.Borrow; P10DA=$base.P10.DA; P10PBT=$base.P10.EBIT-$base.P10.Interest; OriginalFrozen=$fr.Old; OriginalNoBorrow=$nb.Old})
}
Assert-Near $probability 1 'Probability sum'
$validNames = $detailRows | Select-Object -ExpandProperty Name -Unique
if (@($validNames).Count -ne $weights.Count) { throw 'Outcome names must be unique' }
$oldRounded=Round2 $beforePrinted
$newRounded=Round2 $afterPrinted
"r=$r; g=$g; share denominator=$shares; L=$fundingShare; liquid investments=$cashAndSecurities; principal=$openingDebt; excess=$excess"
"Opening op assets=$initialAssets; op liabilities=$initialLiabilities; equity=$($investedCapital-$openingDebt)"
"Probability sum=$probability; original printed weighted=$oldRounded; corrected printed weighted=$newRounded; change=$(Round2 ($afterPrinted-$beforePrinted))"
$detailRows | Format-Table -AutoSize
$term | Format-Table -AutoSize
$forecasts | Format-List
if ($WriteResults) {
    $detailRows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
    $term | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv')
    $forecasts | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-forecasts.csv')
    $bare = $detailRows | ForEach-Object { [ordered]@{name=$_.Name;probability=$_.Probability;fair_value=$_.Final} } | ConvertTo-Json
    $check=@(($bare | ConvertFrom-Json) | ForEach-Object { $_ })
    $weightedCheck=[decimal]0
    foreach ($j in 0..($check.Count-1)) {
        if (($check[$j].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $check[$j].name -ne $detailRows[$j].Name -or [decimal]$check[$j].probability -ne $detailRows[$j].Probability -or [decimal]$check[$j].fair_value -ne $detailRows[$j].Final) { throw 'JSON differs from final table' }
        $weightedCheck += [decimal]$check[$j].fair_value*[decimal]$check[$j].probability
    }
    if ((Round2 $weightedCheck) -ne $newRounded) { throw 'Weighted JSON validation failed' }
    $jsonLines = foreach ($row in $detailRows) {
        '  {"name": "' + $row.Name + '", "probability": ' + $row.Probability.ToString('0.00',[cultureinfo]::InvariantCulture) + ', "fair_value": ' + $row.Final.ToString('0.00',[cultureinfo]::InvariantCulture) + '}'
    }
    $printedJson = '['+[Environment]::NewLine + ($jsonLines -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
    $printedJson | Set-Content -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-json.txt')
}


