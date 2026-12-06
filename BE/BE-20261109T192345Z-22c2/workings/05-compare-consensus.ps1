# Bloom Energy compare-stage calculations.
# Monetary values are USD millions; shares are millions; per-share values are USD.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic self-test failed' }

# Load the corrected Refute models and helper functions without repeating its output.
$null = . .\04-refute-recompute.ps1

function C-F([decimal]$x, [int]$d=3) { $x.ToString("N$d") }
function C-P([decimal]$x, [int]$d=2) { (([decimal]100*$x).ToString("N$d")+'%') }

# Outside consensus: QDD Research current aggregator table, Nov. 9, 2026.
# EPS is adjusted/non-GAAP consensus; revenue is GAAP consensus.
$consensus = [ordered]@{
    FY2026Revenue = [decimal]4499
    FY2027Revenue = [decimal]7252
    FY2028Revenue = [decimal]10558
    FY2026EPS = [decimal]3.26
    FY2027EPS = [decimal]5.39
    FY2028EPS = [decimal]8.60
}

# Current named sell-side model: Robert W. Baird model dated Oct. 22, 2026.
# These are analyst estimates, not primary evidence and not consensus. They are
# re-based separately to identify whether its disagreement is volume or price.
$baird = [ordered]@{
    FY2026Revenue = [decimal]4474.265
    FY2027Revenue = [decimal]6976.831
    FY2028Revenue = [decimal]11082.743
    FY2026CommonNI = [decimal]773.091
    FY2027CommonNI = [decimal]1204.169
    FY2028CommonNI = [decimal]2233.980
    FY2026AcceptedMW = [decimal]1045
    FY2027AcceptedMW = [decimal]1925
    FY2028AcceptedMW = [decimal]3205
    FY2026ProductASPPerKW = [decimal]2.938
    FY2027ProductASPPerKW = [decimal]3.639
    FY2028ProductASPPerKW = [decimal]2.820
}
[decimal]$daysFirstCalendarYear = 52
[decimal]$daysSecondCalendarYear = 313
[decimal]$daysYear = 365
[decimal]$daysFirstCalendarYearP2 = 52
[decimal]$daysSecondCalendarYearP2 = 314
[decimal]$daysYearP2 = 366

function C-Rebase([decimal]$first, [decimal]$second) {
    return ($daysFirstCalendarYear*$first + $daysSecondCalendarYear*$second)/$daysYear
}

function C-RebaseP2([decimal]$first, [decimal]$second) {
    return ($daysFirstCalendarYearP2*$first + $daysSecondCalendarYearP2*$second)/$daysYearP2
}

[decimal]$consP1Revenue = C-Rebase $consensus.FY2026Revenue $consensus.FY2027Revenue
[decimal]$consP2Revenue = C-RebaseP2 $consensus.FY2027Revenue $consensus.FY2028Revenue
[decimal]$consP1EPS = C-Rebase $consensus.FY2026EPS $consensus.FY2027EPS
[decimal]$consP2EPS = C-RebaseP2 $consensus.FY2027EPS $consensus.FY2028EPS
[decimal]$consP1NI = $consP1EPS*$rfShares
[decimal]$consP2NI = $consP2EPS*$rfShares

[decimal]$bairdP1Revenue = C-Rebase $baird.FY2026Revenue $baird.FY2027Revenue
[decimal]$bairdP2Revenue = C-RebaseP2 $baird.FY2027Revenue $baird.FY2028Revenue
[decimal]$bairdP1NI = C-Rebase $baird.FY2026CommonNI $baird.FY2027CommonNI
[decimal]$bairdP2NI = C-RebaseP2 $baird.FY2027CommonNI $baird.FY2028CommonNI
[decimal]$bairdP1EPSOnRunShares = $bairdP1NI/$rfShares
[decimal]$bairdP2EPSOnRunShares = $bairdP2NI/$rfShares
[decimal]$bairdP1MW = C-Rebase $baird.FY2026AcceptedMW $baird.FY2027AcceptedMW
[decimal]$bairdP2MW = C-RebaseP2 $baird.FY2027AcceptedMW $baird.FY2028AcceptedMW
[decimal]$bairdP1ASP = C-Rebase $baird.FY2026ProductASPPerKW $baird.FY2027ProductASPPerKW
[decimal]$bairdP2ASP = C-RebaseP2 $baird.FY2027ProductASPPerKW $baird.FY2028ProductASPPerKW

