# Apple Inc. outside-comparison calculations
# Valuation date: 2026-11-14
# Units: USD millions except per-share figures; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse the independently audited Refute model and its corrected post-balance-sheet inputs.
# Capturing the prior script's printed audit leaves its inputs and functions in this scope.
$PriorAuditOutput = . "$PSScriptRoot\04-refute-audit.ps1"

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic self-test failed.' }

# Current MarketScreener consensus inputs retrieved 2026-11-14.
# Annual figures and quarterly figures are separately scaled because the live feed does not
# make the displayed quarterly estimates sum exactly to its displayed annual estimates.
$ConsensusAnnual = @{
    Revenue = @([decimal]528253,[decimal]571043,[decimal]607228)
    NI      = @([decimal]136329,[decimal]150483,[decimal]162949)
    EBIT    = @([decimal]163387,[decimal]180748,[decimal]195285)
    EBT     = @([decimal]163260,[decimal]180437,[decimal]196690)
}
$ConsensusQuarterly = @{
    Revenue = @(
        @([decimal]156430,[decimal]124000,[decimal]120214,[decimal]123666),
        @([decimal]169524,[decimal]136651,[decimal]132134,[decimal]138226)
    )
    NI = @(
        @([decimal]42490,[decimal]31131,[decimal]29788,[decimal]31094),
        @([decimal]46641,[decimal]34559,[decimal]32830,[decimal]35782)
    )
    EBIT = @(
        @([decimal]51020,[decimal]37229,[decimal]35541,[decimal]36982),
        @([decimal]56245,[decimal]43326,[decimal]39928,[decimal]43645)
    )
    EBT = @(
        @([decimal]50975,[decimal]37165,[decimal]35697,[decimal]37153),
        @([decimal]55952,[decimal]41253,[decimal]38958,[decimal]42731)
    )
}

# Apple fiscal-calendar day weights.
# P1: 42 days remaining in FY27 Q1 + FY27 Q2-Q4 + 50 days of FY28 Q1 = 365 days.
# P2: 41 days remaining in FY28 Q1 + FY28 Q2-Q4 (Q4 contains the 53rd week)
#     + 45 days of FY29 Q1 = 366 days through 2028-11-14.
[decimal]$QuarterDays = 91
[decimal]$P1FY27Q1Days = 42
[decimal]$P1FY28Q1Days = 50
[decimal]$P2FY28Q1Days = 41
[decimal]$P2FY29Q1Days = 45

function Get-RebasedConsensusSeries {
    param([string]$Name)
    [decimal[]]$Annual = $ConsensusAnnual[$Name]
    [decimal[]]$FY27Raw = $ConsensusQuarterly[$Name][0]
    [decimal[]]$FY28Raw = $ConsensusQuarterly[$Name][1]
    [decimal]$Scale27 = $Annual[0] / (($FY27Raw | Measure-Object -Sum).Sum)
    [decimal]$Scale28 = $Annual[1] / (($FY28Raw | Measure-Object -Sum).Sum)
    [decimal[]]$FY27 = @($FY27Raw | ForEach-Object { [decimal]$_ * $Scale27 })
    [decimal[]]$FY28 = @($FY28Raw | ForEach-Object { [decimal]$_ * $Scale28 })
    [decimal]$FY29Q1 = $FY28[0] * ($Annual[2] / $Annual[1])
    [decimal]$P1 = $FY27[0]*($P1FY27Q1Days/$QuarterDays) + $FY27[1] + $FY27[2] + $FY27[3] + $FY28[0]*($P1FY28Q1Days/$QuarterDays)
    [decimal]$P2 = $FY28[0]*($P2FY28Q1Days/$QuarterDays) + $FY28[1] + $FY28[2] + $FY28[3] + $FY29Q1*($P2FY29Q1Days/$QuarterDays)
    return [pscustomobject]@{Name=$Name; Scale27=$Scale27; Scale28=$Scale28; FY29Q1=$FY29Q1; P1=$P1; P2=$P2}
}

$Consensus = @{}
foreach($Name in @('Revenue','NI','EBIT','EBT')) { $Consensus[$Name] = Get-RebasedConsensusSeries $Name }

