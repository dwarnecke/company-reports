# Sources and units accompany each metric in 01-research-industry-method-capital.md.
$nd2011 = @([decimal]270,[decimal]19)
$nd2016 = @([decimal]39,[decimal]22)
$nd2018 = @([decimal]50,[decimal]31)
$nd2019 = @([decimal]45,[decimal]34)
$nd2020 = @([decimal]49,[decimal]39)
$usImport = @([decimal]784,[decimal]132)
$prNd = @([decimal]124,[decimal]55)
$chinaTrade = @([decimal]2.27,[decimal]2.19)
$prime = @(@(396831,152866),@(528910,-436271),@(554390,-356691),@(475612,-450871),@(220266,-119910))
$mp = @(@(73411,-7620),@(134310,-34703))
$lyn = @([decimal]920014,[decimal]463285,[decimal]977945)
$last2029 = [datetime]'2030-03-01'
$cashInterest = @([decimal]23.097,[decimal]26.535,[decimal]22.790)

if ([decimal]0.1 * [decimal]0.5 -ne [decimal]0.05) { throw 'Decimal calculation check failed' }
function Get-Margins($data) {
    $sum = [decimal]0
    foreach ($year in $data) {
        $margin = [decimal]$year[1]/[decimal]$year[0]
        $sum += $margin
        'Operating margin {0:P1}' -f $margin
    }
    'Arithmetic mean {0:P1}' -f ($sum / $data.Count)
}
'2011-16 Nd producer-value proxy {0:F2}bn to {1:F2}bn, change {2:P1}; US import proxy change {3:P1}' -f ($nd2011[0]*$nd2011[1]/1000),($nd2016[0]*$nd2016[1]/1000),($nd2016[0]*$nd2016[1]/($nd2011[0]*$nd2011[1])-1),($usImport[1]/$usImport[0]-1)
'2018-20 Nd producer-value proxy {0:F2}bn to {1:F2}bn to {2:F2}bn; China export change {3:P1}' -f ($nd2018[0]*$nd2018[1]/1000),($nd2019[0]*$nd2019[1]/1000),($nd2020[0]*$nd2020[1]/1000),($chinaTrade[1]/$chinaTrade[0]-1)
'2022-24 NdPr oxide price change {0:P1}' -f ($prNd[1]/$prNd[0]-1)
'Molycorp'
Get-Margins $prime
'MP 2019-20'
Get-Margins $mp
'Lynas FY22-FY24 revenue change {0:P1}; FY24-FY26 {1:P1}' -f ($lyn[1]/$lyn[0]-1),($lyn[2]/$lyn[1]-1)
'Potential revolver spring date {0:yyyy-MM-dd}' -f $last2029.AddDays(-91)
$interest = $cashInterest[0]+$cashInterest[1]-$cashInterest[2]
'TTM cash interest net of capitalized {0:F3}m; GAAP EBIT/cash interest {1:F2}x; EBITDA proxy/cash interest {2:F2}x' -f $interest,([decimal](-81.900)/$interest),([decimal]46.356/$interest)
