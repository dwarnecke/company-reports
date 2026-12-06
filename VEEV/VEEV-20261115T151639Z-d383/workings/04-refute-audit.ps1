# Veeva Systems refute-stage independent audit
# USD millions except per-share amounts. All arithmetic is decimal.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$Inv = [Globalization.CultureInfo]::InvariantCulture

function DA([string]$Text) {
    return [decimal[]]($Text.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), $Inv) })
}
function AbsD([decimal]$X) { if ($X -lt 0) { return -$X }; return $X }
function F([decimal]$X, [int]$N=3) { return $X.ToString("N$N", $Inv) }

# Known-value decimal check.
[decimal]$Known = [decimal]'1.2' + [decimal]'2.3'
if ($Known -ne [decimal]'3.5') { throw 'Decimal test failed' }

# Rate re-derivation from the cited observations.
[decimal]$Treasury = [decimal]'0.0515'
[decimal]$Erp = [decimal]'0.0441'
[decimal]$R = $Treasury + $Erp
if ($R -ne [decimal]'0.0956') { throw 'Rate check failed' }

# Period-1 challenge against the latest reported quarter and the only current
# quantitative guidance. Period 1 is the twelve months ending November 15, 2027.
[decimal]$Fy27GuideMid = ([decimal]'3682' + [decimal]'3687') / [decimal]2
[decimal]$Q3GuideMid = ([decimal]'932' + [decimal]'935') / [decimal]2
[decimal]$H1Fy27Revenue = [decimal]'1810.911'
[decimal]$ImpliedQ4Fy27 = $Fy27GuideMid - $H1Fy27Revenue - $Q3GuideMid
[decimal]$FutureQ4GuideSlice = $ImpliedQ4Fy27 * [decimal]77 / [decimal]92
[decimal]$LatestQuarterAnnualRevenue = [decimal]'927.963' * [decimal]4
[decimal]$LatestQuarterOperatingMargin = [decimal]'275.018' / [decimal]'927.963'
[decimal]$LatestQuarterDnaAnnual = ([decimal]'22.458' - [decimal]'11.587') * [decimal]4
[decimal]$LatestQuarterCapexAnnual = ([decimal]'9.773' - [decimal]'1.751') * [decimal]4
[decimal]$LatestQuarterTaxRate = [decimal]'76.101' / [decimal]'349.530'

# TTM source inputs: FY2026 + H1 FY2027 - H1 FY2026.
[decimal]$RevenueTtm = [decimal]'3195.311' + [decimal]'1810.911' - [decimal]'1548.124'
[decimal]$NetIncomeTtm = [decimal]'908.906' + [decimal]'534.365' - [decimal]'428.499'
[decimal]$DnaTtm = [decimal]'37.972' + [decimal]'22.458' - [decimal]'19.948'
[decimal]$CapexTtm = [decimal]'29.131' + [decimal]'9.773' - [decimal]'12.213'
[decimal]$WcInvestmentTtm = [decimal]'66.259' + [decimal]'-526.328' - [decimal]'-408.449'
[decimal]$DeferredCostInvestmentTtm = ([decimal]'20.001'-[decimal]'16.423') + ([decimal]'7.679'-[decimal]'9.805') - ([decimal]'7.721'-[decimal]'8.205')
[decimal]$AcquisitionInvestmentTtm = [decimal]'81.833'
[decimal]$OtherIncomeTtm = [decimal]'278.139' + [decimal]'148.930' - [decimal]'134.545'
[decimal]$TaxNormalization = [decimal]'0.233'

[decimal]$OwnerCashBeforeAcquisition = $NetIncomeTtm + $DnaTtm - $CapexTtm - $WcInvestmentTtm - $DeferredCostInvestmentTtm
[decimal]$ReportedOwnerCashAllIdentifiedReinvestment = $OwnerCashBeforeAcquisition - $AcquisitionInvestmentTtm
[decimal]$AfterTaxOtherIncome = $OtherIncomeTtm * ([decimal]1-$TaxNormalization)
[decimal]$NormalizedIncludingAcquisition = $ReportedOwnerCashAllIdentifiedReinvestment - $AfterTaxOtherIncome - (-$WcInvestmentTtm)
[decimal]$NormalizedAcquisitionAddedBack = $NormalizedIncludingAcquisition + $AcquisitionInvestmentTtm

