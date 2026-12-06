$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Load the final reviewed schedules and print only report-level calculations.
$null = . (Join-Path $PSScriptRoot '06-review-recompute.ps1')

function ReportPow([decimal]$Base, [int]$Exponent) {
    $result = [decimal]1
    if ($Exponent -gt 0) {
        1..$Exponent | ForEach-Object { $result *= $Base }
    }
    return $result
}

if (([decimal]12.5 + [decimal]7.5) -ne [decimal]20 -or
    ([decimal]1 / [decimal]4) -ne [decimal]0.25) {
    throw 'Decimal arithmetic smoke test failed.'
}

$growthById = @{ O1=[decimal]'0.04'; O2=[decimal]'0.035'; O3=[decimal]'0.02'; O4=[decimal]'0'; O5=[decimal]'0.025'; O6=[decimal]'0' }
$terminalNopatById = @{ O1=[decimal]'131439'; O2=[decimal]'103027'; O3=[decimal]'96614'; O4=[decimal]'23481'; O5=[decimal]'70638'; O6=[decimal]'0' }
$terminalInvestmentById = @{ O1=[decimal]'56716'; O2=[decimal]'38899'; O3=[decimal]'31335'; O4=[decimal]'0'; O5=[decimal]'19050'; O6=[decimal]'0' }

Write-Output 'KEY-YEAR SCHEDULES (USD billions except margins)'
foreach ($item in $reviewSet) {
    Write-Output ("{0} {1}" -f $item.ID,$item.Name)
    foreach ($period in @(1,5,10)) {
        $row = $item.Rows[$period-1]
        $factor = ReportPow (([decimal]1)+$r) $period
        $pv = $row.OwnerCash / $factor
        $margin = if ($row.Revenue -eq 0) { [decimal]0 } else { $row.OwnerCash / $row.Revenue }
        Write-Output ("P{0}: revenue={1:N6}; ownerCash={2:N6}; margin={3:P6}; pv={4:N6}" -f $period,($row.Revenue/1000),($row.OwnerCash/1000),$margin,($pv/1000))
    }
    if ($item.ID -eq 'O6') {
        Write-Output 'Terminal: revenue=0; ownerCash=0; margin=n.m.; pv=0'
    } else {
        $terminalRevenue = $item.Rows[9].Revenue * (([decimal]1)+$growthById[$item.ID])
        $terminalMargin = $item.TerminalOwnerCash / $terminalRevenue
        Write-Output ("Terminal: revenue={0:N6}; ownerCash={1:N6}; margin={2:P6}; pv={3:N6}" -f ($terminalRevenue/1000),($item.TerminalOwnerCash/1000),$terminalMargin,($item.PVTerminal/1000))
        $reinvestmentRate = $terminalInvestmentById[$item.ID] / $terminalNopatById[$item.ID]
        $newCapitalReturn = if ($reinvestmentRate -eq 0) { [decimal]0 } else { $growthById[$item.ID] / $reinvestmentRate }
        Write-Output ("Terminal economics: reinvestment={0:P6}; newCapitalReturn={1:P6}" -f $reinvestmentRate,$newCapitalReturn)
    }
}

$core = $reviewSet | Where-Object ID -eq 'O2'
$coreTerminalValue = $core.TerminalOwnerCash / ($r-$growthById.O2)
$factor10 = ReportPow (([decimal]1)+$r) 10
Write-Output ("CORE EXAMPLE: ownerCash11={0:N9}; TV10={1:N9}; factor10={2:N15}; pvTerminal={3:N9}; equity={4:N9}; perShare={5:N9}" -f ($core.TerminalOwnerCash/1000),($coreTerminalValue/1000),$factor10,($core.PVTerminal/1000),($core.Equity/1000),$core.PerShare)
Write-Output ("QUOTE DIAGNOSTIC: quote-minus-weighted={0:N2}; quote-minus-upper={1:N2}" -f ([decimal]'646.39'-$weightedExact),([decimal]'646.39'-($reviewSet | Where-Object ID -eq 'O1').PerShare))
