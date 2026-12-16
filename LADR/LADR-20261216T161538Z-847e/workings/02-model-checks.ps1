$ErrorActionPreference = 'Stop'

# USD millions. Pretax proxy and corporate interest from income statements and segment notes.
$fy25 = @{ Pretax=63.230d; CorporateInterest=123.153d; Tax=3.493d; CapitalStart=3557.992d; CapitalEnd=3976.552d }
$ltm = @{ Pretax=36.626d; CorporateInterest=(123.153d + 110.289d - 90.032d); Tax=3.422d; CapitalStart=3727.352d; CapitalEnd=4450.022d }
$research = @{ A=@(440d,510d); B=@(530d,680d); C=@(300d,330d) }
$forecast = @{ A=@(456.255d,530.623d); B=@(523.322d,696.087d); C=@(302.078d,353.257d) }
$fairAndWeight = @(@(.1632d,.55d),@(1.3098d,.20d),@(0d,.20d),@((.23d / 1.0946d),.05d))

foreach ($pair in @(@('FY25',$fy25),@('LTM Sep26',$ltm))) {
    $item = $pair[1]
    $nopat = $item.Pretax + $item.CorporateInterest - $item.Tax
    $capital = ($item.CapitalStart + $item.CapitalEnd) / 2d
    Write-Output ('{0} normalized NOPAT {1:0.000}; average capital {2:0.000}; ROIC {3:P4}' -f $pair[0],$nopat,$capital,($nopat / $capital))
}
foreach ($id in 'A','B','C') {
    Write-Output ('{0} P5 forecast vs research {1:P2}; P10 {2:P2}' -f $id,($forecast[$id][0] / $research[$id][0] - 1d),($forecast[$id][1] / $research[$id][1] - 1d))
}
$roundedCheck = 0d
foreach ($pair in $fairAndWeight) { $roundedCheck += $pair[0] * $pair[1] }
Write-Output ('Weighted value from displayed four-decimal inputs {0:0.000000}' -f $roundedCheck)

. (Join-Path $PSScriptRoot '02-model-dcf.ps1') | Out-Null
foreach ($id in 'A','B','C') {
    $case = $valuation.Outcomes[$id]
    $revenue = 0d
    $pretax = 0d
    $cycleCapex = 0d
    foreach ($row in $case.Rows[1..9]) {
        $revenue += $row.Revenue
        $pretax += $row.Pretax
        $cycleCapex += $row.Capex
    }
    $last = $case.Rows[-1]
    Write-Output ('{0} P2-P10 margin {1:P2}, capex/revenue {2:P2}; P10 capex/revenue {3:P2}, D&A/revenue {4:P2}, WC/revenue {5:P2}, margin excluding ordinary sale gains {6:P2}' -f $id,($pretax / $revenue),($cycleCapex / $revenue),($last.Capex / $last.Revenue),($last.DAndA / $last.Revenue),($last.WC / $last.Revenue),(($last.Pretax - $last.PropertyGain) / $last.Revenue))
}
$resolution = $valuation.Outcomes.D
$breakEvenRecovery = $Defaults.DefaultLoanRecovery + ($resolution.Claims - $resolution.Assets) / ($opening.Loan + $opening.Conduit)
Write-Output ('Break-even liquidation loan recovery {0:P2}' -f $breakEvenRecovery)
