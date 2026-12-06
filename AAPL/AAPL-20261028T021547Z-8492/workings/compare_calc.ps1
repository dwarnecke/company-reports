$ErrorActionPreference = "Stop"

# Load the model inputs and the refute-stage corrections. The dot-sourced script
# performs its own known-value arithmetic check and reconstructs every prior value.
$null = . .\refute_calc.ps1

function CDec([string]$x) { [decimal]$x }
function CF2([decimal]$x) { "{0:F2}" -f $x }
function CF3([decimal]$x) { "{0:F3}" -f $x }

"COMPARE_KNOWN|$([decimal]7 / [decimal]4)"

function Get-CorrectedScenario([string]$id) {
    $c = $Configs | Where-Object { $_.Id -eq $id }
    $b = Build-Scenario $c $false
    if ($id -eq "O4") {
        return @{ Config=$c; Built=$b; Rows=$o4Rows; Terminal=$o4Terminal }
    }
    return @{ Config=$c; Built=$b; Rows=$b.Rows; Terminal=$b.Terminal }
}

function Get-PvAtRate($rows, [decimal]$terminalOwnerCash, [decimal]$discountRate, [decimal]$g) {
    [decimal]$factor=1
    [decimal]$explicit=0
    foreach($row in $rows) {
        $factor=$factor*((CDec "1")+$discountRate)
        $explicit=$explicit+$row.OwnerCash/$factor
    }
    [decimal]$tv=$terminalOwnerCash/($discountRate-$g)
    [decimal]$pvTv=$tv/$factor
    [decimal]$equity=$explicit+$pvTv+$ExcessAssets
    return @{ Explicit=$explicit; PvTerminal=$pvTv; PerShare=$equity/$Shares }
}

function Get-TerminalAtGrowth($c, $b, [decimal]$g, [bool]$returnToHurdle) {
    $last=$b.Rows[9]
    [decimal]$rev11=$last.Revenue*((CDec "1")+$g)
    [decimal]$products11=$last.Products*((CDec "1")+$g)
    [decimal]$services11=$last.Services*((CDec "1")+$g)
    [decimal]$gross11=$products11*$c.ProductGm[9]+$services11*$c.ServicesGm[9]
    [decimal]$op11=$gross11-$rev11*$c.Rd[9]-$rev11*$c.Sga[9]
    [decimal]$fin11=$Debt*$c.InterestRate[9]
    [decimal]$pretax11=$op11-$fin11
    [decimal]$tax11=$pretax11*$c.Tax[9]
    [decimal]$ni11=$pretax11-$tax11
    [decimal]$da11=$rev11*$c.Da[9]
    [decimal]$capex11=$rev11*$c.Capex[9]
    [decimal]$wc11=($rev11-$last.Revenue)*$c.WcIntensity
    if ($c.Id -eq "O4") {
        [decimal]$nwcRatio=(CDec "-48903")/(CDec "466823")
        $wc11=($rev11-$last.Revenue)*$nwcRatio
    }
    [decimal]$nopat10=$last.OpIncome*((CDec "1")-$c.Tax[9])
    [decimal]$nopat11=$op11*((CDec "1")-$c.Tax[9])
    [decimal]$other11=$rev11*$c.Other[9]
    [decimal]$netReinvestment=$capex11-$da11+$wc11+$other11
    if ($returnToHurdle) {
        $netReinvestment=($nopat11-$nopat10)/$R
        $other11=$netReinvestment-($capex11-$da11)-$wc11
    }
    [decimal]$owner11=$ni11-$netReinvestment
    return @{ OwnerCash=$owner11; Revenue=$rev11; NetIncome=$ni11; NetReinvestment=$netReinvestment; Nopat10=$nopat10; Nopat11=$nopat11; Other=$other11; Wc=$wc11 }
}

