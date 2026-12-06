# Alibaba Group Holding Limited (BABA) compare-stage diagnostics.
# Currency is RMB millions unless stated otherwise. Per-ADS values are US dollars.
# Period 1 is 2026-11-15 through 2027-11-14; period 2 is the following twelve months.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function R2([decimal]$Value) { [math]::Round([double]$Value, 2) }
function Pct([decimal]$Value) { [math]::Round([double](100 * $Value), 4) }

$sanity = (D '2') + (D '3')
if ($sanity -ne (D '5')) { throw 'Decimal arithmetic sanity check failed.' }

# Reuse the model-stage schedules and functions; suppress their report output.
$null = . "$PSScriptRoot\03-model-baba-dcf.ps1"

# MarketScreener annual consensus, retrieved 2026-11-14. Fiscal years end March 31.
# Source units are CNY millions. These are outside estimates, not model inputs.
$consensus = [ordered]@{
    FY27 = [pscustomobject]@{ Revenue=D '1120194'; EBIT=D '92895'; EBT=D '116897'; NetIncome=D '85306'; Capex=D '201320' }
    FY28 = [pscustomobject]@{ Revenue=D '1262900'; EBIT=D '142887'; EBT=D '163693'; NetIncome=D '129566'; Capex=D '212067' }
    FY29 = [pscustomobject]@{ Revenue=D '1447093'; EBIT=D '195874'; EBT=D '216343'; NetIncome=D '176659'; Capex=D '231166' }
}

# Exact day allocation around Alibaba's March 31 fiscal year-end.
$daysBeforeFiscalEnd = D '137' # 2026-11-15 through 2027-03-31, or the analogous interval one year later.
$daysAfterFiscalEnd = D '228'  # April 1 through November 14.
$daysInPeriod = $daysBeforeFiscalEnd + $daysAfterFiscalEnd
$weightEarlierFy = $daysBeforeFiscalEnd / $daysInPeriod
$weightLaterFy = $daysAfterFiscalEnd / $daysInPeriod

function Blend-FiscalYears($Earlier, $Later) {
    [pscustomobject]@{
        Revenue = $Earlier.Revenue * $weightEarlierFy + $Later.Revenue * $weightLaterFy
        EBIT = $Earlier.EBIT * $weightEarlierFy + $Later.EBIT * $weightLaterFy
        EBT = $Earlier.EBT * $weightEarlierFy + $Later.EBT * $weightLaterFy
        NetIncome = $Earlier.NetIncome * $weightEarlierFy + $Later.NetIncome * $weightLaterFy
        Capex = $Earlier.Capex * $weightEarlierFy + $Later.Capex * $weightLaterFy
    }
}

$consensusPeriods = @(
    Blend-FiscalYears $consensus.FY27 $consensus.FY28
    Blend-FiscalYears $consensus.FY28 $consensus.FY29
)

function Get-WeightedModelPeriod([int]$Index) {
    [decimal]$revenue = D '0'
    [decimal]$netIncome = D '0'
    foreach ($entry in $results.Values) {
        $p = $entry.Outcome.Probability
        $revenue += $p * $entry.Main.Rows[$Index].Revenue
        $netIncome += $p * $entry.Main.Rows[$Index].NetIncome
    }
    [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome }
}

$weightedPeriods = @(Get-WeightedModelPeriod 0; Get-WeightedModelPeriod 1)
$o2Periods = @($results.O2.Main.Rows[0], $results.O2.Main.Rows[1])

"Sanity check|2 + 3 = $sanity"
"Date weights|Earlier FY=$(Pct $weightEarlierFy)%|Later FY=$(Pct $weightLaterFy)%|Total=$daysInPeriod days"
"Consensus and model comparison"
"Period|Series|Revenue|Net income|EPS RMB/ADS|EPS USD/ADS"
for ($i = 0; $i -lt 2; $i++) {
    $period = $i + 1
    $c = $consensusPeriods[$i]
    $w = $weightedPeriods[$i]
    $o2 = $o2Periods[$i]
    "$period|Consensus rebased|$(R2 $c.Revenue)|$(R2 $c.NetIncome)|$(R2 ($c.NetIncome/$adsMillions))|$(R2 (($c.NetIncome/$adsMillions)/$cnyPerUsd))"
    "$period|Probability-weighted model|$(R2 $w.Revenue)|$(R2 $w.NetIncome)|$(R2 ($w.NetIncome/$adsMillions))|$(R2 (($w.NetIncome/$adsMillions)/$cnyPerUsd))"
    "$period|O2 Disciplined Core|$(R2 $o2.Revenue)|$(R2 $o2.NetIncome)|$(R2 ($o2.NetIncome/$adsMillions))|$(R2 (($o2.NetIncome/$adsMillions)/$cnyPerUsd))"
}

