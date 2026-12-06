# USD thousands unless indicated. FY2023 20-F F-6/F-13 and FY2021 20-F
# Item 5.A and F-13. FY2020 and FY2019 income statement inputs rounded
# to the nearest US$0.1m in Item 5.A.
$years = @(
    @{Year=2022; Revenue=4792231; Gross=1662990; Opex=1971891; Net=-364634; DA=35581; PPE=20001; Intangible=94305; SBC=253203; AwardTermination=355573; Acquisitions=10346; EquityInvestments=2500; Working=@(-1102864,-1880347,-5213669,-1889278,-481824,-772415,6278088,2221037,11277,979277)}
    @{Year=2021; Revenue=1698023; Gross=732917; Opex=903081; Net=-165334; DA=17339; PPE=6025; Intangible=22473; SBC=157324; AwardTermination=0; Acquisitions=114486; EquityInvestments=11211; Working=@(-4666792,-924889,-2568423,-1522217,-64072,4001856,1602485,4848,417225)}
    @{Year=2020; Revenue=737100; Gross=326900; Opex=418900; Net=-171491; DA=7428; PPE=3084; Intangible=4902; SBC=35569; AwardTermination=0; Acquisitions=8284; EquityInvestments=0; Working=@(-2008861,-43841,-470227,-178686,93,78319,2871246,312607,3621,57841)}
    @{Year=2019; Revenue=612100; Gross=247900; Opex=377200; Net=-92531; DA=5073; PPE=2377; Intangible=2302; SBC=18511; AwardTermination=0; Acquisitions=0; EquityInvestments=0; Working=@(-1689547,-1414489,-63009,-91,-166173,2088793,1365476,10325,52366)}
)
$fy23OperatingMargin = [decimal]1539078 / [decimal]8028976
$fy25EndingEquity = [decimal]11321562
$fy26EndingEquity = [decimal]14344937
# BCB Banking Report 2017 table 1.2 and Banking Report 2021 sec. 5.
$industryLoanFlow = @([decimal]3493,[decimal]3203,[decimal]3308)
$industryHouseholdLoanFlow = @([decimal]1773,[decimal]1729,[decimal]1874)
$profit2021Vs2019 = [decimal]1.10
$profit2021Vs2020 = [decimal]1.49

'| Year | Revenue | Operating profit | Operating margin | Net income | D&A | PP&E | Cash intangible | SBC | Separate CSA termination | WC investment | Acquisitions | Cash equity investments |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
$margins = @{}
foreach ($year in $years) {
    $working = [decimal]0
    foreach ($change in $year.Working) { $working -= [decimal]$change }
    $operating = [decimal]$year.Gross - [decimal]$year.Opex
    $margins[$year.Year] = $operating / [decimal]$year.Revenue
    $scale = [decimal]1000
    '| {0} | {1:N2} | {2:N2} | {3:P2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} |' -f $year.Year,([decimal]$year.Revenue/$scale),($operating/$scale),$margins[$year.Year],([decimal]$year.Net/$scale),([decimal]$year.DA/$scale),([decimal]$year.PPE/$scale),([decimal]$year.Intangible/$scale),([decimal]$year.SBC/$scale),([decimal]$year.AwardTermination/$scale),($working/$scale),([decimal]$year.Acquisitions/$scale),([decimal]$year.EquityInvestments/$scale)
}
'2019–21 simple avg Nu operating margin = {0:P2}' -f (($margins[2019]+$margins[2020]+$margins[2021])/[decimal]3)
'2021–23 simple avg Nu operating margin = {0:P2}' -f (($margins[2021]+$margins[2022]+$fy23OperatingMargin)/[decimal]3)
'2022 margin without CSA termination = {0:P2}' -f (([decimal]1662990-[decimal]1971891+[decimal]355573)/[decimal]4792231)
'Industry crisis 2016 nominal origination change = {0:P2}, household = {1:P2}' -f ($industryLoanFlow[1]/$industryLoanFlow[0]-[decimal]1),($industryHouseholdLoanFlow[1]/$industryHouseholdLoanFlow[0]-[decimal]1)
'Industry crisis 2020 net profit change = {0:P2}' -f ($profit2021Vs2019/$profit2021Vs2020-[decimal]1)
'Annualized 9M26 reported group ROE approximation = {0:P2}' -f (([decimal]3024078*[decimal]4/[decimal]3)/(($fy25EndingEquity+$fy26EndingEquity)/[decimal]2))

