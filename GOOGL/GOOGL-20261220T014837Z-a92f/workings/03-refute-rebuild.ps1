param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Audited starting facts and retained model judgments. Historical USD billions.
$auditFlags = 'StraightLine','FiledAmortization','MerchantScope','WaymoCoupon'
$sepDate = [datetime]'2026-09-30'
$calendarClose = [datetime]'2026-12-31'
$elapsed = ($ValuationDate-$sepDate).Days/92
$stub = ($calendarClose-$ValuationDate).Days/92
$fiscalPart = 1-($calendarClose-$ValuationDate).Days/365
$grossPpe = 372.827
$construction = 145.270
$cashCapexQ4 = 200-131.953
$leasesSep = 20.273-20.508
$netDebtBookSep = 125.102+1.016+3.705
$postQ3Notes = 14.3721578415
$waymoFace = 5.0
$remainingPrivate = 32.0*.75
$nci = .12
$waymoSpread = .0525
$sofrProxy = .0433017
$waymoMaturity = [datetime]'2032-10-08'
$openingWc = 35+72.784+13.308+13+15-21.975-17.729-11.051-17.5-12.6-21.398
$bookCapital = $grossPpe+58.117+8.817+$openingWc+$leasesSep
$L = $netDebtBookSep/$bookCapital
$debtAtDate = $netDebtBookSep+$postQ3Notes+$waymoFace
$cashAtDate = 174.698+$elapsed*(52-$cashCapexQ4)+$postQ3Notes+$waymoFace-2.705-.301-10
$portfolioMarks = @((1.774959745*155.07*.75),(.5511895*154*.85),15.2,$remainingPrivate)
$taxBases = @(18,4,8,22)
$assetPortfolio = 0.0
for ($i=0; $i -lt $portfolioMarks.Count; $i++) {
    $mark=$portfolioMarks[$i]
    $assetPortfolio+=$mark-.23*[math]::Max(0.0,$mark-$taxBases[$i])
}
$netAssetsAtDate = $cashAtDate-35-2+$assetPortfolio+4.5-13.807-1-7-6
$openingIntangible = 8.487
$reportedAmortization = @{2027=1.310;2028=1.148;2029=1.100;2030=1.056}
foreach ($calendarYear in 2031..2036) { $reportedAmortization[$calendarYear]=3.562/6 }
$currentPriceReference = [ordered]@{Search=70.5; Video=12.7; Network=7.95; Consumer=16.1; Core=13.6; AI=15; Workspace=4.55; Systems=5.8}
$filedQ3 = [ordered]@{Search=63.350; Video=11.207; Network=7.455; Consumer=14.290; Cloud=30.709; Bets=.372; Revenue=127.577; OperatingIncome=40.576}
$fixedFormat = [System.Globalization.CultureInfo]::InvariantCulture

function Blend ([double]$start,[double]$end,[double]$fraction) {
    $start+($end-$start)*[math]::Min(1.0,[math]::Max(0.0,$fraction))
}

function Age-Cohort ($cohort,[double]$span) {
    $used=[math]::Min($span,$cohort.Life)
    $charge=$cohort.Book*$used/$cohort.Life
    [pscustomobject]@{ Book=$cohort.Book-$charge; Life=$cohort.Life-$used; Charge=$charge }
}

function Roll-Infrastructure ($state,[double]$spend,[double]$fast,[double]$span,[bool]$useCohorts) {
    $activated=$state.Cip*.55*$span+$spend*.62
    $cip=$state.Cip+$spend-$activated
    $amounts=@(($activated*$fast),($activated*(1-$fast)))
    $lives=@(6.0,22.0)
    if (!$useCohorts) {
        $chargeFast=$span*$state.Fast/4.4+.5*$span*$amounts[0]/6
        $chargeSlow=$span*$state.Slow/17+.5*$span*$amounts[1]/22
        $fastBook=$state.Fast+$amounts[0]-$chargeFast
        $slowBook=$state.Slow+$amounts[1]-$chargeSlow
        return [pscustomobject]@{ Cip=$cip; Fast=$fastBook; Slow=$slowBook; Book=$cip+$fastBook+$slowBook; Charge=$chargeFast+$chargeSlow }
    }
    $charge=0.0
    $out=New-Object 'System.Collections.Generic.List[object]'
    $book=$cip
    foreach ($cohort in $state.Cohorts) {
        $aged=Age-Cohort $cohort $span
        $charge+=$aged.Charge
        $book+=$aged.Book
        if ($aged.Life -gt 1e-8) { $out.Add($aged) }
    }
    for ($i=0; $i -lt 2; $i++) {
        $new=[pscustomobject]@{Book=$amounts[$i]; Life=$lives[$i]}
        $aged=Age-Cohort $new ($span/2)
        $charge+=$aged.Charge
        $book+=$aged.Book
        $out.Add($aged)
    }
    [pscustomobject]@{Cip=$cip; Cohorts=$out.ToArray(); Book=$book; Charge=$charge}
}

