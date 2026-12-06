$ErrorActionPreference='Stop'
$vals=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
[decimal]$shares=185.291754
# MarketScreener finances, directly opened December 4 2026 close snapshot.
[decimal[]]$sales=4162,15603,16544
[decimal[]]$income=468.8,1692,1963
$growth=@(
    @{Prior=[decimal]27/92; Current=[decimal]338/365},
    @{Prior=[decimal]27/365; Current=[decimal]339/366}
)
[decimal]$goingProb=.95
$consensus=@()
$gaps=@()
foreach($i in 0..1){
    $p=$i+1; $f=$growth[$i]
    $salesName="P${p}Revenue"; $niName="P${p}NI"
    $revenue=$f.Prior*$sales[$i]+$f.Current*$sales[$i+1]
    $ni=$f.Prior*$income[$i]+$f.Current*$income[$i+1]
    [decimal]$ar=$vals[0].$salesName; [decimal]$an=$vals[0].$niName
    [decimal]$wr=0; [decimal]$wn=0
    foreach($item in $vals | Where-Object ID -ne 'D'){
        $wr += [decimal]$item.P*[decimal]$item.$salesName
        $wn += [decimal]$item.P*[decimal]$item.$niName
    }
    $consensus += [pscustomobject]@{Period=$p;Series='A';Revenue=$ar;NetIncome=$an;EPS=$an/$shares}
    $consensus += [pscustomobject]@{Period=$p;Series='Conditional A-C';Revenue=$wr/$goingProb;NetIncome=$wn/$goingProb;EPS=$wn/$goingProb/$shares}
    $consensus += [pscustomobject]@{Period=$p;Series='MarketScreener';Revenue=$revenue;NetIncome=$ni;EPS=$ni/$shares}
    $scale=($revenue-$ar)*($an/$ar)
    $gaps += [pscustomobject]@{Period=$p;Gap=$ni-$an;Scale=$scale;Unallocated=$ni-$an-$scale;MdlMargin=$an/$ar;ConsensusMargin=$ni/$revenue}
}
$consensus | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
"Share-count-only translation of $115 with 191m shares: $([decimal]115*191/$shares)"
$consensus | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$gaps | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-gaps.csv')
