$ErrorActionPreference = 'Stop'

# Load the original disclosed driver arrays, suppressing the model report.
$discard = . .\model_calc.ps1

function DV([string]$x) { [decimal]$x }

$reviewRate = DV '0.0918'
$reviewGrowth = DV '0.02'
$reviewShares = DV '951.880958'
$reviewAssets = DV '700.5'
$reviewOpeningNwc = DV '48'
$reviewParentDebt = DV '712'
$reviewParentInterest = DV '4.34'
$reviewPropertyRate = (
    (DV '275')*(DV '0.0656') + (DV '291')*(DV '0.0650') +
    (DV '125')*(DV '0.0658') + (DV '100')*(DV '0.0641') +
    (DV '625')*(DV '0.0375') + (DV '200')*(DV '0.1250') +
    (DV '150')*(DV '0.1250')
) / (DV '1766')

function Review-Outcome($driver) {
    $revenues=@(); $principalRevenues=@(); $serviceRevenues=@(); $homeCounts=@()
    $inventories=@(); $assetDebts=@(); $nwcs=@(); $wcInvestments=@(); $interests=@()
    $netIncomes=@(); $ownerCash=@(); $pvCash=@(); $ppes=@(); $economicOther=@(); $balanceGaps=@()
    $priorNwc=$reviewOpeningNwc; $priorPpe=DV '24'; $priorOther=DV '0'; $factor=DV '1'; $pvExplicit=DV '0'

    for($i=0;$i -lt 10;$i++) {
        $homeCount=$driver.Homes[$i]
        $service=$driver.ServiceRevenue[$i]
        $principal=$homeCount*$driver.PriceK[$i]/(DV '1000')
        $revenue=$principal+$service

        if($i -eq 9 -and $driver.Id -in @('O1','O3','O4')) {
            $revenueCap=$revenues[8]*(DV '1.04')
            if($revenue -gt $revenueCap) {
                $revenue=$revenueCap
                if($principal -eq 0) {
                    $service=$revenueCap
                } else {
                    $principal=$revenueCap-$service
                    $homeCount=$principal*(DV '1000')/$driver.PriceK[$i]
                }
            }
        }

        $ebitMargin=$driver.Ebit[$i]/$driver.Revenue[$i]
        if($driver.PrincipalRevenue[$i] -ne 0) {
            $inventoryDays=$driver.Inventory[$i]*(DV '365')/($driver.PrincipalRevenue[$i]*((DV '1')-$driver.GrossMargin[$i]))
        } else {$inventoryDays=DV '0'}
        if($driver.Inventory[$i] -ne 0) {$advanceRate=$driver.AssetDebt[$i]/$driver.Inventory[$i]} else {$advanceRate=DV '0'}

        $inventory=$principal*((DV '1')-$driver.GrossMargin[$i])*$inventoryDays/(DV '365')
        $assetDebt=$inventory*$advanceRate
        $otherCa=$revenue*(DV '0.01'); $ap=$revenue*(DV '0.015')
        $nwc=$inventory+$otherCa-$ap-$assetDebt
        $wc=$nwc-$priorNwc
        $interest=$assetDebt*$reviewPropertyRate+$reviewParentInterest
        $ebit=$revenue*$ebitMargin
        $netIncome=$ebit-$interest
        $other=$driver.OtherReinvestment[$i]
        $cash=$netIncome+$driver.Da[$i]-$driver.Capex[$i]-$wc-$other

        $ppe=$priorPpe+$driver.Capex[$i]-$driver.Da[$i]
        $economic=$priorOther+$other
        $equity=(DV '500')+$inventory+$otherCa+$ppe+$economic-$ap-$assetDebt-$reviewParentDebt
        $gap=((DV '500')+$inventory+$otherCa+$ppe+$economic)-($ap+$assetDebt+$reviewParentDebt+$equity)

        $factor=$factor*((DV '1')+$reviewRate)
        $pv=$cash/$factor; $pvExplicit+=$pv

        $revenues+=$revenue; $principalRevenues+=$principal; $serviceRevenues+=$service; $homeCounts+=$homeCount
        $inventories+=$inventory; $assetDebts+=$assetDebt; $nwcs+=$nwc; $wcInvestments+=$wc
        $interests+=$interest; $netIncomes+=$netIncome; $ownerCash+=$cash; $pvCash+=$pv
        $ppes+=$ppe; $economicOther+=$economic; $balanceGaps+=$gap
        $priorNwc=$nwc; $priorPpe=$ppe; $priorOther=$economic
    }

    $terminalEbitMargin=$driver.Ebit[9]/$driver.Revenue[9]
    if($driver.PrincipalRevenue[9] -ne 0) {
        $terminalDays=$driver.Inventory[9]*(DV '365')/($driver.PrincipalRevenue[9]*((DV '1')-$driver.GrossMargin[9]))
    } else {$terminalDays=DV '0'}
    if($driver.Inventory[9] -ne 0) {$terminalAdvance=$driver.AssetDebt[9]/$driver.Inventory[9]} else {$terminalAdvance=DV '0'}

    $revenue11=$revenues[9]*((DV '1')+$reviewGrowth)
    $principal11=$principalRevenues[9]*((DV '1')+$reviewGrowth)
    $service11=$serviceRevenues[9]*((DV '1')+$reviewGrowth)
    $inventory11=$principal11*((DV '1')-$driver.GrossMargin[9])*$terminalDays/(DV '365')
    $assetDebt11=$inventory11*$terminalAdvance
    $nwc11=$inventory11+$revenue11*(DV '0.01')-$revenue11*(DV '0.015')-$assetDebt11
    $wc11=$nwc11-$nwcs[9]
    $interest11=$assetDebt11*$reviewPropertyRate+$reviewParentInterest
    $pretax11=$revenue11*$terminalEbitMargin-$interest11
    if($pretax11 -gt 0){$tax11=$pretax11*(DV '0.25')}else{$tax11=DV '0'}
    $netIncome11=$pretax11-$tax11
    $da11=$revenue11*($driver.Da[9]/$revenues[9])
    $capex11=$revenue11*($driver.Capex[9]/$revenues[9])
    $other11=$driver.OtherReinvestment[9]*((DV '1')+$reviewGrowth)
    $cash11=$netIncome11+$da11-$capex11-$wc11-$other11
    $terminalValue=$cash11/($reviewRate-$reviewGrowth)
    $pvTerminal=$terminalValue/$factor
    $businessValue=$pvExplicit+$pvTerminal
    $unfloored=$businessValue+$reviewAssets
    if($unfloored -gt 0){$equityValue=$unfloored}else{$equityValue=DV '0'}

    [pscustomobject]@{
        Id=$driver.Id; Homes=$homeCounts; PrincipalRevenue=$principalRevenues; ServiceRevenue=$serviceRevenues;
        Revenue=$revenues; Inventory=$inventories; AssetDebt=$assetDebts; Nwc=$nwcs; WcInvestment=$wcInvestments;
        Interest=$interests; NetIncome=$netIncomes; OwnerCash=$ownerCash; PvCash=$pvCash; BalanceGap=$balanceGaps;
        TerminalRevenue=$revenue11; TerminalPrincipal=$principal11; TerminalService=$service11;
        TerminalOwnerCash=$cash11; TerminalValue=$terminalValue; PvExplicit=$pvExplicit; PvTerminal=$pvTerminal;
        BusinessValue=$businessValue; Unfloored=$unfloored; PerShare=$equityValue/$reviewShares
    }
}

