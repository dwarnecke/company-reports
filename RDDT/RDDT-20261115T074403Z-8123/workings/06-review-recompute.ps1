# Final review of the corrected RDDT outcome schedules.
# Valuation date: 2026-11-15. USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse only the retained, fully disclosed drivers and calculation functions from
# the refute stage. Suppress that script's report and independently derive every
# corrected value below from its scenario inputs and schedule rows.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Assert-Close([string]$Label,[decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance){
    $Difference = [decimal][math]::Abs([double]($Actual-$Expected))
    if($Difference -gt $Tolerance){
        throw "$Label failed: actual=$Actual expected=$Expected difference=$Difference tolerance=$Tolerance"
    }
}

function Round-Cents([decimal]$Value){
    [decimal]::Round($Value,2,[MidpointRounding]::AwayFromZero)
}

$ExpectedFinal = [ordered]@{
    O1 = D '151.908794'
    O2 = D '82.887390'
    O3 = D '196.831070'
    O4 = D '31.262133'
}
$ExpectedR1 = [ordered]@{
    O1 = D '157.317164'
    O2 = D '85.973936'
    O3 = D '202.835109'
    O4 = D '32.762804'
}
$ExpectedOriginal = [ordered]@{
    O1 = D '158.888044'
    O2 = D '87.648940'
    O3 = D '211.388981'
    O4 = D '33.230893'
}

[decimal[]]$One = A @('1','1','1','1','1','1','1','1','1','1')
[decimal[]]$Zero = A @('0','0','0','0','0','0','0','0','0','0')
$Review = @()
$ProbabilityTotal = D '0'
$WeightedExact = D '0'
$WeightedRounded = D '0'

