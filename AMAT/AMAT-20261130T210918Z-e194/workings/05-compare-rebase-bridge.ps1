$ErrorActionPreference = 'Stop'

# Outside numbers are diagnostic only. The original corrected cases are loaded unchanged.
$priorScript = Join-Path $PSScriptRoot '04-refute-valuation.ps1'
. $priorScript | Out-Null

# MarketScreener projected income statement, retrieved 2026-11-30, USD millions.
# Each row stores published quarterly revenue and net income, entering FY27 Q1 to FY28 Q3.
$qtrRevenue = @(11125d,11654d,12349d,13017d,13533d,14178d,14934d)
$qtrIncome = @(3462d,3682d,3966d,4276d,4583d,4826d,5123d)
$fiscal27Revenue = 47997d
$fiscal27Income = 15198d
$fiscal28Revenue = 58176d
$fiscal28Income = 19327d
$fiscal28End = [datetime]'2028-10-29'
$fiscal29Q1End = [datetime]'2029-01-28'
$marketConsensusShares = 798d

# Public conventions interpreted for bridges, not assumptions of the valuation.
$alCost = 0.1414d
$alHorizon = 5
$alTerminalGrowth = 0.03d
$moatFadeYears = 10
$comparisonBaselineRate = $r
$chargeRate = 0.095d
$chargeG = 0.035d
$chargeR = 0.25d
$chargeOpeningCashDifference = 1000d
$chargeTaxClaim = 1080d
$guruRate = 0.11d
$guruGrowth = 0.04d
$guruTerminalYears = 10
$normalizedSbcRate = 0.02d

Assert-Difference (121d/(Factor 0.1d 2)-100d) 'decimal arithmetic check'
Assert-Difference ($marketConsensusShares-$shares) 'comparison share count'

$originalCases = @{}
foreach ($id in @('A','B','C','D')) {
    $originalCases[$id] = Audit-Outcome $id $r $false $false $true
}
function Get-ConsensusPair($series, [decimal]$fy27, [decimal]$fy28) {
    $remaining27 = [decimal]($fy27Q1End-$cutoff).Days/[decimal]($fy27Q1End-$fiscalYearEnd).Days
    $stub28 = [decimal]($cutoff.AddYears(1)-$fy27End).Days/[decimal]($fy28Q1End-$fy27End).Days
    $stub29 = [decimal]($cutoff.AddYears(2)-$fiscal28End).Days/[decimal]($fiscal29Q1End-$fiscal28End).Days
    $published27Sum = Sum-Decimal $series[0..3]
    $implied28Q4 = $fy28 - (Sum-Decimal $series[4..6])
    $p1 = $series[0]*$remaining27 + (Sum-Decimal $series[1..3]) + $series[4]*$stub28
    $p1AnnualAnchor = $fy27-$series[0]*(1d-$remaining27)+$series[4]*$stub28
    $p2 = $fy28-$series[4]*$stub28+$implied28Q4*$stub29
    $p2Q3Proxy=$fy28-$series[4]*$stub28+$series[6]*$stub29
    return @{ P1=$p1; P2=$p2; AnnualAnchor=$p1AnnualAnchor; Q3Proxy=$p2Q3Proxy; Q4Implied=$implied28Q4; AnnualMismatch=$published27Sum-$fy27
              Q1Remaining=$remaining27; Stub28=$stub28; Stub29=$stub29 }
}
$salesConsensus=Get-ConsensusPair $qtrRevenue $fiscal27Revenue $fiscal28Revenue
$incomeConsensus=Get-ConsensusPair $qtrIncome $fiscal27Income $fiscal28Income
Write-Calc 'DATES' @($salesConsensus.Q1Remaining,$salesConsensus.Stub28,$salesConsensus.Stub29)
Write-Calc 'SOURCECHECK' @($salesConsensus.AnnualMismatch,$incomeConsensus.AnnualMismatch,$salesConsensus.Q4Implied,$incomeConsensus.Q4Implied)
Write-Calc 'PROXIES' @($salesConsensus.AnnualAnchor,$incomeConsensus.AnnualAnchor,($incomeConsensus.AnnualAnchor/$shares),$salesConsensus.Q3Proxy,$incomeConsensus.Q3Proxy,($incomeConsensus.Q3Proxy/$shares))
$survivalWeight = Sum-Decimal @($weights.A,$weights.B,$weights.C,$weights.D)
foreach($p in 1..2) {
    $seq='P'+$p
    $sourceSales=$salesConsensus[$seq]
    $sourceIncome=$incomeConsensus[$seq]
    $base = $originalCases.A.Ledger[$p]
    $pwRevenue=0d
    $pwIncome=0d
    foreach($id in @('A','B','C','D')){
        $row=$originalCases[$id].Ledger[$p]
        $pwRevenue+=$weights[$id]*$row.Revenue
        $pwIncome+=$weights[$id]*$row.NI
    }
    Write-Calc 'CONSENSUS' @($p,$sourceSales,$sourceIncome,($sourceIncome/$shares))
    Write-Calc 'BASECASE' @($p,$base.Revenue,$base.NI,($base.NI/$shares),($base.NI/$base.Revenue))
    Write-Calc 'WEIGHTED_OPERATING' @($p,$pwRevenue,$pwIncome,($pwIncome/$shares))
    Write-Calc 'SURVIVORS' @($p,($pwRevenue/$survivalWeight),($pwIncome/$survivalWeight),($pwIncome/$shares/$survivalWeight))
    $gap=$sourceIncome-$base.NI
    $scale=($sourceSales-$base.Revenue)*$base.NI/$base.Revenue
    $combined=$gap-$scale
    Assert-Difference ($gap-$scale-$combined) "P$p gap reconciliation"
    Write-Calc 'GAP' @($p,($sourceSales-$base.Revenue),$gap,$scale,$combined)
}
Write-Calc 'ACTUAL_BASIS' @(10088d,10301d,(10301d-10088d),(11415d-11087d))
$aFY27QuarterRows=$quarters.A.Split(';')
$aFY27ResidualSales=0d
foreach($row in $aFY27QuarterRows[0..2]){$aFY27ResidualSales+=Sum-Decimal (Read-Numbers $row 1d)}
$aFY27Capex=$guideCapex+$aFY27ResidualSales*$caseConstants.A[0]
$liquidCash=$close.Cash+$close.STInv
Write-Calc 'COMPARABLES' @($aFY27Capex,2848d,($aFY27Capex-2848d),$liquidCash,($debt-$liquidCash),($cashEquiv-$debt))