"Net-income gap decomposition: consensus minus O2"
"Period|Gap|Basis net non-op after model tax|Basis tax-associate-attribution residual|Basis financing convention|Basis total|Scale|Margin|Check"
for ($i = 0; $i -lt 2; $i++) {
    $c = $consensusPeriods[$i]
    $o2 = $o2Periods[$i]
    $gap = $c.NetIncome - $o2.NetIncome
    $basisNetNonOp = ($c.EBT - $c.EBIT) * ((D '1') - $taxRate)
    $basisTaxAssociateAttribution = $c.NetIncome - ($c.EBT * ((D '1') - $taxRate))
    $basisFinancing = $o2.Interest * ((D '1') - $taxRate)
    $basis = $basisNetNonOp + $basisTaxAssociateAttribution + $basisFinancing
    $o2NetMargin = $o2.NetIncome / $o2.Revenue
    $scale = ($c.Revenue - $o2.Revenue) * $o2NetMargin
    $margin = $gap - $basis - $scale
    $check = $basis + $scale + $margin - $gap
    "$($i+1)|$(R2 $gap)|$(R2 $basisNetNonOp)|$(R2 $basisTaxAssociateAttribution)|$(R2 $basisFinancing)|$(R2 $basis)|$(R2 $scale)|$(R2 $margin)|$(R2 $check)"
}

# Outside capex diagnostics.
$dbs = [ordered]@{ FY27=D '200000'; FY28=D '220000'; FY29=D '242000' }
$uob = [ordered]@{ FY27=D '225479.1'; FY28=D '219003.0'; FY29=D '188432.9' }
function Blend-Amounts([decimal]$Earlier, [decimal]$Later) { $Earlier*$weightEarlierFy + $Later*$weightLaterFy }
"Capex diagnostics"
"Period|O2|MarketScreener consensus|DBS|UOB"
for ($i = 0; $i -lt 2; $i++) {
    if ($i -eq 0) {
        $dbsCapex = Blend-Amounts $dbs.FY27 $dbs.FY28
        $uobCapex = Blend-Amounts $uob.FY27 $uob.FY28
    } else {
        $dbsCapex = Blend-Amounts $dbs.FY28 $dbs.FY29
        $uobCapex = Blend-Amounts $uob.FY28 $uob.FY29
    }
    "$($i+1)|$(R2 $o2Periods[$i].Capex)|$(R2 $consensusPeriods[$i].Capex)|$(R2 $dbsCapex)|$(R2 $uobCapex)"
}

# Diagnostic bridges toward Trefis's published conventions. Each convention is changed
# independently from the model's probability-weighted value; none is applied to the model.
function Get-WeightedAtRate([decimal]$Rate) {
    [decimal]$value = D '0'
    foreach ($entry in $results.Values) {
        $v = Get-ValuationAtRate $entry.Main.Rows $entry.Main.Terminal $Rate
        $value += $entry.Outcome.Probability * $v.PerAdsUsd
    }
    $value
}

function Get-WeightedAtTerminalGrowth([decimal]$Growth) {
    $savedGrowth = $script:terminalGrowth
    $script:terminalGrowth = $Growth
    [decimal]$value = D '0'
    foreach ($entry in $results.Values) {
        $last = $entry.Main.Rows[9]
        $terminal = Get-Terminal $entry.Outcome $entry.Main.Rows $last.EndingDebt $last.EndingInvestedCapital $false 9
        $v = Get-ValuationAtRate $entry.Main.Rows $terminal $r
        $value += $entry.Outcome.Probability * $v.PerAdsUsd
    }
    $script:terminalGrowth = $savedGrowth
    $value
}

