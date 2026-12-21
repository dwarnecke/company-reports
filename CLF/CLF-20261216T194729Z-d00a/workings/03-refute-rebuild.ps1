[CmdletBinding()]
param([switch]$WriteTables)

$ErrorActionPreference = 'Stop'

# Read only the published driver arrays, not its functions, formulas or outputs.
$modelSource = Get-Content (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw -Encoding UTF8
$start = $modelSource.IndexOf('$cases =')
$end = $modelSource.IndexOf('# Final evidence revisions.')
if ($start -lt 0 -or $end -le $start) { throw 'Model driver boundaries not found.' }
. ([scriptblock]::Create($modelSource.Substring($start,$end-$start)))

$asOf = [datetime]'2026-12-16'
$treasury = 0.0484d
$erp = 0.0462d
$requiredReturn = $treasury+$erp
$g = .02d
$shares = 570.584966d+2d
$cash = 77d
$minorityBook = 279d
$taxUs = .257d
$taxFederal = .21d
$taxStateNet = $taxUs-$taxFederal
$taxCa = .265d
$baseInterestCarry = 789d
$limitRate = .30d
$principal = 7712d+402d+19d
$openingDebt = $principal-230d
$financingCarrying = 7645d+402d+19d
$operatingCapital = $financingCarrying+5966d-16d
$debtShare = $financingCarrying/$operatingCapital
$q4Weight = 15d/92d
$fy27Weight = 350d/365d
$q4Revenue = 5720d
$q4Steel = 4.1d*1240d
$q4OtherBusinesses = 170d
$q4IntangibleAm = 30d
$q4Dda = 250d
$q4Investment = 215d
$q4Legacy = 30d
$q4Ebit = 465d
$startingNwc = 2159d+4694d+174d-2327d-527d-310d-628d+67d+19d-16d
$startingPpe = 9186d+(1d-$q4Weight)*($q4Investment-($q4Dda-$q4IntangibleAm))
$startingIntangible = 1041d-(1d-$q4Weight)*$q4IntangibleAm
$startingOther = ($operatingCapital-77d-$startingNwc-9186d-1041d)+67d+(1d-$q4Weight)*$q4Legacy
$openingEquity = $cash+$startingNwc+$startingPpe+$startingIntangible+$startingOther-$openingDebt
$hedgeSpan = 273d/365d
$normalizedPayroll = 12000d*2000d*34.32d/1000000d
$unionBonus = 12000d*4000d/1000000d
$upperUnionCapex = 4000d
$alreadyInPeriod = 208d*25d/92d+215d*77d/92d
$p4EndContract = ([datetime]'2030-09-01'-[datetime]'2029-12-16').Days / 365d
$increaseDates = @([datetime]'2026-09-06',[datetime]'2027-09-05',[datetime]'2028-09-03',[datetime]'2029-09-02')
$wageRateSteps = @(1.05d,1.04d,1.04d,1.05d)
$estate = 85d+1200d+1900d+4000d+200d
$claims = 8700d+620d+740d

function Wage-Index([datetime]$from, [datetime]$to) {
    $baseIndex = 1d
    $cursor = $from
    $days = ($to-$from).Days
    $indexDays = 0d
    for ($j=0; $j -lt $increaseDates.Count; $j++) {
        $boundary = $increaseDates[$j]
        if ($boundary -ge $to) { break }
        if ($boundary -gt $cursor) {
            $indexDays += ($boundary-$cursor).Days*$baseIndex
            $cursor = $boundary
        }
        $baseIndex *= $wageRateSteps[$j]
    }
    $indexDays += ($to-$cursor).Days*$baseIndex
    return $indexDays/$days
}

function Rebuild-Case(
    [string]$id,[decimal]$discountRate,[string]$preset,[bool]$noDebt=$false,[bool]$held=$false
) {
    $driver = $cases[$id]
    if ($id -eq 'F') {
        $d = 1d
        for ($j=0;$j -lt 3;$j++) { $d *= 1d+$discountRate }
        return [pscustomobject]@{ID=$id; Name=$driver.Name; Prob=$driver.Probability; V=0d
            Raw=($estate-$claims)/($d*$shares); Rows=@(); Explicit=0d; PVTerminal=0d; ClosureCapex=0d}
    }
    $nwc = $startingNwc
    $ppe = $startingPpe
    $intangible = $startingIntangible
    $other = $startingOther
    $debt = $openingDebt
    $equity = $openingEquity
    $lossBalance = 1050d
    $federalLossBalance = $lossBalance
    $interestCarry = $baseInterestCarry
    $deflator = 1d
    $escalator = 1d
    $valueExplicit = 0d
    $rows = [System.Collections.Generic.List[object]]::new()
    $netLending = $debtShare
    if ($noDebt) { $netLending = 0d }
    $usesWages = $preset -in 'Wages','Capital','Final'
    $usesCapital = $preset -in 'Capital','Final'
    $usesInterestLimit = $preset -eq 'Final'
    # The old rate stress changed both discounting and the explicit gross
    # maintenance schedule. The final stress holds the explicit fade at base r.
    $fadeReturn = $discountRate
    if ($preset -ne 'Original') { $fadeReturn = $requiredReturn }
    $capexSeen = $alreadyInPeriod
    $addedCapital = 0d
    $signedWageIndex = Wage-Index ([datetime]'2030-01-01') ([datetime]'2031-01-01')
    for ($i=0; $i -lt 10; $i++) {
        $p = $i+1
        $periodEnd = $asOf.AddYears($p)
        $deflator *= (1d+$discountRate)
        $escalator *= 1.02d
        $tons = [decimal]$driver.Vol[$i]
        $can = [decimal]$driver.Can[$i]
        $qualified = [decimal]$driver.Auto[$i]
        $canDiscount = 75d
        if ($id -eq 'G' -and $p -in 2,3,4) { $canDiscount = 115d }
        $steel = $tons*([decimal]$driver.Hrc[$i]+101d+[decimal]$driver.Mix[$i]+235d*$qualified-$canDiscount*$can)
        $volume = $tons
        $feedSales = [decimal]$driver.Ext[$i]
        $auxSales = [decimal]$driver.Tool[$i]
        $auxMargin = .052d
        if ($p -in 2,3,4) { $auxMargin = .035d }
        $auxEbit = $auxSales*$auxMargin
        $blastShare = .91d+($can-.15d)*.35d-.005d*$i
        $raw = $tons*((329d+31d*$blastShare)*$escalator+[decimal]$driver.Input[$i])
        $variable = $tons*(268d*$escalator+$millCost[$id][$i])
        $plantFixed = 2940d*$escalator+[decimal]$driver.Fixed[$i]
        $feedCost = $feedSales*.895d
        $headOffice = (389d+62d)*$escalator
        $reserve = @(0d,0d,0d,0d,0d,0d,0d,115d,210d,275d)[$i]
        $intAm = [math]::Min(126d,$intangible)
        $dda = 745d+.024d*$ppe+$intAm
        $capex = [decimal]$driver.Gross[$i]
        $grant = @(0d,172.5d,230d,172.5d,0d,0d,0d,0d,0d,0d)[$i]
        $partner = 0d
        if ($id -eq 'E') { $partner = @(0d,60d,85d,65d,40d,0d,0d,0d,0d,0d)[$i] }
        $legacy = [decimal]$driver.Other[$i]-$grant-$partner
        if ($p -eq 1) {
            $volume = $tons*$fy27Weight+4.1d*$q4Weight
            $steel = $steel*$fy27Weight+$q4Steel*$q4Weight-130d*$hedgeSpan
            $feedSales = $feedSales*$fy27Weight+($q4Revenue-$q4Steel-$q4OtherBusinesses)*$q4Weight
            $auxSales = $auxSales*$fy27Weight+$q4OtherBusinesses*$q4Weight
            $auxEbit = $auxSales*$auxMargin
            $q4Costs = $q4Revenue-$q4OtherBusinesses-($q4Ebit-$q4OtherBusinesses*$auxMargin)-$q4Dda
            $scaleCosts = $fy27Weight+$q4Costs*$q4Weight/($raw+$variable+$plantFixed+$feedCost+$headOffice)
            $raw = $raw*$scaleCosts+51d*$hedgeSpan
            $variable *= $scaleCosts
            $plantFixed *= $scaleCosts
            $feedCost *= $scaleCosts
            $headOffice *= $scaleCosts
            $dda = $dda*$fy27Weight+$q4Dda*$q4Weight
            $intAm = $intAm*$fy27Weight+$q4IntangibleAm*$q4Weight
            $capex = $capex*$fy27Weight+$q4Investment*$q4Weight
            $legacy = $legacy*$fy27Weight+$q4Legacy*$q4Weight
        }
        $revenue = $steel+$feedSales+$auxSales
        $wageDelta = 0d
        $signing = 0d
        if ($usesWages) {
            $begin = $asOf.AddYears($p-1)
            if ($p -le 4) {
                $newIndex = Wage-Index $begin $periodEnd
            } else {
                $newIndex = $signedWageIndex*$escalator/(1.02d*1.02d*1.02d*1.02d)
            }
            $oldIndex = $escalator
            if ($p -eq 1) {
                $oldIndex = $escalator*$fy27Weight+(1d-$fy27Weight)
                $signing = $unionBonus
            }
            $attendance = .60d+.40d*$volume*(1d-$can)/(17d*.84d)
            $wageDelta = $normalizedPayroll*($newIndex-$oldIndex)*$attendance
            $plantFixed += $wageDelta
        }
        $productionCost = $raw+$variable+$feedCost+$plantFixed+$auxSales*(1d-$auxMargin)
        $ebit = $steel+$feedSales-$raw-$variable-$plantFixed-$feedCost-$headOffice-$reserve-$dda+$auxEbit-$signing
        $days = 94d+6d*@(0d,.55d,1d,.55d,0d,0d,0d,0d,0d,0d)[$i]
        $receivables = $revenue*39d/365d
        $inventory = $productionCost*$days/365d
        $payables = $productionCost*46d/365d
        $accruals = -.06433d*$revenue
        $endNwc = $receivables+$inventory-$payables+$accruals
        if ($held -and $p -ge 8) {
            $revenueScale = $revenue/$rows[6].Sales
            $ebit = $rows[6].Ebit*$revenueScale
            $dda = $rows[6].Dda*$revenueScale
            $capex = $rows[6].Capex*$revenueScale
            $endNwc = $rows[6].Working*$revenueScale
        }
        $workingUse = $endNwc-$nwc
        if ($p -ge 8 -and -not $held) {
            $blends = @(.50d,.75d,1d)
            $sustaining = @(880d,910d,940d)
            $blend = $blends[$p-8]
            $steadyInvestment = [math]::Max(0d,$ebit*(1d-$taxUs))*$g/$fadeReturn
            $capex = (1d-$blend)*$sustaining[$p-8]+$blend*($dda+[math]::Max(0d,$steadyInvestment-$workingUse-$legacy))
        }
        if ($usesCapital -and $p -le 4) {
            if ($p -eq 4) {
                $addedCapital = [math]::Max(0d,$upperUnionCapex-$capexSeen-$p4EndContract*$capex)
                $capex += $addedCapital
            } else {
                $capexSeen += $capex
            }
        }
        $interest = $debt*[decimal]$driver.Spread[$i]
        $preTax = $ebit-$interest
        $domestic = (1d-$can)*$preTax
        $canadian = $can*$preTax
        $offset = [math]::Min($lossBalance,[math]::Max(0d,$domestic*.65d))
        $lossBalance -= $offset
        if ($p -lt 7) { $lossBalance += [math]::Max(0d,-$domestic*.55d) }
        $tax = [math]::Max(0d,($domestic-$offset)*$taxUs+[math]::Max(0d,$canadian)*$taxCa)
        $carryUsed = 0d
        $disallowed = 0d
        if ($usesInterestLimit) {
            $usInterest = $interest*(1d-$can)
            $adjustedIncome = [math]::Max(0d,($ebit+$dda)*(1d-$can))
            $allowance = $limitRate*$adjustedIncome
            $carryUsed = [math]::Min($interestCarry,[math]::Max(0d,$allowance-$usInterest))
            $disallowed = [math]::Max(0d,$usInterest-$allowance)
            $interestCarry += $disallowed-$carryUsed
            $federalBeforeNol = $domestic+$disallowed-$carryUsed
            $federalShield = [math]::Min($federalLossBalance,[math]::Max(0d,$federalBeforeNol*.65d))
            $federalLossBalance -= $federalShield
            if ($p -lt 7) {
                $federalLossBalance += [math]::Max(0d,-$federalBeforeNol*.55d)
            }
            $tax = [math]::Max(0d,($federalBeforeNol-$federalShield)*$taxFederal)
            $tax += [math]::Max(0d,($domestic-$offset)*$taxStateNet)
            $tax += [math]::Max(0d,$canadian*$taxCa)
        }
        $minority = $escalator*44d
        $ni = $preTax-$tax-$minority
        $netSpend = $capex+$workingUse+$legacy-$dda
        $netDebt = $netSpend*$netLending
        $fcfe = $ni+$dda-$capex-$workingUse-$legacy+$netDebt
        $pv = $fcfe/$deflator
        $valueExplicit += $pv
        $ppe += $capex-$dda+$intAm
        $intangible -= $intAm
        $nwc = $endNwc
        $other += $legacy
        $debt += $netDebt
        $equity += $ni-$fcfe
        $residual = $cash+$nwc+$ppe+$intangible+$other-$debt-$equity
        if ([math]::Abs($residual) -gt 0.0000001d) { throw "Imbalance $id period $p" }
        $rows.Add([pscustomobject]@{
            ID=$id; P=$p; Ending=$periodEnd; Tons=$volume; ASP=$steel/$volume; Sales=$revenue; Steelmaking=$steel+$feedSales
            OtherSales=$auxSales; Wage=$wageDelta; Signing=$signing; Ebit=$ebit
            Ebitda=$ebit+$dda; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; NI=$ni
            InterestCarryUsed=$carryUsed; InterestDisallowed=$disallowed; RemainingInterestCarry=$interestCarry
            Dda=$dda; Capex=$capex; DeltaWC=$workingUse; Other=$legacy; NetInvestment=$netSpend
            Borrow=$netDebt; Owner=$fcfe; PV=$pv; Working=$nwc; PPEIntangible=$ppe+$intangible
            OtherNet=$other; Debt=$debt; Equity=$equity; Minority=$minority; Residual=$residual
        })
    }
    $last = $rows[9]
    $terminalEbit = $last.Ebit*(1d+$g)
    $nopat = $terminalEbit*(1d-$taxUs)
    $terminalInterest = $debt*[decimal]$driver.Spread[9]
    $terminalTax = [math]::Max(0d,($terminalEbit-$terminalInterest)*$taxUs)
    if ($usesInterestLimit) {
        $terminalCanada = [decimal]$driver.Can[9]
        $terminalUsInterest = $terminalInterest*(1d-$terminalCanada)
        $terminalAllowance = $limitRate*[math]::Max(0d,($terminalEbit+$last.Dda*(1d+$g))*(1d-$terminalCanada))
        $addback = [math]::Max(0d,$terminalUsInterest-$terminalAllowance)
        $terminalDomestic = ($terminalEbit-$terminalInterest)*(1d-$terminalCanada)
        $terminalTax = [math]::Max(0d,($terminalDomestic+$addback)*$taxFederal)
        $terminalTax += [math]::Max(0d,$terminalDomestic*$taxStateNet)
        $terminalTax += [math]::Max(0d,($terminalEbit-$terminalInterest)*$terminalCanada*$taxCa)
    }
    $terminalIncome = $terminalEbit-$terminalInterest-$terminalTax-(1d+$g)*$last.Minority
    $reinvestment = $g*$nopat/$discountRate
    $terminalBorrow = $netLending*$reinvestment
    $terminalFcfe = $terminalIncome-$reinvestment+$terminalBorrow
    $tv = $terminalFcfe/($discountRate-$g)
    $tvDiscount = $tv/$deflator
    $result = ($valueExplicit+$tvDiscount)/$shares
    return [pscustomobject]@{ID=$id; Name=$driver.Name; Prob=$driver.Probability
        Raw=$result; V=[math]::Max(0d,$result); Rows=$rows; Explicit=$valueExplicit; PVTerminal=$tvDiscount
        TerminalSales=$last.Sales*(1d+$g); TerminalEbit=$terminalEbit; Nopat=$nopat; TerminalInterest=$terminalInterest
        TerminalTaxes=$terminalTax; TerminalNI=$terminalIncome; TerminalReinvest=$reinvestment
        TerminalBorrow=$terminalBorrow; TerminalCF=$terminalFcfe; Terminal=$tv; ClosureCapex=$addedCapital
        P5Pct=$rows[4].Sales/$driver.Target[0]-1d; P10Pct=$last.Sales/$driver.Target[1]-1d }
}

function Assemble([string]$stage) {
    $rows = foreach ($key in $cases.Keys) {
        Rebuild-Case $key $requiredReturn $stage
    }
    return @($rows)
}
function Rounded([decimal]$arg) { return [math]::Round($arg,2,[MidpointRounding]::AwayFromZero) }
function Weighted($portfolio) {
    $total = 0d
    foreach ($result in $portfolio) { $total += $result.Prob*(Rounded $result.V) }
    return Rounded $total
}

if (121d/((1d+.10d)*(1d+.10d)) -ne 100d -or (16d+4d-2d-1d-3d+1d) -ne 15d) { throw 'Known check failed.' }
$original = Assemble 'Original'
$wageStage = Assemble 'Wages'
$capitalStage = Assemble 'Capital'
$final = Assemble 'Final'
$decimalProbability = 0d
$summary = for ($i=0; $i -lt $final.Count; $i++) {
    $now = $final[$i]
    $prior = $original[$i]
    $decimalProbability += $now.Prob
    if ($now.Prob -ge .10d -and $now.Prob % .05d -ne 0d) { throw 'Probability grid' }
    if ($now.Prob % .01d -ne 0d) { throw 'Probability precision' }
    if ($now.ID -ne 'F' -and ([math]::Abs($now.P5Pct) -gt .25d -or [math]::Abs($now.P10Pct) -gt .25d)) { throw 'Size comparison failed' }
    [pscustomobject]@{ID=$now.ID; Name=$now.Name; Probability=$now.Prob; Original=(Rounded $prior.V)
        OriginalRaw=(Rounded $prior.Raw); Wages=(Rounded $wageStage[$i].V)
        Capital=(Rounded $capitalStage[$i].V); Final=(Rounded $now.V); Raw=(Rounded $now.Raw)
        LowerRate=(Rounded (Rebuild-Case $now.ID ($requiredReturn-.01d) Final).V)
        HigherRate=(Rounded (Rebuild-Case $now.ID ($requiredReturn+.01d) Final).V)
        NoDebt=(Rounded (Rebuild-Case $now.ID $requiredReturn Final $true $false).V)
        HeldRatios=(Rounded (Rebuild-Case $now.ID $requiredReturn Final $false $true).V)
        OldMinus=(Rounded (Rebuild-Case $now.ID ($requiredReturn-.01d) Original).V)
        OldPlus=(Rounded (Rebuild-Case $now.ID ($requiredReturn+.01d) Original).V)
        FixedMinusOriginal=(Rounded (Rebuild-Case $now.ID ($requiredReturn-.01d) RateCorrection).V)
        FixedPlusOriginal=(Rounded (Rebuild-Case $now.ID ($requiredReturn+.01d) RateCorrection).V)
        AddedCapital=(Rounded $now.ClosureCapex); PVexplicit=(Rounded $now.Explicit); PVterminal=(Rounded $now.PVTerminal)
        P5Gap=(Rounded (100d*$now.P5Pct)); P10Gap=(Rounded (100d*$now.P10Pct)) }
}
if ([math]::Abs(1d-$decimalProbability) -gt .000000001d) { throw 'Probability total' }

# Independent reconstruction is completed before consulting the prior output CSV.
$modelValues = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation-final.csv')
foreach ($row in $summary) {
    $old = $modelValues | Where-Object ID -eq $row.ID
    if ([decimal]$old.Value -ne $row.Original -or [decimal]$old.Raw -ne $row.OriginalRaw) { throw "Prior model mismatch $($row.ID)" }
}
$oldAnnual = Import-Csv (Join-Path $PSScriptRoot '02-model-annual-final.csv')
foreach ($path in $original) {
    foreach ($row in $path.Rows) {
        $old = $oldAnnual | Where-Object { $_.Case -eq $row.ID -and [int]$_.P -eq $row.P }
        foreach ($field in @('Sales','Ebit','NI','Dda','Capex','Borrow','Owner','PV','Debt')) {
            if ([math]::Abs(([decimal]$old.$field)-$row.$field) -gt .0000001d) { throw "Prior audit $($row.ID) $($row.P) $field" }
        }
    }
}
"Known arithmetic, 70 prior schedules and new balance sheets checked."
"Rates $requiredReturn and $g; shares $shares; L $debtShare; opening NWC $startingNwc; opening equity $openingEquity"
"Prior $(Weighted $original), after wages $(Weighted $wageStage), after capital $(Weighted $capitalStage), final $(Weighted $final)"
$summary | Format-Table | Out-String -Width 280

if ($WriteTables) {
    $summary | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
    $final | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-annual.csv')
    $final | Select-Object ID,TerminalSales,TerminalEbit,Nopat,TerminalInterest,TerminalTaxes,TerminalNI,TerminalReinvest,TerminalBorrow,TerminalCF,Terminal,PVTerminal |
        Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-terminal.csv')
    $jsonRows = foreach ($row in $summary) {
        '  {"name": "' + $row.Name + '", "probability": ' + $row.Probability.ToString('0.00') + ', "fair_value": ' + $row.Final.ToString('0.00') + '}'
    }
    $json = "[`n" + ($jsonRows -join ",`n") + "`n]"
    $roundTrip = $json | ConvertFrom-Json
    if ($roundTrip.Count -ne $summary.Count) { throw 'JSON row count mismatch' }
    for ($i=0;$i -lt $summary.Count;$i++) {
        $object = $roundTrip[$i]
        if (($object.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
            $object.name -ne $summary[$i].Name -or [decimal]$object.probability -ne $summary[$i].Probability -or
            [decimal]$object.fair_value -ne $summary[$i].Final) { throw 'JSON row mismatch' }
    }
    $json | Set-Content -Encoding ASCII (Join-Path $PSScriptRoot '03-refute-outcomes.json')
}
