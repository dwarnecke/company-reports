param([string]$Only = 'ALL')
$ErrorActionPreference = 'Stop'

# Refute-stage independent rebuild from the model's stated driver arrays.
# Dollars are billions and shares are millions.  All arithmetic is decimal;
# discount factors are built by repeated multiplication.
$null = . "$PSScriptRoot\model_calc.ps1" -Only O1

$ParentShare = [decimal]1 - $CommonNciRate
$NormalizedOtherExpense = [decimal]0.308
$CorrectedShares = [decimal]115.569419
$PublicPreferredPrincipal = [decimal]0.179595
$PublicPreferredPartialYear = [decimal]133 / [decimal]365
$CoxConvertibleUnits = [decimal]12.567840
$CoxExistingCommonUnits = [decimal]33.586045
$TotalHoldingsCommonUnits = $CoxExistingCommonUnits / [decimal]0.20
$OldNciUnits = $TotalHoldingsCommonUnits * $CommonNciRate
$ConvertedNciRate = ($OldNciUnits + $CoxConvertibleUnits) / ($TotalHoldingsCommonUnits + $CoxConvertibleUnits)
$ConvertedParentShare = [decimal]1 - $ConvertedNciRate

function Public-Pref-PV10 {
    # Approximate the 9 March 2039 event-date factor by linear interpolation
    # between the exact year-12 and year-13 discount factors.  Relative to P10,
    # the event is 2 years and 133 days away.
    $df1 = [decimal]1 + $R
    $df2 = $df1 * ([decimal]1 + $R)
    $df3 = $df2 * ([decimal]1 + $R)
    $pv2 = [decimal]1 / $df2
    $pv3 = [decimal]1 / $df3
    $eventFactor = $pv2 + $PublicPreferredPartialYear * ($pv3 - $pv2)
    return $PublicPreferredDividend / $df1 + $PublicPreferredDividend / $df2 + ($PublicPreferredPrincipal + $PublicPreferredDividend * $PublicPreferredPartialYear) * $eventFactor
}

