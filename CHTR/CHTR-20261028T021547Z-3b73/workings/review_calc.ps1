param()
$ErrorActionPreference = 'Stop'

# Final independent review of the Refute-corrected schedules. Dollars are
# billions and shares are millions. Every calculation uses decimal arithmetic.
$null = . "$PSScriptRoot\refute_calc.ps1"

$ids = @('O1','O2','O3','O4','O5')
$priorValues = @{
    O1=[decimal]686.082589; O2=[decimal]487.447306; O3=[decimal]0
    O4=[decimal]196.357429; O5=[decimal]0
}

function Review-Public-Pref-PV10 {
    $one = [decimal]1+$R
    $df2 = $one*$one
    $df3 = $df2*$one
    $eventFactor = ([decimal]1/$df2)+$PublicPreferredPartialYear*(([decimal]1/$df3)-([decimal]1/$df2))
    return $PublicPreferredDividend/$one+$PublicPreferredDividend/$df2+($PublicPreferredPrincipal+$PublicPreferredDividend*$PublicPreferredPartialYear)*$eventFactor
}

function Review-Outcome([string]$Id) {
    $c = Get-Config $Id
    $internetCustomers=$StartInternetCustomers; $mobileLines=$StartMobileLines
    $videoCustomers=$StartVideoCustomers; $voiceCustomers=$StartVoiceCustomers
    $internetArpu=$StartInternetRevenue/$StartInternetCustomers
    $mobileArpu=$StartMobileRevenue/$StartMobileLines
    $videoArpu=$StartVideoRevenue/$StartVideoCustomers
    $voiceArpu=$StartVoiceRevenue/$StartVoiceCustomers
    $commercialIndex=[decimal]1; $commercialArpu=$StartCommercialRevenue
    $advertisingRevenue=$StartAdvertisingRevenue; $otherRevenue=$StartOtherRevenue
    $nwc=$StartNWC; $df=[decimal]1; $pvCash=[decimal]0; $rows=@()

    for($i=0;$i -lt $c.Event;$i++) {
        $beginInternet=$internetCustomers; $beginMobile=$mobileLines
        $beginVideo=$videoCustomers; $beginVoice=$voiceCustomers
        $beginCommercial=$commercialIndex
        $internetCustomers=$internetCustomers*([decimal]1+$c.Icg[$i]); $internetArpu=$internetArpu*([decimal]1+$c.Iarpu[$i])
        $mobileLines=$mobileLines*([decimal]1+$c.Mlg[$i]); $mobileArpu=$mobileArpu*([decimal]1+$c.Marpu[$i])
        $videoCustomers=$videoCustomers*([decimal]1+$c.Vcg[$i]); $videoArpu=$videoArpu*([decimal]1+$c.Varpu[$i])
        $voiceCustomers=$voiceCustomers*([decimal]1+$c.Xcg[$i]); $voiceArpu=$voiceArpu*([decimal]1+$c.Xarpu[$i])
        $commercialIndex=$commercialIndex*([decimal]1+$c.Cvol[$i]); $commercialArpu=$commercialArpu*([decimal]1+$c.Carpu[$i])
        $advertisingRevenue=$advertisingRevenue*([decimal]1+$c.Adg[$i]); $otherRevenue=$otherRevenue*([decimal]1+$c.Otherg[$i])
        $revenue=(($beginInternet+$internetCustomers)/[decimal]2)*$internetArpu+
                 (($beginMobile+$mobileLines)/[decimal]2)*$mobileArpu+
                 (($beginVideo+$videoCustomers)/[decimal]2)*$videoArpu+
                 (($beginVoice+$voiceCustomers)/[decimal]2)*$voiceArpu+
                 (($beginCommercial+$commercialIndex)/[decimal]2)*$commercialArpu+
                 $advertisingRevenue+$otherRevenue
        $ebitda=$revenue*$c.Ebitda[$i]; $sbc=$revenue*$c.Sbc[$i]; $da=$revenue*$c.Da[$i]
        $interest=$Debt*$c.Interest[$i]
        $parentPretax=$ParentShare*($ebitda-$sbc-$da-$interest-$NormalizedOtherExpense-$CoxPreferred)
        $tax=if($parentPretax -gt [decimal]0){$parentPretax*$TaxRate}else{[decimal]0}
        $netIncome=$parentPretax-$tax-$PublicPreferredDividend
        $wc=$revenue*$c.Wc[$i]; $other=$revenue*$c.Other[$i]
        if($i -eq 9) {
            $nopat=($ebitda-$sbc-$da)*([decimal]1-$TaxRate)
            $netReinvestment=if($c.G -ne [decimal]0){$nopat*$c.G/$c.Ronic}else{[decimal]0}
            $capex=$da+$netReinvestment-$wc-$other
        } else { $capex=$revenue*$c.Capex[$i] }
        $ownerCash=$netIncome+$ParentShare*($da-$capex-$wc-$other)
        $nwc=$nwc+$wc
        $df=$df*([decimal]1+$R)
        $pv=$ownerCash/$df; $pvCash=$pvCash+$pv
        $rows += @{T=$i+1;Revenue=$revenue;EBITDA=$ebitda;SBC=$sbc;DA=$da;Interest=$interest;NetIncome=$netIncome;Capex=$capex;WC=$wc;Other=$other;OwnerCash=$ownerCash;NWC=$nwc;DF=$df;PV=$pv}
    }

    if($Id -eq 'O5') {
        $unfloored=$pvCash/($CorrectedShares/[decimal]1000)
        $perShare=if($unfloored -lt [decimal]0){[decimal]0}else{$unfloored}
        return @{Rows=$rows;PVCash=$pvCash;TV=[decimal]0;PVTV=[decimal]0;Unfloored=$unfloored;PerShare=$perShare}
    }

    $last=$rows[9]; $g=$c.G
    $nextEbitda=$last.EBITDA*([decimal]1+$g); $nextSbc=$last.SBC*([decimal]1+$g); $nextDa=$last.DA*([decimal]1+$g)
    $nextNwc=$last.NWC*([decimal]1+$g); $nextWc=$nextNwc-$last.NWC
    $nextOther=$last.Other*([decimal]1+$g)
    $nextNopat=($nextEbitda-$nextSbc-$nextDa)*([decimal]1-$TaxRate)
    $nextNetReinvestment=if($g -ne [decimal]0){$nextNopat*$g/$c.Ronic}else{[decimal]0}
    $nextCapex=$nextDa+$nextNetReinvestment-$nextWc-$nextOther
    $nextPretax=$ParentShare*($nextEbitda-$nextSbc-$nextDa-$last.Interest-$NormalizedOtherExpense-$CoxPreferred)
    $taxCoefficient=if($nextPretax -gt [decimal]0){$ParentShare*([decimal]1-$TaxRate)}else{$ParentShare}
    $variableCash=$taxCoefficient*($nextEbitda-$nextSbc-$nextDa)+$ParentShare*($nextDa-$nextCapex-$nextWc-$nextOther)
    $fixedClaims=$taxCoefficient*($last.Interest+$NormalizedOtherExpense+$CoxPreferred)
    $publicPref=Review-Public-Pref-PV10
    $tv=$variableCash/($R-$g)-$fixedClaims/$R-$publicPref
    $pvTv=$tv/$last.DF
    $unfloored=($pvCash+$pvTv)/($CorrectedShares/[decimal]1000)
    $perShare=if($unfloored -lt [decimal]0){[decimal]0}else{$unfloored}
    return @{Rows=$rows;PVCash=$pvCash;TV=$tv;PVTV=$pvTv;Unfloored=$unfloored;PerShare=$perShare;PublicPref=$publicPref;VariableCash=$variableCash;FixedClaims=$fixedClaims}
}

