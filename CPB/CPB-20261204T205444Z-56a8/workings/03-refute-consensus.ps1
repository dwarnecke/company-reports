$ErrorActionPreference='Stop'
$Shares=[decimal]300
$Probabilities=[decimal[]]@(0.55,0.20,0.20,0.05)

# MarketScreener, annual and quarterly Projected Income Statement, downloaded Dec. 4, 2026.
$AnnualRevenue=[decimal[]]@(9503,9471,9563)
$AnnualNI=[decimal[]]@(515.1,560.7,583.3)
$QuarterlyRevenue=@([decimal[]]@(2561,2500,2309,2086),[decimal[]]@(2548,2491,2310,2090))
$QuarterlyNI=@([decimal[]]@(119.1,124.3,130.1,110.6),[decimal[]]@(142.2,139.2,129.8,111))

# Published and audit-recomputed final displayed values.
$Names=@('Pantry Brands Hold','Snacks Route Recovery','Retailer Substitution','Creditor Restructuring')
$Published=[decimal[]]@(23.08,28.29,3.85,0)
$Final=[decimal[]]@(23.07,28.28,3.84,0)

if(([decimal]121/[decimal]1.10/[decimal]1.10) -ne 100){throw 'Arithmetic check failed.'}
function Get-EarlyShare([decimal[]]$Quarter){
    [decimal]$Total=$Quarter[0]+$Quarter[1]+$Quarter[2]+$Quarter[3]
    ($Quarter[0]+$Quarter[1]/3)/$Total
}
$RevenueFraction=[decimal[]]@((Get-EarlyShare $QuarterlyRevenue[0]),(Get-EarlyShare $QuarterlyRevenue[1]))
$NIFraction=[decimal[]]@((Get-EarlyShare $QuarterlyNI[0]),(Get-EarlyShare $QuarterlyNI[1]))
$Rows=Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')
$CommonChecks=for($I=0;$I -lt 2;$I++){
    $Period=$I+1
    $Next=$I+1
    if($Next -gt 1){$Next=1}
    $ForecastSales=$AnnualRevenue[$I]*(1-$RevenueFraction[$I])+$AnnualRevenue[$I+1]*$RevenueFraction[$Next]
    $ForecastNI=$AnnualNI[$I]*(1-$NIFraction[$I])+$AnnualNI[$I+1]*$NIFraction[$Next]
    $RA=$Rows | Where-Object { $_.P -eq $Period -and $_.ID -eq 'A' }
    $RB=$Rows | Where-Object { $_.P -eq $Period -and $_.ID -eq 'B' }
    $RC=$Rows | Where-Object { $_.P -eq $Period -and $_.ID -eq 'C' }
    $ExpectedSales=[decimal]$RA.Sales*$Probabilities[0]+[decimal]$RB.Sales*$Probabilities[1]+[decimal]$RC.Sales*($Probabilities[2]+$Probabilities[3])
    $ExpectedNI=[decimal]$RA.CommonNI*$Probabilities[0]+[decimal]$RB.CommonNI*$Probabilities[1]+[decimal]$RC.CommonNI*($Probabilities[2]+$Probabilities[3])
    $Scale=($ForecastSales-[decimal]$RA.Sales)*([decimal]$RA.CommonNI/[decimal]$RA.Sales)
    $Gap=$ForecastNI-[decimal]$RA.CommonNI
    [pscustomobject]@{
        Period=$Period; ConsensusRevenue=$ForecastSales; ConsensusNI=$ForecastNI; ConsensusEPS=$ForecastNI/$Shares
        WeightedRevenue=$ExpectedSales; WeightedNI=$ExpectedNI; WeightedEPS=$ExpectedNI/$Shares
        ARevenue=[decimal]$RA.Sales; ANI=[decimal]$RA.CommonNI; AEPS=[decimal]$RA.CommonNI/$Shares
        Gap=$Gap; Scale=$Scale; UnassignedBasisAndMargin=$Gap-$Scale
        FY27SalesFraction=$RevenueFraction[0];FY28SalesFraction=$RevenueFraction[1];FY27NIFraction=$NIFraction[0];FY28NIFraction=$NIFraction[1]
    }
}
$CommonChecks | Format-List

$Before=[decimal]0; $After=[decimal]0; $ProbabilitySum=[decimal]0
$JsonRows=for($I=0;$I -lt $Names.Count;$I++) {
    $Before+=$Probabilities[$I]*$Published[$I]
    $After+=$Probabilities[$I]*$Final[$I]
    $ProbabilitySum+=$Probabilities[$I]
    if($Probabilities[$I]%[decimal]0.05 -ne 0){throw 'Unexpected probability increment.'}
    $Culture=[Globalization.CultureInfo]::InvariantCulture
    $NameJson=ConvertTo-Json -InputObject $Names[$I] -Compress
    '  {"name": '+$NameJson+', "probability": '+$Probabilities[$I].ToString('0.00',$Culture)+', "fair_value": '+$Final[$I].ToString('0.00',$Culture)+'}'
}
$Json='['+[Environment]::NewLine+($JsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$Parsed=ConvertFrom-Json $Json
if($Parsed.Count -ne 4 -or $ProbabilitySum -ne 1){throw 'Unexpected scenario count or total probability.'}
for($I=0;$I -lt $Parsed.Count;$I++){
    $Entry=$Parsed[$I]
    if(($Entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $Entry.name -ne $Names[$I] -or [decimal]$Entry.probability -ne $Probabilities[$I] -or
        [decimal]$Entry.fair_value -ne $Final[$I]){throw 'JSON differs from table.'}
}
if([decimal]::Round($After,2) -ne [decimal]19.11){throw 'Weighted published table check failed.'}
[pscustomobject]@{BeforePrinted=$Before;AfterPrinted=$After;WeightedCents=[decimal]::Round($After,2);ProbabilitySum=$ProbabilitySum} | Format-List
$Json | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-verified-outcomes.json')
$Json


