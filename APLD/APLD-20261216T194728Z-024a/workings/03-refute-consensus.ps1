param([string]$SourceFile='03-refute-consensus-source.json')
$ErrorActionPreference='Stop'
$culture=[System.Globalization.CultureInfo]::InvariantCulture
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$source=Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot $SourceFile) | ConvertFrom-Json
$values=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-final.csv')
$common=[decimal]($values | Where-Object Id -eq 'A').Shares
$case=@{}
foreach ($id in 'A','B','C','D','F') { $case[$id]=@(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")) }

function FiscalOverlap([datetime]$Start,[datetime]$End,[datetime]$FYStart,[datetime]$FYEnd) {
    if ($Start -lt $FYStart) { $Start=$FYStart }
    if ($End -gt $FYEnd) { $End=$FYEnd }
    return [decimal][math]::Max(0,($End-$Start).Days)/($FYEnd-$FYStart).Days
}

if ((FiscalOverlap ([datetime]'2027-01-01') ([datetime]'2027-07-02') ([datetime]'2027-01-01') ([datetime]'2028-01-01')) -ne 182d/365) { throw 'Known stub overlap failed.' }
$fy29=$source.FiscalYears[-1]
$q1fy29=$source.PublishedQuarters[-1]
$unpublishedFY29=[pscustomobject]@{
    Start=$q1fy29.End
    End=$fy29.End
    Revenue=([decimal]$fy29.Revenue-[decimal]$q1fy29.Revenue)
    NetIncomeToCommon=([decimal]$fy29.NetIncomeToCommon-[decimal]$q1fy29.NetIncomeToCommon)
}
$quarterAligned=@($source.PublishedQuarters)+@($unpublishedFY29)
$results=foreach ($i in 0,1) {
    $begin=$VDate.AddYears($i); $end=$VDate.AddYears($i+1)
    $annual=@($source.FiscalYears | Where-Object { (FiscalOverlap $begin $end ([datetime]$_.Start) ([datetime]$_.End)) -gt 0d })
    [decimal]$consRevenue=0; [decimal]$consNetIncome=0; [decimal]$rebasedOutsideEpsNumerator=0
    $consNetIncomeKnown=$true; $outsideEpsKnown=$true
    foreach($fiscal in $annual) {
        $fraction=FiscalOverlap $begin $end ([datetime]$fiscal.Start) ([datetime]$fiscal.End)
        $consRevenue += $fraction*[decimal]$fiscal.Revenue
        if ($null -eq $fiscal.NetIncomeToCommon) { $consNetIncomeKnown=$false }
        else { $consNetIncome += $fraction*[decimal]$fiscal.NetIncomeToCommon }
        if ($null -eq $fiscal.EPS -or $null -eq $fiscal.EPSDenominator) { $outsideEpsKnown=$false }
        else { $rebasedOutsideEpsNumerator += $fraction*[decimal]$fiscal.EPS*[decimal]$fiscal.EPSDenominator }
    }
    [decimal]$weightSales=0; [decimal]$weightNI=0
    foreach($id in $Plans.Keys) {
        $planId=$id
        if ($id -eq 'E') { $planId='A' }
        $weightSales += $Plans[$id].Probability*[decimal]$case[$planId][$i].Sales
        $weightNI += $Plans[$id].Probability*[decimal]$case[$planId][$i].NICommon
    }
    $baseSales=[decimal]$case.A[$i].Sales; $baseNI=[decimal]$case.A[$i].NICommon
    $quarterRevenue=0d; $quarterNI=0d
    foreach($piece in $quarterAligned) {
        $fraction=FiscalOverlap $begin $end ([datetime]$piece.Start) ([datetime]$piece.End)
        $quarterRevenue+=$fraction*[decimal]$piece.Revenue
        $quarterNI+=$fraction*[decimal]$piece.NetIncomeToCommon
    }
    $scale=($quarterRevenue-$baseSales)*$baseNI/$baseSales
    $netGap=$quarterNI-$baseNI; $unallocated=$netGap-$scale; $net=$null; $epsFromGAAP=$null; $epsFromPublished=$null
    if ($consNetIncomeKnown) { $net=$consNetIncome; $epsFromGAAP=$net/$common }
    if ($outsideEpsKnown) { $epsFromPublished=$rebasedOutsideEpsNumerator/$common }
    [pscustomobject]@{ Period=($i+1); QuarterAlignedRevenue=$quarterRevenue; QuarterAlignedNI=$quarterNI; QuarterAlignedEPS=$quarterNI/$common; AnnualProratedRevenue=$consRevenue; AnnualProratedNI=$net; AnnualProratedEPS=$epsFromGAAP; RunShareEPSFromPublished=$epsFromPublished; WeightedRevenue=$weightSales; WeightedNetIncome=$weightNI; WeightedEPS=$weightNI/$common; ARevenue=$baseSales; ANetIncome=$baseNI; AEPS=$baseNI/$common; IncomeGap=$netGap; Scale=$scale; UnallocatedBasisAndMargin=$unallocated }
}
$results | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$results | Format-List
