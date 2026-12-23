$ErrorActionPreference = 'Stop'

# Pegasystems FY2011, FY2014, FY2017, FY2020, FY2022 and FY2025 10-Ks,
# FY2012 earnings release, and September 2026 10-Q. Amounts in USD millions.
$years = @(
    [pscustomobject]@{Year=2009; Sales=264.013; Ebit=41.819; Capex=6.043}
    [pscustomobject]@{Year=2010; Sales=336.599; Ebit=-2.580; Capex=5.748}
    [pscustomobject]@{Year=2011; Sales=416.675; Ebit=10.494; Capex=9.835}
    [pscustomobject]@{Year=2012; Sales=461.710; Ebit=31.426; Capex=23.610}
    [pscustomobject]@{Year=2013; Sales=508.954; Ebit=58.097; Capex=5.598}
    [pscustomobject]@{Year=2014; Sales=590.004; Ebit=51.539; Capex=11.463}
    [pscustomobject]@{Year=2015; Sales=682.695; Ebit=64.661; Capex=11.020}
    [pscustomobject]@{Year=2016; Sales=750.266; Ebit=37.759; Capex=19.088}
    [pscustomobject]@{Year=2017; Sales=840.582; Ebit=38.660; Capex=13.741}
    [pscustomobject]@{Year=2018; Sales=891.581; Ebit=-17.032; Capex=11.893}
    [pscustomobject]@{Year=2019; Sales=911.383; Ebit=-134.878; Capex=10.608}
    [pscustomobject]@{Year=2020; Sales=1017.517; Ebit=-143.527; Capex=25.369}
    [pscustomobject]@{Year=2021; Sales=1211.653; Ebit=-94.732; Capex=10.456}
    [pscustomobject]@{Year=2022; Sales=1317.845; Ebit=-109.405; Capex=35.379}
    [pscustomobject]@{Year=2023; Sales=1432.616; Ebit=80.954; Capex=16.781}
    [pscustomobject]@{Year=2024; Sales=1497.180; Ebit=123.882; Capex=7.712}
    [pscustomobject]@{Year=2025; Sales=1745.812; Ebit=263.100; Capex=14.504}
)
$before = @{Sales=1241.495; Ebit=158.737; Litigation=0; Restructuring=-0.038; Capex=8.485}
$after = @{Sales=1244.048; Ebit=68.646; Litigation=16; Restructuring=4.557; Capex=14.474}
$industryAnnual = @{Y2008=144.248;Y2009=142.237;Y2010=150.459;Y2013=188.791;Y2014=209.092;Y2015=222.852;Y2019=318.622;Y2022=453.549}
$industryLatestQ3 = @(164.698,197.971)

$records = @(
    '| Fiscal year | Revenue ($m) | Operating income ($m) | Operating margin | Cash capex ($m) |'
    '|---|---:|---:|---:|---:|'
)
foreach ($year in $years | Where-Object Year -lt 2023) {
    $capexCell = if ($null -eq $year.Capex) { 'ND' } else { '{0:N3}' -f $year.Capex }
    $records += ('| {0} | {1:N3} | {2:N3} | {3:P2} | {4} |' -f $year.Year,$year.Sales,$year.Ebit,($year.Ebit/$year.Sales),$capexCell)
}
$records | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-cycle-history.md') -Encoding UTF8
$records

$periods = @(
    @{Start=2009; End=2013}
    @{Start=2013; End=2015}
    @{Start=2015; End=2025}
    @{Start=2021; End=2023}
)
foreach ($period in $periods) {
    $members = $years | Where-Object { $_.Year -ge $period.Start -and $_.Year -le $period.End }
    $marginMean = ($members | ForEach-Object { $_.Ebit / $_.Sales } | Measure-Object -Average).Average
    'Mean fiscal-year margins {0}-{1}: {2:P2}' -f $period.Start,$period.End,$marginMean
}
$oldMargin = $before.Ebit / $before.Sales
$newMargin = $after.Ebit / $after.Sales
$adjOldMargin = ($before.Ebit + $before.Litigation + $before.Restructuring) / $before.Sales
$adjNewMargin = ($after.Ebit + $after.Litigation + $after.Restructuring) / $after.Sales
'9M margin contraction, reported: {0:N2} pp; excluding separately stated settlements and restructuring: {1:N2} pp' -f (($oldMargin-$newMargin)*100),(($adjOldMargin-$adjNewMargin)*100)
'Comparable 9M margins, adjusted: {0:P2}, {1:P2}; mean reported: {2:P2}' -f $adjOldMargin,$adjNewMargin,(($oldMargin+$newMargin)/2)
'Industry quarterly revenue growth Q3 2026: {0:P1}' -f ($industryLatestQ3[1]/$industryLatestQ3[0]-1)
'Industry revenue 2008 to 2009: {0:P1}' -f ($industryAnnual.Y2009/$industryAnnual.Y2008-1)
'Industry revenue 2015 to 2019: {0:P1}' -f ($industryAnnual.Y2019/$industryAnnual.Y2015-1)
