$ErrorActionPreference='Stop'
# NVIDIA FY26 10-K and October FY27 8-K Exhibit 99.3; USD B.
$historical = @{
    AnnualSales=[decimal]215.938; NineMonthOldSales=[decimal]147.811; NineMonthNewSales=[decimal]293.681
    AnnualEBIT=[decimal]130.387; NineMonthOldEBIT=[decimal]86.088; NineMonthNewEBIT=[decimal]194.791
    AnnualNI=[decimal]120.067; NineMonthOldNI=[decimal]77.107; NineMonthNewNI=[decimal]183.297
    AnnualSBC=[decimal]6.386; NineMonthOldSBC=[decimal]4.753; NineMonthNewSBC=[decimal]6.042
    AnnualDA=[decimal]2.843; NineMonthOldDA=[decimal]2.031; NineMonthNewDA=[decimal]3.378
    AnnualCapex=[decimal]6.042; NineMonthOldCapex=[decimal]4.758; NineMonthNewCapex=[decimal]8.856
    AnnualGains=[decimal]8.918; NineMonthOldGains=[decimal]3.426; NineMonthNewGains=[decimal]25.474
}
foreach($item in @('Sales','EBIT','NI','SBC','DA','Capex','Gains')){
    $ttm=$historical['Annual'+$item]-$historical['NineMonthOld'+$item]+$historical['NineMonthNew'+$item]
    "$item TTM $ttm"
}
$quarterSales=[decimal]115.844; $q4Guide=[decimal]130
"October quarter annualized at four quarters $($quarterSales*4); Q4 daily guidance annualized $($q4Guide*365/98)."
# Cisco FY26 Form 10-K Item 8, USD B. Marketable cash and investments excluded.
$ciscoBook25=[decimal]46.843+[decimal]5.232+[decimal]22.861-[decimal]8.346-[decimal]7.764
$ciscoBook26=[decimal]50.285+[decimal]10.161+[decimal]19.372-[decimal]7.218-[decimal]8.700
$ciscoNOPAT=[decimal]15.368*(1-[decimal]2.742/[decimal]16.009)
"Cisco FY26 book ROIC $([math]::Round([decimal]200*$ciscoNOPAT/($ciscoBook25+$ciscoBook26),4))%."