function Get-LineAmounts ($id,$s,[bool]$sameServices) {
    $index=@{}
    foreach ($stream in $RevenueLines) {
        $index[$stream]=$stub*$currentPriceReference[$stream]+$fiscalPart*$s["P1$stream"]
    }
    $lastAds=$index.Search+$index.Video+$index.Network
    for ($p=1; $p -le $s.Years; $p++) {
        if ($p -gt 1) {
            foreach ($stream in $RevenueLines) {
                $rates=if ($DriverOverrides.ContainsKey($id) -and $DriverOverrides[$id].ContainsKey($stream)) { $DriverOverrides[$id][$stream] } else { $BaseDrivers[$stream] }
                if ($p -le 5) { $volume=$rates[0]; $price=$rates[1] }
                else {
                    $isCloud=$stream -in @('Core','AI','Workspace','Systems')
                    $fade=if ($s.Years -ne 20 -or ($sameServices -and !$isCloud)) { ($p-7)/3 }
                          elseif ($isCloud) { ($p-10)/7 }
                          else { ($p-10)/10 }
                    $volume=Blend $rates[2] $TerminalDrivers[$stream][0] $fade
                    $price=Blend $rates[3] $TerminalDrivers[$stream][1] $fade
                }
                $index[$stream]=(1+$price)*(1+$volume)*$index[$stream]
            }
            if ($id -eq 'B05' -and $p -le 3) {
                $index.Core*=.975
                $index.AI*=if ($p -eq 2) { .89 } else { .83 }
                $index.Systems*=if ($p -eq 2) { .74 } else { .64 }
            }
        }
        $level=$index.Clone()
        $ads=$index.Search+$index.Video+$index.Network
        $factor=if ($p -eq 3) { .78*.97+.22*.92*$lastAds/$ads } elseif ($p -eq 4) { .982 } else { 1 }
        $lastAds=$ads
        foreach ($ad in @('Search','Video','Network')) { $level[$ad]*=$factor }
        if ($p -eq 3) {
            $level.Consumer*=.983; $level.Core*=.970; $level.AI*=.975; $level.Systems*=.954
        }
        $fleetSeries=if ($s.GrowthBets) { $GrowthFleet } else { $NormalFleet }
        $fleet=if ($p -le 10) { $fleetSeries[$p-1] } else { $fleetSeries[-1]*[math]::Pow(1.04,$p-10) }
        $waymo=$fleet*(Blend 12 15 (($p-1)/5))*(Blend 10.5 9 (($p-1)/8))*365/1000
        $bets=$waymo+.58*[math]::Pow(1.03,$p-1)
        if ($p -eq 1) { $bets=$bets*$fiscalPart+.44*$stub }
        $services=$level.Search+$level.Video+$level.Network+$level.Consumer
        $cloud=$level.Core+$level.AI+$level.Workspace+$level.Systems
        [pscustomobject]@{P=$p; Product=$level; Fleet=$fleet; Waymo=$waymo; S=$services; C=$cloud; B=$bets; Total=$services+$cloud+$bets}
    }
}