# Common valuation and opening operating-balance-sheet inputs, re-entered from filings.
[decimal]$Shares = [decimal]'164.621850'
[decimal]$Excess = [decimal]'6492.947'
[decimal]$OperatingCash = [decimal]'750'
[decimal]$Fixed0 = [decimal]'79.483' + [decimal]'55.647'
[decimal]$Deferred0 = [decimal]'27.835'
[decimal]$Goodwill = [decimal]'492.991'
[decimal]$OtherNet = [decimal]'60.470' - [decimal]'33.708'
[decimal]$Fy26Nwc = [decimal]'1259.737'+[decimal]'50.609'+[decimal]'126.470'-[decimal]'37.644'-[decimal]'45.857'-[decimal]'45.885'-[decimal]'1488.819'
[decimal]$OpeningNwc = $RevenueTtm * ($Fy26Nwc/[decimal]'3195.311')
[decimal]$OpeningIc = $OperatingCash+$OpeningNwc+$Fixed0+$Deferred0+$Goodwill+$OtherNet

# Independently re-entered stated drivers. Commercial + R&D/Q + services must equal revenue.
$Cases = @(
    [ordered]@{
        Id='O1'; Name='Agentic platform'; Probability=[decimal]'0.25'; G=[decimal]'0.0300'
        Comm=(DA '1600,1860,2160,2500,2730,2930,3080,3200,3300,3400')
        Rdq=(DA '1900,2300,2700,3300,3800,4270,4700,5100,5480,5800')
        Svc=(DA '700,790,960,1000,1120,1220,1320,1360,1340,1300')
        OcfMargin=(DA '.240,.250,.270,.290,.295,.300,.303,.306,.308,.310')
        Dna=(DA '.011,.0105,.010,.0095,.009,.0085,.008,.0075,.0072,.007')
        Capex=(DA '.010,.011,.012,.014,.015,.016,.017,.0175,.018,.018')
        Nwc=(DA '-.055,-.055,-.055,-.055,-.055,-.055,-.055,-.055,-.055,-.055')
        Other=(DA '.001,.001,.001,.001,.001,.001,.001,.001,.001,.001')
        Tax=(DA '.233,.235,.238,.240,.242,.244,.246,.248,.249,.250')
    },
    [ordered]@{
        Id='O2'; Name='Core compounding'; Probability=[decimal]'0.50'; G=[decimal]'0.0275'
        Comm=(DA '1550,1700,1850,2000,2140,2250,2350,2420,2480,2530')
        Rdq=(DA '1870,2180,2500,2950,3350,3730,4080,4400,4680,4920')
        Svc=(DA '680,770,870,850,860,870,870,850,820,750')
        OcfMargin=(DA '.235,.240,.250,.260,.264,.268,.271,.274,.277,.280')
        Dna=(DA '.011,.0105,.010,.0095,.009,.0085,.008,.0075,.0072,.007')
        Capex=(DA '.009,.010,.011,.012,.013,.014,.015,.0155,.016,.016')
        Nwc=(DA '-.050,-.050,-.050,-.050,-.050,-.050,-.050,-.050,-.050,-.050')
        Other=(DA '.001,.001,.001,.001,.001,.001,.001,.001,.001,.001')
        Tax=(DA '.233,.235,.238,.240,.242,.244,.246,.248,.249,.250')
    },
    [ordered]@{
        Id='O3'; Name='CRM displacement'; Probability=[decimal]'0.20'; G=[decimal]'0.0250'
        Comm=(DA '1430,1320,1200,1180,1200,1230,1260,1290,1320,1350')
        Rdq=(DA '1880,2100,2350,2700,2950,3200,3430,3650,3850,4050')
        Svc=(DA '640,680,750,720,700,650,610,580,550,500')
        OcfMargin=(DA '.220,.200,.190,.200,.203,.207,.210,.214,.217,.220')
        Dna=(DA '.011,.0105,.010,.0095,.009,.009,.0085,.0085,.008,.008')
        Capex=(DA '.010,.012,.014,.018,.018,.017,.0165,.016,.016,.016')
        Nwc=(DA '-.045,-.040,-.035,-.030,-.025,-.020,-.020,-.020,-.020,-.020')
        Other=(DA '.001,.001,.001,.001,.001,.001,.001,.001,.001,.001')
        Tax=(DA '.233,.235,.238,.240,.242,.244,.246,.248,.249,.250')
    },
    [ordered]@{
        Id='O4'; Name='Trust fracture'; Probability=[decimal]'0.05'; G=[decimal]'0.0150'
        Comm=(DA '1300,1100,920,850,860,880,900,930,960,1000')
        Rdq=(DA '1700,1650,1650,1850,1950,2050,2160,2260,2350,2400')
        Svc=(DA '600,600,630,600,610,620,620,610,600,600')
        OcfMargin=(DA '.180,.100,.120,.150,.155,.160,.165,.170,.175,.180')
        Dna=(DA '.012,.012,.0115,.011,.0105,.0105,.010,.010,.010,.010')
        Capex=(DA '.025,.035,.040,.042,.041,.040,.039,.0385,.038,.038')
        Nwc=(DA '-.020,.000,.020,.030,.040,.045,.050,.050,.050,.050')
        Other=(DA '.008,.010,.010,.008,.007,.006,.0055,.005,.005,.005')
        Tax=(DA '.233,.235,.238,.240,.242,.244,.246,.248,.249,.250')
    }
)

