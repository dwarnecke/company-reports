$ErrorActionPreference = 'Stop'
# Charter FY2025 10-K pp. F-4, F-5, F-7, F-22 and December 2026 research.
# USD millions except where stated. Positive working capital and capex denote investment.
$rows = @(
    @{ Label='Revenue'; FY25=54774; FY24=55085; FY23=54607; Y26=42045; Y25=41173 }
    @{ Label='Operating income'; FY25=12908; FY24=13118; FY23=12559; Y26=2745; Y25=9647 }
    @{ Label='Consolidated net income'; FY25=5766; FY24=5853; FY23=5261; Y26=188; Y25=4220 }
    @{ Label='Net income attributable to Charter'; FY25=4987; FY24=5083; FY23=4557; Y26=58; Y25=3655 }
    @{ Label='D&A'; FY25=8711; FY24=8673; FY23=8696; Y26=7029; Y25=6517 }
    @{ Label='Capex before capex-payables changes'; FY25=11659; FY24=11269; FY23=11115; Y26=8753; Y25=8324 }
    @{ Label='Capex cash paid'; FY25=(11659-586); FY24=(11269-1096); FY23=(11115-172); Y26=(8753+488); Y25=(8324-239) }
    @{ Label='Working-capital investment (cash-flow proxy)'; FY25=(416+517-280); FY24=(129+609+310); FY23=(44+572-169); Y26=(216+284-706); Y25=(334+355-446) }
    @{ Label='SBC expense'; FY25=673; FY24=651; FY23=692; Y26=518; Y25=530 }
    @{ Label='Cox cash purchase, net of cash acquired'; FY25=0; FY24=0; FY23=0; Y26=4158; Y25=0 }
    @{ Label='Other investing outflow, net'; FY25=547; FY24=481; FY23=184; Y26=312; Y25=497 }
    @{ Label='Net interest expense'; FY25=5042; FY24=5229; FY23=5188; Y26=3873; Y25=3772 }
    @{ Label='Cash from operations'; FY25=16077; FY24=14430; FY23=14433; Y26=12256; Y25=12316 }
)
$sharesRepurchased = @(7879962,3709465,16067725,8424447,139807,188100000)
$buybackUsdMillions = @(3127,1157,5033,1820,19,80600)
$publicClassA = [decimal]114454220
$commonEquivalents = @(1,1,33586045,15511283,1262745,25)
$preferredEquivalents = [decimal]12567840
$initialPreferredPreference = [decimal]6000
$preferredCoupon = [decimal]0.06875
$proFormaEbitda = [decimal]27299
$proFormaTransition = [decimal]180
$proFormaDA = [decimal]12035
$proFormaInterest = [decimal]6032
$maturity = @(75,2305,6516,7183,16588,9383,6537,6117,6001,3900,2441)
$longTermFace = [decimal]108574
$ruralSpend = [decimal]7700
$ruralActivated = [decimal]1.3
$netCapital25 = [decimal]94756+1447+20519-477
$netCapital24 = [decimal]93933+1072+19707-459
$taxRate = [decimal]0.25
$tenderPrincipal = @(1274,917,528)
$tenderPerThousand = @([decimal]543.71,[decimal]548.83,[decimal]576.70)

$known = [decimal]100 / [decimal]1.10
if ([decimal]::Round($known, 2) -ne [decimal]90.91) { throw 'Decimal check failed.' }
$values = @{}
'| Line | TTM Sep 2026 | FY 2025 | FY 2024 | FY 2023 |'
'|---|---:|---:|---:|---:|'
foreach ($row in $rows) {
    $ttm = [decimal]$row.FY25 + [decimal]$row.Y26 - [decimal]$row.Y25
    $values[$row.Label] = $ttm
    '| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} |' -f $row.Label, $ttm, $row.FY25, $row.FY24, $row.FY23
}
''
$normalizedEbit = $values['Operating income'] + [decimal]6326
$interest = $values['Net interest expense']
'TTM EBIT coverage: {0:N2}x GAAP / {1:N2}x excluding franchise impairment' -f ($values['Operating income'] / $interest), ($normalizedEbit / $interest)
'Combined EBITDA coverage {0:N2}x, normalized EBIT proxy coverage {1:N2}x' -f (($proFormaEbitda+$proFormaTransition)/$proFormaInterest), (($proFormaEbitda+$proFormaTransition-$proFormaDA-$values['SBC expense'])/$proFormaInterest)
'TTM cash flow less cash capex: {0:N0}' -f ($values['Cash from operations'] - $values['Capex cash paid'])
for ($i = 0; $i -lt $sharesRepurchased.Count; $i++) {
    'Repurchase cost [{0}]: USD {1:N2} per share/unit' -f $i, ([decimal]$buybackUsdMillions[$i] * 1000000 / [decimal]$sharesRepurchased[$i])
}
$economicCommon = $publicClassA
foreach ($component in $commonEquivalents) { $economicCommon += [decimal]$component }
'Diluted common equivalents {0:N0}; if-converted {1:N0}; annual Cox preferred dividend USD {2:N1}m' -f $economicCommon, ($economicCommon+$preferredEquivalents), ($initialPreferredPreference*$preferredCoupon)
'2025 after-tax operating return on average book capital: {0:P2} reported EBIT; {1:P2} adding special operating charges and transition costs' -f ([decimal]12908*(1-$taxRate)/(($netCapital25+$netCapital24)/2)), ([decimal](12908+416+19)*(1-$taxRate)/(($netCapital25+$netCapital24)/2))
$through2030 = [decimal]0
foreach ($value in $maturity[0..4]) { $through2030 += [decimal]$value }
'Principal through 2030: {0:N0}' -f $through2030
'Principal after 2030: {0:N0}' -f ($longTermFace-$through2030)
'Gross rural build spend per reported activated passing: USD {0:N0}' -f ($ruralSpend/$ruralActivated)
$tenderCash = [decimal]0
$tenderFace = [decimal]0
for ($i = 0; $i -lt $tenderPrincipal.Count; $i++) {
    $tenderFace += [decimal]$tenderPrincipal[$i]
    $tenderCash += [decimal]$tenderPrincipal[$i] * $tenderPerThousand[$i] / 1000
}
'Tender accepted USD {0:N0}m face for USD {1:N1}m cash excluding accrued interest' -f $tenderFace, $tenderCash