# Corrected model runs and the probability-weighted P1/P2 series.
$CorrectedRuns = @{}
foreach($Case in $Cases) { $CorrectedRuns[$Case.ID] = Invoke-AuditCase $Case $ExcessAssetsCorrected $OpeningDebtCorrected }

$ModelPeriods = @()
foreach($PeriodIndex in 0..1) {
    [decimal]$WeightedRevenue = 0
    [decimal]$WeightedNI = 0
    foreach($Case in $Cases) {
        $Row = $CorrectedRuns[$Case.ID].Rows[$PeriodIndex]
        $WeightedRevenue += $Case.P * $Row.Revenue
        $WeightedNI += $Case.P * $Row.NI
    }
    $O2Row = $CorrectedRuns['O2'].Rows[$PeriodIndex]
    $ModelPeriods += [pscustomobject]@{
        Period=$PeriodIndex+1
        EndDate=(Get-Date '2026-11-14').AddYears($PeriodIndex+1).ToString('yyyy-MM-dd')
        WeightedRevenue=$WeightedRevenue
        WeightedNI=$WeightedNI
        WeightedEPS=$WeightedNI/$Shares
        O2Revenue=$O2Row.Revenue
        O2NI=$O2Row.NI
        O2EPS=$O2Row.NI/$Shares
        O2Interest=if($PeriodIndex -eq 0){$OpeningDebtCorrected*$DebtRate}else{$CorrectedRuns['O2'].Rows[$PeriodIndex-1].Debt*$DebtRate}
        ConsensusRevenue=if($PeriodIndex -eq 0){$Consensus.Revenue.P1}else{$Consensus.Revenue.P2}
        ConsensusNI=if($PeriodIndex -eq 0){$Consensus.NI.P1}else{$Consensus.NI.P2}
        ConsensusEBIT=if($PeriodIndex -eq 0){$Consensus.EBIT.P1}else{$Consensus.EBIT.P2}
        ConsensusEBT=if($PeriodIndex -eq 0){$Consensus.EBT.P1}else{$Consensus.EBT.P2}
    }
}

# Gap decomposition: consensus less highest-probability O2.
# Basis is consensus net other income/expense after its implied tax versus the model's
# after-tax gross interest charge. The model removes income on excess assets and adds
# those assets separately; consensus reports a net non-operating line.
$Gaps = @()
foreach($P in $ModelPeriods) {
    [decimal]$Gap = $P.ConsensusNI-$P.O2NI
    [decimal]$ConsensusTaxRetention = $P.ConsensusNI/$P.ConsensusEBT
    [decimal]$ConsensusNetOtherAfterTax = ($P.ConsensusEBT-$P.ConsensusEBIT)*$ConsensusTaxRetention
    [decimal]$ModelGrossInterestAfterTax = -$P.O2Interest*(1-$TaxRate)
    [decimal]$Basis = $ConsensusNetOtherAfterTax-$ModelGrossInterestAfterTax
    [decimal]$Scale = ($P.ConsensusRevenue-$P.O2Revenue)*($P.O2NI/$P.O2Revenue)
    [decimal]$Margin = $Gap-$Basis-$Scale
    if ([math]::Abs([double](($Basis+$Scale+$Margin)-$Gap)) -gt 0.000001) { throw "Gap decomposition failed for P$($P.Period)" }
    $Gaps += [pscustomobject]@{Period=$P.Period; Gap=$Gap; Basis=$Basis; Scale=$Scale; Margin=$Margin; ConsensusNetOtherAT=$ConsensusNetOtherAfterTax; ModelInterestAT=$ModelGrossInterestAfterTax}
}