$probability=[decimal]0; $weighted=[decimal]0; $reviewed=@{}
foreach($id in $ids) {
    $o=Review-Outcome $id; $reviewed[$id]=$o
    $p=(Get-Config $id).Probability; $probability=$probability+$p; $weighted=$weighted+$p*$o.PerShare
    $delta=$o.PerShare-$priorValues[$id]
    Write-Output ("VALUE|{0}|Probability={1:F9}|PVCash={2:F9}|TV={3:F9}|PVTV={4:F9}|Unfloored={5:F9}|PerShare={6:F9}|Prior={7:F9}|Delta={8:F9}" -f $id,$p,$o.PVcash,$o.TV,$o.PVTV,$o.Unfloored,$o.PerShare,$priorValues[$id],$delta)
    foreach($row in $o.Rows) {
        Write-Output ("SCHEDULE|{0}|P{1}|Revenue={2:F6}|CommonNI={3:F6}|DA={4:F6}|Capex={5:F6}|WC={6:F6}|Other={7:F6}|OwnerCash={8:F6}|DF={9:F9}|PV={10:F6}" -f $id,$row.T,$row.Revenue,$row.NetIncome,$row.DA,$row.Capex,$row.WC,$row.Other,$row.OwnerCash,$row.DF,$row.PV)
    }
}
Write-Output ("TOTAL|Probability={0:F12}|Weighted={1:F9}|Rounded={2:F2}" -f $probability,$weighted,$weighted)

