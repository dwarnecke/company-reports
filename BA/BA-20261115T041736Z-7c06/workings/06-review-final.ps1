$ErrorActionPreference = 'Stop'

# Independent final review. Raw outcome drivers and constants are loaded from the
# refute working, but the DCF is recalculated below without calling Calculate.
$loadedOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

function Get-ReviewFactor([decimal]$Rate,[int]$Periods){
    [decimal]$factor=1
    1..$Periods | ForEach-Object { $factor *= (1+$Rate) }
    return $factor
}

function Invoke-ReviewDCF {
    param([object]$Outcome,[bool]$SubtractPreferred,[bool]$StableTerminal)
    [int]$periodCount=$Outcome.Units.Count
    [decimal]$stubRevenue=$Outcome.Units[0]*$Outcome.UnitRevenue[0]+$BDS0*(1+$Outcome.BDSGrowth[0])+$BGS0*(1+$Outcome.BGSGrowth[0])
    [decimal]$stubDA=$stubRevenue*$Outcome.DAPct[0]
    [decimal]$stubOther=$stubRevenue*$Outcome.OtherPct[0]
    [decimal]$stubInvestment=($Outcome.Capex[0]-$stubDA+$Outcome.WC[0]+$stubOther)*$StubFraction
    [decimal]$stubFinancingShare=if($Outcome.FinancingShare){$Outcome.FinancingShare[0]}else{$L}
    [decimal]$debt=$Debt0+$stubFinancingShare*$stubInvestment
    [decimal]$investedCapital=$IC0+$stubInvestment
    [decimal]$bdsRevenue=$BDS0
    [decimal]$bgsRevenue=$BGS0
    [decimal]$explicitPV=0
    $rows=@()
    for($period=0;$period -lt $periodCount;$period++){
        [decimal]$bcaRevenue=$Outcome.Units[$period]*$Outcome.UnitRevenue[$period]
        $bdsRevenue *= 1+$Outcome.BDSGrowth[$period]
        $bgsRevenue *= 1+$Outcome.BGSGrowth[$period]
        [decimal]$revenue=$bcaRevenue+$bdsRevenue+$bgsRevenue
        [decimal]$ebit=$bcaRevenue*$Outcome.BCAMargin[$period]+$bdsRevenue*$Outcome.BDSMargin[$period]+$bgsRevenue*$Outcome.BGSMargin[$period]+$revenue*$Outcome.CorpMargin[$period]
        [decimal]$interest=$debt*$Outcome.InterestRate[$period]
        [decimal]$pretax=$ebit-$interest
        [decimal]$tax=if($pretax -gt 0){$pretax*$Outcome.TaxRate[$period]}else{0}
        [decimal]$preferred=if($SubtractPreferred -and $period -eq 0){318}else{0}
        [decimal]$netIncome=$pretax-$tax-$preferred
        [decimal]$da=$revenue*$Outcome.DAPct[$period]
        [decimal]$other=$revenue*$Outcome.OtherPct[$period]
        [decimal]$netInvestment=$Outcome.Capex[$period]-$da+$Outcome.WC[$period]+$other
        [decimal]$financingShare=if($Outcome.FinancingShare){$Outcome.FinancingShare[$period]}else{$L}
        [decimal]$borrowing=$financingShare*$netInvestment
        [decimal]$ownerCash=$netIncome-$netInvestment+$borrowing
        $debt += $borrowing
        $investedCapital += $netInvestment
        $explicitPV += $ownerCash/(Get-ReviewFactor $R ($period+1))
        $rows += [pscustomobject]@{
            T=$period+1; End=('{0}-11-14' -f (2027+$period)); Revenue=$revenue; NI=$netIncome
            DA=$da; Capex=$Outcome.Capex[$period]; WC=$Outcome.WC[$period]; Other=$other
            NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCash=$ownerCash
            Debt=$debt; IC=$investedCapital; EBIT=$ebit
        }
    }
    [decimal]$terminalValue=0
    [decimal]$terminalPV=0
    $terminal=$null
    if(-not $Outcome.Reset){
        $last=$rows[-1]
        [decimal]$terminalRevenue=$last.Revenue*(1+$Outcome.G)
        [decimal]$ebitMargin=$last.EBIT/$last.Revenue
        [decimal]$terminalEBIT=$terminalRevenue*$ebitMargin
        [decimal]$terminalInterest=$last.Debt*$Outcome.InterestRate[-1]
        [decimal]$terminalPretax=$terminalEBIT-$terminalInterest
        [decimal]$terminalTax=if($terminalPretax -gt 0){$terminalPretax*0.21}else{0}
        [decimal]$terminalNI=$terminalPretax-$terminalTax
        [decimal]$terminalDA=$terminalRevenue*($last.DA/$last.Revenue)
        [decimal]$terminalOther=$terminalRevenue*($last.Other/$last.Revenue)
        [decimal]$terminalWC=($last.WC*0) # overwritten using the period-10 NWC ratio below
        # Reconstruct period-10 NWC independently from the filed opening balance and the stub/year flows.
        [decimal]$period10NWC=$NWC0+$Outcome.WC[0]*$StubFraction
        foreach($wcFlow in $Outcome.WC){$period10NWC += $wcFlow}
        $terminalWC=($period10NWC/$last.Revenue)*($terminalRevenue-$last.Revenue)
        [decimal]$terminalCapex
        [decimal]$terminalInvestment
        if($StableTerminal){
            $terminalInvestment=$Outcome.G*$last.IC
            $terminalCapex=$terminalInvestment+$terminalDA-$terminalWC-$terminalOther
        }else{
            $terminalCapex=$terminalRevenue*($last.Capex/$last.Revenue)
            $terminalInvestment=$terminalCapex-$terminalDA+$terminalWC+$terminalOther
        }
        [decimal]$terminalBorrowing=$L*$terminalInvestment
        [decimal]$terminalOwnerCash=$terminalNI-$terminalInvestment+$terminalBorrowing
        $terminalValue=$terminalOwnerCash/($R-$Outcome.G)
        $terminalPV=$terminalValue/(Get-ReviewFactor $R $periodCount)
        $terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; NI=$terminalNI; DA=$terminalDA; Capex=$terminalCapex
            WC=$terminalWC; Other=$terminalOther; NetInvestment=$terminalInvestment
            Borrowing=$terminalBorrowing; OwnerCash=$terminalOwnerCash; Value=$terminalValue
        }
    }
    [decimal]$unfloored=$ExcessAssets+$explicitPV+$terminalPV
    [decimal]$perShare=if($unfloored -gt 0){$unfloored/$Shares}else{0}
    return [pscustomobject]@{Rows=$rows;Terminal=$terminal;ExplicitPV=$explicitPV;TerminalPV=$terminalPV;TerminalValue=$terminalValue;Unfloored=$unfloored;PerShare=$perShare}
}

