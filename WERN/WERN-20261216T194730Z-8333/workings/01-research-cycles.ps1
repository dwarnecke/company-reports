$ErrorActionPreference = 'Stop'
# Werner forms 10-K for FY2009, FY2016, FY2020 and FY2022, USD millions.
# For working capital, each row lists cash impacts of receivables, other current assets, payables and other current liabilities.
$series = @(
    @{Year=2008; Revenue=2165.599; EBIT=112.935; Net=67.580; DA=167.435; Capex=206.305; Proceeds=85.324; WC=@(27.560,-2.656,-2.968,5.868); SBC=1.455; MAndA=0},
    @{Year=2009; Revenue=1666.470; EBIT=96.691; Net=56.584; DA=155.315; Capex=177.846; Proceeds=79.000; WC=@(5.196,7.535,-0.445,-24.542); SBC=1.243; MAndA=0},
    @{Year=2015; Revenue=2093.529; EBIT=200.456; Net=123.714; DA=193.209; Capex=454.097; Proceeds=102.614; WC=@(15.704,9.455,7.256,-9.362); SBC=4.361; MAndA=0},
    @{Year=2016; Revenue=2008.991; EBIT=126.070; Net=79.129; DA=209.728; Capex=537.838; Proceeds=108.231; WC=@(-10.349,4.979,-5.272,18.291); SBC=2.381; MAndA=0},
    @{Year=2018; Revenue=2457.914; EBIT=224.215; Net=168.148; DA=230.151; Capex=519.872; Proceeds=170.900; WC=@(-33.753,-9.979,7.559,14.047); SBC=7.394; MAndA=0},
    @{Year=2019; Revenue=2463.701; EBIT=225.472; Net=166.944; DA=249.527; Capex=420.748; Proceeds=136.873; WC=@(15.081,0.975,-7.537,-12.095); SBC=8.077; MAndA=0},
    @{Year=2020; Revenue=2372.178; EBIT=227.438; Net=169.078; DA=263.286; Capex=413.065; Proceeds=146.824; WC=@(-18.258,-7.390,-2.483,37.216); SBC=8.903; MAndA=0},
    @{Year=2021; Revenue=2734.372; EBIT=309.146; Net=261.478; DA=267.700; Capex=370.850; Proceeds=177.801; WC=@(-101.007,-27.903,14.742,-24.118); SBC=10.807; MAndA=201.845},
    @{Year=2022; Revenue=3289.978; EBIT=323.076; Net=245.580; DA=279.923; Capex=507.252; Proceeds=189.673; WC=@(3.174,-18.333,-3.665,-6.679); SBC=12.486; MAndA=184.118}
)
# Industry price inputs. ATRI cash-cost benchmark and judgmental loaded-mile and cost allowances.
$costExFuel = [decimal]1.854
$emptyLow = [decimal]0.12
$emptyHigh = [decimal]0.18
$deferredLow = [decimal]0.30
$deferredHigh = [decimal]0.50
$requiredMargins = [decimal[]](0.03,0.08)
$industryPairs = [ordered]@{
    'ATA 2018 to 2020' = [decimal[]](796.7,732.3)
    'ATA 2022 to 2024' = [decimal[]](940.8,906.0)
    'Census truckload 2018 to 2019' = [decimal[]](122875463,121331166)
    'Census truckload 2022 to 2024' = [decimal[]](172717339,161329027)
    'Census broad 2008 to 2009' = [decimal[]](269618,219993)
    'Census broad 2015 to 2016' = [decimal[]](329406,328427)
    'PPI 2008 to 2009' = [decimal[]](124.0,109.7)
    'PPI 2014 to 2016' = [decimal[]](130.8,122.7)
    'PPI 2019 to 2020' = [decimal[]](141.0,128.2)
    'PPI 2022 to 2024' = [decimal[]](211.126,160.349)
}
if ([decimal]1.10 * [decimal]1.10 -ne [decimal]1.21) { throw 'Decimal check failed.' }
Write-Output '| FY | Revenue | EBIT | Net income | D&A | Gross capex | Disposals | WC investment | SBC | Acquisitions cash |'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($row in $series) {
    $investment = [decimal]0
    foreach ($item in $row.WC) { $investment -= [decimal]$item }
    Write-Output ('| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} | {9:F3} |' -f $row.Year,$row.Revenue,$row.EBIT,$row.Net,$row.DA,$row.Capex,$row.Proceeds,$investment,$row.SBC,$row.MAndA)
}
foreach ($key in $industryPairs.Keys) {
    $pair = $industryPairs[$key]
    Write-Output ('{0}: {1:P2}' -f $key,($pair[1]/$pair[0]-1))
}
$cashFloorLow = ($costExFuel-$deferredHigh)/(1-$emptyLow)
$cashFloorHigh = ($costExFuel-$deferredLow)/(1-$emptyHigh)
$reinvestLow = $costExFuel/((1-$emptyLow)*(1-$requiredMargins[0]))
$reinvestHigh = $costExFuel/((1-$emptyHigh)*(1-$requiredMargins[1]))
Write-Output ('Indicative cash threshold per loaded mile: {0:F2} to {1:F2}; reinvestment: {2:F2} to {3:F2}.' -f $cashFloorLow,$cashFloorHigh,$reinvestLow,$reinvestHigh)
