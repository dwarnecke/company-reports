[CmdletBinding()]
param([switch] $Export)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# December 16 MarketScreener U.S. annual and quarterly projected income statement.
# Fiscal year ends December 31, amounts USD millions. EPS is derived on the run's share basis.
$shares = [decimal]74.943944+[decimal]2.897424+[decimal]10.253296*[decimal]1.2224
$tailOfDecemberYear = [decimal]15/92
$annual27 = @{ Gross=[decimal]5486; Income=[decimal]164.7; EBIT=[decimal]531.8; Pretax=[decimal]234.6; Interest=[decimal]310.2 }
$annual28 = @{ Gross=[decimal]6028; Income=[decimal]206.1; EBIT=[decimal]606.9; Pretax=[decimal]314.6; Interest=[decimal]301.5 }
$q426 = @{ Gross=[decimal]1296; Income=[decimal]29.91; EBIT=[decimal]121.7; Pretax=[decimal]52.09; Interest=[decimal]78.57 }
$q427 = @{ Gross=[decimal]1434; Income=[decimal]55.74; EBIT=[decimal]155.9; Pretax=[decimal]84.31; Interest=[decimal]74.85 }
$quarters28 = @(
    @{ Gross=[decimal]1347; Income=[decimal]14.8; EBIT=[decimal]97.96; Pretax=[decimal]39.75; Interest=[decimal]72.22 },
    @{ Gross=[decimal]1528; Income=[decimal]43.63; EBIT=[decimal]139; Pretax=[decimal]74.62; Interest=[decimal]72.05 },
    @{ Gross=[decimal]1577; Income=[decimal]71.47; EBIT=[decimal]170.5; Pretax=[decimal]104.7; Interest=[decimal]71.72 }
)
$q428 = @{}
foreach ($metric in $annual28.Keys) {
    $q428[$metric] = $annual28[$metric]
    foreach ($quarter in $quarters28) { $q428[$metric] -= $quarter[$metric] }
}
$dates = @(
    @{ Label='P1'; P=1; Prior=$q426; Fiscal=$annual27; Skip=$q427 },
    @{ Label='P2'; P=2; Prior=$q427; Fiscal=$annual28; Skip=$q428 }
)
$originalProbabilities = @{ A=[decimal]0.50; B=[decimal]0.25; C=[decimal]0.15; D=[decimal]0.07; E=[decimal]0.03 }
$corrected = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values-final.csv')
$rows = [System.Collections.Generic.List[object]]::new()
$gapTable = [System.Collections.Generic.List[object]]::new()
foreach ($item in $dates) {
    $aligned = @{}
    foreach ($metric in $annual27.Keys) {
        $aligned[$metric] = $item.Fiscal[$metric]+$tailOfDecemberYear*($item.Prior[$metric]-$item.Skip[$metric])
    }
    $rows.Add([pscustomobject]@{ Period=$item.Label; Series='MarketScreener annual consensus with Q4 stubs';
        Gross=$aligned.Gross; CommonNI=$aligned.Income; EPS=$aligned.Income/$shares; EBIT=$aligned.EBIT;
        Pretax=$aligned.Pretax; Interest=$aligned.Interest })
    $yearRows = $corrected | Where-Object Period -eq $item.P
    $base = $yearRows | Where-Object ID -eq 'A'
    $weightedGross = [decimal]0
    $weightedNI = [decimal]0
    foreach ($value in $yearRows) {
        $weightedGross += [decimal]$value.Gross*$originalProbabilities[$value.ID]
        $weightedNI += [decimal]$value.BookCommon*$originalProbabilities[$value.ID]
    }
    # The E restructuring happens in 2032. Use C's stressed operating run rate for the
    # missing early E income statement, for this comparison only.
    $proxy = $yearRows | Where-Object ID -eq 'C'
    $weightedGross += [decimal]$proxy.Gross*$originalProbabilities.E
    $weightedNI += [decimal]$proxy.BookCommon*$originalProbabilities.E
    $rows.Add([pscustomobject]@{ Period=$item.Label; Series='Probability-weighted model, C operating proxy for E';
        Gross=$weightedGross; CommonNI=$weightedNI; EPS=$weightedNI/$shares; EBIT=$null; Pretax=$null; Interest=$null })
    $bookIncome = [decimal]$base.BookCommon
    $bookGross = [decimal]$base.Gross
    $rows.Add([pscustomobject]@{ Period=$item.Label; Series='A Embedded Core, normalized book tax';
        Gross=$bookGross; CommonNI=$bookIncome; EPS=$bookIncome/$shares; EBIT=[decimal]$base.EBIT;
        Pretax=[decimal]$base.EBIT-[decimal]$base.Interest; Interest=[decimal]$base.Interest })
    $gap = $aligned.Income-$bookIncome
    $scale = ($aligned.Gross-$bookGross)*($bookIncome/$bookGross)
    $unexplained = $gap-$scale
    $outsideNonOperating = $aligned.Pretax-$aligned.EBIT+$aligned.Interest
    $gapTable.Add([pscustomobject]@{ Period=$item.Label; NetIncomeGap=$gap; Basis='Unidentified';
        Scale=$scale; Margin='Unidentified'; BasisPlusMargin=$unexplained;
        ConsensusNetOtherPretaxImplied=$outsideNonOperating; EBITGap=$aligned.EBIT-[decimal]$base.EBIT })
}