$publishedRounded=[ordered]@{O1=[decimal]125.80;O2=[decimal]91.05;O3=[decimal]38.74;O4=[decimal]13.51;O5=[decimal]0.00}
$names=[ordered]@{O1='Integrated recovery';O2='Defense drag';O3='Bottleneck plateau';O4='Quality relapse';O5='Capital reset'}
$probabilities=[ordered]@{O1=[decimal]0.33;O2=[decimal]0.22;O3=[decimal]0.30;O4=[decimal]0.11;O5=[decimal]0.04}
$results=@()
foreach($outcome in $Os){
    $modeled=Invoke-ReviewDCF $outcome $true $false
    $preferredFixed=Invoke-ReviewDCF $outcome $false $false
    $corrected=Invoke-ReviewDCF $outcome $false $true
    [decimal]$rounded=[math]::Round($corrected.PerShare,2,[MidpointRounding]::AwayFromZero)
    if($rounded -ne $publishedRounded[$outcome.Id]){throw "Published value mismatch for $($outcome.Id): $rounded"}
    $results += [pscustomobject]@{O=$outcome;Modeled=$modeled;PreferredFixed=$preferredFixed;Corrected=$corrected;Rounded=$rounded}
}

[decimal]$probabilityTotal=($probabilities.Values|Measure-Object -Sum).Sum
if([math]::Abs([double]($probabilityTotal-1)) -gt 0.000000001){throw "Probability total $probabilityTotal"}
[decimal]$weightedExact=0
[decimal]$weightedRoundedTable=0
foreach($result in $results){
    $weightedExact += $result.O.P*$result.Corrected.PerShare
    $weightedRoundedTable += $result.O.P*$result.Rounded
}

