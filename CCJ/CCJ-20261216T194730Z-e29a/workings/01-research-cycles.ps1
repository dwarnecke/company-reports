$ErrorActionPreference = 'Stop'
$usdPerCad = [decimal]1.0704 / [decimal]1.5461
# CAD thousands. Revenue, operating earnings, net income, D&A, cash PP&E,
# positive working-capital investment, SBC cash-flow addback, cash M&A.
# 2007–08 include Centerra. 2009–10 continuing revenue, with EBIT excluding financing and derivatives.
$history = [ordered]@{
    '2007' = @(2309741,475010,416112,225539,494473,-(103118-61810-35631+27677),13770,0)
    '2008' = @(2859158,524170,450117,293315,629151,-(-143266+10718-62352+22941),16821,503157)
    '2009' = @(2314985,(803771-12470-243804),1099422,240643,392719,-(34556-74938-27838+30784),2772,0)
    '2010' = @(2123655,(542798+3474-75183),514749,251547,470277,239442,16086,0)
    '2011' = @(2384404,521814,449844,274663,647137,-(-159317+29105+8084+69342),19492,0)
    '2012' = @(2321471,269206,264583,293429,733648,-(66252-56707-7696-20169),17550,576408)
    '2013' = @(2438723,264693,317687,282756,645651,-(26972-107221-60738-21999),19008,133924)
    '2014' = @(2397532,38332,183413,338983,480108,-(-18063+12690+50522-141905),15808,0)
    '2015' = @(2754378,245575,63362,312518,358562,-(216266-238549-46620-12225),16853,0)
    '2016' = @(2431404,-141785,-59879,371689,216908,-(1529-73833+10867-17989),14101,0)
    '2017' = @(2156852,-127734,-204718,330345,114028,-(-174613+299980+15436-64689),13960,0)
    '2018' = @(2091661,70237,166235,327973,55362,-(-44353+241496+52192-39616),14976,0)
    '2019' = @(1862925,92411,73941,275749,75211,-(58488+113388+3612-53477),14342,0)
    '2020' = @(1800073,-78726,-53197,208662,77462,-(143717-376908-3999+36514),6564,0)
    '2021' = @(1474984,-136212,-102654,190415,98784,-(-75678+300307-5908+91757),4536,0)
    '2022' = @(1868003,15051,89264,177376,143448,-(99601-162858-63500+16401),3318,101681)
}
$cycles = @(
    @{Name='2008-2010'; Years=2008..2010; PeakPurchases=[decimal]53.4; PeakPrice=[decimal]45.88; TroughPurchases=[decimal]46.6; TroughPrice=[decimal]49.29}
    @{Name='2011-2020'; Years=2011..2020; PeakPurchases=[decimal]57.5; PeakPrice=[decimal]54.99; TroughPurchases=[decimal]40.3; TroughPrice=[decimal]38.81}
    @{Name='2024-2025'; Years=2024..2025; PeakPurchases=[decimal]55.9; PeakPrice=[decimal]52.71; TroughPurchases=[decimal]46.9; TroughPrice=[decimal]58.46}
)
if (([decimal]2.5 * 4) -ne 10) { throw 'Known calculation failed' }
$historyTable = @(
    '| FY | Revenue | EBIT | Net income | D&A | Cash capex | Working-capital investment | SBC addback | Cash acquisitions | EBIT margin |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($entry in $history.GetEnumerator()) {
        $values = foreach ($inputValue in $entry.Value) {
            if ($null -eq $inputValue) { 'n/a' } else { ([decimal]$inputValue * $usdPerCad / 1000).ToString('F1') }
        }
        $margin = ([decimal]$entry.Value[1] / $entry.Value[0]).ToString('P1')
        '| {0} | {1} | {2} |' -f $entry.Key, ($values -join ' | '), $margin
    }
)
$historyTable | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '01-research-cycle-financials.md')
Write-Output $historyTable
$history['2024'] = @(3135772,510114)
$history['2025'] = @(3481933,618142)
foreach ($cycle in $cycles) {
    $margins = foreach ($year in $cycle.Years) {
        $v = $history[[string]$year]
        [decimal]$v[1] / $v[0]
    }
    $sum = [decimal]0
    foreach ($margin in $margins) { $sum += $margin }
    $peak = $cycle.PeakPurchases * $cycle.PeakPrice
    $trough = $cycle.TroughPurchases * $cycle.TroughPrice
    '{0}: US market USD {1:F1}m to {2:F1}m, {3:P1}; EBIT margins {4:P1}, {5:P1}, avg {6:P1}' -f $cycle.Name,$peak,$trough,($trough/$peak-1),$margins[0],$margins[-1],($sum/$margins.Count)
}

