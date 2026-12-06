# Veeva Systems review-stage final check
# USD millions except per-share amounts. All financial arithmetic is decimal.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$Inv = [Globalization.CultureInfo]::InvariantCulture

function DA([string]$Text) {
    return [decimal[]]($Text.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), $Inv) })
}
function F([decimal]$X, [int]$N=6) { return $X.ToString("N$N", $Inv) }
function AbsD([decimal]$X) { if ($X -lt 0) { return -$X }; return $X }
function Assert-Close([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label) {
    if ((AbsD ($Actual-$Expected)) -gt $Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected tolerance=$Tolerance"
    }
}

# Small known-value test required before material calculations.
[decimal]$Known = [decimal]'12.5' * [decimal]'0.08'
if ($Known -ne [decimal]'1.000') { throw 'Decimal arithmetic test failed' }

# Common inputs from the corrected model.
[datetime]$ValuationDate = [datetime]'2026-11-15'
[decimal]$Treasury = [decimal]'0.0515'
[decimal]$Erp = [decimal]'0.0441'
[decimal]$R = $Treasury + $Erp
[decimal]$Shares = [decimal]'164.621850'
[decimal]$ExcessAssets = [decimal]'6492.947'
[decimal]$OperatingCash = [decimal]'750'
[decimal]$Fixed0 = [decimal]'79.483' + [decimal]'55.647'
[decimal]$Deferred0 = [decimal]'27.835'
[decimal]$Goodwill = [decimal]'492.991'
[decimal]$OtherNet = [decimal]'60.470' - [decimal]'33.708'

# R1 touched baseline: FY2026 + H1 FY2027 - H1 FY2026, then the policy bridge.
[decimal]$RevenueTtm = [decimal]'3195.311' + [decimal]'1810.911' - [decimal]'1548.124'
[decimal]$NetIncomeTtm = [decimal]'908.906' + [decimal]'534.365' - [decimal]'428.499'
[decimal]$DnaTtm = [decimal]'37.972' + [decimal]'22.458' - [decimal]'19.948'
[decimal]$CapexTtm = [decimal]'29.131' + [decimal]'9.773' - [decimal]'12.213'
[decimal]$WcInvestmentTtm = [decimal]'66.259' + [decimal]'-526.328' - [decimal]'-408.449'
[decimal]$DeferredCostInvestmentTtm = ([decimal]'20.001'-[decimal]'16.423') + ([decimal]'7.679'-[decimal]'9.805') - ([decimal]'7.721'-[decimal]'8.205')
[decimal]$AcquisitionCashTtm = [decimal]'81.833'
[decimal]$OtherIncomeTtm = [decimal]'278.139' + [decimal]'148.930' - [decimal]'134.545'
[decimal]$TaxNormalization = [decimal]'0.233'
[decimal]$OwnerCashBeforeAcquisition = $NetIncomeTtm + $DnaTtm - $CapexTtm - $WcInvestmentTtm - $DeferredCostInvestmentTtm
[decimal]$OwnerCashAfterAllReinvestment = $OwnerCashBeforeAcquisition - $AcquisitionCashTtm
[decimal]$AfterTaxOtherIncome = $OtherIncomeTtm * ([decimal]1-$TaxNormalization)
[decimal]$NormalizedIncludingAcquisition = $OwnerCashAfterAllReinvestment - $AfterTaxOtherIncome - (-$WcInvestmentTtm)
[decimal]$NormalizedOngoingOwnerCash = $NormalizedIncludingAcquisition + $AcquisitionCashTtm

Assert-Close $RevenueTtm ([decimal]'3458.098') 0 'TTM revenue'
Assert-Close $OwnerCashBeforeAcquisition ([decimal]'1078.247') 0 'Owner cash before acquisition'
Assert-Close $OwnerCashAfterAllReinvestment ([decimal]'996.414') 0 'Owner cash after all reinvestment'
Assert-Close $NormalizedIncludingAcquisition ([decimal]'720.428092') 0 'Normalized including acquisition'
Assert-Close $NormalizedOngoingOwnerCash ([decimal]'802.261092') 0 'Normalized ongoing owner cash'

# Opening operating balance sheet used by the DCF.
[decimal]$Fy26Nwc = [decimal]'1259.737'+[decimal]'50.609'+[decimal]'126.470'-[decimal]'37.644'-[decimal]'45.857'-[decimal]'45.885'-[decimal]'1488.819'
[decimal]$OpeningNwc = $RevenueTtm * ($Fy26Nwc/[decimal]'3195.311')
[decimal]$OpeningIc = $OperatingCash+$OpeningNwc+$Fixed0+$Deferred0+$Goodwill+$OtherNet

# O4 is the only outcome whose schedule classification changed in Refute.
# The revenue, owner-cash-margin, reinvestment and tax drivers are re-entered here.
$O4 = [ordered]@{
    Id='O4'; Name='Trust fracture'; Probability=[decimal]'0.05'; G=[decimal]'0.0150'
    Comm=(DA '1300,1100,920,850,860,880,900,930,960,1000')
    Rdq=(DA '1700,1650,1650,1850,1950,2050,2160,2260,2350,2400')
    Svc=(DA '600,600,630,600,610,620,620,610,600,600')
    OcfMargin=(DA '.180,.100,.120,.150,.155,.160,.165,.170,.175,.180')
    Dna=(DA '.012,.012,.0115,.011,.0105,.0105,.010,.010,.010,.010')
    BaseCapex=(DA '.025,.035,.040,.042,.041,.040,.039,.0385,.038,.038')
    ReclassifiedCapex=(DA '.033,.045,.050,.050,.048,.046,.0445,.0435,.043,.043')
    Nwc=(DA '-.020,.000,.020,.030,.040,.045,.050,.050,.050,.050')
    OtherBefore=(DA '.008,.010,.010,.008,.007,.006,.0055,.005,.005,.005')
    OtherAfter=(DA '0,0,0,0,0,0,0,0,0,0')
    Tax=(DA '.233,.235,.238,.240,.242,.244,.246,.248,.249,.250')
}

function Build-O4($Case, [bool]$Corrected) {
    [decimal]$PrevNwc=$OpeningNwc
    [decimal]$PrevFixed=$Fixed0
    [decimal]$PrevDeferred=$Deferred0
    [decimal]$Factor=1
    [decimal]$PvExplicit=0
    $Rows=@()
    for($i=0;$i -lt 10;$i++) {
        [decimal]$Revenue=$Case.Comm[$i]+$Case.Rdq[$i]+$Case.Svc[$i]
        [decimal]$Nwc=$Revenue*$Case.Nwc[$i]
        [decimal]$WcInvestment=$Nwc-$PrevNwc
        [decimal]$Dna=$Revenue*$Case.Dna[$i]
        [decimal]$Capex=$Revenue*$(if($Corrected){$Case.ReclassifiedCapex[$i]}else{$Case.BaseCapex[$i]})
        [decimal]$Other=$Revenue*$(if($Corrected){$Case.OtherAfter[$i]}else{$Case.OtherBefore[$i]})
        [decimal]$NetInvestment=$Capex-$Dna+$WcInvestment+$Other
        [decimal]$OwnerCash=$Revenue*$Case.OcfMargin[$i]
        [decimal]$NetIncome=$OwnerCash+$NetInvestment
        [decimal]$OperatingIncome=$NetIncome/(1-$Case.Tax[$i])
        [decimal]$Fixed=$PrevFixed+$Capex-$Dna
        [decimal]$Deferred=$PrevDeferred+$Other
        [decimal]$InvestedCapital=$OperatingCash+$Nwc+$Fixed+$Deferred+$Goodwill+$OtherNet
        $Factor=$Factor*(1+$R)
        [decimal]$PvCash=$OwnerCash/$Factor
        $PvExplicit+=$PvCash
        [datetime]$PeriodEnd=$ValuationDate.AddYears($i+1)
        $Rows += [pscustomobject]@{
            Period=$i+1; EndDate=$PeriodEnd.ToString('yyyy-MM-dd'); Revenue=$Revenue
            Dna=$Dna; Capex=$Capex; WcInvestment=$WcInvestment; Other=$Other
            NetInvestment=$NetInvestment; OwnerCash=$OwnerCash; NetIncome=$NetIncome
            OperatingMargin=$OperatingIncome/$Revenue; Fixed=$Fixed; Deferred=$Deferred
            InvestedCapital=$InvestedCapital; DiscountFactor=$Factor; PvCash=$PvCash
        }
        [decimal]$PriorIc=$(if($i -eq 0){$OpeningIc}else{$Rows[$i-1].InvestedCapital})
        Assert-Close ($InvestedCapital-$PriorIc) $NetInvestment ([decimal]'0.000000000000001') "O4 IC roll P$($i+1)"
        $PrevNwc=$Nwc; $PrevFixed=$Fixed; $PrevDeferred=$Deferred
    }
    $P10=$Rows[9]
    [decimal]$TerminalRevenue=$P10.Revenue*(1+$Case.G)
    [decimal]$TerminalNwc=$TerminalRevenue*$Case.Nwc[9]
    [decimal]$TerminalWc=$TerminalNwc-($P10.Revenue*$Case.Nwc[9])
    [decimal]$TerminalDna=$TerminalRevenue*$Case.Dna[9]
    [decimal]$TerminalCapex=$TerminalRevenue*$(if($Corrected){$Case.ReclassifiedCapex[9]}else{$Case.BaseCapex[9]})
    [decimal]$TerminalOther=$TerminalRevenue*$(if($Corrected){$Case.OtherAfter[9]}else{$Case.OtherBefore[9]})
    [decimal]$TerminalNi=$TerminalRevenue*$P10.OperatingMargin*(1-$Case.Tax[9])
    [decimal]$TerminalNetInvestment=$TerminalCapex-$TerminalDna+$TerminalWc+$TerminalOther
    [decimal]$TerminalOwnerCash=$TerminalNi-$TerminalNetInvestment
    [decimal]$TerminalValue=$TerminalOwnerCash/($R-$Case.G)
    [decimal]$PvTerminal=$TerminalValue/$P10.DiscountFactor
    [decimal]$EquityValue=$PvExplicit+$PvTerminal+$ExcessAssets
    [decimal]$PerShare=$EquityValue/$Shares
    return [pscustomobject]@{
        Rows=$Rows; PvExplicit=$PvExplicit; TerminalRevenue=$TerminalRevenue
        TerminalCapex=$TerminalCapex; TerminalOther=$TerminalOther
        TerminalOwnerCash=$TerminalOwnerCash; TerminalValue=$TerminalValue
        PvTerminal=$PvTerminal; EquityValue=$EquityValue; PerShare=$PerShare
    }
}

$O4Before=Build-O4 $O4 $false
$O4After=Build-O4 $O4 $true
Assert-Close $O4After.PerShare ([decimal]'82.1955841047468718139314927') ([decimal]'0.0000005') 'O4 corrected per share'
Assert-Close $O4After.PerShare $O4Before.PerShare ([decimal]'0.000000000000001') 'O4 reclassification value effect'
Assert-Close $O4Before.Rows[0].Capex ([decimal]'90.000') 0 'O4 pre-reclassification P1 capex'
Assert-Close $O4Before.Rows[0].Other ([decimal]'28.800') 0 'O4 pre-reclassification P1 other reinvestment'
Assert-Close $O4After.Rows[0].Capex ([decimal]'118.800') 0 'O4 corrected P1 capex'
Assert-Close $O4After.Rows[0].Other 0 0 'O4 corrected P1 other reinvestment'
Assert-Close $O4After.TerminalCapex ([decimal]'174.580') 0 'O4 corrected terminal capex'
Assert-Close $O4After.TerminalOther 0 0 'O4 corrected terminal other reinvestment'
Assert-Close $O4After.TerminalOwnerCash $O4Before.TerminalOwnerCash ([decimal]'0.000000000000001') 'O4 terminal owner cash effect'

# Final table uses the independently reproduced exact DCF values from Refute.
$FinalOutcomes = @(
    [pscustomobject]@{Id='O1';Name='Agentic platform';Probability=[decimal]'0.25';Value=[decimal]'242.602955'}
    [pscustomobject]@{Id='O2';Name='Core compounding';Probability=[decimal]'0.50';Value=[decimal]'184.157616'}
    [pscustomobject]@{Id='O3';Name='CRM displacement';Probability=[decimal]'0.20';Value=[decimal]'122.962248'}
    [pscustomobject]@{Id='O4';Name='Trust fracture';Probability=[decimal]'0.05';Value=$O4After.PerShare}
)
[decimal]$ProbabilitySum=0
[decimal]$WeightedRaw=0
[decimal]$WeightedDisplayed=0
foreach($Outcome in $FinalOutcomes) {
    if([string]::IsNullOrWhiteSpace($Outcome.Id) -or [string]::IsNullOrWhiteSpace($Outcome.Name)) { throw 'Outcome ID/name missing' }
    $ProbabilitySum+=$Outcome.Probability
    $WeightedRaw+=$Outcome.Probability*$Outcome.Value
    [decimal]$RoundedValue=[decimal]::Round($Outcome.Value,2,[MidpointRounding]::AwayFromZero)
    $WeightedDisplayed+=$Outcome.Probability*$RoundedValue
}
Assert-Close $ProbabilitySum 1 ([decimal]'0.000000001') 'Probability sum'
Assert-Close $WeightedRaw ([decimal]'181.431775') ([decimal]'0.000001') 'Raw weighted value'
if([decimal]::Round($WeightedRaw,2,[MidpointRounding]::AwayFromZero) -ne [decimal]'181.43') { throw 'Raw weighted value rounding failed' }
if([decimal]::Round($WeightedDisplayed,2,[MidpointRounding]::AwayFromZero) -ne [decimal]'181.43') { throw 'Displayed-table weighted value rounding failed' }

# Exact proposed final JSON. Parse it and verify the form and every table value.
$FinalJson=@'
[
  {"name": "Agentic platform", "probability": 0.25, "fair_value": 242.60},
  {"name": "Core compounding", "probability": 0.50, "fair_value": 184.16},
  {"name": "CRM displacement", "probability": 0.20, "fair_value": 122.96},
  {"name": "Trust fracture", "probability": 0.05, "fair_value": 82.20}
]
'@
$Parsed=$FinalJson | ConvertFrom-Json
if($Parsed.Count -ne $FinalOutcomes.Count) { throw 'JSON outcome count failed' }
for($i=0;$i -lt $Parsed.Count;$i++) {
    $Names=@($Parsed[$i].PSObject.Properties.Name)
    if($Names.Count -ne 3 -or $Names[0] -ne 'name' -or $Names[1] -ne 'probability' -or $Names[2] -ne 'fair_value') { throw "JSON schema failed at index $i" }
    [decimal]$ExpectedFair=[decimal]::Round($FinalOutcomes[$i].Value,2,[MidpointRounding]::AwayFromZero)
    if($Parsed[$i].name -ne $FinalOutcomes[$i].Name) { throw "JSON name mismatch at index $i" }
    Assert-Close ([decimal]$Parsed[$i].probability) $FinalOutcomes[$i].Probability 0 "JSON probability index $i"
    Assert-Close ([decimal]$Parsed[$i].fair_value) $ExpectedFair 0 "JSON fair value index $i"
}

"Decimal test=$(F $Known 3); r=$(F $R 4); probability=$(F $ProbabilitySum 10)"
"R1 baseline: TTM revenue=$(F $RevenueTtm 3); before acquisition=$(F $OwnerCashBeforeAcquisition 3); after all reinvestment=$(F $OwnerCashAfterAllReinvestment 3); normalized including acquisition=$(F $NormalizedIncludingAcquisition 3); normalized ongoing=$(F $NormalizedOngoingOwnerCash 3)"
"O4 timing: P1 end=$($O4After.Rows[0].EndDate), factor=$(F $O4After.Rows[0].DiscountFactor 10); P10 end=$($O4After.Rows[9].EndDate), factor=$(F $O4After.Rows[9].DiscountFactor 10)"
"O4 corrected: PV explicit=$(F $O4After.PvExplicit 6); terminal value=$(F $O4After.TerminalValue 6); PV terminal=$(F $O4After.PvTerminal 6); equity=$(F $O4After.EquityValue 6); per share=$(F $O4After.PerShare 9)"
"O4 P1 classification: capex $(F $O4Before.Rows[0].Capex 3) -> $(F $O4After.Rows[0].Capex 3); other $(F $O4Before.Rows[0].Other 3) -> $(F $O4After.Rows[0].Other 3); total unchanged=$(F ($O4After.Rows[0].Capex+$O4After.Rows[0].Other) 3)"
"O4 classification: terminal capex $(F $O4Before.TerminalCapex 3) -> $(F $O4After.TerminalCapex 3); terminal other $(F $O4Before.TerminalOther 3) -> $(F $O4After.TerminalOther 3); per-share effect=$(F ($O4After.PerShare-$O4Before.PerShare) 9)"
"Final: weighted raw=$(F $WeightedRaw 9); weighted from displayed cents=$(F $WeightedDisplayed 6); reported=$([decimal]::Round($WeightedRaw,2,[MidpointRounding]::AwayFromZero).ToString('N2',$Inv)); JSON parsed and matched"
