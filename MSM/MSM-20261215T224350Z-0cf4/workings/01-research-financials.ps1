$ErrorActionPreference = 'Stop'

# USD millions. MSC consolidated income and cash flow statements, FY2009,
# FY2012, FY2016, FY2017, FY2020, FY2022, FY2025 and FY2026 annual filings.
# Trade working-capital source lines are signed as in the cash flow statement.
$financialInputs = @'
Year,Revenue,OperatingIncome,NetIncome,DA,CloudAmort,SBC,Capex,Acquisitions,CloudCapex,AR,Inventory,Prepaid,APAccrued,NetRPADraw,CFO
2008,1779.841,319.528,196.243,27.349,,10.379,20.839,0,,-15.638,16.991,1.485,-25.155,0,218.555
2009,1489.518,204.718,125.122,26.950,,10.904,22.740,0,,45.877,72.868,1.932,-5.322,0,285.448
2010,1692.041,241.819,150.373,26.049,,13.525,30.304,0,,-57.884,-39.748,-3.359,55.183,0,149.857
2011,2021.792,349.765,218.786,29.159,,14.768,25.479,28.948,,-38.304,-46.895,-1.782,21.448,0,209.962
2012,2355.918,412.216,259.031,34.723,,15.262,47.691,33.451,,-30.213,-45.306,-6.598,3.551,0,234.284
2014,2787.122,383.184,236.067,64.946,,16.688,70.617,-1.434,,-41.460,-30.342,-6.319,17.630,0,272.406
2015,2910.379,379.529,231.308,69.729,,14.195,51.405,0,,-29.347,-59.008,1.268,3.803,0,249.791
2016,2863.505,375.960,231.216,71.930,,13.985,87.930,0,,2.595,61.047,-6.303,5.271,0,401.103
2017,2887.744,379.000,231.431,62.980,,13.925,46.548,42.345,,-72.230,-15.871,-7.428,12.184,0,246.841
2018,3203.878,420.553,329.223,63.154,,14.934,44.919,87.000,,-49.827,-33.235,-4.865,31.340,0,339.658
2019,3363.817,399.996,288.797,65.377,,16.283,51.773,11.625,,-26.948,-32.528,-8.316,2.349,0,328.426
2020,3192.399,350.740,251.758,69.079,,16.932,46.991,2.286,,36.772,16.462,-11.540,-5.574,0,396.739
2021,3243.224,301.769,217.937,68.846,,17.721,53.746,22.000,,-73.041,-107.037,-10.141,84.407,0,224.462
2022,3691.893,468.713,340.482,70.376,,19.264,61.373,57.865,,-123.571,-81.494,-7.429,20.293,0,246.183
2023,4009.282,483.733,343.107,75.129,1.192,18.639,92.493,20.182,2.748,247.653,-4.860,-6.605,10.021,300,699.582
2024,3820.951,390.387,255.957,80.886,1.988,18.848,99.406,23.990,20.282,18.846,85.098,2.027,-54.065,0,410.696
2025,3769.521,301.563,197.836,90.627,1.790,12.551,92.840,0.790,4.688,-17.742,1.719,0.482,43.319,0,333.717
2026,4009.703,320.566,219.910,101.395,1.399,19.017,81.344,0.240,5.107,-37.982,-46.679,-8.844,1.055,50,306.500
'@ | ConvertFrom-Csv

# Conventional present value check, using repeated multiplication.
[decimal]$factor = 1
foreach ($year in 1..2) { $factor *= [decimal]1.10 }
if ([decimal]::Round(([decimal]100 / $factor), 4) -ne [decimal]82.6446) {
    throw 'Present-value check failed.'
}
'Check: $100 discounted two periods at 10% equals $82.6446.'

foreach ($row in $financialInputs) {
    [decimal]$tradeCashFlow = [decimal]$row.AR + [decimal]$row.Inventory + [decimal]$row.Prepaid + [decimal]$row.APAccrued
    [decimal]$reportedInvestment = -$tradeCashFlow
    [decimal]$economicInvestment = $reportedInvestment + [decimal]$row.NetRPADraw
    [decimal]$operatingMargin = [decimal]$row.OperatingIncome / [decimal]$row.Revenue
    [decimal]$cfoAfterCloudReinvestment = [decimal]$row.CFO - [decimal]$row.NetRPADraw - [decimal]$row.Capex
    '{0}: trade WC investment {1:F3}, pre-financing {2:F3}; EBIT margin {3:P2}; CFO less capex and net RPA draw {4:F3}' -f $row.Year, $reportedInvestment, $economicInvestment, $operatingMargin, $cfoAfterCloudReinvestment
}
