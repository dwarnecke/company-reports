[CmdletBinding()]
param([switch]$WriteFiles)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
$c=Import-Csv (Join-Path $PSScriptRoot '03-refute-constants.csv')
$values=Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$book=Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')
$oldBook=Import-Csv (Join-Path $PSScriptRoot '02-model-final-schedules.csv')
$cad = [decimal]$c.FX
$shares = [decimal]$c.Shares
$market = @{Q4_26=-27.3d; FY27=-131.6d; FY28=-142d; EBIT_Q4_26=-23.88d; EBIT_FY27=-108.1d; EBIT_FY28=-109.2d}
$redCloud = @{FY26=-114d; FY27=-123d; FY28=-136d; Nav=17d; Target=23.75d; QuotedFD=710.1d}
$finanzen = @{FY26=-129.96d; FY27=-154.96d; FY28=-179.56d}
$stubQuarter=15d/92d
$stubYear=15d/365d
$throughFirst=350d/365d
$throughSecond=351d/366d
$announcedShares=688.035d
$modelA = $values | Where-Object ID -eq A
$marketP1=($market.Q4_26*$stubQuarter+$market.FY27*$throughFirst)/$cad
$marketP2=($market.FY27*$stubYear+$market.FY28*$throughSecond)/$cad
$marketP1Ebit=($market.EBIT_Q4_26*$stubQuarter+$market.EBIT_FY27*$throughFirst)/$cad
$marketP2Ebit=($market.EBIT_FY27*$stubYear+$market.EBIT_FY28*$throughSecond)/$cad
$redCloudP1=($redCloud.FY26*$stubYear+$redCloud.FY27*$throughFirst)/$cad
$redCloudP2=($redCloud.FY27*$stubYear+$redCloud.FY28*$throughSecond)/$cad
$factsetP1=($finanzen.FY26*$stubYear+$finanzen.FY27*$throughFirst)/$cad
$factsetP2=($finanzen.FY27*$stubYear+$finanzen.FY28*$throughSecond)/$cad
$aP1Ebit=[decimal]($book | Where-Object { $_.ID -eq 'A' -and $_.Period -eq '1' }).EBIT
$aP2Ebit=[decimal]($book | Where-Object { $_.ID -eq 'A' -and $_.Period -eq '2' }).EBIT
$consensus=@(
    [pscustomobject]@{Period=1; Source='MarketScreener consensus'; Revenue=$null; NI=$marketP1; EPS=$marketP1/$shares; EBIT=$marketP1Ebit}
    [pscustomobject]@{Period=1; Source='Model probability-weighted scheduled'; Revenue=0d; NI=[decimal]$c.P1WeightedNI; EPS=[decimal]$c.P1WeightedEPS; EBIT=$null}
    [pscustomobject]@{Period=1; Source='Model A'; Revenue=0d; NI=[decimal]$modelA.P1NI; EPS=[decimal]$modelA.P1NI/$shares; EBIT=$aP1Ebit}
    [pscustomobject]@{Period=1; Source='Red Cloud single analyst'; Revenue=0d; NI=$redCloudP1; EPS=$redCloudP1/$shares; EBIT=$null}
    [pscustomobject]@{Period=1; Source='FactSet alternative'; Revenue=$null; NI=$factsetP1; EPS=$factsetP1/$shares; EBIT=$null}
    [pscustomobject]@{Period=2; Source='MarketScreener consensus'; Revenue=$null; NI=$marketP2; EPS=$marketP2/$shares; EBIT=$marketP2Ebit}
    [pscustomobject]@{Period=2; Source='Model probability-weighted scheduled'; Revenue=0d; NI=[decimal]$c.P2WeightedNI; EPS=[decimal]$c.P2WeightedEPS; EBIT=$null}
    [pscustomobject]@{Period=2; Source='Model A'; Revenue=0d; NI=[decimal]$modelA.P2NI; EPS=[decimal]$modelA.P2NI/$shares; EBIT=$aP2Ebit}
    [pscustomobject]@{Period=2; Source='Red Cloud single analyst'; Revenue=0d; NI=$redCloudP2; EPS=$redCloudP2/$shares; EBIT=$null}
    [pscustomobject]@{Period=2; Source='FactSet alternative'; Revenue=$null; NI=$factsetP2; EPS=$factsetP2/$shares; EBIT=$null}
)
$gaps=@(
    [pscustomobject]@{Period=1; Total=$marketP1-[decimal]$modelA.P1NI; EBITGap=$marketP1Ebit-$aP1Ebit; BelowEBIT=($marketP1-$marketP1Ebit)-([decimal]$modelA.P1NI-$aP1Ebit); Basis=$null; Scale=$null; Margin=$null}
    [pscustomobject]@{Period=2; Total=$marketP2-[decimal]$modelA.P2NI; EBITGap=$marketP2Ebit-$aP2Ebit; BelowEBIT=($marketP2-$marketP2Ebit)-([decimal]$modelA.P2NI-$aP2Ebit); Basis=$null; Scale=$null; Margin=$null}
)
foreach ($gap in $gaps) {
    if ([math]::Abs($gap.Total-$gap.EBITGap-$gap.BelowEBIT) -gt .000000001d) { throw 'Consensus subtotal mismatch' }
}

