$ErrorActionPreference='Stop'
$old=Get-Content -Raw -LiteralPath '03-refute-legacy.json' | ConvertFrom-Json
$final=Get-Content -Raw -LiteralPath '03-refute-Final.json' | ConvertFrom-Json
function One([decimal]$x) { return ('{0:0.0;-0.0;0}' -f $x) }
function Fields([object[]]$items) { return (($items | ForEach-Object { One $_ }) -join ' / ') }
$columns=@('Revenue','Title','EBIT','ParentInterest','RefiFee','Tax','NI','DA','Capex','WCDelta','Other','NewDebt','Owner','PV','Inventory','Restricted','Reserve','Trade','Fixed','Warehouse','Parent','Equity')
foreach($id in @('A','B','C','D')) {
    $rows=@($final.Rows | Where-Object ID -eq $id)
    $previous=@($old.Rows | Where-Object ID -eq $id)
    "### $id"
    ''
    '| P | Revenue / title | Operating EBIT | Parent cost / tax / NI | D&A / capex / WC change / other / borrowing | Owner CF / PV | Inventory / restricted cash / operating cash | Other WC / fixed assets | Property debt / parent debt / equity |'
    '|---:|---|---:|---|---|---|---|---|---|'
    for ($i=0;$i -lt 10;$i++) {
        $x=$rows[$i]
        $prior=$previous[$i]
        $changed=$false
        foreach($name in $columns) {
            if([Math]::Abs([decimal]$x.$name-[decimal]$prior.$name) -gt .00001d) { $changed=$true; break }
        }
        if(-not $changed) { continue }
        '| '+$x.Period+' | '+(Fields @($x.Revenue,$x.Title))+' | '+(One $x.EBIT)+' | '+(Fields @(([decimal]$x.ParentInterest+[decimal]$x.RefiFee),$x.Tax,$x.NI))+' | '+(Fields @($x.DA,$x.Capex,$x.WCDelta,$x.Other,$x.NewDebt))+' | '+(Fields @($x.Owner,$x.PV))+' | '+(Fields @($x.Inventory,$x.Restricted,$x.Reserve))+' | '+(Fields @($x.Trade,$x.Fixed))+' | '+(Fields @($x.Warehouse,$x.Parent,$x.Equity))+' |'
    }
    ''
}
'P10 detailed cost lines'
foreach($x in ($final.Rows | Where-Object Period -eq 10)) {
    $x.ID+' | '+(Fields @($x.Home,$x.Agency,$x.Title,$x.Mortgage,$x.PropertyCost,$x.Sell,$x.Hold,$x.Variable,$x.FeeCost,$x.FixedCost,$x.SBC,$x.DA,$x.PropertyInterest,$x.CycleAbsorption,$x.EBIT))
}
'Terminal print'
foreach($x in ($final.Results | Where-Object Id -ne 'E')) {
    $x.Id+' | '+(Fields @($x.TerminalRevenue,$x.TerminalEBIT,$x.TerminalNOPAT,$x.TerminalNI,$x.TerminalInvestment,$x.TerminalBorrow,$x.TerminalOwner,$x.TerminalValue))
}
'Effects'
$previous=[decimal]$old.Weighted
foreach($mode in @('Dates','Shares','Title','Credit','Cycle','PreCoupon','Final')) {
    $r=Get-Content -Raw -LiteralPath "03-refute-$mode.json" | ConvertFrom-Json
    $value=[decimal]$r.Weighted
    '{0} | {1:+0.000000;-0.000000;0.000000} | {2:0.000000} | {3:0.000000}' -f $mode,($value-$previous),$value,$r.Results[1].PerShare
    $previous=$value
}
