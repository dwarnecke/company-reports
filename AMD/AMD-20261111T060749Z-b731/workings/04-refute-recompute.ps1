$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# AMD refute-stage independent recomputation. USD millions except per-share values.
# The prior script is dot-sourced only to import its stated raw driver arrays and constants;
# none of its calculated rows, terminal values, valuations or validation results is used.
$priorOutput = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$priorOutput = $null

function Ref-Pow([decimal]$Base, [int]$Exponent) {
    $result = [decimal]1
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $result *= $Base } }
    return $result
}

function Ref-Ttm([decimal]$FY, [decimal]$CurrentYTD, [decimal]$PriorYTD) {
    return $FY + $CurrentYTD - $PriorYTD
}

function Ref-Value([object[]]$Rows, [object]$Terminal, [decimal]$Excess, [switch]$CapTerminalRONIC) {
    $pvFlows = [decimal]0
    foreach ($row in $Rows) {
        $pvFlows += $row.OwnerCash / (Ref-Pow ([decimal]1 + $Hurdle) $row.Period)
    }
    $terminalCash = [decimal]0
    $terminalNetInvestment = [decimal]0
    if ($null -ne $Terminal) {
        $originalRONIC = if ($Terminal.NetInvestment -ne 0) { $Terminal.Growth * $Terminal.NOPAT / $Terminal.NetInvestment } else { [decimal]0 }
        if ($CapTerminalRONIC -and $originalRONIC -gt $Hurdle) {
            # With no demonstrated moat, stable incremental return is capped at r;
            # an outcome already earning below r is not raised to r.
            $terminalNetInvestment = $Terminal.NOPAT * $Terminal.Growth / $Hurdle
            $terminalCash = $Terminal.NetIncome - (([decimal]1 - $Leverage) * $terminalNetInvestment)
        } else {
            $terminalNetInvestment = $Terminal.NetInvestment
            $terminalCash = $Terminal.OwnerCash
        }
    }
    $pvTerminal = if ($null -eq $Terminal) { [decimal]0 } else {
        ($terminalCash / ($Hurdle - $Terminal.Growth)) / (Ref-Pow ([decimal]1 + $Hurdle) 10)
    }
    $unfloored = $pvFlows + $pvTerminal + $Excess
    $equity = if ($unfloored -gt 0) { $unfloored } else { [decimal]0 }
    [pscustomobject]@{
        PVFlows=$pvFlows; TerminalCash=$terminalCash; TerminalNetInvestment=$terminalNetInvestment
        PVTerminal=$pvTerminal; Excess=$Excess; Unfloored=$unfloored; PerShare=$equity/$Shares
    }
}

