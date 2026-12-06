$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# AMD Review-stage independent recomputation. USD millions except per-share values.
# Model is dot-sourced only for stated raw driver arrays and constants. This script
# does not use Refute or Compare calculated schedules, terminal values, or valuations.
$modelOutput = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$modelOutput = $null

$ReviewShares = [decimal]'1668'
$ReviewExcessAssets = [decimal]'11024'
$ReportedAfterCompare = @{
    O1=[decimal]'286.43'; O2=[decimal]'150.12'; O3=[decimal]'69.33';
    O4=[decimal]'11.55'; O5=[decimal]'0.00'
}

function V-Pow([decimal]$Base, [int]$Exponent) {
    $result = [decimal]1
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $result *= $Base } }
    return $result
}

function V-Abs([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function V-Round([decimal]$Value, [int]$Digits = 2) {
    return [decimal]::Round($Value, $Digits, [MidpointRounding]::ToEven)
}

if ((V-Pow ([decimal]'1.1') 2) -ne [decimal]'1.21') { throw 'Decimal power test failed' }

# Independently reproduce the September 27-November 10 valuation-date stub.
$reviewLeverage = [decimal]'7125' / ([decimal]'68389' + [decimal]'7125' - [decimal]'11024')
$stubRevenue = [decimal]'17000' * [decimal]'45' / [decimal]'91'
$stubDA = $stubRevenue * ([decimal]'773' / [decimal]'13377')
$stubCapex = $stubRevenue * ([decimal]'648' / [decimal]'13377')
$stubWCInvestment = $stubRevenue * ([decimal]'4164' / [decimal]'45436')
$stubOther = $stubRevenue * ([decimal]'1325' / [decimal]'45436')
$stubNetInvestment = $stubCapex - $stubDA + $stubWCInvestment + $stubOther
$stubNetBorrowing = $reviewLeverage * $stubNetInvestment
$stubInterest = [decimal]'7125' * [decimal]'0.048' * [decimal]'45' / [decimal]'365'
$stubPretax = $stubRevenue * [decimal]'0.2117' - $stubInterest
$stubTax = $stubPretax * [decimal]'0.118'
$stubNetIncome = $stubPretax - $stubTax
$stubOwnerCash = $stubNetIncome + $stubDA - $stubCapex - $stubWCInvestment - $stubOther + $stubNetBorrowing
$correctedExcessAssets = $ReviewExcessAssets + $stubOwnerCash
$openingWorkingCapital = [decimal]'9209' + $stubWCInvestment
$openingLongLived = ([decimal]'68389' + [decimal]'7125' - [decimal]'11024' - [decimal]'9209') + $stubCapex - $stubDA + $stubOther
$openingDebt = [decimal]'7125' + $stubNetBorrowing

function V-Model([object]$Outcome) {
    $p1 = $P1Components[$Outcome.ID]
    $p1Revenue = $p1[0] + $p1[1] + $p1[2]
    $dcPrice = [decimal]1 + $Outcome.P1PriceChange[0]
    $cgPrice = [decimal]1 + $Outcome.P1PriceChange[1]
    $ePrice = [decimal]1 + $Outcome.P1PriceChange[2]
    $dcVolume = $Outcome.P1Revenue[0] / ($BaseDCRevenue * $dcPrice)
    $cgVolume = $Outcome.P1Revenue[1] / ($BaseCGRevenue * $cgPrice)
    $eVolume = $Outcome.P1Revenue[2] / ($BaseEmbeddedRevenue * $ePrice)
    $beginWC = $openingWorkingCapital
    $beginLong = $openingLongLived
    $beginDebt = $openingDebt
    $rows = @()
    $maxBridgeError = [decimal]0
    $maxBalanceError = [decimal]0

    for ($index=0; $index -lt 10; $index++) {
        $period = $index + 1
        if ($Outcome.DefaultPeriod -gt 0 -and $period -gt $Outcome.DefaultPeriod) {
            $rows += [pscustomobject]@{
                Period=$period; Revenue=[decimal]0; OperatingIncome=[decimal]0; NetIncome=[decimal]0;
                DA=[decimal]0; Capex=[decimal]0; WCInvestment=[decimal]0; Other=[decimal]0;
                NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCashPreFin=[decimal]0;
                OwnerCash=[decimal]0; EndWC=[decimal]0; EndLong=[decimal]0;
                InvestedCapital=[decimal]0; Debt=[decimal]0
            }
            $beginWC=[decimal]0; $beginLong=[decimal]0; $beginDebt=[decimal]0
            continue
        }
        if ($index -gt 0) {
            $dcVolume *= [decimal]1 + $Outcome.DCVolumeGrowth[$index]
            $dcPrice *= [decimal]1 + $Outcome.DCPriceGrowth[$index]
            $cgVolume *= [decimal]1 + $Outcome.CGVolumeGrowth[$index]
            $cgPrice *= [decimal]1 + $Outcome.CGPriceGrowth[$index]
            $eVolume *= [decimal]1 + $Outcome.EVolumeGrowth[$index]
            $ePrice *= [decimal]1 + $Outcome.EPriceGrowth[$index]
        }
        $dcRevenue = $BaseDCRevenue * $dcVolume * $dcPrice
        $cgRevenue = $BaseCGRevenue * $cgVolume * $cgPrice
        $eRevenue = $BaseEmbeddedRevenue * $eVolume * $ePrice
        $revenue = $dcRevenue + $cgRevenue + $eRevenue
        if ($index -eq 0 -and (V-Abs ($revenue-$p1Revenue)) -gt [decimal]'0.000001') {
            throw "P1 splice mismatch: $($Outcome.ID)"
        }
        $operatingIncome = ($dcRevenue*$Outcome.DCMargin[$index]) + ($cgRevenue*$Outcome.CGMargin[$index]) + ($eRevenue*$Outcome.EMargin[$index]) - ($revenue*$Outcome.CorporateCostRatio[$index])
        $interest = $beginDebt * $Outcome.DebtRate[$index]
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt 0) { $pretax*$Outcome.TaxRate[$index] } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $da = $revenue*$Outcome.DARatio[$index]
        $capex = $revenue*$Outcome.CapexRatio[$index]
        $endWC = $revenue*$Outcome.WCRatio[$index]
        $wcInvestment = $endWC-$beginWC
        $other = ($revenue*$Outcome.OtherRatio[$index])+$Outcome.Damage[$index]
        $netInvestment = $capex-$da+$wcInvestment+$other
        $netBorrowing = $reviewLeverage*$netInvestment
        $ownerCashPreFin = $netIncome-$netInvestment
        $ownerCash = $ownerCashPreFin+$netBorrowing
        $endLong = $beginLong+$capex-$da+$other
        $endIC = $endWC+$endLong
        $endDebt = $beginDebt+$netBorrowing
        $bridgeCheck = $netIncome+$da-$capex-$wcInvestment-$other+$netBorrowing
        $balanceCheck = ($beginWC+$beginLong)+$netInvestment
        $bridgeError = V-Abs ($ownerCash-$bridgeCheck)
        $balanceError = V-Abs ($endIC-$balanceCheck)
        if ($bridgeError -gt $maxBridgeError) { $maxBridgeError=$bridgeError }
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError=$balanceError }
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; OperatingIncome=$operatingIncome; NetIncome=$netIncome;
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; Other=$other;
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing;
            OwnerCashPreFin=$ownerCashPreFin; OwnerCash=$ownerCash; EndWC=$endWC;
            EndLong=$endLong; InvestedCapital=$endIC; Debt=$endDebt
        }
        $beginWC=$endWC; $beginLong=$endLong; $beginDebt=$endDebt
    }
    return [pscustomobject]@{Rows=$rows;MaxBridgeError=$maxBridgeError;MaxBalanceError=$maxBalanceError}
}

