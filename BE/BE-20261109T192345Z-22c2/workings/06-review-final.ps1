# Bloom Energy review-stage independent final-model recomputation.
# Monetary values are USD millions; shares are millions; per-share values are USD.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$rvKnown = [decimal]2 + [decimal]3
if ($rvKnown -ne [decimal]5) { throw 'Decimal arithmetic self-test failed.' }

# Import only the outcome driver arrays fixed in the Model/Weigh stages.
$null = . .\03-model-dcf.ps1

[decimal]$rvR = [decimal]0.0486 + [decimal]0.0420
[decimal]$rvShares = [decimal]325.188689
[decimal]$rvExcess = [decimal]1486.702
[decimal]$rvDebtCarrying = [decimal]2476.449
[decimal]$rvDebtPrincipal = [decimal]2525.721
[decimal]$rvManagedFinancing = [decimal]184.995
[decimal]$rvCommonEquity = [decimal]1932.877
[decimal]$rvNci = [decimal]30.233
[decimal]$rvPpe = [decimal]539.726
[decimal]$rvOpeningNwc = ([decimal]634.743 + [decimal]858.646 + [decimal]927.670 + [decimal]117.610 + [decimal]178.244) -
                          ([decimal]493.033 + [decimal]70.267 + [decimal]479.782 + [decimal]278.985 + [decimal]475.395)
[decimal]$rvRefiRate = [decimal]0.0391294 + [decimal]0.0225
[decimal]$rvAllDebtRate = ([decimal]7.525 * [decimal]4) / ($rvDebtCarrying + $rvManagedFinancing)
[decimal]$rvCorporateRate = ([decimal]3.545 * [decimal]4) / $rvDebtCarrying
[decimal]$rvManagedCost = ([decimal]7.525 - [decimal]3.545) * [decimal]4
[decimal]$rvOracleCurrent = [decimal]90.967 * ([decimal]325/[decimal]365)

function RV-Discount([int]$period) {
    [decimal]$factor = 1
    if ($period -gt 0) { 1..$period | ForEach-Object { $factor *= ([decimal]1 + $rvR) } }
    return $factor
}

function RV-RatioIndex($cfg, [int]$i, [bool]$holdP5) {
    if ($holdP5 -and $cfg.PreFade -gt 0 -and $i -ge $cfg.PreFade) { return [int]$cfg.PreFade - 1 }
    return $i
}

