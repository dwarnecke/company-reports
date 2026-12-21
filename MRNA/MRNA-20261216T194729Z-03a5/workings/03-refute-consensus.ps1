$ErrorActionPreference = 'Stop'

# This diagnostic is deliberately separate from the DCF. USD millions except EPS.
# Search retrieval Dec 16: MarketScreener projected annual/quarterly income statement.
$external = @{
    Q426=@{ Revenue=614.8d; NI=-851d; EBIT=-831.6d; EBT=-746.6d }
    FY27=@{ Revenue=2698d; NI=-1583d; EBIT=-1832d; EBT=-1584d }
    Q427=@{ Revenue=942.5d; NI=-225.3d; EBIT=-257.8d; EBT=-217.8d }
    FY28=@{ Revenue=3768d; NI=-1038d; EBIT=-1194d; EBT=-831.9d }
}
$modelShareCount = 428.620975d
$p = [ordered]@{ A=0.40d; B=0.30d; C=0.15d; D=0.07d; E=0.05d }
$solvent = 0d
foreach ($weight in $p.Values) { $solvent += $weight }
$quarterStub = 15d/92d
$fy28Stub = 15d/366d
$fields = 'Revenue','NI','EBIT','EBT'
$outside = @(@{},@{})
foreach ($field in $fields) {
    $outside[0][$field] = $external.FY27[$field]+$quarterStub*($external.Q426[$field]-$external.Q427[$field])
    $outside[1][$field] = $external.FY28[$field]+$quarterStub*$external.Q427[$field]-$fy28Stub*$external.FY28[$field]
}
$tables = @{}
foreach ($id in $p.Keys) { $tables[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv")) }
$est = @()
$gaps = @()
for ($i=0; $i -lt 2; $i++) {
    $consensus = $outside[$i]
    $a = $tables.A[$i]
    $wRevenue = 0d
    $wNI = 0d
    foreach ($id in $p.Keys) {
        $wRevenue += [decimal]$tables[$id][$i].Revenue*$p[$id]/$solvent
        $wNI += [decimal]$tables[$id][$i].NI*$p[$id]/$solvent
    }
    $aRevenue = [decimal]$a.Revenue
    $aNetIncome = [decimal]$a.NI
    $aEbit = [decimal]$a.EBIT
    $aPbt = $aEbit-[decimal]$a.Interest
    $operatingTime = $i+1
    $est += [PSCustomObject]@{ Period=$operatingTime; Series='MarketScreener rebased'; Revenue=$consensus.Revenue; NI=$consensus.NI; EPS=$consensus.NI/$modelShareCount }
    $est += [PSCustomObject]@{ Period=$operatingTime; Series='Probability weighted A-E (conditional)'; Revenue=$wRevenue; NI=$wNI; EPS=$wNI/$modelShareCount }
    $est += [PSCustomObject]@{ Period=$operatingTime; Series='A Melanoma Franchise'; Revenue=$aRevenue; NI=$aNetIncome; EPS=$aNetIncome/$modelShareCount }
    $gap = $consensus.NI-$aNetIncome
    $scale = ($consensus.Revenue-$aRevenue)*($aNetIncome/$aRevenue)
    $pretaxBridge = ($consensus.EBT-$consensus.EBIT)-($aPbt-$aEbit)
    $taxBridge = ($consensus.NI-$consensus.EBT)-($aNetIncome-$aPbt)
    $basisProxy = $pretaxBridge+$taxBridge
    $margin = $gap-$basisProxy-$scale
    if ([math]::Abs($gap-$basisProxy-$scale-$margin) -gt 0.00000001d) { throw 'Gap does not balance' }
    $gaps += [PSCustomObject]@{ Period=$operatingTime; NetIncomeGap=$gap; AggregateBasisProxy=$basisProxy; Scale=$scale; MarginResidual=$margin; ImpliedPretaxBelowEBIT=$pretaxBridge; ImpliedTax=$taxBridge; OperatingGap=($consensus.EBIT-$aEbit); ConsensusEBIT=$consensus.EBIT; ConsensusEBT=$consensus.EBT }
}
$est | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$gaps | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv')
$est | Format-Table Period,Series,@{L='Revenue';E={'{0:F2}' -f $_.Revenue}},@{L='NI';E={'{0:F2}' -f $_.NI}},@{L='EPS';E={'{0:F2}' -f $_.EPS}} -AutoSize
$gaps | Format-Table Period,@{L='Gap';E={'{0:F2}' -f $_.NetIncomeGap}},@{L='Basis proxy';E={'{0:F2}' -f $_.AggregateBasisProxy}},@{L='Scale';E={'{0:F2}' -f $_.Scale}},@{L='Residual';E={'{0:F2}' -f ([decimal]::Round($_.NetIncomeGap,2)-[decimal]::Round($_.AggregateBasisProxy,2)-[decimal]::Round($_.Scale,2))}},@{L='Pretax detail';E={'{0:F2}' -f $_.ImpliedPretaxBelowEBIT}},@{L='Tax detail';E={'{0:F2}' -f $_.ImpliedTax}},@{L='EBIT gap';E={'{0:F2}' -f $_.OperatingGap}} -AutoSize