# Exact corrected baseline and discount-rate diagnostics.
$baselineValues=@{}
$rateDiagnostics=@{}
foreach($testRate in @((CDec "0.089"),(CDec "0.075"),(CDec "0.065"))) {
    [decimal]$weighted=0
    foreach($c in $Configs) {
        $s=Get-CorrectedScenario $c.Id
        $v=Get-PvAtRate $s.Rows $s.Terminal.OwnerCash $testRate $c.G
        $weighted=$weighted+$c.Probability*$v.PerShare
    }
    $rateDiagnostics[("{0:F3}" -f $testRate)]=$weighted
    "RATE|$(CF3 $testRate)|Weighted=$(CF2 $weighted)"
}
foreach($c in $Configs) {
    $s=Get-CorrectedScenario $c.Id
    $v=Get-PvAtRate $s.Rows $s.Terminal.OwnerCash $R $c.G
    $baselineValues[$c.Id]=$v.PerShare
    "BASEVALUE|$($c.Id)|$(CF2 $v.PerShare)"
}
[decimal]$baselineWeighted=0
foreach($c in $Configs) { $baselineWeighted=$baselineWeighted+$c.Probability*$baselineValues[$c.Id] }
"BASEWEIGHTED|$(CF2 $baselineWeighted)"

# Change only the terminal-growth convention, rebuilding P11 owner cash from
# each path's disclosed terminal ratios. O4 retains the no-moat return-to-r rule.
foreach($testG in @((CDec "0.025"),(CDec "0.035"))) {
    [decimal]$weighted=0
    foreach($c in $Configs) {
        $s=Get-CorrectedScenario $c.Id
        $returnToHurdle=($c.Id -eq "O4")
        $t=Get-TerminalAtGrowth $c $s.Built $testG $returnToHurdle
        $v=Get-PvAtRate $s.Rows $t.OwnerCash $R $testG
        $weighted=$weighted+$c.Probability*$v.PerShare
        "GROWTH|$(CF3 $testG)|$($c.Id)|Owner11=$(CF2 $t.OwnerCash)|Value=$(CF2 $v.PerShare)"
    }
    "GROWTH_WEIGHTED|$(CF3 $testG)|$(CF2 $weighted)|Delta=$(CF2 ($weighted-$baselineWeighted))"
}

# Change only the perpetual return on new operating capital: all terminal
# incremental NOPAT is supported by reinvestment at r. O4 already uses this rule.
[decimal]$ronicWeighted=0
foreach($c in $Configs) {
    $s=Get-CorrectedScenario $c.Id
    $t=Get-TerminalAtGrowth $c $s.Built $c.G $true
    $v=Get-PvAtRate $s.Rows $t.OwnerCash $R $c.G
    $ronicWeighted=$ronicWeighted+$c.Probability*$v.PerShare
    "RONIC_R|$($c.Id)|Reinvestment=$(CF2 $t.NetReinvestment)|Owner11=$(CF2 $t.OwnerCash)|Value=$(CF2 $v.PerShare)|Delta=$(CF2 ($v.PerShare-$baselineValues[$c.Id]))"
}
"RONIC_R_WEIGHTED|$(CF2 $ronicWeighted)|Delta=$(CF2 ($ronicWeighted-$baselineWeighted))"

function Get-TwentyYearValue($c) {
    $s=Get-CorrectedScenario $c.Id
    if ($c.Id -eq "O4") {
        return (Get-PvAtRate $s.Rows $s.Terminal.OwnerCash $R $c.G).PerShare
    }
    $rows=@()
    foreach($x in $s.Built.Rows) { $rows += ,@{OwnerCash=$x.OwnerCash} }
    $last=$s.Built.Rows[9]
    [decimal]$revenue=$last.Revenue
    [decimal]$products=$last.Products
    [decimal]$services=$last.Services
    [decimal]$opIncome=$last.OpIncome
    [decimal]$netIncome=$last.NetIncome
    for($year=11;$year -le 20;$year++) {
        [decimal]$prevRevenue=$revenue
        $revenue=$revenue*((CDec "1")+$c.G)
        $products=$products*((CDec "1")+$c.G)
        $services=$services*((CDec "1")+$c.G)
        [decimal]$gross=$products*$c.ProductGm[9]+$services*$c.ServicesGm[9]
        $opIncome=$gross-$revenue*$c.Rd[9]-$revenue*$c.Sga[9]
        [decimal]$pretax=$opIncome-$Debt*$c.InterestRate[9]
        $netIncome=$pretax*((CDec "1")-$c.Tax[9])
        [decimal]$da=$revenue*$c.Da[9]
        [decimal]$capex=$revenue*$c.Capex[9]
        [decimal]$wc=($revenue-$prevRevenue)*$c.WcIntensity
        [decimal]$other=$revenue*$c.Other[9]
        [decimal]$owner=$netIncome+$da-$capex-$wc-$other
        $rows += ,@{OwnerCash=$owner}
    }
    [decimal]$rev21=$revenue*((CDec "1")+$c.G)
    [decimal]$products21=$products*((CDec "1")+$c.G)
    [decimal]$services21=$services*((CDec "1")+$c.G)
    [decimal]$gross21=$products21*$c.ProductGm[9]+$services21*$c.ServicesGm[9]
    [decimal]$op21=$gross21-$rev21*$c.Rd[9]-$rev21*$c.Sga[9]
    [decimal]$ni21=($op21-$Debt*$c.InterestRate[9])*((CDec "1")-$c.Tax[9])
    [decimal]$nopat20=$opIncome*((CDec "1")-$c.Tax[9])
    [decimal]$nopat21=$op21*((CDec "1")-$c.Tax[9])
    [decimal]$netReinvestment21=($nopat21-$nopat20)/$R
    [decimal]$owner21=$ni21-$netReinvestment21
    return (Get-PvAtRate $rows $owner21 $R $c.G).PerShare
}

