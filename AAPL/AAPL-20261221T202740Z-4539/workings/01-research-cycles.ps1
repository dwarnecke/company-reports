$ErrorActionPreference = 'Stop'

# Apple FY2017, FY2019, FY2021, FY2023 and FY2026 10-Ks.
# Revenues, operating income, net income, cash flow from operations, D&A,
# cash PP&E spending and SBC in USD millions.
$history = @'
Year,Revenue,EBIT,NI,CFO,DA,Capex,SBC
2015,233715,71230,53394,81266,11257,11247,3586
2016,215639,60024,45687,65824,10505,12734,4210
2017,229234,61344,48351,63598,10157,12451,4840
2018,265595,70898,59531,77434,10903,13313,5340
2019,260174,63930,55256,69391,12547,10495,6068
2020,274515,66288,57411,80674,11056,7309,6829
2021,365817,108949,94680,104038,11284,11085,7906
2022,394328,119437,99803,122151,11104,10708,9038
2023,383285,114301,96995,110543,11519,10959,10833
2024,391035,123216,93736,118254,11445,9447,11688
2025,416161,133050,112010,111482,11698,12715,12863
2026,478834,158063,132175,145097,13423,9041,13789
'@ | ConvertFrom-Csv
$cycles = @(@(2015,2016,2018,2021,2018), @(2018,2019,2020,2021,2021), @(2022,2023,2025,2024,2025))
# Counterpoint annual changes for 2018 and 2019. Its 2022 revenue and shipments
# changes precede TrendForce's separate 2023 production series.
$firstIndustry = @(-0.04,-0.01)
$newPhoneForecast = @(1270,1090,953,982)
$oldPCDecline = @(0.139,0.112)
$samsungMobile = @(@(100.68,10.17),@(107.27,9.27),@(120.81,11.38),@(112.41,13.01))
$oldPhoneUnits = @(231218,211884)
$oldPhoneSales = @(155041,136700)

foreach ($row in $history) {
    $row | Add-Member -NotePropertyName EBITMargin -NotePropertyValue ([double]$row.EBIT / [double]$row.Revenue)
}
foreach ($cycle in $cycles) {
    $peak = $history | Where-Object Year -eq $cycle[0]
    $trough = $history | Where-Object Year -eq $cycle[1]
    $averageEnd = $cycle[4]
    $average = ($history | Where-Object { [int]$_.Year -ge $cycle[0] -and [int]$_.Year -le $averageEnd } | Measure-Object EBITMargin -Average).Average
    "{0} to {1}: revenue {2:P2}, EBIT margin {3:P2} to {4:P2}, change {5:F2}pp, arithmetic average through FY{6} {7:P2}, trough-to-sales/EBIT recovery {8}/{9} years" -f $peak.Year, $trough.Year, ([double]$trough.Revenue/[double]$peak.Revenue-1), $peak.EBITMargin, $trough.EBITMargin, (100*($trough.EBITMargin-$peak.EBITMargin)), $averageEnd, $average, ($cycle[2]-$cycle[1]), ($cycle[3]-$cycle[1])
}
"Samsung phone/network proxy margins: $(($samsungMobile | ForEach-Object { '{0:P2}' -f ($_[1]/$_[0]) }) -join ', ')"
"2017-19 industry volume drawdown: {0:P2}" -f ((1+$firstIndustry[0])*(1+$firstIndustry[1])-1)
"Current cycle phone 2025-27 and PC peak-to-trough volume change: {0:P2}; {1:P2}" -f ($newPhoneForecast[2]/$newPhoneForecast[0]-1), ((1-$oldPCDecline[0])*(1-$oldPCDecline[1])-1)
"FY15-16 Apple iPhone unit change and revenue per filed unit: {0:P2}; USD {1:N0}, {2:N0}" -f ($oldPhoneUnits[1]/$oldPhoneUnits[0]-1), (1000*$oldPhoneSales[0]/$oldPhoneUnits[0]), (1000*$oldPhoneSales[1]/$oldPhoneUnits[1])
$history | ConvertTo-Csv -NoTypeInformation