foreach($S in $Scenarios){
    $Raw = Get-UnscaledRevenue $S
    $Targets = Get-Targets $S
    $Scale = Get-EndpointScales $S $Raw $Targets
    $Adjust = Get-OpAdjustments $S $Scale $Targets

    $Original = Build-Schedule $S $One $Zero $false
    $R1 = Build-Schedule $S $Scale $Adjust $false
    $Final = Build-Schedule $S $Scale $Adjust $true

    # Recalculate the DCF independently from the corrected schedule rows.
    $Factor = D '1'
    $ExplicitPv = D '0'
    $MaxBridgeResidual = D '0'
    $MaxRollResidual = D '0'
    $PriorInvested = $BaseInvestedCapital
    foreach($Row in $Final.Rows){
        $Factor *= (D '1') + $R
        $ExplicitPv += [decimal]$Row.OwnerCash/$Factor

        $BridgeResidual = [decimal]$Row.OwnerCash - (
            [decimal]$Row.NetIncome + [decimal]$Row.Da - [decimal]$Row.Capex -
            [decimal]$Row.Wc - [decimal]$Row.OtherReinvestment
        )
        $BridgeResidual = [decimal][math]::Abs([double]$BridgeResidual)
        if($BridgeResidual -gt $MaxBridgeResidual){$MaxBridgeResidual=$BridgeResidual}

        $RollResidual = [decimal]$Row.Invested - $PriorInvested - (
            [decimal]$Row.Capex - [decimal]$Row.Da + [decimal]$Row.Wc +
            [decimal]$Row.OtherReinvestment
        )
        $RollResidual = [decimal][math]::Abs([double]$RollResidual)
        if($RollResidual -gt $MaxRollResidual){$MaxRollResidual=$RollResidual}
        $PriorInvested = [decimal]$Row.Invested
    }

    # Independently rebuild the terminal receipt from period 10's retained drivers.
    $Last = $Final.Rows[9]
    $TerminalRevenue = [decimal]$Last.Revenue*((D '1')+[decimal]$S.G)
    $TerminalOpIncome = $TerminalRevenue*([decimal]$S.Op[9]+[decimal]$Adjust[9])
    $TerminalNetIncome = $TerminalOpIncome*((D '1')-$NormalTax)
    $TerminalDa = $TerminalRevenue*[decimal]$S.Da[9]
    $TerminalCapex = $TerminalRevenue*[decimal]$S.Capex[9]
    $TerminalWc = ($TerminalRevenue-[decimal]$Last.Revenue)*[decimal]$S.Wc
    $TerminalCashCosts = ($TerminalRevenue-$TerminalOpIncome)-(
        $TerminalRevenue*[decimal]$S.Sbc[9]
    )-$TerminalDa
    $TerminalOperatingCash = $TerminalCashCosts*$CashCoverageRatio
    $TerminalOther = $TerminalOperatingCash-[decimal]$Last.OperatingCash
    $TerminalOwner = $TerminalNetIncome+$TerminalDa-$TerminalCapex-$TerminalWc-$TerminalOther
    $TerminalValue = $TerminalOwner/($R-[decimal]$S.G)
    $TerminalPv = $TerminalValue/$Factor
    $OperatingValue = $ExplicitPv+$TerminalPv
    $EquityValue = $OperatingValue+$Excess
    $PerShare = $EquityValue/$Shares

    Assert-Close "$($S.Id) explicit PV" $ExplicitPv ([decimal]$Final.Value.ExplicitPv) (D '0.000000001')
    Assert-Close "$($S.Id) terminal revenue" $TerminalRevenue ([decimal]$Final.TerminalRevenue) (D '0.000000001')
    Assert-Close "$($S.Id) terminal owner cash" $TerminalOwner ([decimal]$Final.TerminalOwner) (D '0.000000001')
    Assert-Close "$($S.Id) terminal value" $TerminalValue ([decimal]$Final.Value.Terminal) (D '0.000000001')
    Assert-Close "$($S.Id) final value" $PerShare ([decimal]$ExpectedFinal[$S.Id]) (D '0.0000005')
    Assert-Close "$($S.Id) R1 value" ([decimal]$R1.Value.PerShare) ([decimal]$ExpectedR1[$S.Id]) (D '0.0000005')
    Assert-Close "$($S.Id) original value" ([decimal]$Original.Value.PerShare) ([decimal]$ExpectedOriginal[$S.Id]) (D '0.0000005')
    Assert-Close "$($S.Id) year-5 revenue endpoint" ([decimal]$Final.Rows[4].Revenue) ([decimal]$Targets.Y5) (D '0.000000001')
    Assert-Close "$($S.Id) year-10 revenue endpoint" ([decimal]$Final.Rows[9].Revenue) ([decimal]$Targets.Y10) (D '0.000000001')
    Assert-Close "$($S.Id) owner bridge" $MaxBridgeResidual (D '0') (D '0.000000001')
    Assert-Close "$($S.Id) balance roll" $MaxRollResidual (D '0') (D '0.000000001')

    $EffectR1 = [decimal]$R1.Value.PerShare-[decimal]$Original.Value.PerShare
    $EffectR2 = $PerShare-[decimal]$R1.Value.PerShare
    $ProbabilityTotal += [decimal]$S.Probability
    $WeightedExact += [decimal]$S.Probability*$PerShare
    $WeightedRounded += [decimal]$S.Probability*(Round-Cents $PerShare)

    $Review += [pscustomobject]@{
        Id=$S.Id; Name=$S.Name; Probability=[decimal]$S.Probability
        Original=[decimal]$Original.Value.PerShare; R1=[decimal]$R1.Value.PerShare
        Final=$PerShare; EffectR1=$EffectR1; EffectR2=$EffectR2
        ExplicitPv=$ExplicitPv; TerminalOwner=$TerminalOwner
        TerminalValue=$TerminalValue; TerminalPv=$TerminalPv
        OperatingValue=$OperatingValue; EquityValue=$EquityValue
        Rows=$Final.Rows; TerminalRevenue=$TerminalRevenue
        TerminalNetIncome=$TerminalNetIncome; TerminalDa=$TerminalDa
        TerminalCapex=$TerminalCapex; TerminalWc=$TerminalWc
        TerminalOperatingCash=$TerminalOperatingCash; TerminalOther=$TerminalOther
        MaxBridgeResidual=$MaxBridgeResidual; MaxRollResidual=$MaxRollResidual
    }
}

Assert-Close 'probability total' $ProbabilityTotal (D '1') (D '0.000000001')
Assert-Close 'weighted exact value' $WeightedExact (D '106.498410') (D '0.0000005')
Assert-Close 'weighted value from displayed cents' $WeightedRounded (D '106.499') (D '0.000000001')

# Reproduce the two applied finding effects, including their weighted effects.
$WeightedOriginal = D '0'; $WeightedR1 = D '0'; $WeightedFinal = D '0'
foreach($X in $Review){
    $WeightedOriginal += [decimal]$X.Probability*[decimal]$X.Original
    $WeightedR1 += [decimal]$X.Probability*[decimal]$X.R1
    $WeightedFinal += [decimal]$X.Probability*[decimal]$X.Final
}
Assert-Close 'R1 weighted effect' ($WeightedR1-$WeightedOriginal) (D '-2.106618') (D '0.0000005')
Assert-Close 'R2 weighted effect' ($WeightedFinal-$WeightedR1) (D '-3.816281') (D '0.0000005')