function Audit-Case($C, [bool]$ReclassifyO4=$false) {
    [decimal]$PrevNwc=$OpeningNwc
    [decimal]$PrevFixed=$Fixed0
    [decimal]$PrevDeferred=$Deferred0
    [decimal]$Factor=1
    [decimal]$Pv=0
    $Rows=@()
    for($i=0;$i -lt 10;$i++) {
        [decimal]$Rev=$C.Comm[$i]+$C.Rdq[$i]+$C.Svc[$i]
        [decimal]$Nwc=$Rev*$C.Nwc[$i]
        [decimal]$Wc=$Nwc-$PrevNwc
        [decimal]$Dna=$Rev*$C.Dna[$i]
        [decimal]$Capex=$Rev*$C.Capex[$i]
        [decimal]$Other=$Rev*$C.Other[$i]
        if($ReclassifyO4 -and $C.Id -eq 'O4') { $Capex += $Other; $Other=0 }
        [decimal]$NetInvestment=$Capex-$Dna+$Wc+$Other
        [decimal]$OwnerCash=$Rev*$C.OcfMargin[$i]
        [decimal]$Ni=$OwnerCash+$NetInvestment
        [decimal]$OpIncome=$Ni/(1-$C.Tax[$i])
        [decimal]$Fixed=$PrevFixed+$Capex-$Dna
        [decimal]$Deferred=$PrevDeferred+$Other
        [decimal]$Ic=$OperatingCash+$Nwc+$Fixed+$Deferred+$Goodwill+$OtherNet
        $Factor*=(1+$R)
        [decimal]$PvCash=$OwnerCash/$Factor
        $Pv+=$PvCash
        $Rows += [pscustomobject]@{Revenue=$Rev;Nwc=$Nwc;Wc=$Wc;Dna=$Dna;Capex=$Capex;Other=$Other;NetInvestment=$NetInvestment;OwnerCash=$OwnerCash;NetIncome=$Ni;OpIncome=$OpIncome;OpMargin=$OpIncome/$Rev;Fixed=$Fixed;Deferred=$Deferred;Ic=$Ic;Factor=$Factor;Pv=$PvCash}
        if((AbsD (($Ic-($(if($i -eq 0){$OpeningIc}else{$Rows[$i-1].Ic})))-$NetInvestment)) -gt [decimal]'0.000000000000001') { throw "$($C.Id) IC roll failed" }
        $PrevNwc=$Nwc;$PrevFixed=$Fixed;$PrevDeferred=$Deferred
    }
    $T10=$Rows[9]
    [decimal]$Rev11=$T10.Revenue*(1+$C.G)
    [decimal]$Nwc11=$Rev11*$C.Nwc[9]
    [decimal]$Wc11=$Nwc11-$T10.Nwc
    [decimal]$Dna11=$Rev11*$C.Dna[9]
    [decimal]$Capex11=$Rev11*$C.Capex[9]
    [decimal]$Other11=$Rev11*$C.Other[9]
    if($ReclassifyO4 -and $C.Id -eq 'O4') { $Capex11 += $Other11; $Other11=0 }
    [decimal]$Ni11=$Rev11*$T10.OpMargin*(1-$C.Tax[9])
    [decimal]$NetInvestment11=$Capex11-$Dna11+$Wc11+$Other11
    [decimal]$Ocf11=$Ni11-$NetInvestment11
    [decimal]$Tv=$Ocf11/($R-$C.G)
    [decimal]$PvTv=$Tv/$T10.Factor
    [decimal]$Equity=$Pv+$PvTv+$Excess
    [decimal]$PerShare=$Equity/$Shares
    [decimal]$Ic11=$T10.Ic+$NetInvestment11
    [decimal]$ReinvestmentRate=$NetInvestment11/$Ni11
    [decimal]$Ronic=$C.G/$ReinvestmentRate
    [decimal]$BsRonic=($Ni11-$T10.NetIncome)/($Ic11-$T10.Ic)
    return [pscustomobject]@{Id=$C.Id;Name=$C.Name;Probability=$C.Probability;Rows=$Rows;PvExplicit=$Pv;Tv=$Tv;PvTv=$PvTv;Equity=$Equity;PerShare=$PerShare;TerminalOcf=$Ocf11;Ronic=$Ronic;BsRonic=$BsRonic;TerminalCapex=$Capex11;TerminalOther=$Other11}
}