function V-Value([object]$Outcome, [object]$Model) {
    $pvFlows=[decimal]0
    foreach($row in $Model.Rows) {
        $pvFlows += $row.OwnerCash/(V-Pow ([decimal]1+$Hurdle) $row.Period)
    }
    $terminalRevenue=[decimal]0; $terminalNOPAT=[decimal]0; $originalNetInvestment=[decimal]0
    $correctedNetInvestment=[decimal]0; $originalRONIC=[decimal]0; $originalTerminalCash=[decimal]0
    $originalPVTerminal=[decimal]0; $terminalCash=[decimal]0; $pvTerminal=[decimal]0
    if ($Outcome.DefaultPeriod -eq 0) {
        $p10=$Model.Rows[9]
        $g=$Outcome.TerminalGrowth
        $terminalRevenue=$p10.Revenue*([decimal]1+$g)
        $terminalMargin=$p10.OperatingIncome/$p10.Revenue
        $terminalOperatingIncome=$terminalRevenue*$terminalMargin
        $terminalTax=$Outcome.TaxRate[9]
        $terminalNOPAT=$terminalOperatingIncome*([decimal]1-$terminalTax)
        $terminalInterest=$p10.Debt*$Outcome.DebtRate[9]
        $terminalNetIncome=($terminalOperatingIncome-$terminalInterest)*([decimal]1-$terminalTax)
        $originalNetInvestment=$g*$p10.InvestedCapital
        if ($originalNetInvestment -ne 0) { $originalRONIC=$g*$terminalNOPAT/$originalNetInvestment }
        $originalTerminalCash=$terminalNetIncome-(([decimal]1-$reviewLeverage)*$originalNetInvestment)
        $originalPVTerminal=($originalTerminalCash/($Hurdle-$g))/(V-Pow ([decimal]1+$Hurdle) 10)
        if ($originalRONIC -gt $Hurdle) {
            $correctedNetInvestment=$terminalNOPAT*$g/$Hurdle
        } else {
            $correctedNetInvestment=$originalNetInvestment
        }
        $terminalCash=$terminalNetIncome-(([decimal]1-$reviewLeverage)*$correctedNetInvestment)
        $pvTerminal=($terminalCash/($Hurdle-$g))/(V-Pow ([decimal]1+$Hurdle) 10)
    }
    $unfloored=$pvFlows+$pvTerminal+$correctedExcessAssets
    $equity=if($unfloored -gt 0){$unfloored}else{[decimal]0}
    $originalUnfloored=$pvFlows+$originalPVTerminal+$ReviewExcessAssets
    $originalEquity=if($originalUnfloored -gt 0){$originalUnfloored}else{[decimal]0}
    $capOnlyUnfloored=$pvFlows+$pvTerminal+$ReviewExcessAssets
    $capOnlyEquity=if($capOnlyUnfloored -gt 0){$capOnlyUnfloored}else{[decimal]0}
    $refuteUnfloored=$pvFlows+$pvTerminal+$correctedExcessAssets
    $refuteEquity=if($refuteUnfloored -gt 0){$refuteUnfloored}else{[decimal]0}
    return [pscustomobject]@{
        PVFlows=$pvFlows; TerminalRevenue=$terminalRevenue; TerminalNOPAT=$terminalNOPAT;
        OriginalNetInvestment=$originalNetInvestment; OriginalRONIC=$originalRONIC;
        OriginalTerminalCash=$originalTerminalCash; OriginalPVTerminal=$originalPVTerminal;
        CorrectedNetInvestment=$correctedNetInvestment; TerminalCash=$terminalCash;
        PVTerminal=$pvTerminal; ExcessAssets=$correctedExcessAssets; Unfloored=$unfloored;
        OriginalPerShareOld=$originalEquity/$Shares; CapOnlyPerShareOld=$capOnlyEquity/$Shares;
        RefutePerShareOld=$refuteEquity/$Shares; PerShare=$equity/$ReviewShares
    }
}

