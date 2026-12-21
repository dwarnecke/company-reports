$ErrorActionPreference = 'Stop'

# USD millions, DraftKings FY21 and FY23 Forms 10-K statements of operations
# and cash flows, except for national commercial gaming totals (USD billions).
$companyHistory = @(
    @{ Year=2019; Revenue=323.410; EBIT=-146.545; Net=-142.734; DA=13.636; SBC=17.613; PPE=16.703; Software=14.816; License=10.752; CashAcquisition=0; CFO=-46.578; Receivables=-3.118; Prepaid=-6.436; Payables=27.946 }
    @{ Year=2020; Revenue=614.532; EBIT=-843.256; Net=-1231.835; DA=77.410; SBC=325.038; PPE=11.752; Software=27.489; License=6.830; CashAcquisition=178.645; CFO=-194.157; Receivables=-13.802; Prepaid=1.152; Payables=103.574 }
    @{ Year=2021; Revenue=1296.025; EBIT=-1561.617; Net=-1523.195; DA=121.138; SBC=683.293; PPE=15.925; Software=46.542; License=35.809; CashAcquisition=64.970; CFO=-419.508; Receivables=-1.787; Prepaid=-10.078; Payables=167.927 }
    @{ Year=2022; Revenue=2240.461; EBIT=-1511.756; Net=-1377.987; DA=169.252; SBC=578.799; PPE=32.402; Software=64.030; License=7.213; CashAcquisition=96.507; CFO=-625.519; Receivables=2.506; Prepaid=-26.217; Payables=95.269 }
)
$industry = @(
    # AGA 2016 State of the States chart and 2021 State of the States.
    @{ Peak=2007; Trough=2009; Recovery=2013; PeakSales=37.52; TroughSales=34.28 }
    @{ Peak=2019; Trough=2020; Recovery=2021; PeakSales=43.6; TroughSales=30.0 }
)
# Boyd 2009 10-K gross revenues / reportable segment Adjusted EBITDA;
# Boyd 2020 earnings release consolidated revenues / GAAP operating income.
$boyd = @(
    @{ Year=2007; Revenue=2222.019; Profit=628.712; Measure='Segment adjusted EBITDA' }
    @{ Year=2009; Revenue=1824.166; Profit=426.442; Measure='Segment adjusted EBITDA' }
    @{ Year=2019; Revenue=3326.119; Profit=472.568; Measure='GAAP operating income' }
    @{ Year=2020; Revenue=2178.490; Profit=14.263; Measure='GAAP operating income' }
)

$companyRows = foreach ($year in $companyHistory) {
    [pscustomobject][ordered]@{
        Year=$year.Year; Revenue=$year.Revenue; EBIT=$year.EBIT
        MarginPct=[math]::Round(100*$year.EBIT/$year.Revenue, 2)
        Net=$year.Net; DA=$year.DA; SBC=$year.SBC; PPE=$year.PPE
        CoreWC=-($year.Receivables + $year.Prepaid + $year.Payables)
        Software=$year.Software; Licenses=$year.License; Acquisitions=$year.CashAcquisition
        CFO=$year.CFO
    }
}
$companyRows | Format-Table -AutoSize | Out-String -Width 150
$covidYears = $companyRows | Where-Object { $_.Year -le 2021 }
"DraftKings 2019-2021 simple mean annual margin (%): $([math]::Round(($covidYears.MarginPct | Measure-Object -Average).Average,2))"
$industryRows = foreach ($cycle in $industry) {
    [pscustomobject][ordered]@{
        Peak=$cycle.Peak; Trough=$cycle.Trough; Recovery=$cycle.Recovery
        SalesDeclinePct=[math]::Round(100*($cycle.TroughSales/$cycle.PeakSales - 1),2)
        YearsFromTrough=$cycle.Recovery - $cycle.Trough
    }
}
$industryRows | Format-Table -AutoSize | Out-String -Width 130
$boydRows = foreach ($year in $boyd) {
    [pscustomobject][ordered]@{
        Year=$year.Year; Measure=$year.Measure
        MarginPct=[math]::Round(100*$year.Profit/$year.Revenue,2)
    }
}
$boydRows | Format-Table -AutoSize | Out-String -Width 130