function Get-Bridge([decimal]$discountRate,[int]$finalYear,[decimal]$gSetting,[string]$cashBasis,[bool]$includeAssets,[int]$fadeYears,[decimal]$returnOverride=0d,[decimal]$openingExtraClaim=0d,[int]$finiteTerminal=0) {
    $weightedBridge=0d
    foreach($id in @('A','B','C','D')){
        $series=$originalCases[$id]
        $param=$caseConstants[$id]
        $last=$series.Ledger[$finalYear]
        $g=$param[4]
        if($gSetting -ge 0d){$g=$gSetting}
        $marginalReturn=$param[5]
        if ($returnOverride -gt 0d) { $marginalReturn=$returnOverride }
        $cashPV=0d
        for($p=1;$p -le $finalYear;$p++){
            $row=$series.Ledger[$p]
            switch($cashBasis){
                'Operating' { $flow=$row.EBIT*(1d-$row.TaxRate)-$row.Inv }
                'Earnings'  { $flow=$row.NI }
                'CfoCapex'  { $flow=$row.NI+$row.DA-$row.Capex-$row.WCChange+$refund[$p-1]+$row.Revenue*$normalizedSbcRate }
                default     { $flow=$row.Owner }
            }
            $cashPV+=$flow/(Factor $discountRate $p)
        }
        $endYear=$finalYear
        $runNOPAT=$last.EBIT*(1d-$last.TaxRate)
        # Stage II is a disclosed-method translation only, with run-owned growth and R.
        if($fadeYears -gt 0 -and $marginalReturn -gt $comparisonBaselineRate){
            if($cashBasis -ne 'Operating'){throw 'Stage II implemented on firm cash flow only'}
            for($step=1;$step -le $fadeYears;$step++){
                $runNOPAT*=1d+$g
                $rThisYear=$marginalReturn-($marginalReturn-$comparisonBaselineRate)*[decimal]$step/[decimal]$fadeYears
                $flow=$runNOPAT*(1d-$g/$rThisYear)
                $endYear=$finalYear+$step
                $cashPV+=$flow/(Factor $discountRate $endYear)
            }
            $marginalReturn=$comparisonBaselineRate
        }
        $NOPAT=$runNOPAT*(1d+$g)
        $netIncome=$NOPAT-($last.Debt+$carryingToFace)*$param[3]*(1d-$last.TaxRate)
        $reinvest=$g/$marginalReturn*$NOPAT
        switch($cashBasis){
            'Operating' { $perpetuityCash=$NOPAT-$reinvest }
            'Earnings'  { $perpetuityCash=$last.NI*(1d+$g) }
            'CfoCapex'  { $perpetuityCash=($last.NI+$last.DA-$last.Capex-$last.WCChange+$refund[$finalYear-1]+$last.Revenue*$normalizedSbcRate)*(1d+$g) }
            default     { $perpetuityCash=$netIncome-$reinvest*(1d-$L) }
        }
        if($finiteTerminal -gt 0){
            $terminalFlow=$perpetuityCash
            for($step=1;$step -le $finiteTerminal;$step++){
                $cashPV+=$terminalFlow/(Factor $discountRate ($endYear+$step))
                $terminalFlow*=1d+$g
            }
        } else {
            $cashPV+=($perpetuityCash/($discountRate-$g))/(Factor $discountRate $endYear)
        }
        if($includeAssets){$cashPV+=$correctedExcess}
        if($cashBasis -eq 'Operating'){$cashPV-=$openingFace}
        $cashPV-=$openingExtraClaim
        $weightedBridge+=$weights[$id]*(Floor-Equity ($cashPV/$shares))
    }
    return $weightedBridge
}
$start=Get-Bridge $r 10 (-1d) 'Owner' $true 0
Assert-Difference ($start-276.294463d) 'corrected refute starting value'
$msBasis=Get-Bridge $r 10 (-1d) 'Operating' $true 0
$msFade=Get-Bridge $r 10 (-1d) 'Operating' $true $moatFadeYears
$alRate=Get-Bridge $alCost 10 (-1d) 'Owner' $true 0
$alFive=Get-Bridge $alCost $alHorizon (-1d) 'Owner' $true 0
$alGrowth=Get-Bridge $alCost $alHorizon $alTerminalGrowth 'Owner' $true 0
$alIncome=Get-Bridge $alCost $alHorizon $alTerminalGrowth 'Earnings' $true 0
$alNoAssets=Get-Bridge $alCost $alHorizon $alTerminalGrowth 'Earnings' $false 0
$chargeBasis=Get-Bridge $r 10 (-1d) 'Operating' $true 0
$chargeDiscount=Get-Bridge $chargeRate 10 (-1d) 'Operating' $true 0
$chargeGrowth=Get-Bridge $chargeRate 10 $chargeG 'Operating' $true 0
$chargeReturn=Get-Bridge $chargeRate 10 $chargeG 'Operating' $true 0 $chargeR
$chargeReserve=Get-Bridge $chargeRate 10 $chargeG 'Operating' $true 0 $chargeR $chargeOpeningCashDifference
$chargeTax=Get-Bridge $chargeRate 10 $chargeG 'Operating' $true 0 $chargeR ($chargeOpeningCashDifference+$chargeTaxClaim)
$guruDiscount=Get-Bridge $guruRate 10 (-1d) 'Owner' $true 0
$guruG=Get-Bridge $guruRate 10 $guruGrowth 'Owner' $true 0
$guruFinite=Get-Bridge $guruRate 10 $guruGrowth 'Owner' $true 0 0d 0d $guruTerminalYears
$guruE=Get-Bridge $guruRate 10 $guruGrowth 'Earnings' $true 0 0d 0d $guruTerminalYears
$guruENoAssets=Get-Bridge $guruRate 10 $guruGrowth 'Earnings' $false 0 0d 0d $guruTerminalYears
$guruF=Get-Bridge $guruRate 10 $guruGrowth 'CfoCapex' $true 0 0d 0d $guruTerminalYears
$guruFNoAssets=Get-Bridge $guruRate 10 $guruGrowth 'CfoCapex' $false 0 0d 0d $guruTerminalYears
Write-Calc 'GURU_SHARED' @($guruDiscount,($guruDiscount-$start),$guruG,($guruG-$guruDiscount),$guruFinite,($guruFinite-$guruG))
Write-Calc 'GURU_EARNINGS' @($guruE,($guruE-$guruFinite),$guruENoAssets,($guruENoAssets-$guruE))
Write-Calc 'GURU_FCF' @($guruF,($guruF-$guruFinite),$guruFNoAssets,($guruFNoAssets-$guruF))
Write-Calc 'CHARGEDALPHA' @($chargeBasis,($chargeBasis-$start),$chargeDiscount,($chargeDiscount-$chargeBasis),$chargeGrowth,($chargeGrowth-$chargeDiscount),$chargeReturn,($chargeReturn-$chargeGrowth),$chargeReserve,($chargeReserve-$chargeReturn),$chargeTax,($chargeTax-$chargeReserve))
Write-Calc 'BRIDGE0' @($start)
Write-Calc 'MORNINGSTAR' @($msBasis,($msBasis-$start),$msFade,($msFade-$msBasis))
Write-Calc 'ALCAPITAL' @($alRate,($alRate-$start),$alFive,($alFive-$alRate),$alGrowth,($alGrowth-$alFive),$alIncome,($alIncome-$alGrowth),$alNoAssets,($alNoAssets-$alIncome))