# Validate the exact final JSON form: a bare array; four records; exactly three
# allowed properties; and values matching the displayed table.
$JsonObjects = foreach($X in $Review){
    [ordered]@{
        name = [string]$X.Name
        probability = [decimal]$X.Probability
        fair_value = Round-Cents ([decimal]$X.Final)
    }
}
$Json = $JsonObjects | ConvertTo-Json -Compress
$Parsed = $Json | ConvertFrom-Json
if(@($Parsed).Count -ne $Review.Count){throw 'JSON outcome count mismatch'}
for($I=0;$I -lt $Review.Count;$I++){
    $Names = @($Parsed[$I].PSObject.Properties.Name)
    if($Names.Count -ne 3 -or ($Names -join ',') -ne 'name,probability,fair_value'){
        throw "JSON schema mismatch at outcome $I"
    }
    if($Parsed[$I].name -ne $Review[$I].Name){throw "JSON name mismatch at outcome $I"}
    Assert-Close "JSON probability $I" ([decimal]$Parsed[$I].probability) ([decimal]$Review[$I].Probability) (D '0')
    Assert-Close "JSON fair value $I" ([decimal]$Parsed[$I].fair_value) (Round-Cents ([decimal]$Review[$I].Final)) (D '0')
}

Write-Output "CHECK probability_sum=$(F $ProbabilityTotal 12) weighted_exact=$(F $WeightedExact 6) weighted_from_displayed_cents=$(F $WeightedRounded 6)"
Write-Output "CHECK R1_weighted_effect=$(F ($WeightedR1-$WeightedOriginal) 6) R2_weighted_effect=$(F ($WeightedFinal-$WeightedR1) 6)"
foreach($X in $Review){
    Write-Output "$($X.Id) original=$(F $X.Original 6) R1=$(F $X.R1 6) final=$(F $X.Final 6) R1_effect=$(F $X.EffectR1 6) R2_effect=$(F $X.EffectR2 6)"
    Write-Output 'PeriodEnd|Revenue|Growth|OpMargin|NetIncome|DA|Capex|WC|OperatingCash|OtherReinvestment|OwnerCash|DiscountFactor|PV'
    $Factor = D '1'
    for($I=0;$I -lt 10;$I++){
        $Row = $X.Rows[$I]
        $Factor *= (D '1')+$R
        $EndDate = (Get-Date '2027-11-15').AddYears($I).ToString('yyyy-MM-dd')
        Write-Output "$EndDate|$(F $Row.Revenue 3)|$(F $Row.RevenueGrowth 6)|$(F $Row.OpMargin 6)|$(F $Row.NetIncome 3)|$(F $Row.Da 3)|$(F $Row.Capex 3)|$(F $Row.Wc 3)|$(F $Row.OperatingCash 3)|$(F $Row.OtherReinvestment 3)|$(F $Row.OwnerCash 3)|$(F $Factor 9)|$(F ([decimal]$Row.OwnerCash/$Factor) 3)"
    }
    Write-Output "terminal|$(F $X.TerminalRevenue 3)|g=$(F ([decimal]($Scenarios | Where-Object Id -eq $X.Id).G) 6)|NI=$(F $X.TerminalNetIncome 3)|DA=$(F $X.TerminalDa 3)|capex=$(F $X.TerminalCapex 3)|WC=$(F $X.TerminalWc 3)|cash=$(F $X.TerminalOperatingCash 3)|other=$(F $X.TerminalOther 3)|owner=$(F $X.TerminalOwner 3)|TV=$(F $X.TerminalValue 3)|TVPV=$(F $X.TerminalPv 3)"
    Write-Output "value|explicitPV=$(F $X.ExplicitPv 3)|operating=$(F $X.OperatingValue 3)|excess=$(F $Excess 3)|equity=$(F $X.EquityValue 3)|shares=$(F $Shares 3)|per_share=$(F $X.Final 6)|bridge_residual=$(F $X.MaxBridgeResidual 9)|roll_residual=$(F $X.MaxRollResidual 9)"
}
Write-Output "JSON=$Json"
