# Dollar amounts in millions. CRH 2025 Form 10-K and September 2026 Form 10-Q.
# Arrays are FY25, FY24, FY23, 9M26, 9M25. Investment cash uses are positive.
$inputs = [ordered]@{
    Revenue = @(37447,35572,34949,29543,28031)
    OperatingIncome = @(5440,4925,4186,3937,4034)
    NetIncome = @(3790,3521,3072,2515,2753)
    DA = @(2156,1798,1633,1679,1566)
    Capex = @(2713,2578,1817,1825,1892)
    ReceivablesCash = @(121,-122,-164,-2262,-1940)
    InventoryCash = @(-161,-224,-60,-96,-24)
    PayablesCash = @(-158,48,144,181,-264)
    OtherAssetCash = @(-210,-69,25,-373,-163)
    OtherLiabilityCash = @(45,-86,-72,502,632)
    SBC = @(143,125,123,113,104)
    Acquisitions = @(3856,4900,640,1659,3121)
    DeferredAcquisitionCash = @(31,21,22,20,28)
    DivestitureProceeds = @(139,1001,0,1677,52)
    LongLivedAssetProceeds = @(315,272,104,139,183)
    OperatingCash = @(5625,4989,5017,2271,2710)
    Impairments = @(40,161,357,226,40)
    LongLivedAssetGains = @(235,237,66,93,153)
    GrossInterest = @(810,612,376,632,590)
    Repurchases = @(1181,1482,3067,693,930)
}
$segmentInputs = [ordered]@{
    AmericasMaterials = @(17029,16173,4002,983)
    AmericasBuilding = @(7122,7059,1474,387)
    International = @(13296,12340,2205,786)
}
[decimal]$OctoberShares = 665.230751
[decimal]$QuarterDiluted = 666.9
[decimal]$QuarterBasic = 665.2
function Get-Ttm($series) {
    return [decimal]$series[0] + [decimal]$series[3] - [decimal]$series[4]
}
if ((Get-Ttm @(100,0,0,75,70)) -ne [decimal]105) { throw 'TTM arithmetic check failed.' }
$inputs['CoreWorkingCapital'] = @(for ($i=0; $i -lt 5; $i++) {
    -([decimal]$inputs.ReceivablesCash[$i]+[decimal]$inputs.InventoryCash[$i]+[decimal]$inputs.PayablesCash[$i])
})
$inputs['BroadWorkingCapital'] = @(for ($i=0; $i -lt 5; $i++) {
    [decimal]$inputs.CoreWorkingCapital[$i]-[decimal]$inputs.OtherAssetCash[$i]-[decimal]$inputs.OtherLiabilityCash[$i]
})
$inputs['EbitExImpairmentsAndDisposalGains'] = @(for ($i=0; $i -lt 5; $i++) {
    [decimal]$inputs.OperatingIncome[$i]+[decimal]$inputs.Impairments[$i]-[decimal]$inputs.LongLivedAssetGains[$i]
})
foreach ($key in $inputs.Keys) {
    $series = $inputs[$key]
    '{0}: {1} | {2} | {3} | {4}' -f $key,(Get-Ttm $series),$series[0],$series[1],$series[2]
}
foreach ($key in $segmentInputs.Keys) {
    $series = $segmentInputs[$key]
    '{0}: {1} FY25 revenue | {2} FY24 revenue | {3} adjusted EBIT proxy' -f $key,$series[0],$series[1],([decimal]$series[2]-[decimal]$series[3])
}
'EBIT coverage: {0:N2}x' -f ((Get-Ttm $inputs.OperatingIncome)/(Get-Ttm $inputs.GrossInterest))
'Current diluted share proxy (million): {0:N3}' -f ($OctoberShares+$QuarterDiluted-$QuarterBasic)
'Operating reconciliation: {0}' -f ([decimal]5440-([decimal]4002+1474+2205-2156))