# Baseline and rate recomputations from the recorded filing inputs.
$legacyRevenue=[decimal]54.774+[decimal]27.123-[decimal]27.501
$legacyNi=[decimal]4.987+[decimal]2.455-[decimal]2.518
$legacyDa=[decimal]8.711+[decimal]4.408-[decimal]4.357
$legacyCapex=[decimal]11.659+[decimal]5.726-[decimal]5.273
$legacyWc=[decimal]0.653+([decimal]-0.250)-[decimal]0.089
$combinedRevenue=[decimal]67.359+[decimal]33.215-[decimal]33.851
$combinedEbitda=[decimal]27.972+[decimal]13.723-[decimal]14.121
$combinedDa=[decimal]12.043+[decimal]5.964-[decimal]6.023
$combinedCapex=[decimal]13.906+[decimal]6.689-[decimal]6.410
$combinedNi=[decimal]1.096+[decimal]2.074-[decimal]2.087
$rate=[decimal]0.0499+[decimal]0.0420
Write-Output ("BASELINE|Legacy|Revenue={0:F3}|NI={1:F3}|DA={2:F3}|Capex={3:F3}|WC={4:F3}" -f $legacyRevenue,$legacyNi,$legacyDa,$legacyCapex,$legacyWc)
Write-Output ("BASELINE|Combined|Revenue={0:F3}|EBITDA={1:F3}|DA={2:F3}|Capex={3:F3}|NI={4:F3}" -f $combinedRevenue,$combinedEbitda,$combinedDa,$combinedCapex,$combinedNi)
Write-Output ("CHECK|Rate={0:F4}|Shares={1:F6}|PublicPrefPV10={2:F9}" -f $rate,$CorrectedShares,(Review-Public-Pref-PV10))

# Reproduce each applied Refute finding in the order shown in its change log.
$sets=@(
    @{Label='Before';Args=$modeledArgs},
    @{Label='F1_NCI';Args=$nciArgs},
    @{Label='F2_OtherExpense';Args=$expenseArgs},
    @{Label='F4_PreShare';Args=$preShareArgs},
    @{Label='F5_Final';Args=$correctedArgs}
)
foreach($set in $sets) {
    $vals=@(); $setWeighted=[decimal]0
    $argSet=$set.Args
    foreach($id in $ids){$o=Rebuild-Outcome -Id $id @argSet;$vals += ("{0}:{1:F6}" -f $id,$o.PerShare);$setWeighted=$setWeighted+(Get-Config $id).Probability*$o.PerShare}
    Write-Output ("CHANGESET|{0}|{1}|Weighted={2:F6}" -f $set.Label,($vals -join ','),$setWeighted)
}

# F3 and F4 were separately reported terminal-claim corrections. Reproduce the
# fixed-claim-only checkpoint and then the public-preferred redemption effect.
$fixedOnlyWeighted=[decimal]0; $fixedOnlyValues=@()
foreach($id in $ids){
    $o=Rebuild-Outcome -Id $id @preShareArgs
    if($id -eq 'O5'){$u=$o.Unfloored}else{$u=$o.Unfloored+$o.PublicPrefPV10/$o.TerminalDiscount/($Shares/[decimal]1000)}
    $v=if($u -lt [decimal]0){[decimal]0}else{$u}
    $fixedOnlyValues += ("{0}:{1:F6}" -f $id,$v);$fixedOnlyWeighted=$fixedOnlyWeighted+(Get-Config $id).Probability*$v
}
Write-Output ("CHANGESET|F3_FixedClaims|{0}|Weighted={1:F6}" -f ($fixedOnlyValues -join ','),$fixedOnlyWeighted)

# Partition schedule identification under the ordered rule.
foreach($id in $ids){
    $c=Get-Config $id
    $hasCreditor=if(($c.Creditor | Where-Object {$_ -eq [decimal]1}).Count -gt 0){1}else{0}
    $hasIntegration=if(($c.Integration[0..2] | Where-Object {$_ -eq [decimal]1}).Count -gt 0){1}else{0}
    $hasSubstitution=if(($c.Substitution[7..9] | Where-Object {$_ -eq [decimal]1}).Count -eq 3){1}else{0}
    $hasRecovery=if($id -eq 'O1'){1}else{0}
    $assigned=if($hasCreditor){'O5'}elseif($hasIntegration){'O4'}elseif($hasSubstitution){'O3'}elseif($hasRecovery){'O1'}else{'O2'}
    Write-Output ("PARTITION|{0}|Creditor={1}|Integration={2}|Substitution={3}|Recovery={4}|Assigned={5}|Pass={6}" -f $id,$hasCreditor,$hasIntegration,$hasSubstitution,$hasRecovery,$assigned,($(if($assigned -eq $id){1}else{0})))
}