function Audit-NoFade($C, $A) {
    # Independently hold period-4 operating, tax, D&A, capex, NWC and other-reinvestment ratios.
    $Base=$A.Rows[3]
    [decimal]$PrevNwc=$Base.Nwc
    [decimal]$Factor=1
    [decimal]$Pv=0
    for($i=0;$i -lt 10;$i++) {
        if($i -le 3) {
            [decimal]$Cash=$A.Rows[$i].OwnerCash
            [decimal]$Nwc=$A.Rows[$i].Nwc
        } else {
            [decimal]$Rev=$A.Rows[$i].Revenue
            [decimal]$Nwc=$Rev*($Base.Nwc/$Base.Revenue)
            [decimal]$Wc=$Nwc-$PrevNwc
            [decimal]$Ni=$Rev*$Base.OpMargin*(1-$C.Tax[3])
            [decimal]$Dna=$Rev*$C.Dna[3]
            [decimal]$Capex=$Rev*$C.Capex[3]
            [decimal]$Other=$Rev*$C.Other[3]
            [decimal]$Cash=$Ni+$Dna-$Capex-$Wc-$Other
        }
        $Factor*=(1+$R)
        $Pv+=$Cash/$Factor
        $PrevNwc=$Nwc
    }
    [decimal]$Rev11=$A.Rows[9].Revenue*(1+$C.G)
    [decimal]$Nwc11=$Rev11*($Base.Nwc/$Base.Revenue)
    [decimal]$Wc11=$Nwc11-$PrevNwc
    [decimal]$Ni11=$Rev11*$Base.OpMargin*(1-$C.Tax[3])
    [decimal]$Dna11=$Rev11*$C.Dna[3]
    [decimal]$Capex11=$Rev11*$C.Capex[3]
    [decimal]$Other11=$Rev11*$C.Other[3]
    [decimal]$Cash11=$Ni11+$Dna11-$Capex11-$Wc11-$Other11
    [decimal]$Tv=$Cash11/($R-$C.G)
    return ($Pv+$Tv/$Factor+$Excess)/$Shares
}

