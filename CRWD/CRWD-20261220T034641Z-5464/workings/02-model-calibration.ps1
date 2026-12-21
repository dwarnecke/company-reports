$ErrorActionPreference = 'Stop'
# USD billions. October 2026 is reconciled directly in the DCF.
# Annual stockholders' equity includes minority holders. Debt at carrying amount for historical ROIC.
# FY24 held short-term investments that had matured by FY25.
$crHistory = @(
    @{ Year='FY24'; Equity=2.337089; Debt=.742494; Cash=3.375069; ST=.099591; Restricted=.002528; Investments=.056244; Min=.30; EBIT=-.019141 },
    @{ Year='FY25'; Equity=3.318917; Debt=.743983; Cash=4.323295; ST=0; Restricted=.001371; Investments=.072544; Min=.40; EBIT=-.116400 },
    @{ Year='FY26'; Equity=4.472605; Debt=.745471; Cash=5.230125; ST=0; Restricted=.084492; Investments=.076832; Min=.50; EBIT=-.293292 }
)
$crTaxRate = .24
# Check Point FY25 20-F, cash deliberately retained in gross capital.
$checkPointEquity = @(2.7894,2.8821)
$checkPointFaceDebt = @(0,2.000)
$checkPointEBIT = .8311
$last = $null
foreach ($fiscal in $crHistory) {
    $capital = $fiscal.Equity + $fiscal.Debt - $fiscal.Cash - $fiscal.ST - $fiscal.Restricted -
        $fiscal.Investments + $fiscal.Min
    $roic = $null
    if ($null -ne $last -and ($last+$capital) -gt 0) { $roic = $fiscal.EBIT*(1-$crTaxRate)/(($last+$capital)/2) }
    $last = $capital
    [pscustomobject]@{ Fiscal=$fiscal.Year; Capital=$capital; ROIC=$roic }
}
$peerCapital = ($checkPointEquity[0]+$checkPointEquity[1]+$checkPointFaceDebt[0]+$checkPointFaceDebt[1])/2
'Check Point FY25 pretax operating return on gross capital {0:P3}; normalized after tax {1:P3}' -f
    ($checkPointEBIT/$peerCapital), ($checkPointEBIT*(1-$crTaxRate)/$peerCapital)