$expectedNames=@('Greenfield Incentive','Abundant Feed','Segmented Scarcity','Difficult Ground','District Feed','Creditor Recapitalization','Operating Veto','Financing Standstill')
$expectedIds=@('A','B','C','D','E','F','G','H')
$allowedKeys='fair_value,name,probability'
$culture=[cultureinfo]::InvariantCulture
$sum=0d
$weighted=0d
$lines=[System.Collections.Generic.List[string]]::new()
$lines.Add('[')
$changes=[System.Collections.Generic.List[object]]::new()
for ($i=0; $i -lt $values.Count; $i++) {
    $v=$values[$i]
    if ($v.ID -ne $expectedIds[$i] -or $v.Name -ne $expectedNames[$i]) { throw 'Outcome order or name changed' }
    $p=[decimal]$v.Probability
    if ($p -lt .01d -or ($p -lt .10d -and $p %.01d -ne 0d) -or ($p -ge .10d -and $p %.05d -ne 0d)) { throw "Bad probability step for $($v.ID)" }
    $value=[decimal]::Round([decimal]$v.Final,2,[MidpointRounding]::AwayFromZero)
    $sum+=$p
    $weighted+=$p*$value
    $separator=','
    if ($i -eq $values.Count-1) { $separator='' }
    $lines.Add(('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}{3}' -f $v.Name,$p.ToString('0.00',$culture),$value.ToString('0.00',$culture),$separator))
    if ([decimal]$v.InventoryEffect -ne 0d) {
        $changes.Add([pscustomobject]@{Finding='F1'; ID=$v.ID; BeforeP=$p; AfterP=$p; Before=[decimal]$v.Modeled; After=[decimal]$v.InventoryFixed})
    }
    if ([decimal]$v.CapacityEffect -ne 0d) {
        $changes.Add([pscustomobject]@{Finding='F2'; ID=$v.ID; BeforeP=$p; AfterP=$p; Before=[decimal]$v.InventoryFixed; After=[decimal]$v.Final})
    }
}
$lines.Add(']')
$json=$lines -join [Environment]::NewLine
if ([math]::Abs($sum-1d) -gt .000000001d) { throw 'Printed probabilities fail' }
$parsed=ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $values.Count) { throw 'Unexpected outcome object count' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $row=$parsed[$i]
    $keys=($row.PSObject.Properties.Name | Sort-Object) -join ','
    if ($keys -ne $allowedKeys -or $row.name -ne $values[$i].Name -or
        [decimal]$row.probability -ne [decimal]$values[$i].Probability -or
        [decimal]$row.fair_value -ne [decimal]::Round([decimal]$values[$i].Final,2)) {
        throw 'JSON and outcome table differ'
    }
    $expectedChange=[decimal]$values[$i].Change -ne 0d
    $inChangeLog=@($changes | Where-Object ID -eq $values[$i].ID).Count -gt 0
    if ($expectedChange -ne $inChangeLog) { throw 'Outcome change log mismatch' }
}
if ([decimal]::Round($weighted,2) -ne [decimal]::Round([decimal]$c.CorrectedWeighted,2)) {
    throw 'Weighted value from the printed table fails'
}
$metrics=[pscustomobject]@{
    RoundedWeighted=[decimal]::Round($weighted,2)
    PrintedInputsWeighted=$weighted
    ShareCountDifference=$shares-$announcedShares
    RedCloudNavUSD=$redCloud.Nav/$cad
    RedCloudTargetUSD=$redCloud.Target/$cad
    RedCloudNavPerCurrentShareUSD=($redCloud.Nav*$redCloud.QuotedFD/$cad)/$shares
    IssuerProjectNPVUSD=5840d/$cad
    FactSetP1=$factsetP1; FactSetP2=$factsetP2
    ModelWeightedP1Conditional=[decimal]$c.P1WeightedNI/.94d
    ModelWeightedP2Conditional=[decimal]$c.P2WeightedNI/.94d
}
$metrics | Format-List
$consensus | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
$json
if ($WriteFiles) {
    $metrics | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-outside-metrics.csv')
    $consensus | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
    $gaps | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-gaps.csv')
    $changes | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-changes.csv')
    $json | Set-Content -Encoding ASCII (Join-Path $PSScriptRoot '03-refute-outcome-check.json')
    $amended = foreach ($new in $book) {
        $old=$oldBook | Where-Object { $_.ID -eq $new.ID -and $_.Period -eq $new.Period }
        if ([math]::Abs([decimal]$new.OwnerCash-[decimal]$old.Owner) -gt .00000001d -or
            [math]::Abs([decimal]$new.EBIT-[decimal]$old.EBIT) -gt .00000001d) {
            [pscustomobject]@{
                ID=$new.ID; Period=[int]$new.Period; Tonnes=[decimal]$new.Tonnes; Sold=[decimal]$new.Sold; Inventory=[decimal]$new.InventoryCost
                Revenue=[decimal]$new.Sales; EBIT=[decimal]$new.EBIT; NI=[decimal]$new.NI; DandA=[decimal]$new.DandA
                Capex=[decimal]$new.Capex; ChangeWC=[decimal]$new.WorkingCapitalChange; Other=[decimal]$new.OtherInvestment
                NetDebt=[decimal]$new.NetDebt; Owner=[decimal]$new.OwnerCash; PV=[decimal]$new.PV
                Fixed=[decimal]$new.Fixed; WC=[decimal]$new.WC; Cash=[decimal]$new.Cash; Debt=[decimal]$new.Debt; Equity=[decimal]$new.Equity
            }
        }
    }
    $amended | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-amended-periods.csv')
}