# Corrected model P1/P2 and probability-weighted values.
$modelRows = @{}
foreach($cfg in $outcomes) {
    $m = $rfResults[$cfg.Id].CorrectedModel
    $series = @()
    foreach($i in 0,1) {
        $row=$m.Rows[$i]
        [decimal]$reportedRevenue=$row.Revenue-$row.OracleCharge
        $series += [pscustomobject]@{
            Period=$i+1
            Revenue=$reportedRevenue
            NetIncome=$row.NetIncome
            EPS=$row.NetIncome/$rfShares
            SBC=$row.Revenue*$cfg.SbcPct[$i]
            Oracle=$row.OracleCharge
            TaxRate=$cfg.TaxRate[$i]
        }
    }
    $modelRows[$cfg.Id]=$series
}

$compareWeightedRows=@()
foreach($i in 0,1) {
    [decimal]$rev=0; [decimal]$ni=0
    foreach($cfg in $outcomes) {
        $rev += $cfg.Probability*$modelRows[$cfg.Id][$i].Revenue
        $ni += $cfg.Probability*$modelRows[$cfg.Id][$i].NetIncome
    }
    $compareWeightedRows += [pscustomobject]@{Period=$i+1;Revenue=$rev;NetIncome=$ni;EPS=$ni/$rfShares}
}

# Gap bridge: consensus adjusted NI minus O1 GAAP common NI.
# Basis items use O1's modeled SBC and Oracle consideration plus the latest
# filed quarterly interest-income run rate excluded from the DCF.
[decimal]$annualInterestIncomeRunRate = [decimal]22.129*[decimal]4
$gaps=@()
foreach($i in 0,1) {
    $compareO1=$modelRows['O1'][$i]
    [decimal]$consNI=if($i-eq0){$consP1NI}else{$consP2NI}
    [decimal]$consRev=if($i-eq0){$consP1Revenue}else{$consP2Revenue}
    [decimal]$gap=$consNI-$compareO1.NetIncome
    [decimal]$afterTaxFactor=[decimal]1-$compareO1.TaxRate
    [decimal]$basis=($compareO1.SBC+$compareO1.Oracle+$annualInterestIncomeRunRate)*$afterTaxFactor
    [decimal]$netMargin=$compareO1.NetIncome/$compareO1.Revenue
    [decimal]$scale=($consRev-$compareO1.Revenue)*$netMargin
    [decimal]$margin=$gap-$basis-$scale
    $gaps += [pscustomobject]@{Period=$i+1;Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin;NetMargin=$netMargin}
}