[decimal]$twentyWeighted=0
foreach($c in $Configs) {
    [decimal]$v=(Get-TwentyYearValue $c)
    $twentyWeighted=$twentyWeighted+$c.Probability*$v
    "MOAT20|$($c.Id)|Value=$(CF2 $v)|Delta=$(CF2 ($v-$baselineValues[$c.Id]))"
}
"MOAT20_WEIGHTED|$(CF2 $twentyWeighted)|Delta=$(CF2 ($twentyWeighted-$baselineWeighted))"

# Consensus is re-based to the model's fixed share count. Period 1/2 dates are
# close to, but not identical with, Apple's FY2027/FY2028 fiscal years.
$consensus=@(
    @{Year="FY2027"; Revenue=(CDec "524400"); NetIncome=(CDec "138100"); Eps=(CDec "9.60")},
    @{Year="FY2028"; Revenue=(CDec "563800"); NetIncome=(CDec "153600"); Eps=(CDec "10.67")}
)
foreach($x in $consensus) {
    [decimal]$fixedShareEps=$x.NetIncome/$Shares
    [decimal]$impliedShares=$x.NetIncome/$x.Eps
    "CONSENSUS|$($x.Year)|Revenue=$($x.Revenue)|NI=$($x.NetIncome)|PUBLISHED_EPS=$($x.Eps)|FIXED_SHARE_EPS=$(CF2 $fixedShareEps)|IMPLIED_SHARES=$(CF2 $impliedShares)"
    [decimal]$shareDiagnostic=$baselineWeighted*$Shares/$impliedShares
    "SHARE_DIAGNOSTIC|$($x.Year)|Value=$(CF2 $shareDiagnostic)|Delta=$(CF2 ($shareDiagnostic-$baselineWeighted))"
}
for($i=0;$i -lt 2;$i++) {
    [decimal]$weightedRevenue=0
    [decimal]$weightedNi=0
    foreach($c in $Configs) {
        if ($c.Id -eq "O5") { continue }
        $b=Build-Scenario $c $false
        $weightedRevenue=$weightedRevenue+$c.Probability*$b.Rows[$i].Revenue
        $weightedNi=$weightedNi+$c.Probability*$b.Rows[$i].NetIncome
        "MODELCONSENSUS|P$($i+1)|$($c.Id)|Revenue=$(CF2 $b.Rows[$i].Revenue)|NI=$(CF2 $b.Rows[$i].NetIncome)|EPS=$(CF2 ($b.Rows[$i].NetIncome/$Shares))"
    }
    "MODELCONSENSUS_WEIGHTED|P$($i+1)|Revenue=$(CF2 $weightedRevenue)|NI=$(CF2 $weightedNi)|EPS=$(CF2 ($weightedNi/$Shares))"
}

# Probability total recheck.
[decimal]$probabilityTotal=(CDec "0.002")
foreach($c in $Configs) { $probabilityTotal=$probabilityTotal+$c.Probability }
"PROBABILITY|$probabilityTotal"