function Get-SegmentOutlays ($id,$s,$r,[double]$phase) {
    $line=$r.Product
    $sbc=Blend .062 $s.SBCEnd $phase
    $idle=$r.Total*(.0045*(Blend 0 1 (($r.P-6)/3))+$(if ($r.P -eq 3) {.008} else {0}))
    $serviceOverhead=(Blend .061 $s.ServeEnd $phase)+(Blend .096 $s.ResearchEnd $phase)+(Blend .099 $s.MarketingEnd $phase)+.91*$sbc
    if ($id -eq 'B04') { $serviceOverhead+=.009*$phase }
    $serviceCash=$r.S*$serviceOverhead+$line.Search*(Blend .167 $s.EndTac $phase)+$line.Network*(Blend .710 .692 $phase)+.488*$line.Video+.320*$line.Consumer+.68*$idle
    $hostingCost=(Blend .307 $s.CloudRunEnd $phase)+(Blend .224 $s.CloudOpexEnd $phase)
    $rackCost=if ($id -eq 'B02') {.756} elseif ($id -eq 'B05') {.880} else {.814}
    $cloudCash=($r.C-$line.Systems)*$hostingCost+$line.Systems*$rackCost+$r.C*1.07*$sbc+.32*$idle
    if ($id -eq 'B05' -and $r.P -in @(3,4)) { $cloudCash+=if ($r.P -eq 3) {8} else {3} }
    $fleetCost=Blend 1.05 $(if ($s.GrowthBets) {.58} else {.64}) $phase
    $betsCash=$r.Waymo*$fleetCost+$r.B*(.09+.86*$sbc)+(Blend 4.8 3.1 $phase)
    $sharedCash=$r.Total*((Blend .046 $s.SharedEnd $phase)+.125*$sbc)
    $payNowSbc=$r.S*.91*$sbc+$r.C*1.07*$sbc+$r.B*.86*$sbc+$r.Total*.125*$sbc
    [pscustomobject]@{S=$serviceCash;C=$cloudCash;B=$betsCash;U=$sharedCash;Sbc=$payNowSbc;Total=$serviceCash+$cloudCash+$betsCash+$sharedCash}
}