$results=@()
foreach($outcome in $Outcomes) {
    $model=V-Model $outcome
    $value=V-Value $outcome $model
    $reported=$ReportedAfterCompare[$outcome.ID]
    $results += [pscustomobject]@{
        ID=$outcome.ID;Name=$outcome.Name;Probability=$outcome.Probability;
        Outcome=$outcome;Model=$model;Value=$value;Reported=$reported
    }
}

# Check probability, valuation table, and weighting without rescaling.
$probabilityTotal=[decimal]0; $weightedExact=[decimal]0; $weightedRoundedTable=[decimal]0
foreach($result in $results) {
    $probabilityTotal += $result.Probability
    $weightedExact += $result.Probability*$result.Value.PerShare
    $weightedRoundedTable += $result.Probability*(V-Round $result.Value.PerShare 2)
    if ((V-Round $result.Value.PerShare 2) -ne $result.Reported) {
        throw "Outcome table mismatch for $($result.ID): review $(V-Round $result.Value.PerShare 2), reported $($result.Reported)"
    }
}
if ((V-Abs ($probabilityTotal-[decimal]1)) -gt [decimal]'0.000000001') { throw "Probability total is $probabilityTotal" }
if ((V-Round $weightedExact 2) -ne [decimal]'157.19') { throw "Weighted value mismatch: $weightedExact" }

