$ErrorActionPreference = 'Stop'

# Load only the disclosed driver arrays; every cash-flow and valuation formula below is rebuilt.
$discard = . .\model_calc.ps1

function DV([string]$x) { [decimal]$x }

$contractualPropertyRate = (
    (DV '275')*(DV '0.0656') + (DV '291')*(DV '0.0650') +
    (DV '125')*(DV '0.0658') + (DV '100')*(DV '0.0641') +
    (DV '625')*(DV '0.0375') + (DV '200')*(DV '0.1250') +
    (DV '150')*(DV '0.1250')
) / (DV '1766')

function Recompute-Outcome {
    param(
        $Source,
        [decimal]$Shares,
        [decimal]$PropertyRate,
        [bool]$FixFade,
        [bool]$FullWorkingCapital,
        [bool]$RemoveOtherReinvestment,
        [decimal]$DiscountRate = (DV '0.0918')
    )

    $growth = DV '0.02'; $terminalTax = DV '0.25'; $excessAssets = DV '700.5'
    $openingNwc = if ($FullWorkingCapital) { DV '1810' } else { DV '48' }
    $priorNwc = $openingNwc
    $factor = DV '1'; $pvExplicit = DV '0'
    $revenues=@(); $principalRevenues=@(); $serviceRevenues=@(); $homesOut=@(); $inventories=@(); $assetDebts=@(); $nwcs=@()
    $wcInvestments=@(); $interests=@(); $netIncomes=@(); $ownerCash=@(); $pvCash=@()
    $otherCa=@(); $aps=@(); $ppes=@(); $economicOther=@(); $equities=@(); $balanceGaps=@()
    $priorPpe=DV '24'; $priorEconomic=DV '0'

    for($i=0; $i -lt 10; $i++) {
        $ebitMargin=$Source.Ebit[$i]/$Source.Revenue[$i]
        $inventoryDays=if($Source.PrincipalRevenue[$i] -ne 0){$Source.Inventory[$i]*(DV '365')/($Source.PrincipalRevenue[$i]*((DV '1')-$Source.GrossMargin[$i]))}else{DV '0'}
        $advanceRate=if($Source.Inventory[$i] -ne 0){$Source.AssetDebt[$i]/$Source.Inventory[$i]}else{DV '0'}
        $homeCount = $Source.Homes[$i]
        $service = $Source.ServiceRevenue[$i]
        $principal = $homeCount*$Source.PriceK[$i]/(DV '1000')
        $revenue = $principal + $service
        if($FixFade -and $i -eq 9 -and $Source.Id -in @('O1','O3','O4')) {
            $cap = $revenues[8]*(DV '1.04')
            if($revenue -gt $cap) {
                $revenue=$cap
                if($principal -eq 0) {
                    # O3 is entirely service revenue by P10; fade the service driver itself.
                    $service=$cap
                } else {
                    # O1/O4 retain the service driver and fade resale volume at the stated price.
                    $principal=$cap-$service
                    $homeCount=$principal*(DV '1000')/$Source.PriceK[$i]
                }
            }
        }
        $inventory = $principal*((DV '1')-$Source.GrossMargin[$i])*$inventoryDays/(DV '365')
        $rollingDebt = $inventory*$advanceRate
        $assetDebt = if($FullWorkingCapital) { DV '1762' } else { $rollingDebt }
        $oca=$revenue*(DV '0.01'); $ap=$revenue*(DV '0.015')
        $nwc = if($FullWorkingCapital) { $inventory+$oca-$ap } else { $inventory+$oca-$ap-$rollingDebt }
        $wc=$nwc-$priorNwc
        $interest=$assetDebt*$PropertyRate+(DV '4.34')
        $ebit=$revenue*$ebitMargin
        $ni=$ebit-$interest
        $other = if($RemoveOtherReinvestment) { DV '0' } else { $Source.OtherReinvestment[$i] }
        $ocf=$ni+$Source.Da[$i]-$Source.Capex[$i]-$wc-$other
        $ppe=$priorPpe+$Source.Capex[$i]-$Source.Da[$i]
        $econ=$priorEconomic+$other
        $equity=(DV '500')+$inventory+$oca+$ppe+$econ-$ap-$assetDebt-(DV '712')
        $gap=((DV '500')+$inventory+$oca+$ppe+$econ)-($ap+$assetDebt+(DV '712')+$equity)

        $factor=$factor*((DV '1')+$DiscountRate); $pv=$ocf/$factor; $pvExplicit+=$pv
        $revenues+=$revenue; $principalRevenues+=$principal; $serviceRevenues+=$service; $homesOut+=$homeCount
        $inventories+=$inventory; $assetDebts+=$assetDebt
        $nwcs+=$nwc; $wcInvestments+=$wc; $interests+=$interest; $netIncomes+=$ni; $ownerCash+=$ocf; $pvCash+=$pv
        $otherCa+=$oca; $aps+=$ap; $ppes+=$ppe; $economicOther+=$econ; $equities+=$equity; $balanceGaps+=$gap
        $priorNwc=$nwc; $priorPpe=$ppe; $priorEconomic=$econ
    }

    $terminalEbitMargin=$Source.Ebit[9]/$Source.Revenue[9]
    $terminalInventoryDays=if($Source.PrincipalRevenue[9] -ne 0){$Source.Inventory[9]*(DV '365')/($Source.PrincipalRevenue[9]*((DV '1')-$Source.GrossMargin[9]))}else{DV '0'}
    $terminalAdvanceRate=if($Source.Inventory[9] -ne 0){$Source.AssetDebt[9]/$Source.Inventory[9]}else{DV '0'}
    $rev11=$revenues[9]*((DV '1')+$growth)
    $principal11=$principalRevenues[9]*((DV '1')+$growth)
    $inv11=$principal11*((DV '1')-$Source.GrossMargin[9])*$terminalInventoryDays/(DV '365')
    $rollingDebt11=$inv11*$terminalAdvanceRate
    $assetDebt11=if($FullWorkingCapital){DV '1762'}else{$rollingDebt11}
    $nwc11=if($FullWorkingCapital){$inv11+$rev11*(DV '0.01')-$rev11*(DV '0.015')}else{$inv11+$rev11*(DV '0.01')-$rev11*(DV '0.015')-$rollingDebt11}
    $wc11=$nwc11-$nwcs[9]
    $interest11=$assetDebt11*$PropertyRate+(DV '4.34')
    $pretax11=$rev11*$terminalEbitMargin-$interest11
    $tax11=if($pretax11 -gt 0){$pretax11*$terminalTax}else{DV '0'}
    $ni11=$pretax11-$tax11
    $da11=$rev11*($Source.Da[9]/$revenues[9]); $capex11=$rev11*($Source.Capex[9]/$revenues[9])
    $other11=if($RemoveOtherReinvestment){DV '0'}else{$Source.OtherReinvestment[9]*((DV '1')+$growth)}
    $ocf11=$ni11+$da11-$capex11-$wc11-$other11
    $terminal=$ocf11/($DiscountRate-$growth); $pvTerminal=$terminal/$factor
    $business=$pvExplicit+$pvTerminal; $unfloored=$business+$excessAssets
    $equityValue=if($unfloored -gt 0){$unfloored}else{DV '0'}

    [pscustomobject]@{
        Id=$Source.Id; Revenue=$revenues; PrincipalRevenue=$principalRevenues; ServiceRevenue=$serviceRevenues;
        Homes=$homesOut; Inventory=$inventories;
        AssetDebt=$assetDebts; Nwc=$nwcs; WcInvestment=$wcInvestments; Interest=$interests;
        NetIncome=$netIncomes; OwnerCash=$ownerCash; PvCash=$pvCash; OtherCa=$otherCa; Ap=$aps;
        Ppe=$ppes; EconomicOther=$economicOther; Equity=$equities; BalanceGap=$balanceGaps;
        TerminalRevenue=$rev11; TerminalOwnerCash=$ocf11; TerminalValue=$terminal;
        PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; BusinessValue=$business;
        Unfloored=$unfloored; EquityValue=$equityValue; PerShare=$equityValue/$Shares
    }
}

