$ErrorActionPreference = 'Stop'

# Presentation-only bridge from the final Refute audit. No forecast driver,
# probability, value, or assumption is changed here.
. .\04-refute-recompute.ps1 | Out-Null

function N([decimal]$x, [int]$d = 3) {
    return $x.ToString("F$d", [Globalization.CultureInfo]::InvariantCulture)
}

foreach ($a in $Audit) {
    [decimal]$factor = 1
    [decimal]$explicitPV = 0
    $key = @{}
    foreach ($row in $a.Rows) {
        $factor *= (1 + $Hurdle)
        [decimal]$pv = $row.Receipt / $factor
        $explicitPV += $pv
        if ($row.P -in 1, 5, 10) { $key[$row.P] = $pv }
    }

    [decimal]$terminalPV = 0
    if ($a.O.Id -notin 'O5') {
        $terminalPV = ($a.CorrectedTerminalOCF / ($Hurdle - $a.O.TerminalGrowth)) / $factor
    }
    [decimal]$equityPV = $explicitPV + $terminalPV
    [decimal]$terminalRevenue = $a.Rows[9].Revenue * (1 + $a.O.TerminalGrowth)
    [decimal]$terminalReinvestmentRate = 0
    if ($a.TerminalNOPAT -ne 0) {
        $terminalReinvestmentRate = $a.RequiredNetInv / $a.TerminalNOPAT
    }

    Write-Output ("BRIDGE|{0}|explicitPV={1}|terminalPV={2}|equityPV={3}|perShare={4}" -f `
        $a.O.Id, (N $explicitPV), (N $terminalPV), (N $equityPV), (N $a.CorrectedPerShare 6))
    Write-Output ("KEYPV|{0}|P1={1}|P5={2}|P10={3}|terminalRevenue={4}|terminalOCF={5}|terminalReinvestmentRate={6}" -f `
        $a.O.Id, (N $key[1]), (N $key[5]), (N $key[10]), (N $terminalRevenue), `
        (N $a.CorrectedTerminalOCF), (N $terminalReinvestmentRate 6))
}