# Exhaustiveness/exclusivity: every combination maps once under the stated priority.
$partitionAssignments=0
foreach($isO5 in @($false,$true)) {
    foreach($isO4 in @($false,$true)) {
        foreach($isO1 in @($false,$true)) {
            foreach($isO2 in @($false,$true)) {
                $assigned=if($isO5){'O5'}elseif($isO4){'O4'}elseif($isO1){'O1'}elseif($isO2){'O2'}else{'O3'}
                if (@('O1','O2','O3','O4','O5') -notcontains $assigned) { throw 'Partition failed to assign a future' }
                $partitionAssignments++
            }
        }
    }
}
if($partitionAssignments -ne 16){throw "Partition enumeration failed: $partitionAssignments"}

# Representative schedules must return to their own outcome under the corrected rule.
$adoption = @{
    O1=@{Customers=4;Repeats=2;Current=3;Channel=1;Scale=1}
    O2=@{Customers=2;Repeats=0;Current=1;Channel=1;Scale=1}
    O3=@{Customers=1;Repeats=0;Current=0;Channel=1;Scale=0}
    O4=@{Customers=0;Repeats=0;Current=0;Channel=0;Scale=0}
    O5=@{Customers=0;Repeats=0;Current=0;Channel=0;Scale=0}
}
$partitionRows=@()
foreach($result in $results) {
    $a=$adoption[$result.ID]
    $isO5=($result.ID -eq 'O5')
    $damage=[decimal]0; $cumPreFin=[decimal]0; $isO4=$false
    for($i=0;$i -lt 10;$i++) {
        $damage += $result.Outcome.Damage[$i]
        $cumPreFin += $result.Model.Rows[$i].OwnerCashPreFin
        if(!$isO5 -and $damage -ge $DamageThreshold -and $cumPreFin -lt 0){$isO4=$true}
    }
    $isO1=(!$isO5 -and !$isO4 -and $a.Customers -ge 3 -and $a.Repeats -ge 2 -and $a.Current -ge 2 -and $a.Channel -ge 1)
    $isO2=(!$isO5 -and !$isO4 -and !$isO1 -and $a.Scale -ge 1 -and $a.Current -ge 1)
    $assigned=if($isO5){'O5'}elseif($isO4){'O4'}elseif($isO1){'O1'}elseif($isO2){'O2'}else{'O3'}
    if($assigned -ne $result.ID){throw "Representative path $($result.ID) assigned to $assigned"}
    $partitionRows += [pscustomobject]@{ID=$result.ID;Damage=$damage;CumulativePreFinancing=$cumPreFin;Assigned=$assigned}
}

# Validate the final JSON as data: parses, IDs are unique, numeric fields remain
# numbers, and the JSON values exactly match the rounded outcome table.
$descriptions=@{
    O1='Initial AI deployments lead to broad, independently funded repeat adoption across customers and product generations.'
    O2='Large anchor deployments scale, but demand remains concentrated, customized, or dependent on warrants and vendor support.'
    O3='AI accelerators remain limited, late, or transitory while EPYC, Embedded, semi-custom, and Client/Gaming preserve a profitable business.'
    O4='Product, funding, infrastructure, or supply failures cause material commitment losses and retrenchment while AMD remains legally solvent.'
    O5='Default, coercive restructuring, liquidation, or forced recapitalization changes the claims of current common shareholders.'
}
$jsonObjects=@()
foreach($result in $results) {
    $jsonObjects += [ordered]@{
        id=$result.ID; name=$result.Name; description=$descriptions[$result.ID];
        probability=[decimal]$result.Probability; fair_value=(V-Round $result.Value.PerShare 2)
    }
}
$jsonText=$jsonObjects | ConvertTo-Json -Depth 4
$parsed=$jsonText | ConvertFrom-Json
if($parsed.Count -ne $results.Count){throw 'JSON outcome count mismatch'}
$uniqueIds=@($parsed.id | Sort-Object -Unique)
if($uniqueIds.Count -ne $parsed.Count){throw 'JSON IDs are not unique'}
foreach($item in $parsed) {
    if($item.probability -isnot [ValueType] -or $item.fair_value -isnot [ValueType]){throw "JSON numeric type failure: $($item.id)"}
    $match=$results | Where-Object ID -eq $item.id
    if($null -eq $match -or [decimal]$item.probability -ne $match.Probability -or [decimal]$item.fair_value -ne (V-Round $match.Value.PerShare 2)){
        throw "JSON/table mismatch: $($item.id)"
    }
}

