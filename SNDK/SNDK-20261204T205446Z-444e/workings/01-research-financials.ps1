$periods = @(
    [pscustomobject]@{Name='FY26'; Revenue=20248; EBIT=12389; NetIncome=11433; DA=149; SBC=232; Capex=177; RnD=1328; CFO=11671; WC=@(-3640,-619,109,60,10,460,1374,1217); JVIssued=462; JVRepaid=187; JVDistributions=0; Divestitures=25; EquityPurchases=970; Interest=73}
    [pscustomobject]@{Name='FY25'; Revenue=7355; EBIT=-1377; NetIncome=-1641; DA=163; SBC=182; Capex=204; RnD=1132; CFO=84; WC=@(-100,-160,93,-23,-1,21,25,-11); JVIssued=333; JVRepaid=515; JVDistributions=176; Divestitures=401; EquityPurchases=0; Interest=63}
    [pscustomobject]@{Name='FY24'; Revenue=6663; EBIT=-468; NetIncome=-672; DA=224; SBC=149; Capex=166; RnD=1061; CFO=-309; WC=@(-395,314,32,21,-30,99,-38,17); JVIssued=243; JVRepaid=482; JVDistributions=0; Divestitures=0; EquityPurchases=0; Interest=40}
    [pscustomobject]@{Name='FY23'; Revenue=6086; EBIT=-2035; NetIncome=-2143; DA=448; SBC=165; Capex=219; RnD=1167; CFO=-713; WC=@(750,-277,-124,-23,-104,-56); JVIssued=627; JVRepaid=641; JVDistributions=0; Divestitures=0; EquityPurchases=0; Interest=31}
    [pscustomobject]@{Name='FY22'; Revenue=9754; EBIT=1200; NetIncome=1064; DA=525; SBC=171; Capex=410; RnD=1362; CFO=1151; WC=@(-165,-56,39,-78,160,-31); JVIssued=809; JVRepaid=718; JVDistributions=0; Divestitures=25; EquityPurchases=0; Interest=15}
    [pscustomobject]@{Name='Q1FY27'; Revenue=11031; EBIT=8780; NetIncome=8101; DA=43; SBC=91; Capex=54; RnD=384; CFO=6363; WC=@(-1877,-318,197,89,-24,-215,97,287); JVIssued=151; JVRepaid=3; JVDistributions=0; Divestitures=34; EquityPurchases=0; Interest=2}
    [pscustomobject]@{Name='Q1FY26'; Revenue=2308; EBIT=176; NetIncome=112; DA=36; SBC=53; Capex=50; RnD=316; CFO=488; WC=@(-125,172,30,86,-65,35,25,-3); JVIssued=87; JVRepaid=97; JVDistributions=0; Divestitures=25; EquityPurchases=0; Interest=40}
)
$asOfBasic = [decimal]142289365
$split = [decimal]8
$latestQuarterBasic = [decimal]1168
$latestQuarterDiluted = [decimal]1232
$annualFiledAverageBuyback = [decimal]1600
$quarterBuybackCash = [decimal]5000
$quarterBuybackSharesMillions = [decimal]3.150369
$cycleMargins = @(@(1200,9754), @(-2035,6086), @(-468,6663), @(291,1883), @(195,1876), @(-1881,1695), @(3617,20647), @(87,16569))
$cycleBlocks = @(@((1200-2035-468),(9754+6086+6663)), @((291+195-1881),(1883+1876+1695)), @((3617+87),(20647+16569)))
$industryDownturns = @(@(18.12,8.63), @(([decimal]10.8 / [decimal]0.832 / [decimal]0.762),10.8), @(17.6,([decimal]2.19 / [decimal]0.166)))
$taxProxy = [decimal]0.25
$investedCapitalOpening = [decimal]9216 + 1849 - 1481
$investedCapitalClosing = [decimal]15736 - 4762 - 1777
$annualSpecialOperatingCosts = [decimal]46 + 25 - 2 + 10
$priorQuarterSpecialOperatingCosts = [decimal]9 - 3 + 10

if (([decimal]1.20 * [decimal]1.20) -ne [decimal]1.44) { throw 'Decimal multiplication check failed.' }

$rows = foreach ($period in $periods) {
    $wc = [decimal]0
    foreach ($change in $period.WC) { $wc -= [decimal]$change }
    $core = -([decimal]$period.WC[0] + $period.WC[1] + $period.WC[2] + $period.WC[3])
    [pscustomobject]@{Name=$period.Name; Revenue=[decimal]$period.Revenue; EBIT=[decimal]$period.EBIT; NetIncome=[decimal]$period.NetIncome; DA=[decimal]$period.DA; SBC=[decimal]$period.SBC; Capex=[decimal]$period.Capex; RnD=[decimal]$period.RnD; CFO=[decimal]$period.CFO; CoreWC=$core; DisclosedWC=$wc; NetJV=([decimal]$period.JVIssued-$period.JVRepaid-$period.JVDistributions); JVOut=[decimal]$period.JVIssued; JVIn=[decimal]$period.JVRepaid; JVDistributions=[decimal]$period.JVDistributions; Divestitures=[decimal]$period.Divestitures; EquityPurchases=[decimal]$period.EquityPurchases; Interest=[decimal]$period.Interest}
}
$ttm = [ordered]@{Name='TTM'}
foreach ($name in $rows[0].PSObject.Properties.Name | Select-Object -Skip 1) {
    $ttm[$name] = $rows[0].$name + $rows[5].$name - $rows[6].$name
}
@([pscustomobject]$ttm) + $rows | ConvertTo-Csv -NoTypeInformation
"Split-adjusted latest basic shares: $($asOfBasic * $split)"
"Current diluted proxy, millions: $($asOfBasic * $split / 1000000 + $latestQuarterDiluted - $latestQuarterBasic)"
"FY26 and TTM EBIT/interest: $($rows[0].EBIT / $rows[0].Interest), $($ttm.EBIT / $ttm.Interest)"
"FY26 average invested capital: $(($investedCapitalOpening + $investedCapitalClosing) / 2)"
"FY26 operating return proxy: $($rows[0].EBIT * (1 - $taxProxy) / (($investedCapitalOpening + $investedCapitalClosing) / 2))"
"Split-adjusted cost per share, FY26 and Q1 FY27: $($annualFiledAverageBuyback / $split), $($quarterBuybackCash / $quarterBuybackSharesMillions / $split)"
"FY26 and TTM EBIT after discrete operating items: $($rows[0].EBIT + $annualSpecialOperatingCosts), $($ttm.EBIT + $annualSpecialOperatingCosts - $priorQuarterSpecialOperatingCosts)"
foreach ($pair in $cycleMargins) { "Cycle operating margin: $([decimal]$pair[0] / [decimal]$pair[1] * 100)" }
foreach ($pair in $cycleBlocks) { "Revenue-weighted margin over selected window: $([decimal]$pair[0] / [decimal]$pair[1] * 100)" }
foreach ($pair in $industryDownturns) { "Series decline percent: $(100 * (1 - [decimal]$pair[1] / [decimal]$pair[0]))" }
