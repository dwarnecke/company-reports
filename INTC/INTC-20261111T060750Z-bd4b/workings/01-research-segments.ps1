$ErrorActionPreference = 'Stop'

# Intel segment and capital-allocation calculations. USD millions.
function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]::Round(($numerator / $denominator) * (D '100'), 2)
}

if (((D '12.5') * (D '8')) -ne (D '100')) { throw 'Decimal arithmetic smoke test failed' }

# Current management-view segments. Earlier years shown in the 2025 10-K were
# recast; 2021-2022 are not comparable because Intel reorganized repeatedly.
$segments = @(
    [pscustomobject]@{Period='FY2023'; Segment='CCG/CCPG'; Revenue=D '32305'; OperatingIncome=D '10128'},
    [pscustomobject]@{Period='FY2024'; Segment='CCG/CCPG'; Revenue=D '33346'; OperatingIncome=D '11594'},
    [pscustomobject]@{Period='FY2025'; Segment='CCG/CCPG'; Revenue=D '32228'; OperatingIncome=D '9317'},
    [pscustomobject]@{Period='9M2025'; Segment='CCPG'; Revenue=D '24035'; OperatingIncome=D '7108'},
    [pscustomobject]@{Period='9M2026'; Segment='CCPG'; Revenue=D '24701'; OperatingIncome=D '7144'},
    [pscustomobject]@{Period='FY2023'; Segment='DCAI'; Revenue=D '15980'; OperatingIncome=D '945'},
    [pscustomobject]@{Period='FY2024'; Segment='DCAI'; Revenue=D '16125'; OperatingIncome=D '1414'},
    [pscustomobject]@{Period='FY2025'; Segment='DCAI'; Revenue=D '16919'; OperatingIncome=D '3422'},
    [pscustomobject]@{Period='9M2025'; Segment='DCAI'; Revenue=D '12182'; OperatingIncome=D '2172'},
    [pscustomobject]@{Period='9M2026'; Segment='DCAI'; Revenue=D '18632'; OperatingIncome=D '7055'},
    [pscustomobject]@{Period='FY2023'; Segment='Foundry'; Revenue=D '18504'; OperatingIncome=D '-7083'},
    [pscustomobject]@{Period='FY2024'; Segment='Foundry'; Revenue=D '17317'; OperatingIncome=D '-13291'},
    [pscustomobject]@{Period='FY2025'; Segment='Foundry'; Revenue=D '17826'; OperatingIncome=D '-10318'},
    [pscustomobject]@{Period='9M2025'; Segment='Foundry'; Revenue=D '13319'; OperatingIncome=D '-7809'},
    [pscustomobject]@{Period='9M2026'; Segment='Foundry'; Revenue=D '17883'; OperatingIncome=D '-6379'}
)

Write-Output 'CURRENT-MANAGEMENT-VIEW SEGMENTS'
Write-Output 'Period | Segment | Revenue | Operating income | Operating margin %'
foreach ($s in $segments) {
    Write-Output ("{0} | {1} | {2} | {3} | {4}" -f $s.Period, $s.Segment, $s.Revenue, $s.OperatingIncome, (Pct $s.OperatingIncome $s.Revenue))
}

$rnd = [ordered]@{2021=D '15190'; 2022=D '17528'; 2023=D '16046'; 2024=D '16546'; 2025=D '13774'}
$dividends = [ordered]@{2021=D '5644'; 2022=D '5997'; 2023=D '3088'; 2024=D '1599'; 2025=D '0'}
$repurchases = [ordered]@{2021=D '2415'; 2022=D '0'; 2023=D '0'; 2024=D '0'; 2025=D '0'}
$rndTotal = D '0'; $dividendTotal = D '0'; $repurchaseTotal = D '0'
foreach ($v in $rnd.Values) { $rndTotal += $v }
foreach ($v in $dividends.Values) { $dividendTotal += $v }
foreach ($v in $repurchases.Values) { $repurchaseTotal += $v }

Write-Output ''
Write-Output 'FIVE-YEAR CAPITAL ALLOCATION (USD millions)'
Write-Output ("R&D {0}; dividends declared {1}; common-stock repurchases {2}" -f $rndTotal, $dividendTotal, $repurchaseTotal)
Write-Output 'R&D is an expense, not an owner-cash-flow add-back.'

# Peer scale checks from their latest annual filings; ratios are derived here.
$amdDataCenterRevenue = D '16635'; $amdDataCenterOI = D '3603'
$amdClientGamingRevenue = D '14550'; $amdClientGamingOI = D '2855'
Write-Output ''
Write-Output 'AMD 2025 PEER SCALE CHECK'
Write-Output ("Data Center revenue {0}, operating income {1}, margin {2}%" -f $amdDataCenterRevenue, $amdDataCenterOI, (Pct $amdDataCenterOI $amdDataCenterRevenue))
Write-Output ("Client and Gaming revenue {0}, operating income {1}, margin {2}%" -f $amdClientGamingRevenue, $amdClientGamingOI, (Pct $amdClientGamingOI $amdClientGamingRevenue))