function Get-ValueFromRun {
    param($Run,$Case,[decimal]$Rate,[decimal]$ShareCount,[Nullable[decimal]]$TerminalGrowthOverride,[Nullable[decimal]]$TerminalRONICOverride)
    [decimal]$PV = 0
    foreach($Row in $Run.Rows){ $PV += $Row.OwnerCash/(Get-DecimalPower (1+$Rate) $Row.Year) }
    $Y10=$Run.Rows[-1]
    [decimal]$G = if($null -ne $TerminalGrowthOverride){[decimal]$TerminalGrowthOverride}else{$Case.TG}
    [decimal]$TR=$Y10.Revenue*(1+$G)
    [decimal]$TOI=$TR*$Y10.OM
    [decimal]$TInterest=$Y10.Debt*$DebtRate
    [decimal]$TNI=($TOI-$TInterest)*(1-$TaxRate)
    if($null -ne $TerminalRONICOverride){
        [decimal]$TNOPAT=$TOI*(1-$TaxRate)
        [decimal]$TNetInvestment=if($G -eq 0){0}else{$TNOPAT*$G/[decimal]$TerminalRONICOverride}
    } else {
        [decimal]$TDA=$TR*$Case.D10
        [decimal]$TCapex=$TR*$Case.K10
        [decimal]$TWC=($TR-$Y10.Revenue)*$Case.W
        [decimal]$TNetInvestment=$TCapex-$TDA+$TWC
    }
    [decimal]$TOwnerCash=$TNI-$TNetInvestment+$L*$TNetInvestment
    [decimal]$TV=$TOwnerCash/($Rate-$G)
    $PV += $TV/(Get-DecimalPower (1+$Rate) 10)
    return ($PV+$ExcessAssetsCorrected)/$ShareCount
}

function Get-FiveYearValue {
    param($Run,$Case)
    [decimal]$PV=0
    foreach($Row in $Run.Rows[0..4]){ $PV += $Row.OwnerCash/(Get-DecimalPower (1+$R) $Row.Year) }
    $Y5=$Run.Rows[4]
    [decimal]$TR=$Y5.Revenue*(1+$Case.TG)
    [decimal]$DARate=$Y5.DA/$Y5.Revenue
    [decimal]$CapexRate=$Y5.Capex/$Y5.Revenue
    [decimal]$TDA=$TR*$DARate
    [decimal]$TCapex=$TR*$CapexRate
    [decimal]$TWC=($TR-$Y5.Revenue)*$Case.W
    [decimal]$TNetInvestment=$TCapex-$TDA+$TWC
    [decimal]$TNI=(($TR*$Y5.OM)-($Y5.Debt*$DebtRate))*(1-$TaxRate)
    [decimal]$TOwnerCash=$TNI-$TNetInvestment+$L*$TNetInvestment
    [decimal]$TV=$TOwnerCash/($R-$Case.TG)
    $PV += $TV/(Get-DecimalPower (1+$R) 5)
    return ($PV+$ExcessAssetsCorrected)/$Shares
}

# Henry Fund's stated conventions (report dated November 2025): equity rate 9.92%,
# five-year explicit forecast to FY2030, 6% continuing growth, 110.16% CV ROIC,
# and 14,840 million shares. Each diagnostic changes only one convention.
[decimal]$HenryEquityRate=0.0992
[decimal]$HenryTerminalGrowth=0.06
[decimal]$HenryTerminalRONIC=1.1016
[decimal]$HenryShares=14840
[decimal]$MarketScreenerShares=14532.182
$BridgeByOutcome=@()
[decimal]$WeightedBase=0
[decimal]$WeightedRate=0
[decimal]$WeightedHorizon=0
[decimal]$WeightedGrowth=0
[decimal]$WeightedRONIC=0
[decimal]$WeightedShares=0
[decimal]$WeightedMarketShares=0
foreach($Case in $Cases){
    $Run=$CorrectedRuns[$Case.ID]
    [decimal]$Base=$Run.PerShare
    [decimal]$RateValue=Get-ValueFromRun $Run $Case $HenryEquityRate $Shares $null $null
    [decimal]$HorizonValue=Get-FiveYearValue $Run $Case
    [decimal]$GrowthValue=Get-ValueFromRun $Run $Case $R $Shares $HenryTerminalGrowth $null
    [decimal]$RONICValue=Get-ValueFromRun $Run $Case $R $Shares $null $HenryTerminalRONIC
    [decimal]$ShareValue=Get-ValueFromRun $Run $Case $R $HenryShares $null $null
    [decimal]$MarketShareValue=Get-ValueFromRun $Run $Case $R $MarketScreenerShares $null $null
    $BridgeByOutcome += [pscustomobject]@{ID=$Case.ID;Base=$Base;Rate=$RateValue;Horizon=$HorizonValue;Growth=$GrowthValue;RONIC=$RONICValue;Shares=$ShareValue;MarketShares=$MarketShareValue}
    $WeightedBase += $Case.P*$Base
    $WeightedRate += $Case.P*$RateValue
    $WeightedHorizon += $Case.P*$HorizonValue
    $WeightedGrowth += $Case.P*$GrowthValue
    $WeightedRONIC += $Case.P*$RONICValue
    $WeightedShares += $Case.P*$ShareValue
    $WeightedMarketShares += $Case.P*$MarketShareValue
}