function Ref-Model([object]$Outcome, [switch]$NoFade) {
    $p1 = $P1Components[$Outcome.ID]
    $p1Revenue = $p1[0] + $p1[1] + $p1[2]
    $dcPrice = [decimal]1 + $Outcome.P1PriceChange[0]
    $cgPrice = [decimal]1 + $Outcome.P1PriceChange[1]
    $ePrice = [decimal]1 + $Outcome.P1PriceChange[2]
    $dcVolume = $Outcome.P1Revenue[0] / ($BaseDCRevenue * $dcPrice)
    $cgVolume = $Outcome.P1Revenue[1] / ($BaseCGRevenue * $cgPrice)
    $eVolume = $Outcome.P1Revenue[2] / ($BaseEmbeddedRevenue * $ePrice)
    $beginWC = $OpeningWorkingCapital
    $beginLong = $OpeningLongLived
    $beginDebt = $OpeningDebt
    $rows = @()
    $maximumBridgeError = [decimal]0
    $maximumBalanceError = [decimal]0

    for ($index=0; $index -lt 10; $index++) {
        $period = $index + 1
        $j = if ($NoFade -and $index -ge 5) { 4 } else { $index }
        if ($Outcome.DefaultPeriod -gt 0 -and $period -gt $Outcome.DefaultPeriod) {
            $rows += [pscustomobject]@{Period=$period; Revenue=[decimal]0; OperatingIncome=[decimal]0; NetIncome=[decimal]0; DA=[decimal]0; Capex=[decimal]0; WCInvestment=[decimal]0; Other=[decimal]0; NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCashPreFin=[decimal]0; OwnerCash=[decimal]0; EndWC=[decimal]0; EndLong=[decimal]0; InvestedCapital=[decimal]0; Debt=[decimal]0}
            $beginWC=[decimal]0; $beginLong=[decimal]0; $beginDebt=[decimal]0
            continue
        }
        if ($index -gt 0) {
            $dcVolume *= [decimal]1 + $Outcome.DCVolumeGrowth[$j]
            $dcPrice *= [decimal]1 + $Outcome.DCPriceGrowth[$j]
            $cgVolume *= [decimal]1 + $Outcome.CGVolumeGrowth[$j]
            $cgPrice *= [decimal]1 + $Outcome.CGPriceGrowth[$j]
            $eVolume *= [decimal]1 + $Outcome.EVolumeGrowth[$j]
            $ePrice *= [decimal]1 + $Outcome.EPriceGrowth[$j]
        }
        $dcRevenue = $BaseDCRevenue * $dcVolume * $dcPrice
        $cgRevenue = $BaseCGRevenue * $cgVolume * $cgPrice
        $eRevenue = $BaseEmbeddedRevenue * $eVolume * $ePrice
        $revenue = $dcRevenue + $cgRevenue + $eRevenue
        if ($index -eq 0 -and [math]::Abs([double]($revenue-$p1Revenue)) -gt 0.000001) { throw "P1 revenue splice mismatch: $($Outcome.ID)" }
        $operatingIncome = ($dcRevenue*$Outcome.DCMargin[$j]) + ($cgRevenue*$Outcome.CGMargin[$j]) + ($eRevenue*$Outcome.EMargin[$j]) - ($revenue*$Outcome.CorporateCostRatio[$j])
        $interest = $beginDebt * $Outcome.DebtRate[$j]
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt 0) { $pretax*$Outcome.TaxRate[$j] } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $da = $revenue*$Outcome.DARatio[$j]
        $capex = $revenue*$Outcome.CapexRatio[$j]
        $endWC = $revenue*$Outcome.WCRatio[$j]
        $wcInvestment = $endWC-$beginWC
        $other = ($revenue*$Outcome.OtherRatio[$j])+$Outcome.Damage[$j]
        $netInvestment = $capex-$da+$wcInvestment+$other
        $netBorrowing = $Leverage*$netInvestment
        $ownerCashPreFin = $netIncome-$netInvestment
        $ownerCash = $ownerCashPreFin+$netBorrowing
        $endLong = $beginLong+$capex-$da+$other
        $endIC = $endWC+$endLong
        $endDebt = $beginDebt+$netBorrowing
        $bridgeCheck = $netIncome+$da-$capex-$wcInvestment-$other+$netBorrowing
        $balanceCheck = ($beginWC+$beginLong)+$netInvestment
        $bridgeError = [decimal][math]::Abs([double]($ownerCash-$bridgeCheck))
        $balanceError = [decimal][math]::Abs([double]($endIC-$balanceCheck))
        if ($bridgeError -gt $maximumBridgeError) { $maximumBridgeError=$bridgeError }
        if ($balanceError -gt $maximumBalanceError) { $maximumBalanceError=$balanceError }
        $rows += [pscustomobject]@{Period=$period; Revenue=$revenue; OperatingIncome=$operatingIncome; NetIncome=$netIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; Other=$other; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashPreFin=$ownerCashPreFin; OwnerCash=$ownerCash; EndWC=$endWC; EndLong=$endLong; InvestedCapital=$endIC; Debt=$endDebt}
        $beginWC=$endWC; $beginLong=$endLong; $beginDebt=$endDebt
    }

    $terminal = $null
    if ($Outcome.DefaultPeriod -eq 0) {
        $p10=$rows[9]
        $g=$Outcome.TerminalGrowth
        $jt=if($NoFade){4}else{9}
        $revenue11=$p10.Revenue*([decimal]1+$g)
        $margin10=$p10.OperatingIncome/$p10.Revenue
        $operatingIncome11=$revenue11*$margin10
        $taxRate=$Outcome.TaxRate[$jt]
        $nopat11=$operatingIncome11*([decimal]1-$taxRate)
        $interest11=$p10.Debt*$Outcome.DebtRate[$jt]
        $netIncome11=($operatingIncome11-$interest11)*([decimal]1-$taxRate)
        $netInvestment11=$g*$p10.InvestedCapital
        $ownerCash11=$netIncome11-(([decimal]1-$Leverage)*$netInvestment11)
        $terminal=[pscustomobject]@{Growth=$g; NOPAT=$nopat11; NetIncome=$netIncome11; NetInvestment=$netInvestment11; OwnerCash=$ownerCash11}
    }
    [pscustomobject]@{Outcome=$Outcome;Rows=$rows;Terminal=$terminal;MaxBridgeError=$maximumBridgeError;MaxBalanceError=$maximumBalanceError}
}

