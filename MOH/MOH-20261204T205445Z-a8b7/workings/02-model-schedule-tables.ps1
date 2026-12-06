$ErrorActionPreference = 'Stop'

# Format the decimal CSV output from 02-model-dcf.ps1 -WriteSchedules.
$valuationFile = Join-Path $PSScriptRoot '02-model-valuations.csv'
$valuations = Import-Csv -LiteralPath $valuationFile
$tableFile = Join-Path $PSScriptRoot '02-model-schedules.md'
$invariant = [System.Globalization.CultureInfo]::InvariantCulture

function D ($Value) {
    return [decimal]::Parse([string]$Value, [System.Globalization.NumberStyles]::Float, $invariant)
}
function B ($Value) { return ((D $Value) / 1000).ToString('0.00', $invariant) }
function P ($Value) { return ((D $Value) * 100).ToString('0.00', $invariant) }
function Format-Segment ($Lives, $Price, $MedicalRatio) {
    return '{0:0.000}×{1:0} / {2}%' -f (D $Lives), (D $Price), (P $MedicalRatio)
}

$lines = foreach ($id in 'A','B','C','D') {
    $csv = Join-Path $PSScriptRoot "02-model-schedule-$id.csv"
    $schedule = Import-Csv -LiteralPath $csv
    $scenario = $valuations | Where-Object ID -eq $id
    "### $id"
    ''
    '| P | Medicaid members × PMPY / MCR | Medicare members × PMPY / MCR | Marketplace members × PMPY / MCR | Rev. | Medical | Admin | EBIT / margin | Int. | Tax | NI |'
    '|---:|---|---|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $schedule) {
        '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} / {8}% | {9} | {10} | {11} |' -f (
            $row.Period, (Format-Segment $row.MedicaidLives $row.MedicaidPMPY $row.MedicaidMCR),
            (Format-Segment $row.MedicareLives $row.MedicarePMPY $row.MedicareMCR),
            (Format-Segment $row.MarketLives $row.MarketPMPY $row.MarketMCR),
            (B $row.Revenue), (B $row.Medical), (B $row.Admin), (B $row.EBIT), (P $row.Margin),
            (B $row.Interest), (B $row.Tax), (B $row.NI))
    }
    ''
    '| P | D&A | Capex | ΔWC | Other inv. | Net borrowing | Owner CF | PV | Portfolio | Other op. assets | Op. liab. | Debt | Equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $schedule) {
        $otherAssets = (D $row.Receivables) + (D $row.Prepaids) + (D $row.Property) +
            (D $row.Intangibles) + (D $row.DeferredTax) + (D $row.OtherAssets)
        $operatingLiabilities = (D $row.Claims) + (D $row.Govt) + (D $row.AP) +
            (D $row.DeferredRev) + (D $row.OtherOpLiab)
        '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} |' -f (
            $row.Period, (B $row.DA), (B $row.Capex), (B $row.WCInvestment), (B $row.OtherInvestment),
            (B $row.NetBorrowing), (B $row.OwnerCash), (B $row.PV), (B $row.Portfolio), (B $otherAssets),
            (B $operatingLiabilities), (B $row.Debt), (B $row.Equity))
    }
    ''
    '| P10 revenue growth | P5 gap | P10 gap | Terminal revenue | Terminal EBIT | Terminal NOPAT | Terminal interest | Terminal NI | Terminal investment | Terminal borrowing | Terminal owner CF | PV years 1–10 | PV terminal | Raw $/share |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    '| {0}% | {1}% | {2}% | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13:0.00} |' -f (
        (P $schedule[-1].Growth), (P $scenario.GapP5), (P $scenario.GapP10), (B $scenario.TerminalRevenue),
        (B $scenario.TerminalEBIT), (B $scenario.TerminalNOPAT), (B $scenario.TerminalInterest),
        (B $scenario.TerminalNI), (B $scenario.TerminalInvestment), (B $scenario.TerminalBorrowing),
        (B $scenario.TerminalCash), (B $scenario.ExplicitPV), (B $scenario.TerminalPV), (D $scenario.Raw))
    ''
}
$lines | Set-Content -LiteralPath $tableFile -Encoding UTF8
$lines