$sources=@($o1,$o2,$o3,$o4)
$variants=[ordered]@{}
$variants['modeled']=@($sources|ForEach-Object {Recompute-Outcome $_ (DV '1061.509') (DV '0.06') $false $false $false})
$variants['shares']=@($sources|ForEach-Object {Recompute-Outcome $_ (DV '951.880958') (DV '0.06') $false $false $false})
$variants['interest']=@($sources|ForEach-Object {Recompute-Outcome $_ (DV '951.880958') $contractualPropertyRate $false $false $false})
$variants['fade']=@($sources|ForEach-Object {Recompute-Outcome $_ (DV '951.880958') $contractualPropertyRate $true $false $false})
$variants['fullwc']=@($sources|ForEach-Object {Recompute-Outcome $_ (DV '951.880958') $contractualPropertyRate $true $true $false})
$variants['noother']=@($sources|ForEach-Object {Recompute-Outcome $_ (DV '951.880958') $contractualPropertyRate $true $false $true})
$variants['joint_unapplied']=@($sources|ForEach-Object {Recompute-Outcome $_ (DV '951.880958') $contractualPropertyRate $true $true $true})

'KNOWN TEST: ' + ((DV '100')/((DV '1.0918')*(DV '1.0918')))
'PROPERTY RATE: ' + $contractualPropertyRate
foreach($key in $variants.Keys){
    $vals=$variants[$key]
    $weighted=$vals[0].PerShare*(DV '0.25')+$vals[1].PerShare*(DV '0.34')+$vals[2].PerShare*(DV '0.13')+$vals[3].PerShare*(DV '0.22')
    "VARIANT $key WEIGHTED $weighted"
    foreach($x in $vals){
        "$($x.Id) perShare=$($x.PerShare) unfloored=$($x.Unfloored) explicitPV=$($x.PvExplicit) pvTV=$($x.PvTerminal) P10rev=$($x.Revenue[9]) P10ocf=$($x.OwnerCash[9]) TVocf=$($x.TerminalOwnerCash) maxGap=$(($x.BalanceGap|Measure-Object -Maximum).Maximum)"
    }
}