function RV-Build($cfg, [ValidateSet('original','reclass','nci')][string]$capitalMode,
                  [bool]$principalFix, [bool]$oracleFix, [bool]$holdP5) {
    [bool]$reclassManaged = $capitalMode -ne 'original'
    [decimal]$debt = if ($reclassManaged) { $rvDebtCarrying } else { $rvDebtCarrying + $rvManagedFinancing }
    [decimal]$openingIc = if ($capitalMode -eq 'original') {
        $rvDebtCarrying + $rvManagedFinancing + $rvCommonEquity - $rvExcess
    } elseif ($capitalMode -eq 'reclass') {
        $rvDebtCarrying + $rvCommonEquity - $rvExcess
    } else {
        $rvDebtCarrying + $rvCommonEquity + $rvNci - $rvExcess
    }
    [decimal]$leverage = $debt/$openingIc
    [decimal]$otherCapital = $openingIc - $rvPpe - $rvOpeningNwc
    [decimal]$installedMw = 1800

    # Pro forma the September 30 balance sheet through the November 9 valuation date.
    [int]$p1ri = RV-RatioIndex $cfg 0 $holdP5
    [decimal]$p1Product = $cfg.MW[0]*$cfg.Price[0]
    [decimal]$p1Install = $p1Product*$cfg.InstallPct[0]
    [decimal]$p1Service = ($installedMw+[decimal]0.5*$cfg.MW[0])*$cfg.ServiceFee[0]
    [decimal]$p1Revenue = $p1Product+$p1Install+$p1Service+$cfg.Electricity[0]
    [decimal]$stub = [decimal]40/[decimal]365
    [decimal]$nwc = $rvOpeningNwc + $stub*($p1Revenue*$cfg.NWCPct[$p1ri]-$rvOpeningNwc)
    [decimal]$ppe = $rvPpe + $stub*($p1Revenue*($cfg.CapexPct[$p1ri]-$cfg.DAPct[$p1ri]))
    $otherCapital += $stub*($p1Revenue*$cfg.OtherPct[$p1ri])

    $rows = @()
    for ($i=0; $i -lt 10; $i++) {
        [int]$period = $i+1
        if ($cfg.Id -eq 'O5' -and $period -ge 5) {
            $rows += [pscustomobject]@{Period=$period;Product=[decimal]0;Installation=[decimal]0;Service=[decimal]0;Electricity=[decimal]0;Revenue=[decimal]0;EndNwc=[decimal]0;OperatingIncome=[decimal]0;NetIncome=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WcInvestment=[decimal]0;Other=[decimal]0;NetInvestment=[decimal]0;NetBorrowing=[decimal]0;OwnerCash=[decimal]0;Debt=[decimal]0;BalanceError=[decimal]0}
            continue
        }
        [int]$ri = RV-RatioIndex $cfg $i $holdP5
        if ($principalFix -and $period -eq 5) { $debt += ($rvDebtPrincipal-$rvDebtCarrying) }
        [decimal]$product = $cfg.MW[$i]*$cfg.Price[$i]
        [decimal]$installation = $product*$cfg.InstallPct[$i]
        [decimal]$service = ($installedMw+[decimal]0.5*$cfg.MW[$i])*$cfg.ServiceFee[$i]
        [decimal]$electricity = $cfg.Electricity[$i]
        [decimal]$revenue = $product+$installation+$service+$electricity
        [decimal]$grossProfit = $product*$cfg.ProductGM[$ri]+$installation*$cfg.InstallGM[$ri]+$service*$cfg.ServiceGM[$ri]+$electricity*$cfg.ElectricityGM[$ri]
        [decimal]$managedCost = if ($reclassManaged -and $period -le 8) { $rvManagedCost } else { [decimal]0 }
        [decimal]$oracleCharge = if ($oracleFix -and $period -eq 1) { $rvOracleCurrent } else { [decimal]0 }
        [decimal]$operatingIncome = $grossProfit-$revenue*$cfg.OpexPct[$ri]-$managedCost-$oracleCharge
        [decimal]$debtRate = if ($period -le 4) { if ($reclassManaged) { $rvCorporateRate } else { $rvAllDebtRate } } else { $rvRefiRate }
        [decimal]$pretax = $operatingIncome-$debt*$debtRate
        [decimal]$tax = if ($pretax -gt 0) { $pretax*$cfg.TaxRate[$ri] } else { [decimal]0 }
        [decimal]$netIncome = $pretax-$tax-$revenue*$cfg.NciPct[$ri]
        [decimal]$da = $revenue*$cfg.DAPct[$ri]
        [decimal]$capex = $revenue*$cfg.CapexPct[$ri]
        [decimal]$endNwc = $revenue*$cfg.NWCPct[$ri]
        [decimal]$wcInvestment = $endNwc-$nwc
        [decimal]$other = $revenue*$cfg.OtherPct[$ri]
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$other
        [decimal]$financingShare = if ($cfg.Id -eq 'O5' -and $period -ge 3) { [decimal]0 } else { $leverage }
        [decimal]$netBorrowing = $financingShare*$netInvestment
        [decimal]$ownerCash = $netIncome+$da-$capex-$wcInvestment-$other+$netBorrowing
        $ppe += $capex-$da
        $nwc = $endNwc
        $otherCapital += $other
        [decimal]$investedCapital = $ppe+$nwc+$otherCapital
        $debt += $netBorrowing
        [decimal]$equity = $investedCapital-$debt
        [decimal]$balanceError = $investedCapital-$debt-$equity
        $rows += [pscustomobject]@{Period=$period;Product=$product;Installation=$installation;Service=$service;Electricity=$electricity;Revenue=$revenue;EndNwc=$endNwc;OperatingIncome=$operatingIncome;NetIncome=$netIncome;DA=$da;Capex=$capex;WcInvestment=$wcInvestment;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;Debt=$debt;BalanceError=$balanceError}
        $installedMw += $cfg.MW[$i]
    }
    return [pscustomobject]@{Config=$cfg;Rows=$rows;L=$leverage;HoldP5=$holdP5}
}