$histGross=[decimal]4180+3735-2991
$histNetFees=[decimal]1981+1821-1371
$histEBIT=[decimal]351+275-223
$histConsolidatedNI=[decimal]147+76-94
$histParentNI=[decimal]119+75-79
$histCommonNI=[decimal]79+28-54
$histDA=[decimal]432+403-298
$histSBC=[decimal]82+66-57
$histCFO=[decimal]634+418-410
$histOwnedPPE=[decimal]18
$histLeasedPPE=[decimal]132
$histSoftware=[decimal]121
$histResidualBuyout=[decimal]11
$reportedNetDebt=[decimal]5483-1242
$principalNetDebt=[decimal]5539-1242
$opReinvestedCash=$histCFO-$histOwnedPPE-$histLeasedPPE-$histSoftware-$histResidualBuyout
$shareOnlyDCF=([decimal]47.14)*[decimal]78.96/$shares

$economics = foreach ($id in 'A','B','C','D') {
    $r1 = $corrected | Where-Object { $_.ID -eq $id -and $_.Period -eq 1 }
    $p5 = $corrected | Where-Object { $_.ID -eq $id -and $_.Period -eq 5 }
    $p8 = $corrected | Where-Object { $_.ID -eq $id -and $_.Period -eq 8 }
    $p10 = $corrected | Where-Object { $_.ID -eq $id -and $_.Period -eq 10 }
    $summary = $values | Where-Object ID -eq $id
    [pscustomobject]@{ ID=$id; P1Net=[decimal]$r1.EconomicRevenue; P1Gross=[decimal]$r1.Gross;
        P1MerchantNet=[decimal]$r1.NetPayments; P1TFS=[decimal]$r1.TFS; P1Sub=[decimal]$r1.Software;
        P1CoreEBITDA=[decimal]$r1.EBIT+[decimal]$r1.DandA;
        P1AdjProxy=[decimal]$r1.EBIT+[decimal]$r1.DandA+[decimal]$r1.SBC+[decimal]$r1.Integration;
        P8Margin=[decimal]$p8.EBIT/[decimal]$p8.Gross; P10Margin=[decimal]$p10.Margin;
        IncrementalEBITperNetRevenue=([decimal]$p10.EBIT-[decimal]$p5.EBIT)/([decimal]$p10.EconomicRevenue-[decimal]$p5.EconomicRevenue)
        P10Investment=[decimal]$p10.NetInvestment; P11Investment=[decimal]$summary.TerminalInvestment }
}
Write-Output "Historic gross=$histGross economic=$histNetFees EBIT=$histEBIT consolidatedNI=$histConsolidatedNI parentNI=$histParentNI commonNI=$histCommonNI DA=$histDA SBC=$histSBC CFO=$histCFO."
Write-Output "Owner operating cash before SBC, large deals and debt=$opReinvestedCash. Narrow FCF=$($histCFO-$histOwnedPPE). Carry net debt=$reportedNetDebt principal net debt=$principalNetDebt. Share-only DCF=$shareOnlyDCF."
Write-Output ('Q4 2028 imputed: sales {0} common NI {1}; early share count {2}' -f $q428.Gross,$q428.Income,$shares)
$rows | ForEach-Object { '{0}|{1}|{2:F2}|{3:F2}|{4:F2}|{5:F2}|{6:F2}|{7:F2}' -f $_.Period,$_.Series,$_.Gross,$_.CommonNI,$_.EPS,$_.EBIT,$_.Pretax,$_.Interest } | Write-Output
$gapTable | ForEach-Object { '{0}|{1:F2}|{2:F2}|{3:F2}|{4:F2}|{5:F2}' -f $_.Period,$_.NetIncomeGap,$_.Scale,$_.BasisPlusMargin,$_.ConsensusNetOtherPretaxImplied,$_.EBITGap } | Write-Output
$economics | ForEach-Object { '{0}|{1:F1}|{2:F1}|{3:F1}|{4:F1}|{5:F1}|{6:F1}|{7:F1}|{8:P2}|{9:P2}|{10:P2}|{11:F1}|{12:F1}' -f $_.ID,$_.P1Net,$_.P1Gross,$_.P1MerchantNet,$_.P1TFS,$_.P1Sub,$_.P1CoreEBITDA,$_.P1AdjProxy,$_.P8Margin,$_.P10Margin,$_.IncrementalEBITperNetRevenue,$_.P10Investment,$_.P11Investment } | Write-Output
if ($Export) {
    $rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
    $gapTable | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv')
    $economics | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-economics.csv')
}

