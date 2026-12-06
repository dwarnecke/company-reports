# November 30, 2026. USD per post-split Sandisk common share unless noted.
$ErrorActionPreference = 'Stop'
$outcomes = @(
    @{ Name='Durable Partnerships'; Probability=[decimal]'.35'; Value=[decimal]'159.04' },
    @{ Name='Competitive Repricing'; Probability=[decimal]'.50'; Value=[decimal]'69.05' },
    @{ Name='HBF Adoption'; Probability=[decimal]'.10'; Value=[decimal]'73.05' },
    @{ Name='Wafer Disruption'; Probability=[decimal]'.04'; Value=[decimal]'39.82' },
    @{ Name='Financial Restructuring'; Probability=[decimal]'.01'; Value=[decimal]'0.00' }
)
[decimal]$close = '89.83'
[decimal]$treasuryYield = '0.0493'
[decimal]$equityPremium = '0.0462'
[decimal]$marketRate = '0.110'
# USD millions unless noted. Latest segment and corporate history, Review and Research.
[decimal]$shareCount = '1202.314920'
[decimal]$excessAssets = '7494.971406234138'
[decimal]$plannedRepurchasePrice = '198.86'
[decimal]$fiscalBasicShares = 1168
[decimal]$octoberBasicShares = '1138.314920'
[decimal[]]$consensusMinusB = @('8922.211255151098','24638.889789736473')
$baseline = [ordered]@{
    'Revenue'=@(28971,20248,7355,6663)
    'Gross profit'=@(23163,14472,2212,1072)
    'Operating income'=@(20993,12389,-1377,-468)
    'Operating income before specified items'=@(21056,12468,507,-444)
    'Net income'=@(19422,11433,-1641,-672)
    'Income tax expense'=@(2790,1584,162,169)
    'Gross interest expense'=@(35,73,63,40)
    'Depreciation and amortization'=@(156,149,163,224)
    'Direct capital expenditure'=@(181,177,204,166)
    'Core working-capital investment'=@(5901,3620,170,-41)
    'Cash source from refund and contract liabilities'=@(2953,2591,14,-21)
    'Working-capital and other operating investment before tax timing'=@(3198,1158,380,86)
    'Operating cash investment including tax timing'=@(1385,-212,380,86)
    'Stock-based compensation'=@(270,232,182,149)
    'Vesting-tax remittances'=@(1370,630,13,0)
    'Expensed research and development'=@(1396,1328,1132,1061)
    'Net Flash Ventures loan funding'=@(433,275,-182,-239)
    'Flash Ventures investing distributions'=@(0,0,176,0)
    'Strategic marketable equity purchases'=@(970,970,0,0)
    'Business disposition cash receipts'=@(34,25,401,0)
    'Operating cash flow'=@(17546,11671,84,-309)
    'Operating cash flow less direct capital expenditure'=@(17365,11494,-120,-475)
    'Operating cash flow less direct capex and net venture loans'=@(16932,11219,62,-236)
    'Adjusted free cash flow, earnings-release basis'=@(13991,8743,238,$null)
    'Cash repurchases'=@(9524,4524,0,0)
    'Cash and equivalents'=@(5136,4762,1481,328)
    'Funded debt carrying value'=@(0,0,1849,$null)
}
$sensitivities = [ordered]@{
    'Durable Partnerships'=[decimal[]]@(178.01,144.58,159.04,221.58)
    'Competitive Repricing'=[decimal[]]@(74.02,64.98,69.05,131.38)
    'HBF Adoption'=[decimal[]]@(79.15,68.10,73.05,142.86)
    'Wafer Disruption'=[decimal[]]@(42.48,37.66,39.82,83.31)
    'Financial Restructuring'=[decimal[]]@(0,0,.06,0)
}
$culture = [Globalization.CultureInfo]::InvariantCulture

function Round-Away([decimal]$number,[int]$digits) {
    return [math]::Round($number,$digits,[MidpointRounding]::AwayFromZero)
}

function Per-Share([decimal]$amount) {
    if ([math]::Abs($amount) -lt [decimal]5) { return (Round-Away $amount 2).ToString('0.00',$culture) }
    return (Round-Away $amount 0).ToString('0',$culture)
}

function Billions($amount) {
    if ($null -eq $amount) { return 'n/a' }
    $number = Round-Away ([decimal]$amount/[decimal]1000) 2
    if ($number -lt 0) { return '('+(-$number).ToString('0.00',$culture)+')' }
    return $number.ToString('0.00',$culture)
}

if ((Round-Away ([decimal]'4.995') 2) -ne [decimal]5) { throw 'Known rounding check failed.' }

[decimal]$sumProbability = 0
[decimal]$weighted = 0
foreach ($outcome in $outcomes) {
    $sumProbability += $outcome.Probability
    $weighted += $outcome.Probability*$outcome.Value
    [pscustomobject]@{ Record='Outcome'; Name=$outcome.Name; Probability=$outcome.Probability; Printed=Per-Share $outcome.Value }
}
if ($sumProbability -ne 1 -or $weighted -ne [decimal]'99.0868') { throw 'Review total does not reconcile.' }

[pscustomobject]@{ Record='Summary'; DisplayWeighted=Per-Share $weighted; DisplayClose=Per-Share $close
    DiscountRate=$treasuryYield+$equityPremium; MarketRate=Round-Away ($marketRate*200) 0 | ForEach-Object { $_/200 }
    DilutedSharesMillions=Round-Away $shareCount 3; ExcessAssetsBillions=Billions $excessAssets
    PricePaid=Per-Share $plannedRepurchasePrice; FiscalBasicBillions=Billions $fiscalBasicShares
    OctoberBasicBillions=Billions $octoberBasicShares; ConsensusGapsBillions=@($consensusMinusB | ForEach-Object { Billions $_ }) }

foreach ($line in $baseline.GetEnumerator()) {
    [pscustomobject]@{ Record='Baseline'; Name=$line.Key; LTM=Billions $line.Value[0]; FY2026=Billions $line.Value[1]
        FY2025=Billions $line.Value[2]; FY2024=Billions $line.Value[3] }
}
foreach ($line in $sensitivities.GetEnumerator()) {
    [pscustomobject]@{ Record='Sensitivity'; Name=$line.Key; Minus100=Per-Share $line.Value[0]; Plus100=Per-Share $line.Value[1]
        NoNewBorrowing=Per-Share $line.Value[2]; PreFade=Per-Share $line.Value[3] }
}