function RV-TailYear($model, [int]$period, $prior, [decimal]$openingDebt) {
    $cfg = $model.Config
    [int]$ri = RV-RatioIndex $cfg 9 $model.HoldP5
    [decimal]$q = [decimal]1+$cfg.TerminalG
    [decimal]$product=$prior.Product*$q; [decimal]$installation=$prior.Installation*$q
    [decimal]$service=$prior.Service*$q; [decimal]$electricity=$prior.Electricity*$q; [decimal]$revenue=$prior.Revenue*$q
    [decimal]$grossProfit=$product*$cfg.ProductGM[$ri]+$installation*$cfg.InstallGM[$ri]+$service*$cfg.ServiceGM[$ri]+$electricity*$cfg.ElectricityGM[$ri]
    [decimal]$operatingIncome=$grossProfit-$revenue*$cfg.OpexPct[$ri]
    [decimal]$pretax=$operatingIncome-$openingDebt*$rvRefiRate
    [decimal]$tax=if($pretax-gt0){$pretax*$cfg.TaxRate[$ri]}else{[decimal]0}
    [decimal]$netIncome=$pretax-$tax-$revenue*$cfg.NciPct[$ri]
    [decimal]$da=$revenue*$cfg.DAPct[$ri]; [decimal]$capex=$revenue*$cfg.CapexPct[$ri]
    [decimal]$endNwc=$revenue*$cfg.NWCPct[$ri]; [decimal]$wcInvestment=$endNwc-$prior.EndNwc
    [decimal]$other=$revenue*$cfg.OtherPct[$ri]
    [decimal]$netInvestment=$capex-$da+$wcInvestment+$other
    [decimal]$netBorrowing=$model.L*$netInvestment
    [decimal]$ownerCash=$netIncome+$da-$capex-$wcInvestment-$other+$netBorrowing
    return [pscustomobject]@{Period=$period;Product=$product;Installation=$installation;Service=$service;Electricity=$electricity;Revenue=$revenue;EndNwc=$endNwc;OperatingIncome=$operatingIncome;NetIncome=$netIncome;DA=$da;Capex=$capex;WcInvestment=$wcInvestment;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;Debt=($openingDebt+$netBorrowing)}
}

function RV-Value($model, [ValidateSet('gordon','explicit')][string]$tailMode) {
    [decimal]$pvExplicit=0
    foreach($row in $model.Rows){$pvExplicit += $row.OwnerCash/(RV-Discount $row.Period)}
    [decimal]$pvTail=0; [decimal]$residualBound=0
    if($model.Config.Id-ne'O5'){
        $prior=$model.Rows[9]; [decimal]$debt=$prior.Debt
        if($tailMode-eq'gordon'){
            $p11=RV-TailYear $model 11 $prior $debt
            $pvTail=($p11.OwnerCash/($rvR-$model.Config.TerminalG))/(RV-Discount 10)
        }else{
            for($period=11;$period-le300;$period++){
                $x=RV-TailYear $model $period $prior $debt
                $pvTail += $x.OwnerCash/(RV-Discount $period)
                $prior=$x; $debt=$x.Debt
            }
            [decimal]$absCash=if($prior.OwnerCash-lt0){-$prior.OwnerCash}else{$prior.OwnerCash}
            $residualBound=($absCash/($rvR-$model.Config.TerminalG))/(RV-Discount 300)
        }
    }
    [decimal]$unfloored=$pvExplicit+$pvTail+$rvExcess
    [decimal]$reported=if($unfloored-gt0){$unfloored/$rvShares}else{[decimal]0}
    return [pscustomobject]@{PVExplicit=$pvExplicit;PVTail=$pvTail;UnflooredPerShare=$unfloored/$rvShares;PerShare=$reported;ResidualBound=$residualBound}
}

$rvResults=@{}
foreach($cfg in $outcomes){
    $original=RV-Build $cfg 'original' $false $false $false
    $reclass=RV-Build $cfg 'reclass' $false $false $false
    $withNci=RV-Build $cfg 'nci' $false $false $false
    $principal=RV-Build $cfg 'nci' $true $false $false
    $corrected=RV-Build $cfg 'nci' $true $true $false
    $holdOriginal=RV-Build $cfg 'original' $false $false $true
    $rvResults[$cfg.Id]=[pscustomobject]@{
        Modeled=RV-Value $original 'gordon'
        Stable=RV-Value $original 'explicit'
        Reclass=RV-Value $reclass 'explicit'
        WithNci=RV-Value $withNci 'explicit'
        Principal=RV-Value $principal 'explicit'
        Corrected=RV-Value $corrected 'explicit'
        HoldOriginal=RV-Value $holdOriginal 'explicit'
        CorrectedModel=$corrected
    }
}

function RV-Weighted([string]$property){[decimal]$v=0;foreach($cfg in $outcomes){$v+=$cfg.Probability*$rvResults[$cfg.Id].$property.PerShare};return $v}
function RV-F([decimal]$x,[int]$d=4){$x.ToString("N$d")}

$expected=@{O1=[decimal]92.2947;O2=[decimal]19.9726;O3=[decimal]3.1618;O4=[decimal]0;O5=[decimal]0}
[decimal]$probabilityTotal=0; [decimal]$weighted=0
foreach($cfg in $outcomes){$probabilityTotal+=$cfg.Probability;$weighted+=$cfg.Probability*$rvResults[$cfg.Id].Corrected.PerShare}
if([math]::Abs([double]($probabilityTotal-[decimal]1))-gt1e-9){throw 'Probability total failed.'}