function Rebuild-Outcome(
    [string]$Id,
    [bool]$AttributeReinvestment,
    [decimal]$OtherExpense,
    [bool]$CorrectTerminal,
    [bool]$ZeroOther,
    [bool]$ConvertAtTerminal,
    [bool]$CorrectShareCount
) {
    $c = Get-Config $Id
    $internetCustomers = $StartInternetCustomers; $mobileLines = $StartMobileLines
    $videoCustomers = $StartVideoCustomers; $voiceCustomers = $StartVoiceCustomers
    $internetArpu = $StartInternetRevenue / $StartInternetCustomers
    $mobileArpu = $StartMobileRevenue / $StartMobileLines
    $videoArpu = $StartVideoRevenue / $StartVideoCustomers
    $voiceArpu = $StartVoiceRevenue / $StartVoiceCustomers
    $commercialIndex = [decimal]1; $commercialArpu = $StartCommercialRevenue
    $advertisingRevenue = $StartAdvertisingRevenue; $otherRevenue = $StartOtherRevenue
    $nwc = $StartNWC; $discount = [decimal]1; $pvCash = [decimal]0
    $rows = @()
    $reinvestmentShare = if ($AttributeReinvestment) { $ParentShare } else { [decimal]1 }

    for ($i=0; $i -lt $c.Event; $i++) {
        $beginInternetCustomers = $internetCustomers; $beginMobileLines = $mobileLines
        $beginVideoCustomers = $videoCustomers; $beginVoiceCustomers = $voiceCustomers
        $internetCustomers = $internetCustomers * ([decimal]1 + $c.Icg[$i]); $internetArpu = $internetArpu * ([decimal]1 + $c.Iarpu[$i])
        $mobileLines = $mobileLines * ([decimal]1 + $c.Mlg[$i]); $mobileArpu = $mobileArpu * ([decimal]1 + $c.Marpu[$i])
        $videoCustomers = $videoCustomers * ([decimal]1 + $c.Vcg[$i]); $videoArpu = $videoArpu * ([decimal]1 + $c.Varpu[$i])
        $voiceCustomers = $voiceCustomers * ([decimal]1 + $c.Xcg[$i]); $voiceArpu = $voiceArpu * ([decimal]1 + $c.Xarpu[$i])
        $beginCommercialIndex = $commercialIndex
        $commercialIndex = $commercialIndex * ([decimal]1 + $c.Cvol[$i]); $commercialArpu = $commercialArpu * ([decimal]1 + $c.Carpu[$i])
        $internetRevenue = (($beginInternetCustomers + $internetCustomers) / [decimal]2) * $internetArpu
        $mobileRevenue = (($beginMobileLines + $mobileLines) / [decimal]2) * $mobileArpu
        $videoRevenue = (($beginVideoCustomers + $videoCustomers) / [decimal]2) * $videoArpu
        $voiceRevenue = (($beginVoiceCustomers + $voiceCustomers) / [decimal]2) * $voiceArpu
        $commercialRevenue = (($beginCommercialIndex + $commercialIndex) / [decimal]2) * $commercialArpu
        $advertisingRevenue = $advertisingRevenue * ([decimal]1 + $c.Adg[$i])
        $otherRevenue = $otherRevenue * ([decimal]1 + $c.Otherg[$i])
        $revenue = $internetRevenue + $mobileRevenue + $videoRevenue + $voiceRevenue + $commercialRevenue + $advertisingRevenue + $otherRevenue
        $ebitda = $revenue * $c.Ebitda[$i]; $sbc = $revenue * $c.Sbc[$i]; $da = $revenue * $c.Da[$i]
        $interest = $Debt * $c.Interest[$i]
        $preTaxHoldings = $ebitda - $sbc - $da - $interest - $OtherExpense
        $parentPretax = $ParentShare * ($preTaxHoldings - $CoxPreferred)
        if ($parentPretax -gt [decimal]0) { $tax = $parentPretax * $TaxRate } else { $tax = [decimal]0 }
        $netIncome = $parentPretax - $tax - $PublicPreferredDividend

        $originalWc = $revenue * $c.Wc[$i]; $originalOther = $revenue * $c.Other[$i]
        $wcInvestment = $originalWc; $otherInvestment = $originalOther
        if ($i -eq 9) {
            $nopat = ($ebitda - $sbc - $da) * ([decimal]1 - $TaxRate)
            if ($c.G -ne [decimal]0) { $netReinvestment = $nopat * $c.G / $c.Ronic } else { $netReinvestment = [decimal]0 }
            $capex = $da + $netReinvestment - $originalWc - $originalOther
        } else { $capex = $revenue * $c.Capex[$i] }
        if ($ZeroOther) {
            $otherInvestment = [decimal]0
            if ($i -eq 9) { $capex = $capex + $originalOther }
        }
        $ownerCash = $netIncome + $reinvestmentShare * ($da - $capex - $wcInvestment - $otherInvestment)
        $nwc = $nwc + $originalWc
        $discount = $discount * ([decimal]1 + $R)
        $pv = $ownerCash / $discount; $pvCash = $pvCash + $pv
        $rows += @{T=($i+1); Revenue=$revenue; EBITDA=$ebitda; SBC=$sbc; DA=$da; Interest=$interest; ParentPretax=$parentPretax; Tax=$tax; NetIncome=$netIncome; Capex=$capex; WC=$wcInvestment; OriginalWC=$originalWc; Other=$otherInvestment; OriginalOther=$originalOther; OwnerCash=$ownerCash; Discount=$discount; NWC=$nwc}
    }

    $valuationShares = if ($CorrectShareCount) { $CorrectedShares } else { $Shares }
    if ($Id -eq 'O5') {
        $unfloored = $pvCash / ($valuationShares / [decimal]1000)
        $reported = if ($unfloored -lt [decimal]0) { [decimal]0 } else { $unfloored }
        return @{Id=$Id; Rows=$rows; PVcash=$pvCash; PVTV=[decimal]0; TV=[decimal]0; Unfloored=$unfloored; PerShare=$reported; PublicPrefPV10=[decimal]0}
    }

    $last = $rows[9]; $g = $c.G; $ronic = $c.Ronic
    $revenue11 = $last.Revenue * ([decimal]1 + $g)
    $ebitda11 = $last.EBITDA * ([decimal]1 + $g); $sbc11 = $last.SBC * ([decimal]1 + $g); $da11 = $last.DA * ([decimal]1 + $g)
    $nwc11 = $last.NWC * ([decimal]1 + $g); $originalWc11 = $nwc11 - $last.NWC
    $originalOther11 = $last.OriginalOther * ([decimal]1 + $g)
    $nopat11 = ($ebitda11 - $sbc11 - $da11) * ([decimal]1 - $TaxRate)
    if ($g -ne [decimal]0) { $netReinvestment11 = $nopat11 * $g / $ronic } else { $netReinvestment11 = [decimal]0 }
    $capex11 = $da11 + $netReinvestment11 - $originalWc11 - $originalOther11
    $wc11 = $originalWc11; $other11 = $originalOther11
    if ($ZeroOther) { $capex11 = $capex11 + $originalOther11; $other11=[decimal]0 }
    $interest11 = $last.Interest
    $parentPretax11 = $ParentShare * ($ebitda11 - $sbc11 - $da11 - $interest11 - $OtherExpense - $CoxPreferred)
    if ($parentPretax11 -gt [decimal]0) { $tax11 = $parentPretax11 * $TaxRate } else { $tax11 = [decimal]0 }
    $netIncome11 = $parentPretax11 - $tax11 - $PublicPreferredDividend
    $ownerCash11 = $netIncome11 + $reinvestmentShare * ($da11 - $capex11 - $wc11 - $other11)

    $publicPrefPV10 = [decimal]0
    if (-not $CorrectTerminal) {
        $tv = $ownerCash11 / ($R - $g)
    } else {
        $terminalParentShare = $ParentShare; $terminalCoxPreferred = $CoxPreferred
        if ($ConvertAtTerminal) { $terminalParentShare = $ConvertedParentShare; $terminalCoxPreferred = [decimal]0 }
        $terminalParentPretax = $terminalParentShare * ($ebitda11 - $sbc11 - $da11 - $interest11 - $OtherExpense - $terminalCoxPreferred)
        $taxCoefficient = if ($terminalParentPretax -gt [decimal]0) { $terminalParentShare * ([decimal]1 - $TaxRate) } else { $terminalParentShare }
        $variableCash11 = $taxCoefficient * ($ebitda11 - $sbc11 - $da11) + $terminalParentShare * ($da11 - $capex11 - $wc11 - $other11)
        $fixedClaims = $taxCoefficient * ($interest11 + $OtherExpense + $terminalCoxPreferred)
        $publicPrefPV10 = Public-Pref-PV10
        $tv = $variableCash11 / ($R - $g) - $fixedClaims / $R - $publicPrefPV10
    }
    $pvTv = $tv / $discount
    $equityPv = $pvCash + $pvTv
    $unfloored = $equityPv / ($valuationShares / [decimal]1000)
    $perShare = if ($unfloored -lt [decimal]0) { [decimal]0 } else { $unfloored }
    return @{Id=$Id; Rows=$rows; PVcash=$pvCash; PVTV=$pvTv; TV=$tv; Unfloored=$unfloored; PerShare=$perShare; OwnerCash11=$ownerCash11; PublicPrefPV10=$publicPrefPV10; TerminalDiscount=$discount}
}