$Audit=@($Cases|ForEach-Object{Audit-Case $_ $false})
$Corrected=@($Cases|ForEach-Object{Audit-Case $_ $true})
[decimal]$Probability=0;[decimal]$Weighted=0;[decimal]$CorrectedWeighted=0
foreach($A in $Audit){$Probability+=$A.Probability;$Weighted+=$A.Probability*$A.PerShare}
foreach($A in $Corrected){$CorrectedWeighted+=$A.Probability*$A.PerShare}
if($Probability-ne 1){throw 'Probability failed'}

# Maximum dilution bound: all outstanding options and RSUs counted as shares, with no treasury-method offset.
[decimal]$FullDilutionShares=[decimal]'161.908850'+[decimal]'14.922449'+[decimal]'3.771874'
[decimal]$WeightedFullDilutionBound=[decimal]0

"Decimal test=$Known; r=$(F $R 4); probability=$(F $Probability 10)"
"Period-1 checks: FY27 guide midpoint=$(F $Fy27GuideMid); implied Q4=$(F $ImpliedQ4Fy27); future 77/92 Q4 slice=$(F $FutureQ4GuideSlice); Q2 annual revenue=$(F $LatestQuarterAnnualRevenue); Q2 op margin=$(F ($LatestQuarterOperatingMargin*[decimal]100) 2)%; capex=$(F $LatestQuarterCapexAnnual); D&A=$(F $LatestQuarterDnaAnnual); tax=$(F ($LatestQuarterTaxRate*[decimal]100) 2)%"
"TTM revenue=$(F $RevenueTtm); NI=$(F $NetIncomeTtm); D&A=$(F $DnaTtm); capex=$(F $CapexTtm); WC investment=$(F $WcInvestmentTtm); deferred-cost investment=$(F $DeferredCostInvestmentTtm); acquisition=$(F $AcquisitionInvestmentTtm)"
"Owner cash before acquisition=$(F $OwnerCashBeforeAcquisition); reported after all identified reinvestment=$(F $ReportedOwnerCashAllIdentifiedReinvestment); normalized before acquisition add-back=$(F $NormalizedIncludingAcquisition); normalized after explicit acquisition add-back=$(F $NormalizedAcquisitionAddedBack)"
foreach($i in 0..3){
    $A=$Audit[$i];$C=$Corrected[$i]
    [decimal]$Bound=$A.Equity/$FullDilutionShares
    $WeightedFullDilutionBound += $A.Probability*$Bound
    [decimal]$NoFade=Audit-NoFade $Cases[$i] $A
    "$($A.Id): recomputed=$(F $A.PerShare 6); corrected=$(F $C.PerShare 6); effect=$(F ($C.PerShare-$A.PerShare) 6); PVexplicit=$(F $A.PvExplicit); PVTV=$(F $A.PvTv); terminalOCF=$(F $A.TerminalOcf); RONIC=$(F ($A.Ronic*100) 2)%; no-fade=$(F $NoFade 6); no-fade-effect=$(F ($NoFade-$A.PerShare) 6); corrected terminal capex=$(F $C.TerminalCapex); corrected other=$(F $C.TerminalOther); full-dilution-bound=$(F $Bound 2); bound-effect=$(F ($Bound-$A.PerShare) 2)"
}
"weighted=$(F $Weighted 6); corrected-weighted=$(F $CorrectedWeighted 6); corrected-effect=$(F ($CorrectedWeighted-$Weighted) 6); full-dilution shares=$(F $FullDilutionShares 6); weighted full-dilution bound=$(F $WeightedFullDilutionBound 6); bound effect=$(F ($WeightedFullDilutionBound-$Weighted) 6)"
"All segment additions, owner-cash bridges, invested-capital rolls, terminal calculations and probability checks passed."