'BASELINE TTM:'
$ttmRevenue=(DV '4371')+(DV '1603')-(DV '2720')
$ttmNi=(DV '-1300')+(DV '-335')-(DV '-114')
$ttmDa=(DV '44')+(DV '16')-(DV '22')
$ttmCapex=(DV '12')+(DV '9')-(DV '6')
$fyWcCash=(DV '2')+(DV '1172')-(DV '9')-(DV '7')-(DV '2')-(DV '1')
$h126WcCash=(DV '-9')+(DV '-932')+(DV '37')-(DV '11')+(DV '2')-(DV '1')
$h125WcCash=(DV '-4')+(DV '593')-(DV '11')-(DV '2')+(DV '2')-(DV '1')
$ttmWcInvestment=-( $fyWcCash+$h126WcCash-$h125WcCash )
$ttmNormalizedNi=$ttmNi+(DV '935')
$ttmOwnerCash=$ttmNormalizedNi+$ttmDa-$ttmCapex-$ttmWcInvestment-(DV '11')
"revenue=$ttmRevenue ni=$ttmNi da=$ttmDa capex=$ttmCapex wcInv=$ttmWcInvestment normNI=$ttmNormalizedNi ownerCash=$ttmOwnerCash"

'RATE: ' + ((DV '0.0498')+(DV '0.0420'))
'PROBABILITY: ' + ((DV '0.25')+(DV '0.34')+(DV '0.13')+(DV '0.22')+(DV '0.04')+(DV '0.02'))
