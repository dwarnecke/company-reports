Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
. .\03-model-dcf.ps1 | Out-Null

function F3($x){ return ([decimal]$x).ToString('0.000') }
function P2($x){ return (([decimal]$x)*100).ToString('0.00')+'%' }

foreach($x in $Results){
    $o=$x.Outcome
    Write-Output ("### {0} - {1}" -f $o.Id,$o.Name)
    Write-Output ''
    Write-Output '| T / end date | HAE patients | HAE net price | HAE rev. | Nex patients | Nex net price | Nex retained rev. | Collaboration rev. |'
    Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach($z in $x.Schedule.Rows){
        if($o.EventYear -gt 0 -and $z.T -gt $o.EventYear){continue}
        Write-Output ("| {0} / {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} |" -f $z.T,$z.End,([decimal]$z.HAEVol).ToString('0'),(F3 $z.HAEPrice),(F3 $z.HAERev),([decimal]$z.NexVol).ToString('0'),(F3 $z.NexPrice),(F3 $z.NexRev),(F3 $z.CollabRev))
    }
    Write-Output ''
    Write-Output '| T | Revenue | COGS | R&D | SG&A | SBC memo | EBIT | EBIT % | Interest | Tax | Net income | D&A | Capex | dWC | Other reinv. | Net borrowing | Owner cash |'
    Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($z in $x.Schedule.Rows){
        if($o.EventYear -gt 0 -and $z.T -gt $o.EventYear){continue}
        Write-Output ("| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15} | {16} |" -f $z.T,(F3 $z.Revenue),(F3 $z.COGS),(F3 $z.RD),(F3 $z.SGA),(F3 $z.SBC),(F3 $z.EBIT),(P2 $z.Margin),(F3 $z.Interest),(F3 $z.Tax),(F3 $z.NetIncome),(F3 $z.DA),(F3 $z.Capex),(F3 $z.WCInvestment),(F3 $z.OtherReinvestment),(F3 $z.NetBorrowing),(F3 $z.OwnerCash))
    }
    Write-Output ''
    Write-Output '| T | Operating cash | Net PPE | NWC | Other operating capital | Invested capital | Debt | Operating equity |'
    Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach($z in $x.Schedule.Rows){
        if($o.EventYear -gt 0 -and $z.T -gt $o.EventYear){continue}
        Write-Output ("| {0} | 200.000 | {1} | {2} | {3} | {4} | {5} | {6} |" -f $z.T,(F3 $z.PPE),(F3 $z.WC),(F3 $z.OtherCapital),(F3 $z.InvestedCapital),(F3 $z.Debt),(F3 $z.OperatingEquity))
    }
    Write-Output ''
}