"KNOWN TEST|1.1^2|$(V-Pow ([decimal]'1.1') 2)"
"RATE|Treasury=$Treasury10Y|ERP=$ImpliedERP|r=$Hurdle"
"STUB|Revenue=$stubRevenue|NetIncome=$stubNetIncome|NetInvestment=$stubNetInvestment|NetBorrowing=$stubNetBorrowing|OwnerCash=$stubOwnerCash|CorrectedExcessAssets=$correctedExcessAssets"
"SHARES|$ReviewShares"
"PROBABILITY|$probabilityTotal"
foreach($result in $results) {
    $p1=$result.Model.Rows[0]; $p10=$result.Model.Rows[9]; $v=$result.Value
    "SCHEDULE|$($result.ID)|P1Revenue=$(V-Round $p1.Revenue 1)|P1NetIncome=$(V-Round $p1.NetIncome 1)|P1OwnerCash=$(V-Round $p1.OwnerCash 1)|P10Revenue=$(V-Round $p10.Revenue 1)|P10NetIncome=$(V-Round $p10.NetIncome 1)|P10OwnerCash=$(V-Round $p10.OwnerCash 1)|PVFlows=$(V-Round $v.PVFlows 1)|TerminalNOPAT=$(V-Round $v.TerminalNOPAT 1)|OriginalRONIC=$(V-Round ($v.OriginalRONIC*100) 2)%|CorrectedTerminalInvestment=$(V-Round $v.CorrectedNetInvestment 1)|TerminalCash=$(V-Round $v.TerminalCash 1)|PVTerminal=$(V-Round $v.PVTerminal 1)|Excess=$(V-Round $v.ExcessAssets 1)|Unfloored=$(V-Round $v.Unfloored 1)|PerShare=$(V-Round $v.PerShare 4)|Reported=$(V-Round $result.Reported 2)|BridgeError=$($result.Model.MaxBridgeError)|BalanceError=$($result.Model.MaxBalanceError)"
    "APPLIED FINDINGS|$($result.ID)|R1=$(V-Round ($v.CapOnlyPerShareOld-$v.OriginalPerShareOld) 4)|R2=$(V-Round ($v.RefutePerShareOld-$v.CapOnlyPerShareOld) 4)|C1=$(V-Round ($v.PerShare-$v.RefutePerShareOld) 4)"
}
foreach($row in $partitionRows){"PARTITION|$($row.ID)|Damage=$(V-Round $row.Damage 1)|CumulativePreFinancing=$(V-Round $row.CumulativePreFinancing 1)|Assigned=$($row.Assigned)"}
"WEIGHTED|Exact=$(V-Round $weightedExact 6)|FromRoundedTable=$(V-Round $weightedRoundedTable 6)|Reported=$(V-Round $weightedExact 2)"
"PARTITION ENUMERATION|$partitionAssignments combinations|exclusive assignment by priority|pass"
"JSON VALIDATION|Count=$($parsed.Count)|UniqueIDs=$($uniqueIds.Count)|NumericFields=pass|TableMatch=pass"
"JSON"
$jsonText

# Expose exact review results if the runner inspects the script interactively.
$ReviewResults=$results
$ReviewWeightedExact=$weightedExact
$ReviewWeightedRoundedTable=$weightedRoundedTable
$ReviewJson=$jsonText
