$ErrorActionPreference = 'Stop'

# Report presentation calculations. USD millions except per-share data.
function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function DF([decimal]$rate, [int]$period) {
    $factor = D '1'
    for ($i = 1; $i -le $period; $i++) { $factor *= ((D '1') + $rate) }
    $factor
}

if (((D '9') * (D '7')) -ne (D '63')) { throw 'Decimal arithmetic smoke test failed' }

$r = D '.0939'
$oldShares = D '5378'
$newShares = D '5440'

$outcomes = @(
    [pscustomobject]@{Name='Foundry platform'; P1OCF=(D '-8352'); P5OCF=(D '3813'); P10OCF=(D '12841'); TerminalOCF=(D '13201'); TerminalPV=(D '84205.58'); Down=(D '32.72'); Up=(D '24.07'); ZeroBorrow=(D '22.23')},
    [pscustomobject]@{Name='Product-led IDM'; P1OCF=(D '-6213'); P5OCF=(D '7782'); P10OCF=(D '7316'); TerminalOCF=(D '7460'); TerminalPV=(D '41145.84'); Down=(D '24.02'); Up=(D '19.83'); ZeroBorrow=(D '19.98')},
    [pscustomobject]@{Name='Strategic separation'; P1OCF=(D '-5602'); P5OCF=(D '7548'); P10OCF=(D '9865'); TerminalOCF=(D '10099'); TerminalPV=(D '59743.15'); Down=(D '29.64'); Up=(D '23.50'); ZeroBorrow=(D '23.10')},
    [pscustomobject]@{Name='Integrated erosion'; P1OCF=(D '-6402'); P5OCF=(D '-3498'); P10OCF=(D '-594'); TerminalOCF=(D '-594'); TerminalPV=(D '-2580.07'); Down=(D '4.71'); Up=(D '5.17'); ZeroBorrow=(D '4.87')},
    [pscustomobject]@{Name='Financial restructuring'; P1OCF=(D '-9486'); P5OCF=(D '0'); P10OCF=(D '0'); TerminalOCF=(D '0'); TerminalPV=(D '0'); Down=(D '4.99'); Up=(D '5.16'); ZeroBorrow=(D '4.62')}
)

Write-Output 'KEY-YEAR PRESENT VALUES'
Write-Output 'Outcome | P1 PV | P5 PV | P10 PV | Terminal PV'
foreach ($o in $outcomes) {
    $p1 = $o.P1OCF / (DF $r 1)
    $p5 = $o.P5OCF / (DF $r 5)
    $p10 = $o.P10OCF / (DF $r 10)
    Write-Output ('{0} | {1:N2} | {2:N2} | {3:N2} | {4:N2}' -f $o.Name,$p1,$p5,$p10,$o.TerminalPV)
}

Write-Output 'SHARE-CORRECTED RATE SENSITIVITIES'
Write-Output 'Outcome | r-100bp | r+100bp | Zero borrowing'
foreach ($o in $outcomes) {
    $down = $o.Down * $oldShares / $newShares
    $up = $o.Up * $oldShares / $newShares
    Write-Output ('{0} | {1:N4} | {2:N4} | {3:N4}' -f $o.Name,$down,$up,$o.ZeroBorrow)
}

Write-Output 'TERMINAL OWNER-CASH MARGINS'
$terminalInputs = @(
    [pscustomobject]@{Name='Foundry platform'; Revenue=(D '134495'); OCF=(D '13201')},
    [pscustomobject]@{Name='Product-led IDM'; Revenue=(D '84822'); OCF=(D '7460')},
    [pscustomobject]@{Name='Strategic separation'; Revenue=(D '87929'); OCF=(D '10099')},
    [pscustomobject]@{Name='Integrated erosion'; Revenue=(D '47832'); OCF=(D '-594')}
)
foreach ($x in $terminalInputs) {
    Write-Output ('{0} | {1:N4}%' -f $x.Name,(($x.OCF / $x.Revenue) * (D '100')))
}