# Morningstar diagnostic 1: keep the ten-year explicit model, but remove O1's
# terminal excess return by requiring terminal reinvestment sufficient to make
# NOPAT return on new capital no greater than r. Other outcomes are already below r.
function C-NoMoatTailYear($model,[int]$period,$previous,[decimal]$debt) {
    $cfg=$model.Config
    [int]$ri=9
    [decimal]$q=[decimal]1+$cfg.TerminalG
    [decimal]$product=$previous.Product*$q
    [decimal]$installation=$previous.Installation*$q
    [decimal]$service=$previous.Service*$q
    [decimal]$electricity=$previous.Electricity*$q
    [decimal]$revenue=$previous.Revenue*$q
    [decimal]$gp=$product*$cfg.ProductGM[$ri]+$installation*$cfg.InstallGM[$ri]+$service*$cfg.ServiceGM[$ri]+$electricity*$cfg.ElectricityGM[$ri]
    [decimal]$op=$gp-$revenue*$cfg.OpexPct[$ri]
    [decimal]$interest=$debt*$rfRefiRate
    [decimal]$pretax=$op-$interest
    [decimal]$tax=if($pretax-gt0){$pretax*$cfg.TaxRate[$ri]}else{[decimal]0}
    [decimal]$nci=$revenue*$cfg.NciPct[$ri]
    [decimal]$ni=$pretax-$tax-$nci
    [decimal]$da=$revenue*$cfg.DAPct[$ri]
    [decimal]$capex=$revenue*$cfg.CapexPct[$ri]
    [decimal]$endNWC=$revenue*$cfg.NWCPct[$ri]
    [decimal]$wc=$endNWC-$previous.EndNWC
    [decimal]$other=$revenue*$cfg.OtherPct[$ri]
    [decimal]$originalInvestment=$capex-$da+$wc+$other
    [decimal]$nopat=if($op-gt0){$op*([decimal]1-$cfg.TaxRate[$ri])}else{[decimal]0}
    [decimal]$requiredInvestment=$cfg.TerminalG/$rfR*$nopat
    [decimal]$totalInvestment=if($requiredInvestment-gt$originalInvestment){$requiredInvestment}else{$originalInvestment}
    [decimal]$additional=$totalInvestment-$originalInvestment
    [decimal]$netBorrowing=$model.L*$totalInvestment
    [decimal]$ownerCash=$ni+$da-$capex-$wc-$other-$additional+$netBorrowing
    return [pscustomobject]@{
        Period=$period;Product=$product;Installation=$installation;Service=$service;Electricity=$electricity;Revenue=$revenue
        EndNWC=$endNWC;OperatingIncome=$op;NetIncome=$ni;DA=$da;Capex=$capex;WCInvestment=$wc;Other=$other
        OriginalInvestment=$originalInvestment;AdditionalInvestment=$additional;NetInvestment=$totalInvestment
        NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;Debt=($debt+$netBorrowing)
    }
}

function C-NoMoatValue($model) {
    [decimal]$pv=0
    foreach($row in $model.Rows){$pv += $row.OwnerCash/(RF-Discount $rfR $row.Period)}
    $previous=$model.Rows[9]; [decimal]$debt=$previous.Debt
    for($period=11;$period-le300;$period++){
        $x=C-NoMoatTailYear $model $period $previous $debt
        $pv += $x.OwnerCash/(RF-Discount $rfR $period)
        $previous=$x; $debt=$x.Debt
    }
    [decimal]$unfloored=$pv+$rfExcessAssets
    return $(if($unfloored-gt0){$unfloored/$rfShares}else{[decimal]0})
}

[decimal]$o1NoMoat=C-NoMoatValue $rfResults['O1'].CorrectedModel
[decimal]$noMoatWeighted=(RF-Weighted 'Corrected')+[decimal]0.40*($o1NoMoat-$rfResults['O1'].Corrected.PerShare)

# Morningstar diagnostic 2: change only the explicit horizon from ten years to
# five, then grow each outcome at its terminal g with P5 operating ratios.
function C-FiveYearValue($cfg) {
    if($cfg.Id-eq'O5'){
        # O5's P5 event and zero recovery are already its valuation mechanism.
        return $rfResults[$cfg.Id].Corrected.PerShare
    }
    $model=Refute-Build $cfg 'nci' $true $true $true
    [decimal]$pv=0
    foreach($row in $model.Rows | Where-Object Period -le 5){$pv += $row.OwnerCash/(RF-Discount $rfR $row.Period)}
    $previous=$model.Rows[4]; [decimal]$debt=$previous.Debt
    for($period=6;$period-le300;$period++){
        $x=Refute-OneTailYear $model $period $previous $debt
        $pv += $x.OwnerCash/(RF-Discount $rfR $period)
        $previous=$x; $debt=$x.Debt
    }
    [decimal]$unfloored=$pv+$rfExcessAssets
    return $(if($unfloored-gt0){$unfloored/$rfShares}else{[decimal]0})
}

$fiveYearValues=@{}
[decimal]$fiveYearWeighted=0
foreach($cfg in $outcomes){
    [decimal]$v=C-FiveYearValue $cfg
    $fiveYearValues[$cfg.Id]=$v
    $fiveYearWeighted += $cfg.Probability*$v
}