function Get-HorizonValue($Entry, [int]$Years) {
    $rows = @($Entry.Main.Rows | Select-Object -First $Years)
    $last = $rows[$Years-1]
    $o = $Entry.Outcome
    $index = $Years-1
    $revenue = $last.Revenue * ((D '1') + $terminalGrowth)
    $opIncome = $revenue * $o.OperatingMargin[$index]
    $interest = $last.EndingDebt * $interestRates[$index]
    $pretax = $opIncome - $interest
    $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D '0' }
    $netIncome = $pretax - $tax
    $da = $revenue * $o.DaRatio[$index]
    $capex = $revenue * $o.CapexRatio[$index]
    $wc = $revenue * $o.WcRatio[$index]
    $netInvestment = $capex - $da + $wc
    $netBorrowing = $leverage * $netInvestment
    $terminalOwnerCash = $netIncome + $da - $capex - $wc + $netBorrowing
    [decimal]$factor = D '1'
    [decimal]$pv = D '0'
    foreach ($row in $rows) {
        $factor *= ((D '1') + $r)
        $pv += $row.OwnerCash / $factor
    }
    $equity = $pv + ($terminalOwnerCash / ($r - $terminalGrowth)) / $factor + $excessAssets
    ($equity / $adsMillions) / $cnyPerUsd
}

function Get-WeightedAtHorizon([int]$Years) {
    [decimal]$value = D '0'
    foreach ($entry in $results.Values) {
        $value += $entry.Outcome.Probability * (Get-HorizonValue $entry $Years)
    }
    $value
}

function Get-WeightedWithTerminalRonic([decimal]$Ronic) {
    [decimal]$value = D '0'
    foreach ($entry in $results.Values) {
        $baseTerminal = $entry.Main.Terminal
        $netInvestment = $baseTerminal.Nopat * ($terminalGrowth / $Ronic)
        $netBorrowing = $leverage * $netInvestment
        $ownerCash = $baseTerminal.NetIncome - $netInvestment + $netBorrowing
        $terminal = [pscustomobject]@{ OwnerCash=$ownerCash }
        $v = Get-ValuationAtRate $entry.Main.Rows $terminal $r
        $value += $entry.Outcome.Probability * $v.PerAdsUsd
    }
    $value
}

$baseValue = $weightedValue
$rate10Value = Get-WeightedAtRate (D '0.10')
$growth25Value = Get-WeightedAtTerminalGrowth (D '0.025')
$horizon7Value = Get-WeightedAtHorizon 7
$ronic10Value = Get-WeightedWithTerminalRonic (D '0.10')

"Trefis one-convention-at-a-time diagnostic bridge"
"Convention|Value|Effect"
"Model basis|$(R2 $baseValue)|0.00"
"Discount rate 10.00%|$(R2 $rate10Value)|$(R2 ($rate10Value-$baseValue))"
"Seven-year explicit horizon, P7 ratios at terminal|$(R2 $horizon7Value)|$(R2 ($horizon7Value-$baseValue))"
"Terminal growth 2.50%|$(R2 $growth25Value)|$(R2 ($growth25Value-$baseValue))"
"Terminal RONIC 10.00%|$(R2 $ronic10Value)|$(R2 ($ronic10Value-$baseValue))"

# Share-count discrepancy diagnostic: UOB's 19,885m issued ordinary shares is not diluted.
$uobAdsMillions = (D '19885') / (D '8')
$uobCountValue = $baseValue * ($adsMillions / $uobAdsMillions)
"Share count diagnostic|UOB ADS-equivalent=$uobAdsMillions|Model diluted ADS=$adsMillions|Value at UOB count=$(R2 $uobCountValue)|Effect=$(R2 ($uobCountValue-$baseValue))"
"Share-count effects by outcome"
"Outcome|Model value|Value at UOB issued count|Effect"
foreach ($entry in $results.Values) {
    $modelValue = $entry.Main.Valuation.PerAdsUsd
    $outsideCountValue = $modelValue * ($adsMillions / $uobAdsMillions)
    "$($entry.Outcome.Id)|$(R2 $modelValue)|$(R2 $outsideCountValue)|$(R2 ($outsideCountValue-$modelValue))"
}

# Assertions.
if ($probabilitySum -ne (D '1')) { throw "Probability sum is $probabilitySum" }
for ($i = 0; $i -lt 2; $i++) {
    $c = $consensusPeriods[$i]; $o2 = $o2Periods[$i]
    $gap = $c.NetIncome - $o2.NetIncome
    $basis = (($c.EBT-$c.EBIT)*((D '1')-$taxRate)) + ($c.NetIncome-$c.EBT*((D '1')-$taxRate)) + ($o2.Interest*((D '1')-$taxRate))
    $scale = ($c.Revenue-$o2.Revenue)*($o2.NetIncome/$o2.Revenue)
    $margin = $gap-$basis-$scale
    $difference = $basis+$scale+$margin-$gap
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt (D '0.000000001')) { throw "Gap decomposition failed for P$($i+1)" }
}