# Baseline re-derived directly from the three reported figures used in Research.
$baseline = [ordered]@{
    Revenue=@(34639,35166,24369); NetIncome=@(4335,6108,2824); DA=@(3004,2295,2253)
    Capex=@(1012,1845,782); WCInvestment=@(2378,3631,1845)
    Acquisitions=@(1760,129,1716); LongTermInvestments=@(502,1082,432)
    DebtProceeds=@(2441,4726,2441); DebtRepayments=@(950,875,950)
}
$ttm=[ordered]@{}
foreach($key in $baseline.Keys){$v=$baseline[$key];$ttm[$key]=Ref-Ttm ([decimal]$v[0]) ([decimal]$v[1]) ([decimal]$v[2])}
$ttmNetBorrowing=$ttm.DebtProceeds-$ttm.DebtRepayments
$ttmOther=$ttm.Acquisitions+$ttm.LongTermInvestments
$ttmOwner=$ttm.NetIncome+$ttm.DA-$ttm.Capex-$ttm.WCInvestment-$ttmOther+$ttmNetBorrowing

if ((Ref-Pow ([decimal]'1.1') 2) -ne [decimal]'1.21') { throw 'Decimal power test failed' }
"KNOWN TEST: 1.1^2 = $(Ref-Pow ([decimal]'1.1') 2)"
"RATE: $Treasury10Y + $ImpliedERP = $Hurdle"
"PROBABILITY TOTAL: $(($Outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum)"
"TTM RECOMPUTATION"
foreach($key in $ttm.Keys){$v=$baseline[$key];"$key|$($v[0])|$($v[1])|$($v[2])|$($ttm[$key])"}
"TTM net borrowing|$ttmNetBorrowing"
"TTM other reinvestment|$ttmOther"
"TTM owner cash|$ttmOwner"
"STUB owner cash omitted by model|$StubOwnerCash"

$recomputed=@()
foreach($outcome in $Outcomes){
    $m=Ref-Model $outcome
    $noFadeModel=Ref-Model $outcome -NoFade
    $reported=Ref-Value $m.Rows $m.Terminal $ExcessAssets
    $noFade=Ref-Value $noFadeModel.Rows $noFadeModel.Terminal $ExcessAssets
    $capOnly=Ref-Value $m.Rows $m.Terminal $ExcessAssets -CapTerminalRONIC
    $corrected=Ref-Value $m.Rows $m.Terminal ($ExcessAssets+$StubOwnerCash) -CapTerminalRONIC
    $recomputed += [pscustomobject]@{ID=$outcome.ID;Name=$outcome.Name;Probability=$outcome.Probability;Model=$m;Reported=$reported;NoFade=$noFade;CapOnly=$capOnly;Corrected=$corrected}
    "OUTCOME|$($outcome.ID)|modeled=$([math]::Round([double]$reported.PerShare,2))|no-fade=$([math]::Round([double]$noFade.PerShare,2))|cap-only=$([math]::Round([double]$capOnly.PerShare,2))|corrected=$([math]::Round([double]$corrected.PerShare,2))|terminal-net-investment-original=$([math]::Round([double]$reported.TerminalNetInvestment,1))|terminal-net-investment-corrected=$([math]::Round([double]$capOnly.TerminalNetInvestment,1))|terminal-cash-original=$([math]::Round([double]$reported.TerminalCash,1))|terminal-cash-corrected=$([math]::Round([double]$capOnly.TerminalCash,1))|bridge-error=$($m.MaxBridgeError)|balance-error=$($m.MaxBalanceError)"
    $p1row=$m.Rows[0]
    "P1 TEST|$($outcome.ID)|revenue=$([math]::Round([double]$p1row.Revenue,1))|vs-Q3-run-rate=$([math]::Round([double](($p1row.Revenue/$Q3AnnualRevenue)-1)*100,2))%|vs-FY27-management-lower-bound=$([math]::Round([double](($p1row.Revenue/$Management2027RevenueLowerBound)-1)*100,2))%|op-margin=$([math]::Round([double]($p1row.OperatingIncome/$p1row.Revenue)*100,2))%|capex=$([math]::Round([double]$p1row.Capex,1))|D&A=$([math]::Round([double]$p1row.DA,1))"
}

