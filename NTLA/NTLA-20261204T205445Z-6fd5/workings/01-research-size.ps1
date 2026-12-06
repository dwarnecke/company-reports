$ErrorActionPreference = 'Stop'

# Conditional size inputs, all judgments. Prices are USD millions realized per new paid start.
# Each product array lists P5 starts, P5 price, P10 starts, P10 price.
# Market and served patients use P10 annual patient-years, or partner programs in G.
$hae = @(1000, 0.95, 600, 0.85)
$cm = @(1600, 0.50, 4800, 0.425)
$pn = @(350, 0.55, 380, 0.46)
$paths = @(
    @{ID='A'; Probability=0.35; Products=@{HAE=$hae; CM=$cm; PN=$pn}; Market=110000; Served=18000}
    @{ID='B'; Probability=0.15; Products=@{HAE=$hae; PN=$pn}; Market=14000; Served=5000}
    @{ID='C'; Probability=0.25; Products=@{HAE=$hae}; Market=14000; Served=5000}
    @{ID='D'; Probability=0.10; Products=@{CM=@(1100,0.50,4200,0.425); PN=$pn}; Market=110000; Served=15000}
    @{ID='E'; Probability=0.02; Products=@{PN=@(260,0.55,330,0.46)}; Market=12000; Served=2100}
    @{ID='F'; Probability=0.03; Products=@{HAE=@(180,0.65,160,0.60)}; Market=14000; Served=1100}
    @{ID='G'; Probability=0.02; Products=@{}; P5Service=@(2,10,15); P10Service=@(3,12,24); Market=200; Served=3}
    @{ID='H'; Probability=0.05; Products=@{}; Market=0; Served=0}
    @{ID='I'; Probability=0.03; Products=@{HAE=@(300,0.75,800,0.80); CM=@(0,0.5,2000,0.38)}; Market=110000; Served=8000}
)

if (([decimal]1000 * [decimal]0.95) -ne [decimal]950) { throw 'Revenue check failed.' }
$probabilityTotal = [decimal]0
'| ID | Probability | P5 revenue ($m) | P10 revenue ($m) | P10 market | P10 served | P10 share |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($path in $paths) {
    $period5 = [decimal]0
    $period10 = [decimal]0
    foreach ($entry in $path.Products.Values) {
        $period5 += [decimal]$entry[0] * [decimal]$entry[1]
        $period10 += [decimal]$entry[2] * [decimal]$entry[3]
    }
    if ($path.ContainsKey('P5Service')) {
        $period5 += [decimal]$path.P5Service[0] * [decimal]$path.P5Service[1] + [decimal]$path.P5Service[2]
        $period10 += [decimal]$path.P10Service[0] * [decimal]$path.P10Service[1] + [decimal]$path.P10Service[2]
    }
    $share = 'n/a'
    if ($path.Market -gt 0) { $share = '{0:P1}' -f ([decimal]$path.Served / [decimal]$path.Market) }
    $probabilityTotal += [decimal]$path.Probability
    '| {0} | {1:F2} | {2:F1} | {3:F1} | {4} | {5} | {6} |' -f $path.ID, [decimal]$path.Probability, $period5, $period10, $path.Market, $path.Served, $share
}
if ($probabilityTotal -ne [decimal]1) { throw "Probabilities total $probabilityTotal." }