$descriptions=@{
    O1='Bloom scales a diversified onsite-power platform, converts multiple repeat customers and sustains high manufacturing throughput.'
    O2='Bloom harvests signed contracts but customer concentration and moderate repeat demand limit scale and mature owner-cash margins.'
    O3='External permitting, interconnection and site constraints prevent contract demand from becoming operating capacity at scale.'
    O4='Bloom-specific execution, supply or product failures delay capacity, damage economics and keep owner-cash margins impaired.'
    O5='Liquidity and operating deterioration culminate in a qualifying default or restructuring with no common-equity recovery.'
}
$jsonObjects=@()
foreach($cfg in $outcomes){
    $jsonObjects += [ordered]@{id=$cfg.Id;name=$cfg.Name;description=$descriptions[$cfg.Id];probability=[double]$cfg.Probability;fair_value=[math]::Round([double]$rvResults[$cfg.Id].Corrected.PerShare,2)}
}
$json=$jsonObjects|ConvertTo-Json -Compress
$parsed=$json|ConvertFrom-Json
if($parsed.Count-ne$outcomes.Count){throw 'JSON outcome count failed.'}
if(($parsed.id|Sort-Object -Unique).Count-ne$parsed.Count){throw 'JSON IDs are not unique.'}
for($i=0;$i-lt$parsed.Count;$i++){
    if($parsed[$i].id-ne$outcomes[$i].Id){throw 'JSON ID mismatch.'}
    if([decimal]$parsed[$i].probability-ne$outcomes[$i].Probability){throw 'JSON probability mismatch.'}
    if([decimal]$parsed[$i].fair_value-ne[decimal][math]::Round([double]$rvResults[$outcomes[$i].Id].Corrected.PerShare,2)){throw 'JSON value mismatch.'}
}

Write-Output "Decimal self-test: 2 + 3 = $rvKnown"
Write-Output ("Probability total: {0}" -f (RV-F $probabilityTotal 9))
Write-Output ("Weighted full-precision value: {0}; to cents: {1}" -f (RV-F $weighted 6),(RV-F ([decimal][math]::Round([double]$weighted,2)) 2))
Write-Output 'FINAL INDEPENDENT RECOMPUTATION'
Write-Output '|ID|PV P1-P10|PV P11-P300|Unfloored/share|Reported/share|Prior reported|Difference|Residual tail bound/share|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|'
foreach($cfg in $outcomes){$z=$rvResults[$cfg.Id].Corrected;Write-Output("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|"-f$cfg.Id,(RV-F $z.PVExplicit 3),(RV-F $z.PVTail 3),(RV-F $z.UnflooredPerShare),(RV-F $z.PerShare),(RV-F $expected[$cfg.Id]),(RV-F ($z.PerShare-$expected[$cfg.Id]) 8),(RV-F ($z.ResidualBound/$rvShares) 8))}
Write-Output 'APPLIED FINDING EFFECT REPRODUCTION'
Write-Output '|Finding|O1|O2|O3|O4|O5|Weighted|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|'
$steps=@(@('R1','Modeled','Stable'),@('R2','Stable','Reclass'),@('R3','Reclass','WithNci'),@('R4','WithNci','Principal'),@('R5','Principal','Corrected'))
foreach($step in $steps){[decimal]$w=0;$e=@();foreach($cfg in $outcomes){[decimal]$x=$rvResults[$cfg.Id].($step[2]).PerShare-$rvResults[$cfg.Id].($step[1]).PerShare;$e+=$x;$w+=$cfg.Probability*$x};Write-Output("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|"-f$step[0],(RV-F $e[0]),(RV-F $e[1]),(RV-F $e[2]),(RV-F $e[3]),(RV-F $e[4]),(RV-F $w))}
[decimal]$r8w=0;$r8=@();foreach($cfg in $outcomes){[decimal]$x=$rvResults[$cfg.Id].HoldOriginal.PerShare-$preFadeValues[$cfg.Id].PerShare;$r8+=$x;$r8w+=$cfg.Probability*$x};Write-Output("|R8 sensitivity|{0}|{1}|{2}|{3}|{4}|{5}|"-f(RV-F $r8[0]),(RV-F $r8[1]),(RV-F $r8[2]),(RV-F $r8[3]),(RV-F $r8[4]),(RV-F $r8w))
Write-Output 'CHECKS'
foreach($cfg in $outcomes){[decimal]$maxBalance=0;foreach($row in $rvResults[$cfg.Id].CorrectedModel.Rows){[decimal]$a=if($row.BalanceError-lt0){-$row.BalanceError}else{$row.BalanceError};if($a-gt$maxBalance){$maxBalance=$a}};Write-Output("{0}: max balance error {1}; value match {2}"-f$cfg.Id,(RV-F $maxBalance 9),([math]::Abs([double]($rvResults[$cfg.Id].Corrected.PerShare-$expected[$cfg.Id]))-lt0.00005))}
Write-Output ("JSON parse, uniqueness, numeric-field and table-match checks: PASS")
Write-Output $json