function Show-Set([string]$Label, [hashtable]$Arguments) {
    $weighted = [decimal]0
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        $o = Rebuild-Outcome -Id $id @Arguments
        $p = (Get-Config $id).Probability
        $weighted = $weighted + $p * $o.PerShare
        Write-Output ("SET|{0}|{1}|PerShare={2:F6}|Unfloored={3:F6}|PVCash={4:F6}|PVTV={5:F6}" -f $Label,$id,$o.PerShare,$o.Unfloored,$o.PVcash,$o.PVTV)
    }
    Write-Output ("WEIGHTED|{0}|{1:F6}" -f $Label,$weighted)
}

$modeledArgs = @{AttributeReinvestment=$false;OtherExpense=[decimal]0;CorrectTerminal=$false;ZeroOther=$false;ConvertAtTerminal=$false;CorrectShareCount=$false}
$nciArgs = @{AttributeReinvestment=$true;OtherExpense=[decimal]0;CorrectTerminal=$false;ZeroOther=$false;ConvertAtTerminal=$false;CorrectShareCount=$false}
$expenseArgs = @{AttributeReinvestment=$true;OtherExpense=$NormalizedOtherExpense;CorrectTerminal=$false;ZeroOther=$false;ConvertAtTerminal=$false;CorrectShareCount=$false}
$preShareArgs = @{AttributeReinvestment=$true;OtherExpense=$NormalizedOtherExpense;CorrectTerminal=$true;ZeroOther=$false;ConvertAtTerminal=$false;CorrectShareCount=$false}
$correctedArgs = @{AttributeReinvestment=$true;OtherExpense=$NormalizedOtherExpense;CorrectTerminal=$true;ZeroOther=$false;ConvertAtTerminal=$false;CorrectShareCount=$true}
$zeroArgs = @{AttributeReinvestment=$true;OtherExpense=$NormalizedOtherExpense;CorrectTerminal=$true;ZeroOther=$true;ConvertAtTerminal=$false;CorrectShareCount=$true}
$jointArgs = @{AttributeReinvestment=$true;OtherExpense=$NormalizedOtherExpense;CorrectTerminal=$true;ZeroOther=$true;ConvertAtTerminal=$true;CorrectShareCount=$true}
$conversionArgs = @{AttributeReinvestment=$true;OtherExpense=$NormalizedOtherExpense;CorrectTerminal=$true;ZeroOther=$false;ConvertAtTerminal=$true;CorrectShareCount=$true}