# Touched baseline inputs remain unchanged.
[decimal]$ttmRevenue=89463+70965-65515
[decimal]$ttmNI=1890-823+6244
[decimal]$ttmDA=1953+1753-1417
[decimal]$ttmCapex=2942+3040-1986
[decimal]$ttmWC=776+42-2356
[decimal]$ttmOwnerCash=$ttmNI+$ttmDA-$ttmCapex-$ttmWC-1624-11242

# Validate final JSON form and values.
$jsonText='[{"name":"Integrated recovery","probability":0.33,"fair_value":125.80},{"name":"Defense drag","probability":0.22,"fair_value":91.05},{"name":"Bottleneck plateau","probability":0.30,"fair_value":38.74},{"name":"Quality relapse","probability":0.11,"fair_value":13.51},{"name":"Capital reset","probability":0.04,"fair_value":0.00}]'
$parsed=$jsonText|ConvertFrom-Json
if($parsed.Count -ne 5){throw 'JSON count mismatch'}
for($i=0;$i -lt $parsed.Count;$i++){
    $propertyNames=@($parsed[$i].PSObject.Properties.Name|Sort-Object)
    if(($propertyNames -join ',') -ne 'fair_value,name,probability'){throw "JSON schema mismatch at $i"}
    $id=('O{0}' -f ($i+1))
    if($parsed[$i].name -ne $names[$id] -or [decimal]$parsed[$i].probability -ne $probabilities[$id] -or [decimal]$parsed[$i].fair_value -ne $publishedRounded[$id]){throw "JSON value mismatch at $id"}
}

Write-Output ('CHECK probability_sum={0}; weighted_exact={1:N8}; weighted_from_rounded_table={2:N8}; rounded_weighted={3:N2}; json_parse=true' -f $probabilityTotal,$weightedExact,$weightedRoundedTable,([math]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero)))
Write-Output ('BASELINE revenue={0}; common_ni={1}; da={2}; capex={3}; wc_investment={4}; owner_cash={5}' -f $ttmRevenue,$ttmNI,$ttmDA,$ttmCapex,$ttmWC,$ttmOwnerCash)
Write-Output '|ID|Model-stage value|After R1|After R2/final|R1 effect|R2 effect|'
Write-Output '|---|---:|---:|---:|---:|---:|'
foreach($result in $results){
    Write-Output ('|{0}|{1:N8}|{2:N8}|{3:N8}|{4:N8}|{5:N8}|' -f $result.O.Id,$result.Modeled.PerShare,$result.PreferredFixed.PerShare,$result.Corrected.PerShare,($result.PreferredFixed.PerShare-$result.Modeled.PerShare),($result.Corrected.PerShare-$result.PreferredFixed.PerShare))
}

foreach($result in $results|Where-Object {$_.O.Id -in @('O1','O2','O3','O4')}){
    Write-Output ''
    Write-Output ('SCHEDULE {0} {1}' -f $result.O.Id,$result.O.Name)
    Write-Output '|T|End|Revenue|Common NI|D&A|Capex|WC investment|Other reinvestment|Net borrowing|Owner cash|'
    Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($row in $result.Corrected.Rows){
        Write-Output ('|{0}|{1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|' -f $row.T,$row.End,$row.Revenue,$row.NI,$row.DA,$row.Capex,$row.WC,$row.Other,$row.Borrowing,$row.OwnerCash)
    }
    $term=$result.Corrected.Terminal
    Write-Output ('TERMINAL revenue={0:N3}; ni={1:N3}; da={2:N3}; capex={3:N3}; wc={4:N3}; other={5:N3}; net_investment={6:N3}; borrowing={7:N3}; owner_cash={8:N3}; terminal_value={9:N3}; terminal_pv={10:N3}; per_share={11:N8}' -f $term.Revenue,$term.NI,$term.DA,$term.Capex,$term.WC,$term.Other,$term.NetInvestment,$term.Borrowing,$term.OwnerCash,$term.Value,$result.Corrected.TerminalPV,$result.Corrected.PerShare)
}
Write-Output ('JSON={0}' -f $jsonText)
