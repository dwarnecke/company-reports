$ErrorActionPreference = 'Stop'
$audit = Join-Path $PSScriptRoot '03-refute-recompute.ps1'
$prior = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$names = [ordered]@{A='Embedded Workflows';B='Midmarket Platform';C='Ledger Unbundling';D='Tax Commoditization';E='Distribution Displacement';F='Mailchimp Retained';G='Financial Restructuring';H='Referral Bypass'}
$targets = @{A=@(33,47);B=@(40,65);C=@(25,30);D=@(30,41);E=@(22,23);F=@(34,48);H=@(31,43)}

# Re-enter numbers sourced from FY26 Item 8 and FY27 Q1 Item 1, USD billions.
$filingIncome = @(
    [decimal[]]('21.448','4.354','3.885'),
    [decimal[]]('5.884','.868','.534'),
    [decimal[]]('4.566','.695','.446')
)
$ttm = foreach($line in $filingIncome) { $line[0]+$line[1]-$line[2] }
$cashAndInvestments = [decimal]'4.042'+[decimal]'1.279'+[decimal]'.371'
$filedCorporateDebt = [decimal]'6.922'-[decimal]'.970'
$sharesQ = [decimal]'.263469358'+[decimal]'.001'
$historicalNOPAT = $filingIncome[1][0]*[decimal]'.76'
$ic25 = [decimal]'19.710' + [decimal]'4.959' - [decimal]'4.552' - [decimal]'.094' + [decimal]'.900'
$ic26 = [decimal]'18.992' + [decimal]'6.699' - [decimal]'7.200' - [decimal]'.248' + [decimal]'.900'
'Filed TTM revenue / EBIT / NI: {0:F3} / {1:F3} / {2:F3}. Cash + investments {3:F3}, corporate debt {4:F3}, diluted units bn {5:F9}. Comparable book ROIC {6:P2}.' -f $ttm[0],$ttm[1],$ttm[2],$cashAndInvestments,$filedCorporateDebt,$sharesQ,($historicalNOPAT/(($ic25+$ic26)/2))

$archive = & $prior -Output object
$models = @(0..6 | ForEach-Object { & $audit -Stage $_ -AsObject })
if ($models[0].Shares -ne $sharesQ) { throw 'Share bridge is inconsistent.' }
if ($models[0].R -ne ([decimal]'.0508'+[decimal]'.0462')) { throw 'Rate bridge is inconsistent.' }
for($i=0; $i -lt $archive.Results.Count; $i++) {
    $expected = $archive.Results[$i]; $actual = $models[0].Outcomes[$i]
    if($expected.Id -ne $actual.ID -or [math]::Abs([decimal]($expected.Value-$actual.Value)) -gt [decimal]'.0000001') { throw "Archive value mismatch $($expected.Id)" }
    for($j=0; $j -lt $expected.Rows.Count; $j++) {
        $old = $expected.Rows[$j]; $new = $actual.Rows[$j]
        foreach($pair in @(@('Sales','Revenue'),@('OCF','Owner'),@('EBIT','EBIT'),@('Assets','Assets'),@('Equity','Equity'),@('PV','PV'))) {
            if ([math]::Abs([decimal]($new.($pair[0])-$old.($pair[1]))) -gt [decimal]'.00000001') {
                throw "Archive annual mismatch $($expected.Id) $($j+1) $($pair[0])"
            }
        }
    }
}
$final = $models[6]
$low = & $audit -AsObject -DiscountShift ([decimal]'-.01')
$high = & $audit -AsObject -DiscountShift ([decimal]'.01')
$unlever = & $audit -AsObject -NoBorrow
$frozen = & $audit -AsObject -Freeze
$oldFrozen = & $prior -Output object -Freeze
$independentOldFrozen = & $audit -Stage 0 -AsObject -Freeze
for($i=0; $i -lt 8; $i++) {
    if ([math]::Abs([decimal]($oldFrozen.Results[$i].Value-$independentOldFrozen.Outcomes[$i].Value)) -gt [decimal]'.00000001') {
        throw 'P6 archive fade check failed.'
    }
}

'Stage results'
for($j=0; $j -lt $models.Count; $j++) {
    $model = $models[$j]
    '{0} | {1:F6} | from printed rows {2:F6} | L {3:P5} | xs {4:F6}' -f $model.Stage,$model.Exact,$model.Printed,$model.L,$model.Excess
    foreach($o in $model.Outcomes) {
        '{0} {1:F2} (pre-floor {2:F2})' -f $o.ID,$o.Value,$o.Raw
    }
}