$drivers=@($o1,$o2,$o3,$o4)
$reviewed=@($drivers | ForEach-Object {Review-Outcome $_})
$expected=@((DV '1.290382411806368209205780836'),(DV '0'),(DV '0.1248305717158976240766576082'),(DV '0'))
$probabilities=@((DV '0.25'),(DV '0.34'),(DV '0.13'),(DV '0.22'))

'KNOWN TEST: ' + ((DV '100')/((DV '1.0918')*(DV '1.0918')))
'PROPERTY RATE: ' + $reviewPropertyRate
'CONTINUING OUTCOMES'
$weighted=DV '0'
for($i=0;$i -lt 4;$i++) {
    $x=$reviewed[$i]
    $weighted += $x.PerShare*$probabilities[$i]
    $maxGap=($x.BalanceGap | Measure-Object -Maximum).Maximum
    "$($x.Id) recomputed=$($x.PerShare) earlier=$($expected[$i]) difference=$($x.PerShare-$expected[$i]) explicitPV=$($x.PvExplicit) pvTV=$($x.PvTerminal) TV=$($x.TerminalValue) unfloored=$($x.Unfloored) maxBalanceGap=$maxGap"
}

# Recompute distress mechanisms from the previously recorded waterfall drivers.
$proFormaCash=(DV '896')+(DV '650')-(DV '158')-(DV '52.5')-(DV '135')
$inventoryProceeds=(DV '1845')*(DV '0.80')
$otherAssetProceeds=((DV '13')+(DV '30')+(DV '24')+(DV '10')+(DV '3')+(DV '74'))*(DV '0.25')
$liquidationGross=$proFormaCash+(DV '66')+$inventoryProceeds+$otherAssetProceeds
$liquidationClaims=(DV '1762')+(DV '712')+(DV '78')+(DV '3')+(DV '8')+(DV '150')
$commonRecovery=$liquidationGross-$liquidationClaims
$o6Unfloored=((DV '-100')+$commonRecovery)/((DV '1')+$reviewRate)
$o6Value=if($o6Unfloored -gt 0){$o6Unfloored/$reviewShares}else{DV '0'}
$o5Unfloored=(DV '-300')/((DV '1')+$reviewRate)+(DV '-150')/(((DV '1')+$reviewRate)*((DV '1')+$reviewRate))
$o5Value=if($o5Unfloored -gt 0){$o5Unfloored/$reviewShares}else{DV '0'}

$allProb=(DV '0.25')+(DV '0.34')+(DV '0.13')+(DV '0.22')+(DV '0.04')+(DV '0.02')
$weighted += $o5Value*(DV '0.04')+$o6Value*(DV '0.02')
"O5 unfloored=$o5Unfloored value=$o5Value"
"O6 gross=$liquidationGross claims=$liquidationClaims recovery=$commonRecovery unfloored=$o6Unfloored value=$o6Value"
"probabilityTotal=$allProb weightedExact=$weighted weightedRounded=$('{0:N2}' -f $weighted)"

'CORRECTED P10 DRIVER ROWS'
foreach($idx in @(0,2,3)) {
    $x=$reviewed[$idx]
    "$($x.Id) homes=$($x.Homes[9]) principal=$($x.PrincipalRevenue[9]) service=$($x.ServiceRevenue[9]) revenue=$($x.Revenue[9]) identity=$(($x.PrincipalRevenue[9]+$x.ServiceRevenue[9])-$x.Revenue[9]) P11principal=$($x.TerminalPrincipal) P11service=$($x.TerminalService) P11revenue=$($x.TerminalRevenue)"
}

# Previously disclosed unresolved sensitivities, carried forward rather than applied.
$baseWeighted=DV '0.3388235772746587434314106981'
$fullWcWeighted=DV '0.3215786155685831152847478843'
$noOtherWeighted=DV '0.4300923049891242230278103370'
"fullWcEffect=$($fullWcWeighted-$baseWeighted) noOtherEffect=$($noOtherWeighted-$baseWeighted)"