function Invoke-Rebuild ($id,$s,[string[]]$flags,[double]$discount,[string]$variant='Base',$peak=$null) {
    $newDa=$flags -contains 'StraightLine'
    $useFiledAmortization=$flags -contains 'FiledAmortization'
    $sameServices=$flags -contains 'MerchantScope' -and $id -eq 'B02'
    $applyWaymoCoupon=$flags -contains 'WaymoCoupon'
    $schedule=@(Get-LineAmounts $id $s $sameServices)
    $segments=@('S','C','B','U')
    $splits=@(.51,.43,.025,.035)
    $fastMix=@(.65,.67,.87,.55)
    $pools=@{}
    $capital=0.0
    for ($i=0; $i -lt 4; $i++) {
        $installed=($grossPpe-$construction)*$splits[$i]
        $fast=$installed*$fastMix[$i]
        $slow=$installed-$fast
        $starting=[pscustomobject]@{Cip=$construction*$splits[$i]; Fast=$fast; Slow=$slow; Cohorts=@([pscustomobject]@{Book=$fast;Life=4.4},[pscustomobject]@{Book=$slow;Life=17.0})}
        $rolled=Roll-Infrastructure $starting ($splits[$i]*$elapsed*($cashCapexQ4+3)) $fastMix[$i] ($elapsed/4) $newDa
        $pools[$segments[$i]]=$rolled
        $capital+=$rolled.Book
    }
    $working=$openingWc+1.8
    $leaseNet=$leasesSep
    $intangible=if ($useFiledAmortization) { 8.817-.374*$elapsed } else { $openingIntangible }
    $ipCohorts=@()
    $priorIC=$capital+$intangible+58.117+$working+$leaseNet
    $deferredTax=0.0
    $grossDebt=$debtAtDate
    $commonDebt=$debtAtDate-$nci*$waymoFace
    $balanceEquity=$priorIC-$grossDebt
    $previousFleet=.007
    $peakWorking=$null
    $presentValue=0.0
    $timeline=foreach ($r in $schedule) {
        $p=$r.P
        $phase=[math]::Min(1.0,($p-1)/([math]::Min(12,$s.Years)-1))
        $taxShift=if ($p -le 4) { @(2.5,2.0,1.4,.6)[$p-1] } elseif ($p -le 8) { -1.625 } else {0}
        $deferredTax+=$taxShift
        $cost=Get-SegmentOutlays $id $s $r $phase
        $spend=@{}
        if ($p -eq 1) {
            $aggregate=($cashCapexQ4+3)*$stub+$s.PeakCapex*$fiscalPart
            $spend.S=.35*$aggregate; $spend.U=.047*$aggregate; $spend.B=3.1
            $spend.C=$aggregate-$spend.S-$spend.U-$spend.B
        } else {
            $spend.S=$r.S*(Blend .209 $s.EndServiceCapex $phase)
            $spend.C=$r.C*(Blend .795 $s.EndCloudCapex $phase)
            if ($id -eq 'B02') { $spend.C*=Blend .95 1 $phase }
            if ($s.Reset -and $p -le 4) { $spend.C*=if ($p -eq 2) {.79} else {.64} }
            if ($id -in @('B03','B04') -and $p -le 5) { $spend.S*=.93 }
            $fundedFleet=if ($s.GrowthBets) { Blend .82 .47 $phase } else { Blend .86 .68 $phase }
            $spend.B=([math]::Max(0.0,$r.Fleet-$previousFleet)+$r.Fleet/6)*65*$fundedFleet+1.15+.021*$r.B
            $spend.U=$r.Total*(Blend .024 .010 $phase)
        }
        $previousFleet=$r.Fleet
        $newIp=$r.Total*(Blend .0018 .0013 $phase)
        if ($useFiledAmortization) {
            $currentYear=$ValuationDate.Year+$p
            $priorYear=$currentYear-1
            $daysThisYear=if ([datetime]::IsLeapYear($currentYear)) {366} else {365}
            $daysPriorYear=if ([datetime]::IsLeapYear($priorYear)) {366} else {365}
            $priorStubAmort=if ($p -eq 1) { .374*$stub } else { $reportedAmortization[$priorYear]*12/$daysPriorYear }
            $amort=$priorStubAmort+$reportedAmortization[$currentYear]*($daysThisYear-12)/$daysThisYear
            $ipCohorts=@(
                foreach ($ipCohort in $ipCohorts) {
                    $aged=Age-Cohort $ipCohort 1
                    $amort+=$aged.Charge
                    if ($aged.Life -gt 1e-8) { $aged }
                }
            )
            $newCohort=Age-Cohort ([pscustomobject]@{Book=$newIp;Life=6.0}) .5
            $amort+=$newCohort.Charge
            $ipCohorts+= $newCohort
        } else {
            $amort=[math]::Min($intangible,$intangible/5+.5*$newIp/6)
        }
        $intangible+=$newIp-$amort
        $currentAssets=[math]::Max(35.0,.056*$r.Total)+.126*$r.S+.185*$r.C+.062*$r.B+$r.Product.Systems*(Blend .46 .26 $phase)+.055*$r.Product.Consumer+$r.Total*(Blend .063 .046 $phase)
        $tradeFunding=(.048+.036+.044)*$r.Total+(.030+.018)*$r.S+.078*$r.C
        $opLease=$r.Total*(Blend .057 .055 $phase)
        $nextLeaseNet=-.012*$opLease
        $other=$newIp+$nextLeaseNet-$leaseNet-$taxShift
        $steadyReturn=if ($id -in @('B03','B04')) {$DiscountRate} else {$s.ROIC}
        if ($p -ge $s.Years-2) {
            $proposedCap=($spend.Values|Measure-Object -Sum).Sum
            $proposedDa=$amort
            for ($i=0; $i -lt 4; $i++) { $k=$segments[$i]; $proposedDa+=(Roll-Infrastructure $pools[$k] $spend[$k] $fastMix[$i] 1 $newDa).Charge }
            $proposedEbit=$r.Total-$cost.Total-$proposedDa
            $proposedInvest=.895*$proposedCap-$proposedDa+$currentAssets-$tradeFunding-$working+$other
            $requiredInvest=$Growth/$steadyReturn*$proposedEbit*(1-$s.Tax)
            $calibration=.30*($p-($s.Years-3))*($requiredInvest-$proposedInvest)/.85
            $spend.S+=.40*$calibration; $spend.C+=.60*$calibration
        }
        $charges=@{}
        $capital=0.0
        for ($i=0; $i -lt 4; $i++) {
            $k=$segments[$i]
            $pools[$k]=Roll-Infrastructure $pools[$k] $spend[$k] $fastMix[$i] 1 $newDa
            $charges[$k]=$pools[$k].Charge
            $capital+=$pools[$k].Book
        }
        $charges.C+=$amort
        $cap=($spend.Values|Measure-Object -Sum).Sum
        $da=($charges.Values|Measure-Object -Sum).Sum
        $ebitParts=@(($r.S-$cost.S-$charges.S),($r.C-$cost.C-$charges.C),($r.B-$cost.B-$charges.B),(-$cost.U-$charges.U))
        $ebit=($ebitParts|Measure-Object -Sum).Sum
        $newWorking=$currentAssets-$tradeFunding-.105*$cap
        $wc=$newWorking-$working
        $leaseNet=$nextLeaseNet
        $working=$newWorking
        $assets=$capital+$intangible+58.117+$currentAssets+$opLease+$nextLeaseNet
        $liabs=$tradeFunding+.105*$cap+$opLease+$deferredTax
        $invest=$cap-$da+$wc+$other
        $ic=$assets-$liabs
        if ([math]::Abs($ic-$priorIC-$invest) -gt .0000001) {throw "Operating capital invariant $id P$p"}
        $priorIC=$ic
        $minorInvestment=$nci*($spend.B-$charges.B+.02*$r.Waymo)
        $parentCap=$cap-$nci*$spend.B
        $parentDa=$da-$nci*$charges.B
        $parentOther=$other-$nci*.02*$r.Waymo
        $parentEbit=$ebit-$nci*$ebitParts[2]
        if ($variant -eq 'Peak' -and $p -ge $peak.P) {
            $parentEbit=$r.Total*$peak.ParentEbit/$peak.Revenue
            $parentCap=$r.Total*$peak.Capex/$peak.Revenue
            $parentDa=$r.Total*$peak.Da/$peak.Revenue
            if ($null -eq $peakWorking) { $peakWorking=$newWorking-$wc }
            $held=$r.Total*$peak.Working/$peak.Revenue
            $wc=$held-$peakWorking
            $peakWorking=$held
        }
        $netInvest=$parentCap-$parentDa+$wc+$parentOther
        $taxRate=Blend .19 $s.Tax $phase
        $credit=if ($p -le 3) {.35} else {0}
        $pref=if ($p -le 2) {19.25*.0625} elseif ($p -eq 3) {19.25*.0625*147/365} else {0}
        $extraInterest=0.0
        if ($applyWaymoCoupon) {
            $start=$ValuationDate.AddYears($p-1)
            $end=$ValuationDate.AddYears($p)
            $part=[math]::Max(0.0,[math]::Min(1.0,($waymoMaturity-$start).Days/($end-$start).Days))
            $extraInterest=$waymoFace*($sofrProxy+$waymoSpread-$s.Rate)*$part
        }
        $interest=$commonDebt*$s.Rate+(1-$nci)*$extraInterest
        $totalInt=$grossDebt*$s.Rate+$extraInterest
        $tax=[math]::Max(0.0,($parentEbit-$interest)*$taxRate-$credit)
        $ni=$parentEbit-$interest-$tax-$pref
        $borrow=if ($variant -eq 'NoBorrow') {0} else {$L*$netInvest}
        $cash=$ni-$netInvest+$borrow
        $grossRaise=if ($variant -eq 'NoBorrow') {0} elseif ($variant -eq 'Peak') {$L*$invest} else {$borrow+$L*$minorInvestment}
        $commonDebt+=$borrow
        $grossDebt+=$grossRaise
        $consolidatedNi=$ebit-$totalInt-[math]::Max(0.0,($ebit-$totalInt)*$taxRate-$credit)-$pref
        $distribution=$consolidatedNi-$invest+$grossRaise
        $balanceEquity+=$consolidatedNi-$distribution
        if ([math]::Abs($assets-$liabs-$grossDebt-$balanceEquity) -gt .0000001) {throw "Funding invariant $id P$p"}
        $pv=$cash/[math]::Pow(1+$discount,$p)
        $presentValue+=$pv
        [pscustomobject]@{P=$p;Revenue=$r.Total;Operating=$ebit;Margin=$ebit/$r.Total;ParentEbit=$parentEbit;Segments=@($r.S,$r.C,$r.B);EbitParts=$ebitParts;Capex=$parentCap;Da=$parentDa;Wc=$wc;Working=$working;Other=$parentOther;Invest=$netInvest;Interest=$interest;Tax=$tax;Pref=$pref;Ni=$ni;ConsolidatedNi=$consolidatedNi;Borrow=$borrow;Cash=$cash;Pv=$pv;Assets=$assets;Liabs=$liabs;Debt=$grossDebt;Equity=$balanceEquity;CommonDebt=$commonDebt;Sbc=$cost.Sbc;Product=$r.Product;CapexParts=$spend;DaParts=$charges}
    }
    $last=$timeline[-1]
    $R=if ($id -in @('B03','B04')) {$discount} else {[math]::Max($s.ROIC,$discount)}
    $terminalEbit=$last.ParentEbit*(1+$Growth)
    $terminalNopat=$terminalEbit*(1-$s.Tax)
    $terminalNi=($terminalEbit-$last.CommonDebt*$s.Rate)*(1-$s.Tax)
    $terminalInvest=$terminalNopat*$Growth/$R
    $terminalBorrow=if ($variant -eq 'NoBorrow') {0} else {$L*$terminalInvest}
    $terminalOwnerCash=$terminalNi-$terminalInvest+$terminalBorrow
    $terminalPv=$terminalOwnerCash/($discount-$Growth)/[math]::Pow(1+$discount,$s.Years)
    [pscustomobject]@{ID=$id;Name=$s.Name;Prob=[decimal]$s.Probability;FV=($presentValue+$terminalPv+$netAssetsAtDate)/$Shares;P5=$timeline[4].Revenue;P10=$timeline[9].Revenue;StagePv=$presentValue;TermPv=$terminalPv;TermCash=$terminalOwnerCash;TermInvest=$terminalInvest;TermNopat=$terminalNopat;TermBorrow=$terminalBorrow;Timeline=$timeline}
}