Write-Output "Decimal self-test: 2 + 3 = $known"
Write-Output "CONSENSUS ANNUAL INPUTS"
Write-Output ("Revenue FY26 {0}; FY27 {1}; FY28 {2}; adjusted EPS FY26 {3}; FY27 {4}; FY28 {5}" -f
    (C-F $consensus.FY2026Revenue),(C-F $consensus.FY2027Revenue),(C-F $consensus.FY2028Revenue),
    (C-F $consensus.FY2026EPS 2),(C-F $consensus.FY2027EPS 2),(C-F $consensus.FY2028EPS 2))
Write-Output "REBASED COMPARISON"
Write-Output '|Period|Series|Revenue|Net income|EPS|'
Write-Output '|---|---|---:|---:|---:|'
foreach($i in 0,1){
    [string]$period='P'+($i+1)
    [decimal]$cr=if($i-eq0){$consP1Revenue}else{$consP2Revenue}
    [decimal]$cn=if($i-eq0){$consP1NI}else{$consP2NI}
    [decimal]$ce=if($i-eq0){$consP1EPS}else{$consP2EPS}
    Write-Output ("|{0}|Consensus adjusted, rebased|{1}|{2}|{3}|" -f $period,(C-F $cr),(C-F $cn),(C-F $ce 3))
    Write-Output ("|{0}|Probability-weighted model GAAP|{1}|{2}|{3}|" -f $period,(C-F $compareWeightedRows[$i].Revenue),(C-F $compareWeightedRows[$i].NetIncome),(C-F $compareWeightedRows[$i].EPS 3))
    Write-Output ("|{0}|O1 Power Platform GAAP|{1}|{2}|{3}|" -f $period,(C-F $modelRows['O1'][$i].Revenue),(C-F $modelRows['O1'][$i].NetIncome),(C-F $modelRows['O1'][$i].EPS 3))
}
Write-Output "GAP DECOMPOSITION"
Write-Output '|Period|Consensus minus O1 NI|Basis|Scale|Margin remainder|O1 net margin|'
Write-Output '|---|---:|---:|---:|---:|---:|'
foreach($x in $gaps){Write-Output ("|P{0}|{1}|{2}|{3}|{4}|{5}|" -f $x.Period,(C-F $x.Gap),(C-F $x.Basis),(C-F $x.Scale),(C-F $x.Margin),(C-P $x.NetMargin))}
Write-Output ("Basis interest-income run rate: 22.129 x 4 = {0}" -f (C-F $annualInterestIncomeRunRate))
Write-Output "CURRENT BAIRD SELL-SIDE MODEL, REBASED"
Write-Output '|Period|Revenue|Common net income|EPS on run shares|Accepted MW|Product ASP $m/MW|O1 MW|O1 product ASP $m/MW|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|'
Write-Output ("|P1|{0}|{1}|{2}|{3}|{4}|{5}|{6}|" -f (C-F $bairdP1Revenue),(C-F $bairdP1NI),(C-F $bairdP1EPSOnRunShares 3),(C-F $bairdP1MW),(C-F $bairdP1ASP 3),(C-F $outcomes[0].MW[0]),(C-F $outcomes[0].Price[0] 3))
Write-Output ("|P2|{0}|{1}|{2}|{3}|{4}|{5}|{6}|" -f (C-F $bairdP2Revenue),(C-F $bairdP2NI),(C-F $bairdP2EPSOnRunShares 3),(C-F $bairdP2MW),(C-F $bairdP2ASP 3),(C-F $outcomes[0].MW[1]),(C-F $outcomes[0].Price[1] 3))
Write-Output "MORNINGSTAR METHOD DIAGNOSTICS"
Write-Output ("Corrected weighted value {0}; O1 no-moat value {1}; no-moat weighted {2}; effect {3}" -f
    (C-F (RF-Weighted 'Corrected') 4),(C-F $o1NoMoat 4),(C-F $noMoatWeighted 4),(C-F ($noMoatWeighted-(RF-Weighted 'Corrected')) 4))
Write-Output ("Five-year horizon weighted {0}; effect {1}" -f (C-F $fiveYearWeighted 4),(C-F ($fiveYearWeighted-(RF-Weighted 'Corrected')) 4))
foreach($cfg in $outcomes){Write-Output ("{0} five-year horizon {1}" -f $cfg.Id,(C-F $fiveYearValues[$cfg.Id] 4))}