Show-Set 'MODELED_REBUILD' $modeledArgs
Show-Set 'NCI_BRIDGE' $nciArgs
Show-Set 'PLUS_OTHER_EXPENSE' $expenseArgs

# Isolate the terminal fixed-claim correction before the separately identified
# public-preferred redemption correction.  The latter is already included in
# PRE_SHARE_CORRECTED, so add its discounted amount back for this checkpoint.
$weightedFixedOnly = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $o = Rebuild-Outcome -Id $id @preShareArgs
    if ($id -eq 'O5') {
        $unfloored = $o.Unfloored
    } else {
        $prefPerShare = $o.PublicPrefPV10 / $o.TerminalDiscount / ($Shares / [decimal]1000)
        $unfloored = $o.Unfloored + $prefPerShare
    }
    $reported = if ($unfloored -lt [decimal]0) { [decimal]0 } else { $unfloored }
    $weightedFixedOnly = $weightedFixedOnly + (Get-Config $id).Probability * $reported
    Write-Output ("SET|TERMINAL_FIXED_ONLY|{0}|PerShare={1:F6}|Unfloored={2:F6}" -f $id,$reported,$unfloored)
}
Write-Output ("WEIGHTED|TERMINAL_FIXED_ONLY|{0:F6}" -f $weightedFixedOnly)

Show-Set 'PRE_SHARE_CORRECTED' $preShareArgs
Show-Set 'CORRECTED' $correctedArgs
Show-Set 'ZERO_OTHER' $zeroArgs

# Compact audit trail for the corrected schedules used in the report.
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $o = Rebuild-Outcome -Id $id @correctedArgs
    $p1 = $o.Rows[0]
    Write-Output ("P1_AUDIT|{0}|Revenue={1:F3}|EBITDAMargin={2:P2}|DA={3:F3}|Capex={4:F3}|Tax={5:F3}|TaxRateOnParentPretax={6:P2}" -f $id,$p1.Revenue,($p1.EBITDA/$p1.Revenue),$p1.DA,$p1.Capex,$p1.Tax,($(if($p1.ParentPretax -gt [decimal]0){$p1.Tax/$p1.ParentPretax}else{[decimal]0})))
    $periods = if ($id -eq 'O5') { @(0,1,2) } else { @(0,4,9) }
    foreach ($i in $periods) {
        $row = $o.Rows[$i]
        Write-Output ("PATH|{0}|P{1}|Revenue={2:F3}|OwnerCash={3:F3}|OwnerMargin={4:P2}" -f $id,$row.T,$row.Revenue,$row.OwnerCash,($row.OwnerCash/$row.Revenue))
    }
}

function Corrected-PreFade([string]$Id) {
    $o = Rebuild-Outcome -Id $Id @correctedArgs
    $c = Get-Config $Id; $p9 = $o.Rows[8]; $last = $o.Rows[9]; $g=$c.G
    $revenue11=$last.Revenue*([decimal]1+$g)
    $ebitda11=$revenue11*($p9.EBITDA/$p9.Revenue); $sbc11=$revenue11*($p9.SBC/$p9.Revenue); $da11=$revenue11*($p9.DA/$p9.Revenue)
    $capex11=$revenue11*($p9.Capex/$p9.Revenue); $other11=$revenue11*($p9.OriginalOther/$p9.Revenue)
    $wc11=($p9.NWC/$p9.Revenue)*($revenue11-$last.Revenue)
    $parentPretax=$ParentShare*($ebitda11-$sbc11-$da11-$last.Interest-$NormalizedOtherExpense-$CoxPreferred)
    $taxCoefficient=if($parentPretax -gt [decimal]0){$ParentShare*([decimal]1-$TaxRate)}else{$ParentShare}
    $variable=$taxCoefficient*($ebitda11-$sbc11-$da11)+$ParentShare*($da11-$capex11-$wc11-$other11)
    $fixed=$taxCoefficient*($last.Interest+$NormalizedOtherExpense+$CoxPreferred)
    $tv=$variable/($R-$g)-$fixed/$R-(Public-Pref-PV10)
    $unfloored=($o.PVcash+$tv/$o.TerminalDiscount)/($CorrectedShares/[decimal]1000)
    $reported=if($unfloored -lt [decimal]0){[decimal]0}else{$unfloored}
    return @{PerShare=$reported;Unfloored=$unfloored}
}
foreach($id in @('O1','O2','O3','O4')){$pf=Corrected-PreFade $id;Write-Output("PREFADE_CORRECTED|{0}|PerShare={1:F6}|Unfloored={2:F6}" -f $id,$pf.PerShare,$pf.Unfloored)}