$weightedModeled=[decimal]0;$weightedNoFade=[decimal]0;$weightedCap=[decimal]0;$weightedCorrected=[decimal]0
foreach($r in $recomputed){$weightedModeled+=$r.Probability*$r.Reported.PerShare;$weightedNoFade+=$r.Probability*$r.NoFade.PerShare;$weightedCap+=$r.Probability*$r.CapOnly.PerShare;$weightedCorrected+=$r.Probability*$r.Corrected.PerShare}
"WEIGHTED|modeled=$([math]::Round([double]$weightedModeled,2))|no-fade=$([math]::Round([double]$weightedNoFade,2))|cap-only=$([math]::Round([double]$weightedCap,2))|corrected=$([math]::Round([double]$weightedCorrected,2))"
"ISOLATED TERMINAL EFFECT|$([math]::Round([double]($weightedCap-$weightedModeled),2))"
"ISOLATED STUB EFFECT|$([math]::Round([double]($weightedCorrected-$weightedCap),2))"

# Independent end-state application of the Weigh-stage priority rule. Raw adoption
# forecasts are the observables stated in Model, not inferred from revenue.
$adoption = @{
    O1=@{CustomersP5=4;IndependentRepeatsP5=2;CurrentP10=3;ChannelP10=1;ScaleP5=1}
    O2=@{CustomersP5=2;IndependentRepeatsP5=0;CurrentP10=1;ChannelP10=1;ScaleP5=1}
    O3=@{CustomersP5=1;IndependentRepeatsP5=0;CurrentP10=0;ChannelP10=1;ScaleP5=0}
    O4=@{CustomersP5=0;IndependentRepeatsP5=0;CurrentP10=0;ChannelP10=0;ScaleP5=0}
    O5=@{CustomersP5=0;IndependentRepeatsP5=0;CurrentP10=0;ChannelP10=0;ScaleP5=0}
}
foreach($r in $recomputed){
    $a=$adoption[$r.ID]
    $o5=($r.ID -eq 'O5')
    $damage=[decimal]0;$cumPreFin=[decimal]0;$o4=$false
    for($i=0;$i -lt 10;$i++){
        $damage += $r.Model.Outcome.Damage[$i]
        $cumPreFin += $r.Model.Rows[$i].OwnerCashPreFin
        if(!$o5 -and $damage -ge $DamageThreshold -and $cumPreFin -lt 0){$o4=$true}
    }
    $o1=(!$o5 -and !$o4 -and $a.CustomersP5 -ge 3 -and $a.IndependentRepeatsP5 -ge 2 -and $a.CurrentP10 -ge 2 -and $a.ChannelP10 -ge 1)
    $o2=(!$o5 -and !$o4 -and !$o1 -and $a.ScaleP5 -ge 1 -and $a.CurrentP10 -ge 1)
    $assigned=if($o5){'O5'}elseif($o4){'O4'}elseif($o1){'O1'}elseif($o2){'O2'}else{'O3'}
    "PARTITION|forecast=$($r.ID)|O5=$([int]$o5)|damage=$damage|cum-pre-fin=$([math]::Round([double]$cumPreFin,1))|O4=$([int]$o4)|O1-raw=$([int]$o1)|O2-after-priority=$([int]$o2)|assigned=$assigned"
}

# Expose results if dot-sourced by a later stage.
$RefuteResults=$recomputed
$RefuteWeightedModeled=$weightedModeled
$RefuteWeightedCorrected=$weightedCorrected