Write-Output ('DECIMAL_TEST=5; R={0:F6}; SHARES={1:F3}; PROB_SUM={2:F10}' -f $R,$Shares,(($Cases|Measure-Object P -Sum).Sum))
Write-Output 'CONSENSUS REBASE INPUT CHECKS'
foreach($Name in @('Revenue','NI','EBIT','EBT')){ Write-Output ('{0}|FY27 scale={1:F10}|FY28 scale={2:F10}|FY29 Q1 estimate={3:F6}|P1={4:F6}|P2={5:F6}' -f $Name,$Consensus[$Name].Scale27,$Consensus[$Name].Scale28,$Consensus[$Name].FY29Q1,$Consensus[$Name].P1,$Consensus[$Name].P2) }
Write-Output 'PERIOD|END|SERIES|REVENUE|NET INCOME|EPS'
foreach($P in $ModelPeriods){
    Write-Output ('{0}|{1}|Consensus rebased|{2:F6}|{3:F6}|{4:F8}' -f $P.Period,$P.EndDate,$P.ConsensusRevenue,$P.ConsensusNI,($P.ConsensusNI/$Shares))
    Write-Output ('{0}|{1}|Probability-weighted model|{2:F6}|{3:F6}|{4:F8}' -f $P.Period,$P.EndDate,$P.WeightedRevenue,$P.WeightedNI,$P.WeightedEPS)
    Write-Output ('{0}|{1}|O2 Ecosystem renewal|{2:F6}|{3:F6}|{4:F8}' -f $P.Period,$P.EndDate,$P.O2Revenue,$P.O2NI,$P.O2EPS)
}
Write-Output 'GAPS: PERIOD|NI GAP|BASIS|SCALE|MARGIN|CONSENSUS NET OTHER AT|MODEL GROSS INTEREST AT'
foreach($G in $Gaps){ Write-Output ('{0}|{1:F6}|{2:F6}|{3:F6}|{4:F6}|{5:F6}|{6:F6}' -f $G.Period,$G.Gap,$G.Basis,$G.Scale,$G.Margin,$G.ConsensusNetOtherAT,$G.ModelInterestAT) }
Write-Output 'BRIDGE BY OUTCOME: ID|BASE|RATE 9.92|HORIZON 5|G 6%|RONIC 110.16%|SHARES 14,840'
foreach($B in $BridgeByOutcome){ Write-Output ('{0}|{1:F8}|{2:F8}|{3:F8}|{4:F8}|{5:F8}|{6:F8}' -f $B.ID,$B.Base,$B.Rate,$B.Horizon,$B.Growth,$B.RONIC,$B.Shares) }
Write-Output ('BRIDGE WEIGHTED|base={0:F8}|rate={1:F8} effect={2:F8}|horizon={3:F8} effect={4:F8}|growth={5:F8} effect={6:F8}|RONIC={7:F8} effect={8:F8}|shares={9:F8} effect={10:F8}' -f $WeightedBase,$WeightedRate,($WeightedRate-$WeightedBase),$WeightedHorizon,($WeightedHorizon-$WeightedBase),$WeightedGrowth,($WeightedGrowth-$WeightedBase),$WeightedRONIC,($WeightedRONIC-$WeightedBase),$WeightedShares,($WeightedShares-$WeightedBase))
Write-Output 'MARKETSCREENER SHARE-COUNT DIAGNOSTIC: ID|RUN SHARES VALUE|14,532.182 VALUE|EFFECT'
foreach($B in $BridgeByOutcome){ Write-Output ('{0}|{1:F8}|{2:F8}|{3:F8}' -f $B.ID,$B.Base,$B.MarketShares,($B.MarketShares-$B.Base)) }
Write-Output ('MARKETSCREENER SHARES WEIGHTED|value={0:F8}|effect={1:F8}' -f $WeightedMarketShares,($WeightedMarketShares-$WeightedBase))
