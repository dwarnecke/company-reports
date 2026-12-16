$ErrorActionPreference = 'Stop'

# Accenture Forms 10-K, consolidated statements of income and cash flows.
# USD thousands. Revenue excludes reimbursements until 2016. Net income is as then labeled.
# OtherInvestment is purchases of businesses and investments, net of cash acquired.
# Receivables and Unbilled are separate only where the filing presents them separately.
$history = @'
Year,Revenue,EBIT,NetIncome,DA,Capex,SBC,OtherInvestment,Receivables,Unbilled,Payables,DeferredRevenue,Payroll
2001,11443720,695756,1057403,414072,377930,967110,326086,-48257,-4827,138057,-114942,250968
2002,11574269,1385451,244895,285361,262831,54729,69743,207240,-78948,34419,-246807,-1887
2003,11817999,1551235,498238,237205,211565,51615,19833,23444,-26603,106704,88365,-203187
2004,13673563,1758626,690828,257080,281986,60486,31662,-182998,-222428,-65486,275371,498293
2005,15547029,2111238,940474,282073,317772,88341,188469,-59460,-596984,270499,334121,-60147
2006,16646391,1841059,973329,351947,306174,270884,210985,-90458,400142,48157,130504,228688
2007,19695814,2492619,1243148,444499,364371,306795,192356,-410953,-7476,107533,274421,529762
2008,23386802,3011582,2197188,491421,320368,377365,298110,-506924,-255317,34198,474213,465191
2009,21576850,2643865,1938146,498591,243455,452823,29487,658134,323928,-306166,-98776,-280863
2010,21550568,2914845,2060459,474688,238215,425822,41075,-355193,-22040,125126,93024,359471
2011,25507036,3470457,2553240,513256,403714,450137,306187,-486128,-134353,63005,294512,442107
2012,27862330,3871548,2824933,593545,371974,538086,174383,15822,-144281,-68082,229724,420049
2013,28562810,4338680,3554519,593028,369593,615878,803988,-213634,-96060,-5073,-81878,88202
2014,30002394,4300512,3175958,620743,321870,671301,740067,-464639,-239893,72526,93927,-138618
2015,31047931,4435869,3273789,645923,395017,680329,791704,-158990,-268135,113548,182836,586548
2016,32882723,4810445,4349603,729052,496566,758176,932542,-177156,-192912,72626,302738,386018
2017,36176841,5191402,3634932,801789,515919,795235,1704188,-73322,0,173712,-38954,-117725
2018,40992534,5898779,4214594,926776,619187,976908,657546,-710804,0,-167971,176853,646416
2019,43215013,6305074,4846241,892760,599009,1093253,1193071,-526297,0,177186,258067,386930
2020,44327039,6513644,5185313,1022398,599132,1197806,1531599,721500,0,-359682,236207,-7845
2021,50533389,7621529,5990545,1121973,580132,1342951,4171123,-1471613,0,825472,554830,1445010
2022,61594305,9367181,6988960,1310738,717998,1679789,3447552,-2411735,0,374349,648506,1271999
2023,64111745,8809889,7003530,1400755,528172,1913051,2530863,87669,0,-171217,159819,-261913
'@ | ConvertFrom-Csv

# Gartner's contemporaneous downturn releases, latest broad COVID revision,
# and BLS industry producer prices published through FRED.
[decimal]$world2001 = '539.6'
[decimal]$world2002 = '536.3'
[decimal]$world2008 = '805.445'
[decimal]$world2009 = '763.061'
[decimal]$ppiAug2008 = '106.1'
[decimal]$ppiAug2009 = '107.1'
[decimal]$ppiAug2019 = '109.7'
[decimal]$ppiAug2020 = '107.0'
[decimal]$ppiAug2025 = '132.108'
[decimal]$ppiAug2026 = '129.683'
[decimal]$acnAdjustedEbit2001 = 1452000
[decimal]$acnConsolidation2002 = 111000

$rows = foreach ($year in $history) {
    [decimal]$core = -([decimal]$year.Receivables + [decimal]$year.Unbilled + [decimal]$year.Payables + [decimal]$year.DeferredRevenue + [decimal]$year.Payroll)
    [pscustomobject]@{
        Year = [int]$year.Year
        Revenue = [math]::Round(([decimal]$year.Revenue / 1000000), 3)
        EBIT = [math]::Round(([decimal]$year.EBIT / 1000000), 3)
        NetIncome = [math]::Round(([decimal]$year.NetIncome / 1000000), 3)
        DA = [math]::Round(([decimal]$year.DA / 1000000), 3)
        Capex = [math]::Round(([decimal]$year.Capex / 1000000), 3)
        CoreWC = [math]::Round(($core / 1000000), 3)
        SBC = [math]::Round(([decimal]$year.SBC / 1000000), 3)
        OtherInvestment = [math]::Round(([decimal]$year.OtherInvestment / 1000000), 3)
        OperatingMargin = [math]::Round(([decimal]$year.EBIT / [decimal]$year.Revenue * 100), 2)
    }
}
$rows | Format-Table -AutoSize

function Get-CycleAverage([int]$First, [int]$Last) {
    [decimal]$sum = 0
    foreach ($year in $history) {
        if ([int]$year.Year -ge $First -and [int]$year.Year -le $Last) {
            $sum += [decimal]$year.EBIT / [decimal]$year.Revenue * 100
        }
    }
    [math]::Round(($sum / ($Last - $First + 1)), 2)
}

[pscustomobject]@{
    World2002DeclinePct = [math]::Round((($world2002 / $world2001 - 1) * 100), 2)
    World2009DeclinePct = [math]::Round((($world2009 / $world2008 - 1) * 100), 2)
    USConsultingPPI2009Change = [math]::Round((($ppiAug2009 / $ppiAug2008 - 1) * 100), 2)
    USConsultingPPI2020Change = [math]::Round((($ppiAug2020 / $ppiAug2019 - 1) * 100), 2)
    USConsultingPPI2026Change = [math]::Round((($ppiAug2026 / $ppiAug2025 - 1) * 100), 2)
    ACNDotComAvg2001To2003 = Get-CycleAverage 2001 2003
    ACNGFCAvg2008To2011 = Get-CycleAverage 2008 2011
    ACNCovidAvg2019To2021 = Get-CycleAverage 2019 2021
    ACN2001AdjustedMargin = [math]::Round(($acnAdjustedEbit2001 / [decimal]$history[0].Revenue * 100), 2)
    ACN2002AdjustedMargin = [math]::Round((([decimal]$history[1].EBIT + $acnConsolidation2002) / [decimal]$history[1].Revenue * 100), 2)
} | Format-List