function Get-Recovery ([double]$discount) {
    $estate=(50+45+35+270+70+15)-(185+117+47+52+20+19.25)
    [math]::Max(0.0,$estate/[math]::Pow(1+$discount,3)/$Shares)
}

$orderedRuns=New-Object 'System.Collections.Generic.List[object]'
for ($n=0; $n -le $auditFlags.Count; $n++) {
    $flags=if ($n -gt 0) { @($auditFlags[0..($n-1)]) } else { @() }
    $set=[ordered]@{}
    foreach ($id in $Scenarios.Keys) { $set[$id]=Invoke-Rebuild $id $Scenarios[$id] $flags $DiscountRate }
    $set.B07=[pscustomobject]@{ID='B07';Name='Commitment Default';Prob=.01d;FV=(Get-Recovery $DiscountRate)}
    $weighted=0.0; $printed=0d; $pTotal=0d
    foreach ($b in $set.Values) {
        $weighted+=[double]$b.Prob*$b.FV
        $printed+=$b.Prob*[math]::Round([decimal]$b.FV,2,[MidpointRounding]::AwayFromZero)
        $pTotal+=$b.Prob
    }
    if ($pTotal -ne 1d) { throw 'Probability invariant' }
    $orderedRuns.Add([pscustomobject]@{Applied=$flags;Cases=$set;Raw=$weighted;Printed=$printed})
}
$sens=@{}
foreach ($id in $Scenarios.Keys) {
    $b=$orderedRuns[-1].Cases[$id]
    $s=$Scenarios[$id]
    $peak=$b.Timeline | Sort-Object @{Expression='Margin';Descending=$true},P | Select-Object -First 1
    $sens[$id]=[pscustomobject]@{
        Minus=(Invoke-Rebuild $id $s $auditFlags ($DiscountRate-.01)).FV
        Plus=(Invoke-Rebuild $id $s $auditFlags ($DiscountRate+.01)).FV
        NoBorrow=(Invoke-Rebuild $id $s $auditFlags $DiscountRate 'NoBorrow').FV
        Peak=(Invoke-Rebuild $id $s $auditFlags $DiscountRate 'Peak' $peak).FV
        PeakP=$peak.P
    }
}
$closing=$orderedRuns[-1]
foreach ($run in $orderedRuns) { [pscustomobject]@{Applied=($run.Applied -join ',');Raw=$run.Raw;Printed=$run.Printed} | Format-List }
$closing.Cases.Values | Select-Object ID,FV,P5,P10,StagePv,TermPv,TermCash,TermInvest,@{Name='P1';Expression={$_.Timeline[0].Revenue}},@{Name='NI1';Expression={$_.Timeline[0].ConsolidatedNi}},@{Name='NI2';Expression={$_.Timeline[1].ConsolidatedNi}} | Format-Table
$sens.GetEnumerator() | ForEach-Object { [pscustomobject]@{ID=$_.Key;Minus=$_.Value.Minus;Plus=$_.Value.Plus;NoBorrow=$_.Value.NoBorrow;Peak=$_.Value.Peak;PeakP=$_.Value.PeakP} } | Sort-Object ID | Format-Table
if ($WriteTables) { . (Join-Path $PSScriptRoot '03-refute-tables.ps1') }