$weightedConversion = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $base = Rebuild-Outcome -Id $id @correctedArgs
    $converted = Rebuild-Outcome -Id $id @conversionArgs
    $weightedConversion = $weightedConversion + (Get-Config $id).Probability * $converted.PerShare
    Write-Output ("CONVERSION_ONLY|{0}|PerShare={1:F6}|Effect={2:F6}|UnflooredEffect={3:F6}|ConvertedNciRate={4:F8}" -f $id,$converted.PerShare,($converted.PerShare-$base.PerShare),($converted.Unfloored-$base.Unfloored),$ConvertedNciRate)
}
Write-Output ("WEIGHTED|CONVERSION_ONLY|PerShare={0:F6}|Effect={1:F6}" -f $weightedConversion,($weightedConversion-[decimal]329.376835))

# The joint unapplied sensitivity removes explicit P1-P9 unidentified other-investment
# cash uses while retaining terminal net reinvestment, and mechanically assumes Cox
# conversion at P10 in every solvent operating outcome.  This is deliberately a
# sensitivity rather than a holder-exercise forecast.
$weightedJoint = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    if ($id -eq 'O5') { $o = Rebuild-Outcome -Id $id @zeroArgs } else { $o = Rebuild-Outcome -Id $id @jointArgs }
    $weightedJoint = $weightedJoint + (Get-Config $id).Probability * $o.PerShare
    Write-Output ("JOINT_UNAPPLIED|{0}|PerShare={1:F6}" -f $id,$o.PerShare)
}
Write-Output ("WEIGHTED|JOINT_UNAPPLIED|{0:F6}" -f $weightedJoint)

# Baseline, hurdle and probability checks, all re-derived from filed inputs.
$legacyRev = [decimal]54.774 + [decimal]27.123 - [decimal]27.501
$legacyNi = [decimal]4.987 + [decimal]2.455 - [decimal]2.518
$legacyDa = [decimal]8.711 + [decimal]4.408 - [decimal]4.357
$legacyCapex = [decimal]11.659 + [decimal]5.726 - [decimal]5.273
$legacyWc = [decimal]0.653 + ([decimal]-0.250) - [decimal]0.089
$legacyOther = [decimal]0.547 + [decimal]0.285 - [decimal]0.199
$combinedRev = [decimal]67.359 + ([decimal]16.669+[decimal]16.546) - ([decimal]16.932+[decimal]16.919)
$combinedEbitda = [decimal]27.972 + [decimal]13.723 - [decimal]14.121
$combinedDa = [decimal]12.043 + [decimal]5.964 - [decimal]6.023
$combinedCapex = [decimal]13.906 + [decimal]6.689 - [decimal]6.410
$combinedNi = [decimal]1.096 + [decimal]2.074 - [decimal]2.087
$probability = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) { $probability = $probability + (Get-Config $id).Probability }
$rCheck = [decimal]0.0499 + [decimal]0.0420
Write-Output ("CHECK|LegacyTTM|Revenue={0}|NI={1}|DA={2}|Capex={3}|WC={4}|Other={5}" -f $legacyRev,$legacyNi,$legacyDa,$legacyCapex,$legacyWc,$legacyOther)
Write-Output ("CHECK|CombinedTTM|Revenue={0}|EBITDA={1}|DA={2}|Capex={3}|NI={4}" -f $combinedRev,$combinedEbitda,$combinedDa,$combinedCapex,$combinedNi)
Write-Output ("CHECK|Probability={0}|R={1}|PublicPrefPV10={2:F6}" -f $probability,$rCheck,(Public-Pref-PV10))