$complete = @(
    '# Refute case schedules'
    ''
    'Each row is USD billions other than operating margin. Total operating assets equal total operating liabilities plus debt and equity. Unrounded values are checked in the script.'
    ''
)
for($i=0; $i -lt 8; $i++) {
    $o = $final.Outcomes[$i]
    '{0} {1:F2} | sens {2:F2} {3:F2} {4:F2} {5:F2}' -f $o.ID,$o.Value,$low.Outcomes[$i].Value,$high.Outcomes[$i].Value,$unlever.Outcomes[$i].Value,$frozen.Outcomes[$i].Value
    if ($o.ID -eq 'G') { continue }
    $p5=$o.Rows[4]; $p10=$o.Rows[9]
    if (([math]::Abs([decimal]($p5.Sales/$targets[$o.ID][0]-1)) -gt [decimal]'.25') -or ([math]::Abs([decimal]($p10.Sales/$targets[$o.ID][1]-1)) -gt [decimal]'.25')) {
        throw 'Revenue size material discrepancy.'
    }
    if ([math]::Abs([decimal]($o.TerminalInvestment-($final.G/$o.Return)*$o.TerminalNOPAT)) -gt [decimal]'.00000001') {
        throw 'Terminal investment check failed.'
    }
    ' P5 {0:F3} P10 {1:F3}, P6 margin {2:P2}, P10 margin {3:P2}, P10 growth {4:P2}; PV10 {5:F3} TV PV {6:F3}, terminal NOPAT {7:F3} NI {8:F3} net investment {9:F3} OCF {10:F3}' -f $p5.Sales,$p10.Sales,$o.Rows[5].Margin,$p10.Margin,$p10.Growth,$o.PV10,$o.TerminalPV,$o.TerminalNOPAT,$o.TerminalNI,$o.TerminalInvestment,$o.TerminalOCF
    $complete += ('## '+$o.ID+' '+$names[$o.ID])
    $complete += ''
    $complete += '| Yr | GBS | Consumer | Mailchimp | Revenue | EBIT | NI | DA | Capex | WC inv. | Other inv. | Borrowing | OCF | Assets | Op liabilities | Debt | Equity |'
    $complete += '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($p in $o.Rows) {
        $complete += ('| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} | {9:F3} | {10:F3} | {11:F3} | {12:F3} | {13:F3} | {14:F3} | {15:F3} | {16:F3} |' -f $p.P,$p.GBS,$p.Consumer,$p.Mail,$p.Sales,$p.EBIT,$p.NI,$p.DA,$p.Capex,$p.WCFlow,$p.Other,$p.Borrow,$p.OCF,$p.Assets,$p.Liabilities,$p.Debt,$p.Equity)
    }
    $complete += ''
}
$complete | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-02-corrected-schedules.md')
'Weighted sensitivities: {0:F2} {1:F2} {2:F2} {3:F2}' -f $low.Printed,$high.Printed,$unlever.Printed,$frozen.Printed

for($j=0; $j -lt 2; $j++) {
    $weightedSales = [decimal]0
    $weightedNI = [decimal]0
    foreach ($o in $final.Outcomes) {
        if ($o.ID -ne 'G') {
            $weightedSales += $o.Probability*$o.Rows[$j].Sales
            $weightedNI += $o.Probability*$o.Rows[$j].NI
        }
    }
    $a = $final.Outcomes[0].Rows[$j]
    'P{0} normalized weighted Sales {1:F6} NI {2:F6} EPS {3:F6}; A Sales {4:F6} NI {5:F6} EPS {6:F6}' -f ($j+1),$weightedSales,$weightedNI,($weightedNI/$sharesQ),$a.Sales,$a.NI,($a.NI/$sharesQ)
}

$objects = @(
    foreach($o in $final.Outcomes) {
        [ordered]@{name=$names[$o.ID];probability=$o.Probability;fair_value=[decimal]::Round($o.Value,2)}
    }
)
$json = ConvertTo-Json -InputObject $objects -Depth 3
$parsed = ConvertFrom-Json -InputObject $json
$recheck = [decimal]0
if ($parsed.Count -ne 8) { throw 'Bad outcome JSON length.' }
for($i=0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $parsed[$i].name -ne $names[$final.Outcomes[$i].ID]) { throw 'Bad outcome JSON payload.' }
    $recheck += [decimal]$parsed[$i].probability*[decimal]$parsed[$i].fair_value
}
if ($recheck -ne $final.Printed) { throw 'JSON-weighted value did not reconcile to printed outcomes.' }
$json
