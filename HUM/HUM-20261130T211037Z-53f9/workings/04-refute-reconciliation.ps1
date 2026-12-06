$ErrorActionPreference = 'Stop'

# Whole-dollar tolerance in USD millions. The two models compute independently in decimal.
$threshold = [decimal]'0.000001'
$model = (& (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Output Json | ConvertFrom-Json)
$audit = (& (Join-Path $PSScriptRoot '04-refute-dcf.ps1') -Json | ConvertFrom-Json)
$checkPairs = [ordered]@{
    Revenue='Sales'; EBIT='EBIT'; Interest='Interest'; JV='JV'; NI='NI'; DA='DA'; Capex='Capex'
    WCInvest='WCInvest'; OtherInvest='Other'; NetInvest='Investment'; NetBorrow='NetBorrow'; OCF='OwnerCash'
    WC='ClosingWC'; Debt='CloseDebt'; Discount='Factor'
}
$terminalPairs = [ordered]@{
    P11NOPAT='TerminalNOPAT'; P11NI='TerminalNI'; P11Invest='TerminalInvest'; P11Borrow='TerminalBorrow'
    P11OCF='TerminalCash'; TV='TV'; PVOwner='PVExplicit'; PVTerminal='PVTerminal'; Unfloored='Raw'; Value='Value'
}

foreach ($original in $model.Outcomes) {
    $id = $original.ID
    $independent = $audit.Original.$id
    $maxGap = [decimal]0
    if ($id -eq 'E') {
        $maxGap = [math]::Abs(([decimal]$original.Unfloored - [decimal]$independent.Raw))
    } else {
        for ($i = 0; $i -lt 10; $i++) {
            foreach ($pair in $checkPairs.GetEnumerator()) {
                $first = [decimal]$original.Rows[$i].($pair.Key)
                $second = [decimal]$independent.Rows[$i].($pair.Value)
                $maxGap = [math]::Max($maxGap, [math]::Abs(($first-$second)))
            }
        }
        foreach ($pair in $terminalPairs.GetEnumerator()) {
            $maxGap = [math]::Max($maxGap, [math]::Abs(([decimal]$original.($pair.Key) - [decimal]$independent.($pair.Value))))
        }
        $originalHold = ($model.Sensitivities | Where-Object ID -eq $id).Hold
        $maxGap = [math]::Max($maxGap, [math]::Abs(([decimal]$originalHold - [decimal]$audit.OriginalHold.$id)))
    }
    if ($maxGap -gt $threshold) { throw "Unexplained reconciliation difference in $id of $maxGap." }
    [pscustomobject]@{ Outcome=$id; LargestDifference=$maxGap }
}
