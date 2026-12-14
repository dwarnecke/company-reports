$ErrorActionPreference = 'Stop'
$history = @(
    @{Year=2008; Sales=2191.465d; EBIT=380.461d; Receivables=-3.690d; Inventory=-32.824d; Prepaids=-1.220d; Payables=5.430d; Accruals=5.748d},
    @{Year=2009; Sales=2159.378d; EBIT=381.243d; Receivables=-16.942d; Inventory=27.710d; Prepaids=6.996d; Payables=-4.947d; Accruals=-1.708d},
    @{Year=2010; Sales=2221.014d; EBIT=380.273d; Receivables=5.115d; Inventory=-9.309d; Prepaids=-3.705d; Payables=2.165d; Accruals=9.004d},
    @{Year=2019; Sales=4029d; EBIT=361d; Receivables=-91d; Inventory=14d; Prepaids=13d; Payables=26d; Accruals=45d},
    @{Year=2020; Sales=3339d; EBIT=-3d; Receivables=131d; Inventory=123d; Prepaids=39d; Payables=-28d; Accruals=-10d},
    @{Year=2021; Sales=4231d; EBIT=608d; Receivables=-117d; Inventory=-64d; Prepaids=-32d; Payables=-49d; Accruals=100d},
    @{Year=2022; Sales=3922d; EBIT=-937d; Receivables=85d; Inventory=-141d; Prepaids=-33d; Payables=30d; Accruals=-6d}
)
$industry = @(
    @{Name='BEA 2008–2009 nominal'; Start=101.753d; End=102.047d},
    @{Name='BEA 2008–2009 price'; Start=79.745d; End=82.120d},
    @{Name='BEA 2008–2009 quantity'; Start=98.672d; End=96.095d},
    @{Name='BEA 2007–2013 quantity'; Start=98.892d; End=92.033d},
    @{Name='BEA 2019–2020 nominal'; Start=142.068d; End=118.861d},
    @{Name='BEA 2019–2020 price'; Start=104.986d; End=108.089d},
    @{Name='BEA 2019–2020 quantity'; Start=104.644d; End=85.037d},
    @{Name='CMS/ADA 2019–2020 real industry spending'; Start=152d; End=146d},
    @{Name='Legacy Dentsply 2008–2009 revenue'; Start=2191.465d; End=2159.378d},
    @{Name='Legacy Sirona 2008–2009 revenue'; Start=757.111d; End=713.294d},
    @{Name='XRAY 2019–2020 revenue'; Start=4029d; End=3339d},
    @{Name='XRAY 2019–2020 capex'; Start=123d; End=87d},
    @{Name='BEA 2024–2025 quantity'; Start=113.321d; End=117.628d}
)

function Get-Change([decimal]$start, [decimal]$end) {
    return $end / $start - 1
}
if ((Get-Change 100 90) -ne -0.10d) {
    throw 'Known percentage-change calculation failed.'
}
$margins = @{}
foreach ($year in $history) {
    $margins[$year.Year] = $year.EBIT / $year.Sales
    $workingCapital = -($year.Receivables + $year.Inventory + $year.Prepaids + $year.Payables + $year.Accruals)
    '{0}: margin {1:P2}; working-capital investment {2:N3}' -f $year.Year, $margins[$year.Year], $workingCapital
}
'2008–2010 unweighted margin: {0:P2}' -f (($margins[2008] + $margins[2009] + $margins[2010]) / 3)
'2019–2021 unweighted margin: {0:P2}' -f (($margins[2019] + $margins[2020] + $margins[2021]) / 3)
'2019–2022 unweighted margin: {0:P2}' -f (($margins[2019] + $margins[2020] + $margins[2021] + $margins[2022]) / 4)
'Legacy Sirona margin 2008/09: {0:P2} / {1:P2}' -f (63.761d / 757.111d),(85.086d / 713.294d)
foreach ($series in $industry) {
    '{0}: {1:P2}' -f $series.Name, (Get-Change $series.Start $series.End)
}
